// Translated from upstream Formal_ineqs/lib/ssrnat.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Formal_ineqs/lib/ssrnat")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Formal_ineqs/lib/ssrnat.hl:8
fn step_1() -> Unit raise {
  @preterm.overload_interface("+", @term_syntax.parse_term("XOR"))
}

///|
/// Formal_ineqs/lib/ssrnat.hl:9
fn step_2() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// succnK
fn step_3() -> Unit raise {
  let t1 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("succnK", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("SUC((n : Num)) - 1 == n"), t1))
}

///|
/// succn_inj
fn step_4() -> Unit raise {
  let t2 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("succn_inj", @sections.section_proof(@list.List(["n", "m"]), @term_syntax.parse_term("SUC((n : Num)) == SUC((m : Num)) → n == m"), t2))
}

///|
/// eqSS
fn step_5() -> Unit raise {
  let t3 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("eqSS", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(SUC((m : Num)) == SUC((n : Num))) == (m == n)"), t3))
}

///|
/// add0n
fn step_6() -> Unit raise {
  let t4 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("add0n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("0 + (n : Num) == n"), t4))
}

///|
/// addSn
fn step_7() -> Unit raise {
  let t5 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("addSn", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("SUC((m : Num)) + (n : Num) == SUC(m + n)"), t5))
}

///|
/// add1n
fn step_8() -> Unit raise {
  let t6 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("add1n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("1 + (n : Num) == SUC(n)"), t6))
}

///|
/// addn0
fn step_9() -> Unit raise {
  let t7 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("addn0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(n : Num) + 0 == n"), t7))
}

///|
/// addnS
fn step_10() -> Unit raise {
  let t8 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("addnS", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) + SUC((n : Num)) == SUC(m + n)"), t8))
}

///|
/// addSnnS
fn step_11() -> Unit raise {
  let t9 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("addSnnS", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("SUC((m : Num)) + (n : Num) == m + SUC(n)"), t9))
}

///|
/// addnCA
fn step_12() -> Unit raise {
  let t10 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("addnCA", @sections.section_proof(@list.List(["m", "n", "p"]), @term_syntax.parse_term("(m : Num) + ((n : Num) + (p : Num)) == n + (m + p)"), t10))
}

///|
/// addnC
fn step_13() -> Unit raise {
  let t36 = @ssreflect.thm_tac(fn(x34 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x35 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x32 : @kernel.Thm, x33 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x32, x33))(x34, x35)
    }
  })
  let t30 = @ssreflect.thm_tac(fn(x28 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x29 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x26 : @kernel.Thm, x27 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x26, x27))(x28, x29)
    }
  })
  let t24 = @ssreflect.thm_tac(fn(x22 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x23 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x20 : @kernel.Thm, x21 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([1L]), @list.List([]), x20, x21))(x22, x23)
    }
  })
  let t38 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x11 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x11
    (x19 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), fn(x13 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x13
      (x18 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x15 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x15
        (x17 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x17)
      }, x18)
    }, x19)
  })((x25 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t24, x25)), (x31 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnCA", @list.List([thm_store.get("addnCA")])), t30, x31)), (x37 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), t36, x37)), @ssreflect.done_tac)])
  thm_store.set("addnC", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) + (n : Num) == n + m"), t38))
}

///|
/// addn1
fn step_14() -> Unit raise {
  let t49 = @ssreflect.thm_tac(fn(x47 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x48 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x45 : @kernel.Thm, x46 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x45, x46))(x47, x48)
    }
  })
  let t43 = @ssreflect.thm_tac(fn(x41 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x42 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x39 : @kernel.Thm, x40 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x39, x40))(x41, x42)
    }
  })
  let t51 = @list.List([@tactics.then_tac(@tactics.then_tac((x44 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t43, x44), (x50 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t49, x50)), @ssreflect.done_tac)])
  thm_store.set("addn1", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(n : Num) + 1 == SUC(n)"), t51))
}

///|
/// addnA
fn step_15() -> Unit raise {
  let t69 = @ssreflect.thm_tac(fn(x67 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x68 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x65 : @kernel.Thm, x66 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x65, x66))(x67, x68)
    }
  })
  let t63 = @ssreflect.thm_tac(fn(x61 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x62 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x59 : @kernel.Thm, x60 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x59, x60))(x61, x62)
    }
  })
  let t52 = @list.List([@term_syntax.parse_term("(m : Num) + (p : Num)")])
  let t57 = @ssreflect.thm_tac(fn(x55 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x56 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x53 : @kernel.Thm, x54 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t52, x53, x54))(x55, x56)
    }
  })
  let t71 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x58 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t57, x58), (x64 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnCA", @list.List([thm_store.get("addnCA")])), t63, x64)), (x70 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t69, x70)), @ssreflect.done_tac)])
  thm_store.set("addnA", @sections.section_proof(@list.List(["n", "m", "p"]), @term_syntax.parse_term("(n : Num) + ((m : Num) + (p : Num)) == n + m + p"), t71))
}

///|
/// addnAC
fn step_16() -> Unit raise {
  let t79 = @list.List([@term_syntax.parse_term("(p : Num) + (m : Num)")])
  let t84 = @ssreflect.thm_tac(fn(x82 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x83 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x80 : @kernel.Thm, x81 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t79, x80, x81))(x82, x83)
    }
  })
  let t76 = @ssreflect.thm_tac(fn(x74 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x75 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x72 : @kernel.Thm, x73 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x72, x73))(x74, x75)
    }
  })
  let t86 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x78 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x77 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t76, x77), x78)), (x85 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t84, x85)), @ssreflect.done_tac)])
  thm_store.set("addnAC", @sections.section_proof(@list.List(["m", "n", "p"]), @term_syntax.parse_term("(n : Num) + (m : Num) + (p : Num) == n + p + m"), t86))
}

///|
/// addn_eq0
fn step_17() -> Unit raise {
  let t87 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("addn_eq0", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("((m : Num) + (n : Num) == 0) == (m == 0 && n == 0)"), t87))
}

///|
/// eqn_addl
fn step_18() -> Unit raise {
  let t88 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("eqn_addl", @sections.section_proof(@list.List(["p", "m", "n"]), @term_syntax.parse_term("((p : Num) + (m : Num) == p + (n : Num)) == (m == n)"), t88))
}

///|
/// eqn_addr
fn step_19() -> Unit raise {
  let t89 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("eqn_addr", @sections.section_proof(@list.List(["p", "m", "n"]), @term_syntax.parse_term("((m : Num) + (p : Num) == (n : Num) + p) == (m == n)"), t89))
}

///|
/// addnI
fn step_20() -> Unit raise {
  let t103 = @ssreflect.thm_tac(fn(x101 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x102 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x99 : @kernel.Thm, x100 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x99, x100))(x101, x102)
    }
  })
  let t105 = (fn(x90 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x90
    (x98 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addl", @list.List([thm_store.get("eqn_addl")])), fn(x92 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x92
      (x97 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x94 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x94
        (x96 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x96)
      }, x97)
    }, x98)
  })((x104 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t103, x104))
  let t106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["Heq"]))), t105), @ssreflect.done_tac)])
  thm_store.set("addnI", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("(m : Num) + (n1 : Num) == m + (n2 : Num) → n1 == n2"), t106))
}

///|
/// addIn
fn step_21() -> Unit raise {
  let t126 = @tactics.then_tac(@tactics.then_tac((fn(x116 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x116
    (x124 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnI", @list.List([thm_store.get("addnI")])), fn(x118 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x118
      (x123 : @tactics.Goal) => @ssreflect.use_arg_then2(("Heq", @list.List([])), fn(x120 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x120
        (x122 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x122)
      }, x123)
    }, x124)
  })((x125 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x125)), @tactics.beta_tac), @ssreflect.done_tac)
  let t115 = @ssreflect.move_(@list.List(["Heq"]))
  let t107 = @list.List([@term_syntax.parse_term("(_1 : Num) + (m : Num)")])
  let t112 = @ssreflect.thm_tac(fn(x110 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x111 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x108 : @kernel.Thm, x109 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t107, x108, x109))(x110, x111)
    }
  })
  let t127 = @list.List([@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x114 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), (x113 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t112, x113), x114)), t115), t126])
  thm_store.set("addIn", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("(n1 : Num) + (m : Num) == (n2 : Num) + m → n1 == n2"), t127))
}

///|
/// sub0n
fn step_22() -> Unit raise {
  let t128 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("sub0n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("0 - (n : Num) == 0"), t128))
}

///|
/// subn0
fn step_23() -> Unit raise {
  let t129 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("subn0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(n : Num) - 0 == n"), t129))
}

///|
/// subnn
fn step_24() -> Unit raise {
  let t130 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("subnn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, n - n == 0"), t130))
}

///|
/// subSS
fn step_25() -> Unit raise {
  let t131 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("subSS", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, ∀ m : Num, SUC(m) - SUC(n) == m - n"), t131))
}

///|
/// subn_add2l
fn step_26() -> Unit raise {
  let t132 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("subn_add2l", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, p + m - (p + n) == m - n"), t132))
}

///|
/// subn_add2r
fn step_27() -> Unit raise {
  let t147 = @ssreflect.thm_tac(fn(x145 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x146 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x143 : @kernel.Thm, x144 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x143, x144))(x145, x146)
    }
  })
  let t135 = @list.List([@term_syntax.parse_term("(_1 : Num) + (p : Num)")])
  let t140 = @ssreflect.thm_tac(fn(x138 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x139 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x136 : @kernel.Thm, x137 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t135, x136, x137))(x138, x139)
    }
  })
  let t149 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x142 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), (x141 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t140, x141), x142)), (x148 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2l", @list.List([thm_store.get("subn_add2l")])), t147, x148)), @ssreflect.done_tac)
  let t134 = @ssreflect.move_(@list.List(["n"]))
  let t133 = @ssreflect.move_(@list.List(["m"]))
  let t150 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["p"]))), t133), t134), t149])
  thm_store.set("subn_add2r", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, m + p - (n + p) == m - n"), t150))
}

///|
/// addKn
fn step_28() -> Unit raise {
  let t169 = @ssreflect.thm_tac(fn(x167 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x168 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x165 : @kernel.Thm, x166 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x165, x166))(x167, x168)
    }
  })
  let t163 = @ssreflect.thm_tac(fn(x161 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x162 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x159 : @kernel.Thm, x160 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x159, x160))(x161, x162)
    }
  })
  let t151 = @list.List([@term_syntax.parse_term("(n : _)")])
  let t156 = @ssreflect.thm_tac(fn(x154 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x155 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x152 : @kernel.Thm, x153 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([2L]), t151, x152, x153))(x154, x155)
    }
  })
  let t171 = @tactics.then_tac(@tactics.then_tac((x158 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), (x157 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t156, x157), x158), (x164 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2l", @list.List([thm_store.get("subn_add2l")])), t163, x164)), (x170 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn0", @list.List([thm_store.get("subn0")])), t169, x170))
  let t172 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t171), @ssreflect.done_tac)])
  thm_store.set("addKn", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("∀ x : Num, (n : Num) + x - n == x"), t172))
}

///|
/// addnK
fn step_29() -> Unit raise {
  let t191 = @ssreflect.thm_tac(fn(x189 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x190 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x187 : @kernel.Thm, x188 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x187, x188))(x189, x190)
    }
  })
  let t193 = @tactics.then_tac((fn(x174 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x174
    (x182 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), fn(x176 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x176
      (x181 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x178 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x178
        (x180 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x180)
      }, x181)
    }, x182)
  })(@ssreflect.thm_tac(fn(x185 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x186 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x183 : @kernel.Thm, x184 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x183, x184))(x185, x186)
    }
  })), (x192 : @tactics.Goal) => @ssreflect.use_arg_then2(("addKn", @list.List([thm_store.get("addKn")])), t191, x192))
  let t173 = @ssreflect.move_(@list.List(["m"]))
  let t194 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["n"]))), t173), t193), @ssreflect.done_tac)])
  thm_store.set("addnK", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, ∀ x : Num, x + n - n == x"), t194))
}

///|
/// subSnn
fn step_30() -> Unit raise {
  let t206 = @ssreflect.thm_tac(fn(x204 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x205 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x202 : @kernel.Thm, x203 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x202, x203))(x204, x205)
    }
  })
  let t199 = @ssreflect.thm_tac(fn(x197 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x198 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x195 : @kernel.Thm, x196 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x195, x196))(x197, x198)
    }
  })
  let t208 = @list.List([@tactics.then_tac(@tactics.then_tac((x201 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), (x200 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t199, x200), x201), (x207 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnK", @list.List([thm_store.get("addnK")])), t206, x207)), @ssreflect.done_tac)])
  thm_store.set("subSnn", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("SUC((n : Num)) - n == 1"), t208))
}

///|
/// subn_sub
fn step_31() -> Unit raise {
  let t209 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("subn_sub", @sections.section_proof(@list.List(["m", "n", "p"]), @term_syntax.parse_term("(n : Num) - (m : Num) - (p : Num) == n - (m + p)"), t209))
}

///|
/// subnAC
fn step_32() -> Unit raise {
  let t222 = @ssreflect.thm_tac(fn(x220 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x221 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x218 : @kernel.Thm, x219 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x218, x219))(x220, x221)
    }
  })
  let t216 = @ssreflect.thm_tac(fn(x214 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x215 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x212 : @kernel.Thm, x213 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x212, x213))(x214, x215)
    }
  })
  let t224 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x217 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_sub", @list.List([thm_store.get("subn_sub")])), t216, x217)), (x223 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t222, x223))
  let t211 = @ssreflect.move_(@list.List(["p"]))
  let t210 = @ssreflect.move_(@list.List(["n"]))
  let t225 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t210), t211), t224), @ssreflect.done_tac)])
  thm_store.set("subnAC", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m - n - p == m - p - n"), t225))
}

///|
/// predn_sub
fn step_33() -> Unit raise {
  let t237 = @ssreflect.thm_tac(fn(x235 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x236 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x233 : @kernel.Thm, x234 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x233, x234))(x235, x236)
    }
  })
  let t231 = @ssreflect.thm_tac(fn(x229 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x230 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x227 : @kernel.Thm, x228 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x227, x228))(x229, x230)
    }
  })
  let t239 = @tactics.then_tac((x232 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_sub", @list.List([thm_store.get("subn_sub")])), t231, x232), (x238 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn1", @list.List([thm_store.get("addn1")])), t237, x238))
  let t226 = @ssreflect.move_(@list.List(["n"]))
  let t240 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t226), t239), @ssreflect.done_tac)])
  thm_store.set("predn_sub", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m - n - 1 == m - SUC(n)"), t240))
}

///|
/// predn_subS
fn step_34() -> Unit raise {
  let t251 = @ssreflect.thm_tac(fn(x249 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x250 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x247 : @kernel.Thm, x248 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x247, x248))(x249, x250)
    }
  })
  let t245 = @ssreflect.thm_tac(fn(x243 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x244 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x241 : @kernel.Thm, x242 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x241, x242))(x243, x244)
    }
  })
  let t253 = @list.List([@tactics.then_tac(@tactics.then_tac((x246 : @tactics.Goal) => @ssreflect.use_arg_then2(("predn_sub", @list.List([thm_store.get("predn_sub")])), t245, x246), (x252 : @tactics.Goal) => @ssreflect.use_arg_then2(("subSS", @list.List([thm_store.get("subSS")])), t251, x252)), @ssreflect.done_tac)])
  thm_store.set("predn_subS", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, SUC(m) - n - 1 == m - n"), t253))
}

///|
/// ltnS
fn step_35() -> Unit raise {
  let t254 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltnS", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m < SUC(n)) == (m <= n)"), t254))
}

///|
/// leq0n
fn step_36() -> Unit raise {
  let t255 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leq0n", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, 0 <= n"), t255))
}

///|
/// ltn0Sn
fn step_37() -> Unit raise {
  let t256 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltn0Sn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, 0 < SUC(n)"), t256))
}

///|
/// ltn0
fn step_38() -> Unit raise {
  let t257 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltn0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, (n < 0) == false"), t257))
}

///|
/// leqnn
fn step_39() -> Unit raise {
  let t258 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leqnn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, n <= n"), t258))
}

///|
/// ltnSn
fn step_40() -> Unit raise {
  let t259 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltnSn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, n < SUC(n)"), t259))
}

///|
/// eq_leq
fn step_41() -> Unit raise {
  let t273 = @ssreflect.thm_tac(fn(x271 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x272 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x269 : @kernel.Thm, x270 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x269, x270))(x271, x272)
    }
  })
  let t268 = @ssreflect.conv_thm_tac((x261 : @tactics.ThmTactic) => @tactics.disch_then(x261), @ssreflect.thm_tac(fn(x266 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x267 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x264 : @kernel.Thm, x265 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x264, x265))(x266, x267)
    }
  }))
  let t260 = @ssreflect.move_(@list.List(["n"]))
  let t275 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t260), t268), (x274 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t273, x274)), @ssreflect.done_tac)])
  thm_store.set("eq_leq", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m == n → m <= n"), t275))
}

///|
/// leqnSn
fn step_42() -> Unit raise {
  let t276 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leqnSn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, n <= SUC(n)"), t276))
}

///|
/// leq_pred
fn step_43() -> Unit raise {
  let t277 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leq_pred", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, n - 1 <= n"), t277))
}

///|
/// leqSpred
fn step_44() -> Unit raise {
  let t278 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leqSpred", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, n <= SUC(n - 1)"), t278))
}

///|
/// ltn_predK
fn step_45() -> Unit raise {
  let t279 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltn_predK", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → SUC(n - 1) == n"), t279))
}

///|
/// prednK
fn step_46() -> Unit raise {
  let t292 = @tactics.then_tac((fn(x281 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x281
    (x290 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_predK", @list.List([thm_store.get("ltn_predK")])), fn(x283 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg = x283
      (fn(x285 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_1 = x285
        arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("0")))
      })(fn(x287 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x287
        (x289 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x289)
      })
    }, x290)
  })((x291 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x291)), @ssreflect.exact_tac)
  let t280 = @ssreflect.move_(@list.List(["H"]))
  let t293 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["n"]))), t280), t292)])
  thm_store.set("prednK", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, 0 < n → SUC(n - 1) == n"), t293))
}

///|
/// leqNgt
fn step_47() -> Unit raise {
  let t294 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leqNgt", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m <= n) == !(n < m)"), t294))
}

///|
/// ltnNge
fn step_48() -> Unit raise {
  let t300 = @ssreflect.thm_tac(fn(x298 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x299 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x296 : @kernel.Thm, x297 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x296, x297))(x298, x299)
    }
  })
  let t295 = @ssreflect.move_(@list.List(["n"]))
  let t302 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t295), (x301 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t300, x301)), @ssreflect.done_tac)])
  thm_store.set("ltnNge", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m < n) == !(n <= m)"), t302))
}

///|
/// ltnn
fn step_49() -> Unit raise {
  let t313 = @ssreflect.thm_tac(fn(x311 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x312 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x309 : @kernel.Thm, x310 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x309, x310))(x311, x312)
    }
  })
  let t307 = @ssreflect.thm_tac(fn(x305 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x306 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x303 : @kernel.Thm, x304 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x303, x304))(x305, x306)
    }
  })
  let t315 = @tactics.then_tac((x308 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t307, x308), (x314 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t313, x314))
  let t316 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["n"]))), t315), @ssreflect.done_tac)])
  thm_store.set("ltnn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, (n < n) == false"), t316))
}

///|
/// leqn0
fn step_50() -> Unit raise {
  let t317 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leqn0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, (n <= 0) == (n == 0)"), t317))
}

///|
/// lt0n
fn step_51() -> Unit raise {
  let t318 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("lt0n", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, (0 < n) == !(n == 0)"), t318))
}

///|
/// lt0n_neq0
fn step_52() -> Unit raise {
  let t319 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("lt0n_neq0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, 0 < n → !(n == 0)"), t319))
}

///|
/// eqn0Ngt
fn step_53() -> Unit raise {
  let t320 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("eqn0Ngt", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, (n == 0) == !(0 < n)"), t320))
}

///|
/// neq0_lt0n
fn step_54() -> Unit raise {
  let t321 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("neq0_lt0n", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, (n == 0) == false → 0 < n"), t321))
}

///|
/// eqn_leq
fn step_55() -> Unit raise {
  let t322 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("eqn_leq", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m == n) == (m <= n && n <= m)"), t322))
}

///|
/// anti_leq
fn step_56() -> Unit raise {
  let t328 = @ssreflect.thm_tac(fn(x326 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x327 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x324 : @kernel.Thm, x325 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x324, x325))(x326, x327)
    }
  })
  let t323 = @ssreflect.move_(@list.List(["n"]))
  let t331 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t323), (x330 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), (x329 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t328, x329), x330)), @ssreflect.done_tac)])
  thm_store.set("anti_leq", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n && n <= m → m == n"), t331))
}

///|
/// neq_ltn
fn step_57() -> Unit raise {
  let t355 = @ssreflect.thm_tac(fn(x353 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x354 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x351 : @kernel.Thm, x352 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x351, x352))(x353, x354)
    }
  })
  let t358 = @ssreflect.repeat_tactic(1L, 9L, (x357 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), (x356 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t355, x356), x357))
  let t349 = @ssreflect.thm_tac(fn(x347 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x348 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x345 : @kernel.Thm, x346 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x345, x346))(x347, x348)
    }
  })
  let t343 = @ssreflect.thm_tac(fn(x341 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x342 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x339 : @kernel.Thm, x340 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x339, x340))(x341, x342)
    }
  })
  let t337 = @ssreflect.thm_tac(fn(x335 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x336 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x333 : @kernel.Thm, x334 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x333, x334))(x335, x336)
    }
  })
  let t359 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x338 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t337, x338), (x344 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_and", @list.List([@ssrbool.thm("negb_and")])), t343, x344)), (x350 : @tactics.Goal) => @ssreflect.use_arg_then2(("orbC", @list.List([@ssrbool.thm("orbC")])), t349, x350)), t358), @ssreflect.done_tac)
  let t332 = @ssreflect.move_(@list.List(["n"]))
  let t360 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t332), t359])
  thm_store.set("neq_ltn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, !(m == n) == (m < n || n < m)"), t360))
}

///|
/// leq_eqVlt
fn step_58() -> Unit raise {
  let t361 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leq_eqVlt", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("((m : Num) <= (n : Num)) == (m == n || m < n)"), t361))
}

///|
/// eq_sym
fn step_59() -> Unit raise {
  let t364 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x363 : @tactics.Goal) => @ssreflect.use_arg_then2(("EQ_SYM_EQ", @list.List([@theorems.thm("EQ_SYM_EQ")])), (x362 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x362), x363), @ssreflect.clear_assumption("EQ_SYM_EQ")), @tactics.beta_tac), @ssreflect.done_tac)])
  thm_store.set("eq_sym", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ x : A, ∀ y : A, (x == y) == (y == x)"), t364))
}

///|
/// ltn_neqAle
fn step_60() -> Unit raise {
  let t391 = @list.List([@term_syntax.parse_term("(n : _) == (m : _)")])
  let t396 = @ssreflect.thm_tac(fn(x394 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x395 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x392 : @kernel.Thm, x393 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t391, x392, x393))(x394, x395)
    }
  })
  let t388 = @ssreflect.thm_tac(fn(x386 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x387 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x384 : @kernel.Thm, x385 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x384, x385))(x386, x387)
    }
  })
  let t382 = @ssreflect.thm_tac(fn(x380 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x381 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x378 : @kernel.Thm, x379 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x378, x379))(x380, x381)
    }
  })
  let t376 = @ssreflect.thm_tac(fn(x374 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x375 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x372 : @kernel.Thm, x373 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x372, x373))(x374, x375)
    }
  })
  let t370 = @ssreflect.thm_tac(fn(x368 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x369 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x366 : @kernel.Thm, x367 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x366, x367))(x368, x369)
    }
  })
  let t398 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x371 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t370, x371), (x377 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_eqVlt", @list.List([thm_store.get("leq_eqVlt")])), t376, x377)), (x383 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_or", @list.List([@ssrbool.thm("negb_or")])), t382, x383)), (x390 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), (x389 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t388, x389), x390)), (x397 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_sym", @list.List([thm_store.get("eq_sym")])), t396, x397)), @ssreflect.done_tac)
  let t365 = @ssreflect.move_(@list.List(["n"]))
  let t399 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t365), t398])
  thm_store.set("ltn_neqAle", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m < n) == (!(m == n) && m <= n)"), t399))
}

///|
/// leq_trans
fn step_61() -> Unit raise {
  let t400 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leq_trans", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ p : Num, m <= n → n <= p → m <= p"), t400))
}

///|
/// ltE
fn step_62() -> Unit raise {
  let t401 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltE", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, ∀ m : Num, (n < m) == (SUC(n) <= m)"), t401))
}

///|
/// leqSS
fn step_63() -> Unit raise {
  let t402 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leqSS", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, ∀ m : Num, (SUC(n) <= SUC(m)) == (n <= m)"), t402))
}

///|
/// leq_ltn_trans
fn step_64() -> Unit raise {
  let t422 = @ssreflect.thm_tac(fn(x420 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x421 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x418 : @kernel.Thm, x419 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x418, x419))(x420, x421)
    }
  })
  let t416 = @tactics.disch_then(fn(x414 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x415 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x414, x415)
    }
  })
  let t417 = @tactics.then_tac(@tactics.then_tac((x413 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), (x412 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x412), x413), @ssreflect.clear_assumption("leq_trans")), t416)
  let t410 = @ssreflect.thm_tac(fn(x408 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x409 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x406 : @kernel.Thm, x407 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x406, x407))(x408, x409)
    }
  })
  let t424 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x411 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t410, x411)), t417), (x423 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqSS", @list.List([thm_store.get("leqSS")])), t422, x423)), @ssreflect.done_tac), @ssreflect.done_tac)
  let t405 = @ssreflect.move_(@list.List(["Hmn"]))
  let t404 = @ssreflect.move_(@list.List(["p"]))
  let t403 = @ssreflect.move_(@list.List(["m"]))
  let t425 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["n"]))), t403), t404), t405), t424])
  thm_store.set("leq_ltn_trans", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ p : Num, m <= n → n < p → m < p"), t425))
}

///|
/// ltn_leq_trans
fn step_65() -> Unit raise {
  let t426 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltn_leq_trans", @sections.section_proof(@list.List(["n", "m", "p"]), @term_syntax.parse_term("(m : Num) < (n : Num) → n <= (p : Num) → m < p"), t426))
}

///|
/// ltnW
fn step_66() -> Unit raise {
  let t444 = @ssreflect.thm_tac(fn(x442 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x443 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x440 : @kernel.Thm, x441 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x440, x441))(x442, x443)
    }
  })
  let t438 = @tactics.disch_then(fn(x436 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x437 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x436, x437)
    }
  })
  let t439 = @tactics.then_tac(@tactics.then_tac((x435 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), (x434 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x434), x435), @ssreflect.clear_assumption("leq_trans")), t438)
  let t432 = @ssreflect.thm_tac(fn(x430 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x431 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x428 : @kernel.Thm, x429 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x428, x429))(x430, x431)
    }
  })
  let t427 = @ssreflect.move_(@list.List(["n"]))
  let t446 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t427), (x433 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t432, x433)), t439), (x445 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnSn", @list.List([thm_store.get("leqnSn")])), t444, x445)), @ssreflect.done_tac)])
  thm_store.set("ltnW", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → m <= n"), t446))
}

///|
/// leqW
fn step_67() -> Unit raise {
  let t465 = @ssreflect.thm_tac(fn(x463 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x464 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x461 : @kernel.Thm, x462 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x461, x462))(x463, x464)
    }
  })
  let t459 = @ssreflect.thm_tac(fn(x457 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x458 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x455 : @kernel.Thm, x456 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x455, x456))(x457, x458)
    }
  })
  let t467 = @tactics.then_tac((x460 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t459, x460), (x466 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqSS", @list.List([thm_store.get("leqSS")])), t465, x466))
  let t453 = @tactics.disch_then(fn(x451 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x452 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x451, x452)
    }
  })
  let t454 = @tactics.then_tac(@tactics.then_tac((x450 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), (x449 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x449), x450), @ssreflect.clear_assumption("ltnW")), t453)
  let t448 = @ssreflect.move_(@list.List(["le_mn"]))
  let t447 = @ssreflect.move_(@list.List(["n"]))
  let t468 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t447), t448), t454), t467), @ssreflect.done_tac)])
  thm_store.set("leqW", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → m <= SUC(n)"), t468))
}

///|
/// ltn_trans
fn step_68() -> Unit raise {
  let t495 = @ssreflect.thm_tac(fn(x493 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x494 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x491 : @kernel.Thm, x492 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x491, x492))(x493, x494)
    }
  })
  let t490 = @tactics.disch_then(fn(x488 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x489 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x488, x489)
    }
  })
  let t498 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x487 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), (x486 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x486), x487), @ssreflect.clear_assumption("leq_trans")), t490), (x497 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), (x496 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t495, x496), x497)), @ssreflect.done_tac)
  let t484 = @ssreflect.thm_tac(fn(x482 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x483 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x480 : @kernel.Thm, x481 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x480, x481))(x482, x483)
    }
  })
  let t499 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x472 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x472
    let t478 = @ssreflect.thm_tac((x477 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x474 : @kernel.Thm) => @tactics.mp_tac(x474), x477))
    (x479 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), t478, x479)
  }), @tactics.beta_tac), (x485 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t484, x485))
  let t471 = @ssreflect.move_(@list.List(["lt_mn"]))
  let t470 = @ssreflect.move_(@list.List(["p"]))
  let t469 = @ssreflect.move_(@list.List(["m"]))
  let t500 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["n"]))), t469), t470), t471), t499, t498])
  thm_store.set("ltn_trans", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ p : Num, m < n → n < p → m < p"), t500))
}

///|
/// geqE
fn step_69() -> Unit raise {
  let t501 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("geqE", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m >= n) == (n <= m)"), t501))
}

///|
/// gtE
fn step_70() -> Unit raise {
  thm_store.set("gtE", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("((m : Num) > (n : Num)) == (n < m)"), @list.List([@ssreflect.arith_tac])))
}

///|
/// leq_total
fn step_71() -> Unit raise {
  let t519 = @tactics.then_tac(@tactics.then_tac((x518 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), (x517 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x517), x518), @ssreflect.clear_assumption("ltnW")), @ssreflect.exact_tac)
  let t516 = @ssreflect.move_(@list.List(["lt_nm"]))
  let t513 = @ssreflect.thm_tac(fn(x511 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x512 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x509 : @kernel.Thm, x510 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x509, x510))(x511, x512)
    }
  })
  let t506 = @ssreflect.thm_tac(fn(x504 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x505 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x502 : @kernel.Thm, x503 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x502, x503))(x504, x505)
    }
  })
  let t520 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x508 : @tactics.Goal) => @ssreflect.use_arg_then2(("implyNb", @list.List([@ssrbool.thm("implyNb")])), (x507 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t506, x507), x508), (x515 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), (x514 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t513, x514), x515)), t516), t519), @ssreflect.done_tac)])
  thm_store.set("leq_total", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) <= (n : Num) || n <= m"), t520))
}

///|
/// leqP
fn step_72() -> Unit raise {
  let t521 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leqP", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) <= (n : Num) || n < m"), t521))
}

///|
/// ltnP
fn step_73() -> Unit raise {
  let t522 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltnP", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) < (n : Num) || n <= m"), t522))
}

///|
/// posnP
fn step_74() -> Unit raise {
  let t523 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("posnP", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(n : Num) == 0 || 0 < n"), t523))
}

///|
/// ltngtP
fn step_75() -> Unit raise {
  let t524 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltngtP", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) < (n : Num) || n < m || m == n"), t524))
}

///|
/// leq_add2l
fn step_76() -> Unit raise {
  let t525 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leq_add2l", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, (p + m <= p + n) == (m <= n)"), t525))
}

///|
/// ltn_add2l
fn step_77() -> Unit raise {
  let t545 = @ssreflect.thm_tac(fn(x543 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x544 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x541 : @kernel.Thm, x542 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x541, x542))(x543, x544)
    }
  })
  let t538 = @ssreflect.thm_tac(fn(x536 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x537 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x534 : @kernel.Thm, x535 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x534, x535))(x536, x537)
    }
  })
  let t532 = @ssreflect.thm_tac(fn(x530 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x531 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x528 : @kernel.Thm, x529 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x528, x529))(x530, x531)
    }
  })
  let t547 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x533 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t532, x533)), (x540 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnS", @list.List([thm_store.get("addnS")])), (x539 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t538, x539), x540)), (x546 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2l", @list.List([thm_store.get("leq_add2l")])), t545, x546)), @ssreflect.done_tac)
  let t527 = @ssreflect.move_(@list.List(["n"]))
  let t526 = @ssreflect.move_(@list.List(["m"]))
  let t548 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["p"]))), t526), t527), t547])
  thm_store.set("ltn_add2l", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, (p + m < p + n) == (m < n)"), t548))
}

///|
/// leq_add2r
fn step_78() -> Unit raise {
  let t568 = @ssreflect.thm_tac(fn(x566 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x567 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x564 : @kernel.Thm, x565 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x564, x565))(x566, x567)
    }
  })
  let t562 = @ssreflect.thm_tac(fn(x560 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x561 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x558 : @kernel.Thm, x559 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x558, x559))(x560, x561)
    }
  })
  let t570 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (fn(x549 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x549
    (x557 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), fn(x551 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x551
      (x556 : @tactics.Goal) => @ssreflect.use_arg_then2(("p", @list.List([])), fn(x553 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x553
        (x555 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x555)
      }, x556)
    }, x557)
  })((x563 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t562, x563))), (x569 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2l", @list.List([thm_store.get("leq_add2l")])), t568, x569)), @ssreflect.done_tac)])
  thm_store.set("leq_add2r", @sections.section_proof(@list.List(["p", "m", "n"]), @term_syntax.parse_term("((m : Num) + (p : Num) <= (n : Num) + p) == (m <= n)"), t570))
}

///|
/// ltn_add2r
fn step_79() -> Unit raise {
  let t590 = @ssreflect.thm_tac(fn(x588 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x589 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x586 : @kernel.Thm, x587 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x586, x587))(x588, x589)
    }
  })
  let t583 = @ssreflect.thm_tac(fn(x581 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x582 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x579 : @kernel.Thm, x580 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x579, x580))(x581, x582)
    }
  })
  let t577 = @ssreflect.thm_tac(fn(x575 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x576 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x573 : @kernel.Thm, x574 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x573, x574))(x575, x576)
    }
  })
  let t592 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x578 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t577, x578)), (x585 : @tactics.Goal) => @ssreflect.use_arg_then2(("addSn", @list.List([thm_store.get("addSn")])), (x584 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t583, x584), x585)), (x591 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2r", @list.List([thm_store.get("leq_add2r")])), t590, x591)), @ssreflect.done_tac)
  let t572 = @ssreflect.move_(@list.List(["n"]))
  let t571 = @ssreflect.move_(@list.List(["m"]))
  let t593 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["p"]))), t571), t572), t592])
  thm_store.set("ltn_add2r", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, (m + p < n + p) == (m < n)"), t593))
}

///|
/// leq_add
fn step_80() -> Unit raise {
  let t623 = @ssreflect.thm_tac(fn(x621 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x622 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x619 : @kernel.Thm, x620 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x619, x620))(x621, x622)
    }
  })
  let t617 = @ssreflect.thm_tac(fn(x615 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x616 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x613 : @kernel.Thm, x614 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x613, x614))(x615, x616)
    }
  })
  let t625 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x599 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x599
    (x608 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), fn(x601 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg = x601
      (fn(x603 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_1 = x603
        arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m1 : Num) + (n2 : Num)")))
      })(fn(x605 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x605
        (x607 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x607)
      })
    }, x608)
  })(@ssreflect.thm_tac(fn(x611 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x612 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x609 : @kernel.Thm, x610 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x609, x610))(x611, x612)
    }
  })), (x618 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2l", @list.List([thm_store.get("leq_add2l")])), t617, x618)), (x624 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2r", @list.List([thm_store.get("leq_add2r")])), t623, x624)), @ssreflect.done_tac)
  let t598 = @ssreflect.move_(@list.List(["le_mn2"]))
  let t597 = @ssreflect.move_(@list.List(["le_mn1"]))
  let t596 = @ssreflect.move_(@list.List(["n2"]))
  let t595 = @ssreflect.move_(@list.List(["n1"]))
  let t594 = @ssreflect.move_(@list.List(["m2"]))
  let t626 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m1"]))), t594), t595), t596), t597), t598), t625])
  thm_store.set("leq_add", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m1 : Num, ∀ m2 : Num, ∀ n1 : Num, ∀ n2 : Num, m1 <= n1 → m2 <= n2 → m1 + m2 <= n1 + n2"), t626))
}

///|
/// leq_addr
fn step_81() -> Unit raise {
  let t646 = @ssreflect.thm_tac(fn(x644 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x645 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x642 : @kernel.Thm, x643 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x642, x643))(x644, x645)
    }
  })
  let t640 = @ssreflect.thm_tac(fn(x638 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x639 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x636 : @kernel.Thm, x637 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x636, x637))(x638, x639)
    }
  })
  let t628 = @list.List([@term_syntax.parse_term("(n : _)")])
  let t633 = @ssreflect.thm_tac(fn(x631 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x632 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x629 : @kernel.Thm, x630 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([1L]), t628, x629, x630))(x631, x632)
    }
  })
  let t648 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x635 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), (x634 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t633, x634), x635), (x641 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2l", @list.List([thm_store.get("leq_add2l")])), t640, x641)), (x647 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq0n", @list.List([thm_store.get("leq0n")])), t646, x647)), @ssreflect.done_tac)
  let t627 = @ssreflect.move_(@list.List(["n"]))
  let t649 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t627), t648])
  thm_store.set("leq_addr", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, n <= n + m"), t649))
}

///|
/// leq_addl
fn step_82() -> Unit raise {
  let t660 = @ssreflect.thm_tac(fn(x658 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x659 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x656 : @kernel.Thm, x657 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x656, x657))(x658, x659)
    }
  })
  let t654 = @ssreflect.thm_tac(fn(x652 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x653 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x650 : @kernel.Thm, x651 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x650, x651))(x652, x653)
    }
  })
  let t662 = @list.List([@tactics.then_tac(@tactics.then_tac((x655 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t654, x655), (x661 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_addr", @list.List([thm_store.get("leq_addr")])), t660, x661)), @ssreflect.done_tac)])
  thm_store.set("leq_addl", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, n <= m + n"), t662))
}

///|
/// ltn_addr
fn step_83() -> Unit raise {
  let t690 = @ssreflect.thm_tac(fn(x688 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x689 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x686 : @kernel.Thm, x687 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x686, x687))(x688, x689)
    }
  })
  let t684 = @ssreflect.conv_thm_tac((x677 : @tactics.ThmTactic) => @tactics.disch_then(x677), @ssreflect.thm_tac(fn(x682 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x683 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x680 : @kernel.Thm, x681 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x680, x681))(x682, x683)
    }
  }))
  let t685 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x669 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x669
    let t675 = @ssreflect.thm_tac((x674 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x671 : @kernel.Thm) => @tactics.mp_tac(x671), x674))
    (x676 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), t675, x676)
  }), @tactics.beta_tac), t684)
  let t667 = @ssreflect.thm_tac(fn(x665 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x666 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x663 : @kernel.Thm, x664 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x663, x664))(x665, x666)
    }
  })
  let t692 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x668 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t667, x668)), t685), (x691 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_addr", @list.List([thm_store.get("leq_addr")])), t690, x691))])
  thm_store.set("ltn_addr", @sections.section_proof(@list.List(["m", "n", "p"]), @term_syntax.parse_term("(m : Num) < (n : Num) → m < n + (p : Num)"), t692))
}

///|
/// ltn_addl
fn step_84() -> Unit raise {
  let t693 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("ltn_addl", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m < n → m < p + n"), t693))
}

///|
/// addn_gt0
fn step_85() -> Unit raise {
  let t712 = @ssreflect.thm_tac(fn(x710 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x711 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x708 : @kernel.Thm, x709 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x708, x709))(x710, x711)
    }
  })
  let t705 = @ssreflect.thm_tac(fn(x703 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x704 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x701 : @kernel.Thm, x702 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x701, x702))(x703, x704)
    }
  })
  let t699 = @ssreflect.thm_tac(fn(x697 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x698 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x695 : @kernel.Thm, x696 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x695, x696))(x697, x698)
    }
  })
  let t714 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x700 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt0n", @list.List([thm_store.get("lt0n")])), t699, x700)), (x707 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_and", @list.List([@ssrbool.thm("negb_and")])), (x706 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t705, x706), x707)), (x713 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_eq0", @list.List([thm_store.get("addn_eq0")])), t712, x713)), @ssreflect.done_tac)
  let t694 = @ssreflect.move_(@list.List(["n"]))
  let t715 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t694), t714])
  thm_store.set("addn_gt0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (0 < m + n) == (0 < m || 0 < n)"), t715))
}

///|
/// subn_gt0
fn step_86() -> Unit raise {
  let t716 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("subn_gt0", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(0 < (n : Num) - (m : Num)) == (m < n)"), t716))
}

///|
/// subn_eq0
fn step_87() -> Unit raise {
  let t717 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("subn_eq0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m - n == 0) == (m <= n)"), t717))
}

///|
/// leqE
fn step_88() -> Unit raise {
  let t718 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("leqE", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (m <= n) == (m - n == 0)"), t718))
}

///|
/// leq_sub_add
fn step_89() -> Unit raise {
  let t738 = @ssreflect.thm_tac(fn(x736 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x737 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x734 : @kernel.Thm, x735 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x734, x735))(x736, x737)
    }
  })
  let t732 = @ssreflect.thm_tac(fn(x730 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x731 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x728 : @kernel.Thm, x729 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x728, x729))(x730, x731)
    }
  })
  let t725 = @ssreflect.thm_tac(fn(x723 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x724 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x721 : @kernel.Thm, x722 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x721, x722))(x723, x724)
    }
  })
  let t741 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x727 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_eq0", @list.List([thm_store.get("subn_eq0")])), (x726 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t725, x726), x727), (x733 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_sub", @list.List([thm_store.get("subn_sub")])), t732, x733)), (x740 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqE", @list.List([thm_store.get("leqE")])), (x739 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t738, x739), x740)), @ssreflect.done_tac)
  let t720 = @ssreflect.move_(@list.List(["p"]))
  let t719 = @ssreflect.move_(@list.List(["n"]))
  let t742 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t719), t720), t741])
  thm_store.set("leq_sub_add", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m - n <= p) == (m <= n + p)"), t742))
}

///|
/// leq_subr
fn step_90() -> Unit raise {
  let t753 = @ssreflect.thm_tac(fn(x751 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x752 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x749 : @kernel.Thm, x750 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x749, x750))(x751, x752)
    }
  })
  let t747 = @ssreflect.thm_tac(fn(x745 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x746 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x743 : @kernel.Thm, x744 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x743, x744))(x745, x746)
    }
  })
  let t755 = @list.List([@tactics.then_tac(@tactics.then_tac((x748 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub_add", @list.List([thm_store.get("leq_sub_add")])), t747, x748), (x754 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_addl", @list.List([thm_store.get("leq_addl")])), t753, x754)), @ssreflect.done_tac)])
  thm_store.set("leq_subr", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, n - m <= n"), t755))
}

///|
/// subnKC
fn step_91() -> Unit raise {
  let t756 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("subnKC", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → m + (n - m) == n"), t756))
}

///|
/// subnK
fn step_92() -> Unit raise {
  let t765 = @tactics.then_tac(@tactics.then_tac((x764 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnKC", @list.List([thm_store.get("subnKC")])), (x763 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x763), x764), @ssreflect.clear_assumption("subnKC")), @ssreflect.exact_tac)
  let t761 = @ssreflect.thm_tac(fn(x759 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x760 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x757 : @kernel.Thm, x758 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x757, x758))(x759, x760)
    }
  })
  let t766 = @list.List([@tactics.then_tac(@tactics.then_tac((x762 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t761, x762), t765), @ssreflect.done_tac)])
  thm_store.set("subnK", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → n - m + m == n"), t766))
}

///|
/// addn_subA
fn step_93() -> Unit raise {
  let t795 = @ssreflect.thm_tac(fn(x793 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x794 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x791 : @kernel.Thm, x792 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x791, x792))(x793, x794)
    }
  })
  let t789 = @ssreflect.thm_tac(fn(x787 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x788 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x785 : @kernel.Thm, x786 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x785, x786))(x787, x788)
    }
  })
  let t783 = @ssreflect.thm_tac(fn(x781 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x782 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x779 : @kernel.Thm, x780 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([2L]), @list.List([]), x779, x780))(x781, x782)
    }
  })
  let t797 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x770 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x770
    (x778 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), fn(x772 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x772
      (x777 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_pn", @list.List([])), fn(x774 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x774
        (x776 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x776)
      }, x777)
    }, x778)
  })((x784 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t783, x784)), (x790 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), t789, x790)), (x796 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnK", @list.List([thm_store.get("addnK")])), t795, x796)), @ssreflect.done_tac)
  let t769 = @ssreflect.move_(@list.List(["le_pn"]))
  let t768 = @ssreflect.move_(@list.List(["p"]))
  let t767 = @ssreflect.move_(@list.List(["n"]))
  let t798 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t767), t768), t769), t797])
  thm_store.set("addn_subA", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, p <= n → m + (n - p) == m + n - p"), t798))
}

///|
/// subn_subA
fn step_94() -> Unit raise {
  let t821 = @ssreflect.thm_tac(fn(x819 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x820 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x817 : @kernel.Thm, x818 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x817, x818))(x819, x820)
    }
  })
  let t815 = @ssreflect.thm_tac(fn(x813 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x814 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x811 : @kernel.Thm, x812 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([2L]), @list.List([]), x811, x812))(x813, x814)
    }
  })
  let t823 = @tactics.then_tac(@tactics.then_tac((fn(x802 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x802
    (x810 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), fn(x804 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x804
      (x809 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_pn", @list.List([])), fn(x806 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x806
        (x808 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x808)
      }, x809)
    }, x810)
  })((x816 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t815, x816)), (x822 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2r", @list.List([thm_store.get("subn_add2r")])), t821, x822)), @ssreflect.done_tac)
  let t801 = @ssreflect.move_(@list.List(["le_pn"]))
  let t800 = @ssreflect.move_(@list.List(["p"]))
  let t799 = @ssreflect.move_(@list.List(["n"]))
  let t824 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t799), t800), t801), t823])
  thm_store.set("subn_subA", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, p <= n → m - (n - p) == m + p - n"), t824))
}

///|
/// subKn
fn step_95() -> Unit raise {
  let t853 = @ssreflect.thm_tac(fn(x851 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x852 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x849 : @kernel.Thm, x850 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x849, x850))(x851, x852)
    }
  })
  let t848 = @ssreflect.conv_thm_tac((x841 : @tactics.ThmTactic) => @tactics.disch_then(x841), @ssreflect.thm_tac(fn(x846 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x847 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x844 : @kernel.Thm, x845 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x844, x845))(x846, x847)
    }
  }))
  let t855 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x826 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x826
    (fn(x828 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac = x828
      (x836 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_subA", @list.List([thm_store.get("subn_subA")])), fn(x830 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x830
        (x835 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x832 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x832
          (x834 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x834)
        }, x835)
      }, x836)
    })(@ssreflect.thm_tac((x840 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x837 : @kernel.Thm) => @tactics.mp_tac(x837), x840)))
  }), @tactics.beta_tac), t848), (x854 : @tactics.Goal) => @ssreflect.use_arg_then2(("addKn", @list.List([thm_store.get("addKn")])), t853, x854)), @ssreflect.done_tac)
  let t825 = @ssreflect.move_(@list.List(["n"]))
  let t856 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t825), t855])
  thm_store.set("subKn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → n - (n - m) == m"), t856))
}

///|
/// leq_subS
fn step_96() -> Unit raise {
  let t896 = @ssreflect.thm_tac(fn(x894 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x895 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x892 : @kernel.Thm, x893 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x892, x893))(x894, x895)
    }
  })
  let t898 = @tactics.then_tac((x897 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t896, x897), @ssreflect.done_tac)
  let t888 = @ssreflect.thm_tac(fn(x886 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x887 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x884 : @kernel.Thm, x885 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x884, x885))(x886, x887)
    }
  })
  let t890 = @ssreflect.conv_thm_tac((x881 : @tactics.ThmTactic) => @tactics.disch_then(x881), (x889 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t888, x889))
  let t891 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x865 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x865
    (fn(x867 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac = x867
      (x876 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_subA", @list.List([thm_store.get("addn_subA")])), fn(x869 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let fst_arg = x869
        (fn(x871 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
          let arg_tac_1 = x871
          arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("1")))
        })(fn(x873 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x873
          (x875 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x875)
        })
      }, x876)
    })(@ssreflect.thm_tac((x880 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x877 : @kernel.Thm) => @tactics.mp_tac(x877), x880)))
  }), @tactics.beta_tac), t890)
  let t862 = @ssreflect.thm_tac(fn(x860 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x861 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x858 : @kernel.Thm, x859 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x858, x859))(x860, x861)
    }
  })
  let t899 = @tactics.then_tac((x864 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), (x863 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t862, x863), x864), t891)
  let t857 = @ssreflect.move_(@list.List(["n"]))
  let t900 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t857), t899, t898])
  thm_store.set("leq_subS", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → SUC(n) - m == SUC(n - m)"), t900))
}

///|
/// ltn_subS
fn step_97() -> Unit raise {
  let t922 = @ssreflect.thm_tac(fn(x920 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x921 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x918 : @kernel.Thm, x919 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x918, x919))(x920, x921)
    }
  })
  let t917 = @tactics.try_tac(@ssreflect.done_tac)
  let t914 = @ssreflect.thm_tac(fn(x912 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x913 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x910 : @kernel.Thm, x911 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x910, x911))(x912, x913)
    }
  })
  let t916 = @ssreflect.repeat_tactic(0L, 10L, (x915 : @tactics.Goal) => @ssreflect.use_arg_then2(("subSS", @list.List([thm_store.get("subSS")])), t914, x915))
  let t907 = @ssreflect.thm_tac(fn(x905 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x906 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x903 : @kernel.Thm, x904 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x903, x904))(x905, x906)
    }
  })
  let t925 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x909 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_subS", @list.List([thm_store.get("leq_subS")])), (x908 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t907, x908), x909), t916), t917), (x924 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), (x923 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t922, x923), x924))
  let t902 = @ssreflect.move_(@list.List(["lt_mn"]))
  let t901 = @ssreflect.move_(@list.List(["n"]))
  let t926 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t901), t902), t925), @ssreflect.done_tac)])
  thm_store.set("ltn_subS", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → n - m == SUC(n - SUC(m))"), t926))
}

///|
/// leq_sub2r
fn step_98() -> Unit raise {
  let t961 = @ssreflect.thm_tac(fn(x959 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x960 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x957 : @kernel.Thm, x958 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x957, x958))(x959, x960)
    }
  })
  let t954 = @ssreflect.thm_tac(fn(x952 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x953 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x950 : @kernel.Thm, x951 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x950, x951))(x952, x953)
    }
  })
  let t949 = (fn(x936 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x936
    (x944 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), fn(x938 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x938
      (x943 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_mn", @list.List([])), fn(x940 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x940
        (x942 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x942)
      }, x943)
    }, x944)
  })(@ssreflect.thm_tac(fn(x947 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x948 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x945 : @kernel.Thm, x946 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x945, x946))(x947, x948)
    }
  }))
  let t934 = @ssreflect.thm_tac(fn(x932 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x933 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x930 : @kernel.Thm, x931 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x930, x931))(x932, x933)
    }
  })
  let t963 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x935 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub_add", @list.List([thm_store.get("leq_sub_add")])), t934, x935), t949), (x956 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub_add", @list.List([thm_store.get("leq_sub_add")])), (x955 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t954, x955), x956)), (x962 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t961, x962)), @ssreflect.done_tac)
  let t929 = @ssreflect.move_(@list.List(["le_mn"]))
  let t928 = @ssreflect.move_(@list.List(["n"]))
  let t927 = @ssreflect.move_(@list.List(["m"]))
  let t964 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["p"]))), t927), t928), t929), t963])
  thm_store.set("leq_sub2r", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, m <= n → m - p <= n - p"), t964))
}

///|
/// leq_sub2l
fn step_99() -> Unit raise {
  let t1006 = @ssreflect.thm_tac(fn(x1004 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1005 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1002 : @kernel.Thm, x1003 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1002, x1003))(x1004, x1005)
    }
  })
  let t999 = @ssreflect.thm_tac(fn(x997 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x998 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x995 : @kernel.Thm, x996 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x995, x996))(x997, x998)
    }
  })
  let t1008 = @tactics.then_tac((x1001 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub_add", @list.List([thm_store.get("leq_sub_add")])), (x1000 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t999, x1000), x1001), (x1007 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t1006, x1007))
  let t994 = @tactics.disch_then(fn(x992 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x993 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x992, x993)
    }
  })
  let t1009 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x991 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), (x990 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x990), x991), @ssreflect.clear_assumption("leq_trans")), t994), t1008), @ssreflect.done_tac)
  let t987 = @ssreflect.thm_tac(fn(x985 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x986 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x983 : @kernel.Thm, x984 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x983, x984))(x985, x986)
    }
  })
  let t981 = @ssreflect.thm_tac(fn(x979 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x980 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x977 : @kernel.Thm, x978 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x977, x978))(x979, x980)
    }
  })
  let t989 = @tactics.then_tac((fn(x967 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x967
    (x976 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2r", @list.List([thm_store.get("leq_add2r")])), fn(x969 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg = x969
      (fn(x971 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_1 = x971
        arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(p : Num) - (m : Num)")))
      })(fn(x973 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x973
        (x975 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x975)
      })
    }, x976)
  })((x982 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t981, x982)), (x988 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub_add", @list.List([thm_store.get("leq_sub_add")])), t987, x988))
  let t966 = @ssreflect.move_(@list.List(["n"]))
  let t965 = @ssreflect.move_(@list.List(["m"]))
  let t1010 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["p"]))), t965), t966), t989), t1009])
  thm_store.set("leq_sub2l", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, m <= n → p - n <= p - m"), t1010))
}

///|
/// leq_sub2
fn step_100() -> Unit raise {
  let t1048 = @tactics.then_tac(@tactics.then_tac((x1047 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), (x1046 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x1046), x1047), @ssreflect.clear_assumption("leq_trans")), @ssreflect.exact_tac)
  let t1045 = @tactics.then_tac(@tactics.disch_then(fn(x1030 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th_1 = x1030
    (fn(x1032 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_1 = x1032
      (x1040 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub2l", @list.List([thm_store.get("leq_sub2l")])), fn(x1034 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg_1 = x1034
        (x1039 : @tactics.Goal) => @ssreflect.use_arg_then2(("m2", @list.List([])), fn(x1036 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_1 = x1036
          (x1038 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x1038)
        }, x1039)
      }, x1040)
    })(@ssreflect.thm_tac((x1044 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th_1, (x1041 : @kernel.Thm) => @tactics.mp_tac(x1041), x1044)))
  }), @tactics.beta_tac)
  let t1029 = @ssreflect.move_(@list.List(["le_m12"]))
  let t1049 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1014 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x1014
    (fn(x1016 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac = x1016
      (x1024 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub2r", @list.List([thm_store.get("leq_sub2r")])), fn(x1018 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x1018
        (x1023 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1", @list.List([])), fn(x1020 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x1020
          (x1022 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x1022)
        }, x1023)
      }, x1024)
    })(@ssreflect.thm_tac((x1028 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x1025 : @kernel.Thm) => @tactics.mp_tac(x1025), x1028)))
  }), @tactics.beta_tac), t1029), t1045), t1048)
  let t1013 = @ssreflect.move_(@list.List(["n2"]))
  let t1012 = @ssreflect.move_(@list.List(["n1"]))
  let t1011 = @ssreflect.move_(@list.List(["m2"]))
  let t1050 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m1"]))), t1011), t1012), t1013), t1049])
  thm_store.set("leq_sub2", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m1 : Num, ∀ m2 : Num, ∀ n1 : Num, ∀ n2 : Num, m1 <= m2 → n2 <= n1 → m1 - n1 <= m2 - n2"), t1050))
}

///|
/// ltn_sub2r
fn step_101() -> Unit raise {
  let t1102 = @ssreflect.thm_tac(fn(x1100 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1101 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1098 : @kernel.Thm, x1099 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1098, x1099))(x1100, x1101)
    }
  })
  let t1104 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1082 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th_1 = x1082
    (fn(x1084 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac = x1084
      (x1093 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub2r", @list.List([thm_store.get("leq_sub2r")])), fn(x1086 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let fst_arg = x1086
        (fn(x1088 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
          let arg_tac_1 = x1088
          arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("SUC((p : Num))")))
        })(fn(x1090 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x1090
          (x1092 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x1092)
        })
      }, x1093)
    })(@ssreflect.thm_tac((x1097 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th_1, (x1094 : @kernel.Thm) => @tactics.mp_tac(x1094), x1097)))
  }), @tactics.beta_tac), (x1103 : @tactics.Goal) => @ssreflect.use_arg_then2(("subSS", @list.List([thm_store.get("subSS")])), t1102, x1103)), @ssreflect.done_tac)
  let t1079 = @ssreflect.thm_tac(fn(x1077 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1078 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1075 : @kernel.Thm, x1076 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1075, x1076))(x1077, x1078)
    }
  })
  let t1073 = @ssreflect.thm_tac(fn(x1071 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1072 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1069 : @kernel.Thm, x1070 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1069, x1070))(x1071, x1072)
    }
  })
  let t1081 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1074 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t1073, x1074)), (x1080 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqSS", @list.List([thm_store.get("leqSS")])), t1079, x1080))
  let t1068 = @ssreflect.conv_thm_tac((x1061 : @tactics.ThmTactic) => @tactics.disch_then(x1061), @ssreflect.thm_tac(fn(x1066 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1067 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1064 : @kernel.Thm, x1065 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1064, x1065))(x1066, x1067)
    }
  }))
  let t1105 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1053 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x1053
    let t1059 = @ssreflect.thm_tac((x1058 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x1055 : @kernel.Thm) => @tactics.mp_tac(x1055), x1058))
    (x1060 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_subS", @list.List([thm_store.get("ltn_subS")])), t1059, x1060)
  }), @tactics.beta_tac), t1068), t1081)
  let t1052 = @ssreflect.move_(@list.List(["n"]))
  let t1051 = @ssreflect.move_(@list.List(["m"]))
  let t1106 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["p"]))), t1051), t1052), t1105, t1104])
  thm_store.set("ltn_sub2r", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, p < n → m < n → m - p < n - p"), t1106))
}

///|
/// ltn_sub2l
fn step_102() -> Unit raise {
  let t1153 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1138 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th_1 = x1138
    (fn(x1140 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac = x1140
      (x1148 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub2l", @list.List([thm_store.get("leq_sub2l")])), fn(x1142 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x1142
        (x1147 : @tactics.Goal) => @ssreflect.use_arg_then2(("p", @list.List([])), fn(x1144 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x1144
          (x1146 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x1146)
        }, x1147)
      }, x1148)
    })(@ssreflect.thm_tac((x1152 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th_1, (x1149 : @kernel.Thm) => @tactics.mp_tac(x1149), x1152)))
  }), @tactics.beta_tac), @ssreflect.done_tac)
  let t1135 = @ssreflect.thm_tac(fn(x1133 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1134 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1131 : @kernel.Thm, x1132 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1131, x1132))(x1133, x1134)
    }
  })
  let t1129 = @ssreflect.thm_tac(fn(x1127 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1128 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1125 : @kernel.Thm, x1126 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1125, x1126))(x1127, x1128)
    }
  })
  let t1137 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1130 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t1129, x1130)), (x1136 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqSS", @list.List([thm_store.get("leqSS")])), t1135, x1136))
  let t1124 = @ssreflect.conv_thm_tac((x1117 : @tactics.ThmTactic) => @tactics.disch_then(x1117), @ssreflect.thm_tac(fn(x1122 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1123 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1120 : @kernel.Thm, x1121 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1120, x1121))(x1122, x1123)
    }
  }))
  let t1154 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1109 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x1109
    let t1115 = @ssreflect.thm_tac((x1114 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x1111 : @kernel.Thm) => @tactics.mp_tac(x1111), x1114))
    (x1116 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_subS", @list.List([thm_store.get("ltn_subS")])), t1115, x1116)
  }), @tactics.beta_tac), t1124), t1137)
  let t1108 = @ssreflect.move_(@list.List(["n"]))
  let t1107 = @ssreflect.move_(@list.List(["m"]))
  let t1155 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["p"]))), t1107), t1108), t1154, t1153])
  thm_store.set("ltn_sub2l", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ p : Num, ∀ m : Num, ∀ n : Num, m < p → m < n → p - n < p - m"), t1155))
}

///|
/// ltn_add_sub
fn step_103() -> Unit raise {
  let t1168 = @ssreflect.thm_tac(fn(x1166 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1167 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1164 : @kernel.Thm, x1165 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1164, x1165))(x1166, x1167)
    }
  })
  let t1162 = @ssreflect.thm_tac(fn(x1160 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1161 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1158 : @kernel.Thm, x1159 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1158, x1159))(x1160, x1161)
    }
  })
  let t1170 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1163 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t1162, x1163)), (x1169 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_sub_add", @list.List([thm_store.get("leq_sub_add")])), t1168, x1169)), @ssreflect.done_tac)
  let t1157 = @ssreflect.move_(@list.List(["p"]))
  let t1156 = @ssreflect.move_(@list.List(["n"]))
  let t1171 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t1156), t1157), t1170])
  thm_store.set("ltn_add_sub", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m + n < p) == (n < p - m)"), t1171))
}

///|
/// maxn
fn step_104() -> Unit raise {
  thm_store.set("maxn", @pair.new_definition(@term_syntax.parse_term("(maxn : (Num, Num) -> Num)((m : Num), (n : Num)) == (if m < n { n } else { m })")))
}

///|
/// minn
fn step_105() -> Unit raise {
  thm_store.set("minn", @pair.new_definition(@term_syntax.parse_term("(minn : (Num, Num) -> Num)((m : Num), (n : Num)) == (if m < n { m } else { n })")))
}

///|
/// max0n
fn step_106() -> Unit raise {
  let t1176 = @ssreflect.thm_tac(fn(x1174 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1175 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1172 : @kernel.Thm, x1173 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1172, x1173))(x1174, x1175)
    }
  })
  let t1178 = @list.List([@tactics.then_tac(@tactics.then_tac((x1177 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t1176, x1177), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("max0n", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, maxn(0, n) == n"), t1178))
}

///|
/// maxn0
fn step_107() -> Unit raise {
  let t1183 = @ssreflect.thm_tac(fn(x1181 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1182 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1179 : @kernel.Thm, x1180 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1179, x1180))(x1181, x1182)
    }
  })
  let t1185 = @list.List([@tactics.then_tac(@tactics.then_tac((x1184 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t1183, x1184), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("maxn0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, maxn(n, 0) == n"), t1185))
}

///|
/// maxnC
fn step_108() -> Unit raise {
  let t1190 = @ssreflect.thm_tac(fn(x1188 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1189 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1186 : @kernel.Thm, x1187 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1186, x1187))(x1188, x1189)
    }
  })
  let t1192 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1191 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t1190, x1191)), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("maxnC", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, maxn(m, n) == maxn(n, m)"), t1192))
}

///|
/// maxnl
fn step_109() -> Unit raise {
  let t1197 = @ssreflect.thm_tac(fn(x1195 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1196 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1193 : @kernel.Thm, x1194 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1193, x1194))(x1195, x1196)
    }
  })
  let t1199 = @list.List([@tactics.then_tac(@tactics.then_tac((x1198 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t1197, x1198), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("maxnl", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, n <= m → maxn(m, n) == m"), t1199))
}

///|
/// maxnr
fn step_110() -> Unit raise {
  let t1204 = @ssreflect.thm_tac(fn(x1202 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1203 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1200 : @kernel.Thm, x1201 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1200, x1201))(x1202, x1203)
    }
  })
  let t1206 = @list.List([@tactics.then_tac(@tactics.then_tac((x1205 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t1204, x1205), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("maxnr", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → maxn(m, n) == n"), t1206))
}

///|
/// add_sub_maxn
fn step_111() -> Unit raise {
  let t1211 = @ssreflect.thm_tac(fn(x1209 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1210 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1207 : @kernel.Thm, x1208 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1207, x1208))(x1209, x1210)
    }
  })
  let t1213 = @list.List([@tactics.then_tac(@tactics.then_tac((x1212 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t1211, x1212), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("add_sub_maxn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m + (n - m) == maxn(m, n)"), t1213))
}

///|
/// maxnAC
fn step_112() -> Unit raise {
  let t1250 = @ssreflect.thm_tac(fn(x1248 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1249 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1246 : @kernel.Thm, x1247 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1246, x1247))(x1248, x1249)
    }
  })
  let t1243 = @ssreflect.thm_tac(fn(x1241 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1242 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1239 : @kernel.Thm, x1240 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1239, x1240))(x1241, x1242)
    }
  })
  let t1245 = @ssreflect.repeat_tactic(1L, 9L, (x1244 : @tactics.Goal) => @ssreflect.use_arg_then2(("add_sub_maxn", @list.List([thm_store.get("add_sub_maxn")])), t1243, x1244))
  let t1235 = @ssreflect.thm_tac(fn(x1233 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1234 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1231 : @kernel.Thm, x1232 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1231, x1232))(x1233, x1234)
    }
  })
  let t1238 = @ssreflect.repeat_tactic(1L, 9L, (x1237 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_sub", @list.List([thm_store.get("subn_sub")])), (x1236 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1235, x1236), x1237))
  let t1227 = @ssreflect.thm_tac(fn(x1225 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1226 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1223 : @kernel.Thm, x1224 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1223, x1224))(x1225, x1226)
    }
  })
  let t1230 = @ssreflect.repeat_tactic(1L, 9L, (x1229 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x1228 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1227, x1228), x1229))
  let t1220 = @ssreflect.thm_tac(fn(x1218 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1219 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1216 : @kernel.Thm, x1217 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1216, x1217))(x1218, x1219)
    }
  })
  let t1252 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1222 : @tactics.Goal) => @ssreflect.use_arg_then2(("add_sub_maxn", @list.List([thm_store.get("add_sub_maxn")])), (x1221 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1220, x1221), x1222)), t1230), t1238), t1245), (x1251 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t1250, x1251)), @ssreflect.done_tac)
  let t1215 = @ssreflect.move_(@list.List(["p"]))
  let t1214 = @ssreflect.move_(@list.List(["n"]))
  let t1253 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t1214), t1215), t1252])
  thm_store.set("maxnAC", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, maxn(maxn(m, n), p) == maxn(maxn(m, p), n)"), t1253))
}

///|
/// maxnA
fn step_113() -> Unit raise {
  let t1267 = @ssreflect.thm_tac(fn(x1265 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1266 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1263 : @kernel.Thm, x1264 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1263, x1264))(x1265, x1266)
    }
  })
  let t1256 = @list.List([@term_syntax.parse_term("maxn((m : Num), (_1 : Num))")])
  let t1261 = @ssreflect.thm_tac(fn(x1259 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1260 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1257 : @kernel.Thm, x1258 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1256, x1257, x1258))(x1259, x1260)
    }
  })
  let t1269 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1262 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t1261, x1262)), (x1268 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnAC", @list.List([thm_store.get("maxnAC")])), t1267, x1268)), @ssreflect.done_tac)
  let t1255 = @ssreflect.move_(@list.List(["p"]))
  let t1254 = @ssreflect.move_(@list.List(["n"]))
  let t1270 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t1254), t1255), t1269])
  thm_store.set("maxnA", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, maxn(m, maxn(n, p)) == maxn(maxn(m, n), p)"), t1270))
}

///|
/// maxnCA
fn step_114() -> Unit raise {
  let t1279 = @list.List([@term_syntax.parse_term("maxn((m : Num), (_1 : Num))")])
  let t1284 = @ssreflect.thm_tac(fn(x1282 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1283 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1280 : @kernel.Thm, x1281 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1279, x1280, x1281))(x1282, x1283)
    }
  })
  let t1277 = @ssreflect.thm_tac(fn(x1275 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1276 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1273 : @kernel.Thm, x1274 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1273, x1274))(x1275, x1276)
    }
  })
  let t1286 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1278 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnA", @list.List([thm_store.get("maxnA")])), t1277, x1278)), (x1285 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t1284, x1285))
  let t1272 = @ssreflect.move_(@list.List(["p"]))
  let t1271 = @ssreflect.move_(@list.List(["n"]))
  let t1287 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t1271), t1272), t1286), @ssreflect.done_tac)])
  thm_store.set("maxnCA", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, maxn(m, maxn(n, p)) == maxn(n, maxn(m, p))"), t1287))
}

///|
/// eqn_maxr
fn step_115() -> Unit raise {
  let t1320 = @ssreflect.thm_tac(fn(x1318 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1319 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1316 : @kernel.Thm, x1317 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1316, x1317))(x1318, x1319)
    }
  })
  let t1314 = @ssreflect.thm_tac(fn(x1312 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1313 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1310 : @kernel.Thm, x1311 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1310, x1311))(x1312, x1313)
    }
  })
  let t1307 = @ssreflect.thm_tac(fn(x1305 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1306 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1303 : @kernel.Thm, x1304 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1303, x1304))(x1305, x1306)
    }
  })
  let t1295 = @list.List([@term_syntax.parse_term("(n : _)")])
  let t1300 = @ssreflect.thm_tac(fn(x1298 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1299 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1296 : @kernel.Thm, x1297 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([2L]), t1295, x1296, x1297))(x1298, x1299)
    }
  })
  let t1293 = @ssreflect.thm_tac(fn(x1291 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1292 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1289 : @kernel.Thm, x1290 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1289, x1290))(x1291, x1292)
    }
  })
  let t1322 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1294 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t1293, x1294), (x1302 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), (x1301 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1300, x1301), x1302)), (x1309 : @tactics.Goal) => @ssreflect.use_arg_then2(("add_sub_maxn", @list.List([thm_store.get("add_sub_maxn")])), (x1308 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1307, x1308), x1309)), (x1315 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addl", @list.List([thm_store.get("eqn_addl")])), t1314, x1315)), (x1321 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqE", @list.List([thm_store.get("leqE")])), t1320, x1321)), @ssreflect.done_tac)
  let t1288 = @ssreflect.move_(@list.List(["n"]))
  let t1323 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t1288), t1322])
  thm_store.set("eqn_maxr", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (maxn(m, n) == n) == (m <= n)"), t1323))
}

///|
/// eqn_maxl
fn step_116() -> Unit raise {
  let t1350 = @ssreflect.thm_tac(fn(x1348 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1349 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1346 : @kernel.Thm, x1347 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1346, x1347))(x1348, x1349)
    }
  })
  let t1344 = @ssreflect.thm_tac(fn(x1342 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1343 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1340 : @kernel.Thm, x1341 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1340, x1341))(x1342, x1343)
    }
  })
  let t1337 = @ssreflect.thm_tac(fn(x1335 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1336 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1333 : @kernel.Thm, x1334 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1333, x1334))(x1335, x1336)
    }
  })
  let t1325 = @list.List([@term_syntax.parse_term("(m : _)")])
  let t1330 = @ssreflect.thm_tac(fn(x1328 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1329 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1326 : @kernel.Thm, x1327 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([2L]), t1325, x1326, x1327))(x1328, x1329)
    }
  })
  let t1352 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1332 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), (x1331 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1330, x1331), x1332), (x1339 : @tactics.Goal) => @ssreflect.use_arg_then2(("add_sub_maxn", @list.List([thm_store.get("add_sub_maxn")])), (x1338 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1337, x1338), x1339)), (x1345 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addl", @list.List([thm_store.get("eqn_addl")])), t1344, x1345)), (x1351 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqE", @list.List([thm_store.get("leqE")])), t1350, x1351)), @ssreflect.done_tac)
  let t1324 = @ssreflect.move_(@list.List(["n"]))
  let t1353 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t1324), t1352])
  thm_store.set("eqn_maxl", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (maxn(m, n) == m) == (n <= m)"), t1353))
}

///|
/// maxnn
fn step_117() -> Unit raise {
  let t1365 = @ssreflect.thm_tac(fn(x1363 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1364 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1361 : @kernel.Thm, x1362 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1361, x1362))(x1363, x1364)
    }
  })
  let t1360 = @tactics.try_tac(@ssreflect.done_tac)
  let t1358 = @ssreflect.thm_tac(fn(x1356 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1357 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1354 : @kernel.Thm, x1355 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1354, x1355))(x1356, x1357)
    }
  })
  let t1367 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1359 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnl", @list.List([thm_store.get("maxnl")])), t1358, x1359), t1360), (x1366 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t1365, x1366)), @ssreflect.done_tac)
  let t1368 = @list.List([@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["n"]))), t1367])
  thm_store.set("maxnn", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ n : Num, maxn(n, n) == n"), t1368))
}

///|
/// leq_maxr
fn step_118() -> Unit raise {
  let t1473 = (fn(x1459 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac_5 = x1459
    @ssreflect.conv_thm_tac((x1461 : @tactics.ThmTactic) => @tactics.disch_then(x1461), fn(x1464 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_3 = x1464
      (x1469 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1", @list.List([])), fn(x1466 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x1466
        (x1468 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_5, fst_arg_3, snd_arg_3, x1468)
      }, x1469)
    })
  })(@ssreflect.thm_tac((x1470 : @kernel.Thm) => @tactics.mp_tac(x1470)))
  let t1474 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1451 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x1451
    let t1457 = @ssreflect.thm_tac((x1456 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x1453 : @kernel.Thm) => @tactics.mp_tac(x1453), x1456))
    (x1458 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), t1457, x1458)
  }), @tactics.beta_tac), t1473)
  let t1450 = @tactics.disch_then(fn(x1448 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1449 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x1448, x1449)
    }
  })
  let t1475 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1447 : @tactics.Goal) => @ssreflect.use_arg_then2(("contra", @list.List([@ssrbool.thm("contra")])), (x1446 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x1446), x1447), @ssreflect.clear_assumption("contra")), t1450), t1474), @ssreflect.done_tac)
  let t1445 = @tactics.then_tac(@tactics.then_tac((fn(x1434 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_3 = x1434
    (x1443 : @tactics.Goal) => @ssreflect.use_arg_then2(("EXCLUDED_MIDDLE", @list.List([@class.thm("EXCLUDED_MIDDLE")])), fn(x1436 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg_2 = x1436
      (fn(x1438 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_4 = x1438
        arg_tac_4(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m : Num) <= (n1 : Num)")))
      })(fn(x1440 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x1440
        (x1442 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_2, snd_arg_2, x1442)
      })
    }, x1443)
  })((x1444 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x1444)), @ssreflect.case), @ssreflect.simp_tac)
  let t1432 = @ssreflect.thm_tac(fn(x1430 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1431 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1428 : @kernel.Thm, x1429 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1428, x1429))(x1430, x1431)
    }
  })
  let t1426 = @ssreflect.thm_tac(fn(x1424 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1425 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1422 : @kernel.Thm, x1423 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1422, x1423))(x1424, x1425)
    }
  })
  let t1420 = @ssreflect.thm_tac(fn(x1418 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1419 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1416 : @kernel.Thm, x1417 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1416, x1417))(x1418, x1419)
    }
  })
  let t1476 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1421 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t1420, x1421), (x1427 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t1426, x1427)), (x1433 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_n21", @list.List([])), t1432, x1433)), @ssreflect.simp_tac), t1445)
  let t1477 = @tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_n21"])))
  let t1414 = @ssreflect.thm_tac(fn(x1412 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1413 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1410 : @kernel.Thm, x1411 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1410, x1411))(x1412, x1413)
    }
  })
  let t1407 = @ssreflect.thm_tac(fn(x1405 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1406 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1403 : @kernel.Thm, x1404 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1403, x1404))(x1405, x1406)
    }
  })
  let t1401 = @ssreflect.thm_tac(fn(x1399 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1400 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1397 : @kernel.Thm, x1398 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1397, x1398))(x1399, x1400)
    }
  })
  let t1409 = @tactics.then_tac((x1402 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t1401, x1402), (x1408 : @tactics.Goal) => @ssreflect.use_arg_then2(("orbC", @list.List([@ssrbool.thm("orbC")])), t1407, x1408))
  let t1396 = @ssreflect.move_(@list.List(["le_n12"]))
  let t1478 = @tactics.then_tac(@tactics.then_tac(@ssreflect.thenl_last(@tactics.then_tac(@tactics.then_tac((fn(x1378 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x1378
    (fn(x1380 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_2 = x1380
      (x1388 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_total", @list.List([thm_store.get("leq_total")])), fn(x1382 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x1382
        (x1387 : @tactics.Goal) => @ssreflect.use_arg_then2(("n2", @list.List([])), fn(x1384 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x1384
          (x1386 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg, snd_arg, x1386)
        }, x1387)
      }, x1388)
    })(fn(x1389 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x1389
      (x1394 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1", @list.List([])), fn(x1391 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x1391
        (x1393 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x1393)
      }, x1394)
    })
  })((x1395 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x1395)), @ssreflect.case), t1396))(t1409), (x1415 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_n21", @list.List([])), t1414, x1415)), @ssreflect.done_tac)
  let t1371 = @term_syntax.parse_term("(n2 : _)")
  let t1372 = @list.List([@term_syntax.parse_term("(n1 : _)"), t1371])
  let t1373 = @ssreflect.move_(@list.List(["le_n21"]))
  let t1479 = @list.List([(fn(x1369 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x1369
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(n2 : Num) <= (n1 : Num)")))
  })(@ssreflect.term_tac(fn(x1376 : @kernel.Term) -> (@tactics.Tactic) {
    fn(x1377 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1374 : @kernel.Term, x1375 : @tactics.Goal) => @ssreflect.wlog_tac(t1373, t1372, x1374, x1375))(x1376, x1377)
    }
  })), t1478, t1477, t1476, t1475])
  thm_store.set("leq_maxr", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("((m : Num) <= maxn((n1 : Num), (n2 : Num))) == (m <= n1 || m <= n2)"), t1479))
}

///|
/// leq_maxl
fn step_119() -> Unit raise {
  let t1516 = @ssreflect.thm_tac(fn(x1514 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1515 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1512 : @kernel.Thm, x1513 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1512, x1513))(x1514, x1515)
    }
  })
  let t1519 = @ssreflect.repeat_tactic(1L, 9L, (x1518 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), (x1517 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1516, x1517), x1518))
  let t1508 = @ssreflect.thm_tac(fn(x1506 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1507 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1504 : @kernel.Thm, x1505 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1504, x1505))(x1506, x1507)
    }
  })
  let t1511 = @ssreflect.repeat_tactic(1L, 9L, (x1510 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), (x1509 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1508, x1509), x1510))
  let t1502 = @ssreflect.thm_tac(fn(x1500 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1501 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1498 : @kernel.Thm, x1499 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1498, x1499))(x1500, x1501)
    }
  })
  let t1496 = @ssreflect.thm_tac(fn(x1494 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1495 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1492 : @kernel.Thm, x1493 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1492, x1493))(x1494, x1495)
    }
  })
  let t1490 = @ssreflect.thm_tac(fn(x1488 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1489 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1486 : @kernel.Thm, x1487 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1486, x1487))(x1488, x1489)
    }
  })
  let t1484 = @ssreflect.thm_tac(fn(x1482 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1483 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1480 : @kernel.Thm, x1481 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1480, x1481))(x1482, x1483)
    }
  })
  let t1520 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1485 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t1484, x1485), (x1491 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t1490, x1491)), (x1497 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_maxr", @list.List([thm_store.get("leq_maxr")])), t1496, x1497)), (x1503 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_or", @list.List([@ssrbool.thm("negb_or")])), t1502, x1503)), t1511), t1519), @ssreflect.done_tac)])
  thm_store.set("leq_maxl", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("(maxn((n1 : Num), (n2 : Num)) <= (m : Num)) == (n1 <= m && n2 <= m)"), t1520))
}

///|
/// addn_maxl
fn step_120() -> Unit raise {
  let t1540 = @ssreflect.thm_tac(fn(x1538 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1539 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1536 : @kernel.Thm, x1537 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1536, x1537))(x1538, x1539)
    }
  })
  let t1534 = @ssreflect.thm_tac(fn(x1532 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1533 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1530 : @kernel.Thm, x1531 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1530, x1531))(x1532, x1533)
    }
  })
  let t1527 = @ssreflect.thm_tac(fn(x1525 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1526 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1523 : @kernel.Thm, x1524 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1523, x1524))(x1525, x1526)
    }
  })
  let t1542 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1529 : @tactics.Goal) => @ssreflect.use_arg_then2(("add_sub_maxn", @list.List([thm_store.get("add_sub_maxn")])), (x1528 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1527, x1528), x1529)), (x1535 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2r", @list.List([thm_store.get("subn_add2r")])), t1534, x1535)), (x1541 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnAC", @list.List([thm_store.get("addnAC")])), t1540, x1541))
  let t1522 = @ssreflect.move_(@list.List(["n"]))
  let t1521 = @ssreflect.move_(@list.List(["m2"]))
  let t1543 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m1"]))), t1521), t1522), t1542), @ssreflect.done_tac)])
  thm_store.set("addn_maxl", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m1 : Num, ∀ m2 : Num, ∀ n : Num, maxn(m1, m2) + n == maxn(m1 + n, m2 + n)"), t1543))
}

///|
/// addn_maxr
fn step_121() -> Unit raise {
  let t1557 = @ssreflect.thm_tac(fn(x1555 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1556 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1553 : @kernel.Thm, x1554 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1553, x1554))(x1555, x1556)
    }
  })
  let t1546 = @list.List([@term_syntax.parse_term("(m : Num) + (_1 : Num)")])
  let t1551 = @ssreflect.thm_tac(fn(x1549 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1550 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1547 : @kernel.Thm, x1548 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1546, x1547, x1548))(x1549, x1550)
    }
  })
  let t1559 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1552 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t1551, x1552)), (x1558 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_maxl", @list.List([thm_store.get("addn_maxl")])), t1557, x1558))
  let t1545 = @ssreflect.move_(@list.List(["n2"]))
  let t1544 = @ssreflect.move_(@list.List(["n1"]))
  let t1560 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t1544), t1545), t1559), @ssreflect.done_tac)])
  thm_store.set("addn_maxr", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n1 : Num, ∀ n2 : Num, m + maxn(n1, n2) == maxn(m + n1, m + n2)"), t1560))
}

///|
/// min0n
fn step_122() -> Unit raise {
  let t1565 = @ssreflect.thm_tac(fn(x1563 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1564 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1561 : @kernel.Thm, x1562 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1561, x1562))(x1563, x1564)
    }
  })
  let t1567 = @list.List([@tactics.then_tac(@tactics.then_tac((x1566 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t1565, x1566), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("min0n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("minn(0, (n : Num)) == 0"), t1567))
}

///|
/// minn0
fn step_123() -> Unit raise {
  let t1572 = @ssreflect.thm_tac(fn(x1570 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1571 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1568 : @kernel.Thm, x1569 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1568, x1569))(x1570, x1571)
    }
  })
  let t1574 = @list.List([@tactics.then_tac(@tactics.then_tac((x1573 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t1572, x1573), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("minn0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("minn((n : Num), 0) == 0"), t1574))
}

///|
/// minnC
fn step_124() -> Unit raise {
  let t1579 = @ssreflect.thm_tac(fn(x1577 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1578 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1575 : @kernel.Thm, x1576 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1575, x1576))(x1577, x1578)
    }
  })
  let t1581 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1580 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t1579, x1580)), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("minnC", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("minn((m : Num), (n : Num)) == minn(n, m)"), t1581))
}

///|
/// minnr
fn step_125() -> Unit raise {
  let t1586 = @ssreflect.thm_tac(fn(x1584 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1585 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1582 : @kernel.Thm, x1583 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1582, x1583))(x1584, x1585)
    }
  })
  let t1588 = @list.List([@tactics.then_tac(@tactics.then_tac((x1587 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t1586, x1587), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("minnr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(n : Num) <= (m : Num) → minn(m, n) == n"), t1588))
}

///|
/// minnl
fn step_126() -> Unit raise {
  let t1601 = @ssreflect.thm_tac(fn(x1599 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1600 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1597 : @kernel.Thm, x1598 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1597, x1598))(x1599, x1600)
    }
  })
  let t1603 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x1589 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x1589
    let t1595 = @ssreflect.thm_tac((x1594 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x1591 : @kernel.Thm) => @tactics.mp_tac(x1591), x1594))
    (x1596 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnr", @list.List([thm_store.get("minnr")])), t1595, x1596)
  }), @tactics.beta_tac), (x1602 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), t1601, x1602)), @ssreflect.done_tac)])
  thm_store.set("minnl", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) <= (n : Num) → minn(m, n) == m"), t1603))
}

///|
/// addn_min_max
fn step_127() -> Unit raise {
  let t1614 = @ssreflect.thm_tac(fn(x1612 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1613 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1610 : @kernel.Thm, x1611 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1610, x1611))(x1612, x1613)
    }
  })
  let t1608 = @ssreflect.thm_tac(fn(x1606 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1607 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1604 : @kernel.Thm, x1605 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1604, x1605))(x1606, x1607)
    }
  })
  let t1616 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1609 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t1608, x1609), (x1615 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t1614, x1615)), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("addn_min_max", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("minn((m : Num), (n : Num)) + maxn(m, n) == m + n"), t1616))
}

///|
/// minn_to_maxn
fn step_128() -> Unit raise {
  let t1628 = @ssreflect.thm_tac(fn(x1626 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1627 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1624 : @kernel.Thm, x1625 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1624, x1625))(x1626, x1627)
    }
  })
  let t1621 = @ssreflect.thm_tac(fn(x1619 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1620 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1617 : @kernel.Thm, x1618 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1617, x1618))(x1619, x1620)
    }
  })
  let t1630 = @list.List([@tactics.then_tac(@tactics.then_tac((x1623 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_min_max", @list.List([thm_store.get("addn_min_max")])), (x1622 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1621, x1622), x1623), (x1629 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnK", @list.List([thm_store.get("addnK")])), t1628, x1629)), @ssreflect.done_tac)])
  thm_store.set("minn_to_maxn", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("minn((m : Num), (n : Num)) == m + n - maxn(m, n)"), t1630))
}

///|
/// sub_sub_minn
fn step_129() -> Unit raise {
  let t1654 = @ssreflect.thm_tac(fn(x1652 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1653 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1650 : @kernel.Thm, x1651 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1650, x1651))(x1652, x1653)
    }
  })
  let t1647 = @ssreflect.thm_tac(fn(x1645 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1646 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1643 : @kernel.Thm, x1644 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1643, x1644))(x1645, x1646)
    }
  })
  let t1641 = @ssreflect.thm_tac(fn(x1639 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1640 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1637 : @kernel.Thm, x1638 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1637, x1638))(x1639, x1640)
    }
  })
  let t1635 = @ssreflect.thm_tac(fn(x1633 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1634 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1631 : @kernel.Thm, x1632 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1631, x1632))(x1633, x1634)
    }
  })
  let t1656 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1636 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), t1635, x1636), (x1642 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn_to_maxn", @list.List([thm_store.get("minn_to_maxn")])), t1641, x1642)), (x1649 : @tactics.Goal) => @ssreflect.use_arg_then2(("add_sub_maxn", @list.List([thm_store.get("add_sub_maxn")])), (x1648 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1647, x1648), x1649)), (x1655 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2l", @list.List([thm_store.get("subn_add2l")])), t1654, x1655)), @ssreflect.done_tac)])
  thm_store.set("sub_sub_minn", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) - (m - (n : Num)) == minn(m, n)"), t1656))
}

///|
/// minnCA
fn step_130() -> Unit raise {
  let t1741 = @list.List([@term_syntax.parse_term("(m2 : Num) + (m1 : Num)")])
  let t1746 = @ssreflect.thm_tac(fn(x1744 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1745 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1742 : @kernel.Thm, x1743 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1741, x1742, x1743))(x1744, x1745)
    }
  })
  let t1739 = @ssreflect.thm_tac(fn(x1737 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1738 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1735 : @kernel.Thm, x1736 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1735, x1736))(x1737, x1738)
    }
  })
  let t1733 = @ssreflect.thm_tac(fn(x1731 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1732 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1729 : @kernel.Thm, x1730 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1729, x1730))(x1731, x1732)
    }
  })
  let t1726 = @ssreflect.thm_tac(fn(x1724 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1725 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1722 : @kernel.Thm, x1723 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1722, x1723))(x1724, x1725)
    }
  })
  let t1728 = @ssreflect.repeat_tactic(1L, 9L, (x1727 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_maxr", @list.List([thm_store.get("addn_maxr")])), t1726, x1727))
  let t1719 = @ssreflect.thm_tac(fn(x1717 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1718 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1715 : @kernel.Thm, x1716 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1715, x1716))(x1717, x1718)
    }
  })
  let t1721 = @ssreflect.repeat_tactic(1L, 9L, (x1720 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_min_max", @list.List([thm_store.get("addn_min_max")])), t1719, x1720))
  let t1713 = @ssreflect.thm_tac(fn(x1711 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1712 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1709 : @kernel.Thm, x1710 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1709, x1710))(x1711, x1712)
    }
  })
  let t1748 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1714 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_maxl", @list.List([thm_store.get("addn_maxl")])), t1713, x1714)), t1721), t1728), (x1734 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnCA", @list.List([thm_store.get("addnCA")])), t1733, x1734)), (x1740 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnAC", @list.List([thm_store.get("maxnAC")])), t1739, x1740)), (x1747 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t1746, x1747)), @ssreflect.done_tac)
  let t1705 = @ssreflect.thm_tac(fn(x1703 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1704 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1701 : @kernel.Thm, x1702 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1701, x1702))(x1703, x1704)
    }
  })
  let t1708 = @ssreflect.repeat_tactic(1L, 9L, (x1707 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x1706 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1705, x1706), x1707))
  let t1693 = @list.List([@term_syntax.parse_term("(m2 : Num) + (_1 : Num) - (_2 : Num)")])
  let t1698 = @ssreflect.thm_tac(fn(x1696 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1697 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1694 : @kernel.Thm, x1695 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1693, x1694, x1695))(x1696, x1697)
    }
  })
  let t1700 = (fn(x1683 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_2 = x1683
    (x1692 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2r", @list.List([thm_store.get("subn_add2r")])), fn(x1685 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg_1 = x1685
      (fn(x1687 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_3 = x1687
        arg_tac_3(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("maxn((m1 : Num), (m3 : Num))")))
      })(fn(x1689 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x1689
        (x1691 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_1, snd_arg_1, x1691)
      })
    }, x1692)
  })((x1699 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1698, x1699))
  let t1681 = @ssreflect.thm_tac(fn(x1679 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1680 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1677 : @kernel.Thm, x1678 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1677, x1678))(x1679, x1680)
    }
  })
  let t1749 = @tactics.then_tac(@tactics.then_tac((fn(x1667 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x1667
    (x1676 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2r", @list.List([thm_store.get("subn_add2r")])), fn(x1669 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg = x1669
      (fn(x1671 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_1 = x1671
        arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("maxn((m2 : Num), (m3 : Num))")))
      })(fn(x1673 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x1673
        (x1675 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x1675)
      })
    }, x1676)
  })((x1682 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1681, x1682)), t1700), t1708)
  let t1659 = @list.List([@term_syntax.parse_term("minn((_1 : Num), minn((_2 : Num), (_3 : Num)))")])
  let t1664 = @ssreflect.thm_tac(fn(x1662 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1663 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1660 : @kernel.Thm, x1661 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1659, x1660, x1661))(x1662, x1663)
    }
  })
  let t1666 = @ssreflect.repeat_tactic(1L, 9L, (x1665 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn_to_maxn", @list.List([thm_store.get("minn_to_maxn")])), t1664, x1665))
  let t1658 = @ssreflect.move_(@list.List(["m3"]))
  let t1657 = @ssreflect.move_(@list.List(["m2"]))
  let t1750 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m1"]))), t1657), t1658), t1666), t1749, t1748])
  thm_store.set("minnCA", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m1 : Num, ∀ m2 : Num, ∀ m3 : Num, minn(m1, minn(m2, m3)) == minn(m2, minn(m1, m3))"), t1750))
}

///|
/// minnA
fn step_131() -> Unit raise {
  let t1770 = @ssreflect.thm_tac(fn(x1768 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1769 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1766 : @kernel.Thm, x1767 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1766, x1767))(x1768, x1769)
    }
  })
  let t1764 = @ssreflect.thm_tac(fn(x1762 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1763 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1760 : @kernel.Thm, x1761 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1760, x1761))(x1762, x1763)
    }
  })
  let t1753 = @list.List([@term_syntax.parse_term("minn((m2 : Num), (_1 : Num))")])
  let t1758 = @ssreflect.thm_tac(fn(x1756 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1757 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1754 : @kernel.Thm, x1755 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1753, x1754, x1755))(x1756, x1757)
    }
  })
  let t1772 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1759 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), t1758, x1759), (x1765 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnCA", @list.List([thm_store.get("minnCA")])), t1764, x1765)), (x1771 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), t1770, x1771)), @ssreflect.done_tac)
  let t1752 = @ssreflect.move_(@list.List(["m3"]))
  let t1751 = @ssreflect.move_(@list.List(["m2"]))
  let t1773 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m1"]))), t1751), t1752), t1772])
  thm_store.set("minnA", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m1 : Num, ∀ m2 : Num, ∀ m3 : Num, minn(m1, minn(m2, m3)) == minn(minn(m1, m2), m3)"), t1773))
}

///|
/// minnAC
fn step_132() -> Unit raise {
  let t1790 = @ssreflect.thm_tac(fn(x1788 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1789 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1786 : @kernel.Thm, x1787 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1786, x1787))(x1788, x1789)
    }
  })
  let t1784 = @ssreflect.thm_tac(fn(x1782 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1783 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1780 : @kernel.Thm, x1781 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1780, x1781))(x1782, x1783)
    }
  })
  let t1778 = @ssreflect.thm_tac(fn(x1776 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1777 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1774 : @kernel.Thm, x1775 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1774, x1775))(x1776, x1777)
    }
  })
  let t1792 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1779 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), t1778, x1779), (x1785 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnCA", @list.List([thm_store.get("minnCA")])), t1784, x1785)), (x1791 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnA", @list.List([thm_store.get("minnA")])), t1790, x1791)), @ssreflect.done_tac)])
  thm_store.set("minnAC", @sections.section_proof(@list.List(["m1", "m2", "m3"]), @term_syntax.parse_term("minn(minn((m1 : Num), (m2 : Num)), (m3 : Num)) == minn(minn(m1, m3), m2)"), t1792))
}

///|
/// eqn_minr
fn step_133() -> Unit raise {
  let t1845 = @ssreflect.thm_tac(fn(x1843 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1844 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1841 : @kernel.Thm, x1842 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1841, x1842))(x1843, x1844)
    }
  })
  let t1839 = @ssreflect.thm_tac(fn(x1837 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1838 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1835 : @kernel.Thm, x1836 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1835, x1836))(x1837, x1838)
    }
  })
  let t1828 = @list.List([@term_syntax.parse_term("(m : _) == (_1 : _)")])
  let t1833 = @ssreflect.thm_tac(fn(x1831 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1832 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1829 : @kernel.Thm, x1830 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1828, x1829, x1830))(x1831, x1832)
    }
  })
  let t1826 = @ssreflect.thm_tac(fn(x1824 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1825 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1822 : @kernel.Thm, x1823 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1822, x1823))(x1824, x1825)
    }
  })
  let t1820 = @ssreflect.thm_tac(fn(x1818 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1819 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1816 : @kernel.Thm, x1817 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1816, x1817))(x1818, x1819)
    }
  })
  let t1808 = @list.List([@term_syntax.parse_term("(n : Num) + (m : Num)")])
  let t1813 = @ssreflect.thm_tac(fn(x1811 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1812 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1809 : @kernel.Thm, x1810 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1808, x1809, x1810))(x1811, x1812)
    }
  })
  let t1847 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1815 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_min_max", @list.List([thm_store.get("addn_min_max")])), (x1814 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1813, x1814), x1815), (x1821 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), t1820, x1821)), (x1827 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addl", @list.List([thm_store.get("eqn_addl")])), t1826, x1827)), (x1834 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_sym", @list.List([thm_store.get("eq_sym")])), t1833, x1834)), (x1840 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t1839, x1840)), (x1846 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_maxl", @list.List([thm_store.get("eqn_maxl")])), t1845, x1846)), @ssreflect.done_tac)
  let t1806 = @ssreflect.thm_tac(fn(x1804 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1805 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1802 : @kernel.Thm, x1803 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1802, x1803))(x1804, x1805)
    }
  })
  let t1848 = @list.List([(fn(x1793 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x1793
    (x1801 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addr", @list.List([thm_store.get("eqn_addr")])), fn(x1795 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x1795
      (x1800 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x1797 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x1797
        (x1799 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x1799)
      }, x1800)
    }, x1801)
  })((x1807 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1806, x1807)), t1847])
  thm_store.set("eqn_minr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(minn((m : Num), (n : Num)) == n) == (n <= m)"), t1848))
}

///|
/// eqn_minl
fn step_134() -> Unit raise {
  let t1888 = @ssreflect.thm_tac(fn(x1886 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1887 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1884 : @kernel.Thm, x1885 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1884, x1885))(x1886, x1887)
    }
  })
  let t1882 = @ssreflect.thm_tac(fn(x1880 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1881 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1878 : @kernel.Thm, x1879 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1878, x1879))(x1880, x1881)
    }
  })
  let t1875 = @ssreflect.thm_tac(fn(x1873 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1874 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1871 : @kernel.Thm, x1872 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1871, x1872))(x1873, x1874)
    }
  })
  let t1864 = @list.List([@term_syntax.parse_term("(_1 : Num) == (m : Num) + (n : Num)")])
  let t1869 = @ssreflect.thm_tac(fn(x1867 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1868 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1865 : @kernel.Thm, x1866 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1864, x1865, x1866))(x1867, x1868)
    }
  })
  let t1862 = @ssreflect.thm_tac(fn(x1860 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1861 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1858 : @kernel.Thm, x1859 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1858, x1859))(x1860, x1861)
    }
  })
  let t1890 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x1849 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x1849
    (x1857 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addr", @list.List([thm_store.get("eqn_addr")])), fn(x1851 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x1851
      (x1856 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x1853 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x1853
        (x1855 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x1855)
      }, x1856)
    }, x1857)
  })((x1863 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1862, x1863)), (x1870 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_sym", @list.List([thm_store.get("eq_sym")])), t1869, x1870)), (x1877 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_min_max", @list.List([thm_store.get("addn_min_max")])), (x1876 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1875, x1876), x1877)), (x1883 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addl", @list.List([thm_store.get("eqn_addl")])), t1882, x1883)), (x1889 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_maxr", @list.List([thm_store.get("eqn_maxr")])), t1888, x1889)), @ssreflect.done_tac)])
  thm_store.set("eqn_minl", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(minn((m : Num), (n : Num)) == m) == (m <= n)"), t1890))
}

///|
/// minnn
fn step_135() -> Unit raise {
  let t1902 = @ssreflect.thm_tac(fn(x1900 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1901 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1898 : @kernel.Thm, x1899 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1898, x1899))(x1900, x1901)
    }
  })
  let t1897 = @tactics.try_tac(@ssreflect.done_tac)
  let t1895 = @ssreflect.thm_tac(fn(x1893 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1894 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1891 : @kernel.Thm, x1892 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1891, x1892))(x1893, x1894)
    }
  })
  let t1904 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1896 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnr", @list.List([thm_store.get("minnr")])), t1895, x1896), t1897), (x1903 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t1902, x1903)), @ssreflect.done_tac)])
  thm_store.set("minnn", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("minn((n : Num), n) == n"), t1904))
}

///|
/// leq_minr
fn step_136() -> Unit raise {
  let t1909 = @ssreflect.thm_tac(fn(x1907 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1908 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1905 : @kernel.Thm, x1906 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1905, x1906))(x1907, x1908)
    }
  })
  let t1911 = @list.List([@tactics.then_tac(@tactics.then_tac((x1910 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t1909, x1910), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("leq_minr", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("((m : Num) <= minn((n1 : Num), (n2 : Num))) == (m <= n1 && m <= n2)"), t1911))
}

///|
/// leq_minl
fn step_137() -> Unit raise {
  let t1948 = @ssreflect.thm_tac(fn(x1946 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1947 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1944 : @kernel.Thm, x1945 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1944, x1945))(x1946, x1947)
    }
  })
  let t1951 = @ssreflect.repeat_tactic(1L, 9L, (x1950 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), (x1949 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1948, x1949), x1950))
  let t1942 = @ssreflect.thm_tac(fn(x1940 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1941 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1938 : @kernel.Thm, x1939 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1938, x1939))(x1940, x1941)
    }
  })
  let t1934 = @ssreflect.thm_tac(fn(x1932 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1933 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1930 : @kernel.Thm, x1931 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1930, x1931))(x1932, x1933)
    }
  })
  let t1937 = @ssreflect.repeat_tactic(1L, 9L, (x1936 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), (x1935 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1934, x1935), x1936))
  let t1928 = @ssreflect.thm_tac(fn(x1926 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1927 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1924 : @kernel.Thm, x1925 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1924, x1925))(x1926, x1927)
    }
  })
  let t1922 = @ssreflect.thm_tac(fn(x1920 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1921 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1918 : @kernel.Thm, x1919 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1918, x1919))(x1920, x1921)
    }
  })
  let t1916 = @ssreflect.thm_tac(fn(x1914 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1915 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1912 : @kernel.Thm, x1913 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1912, x1913))(x1914, x1915)
    }
  })
  let t1952 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x1917 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t1916, x1917), (x1923 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t1922, x1923)), (x1929 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_minr", @list.List([thm_store.get("leq_minr")])), t1928, x1929)), t1937), (x1943 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_and", @list.List([@ssrbool.thm("negb_and")])), t1942, x1943)), t1951), @ssreflect.done_tac)])
  thm_store.set("leq_minl", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("(minn((n1 : Num), (n2 : Num)) <= (m : Num)) == (n1 <= m || n2 <= m)"), t1952))
}

///|
/// addn_minl
fn step_138() -> Unit raise {
  let t2021 = @ssreflect.thm_tac(fn(x2019 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2020 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2017 : @kernel.Thm, x2018 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2017, x2018))(x2019, x2020)
    }
  })
  let t2014 = @ssreflect.thm_tac(fn(x2012 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2013 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2010 : @kernel.Thm, x2011 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2010, x2011))(x2012, x2013)
    }
  })
  let t2009 = @tactics.try_tac(@ssreflect.done_tac)
  let t2007 = @ssreflect.thm_tac(fn(x2005 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2006 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2003 : @kernel.Thm, x2004 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2003, x2004))(x2005, x2006)
    }
  })
  let t1996 = @list.List([@term_syntax.parse_term("(_1 : Num) + (n : Num)")])
  let t2001 = @ssreflect.thm_tac(fn(x1999 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2000 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1997 : @kernel.Thm, x1998 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t1996, x1997, x1998))(x1999, x2000)
    }
  })
  let t2023 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (fn(x1987 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x1987
    (x1995 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), fn(x1989 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x1989
      (x1994 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x1991 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x1991
        (x1993 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x1993)
      }, x1994)
    }, x1995)
  })((x2002 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2001, x2002))), (x2008 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_subA", @list.List([thm_store.get("addn_subA")])), t2007, x2008)), t2009), (x2016 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_min_max", @list.List([thm_store.get("addn_min_max")])), (x2015 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2014, x2015), x2016)), (x2022 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_addl", @list.List([thm_store.get("leq_addl")])), t2021, x2022)), @ssreflect.done_tac)
  let t1984 = @ssreflect.thm_tac(fn(x1982 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1983 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1980 : @kernel.Thm, x1981 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1980, x1981))(x1982, x1983)
    }
  })
  let t1978 = @ssreflect.thm_tac(fn(x1976 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1977 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1974 : @kernel.Thm, x1975 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1974, x1975))(x1976, x1977)
    }
  })
  let t1972 = @ssreflect.thm_tac(fn(x1970 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1971 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1968 : @kernel.Thm, x1969 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1968, x1969))(x1970, x1971)
    }
  })
  let t1965 = @ssreflect.thm_tac(fn(x1963 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1964 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1961 : @kernel.Thm, x1962 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1961, x1962))(x1963, x1964)
    }
  })
  let t1959 = @ssreflect.thm_tac(fn(x1957 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x1958 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1955 : @kernel.Thm, x1956 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1955, x1956))(x1957, x1958)
    }
  })
  let t1986 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x1960 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn_to_maxn", @list.List([thm_store.get("minn_to_maxn")])), t1959, x1960)), (x1967 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_maxl", @list.List([thm_store.get("addn_maxl")])), (x1966 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t1965, x1966), x1967)), (x1973 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), t1972, x1973)), (x1979 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2r", @list.List([thm_store.get("subn_add2r")])), t1978, x1979)), (x1985 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnAC", @list.List([thm_store.get("addnAC")])), t1984, x1985))
  let t1954 = @ssreflect.move_(@list.List(["n"]))
  let t1953 = @ssreflect.move_(@list.List(["m2"]))
  let t2024 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m1"]))), t1953), t1954), t1986), t2023])
  thm_store.set("addn_minl", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m1 : Num, ∀ m2 : Num, ∀ n : Num, minn(m1, m2) + n == minn(m1 + n, m2 + n)"), t2024))
}

///|
/// addn_minr
fn step_139() -> Unit raise {
  let t2045 = @ssreflect.thm_tac(fn(x2043 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2044 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2041 : @kernel.Thm, x2042 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2041, x2042))(x2043, x2044)
    }
  })
  let t2036 = @list.List([@term_syntax.parse_term("(m : Num) + (_1 : Num)")])
  let t2047 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (fn(x2027 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x2027
    (x2035 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), fn(x2029 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x2029
      (x2034 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x2031 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x2031
        (x2033 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x2033)
      }, x2034)
    }, x2035)
  })(@ssreflect.thm_tac(fn(x2039 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2040 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2037 : @kernel.Thm, x2038 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2036, x2037, x2038))(x2039, x2040)
    }
  }))), (x2046 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_minl", @list.List([thm_store.get("addn_minl")])), t2045, x2046)), @ssreflect.done_tac)
  let t2026 = @ssreflect.move_(@list.List(["n2"]))
  let t2025 = @ssreflect.move_(@list.List(["n1"]))
  let t2048 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t2025), t2026), t2047])
  thm_store.set("addn_minr", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n1 : Num, ∀ n2 : Num, m + minn(n1, n2) == minn(m + n1, m + n2)"), t2048))
}

///|
/// maxnK
fn step_140() -> Unit raise {
  let t2066 = @ssreflect.thm_tac(fn(x2064 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2065 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2062 : @kernel.Thm, x2063 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2062, x2063))(x2064, x2065)
    }
  })
  let t2060 = @ssreflect.thm_tac(fn(x2058 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2059 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2056 : @kernel.Thm, x2057 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2056, x2057))(x2058, x2059)
    }
  })
  let t2055 = @tactics.try_tac(@ssreflect.done_tac)
  let t2053 = @ssreflect.thm_tac(fn(x2051 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2052 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2049 : @kernel.Thm, x2050 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2049, x2050))(x2051, x2052)
    }
  })
  let t2068 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2054 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnr", @list.List([thm_store.get("minnr")])), t2053, x2054), t2055), (x2061 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_maxr", @list.List([thm_store.get("leq_maxr")])), t2060, x2061)), (x2067 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t2066, x2067)), @ssreflect.done_tac)])
  thm_store.set("maxnK", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("minn(maxn((m : Num), (n : Num)), m) == m"), t2068))
}

///|
/// maxKn
fn step_141() -> Unit raise {
  let t2085 = @ssreflect.thm_tac(fn(x2083 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2084 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2081 : @kernel.Thm, x2082 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2081, x2082))(x2083, x2084)
    }
  })
  let t2079 = @ssreflect.thm_tac(fn(x2077 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2078 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2075 : @kernel.Thm, x2076 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2075, x2076))(x2077, x2078)
    }
  })
  let t2073 = @ssreflect.thm_tac(fn(x2071 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2072 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2069 : @kernel.Thm, x2070 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2069, x2070))(x2071, x2072)
    }
  })
  let t2087 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2074 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), t2073, x2074), (x2080 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t2079, x2080)), (x2086 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnK", @list.List([thm_store.get("maxnK")])), t2085, x2086)), @ssreflect.done_tac)])
  thm_store.set("maxKn", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("minn((n : Num), maxn((m : Num), n)) == n"), t2087))
}

///|
/// minnK
fn step_142() -> Unit raise {
  let t2105 = @ssreflect.thm_tac(fn(x2103 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2104 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2101 : @kernel.Thm, x2102 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2101, x2102))(x2103, x2104)
    }
  })
  let t2099 = @ssreflect.thm_tac(fn(x2097 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2098 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2095 : @kernel.Thm, x2096 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2095, x2096))(x2097, x2098)
    }
  })
  let t2094 = @tactics.try_tac(@ssreflect.done_tac)
  let t2092 = @ssreflect.thm_tac(fn(x2090 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2091 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2088 : @kernel.Thm, x2089 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2088, x2089))(x2090, x2091)
    }
  })
  let t2107 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2093 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnr", @list.List([thm_store.get("maxnr")])), t2092, x2093), t2094), (x2100 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_minl", @list.List([thm_store.get("leq_minl")])), t2099, x2100)), (x2106 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t2105, x2106)), @ssreflect.done_tac)])
  thm_store.set("minnK", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("maxn(minn((m : Num), (n : Num)), m) == m"), t2107))
}

///|
/// minKn
fn step_143() -> Unit raise {
  let t2124 = @ssreflect.thm_tac(fn(x2122 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2123 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2120 : @kernel.Thm, x2121 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2120, x2121))(x2122, x2123)
    }
  })
  let t2118 = @ssreflect.thm_tac(fn(x2116 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2117 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2114 : @kernel.Thm, x2115 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2114, x2115))(x2116, x2117)
    }
  })
  let t2112 = @ssreflect.thm_tac(fn(x2110 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2111 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2108 : @kernel.Thm, x2109 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2108, x2109))(x2110, x2111)
    }
  })
  let t2126 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2113 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), t2112, x2113), (x2119 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t2118, x2119)), (x2125 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnK", @list.List([thm_store.get("minnK")])), t2124, x2125)), @ssreflect.done_tac)])
  thm_store.set("minKn", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("maxn((n : Num), minn((m : Num), n)) == n"), t2126))
}

///|
/// maxn_minl
fn step_144() -> Unit raise {
  let t2137 = @ssreflect.thm_tac(fn(x2135 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2136 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2133 : @kernel.Thm, x2134 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2133, x2134))(x2135, x2136)
    }
  })
  let t2139 = @ssreflect.repeat_tactic(1L, 9L, (x2138 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t2137, x2138))
  let t2131 = @ssreflect.thm_tac(fn(x2129 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2130 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2127 : @kernel.Thm, x2128 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2127, x2128))(x2129, x2130)
    }
  })
  let t2140 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2132 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t2131, x2132)), t2139), @ssreflect.arith_tac)])
  thm_store.set("maxn_minl", @sections.section_proof(@list.List(["m1", "m2", "n"]), @term_syntax.parse_term("maxn(minn((m1 : Num), (m2 : Num)), (n : Num)) == minn(maxn(m1, n), maxn(m2, n))"), t2140))
}

///|
/// maxn_minr
fn step_145() -> Unit raise {
  let t2159 = @ssreflect.thm_tac(fn(x2157 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2158 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2155 : @kernel.Thm, x2156 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2155, x2156))(x2157, x2158)
    }
  })
  let t2150 = @list.List([@term_syntax.parse_term("maxn((m : Num), (_1 : Num))")])
  let t2161 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (fn(x2141 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x2141
    (x2149 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), fn(x2143 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x2143
      (x2148 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x2145 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x2145
        (x2147 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x2147)
      }, x2148)
    }, x2149)
  })(@ssreflect.thm_tac(fn(x2153 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2154 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2151 : @kernel.Thm, x2152 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2150, x2151, x2152))(x2153, x2154)
    }
  }))), (x2160 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn_minl", @list.List([thm_store.get("maxn_minl")])), t2159, x2160)), @ssreflect.done_tac)])
  thm_store.set("maxn_minr", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("maxn((m : Num), minn((n1 : Num), (n2 : Num))) == minn(maxn(m, n1), maxn(m, n2))"), t2161))
}

///|
/// minn_maxl
fn step_146() -> Unit raise {
  let t2201 = @ssreflect.thm_tac(fn(x2199 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2200 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2197 : @kernel.Thm, x2198 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2197, x2198))(x2199, x2200)
    }
  })
  let t2203 = @ssreflect.repeat_tactic(1L, 9L, (x2202 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnK", @list.List([thm_store.get("maxnK")])), t2201, x2202))
  let t2190 = @list.List([@term_syntax.parse_term("maxn((_1 : Num), (n : Num))")])
  let t2195 = @ssreflect.thm_tac(fn(x2193 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2194 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2191 : @kernel.Thm, x2192 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2190, x2191, x2192))(x2193, x2194)
    }
  })
  let t2188 = @ssreflect.thm_tac(fn(x2186 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2187 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2184 : @kernel.Thm, x2185 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2184, x2185))(x2186, x2187)
    }
  })
  let t2181 = @ssreflect.thm_tac(fn(x2179 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2180 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2177 : @kernel.Thm, x2178 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2177, x2178))(x2179, x2180)
    }
  })
  let t2174 = @ssreflect.thm_tac(fn(x2172 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2173 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2170 : @kernel.Thm, x2171 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2170, x2171))(x2172, x2173)
    }
  })
  let t2176 = @ssreflect.repeat_tactic(1L, 9L, (x2175 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn_minl", @list.List([thm_store.get("maxn_minl")])), t2174, x2175))
  let t2168 = @ssreflect.thm_tac(fn(x2166 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2167 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2164 : @kernel.Thm, x2165 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2164, x2165))(x2166, x2167)
    }
  })
  let t2204 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2169 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn_minr", @list.List([thm_store.get("maxn_minr")])), t2168, x2169), t2176), (x2183 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnA", @list.List([thm_store.get("minnA")])), (x2182 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2181, x2182), x2183)), (x2189 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnn", @list.List([thm_store.get("maxnn")])), t2188, x2189)), (x2196 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnC", @list.List([thm_store.get("maxnC")])), t2195, x2196)), t2203)
  let t2163 = @ssreflect.move_(@list.List(["n"]))
  let t2162 = @ssreflect.move_(@list.List(["m2"]))
  let t2205 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m1"]))), t2162), t2163), t2204), @ssreflect.done_tac)])
  thm_store.set("minn_maxl", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m1 : Num, ∀ m2 : Num, ∀ n : Num, minn(maxn(m1, m2), n) == maxn(minn(m1, n), minn(m2, n))"), t2205))
}

///|
/// minn_maxr
fn step_147() -> Unit raise {
  let t2226 = @ssreflect.thm_tac(fn(x2224 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2225 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2222 : @kernel.Thm, x2223 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2222, x2223))(x2224, x2225)
    }
  })
  let t2217 = @list.List([@term_syntax.parse_term("minn((m : Num), (_1 : Num))")])
  let t2228 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (fn(x2208 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x2208
    (x2216 : @tactics.Goal) => @ssreflect.use_arg_then2(("minnC", @list.List([thm_store.get("minnC")])), fn(x2210 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x2210
      (x2215 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x2212 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x2212
        (x2214 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x2214)
      }, x2215)
    }, x2216)
  })(@ssreflect.thm_tac(fn(x2220 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2221 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2218 : @kernel.Thm, x2219 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2217, x2218, x2219))(x2220, x2221)
    }
  }))), (x2227 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn_maxl", @list.List([thm_store.get("minn_maxl")])), t2226, x2227)), @ssreflect.done_tac)
  let t2207 = @ssreflect.move_(@list.List(["n2"]))
  let t2206 = @ssreflect.move_(@list.List(["n1"]))
  let t2229 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t2206), t2207), t2228])
  thm_store.set("minn_maxr", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n1 : Num, ∀ n2 : Num, minn(m, maxn(n1, n2)) == maxn(minn(m, n1), minn(m, n2))"), t2229))
}

///|
/// Formal_ineqs/lib/ssrnat.hl:1057
fn step_148() -> Unit raise {
  @sections.begin_section("Iteration")
}

///|
/// Formal_ineqs/lib/ssrnat.hl:1058
fn step_149() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("m", @term_syntax.parse_type("Num")))
  @sections.add_section_var(@kernel.mk_var("n", @term_syntax.parse_type("Num")))
}

///|
/// Formal_ineqs/lib/ssrnat.hl:1059
fn step_150() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("x", @term_syntax.parse_type("A")))
  @sections.add_section_var(@kernel.mk_var("y", @term_syntax.parse_type("A")))
}

///|
/// iter
fn step_151() -> Unit raise {
  thm_store.set("iter", @define.define_(@term_syntax.parse_term("(iter : (Num, (A) -> A, A) -> A)(SUC((n : Num)), (f : (A) -> A), (x : A)) == f(iter(n, f, x)) && iter(0, f, x) == x")))
}

///|
/// iteri
fn step_152() -> Unit raise {
  thm_store.set("iteri", @define.define_(@term_syntax.parse_term("(iteri : (Num, (Num, A) -> A, A) -> A)(SUC((n : Num)), (f : (Num, A) -> A), (x : A)) == f(n, iteri(n, f, x)) && iteri(0, f, x) == x")))
}

///|
/// iterSr
fn step_153() -> Unit raise {
  let t2243 = @ssreflect.thm_tac(fn(x2241 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2242 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2239 : @kernel.Thm, x2240 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2239, x2240))(x2241, x2242)
    }
  })
  let t2245 = @ssreflect.conv_thm_tac((x2236 : @tactics.ThmTactic) => @tactics.disch_then(x2236), (x2244 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2243, x2244))
  let t2235 = @ssreflect.move_(@list.List(["n"]))
  let t2246 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2234 : @tactics.Goal) => @ssreflect.use_arg_then2(("iter", @list.List([thm_store.get("iter")])), fn(x2232 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x2232
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x2234)), t2235), t2245)
  let t2247 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2231 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x2230 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2230), x2231), @ssreflect.clear_assumption("n")), @ssreflect.elim), t2246), @ssreflect.done_tac)])
  thm_store.set("iterSr", @sections.section_proof(@list.List(["n", "f", "x"]), @term_syntax.parse_term("iter(SUC((n : Num)), (f : (A) -> A), (x : A)) == iter(n, f, f(x))"), t2247))
}

///|
/// iterS
fn step_154() -> Unit raise {
  let t2251 = @list.List([@tactics.then_tac((x2250 : @tactics.Goal) => @ssreflect.use_arg_then2(("iter", @list.List([thm_store.get("iter")])), fn(x2248 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x2248
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x2250), @ssreflect.done_tac)])
  thm_store.set("iterS", @sections.section_proof(@list.List(["n", "f", "x"]), @term_syntax.parse_term("iter(SUC((n : Num)), (f : (A) -> A), (x : A)) == f(iter(n, f, x))"), t2251))
}

///|
/// iter_add
fn step_155() -> Unit raise {
  let t2280 = @ssreflect.thm_tac(fn(x2278 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2279 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2276 : @kernel.Thm, x2277 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2276, x2277))(x2278, x2279)
    }
  })
  let t2272 = @ssreflect.thm_tac(fn(x2270 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2271 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2268 : @kernel.Thm, x2269 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2268, x2269))(x2270, x2271)
    }
  })
  let t2274 = @ssreflect.conv_thm_tac((x2265 : @tactics.ThmTactic) => @tactics.disch_then(x2265), (x2273 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2272, x2273))
  let t2264 = @ssreflect.move_(@list.List(["n"]))
  let t2260 = @tactics.try_tac(@ssreflect.done_tac)
  let t2275 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2256 : @tactics.Goal) => @ssreflect.use_arg_then2(("iter", @list.List([thm_store.get("iter")])), fn(x2254 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x2254
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x2256)), (x2259 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), fn(x2257 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x2257
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x2259)), t2260), (x2263 : @tactics.Goal) => @ssreflect.use_arg_then2(("addSn", @list.List([thm_store.get("addSn")])), fn(x2261 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_2 = x2261
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_2)]))
  }, x2263)), t2264), t2274)
  let t2282 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2253 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x2252 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2252), x2253), @ssreflect.clear_assumption("n")), @ssreflect.elim), t2275), (x2281 : @tactics.Goal) => @ssreflect.use_arg_then2(("iterS", @list.List([thm_store.get("iterS")])), t2280, x2281)), @ssreflect.done_tac)])
  thm_store.set("iter_add", @sections.section_proof(@list.List(["n", "m", "f", "x"]), @term_syntax.parse_term("iter((n : Num) + (m : Num), (f : (A) -> A), (x : A)) == iter(n, f, iter(m, f, x))"), t2282))
}

///|
/// iteriS
fn step_156() -> Unit raise {
  let t2286 = @list.List([@tactics.then_tac((x2285 : @tactics.Goal) => @ssreflect.use_arg_then2(("iteri", @list.List([thm_store.get("iteri")])), fn(x2283 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x2283
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x2285), @ssreflect.done_tac)])
  thm_store.set("iteriS", @sections.section_proof(@list.List(["n", "f", "x"]), @term_syntax.parse_term("iteri(SUC((n : Num)), (f : (Num, A) -> A), (x : A)) == f(n, iteri(n, f, x))"), t2286))
}

///|
/// iterSr
fn step_157() -> Unit raise {
  thm_store.set("iterSr#v1", @sections.finalize_theorem(thm_store.get("iterSr")))
}

///|
/// iterS
fn step_158() -> Unit raise {
  thm_store.set("iterS#v1", @sections.finalize_theorem(thm_store.get("iterS")))
}

///|
/// iter_add
fn step_159() -> Unit raise {
  thm_store.set("iter_add#v1", @sections.finalize_theorem(thm_store.get("iter_add")))
}

///|
/// iteriS
fn step_160() -> Unit raise {
  thm_store.set("iteriS#v1", @sections.finalize_theorem(thm_store.get("iteriS")))
}

///|
/// Formal_ineqs/lib/ssrnat.hl:1096
fn step_161() -> Unit raise {
  @sections.end_section("Iteration")
}

///|
/// mul0n
fn step_162() -> Unit raise {
  let t2287 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("mul0n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("0 * (n : Num) == 0"), t2287))
}

///|
/// muln0
fn step_163() -> Unit raise {
  let t2288 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("muln0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(n : Num) * 0 == 0"), t2288))
}

///|
/// mul1n
fn step_164() -> Unit raise {
  let t2289 = @list.List([@tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)])
  thm_store.set("mul1n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("1 * (n : Num) == n"), t2289))
}

///|
/// mulSn
fn step_165() -> Unit raise {
  thm_store.set("mulSn", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("SUC((m : Num)) * (n : Num) == n + m * n"), @list.List([@ssreflect.arith_tac])))
}

///|
/// mulSnr
fn step_166() -> Unit raise {
  thm_store.set("mulSnr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("SUC((m : Num)) * (n : Num) == m * n + n"), @list.List([@ssreflect.arith_tac])))
}

///|
/// mulnS
fn step_167() -> Unit raise {
  let t2334 = @ssreflect.conv_thm_tac((x2327 : @tactics.ThmTactic) => @tactics.disch_then(x2327), @ssreflect.thm_tac(fn(x2332 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2333 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2330 : @kernel.Thm, x2331 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2330, x2331))(x2332, x2333)
    }
  }))
  let t2325 = @ssreflect.thm_tac(fn(x2323 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2324 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2321 : @kernel.Thm, x2322 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2321, x2322))(x2323, x2324)
    }
  })
  let t2318 = @ssreflect.thm_tac(fn(x2316 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2317 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2314 : @kernel.Thm, x2315 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2314, x2315))(x2316, x2317)
    }
  })
  let t2320 = @ssreflect.repeat_tactic(1L, 9L, (x2319 : @tactics.Goal) => @ssreflect.use_arg_then2(("addSn", @list.List([thm_store.get("addSn")])), t2318, x2319))
  let t2312 = @ssreflect.thm_tac(fn(x2310 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2311 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2308 : @kernel.Thm, x2309 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2308, x2309))(x2310, x2311)
    }
  })
  let t2335 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2313 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t2312, x2313)), t2320), (x2326 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnCA", @list.List([thm_store.get("addnCA")])), t2325, x2326)), t2334), @ssreflect.done_tac)
  let t2306 = @ssreflect.move_(@list.List(["m"]))
  let t2305 = @tactics.try_tac(@ssreflect.done_tac)
  let t2302 = @ssreflect.thm_tac(fn(x2300 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2301 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2298 : @kernel.Thm, x2299 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2298, x2299))(x2300, x2301)
    }
  })
  let t2304 = @ssreflect.repeat_tactic(0L, 10L, (x2303 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), t2302, x2303))
  let t2296 = @ssreflect.thm_tac(fn(x2294 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2295 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2292 : @kernel.Thm, x2293 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2292, x2293))(x2294, x2295)
    }
  })
  let t2307 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x2297 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t2296, x2297)), t2304), t2305), t2306)
  let t2336 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2291 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x2290 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2290), x2291), @ssreflect.clear_assumption("m")), @ssreflect.elim), t2307), t2335])
  thm_store.set("mulnS", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) * SUC((n : Num)) == m + m * n"), t2336))
}

///|
/// mulnSr
fn step_168() -> Unit raise {
  let t2347 = @ssreflect.thm_tac(fn(x2345 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2346 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2343 : @kernel.Thm, x2344 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2343, x2344))(x2345, x2346)
    }
  })
  let t2341 = @ssreflect.thm_tac(fn(x2339 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2340 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2337 : @kernel.Thm, x2338 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2337, x2338))(x2339, x2340)
    }
  })
  let t2349 = @list.List([@tactics.then_tac(@tactics.then_tac((x2342 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t2341, x2342), (x2348 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnS", @list.List([thm_store.get("mulnS")])), t2347, x2348)), @ssreflect.done_tac)])
  thm_store.set("mulnSr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) * SUC((n : Num)) == m * n + m"), t2349))
}

///|
/// muln1
fn step_169() -> Unit raise {
  let t2372 = @ssreflect.thm_tac(fn(x2370 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2371 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2368 : @kernel.Thm, x2369 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2368, x2369))(x2370, x2371)
    }
  })
  let t2366 = @ssreflect.thm_tac(fn(x2364 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2365 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2362 : @kernel.Thm, x2363 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2362, x2363))(x2364, x2365)
    }
  })
  let t2360 = @ssreflect.thm_tac(fn(x2358 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2359 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2356 : @kernel.Thm, x2357 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2356, x2357))(x2358, x2359)
    }
  })
  let t2374 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x2350 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x2350
    arg_tac(@ssreflect.ArgType::Arg_theorem(@int.arith_rule(@term_syntax.parse_term("1 == SUC(0)"))))
  })(@ssreflect.thm_tac(fn(x2354 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2355 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2352 : @kernel.Thm, x2353 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2352, x2353))(x2354, x2355)
    }
  })), (x2361 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnSr", @list.List([thm_store.get("mulnSr")])), t2360, x2361)), (x2367 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln0", @list.List([thm_store.get("muln0")])), t2366, x2367)), (x2373 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t2372, x2373)), @ssreflect.done_tac)])
  thm_store.set("muln1", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(n : Num) * 1 == n"), t2374))
}

///|
/// mulnC
fn step_170() -> Unit raise {
  let t2413 = @ssreflect.conv_thm_tac((x2406 : @tactics.ThmTactic) => @tactics.disch_then(x2406), @ssreflect.thm_tac(fn(x2411 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2412 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2409 : @kernel.Thm, x2410 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2409, x2410))(x2411, x2412)
    }
  }))
  let t2404 = @ssreflect.thm_tac(fn(x2402 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2403 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2400 : @kernel.Thm, x2401 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2400, x2401))(x2402, x2403)
    }
  })
  let t2399 = @tactics.try_tac(@ssreflect.done_tac)
  let t2396 = @ssreflect.thm_tac(fn(x2394 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2395 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2392 : @kernel.Thm, x2393 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2392, x2393))(x2394, x2395)
    }
  })
  let t2398 = @ssreflect.repeat_tactic(0L, 10L, (x2397 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t2396, x2397))
  let t2389 = @ssreflect.thm_tac(fn(x2387 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2388 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2385 : @kernel.Thm, x2386 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2385, x2386))(x2387, x2388)
    }
  })
  let t2391 = @ssreflect.repeat_tactic(0L, 10L, (x2390 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnS", @list.List([thm_store.get("mulnS")])), t2389, x2390))
  let t2383 = @ssreflect.thm_tac(fn(x2381 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2382 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2379 : @kernel.Thm, x2380 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2379, x2380))(x2381, x2382)
    }
  })
  let t2414 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x2384 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln0", @list.List([thm_store.get("muln0")])), t2383, x2384)), t2391), t2398), t2399), (x2405 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t2404, x2405)), t2413)
  let t2378 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))])
  let t2415 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x2377 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x2376 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2376), x2377), @ssreflect.clear_assumption("m")), @ssreflect.elim), t2378), t2414), @ssreflect.done_tac)
  let t2375 = @ssreflect.move_(@list.List(["n"]))
  let t2416 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t2375), t2415])
  thm_store.set("mulnC", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m * n == n * m"), t2416))
}

///|
/// muln_addl
fn step_171() -> Unit raise {
  let t2466 = @ssreflect.thm_tac(fn(x2464 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2465 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2462 : @kernel.Thm, x2463 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2462, x2463))(x2464, x2465)
    }
  })
  let t2459 = @ssreflect.thm_tac(fn(x2457 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2458 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2455 : @kernel.Thm, x2456 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2455, x2456))(x2457, x2458)
    }
  })
  let t2452 = @ssreflect.thm_tac(fn(x2450 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2451 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2448 : @kernel.Thm, x2449 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2448, x2449))(x2450, x2451)
    }
  })
  let t2445 = @ssreflect.thm_tac(fn(x2443 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2444 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2441 : @kernel.Thm, x2442 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2441, x2442))(x2443, x2444)
    }
  })
  let t2439 = @ssreflect.thm_tac(fn(x2437 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2438 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2435 : @kernel.Thm, x2436 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2435, x2436))(x2437, x2438)
    }
  })
  let t2468 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2440 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t2439, x2440), (x2447 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x2446 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2445, x2446), x2447)), (x2454 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHm", @list.List([])), (x2453 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2452, x2453), x2454)), (x2461 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), (x2460 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2459, x2460), x2461)), (x2467 : @tactics.Goal) => @ssreflect.use_arg_then2(("addSn", @list.List([thm_store.get("addSn")])), t2466, x2467)), @ssreflect.done_tac)
  let t2431 = @ssreflect.thm_tac(fn(x2429 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2430 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2427 : @kernel.Thm, x2428 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2427, x2428))(x2429, x2430)
    }
  })
  let t2433 = @ssreflect.repeat_tactic(1L, 9L, (x2432 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t2431, x2432))
  let t2425 = @ssreflect.thm_tac(fn(x2423 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2424 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2421 : @kernel.Thm, x2422 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2421, x2422))(x2423, x2424)
    }
  })
  let t2434 = @tactics.then_tac(@tactics.then_tac((x2426 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t2425, x2426), t2433), @ssreflect.done_tac)
  let t2419 = @ssreflect.move_(@list.List(["IHm"]))
  let t2420 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["m1"])), t2419)])
  let t2469 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x2418 : @tactics.Goal) => @ssreflect.use_arg_then2(("m1", @list.List([])), (x2417 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2417), x2418), @ssreflect.clear_assumption("m1")), @ssreflect.elim), t2420))(t2434), t2468])
  thm_store.set("muln_addl", @sections.section_proof(@list.List(["m1", "m2", "n"]), @term_syntax.parse_term("((m1 : Num) + (m2 : Num)) * (n : Num) == m1 * n + m2 * n"), t2469))
}

///|
/// muln_addr
fn step_172() -> Unit raise {
  let t2481 = @ssreflect.thm_tac(fn(x2479 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2480 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2477 : @kernel.Thm, x2478 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2477, x2478))(x2479, x2480)
    }
  })
  let t2470 = @list.List([@term_syntax.parse_term("(m : Num) * (_1 : Num)")])
  let t2475 = @ssreflect.thm_tac(fn(x2473 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2474 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2471 : @kernel.Thm, x2472 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2470, x2471, x2472))(x2473, x2474)
    }
  })
  let t2483 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2476 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), t2475, x2476)), (x2482 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_addl", @list.List([thm_store.get("muln_addl")])), t2481, x2482)), @ssreflect.done_tac)])
  thm_store.set("muln_addr", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("(m : Num) * ((n1 : Num) + (n2 : Num)) == m * n1 + m * n2"), t2483))
}

///|
/// muln_subl
fn step_173() -> Unit raise {
  let t2554 = @ssreflect.thm_tac(fn(x2552 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2553 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2550 : @kernel.Thm, x2551 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2550, x2551))(x2552, x2553)
    }
  })
  let t2547 = @ssreflect.thm_tac(fn(x2545 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2546 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2543 : @kernel.Thm, x2544 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2543, x2544))(x2545, x2546)
    }
  })
  let t2556 = @tactics.then_tac(@tactics.then_tac((x2549 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHm", @list.List([])), (x2548 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2547, x2548), x2549), (x2555 : @tactics.Goal) => @ssreflect.use_arg_then2(("subSS", @list.List([thm_store.get("subSS")])), t2554, x2555)), @ssreflect.done_tac)
  let t2540 = @ssreflect.thm_tac(fn(x2538 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2539 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2536 : @kernel.Thm, x2537 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2536, x2537))(x2538, x2539)
    }
  })
  let t2533 = @ssreflect.thm_tac(fn(x2531 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2532 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2529 : @kernel.Thm, x2530 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2529, x2530))(x2531, x2532)
    }
  })
  let t2535 = @ssreflect.repeat_tactic(1L, 9L, (x2534 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t2533, x2534))
  let t2528 = @tactics.try_tac(@ssreflect.done_tac)
  let t2542 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (fn(x2507 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x2507
    (x2523 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), fn(x2509 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let tmp_arg1 = x2509
      (fn(x2511 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_1 = x2511
        (x2519 : @tactics.Goal) => @ssreflect.use_arg_then2(("sub0n", @list.List([thm_store.get("sub0n")])), fn(x2513 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let tmp_arg1_1 = x2513
          (x2518 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn0", @list.List([thm_store.get("subn0")])), fn(x2515 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
            let tmp_arg2 = x2515
            let t2517 = @ssreflect.get_arg_thm(tmp_arg2)
            arg_tac_1(@ssreflect.ArgType::Arg_theorem(@bool.conj(@ssreflect.get_arg_thm(tmp_arg1_1), t2517)))
          }, x2518)
        }, x2519)
      })(fn(x2520 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let tmp_arg2_1 = x2520
        let t2522 = @ssreflect.get_arg_thm(tmp_arg2_1)
        arg_tac(@ssreflect.ArgType::Arg_theorem(@bool.conj(@ssreflect.get_arg_thm(tmp_arg1), t2522)))
      })
    }, x2523)
  })(@ssreflect.thm_tac(fn(x2526 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2527 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2524 : @kernel.Thm, x2525 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2524, x2525))(x2526, x2527)
    }
  }))), t2528), t2535), (x2541 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2l", @list.List([thm_store.get("subn_add2l")])), t2540, x2541))
  let t2506 = @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))]))
  let t2504 = @ssreflect.move_(@list.List(["IHm"]))
  let t2505 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["m"])), t2504)])
  let t2503 = @ssreflect.clear_assumption("m")
  let t2557 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2500 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x2499 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2499), x2500), @ssreflect.clear_assumption("n")), (x2502 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x2501 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2501), x2502)), t2503), @ssreflect.elim), t2505), t2506), t2542)
  let t2496 = @ssreflect.thm_tac(fn(x2494 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2495 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2492 : @kernel.Thm, x2493 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2492, x2493))(x2494, x2495)
    }
  })
  let t2490 = @ssreflect.thm_tac(fn(x2488 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2489 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2486 : @kernel.Thm, x2487 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2486, x2487))(x2488, x2489)
    }
  })
  let t2498 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2491 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln0", @list.List([thm_store.get("muln0")])), t2490, x2491)), (x2497 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn0", @list.List([thm_store.get("subn0")])), t2496, x2497)), @ssreflect.done_tac)
  let t2485 = @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n'"]))]))
  let t2484 = @ssreflect.move_(@list.List(["n"]))
  let t2558 = @list.List([@ssreflect.thenl_first(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t2484), t2485))(t2498), t2557, t2556])
  thm_store.set("muln_subl", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (m - n) * p == m * p - n * p"), t2558))
}

///|
/// muln_subr
fn step_174() -> Unit raise {
  let t2572 = @ssreflect.thm_tac(fn(x2570 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2571 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2568 : @kernel.Thm, x2569 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2568, x2569))(x2570, x2571)
    }
  })
  let t2561 = @list.List([@term_syntax.parse_term("(m : Num) * (_1 : Num)")])
  let t2566 = @ssreflect.thm_tac(fn(x2564 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2565 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2562 : @kernel.Thm, x2563 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2561, x2562, x2563))(x2564, x2565)
    }
  })
  let t2574 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2567 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), t2566, x2567)), (x2573 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_subl", @list.List([thm_store.get("muln_subl")])), t2572, x2573))
  let t2560 = @ssreflect.move_(@list.List(["p"]))
  let t2559 = @ssreflect.move_(@list.List(["n"]))
  let t2575 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t2559), t2560), t2574), @ssreflect.done_tac)])
  thm_store.set("muln_subr", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m * (n - p) == m * n - m * p"), t2575))
}

///|
/// mulnA
fn step_175() -> Unit raise {
  let t2607 = @ssreflect.conv_thm_tac((x2600 : @tactics.ThmTactic) => @tactics.disch_then(x2600), @ssreflect.thm_tac(fn(x2605 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2606 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2603 : @kernel.Thm, x2604 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2603, x2604))(x2605, x2606)
    }
  }))
  let t2598 = @ssreflect.thm_tac(fn(x2596 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2597 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2594 : @kernel.Thm, x2595 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2594, x2595))(x2596, x2597)
    }
  })
  let t2592 = @ssreflect.thm_tac(fn(x2590 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2591 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2588 : @kernel.Thm, x2589 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2588, x2589))(x2590, x2591)
    }
  })
  let t2608 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2593 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t2592, x2593)), (x2599 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_addl", @list.List([thm_store.get("muln_addl")])), t2598, x2599)), t2607), @ssreflect.done_tac)
  let t2585 = @ssreflect.thm_tac(fn(x2583 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2584 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2581 : @kernel.Thm, x2582 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2581, x2582))(x2583, x2584)
    }
  })
  let t2587 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2586 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t2585, x2586)), @ssreflect.done_tac)
  let t2580 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))])
  let t2609 = @ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x2579 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x2578 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2578), x2579), @ssreflect.clear_assumption("m")), @ssreflect.elim), t2580))(t2587)
  let t2577 = @ssreflect.move_(@list.List(["p"]))
  let t2576 = @ssreflect.move_(@list.List(["n"]))
  let t2610 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t2576), t2577), t2609, t2608])
  thm_store.set("mulnA", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, m * (n * p) == m * n * p"), t2610))
}

///|
/// mulnCA
fn step_176() -> Unit raise {
  let t2626 = @list.List([@term_syntax.parse_term("(m : Num) * (_1 : Num)")])
  let t2631 = (fn(x2617 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x2617
    (x2625 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), fn(x2619 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x2619
      (x2624 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x2621 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x2621
        (x2623 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x2623)
      }, x2624)
    }, x2625)
  })(@ssreflect.thm_tac(fn(x2629 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2630 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2627 : @kernel.Thm, x2628 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2626, x2627, x2628))(x2629, x2630)
    }
  }))
  let t2615 = @ssreflect.thm_tac(fn(x2613 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2614 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2611 : @kernel.Thm, x2612 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2611, x2612))(x2613, x2614)
    }
  })
  let t2632 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2616 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnA", @list.List([thm_store.get("mulnA")])), t2615, x2616)), t2631), @ssreflect.done_tac)])
  thm_store.set("mulnCA", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("(m : Num) * ((n1 : Num) * (n2 : Num)) == n1 * (m * n2)"), t2632))
}

///|
/// mulnAC
fn step_177() -> Unit raise {
  let t2640 = @list.List([@term_syntax.parse_term("(p : Num) * (_1 : Num)")])
  let t2645 = @ssreflect.thm_tac(fn(x2643 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2644 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2641 : @kernel.Thm, x2642 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2640, x2641, x2642))(x2643, x2644)
    }
  })
  let t2637 = @ssreflect.thm_tac(fn(x2635 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2636 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2633 : @kernel.Thm, x2634 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2633, x2634))(x2635, x2636)
    }
  })
  let t2647 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x2639 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnA", @list.List([thm_store.get("mulnA")])), (x2638 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2637, x2638), x2639)), (x2646 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), t2645, x2646)), @ssreflect.done_tac)])
  thm_store.set("mulnAC", @sections.section_proof(@list.List(["m", "n", "p"]), @term_syntax.parse_term("(n : Num) * (m : Num) * (p : Num) == n * p * m"), t2647))
}

///|
/// muln_eq0
fn step_178() -> Unit raise {
  let t2668 = @tactics.try_tac(@ssreflect.done_tac)
  let t2669 = @tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (fn(x2655 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x2655
    (x2663 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln0", @list.List([thm_store.get("muln0")])), fn(x2657 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let tmp_arg1 = x2657
      (x2662 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), fn(x2659 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let tmp_arg2 = x2659
        let t2661 = @ssreflect.get_arg_thm(tmp_arg2)
        arg_tac(@ssreflect.ArgType::Arg_theorem(@bool.conj(@ssreflect.get_arg_thm(tmp_arg1), t2661)))
      }, x2662)
    }, x2663)
  })(@ssreflect.thm_tac(fn(x2666 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2667 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2664 : @kernel.Thm, x2665 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2664, x2665))(x2666, x2667)
    }
  }))), t2668)
  let t2654 = @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))]))
  let t2653 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))])
  let t2652 = @ssreflect.clear_assumption("m")
  let t2670 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2649 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x2648 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2648), x2649), @ssreflect.clear_assumption("n")), (x2651 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x2650 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2650), x2651)), t2652), @ssreflect.case), t2653), t2654), t2669), @ssreflect.arith_tac)])
  thm_store.set("muln_eq0", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("((m : Num) * (n : Num) == 0) == (m == 0 || n == 0)"), t2670))
}

///|
/// eqn_mul1
fn step_179() -> Unit raise {
  let t2677 = @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))]))]))
  let t2676 = @list.List([@tactics.all_tac, @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))]))])
  let t2675 = @ssreflect.clear_assumption("m")
  let t2678 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2672 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x2671 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2671), x2672), @ssreflect.clear_assumption("n")), (x2674 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x2673 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2673), x2674)), t2675), @ssreflect.case), t2676), t2677), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("eqn_mul1", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("((m : Num) * (n : Num) == 1) == (m == 1 && n == 1)"), t2678))
}

///|
/// muln_gt0
fn step_180() -> Unit raise {
  let t2685 = @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))]))
  let t2684 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))])
  let t2683 = @ssreflect.clear_assumption("m")
  let t2686 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2680 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x2679 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2679), x2680), @ssreflect.clear_assumption("n")), (x2682 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x2681 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2681), x2682)), t2683), @ssreflect.case), t2684), t2685), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("muln_gt0", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(0 < (m : Num) * (n : Num)) == (0 < m && 0 < n)"), t2686))
}

///|
/// leq_pmull
fn step_181() -> Unit raise {
  let t2715 = @ssreflect.thm_tac(fn(x2713 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2714 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2711 : @kernel.Thm, x2712 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2711, x2712))(x2713, x2714)
    }
  })
  let t2709 = @ssreflect.thm_tac(fn(x2707 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2708 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2705 : @kernel.Thm, x2706 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2705, x2706))(x2707, x2708)
    }
  })
  let t2717 = @tactics.then_tac((x2710 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t2709, x2710), (x2716 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_addr", @list.List([thm_store.get("leq_addr")])), t2715, x2716))
  let t2702 = @ssreflect.thm_tac(fn(x2700 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2701 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2698 : @kernel.Thm, x2699 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2698, x2699))(x2700, x2701)
    }
  })
  let t2704 = @ssreflect.conv_thm_tac((x2695 : @tactics.ThmTactic) => @tactics.disch_then(x2695), (x2703 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2702, x2703))
  let t2718 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2687 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x2687
    let t2693 = @ssreflect.thm_tac((x2692 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x2689 : @kernel.Thm) => @tactics.mp_tac(x2689), x2692))
    (x2694 : @tactics.Goal) => @ssreflect.use_arg_then2(("prednK", @list.List([thm_store.get("prednK")])), t2693, x2694)
  }), @tactics.beta_tac), t2704), t2717), @ssreflect.done_tac)])
  thm_store.set("leq_pmull", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("0 < (n : Num) → (m : Num) <= n * m"), t2718))
}

///|
/// leq_pmulr
fn step_182() -> Unit raise {
  let t2738 = @ssreflect.thm_tac(fn(x2736 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2737 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2734 : @kernel.Thm, x2735 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2734, x2735))(x2736, x2737)
    }
  })
  let t2740 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2719 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x2719
    (fn(x2721 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac = x2721
      (x2729 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_pmull", @list.List([thm_store.get("leq_pmull")])), fn(x2723 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x2723
        (x2728 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x2725 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x2725
          (x2727 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x2727)
        }, x2728)
      }, x2729)
    })(@ssreflect.thm_tac((x2733 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x2730 : @kernel.Thm) => @tactics.mp_tac(x2730), x2733)))
  }), @tactics.beta_tac), (x2739 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), t2738, x2739)), @ssreflect.done_tac)])
  thm_store.set("leq_pmulr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("0 < (n : Num) → (m : Num) <= m * n"), t2740))
}

///|
/// leq_mul2l
fn step_183() -> Unit raise {
  let t2764 = @ssreflect.thm_tac(fn(x2762 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2763 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2760 : @kernel.Thm, x2761 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2760, x2761))(x2762, x2763)
    }
  })
  let t2758 = @ssreflect.thm_tac(fn(x2756 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2757 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2754 : @kernel.Thm, x2755 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2754, x2755))(x2756, x2757)
    }
  })
  let t2751 = @ssreflect.thm_tac(fn(x2749 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2750 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2747 : @kernel.Thm, x2748 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2747, x2748))(x2749, x2750)
    }
  })
  let t2745 = @ssreflect.thm_tac(fn(x2743 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2744 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2741 : @kernel.Thm, x2742 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2741, x2742))(x2743, x2744)
    }
  })
  let t2767 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2746 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqE", @list.List([thm_store.get("leqE")])), t2745, x2746), (x2753 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_subr", @list.List([thm_store.get("muln_subr")])), (x2752 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2751, x2752), x2753)), (x2759 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_eq0", @list.List([thm_store.get("muln_eq0")])), t2758, x2759)), (x2766 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqE", @list.List([thm_store.get("leqE")])), (x2765 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2764, x2765), x2766)), @ssreflect.done_tac)])
  thm_store.set("leq_mul2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("((m : Num) * (n1 : Num) <= m * (n2 : Num)) == (m == 0 || n1 <= n2)"), t2767))
}

///|
/// leq_mul2r
fn step_184() -> Unit raise {
  let t2788 = @ssreflect.thm_tac(fn(x2786 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2787 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2784 : @kernel.Thm, x2785 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2784, x2785))(x2786, x2787)
    }
  })
  let t2777 = @list.List([@term_syntax.parse_term("(_1 : Num) * (m : Num)")])
  let t2782 = @ssreflect.thm_tac(fn(x2780 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2781 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2778 : @kernel.Thm, x2779 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t2777, x2778, x2779))(x2780, x2781)
    }
  })
  let t2790 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (fn(x2768 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x2768
    (x2776 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), fn(x2770 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x2770
      (x2775 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x2772 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x2772
        (x2774 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x2774)
      }, x2775)
    }, x2776)
  })((x2783 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2782, x2783))), (x2789 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2l", @list.List([thm_store.get("leq_mul2l")])), t2788, x2789)), @ssreflect.done_tac)])
  thm_store.set("leq_mul2r", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("((n1 : Num) * (m : Num) <= (n2 : Num) * m) == (m == 0 || n1 <= n2)"), t2790))
}

///|
/// leq_mul
fn step_185() -> Unit raise {
  let t2846 = @ssreflect.thm_tac(fn(x2844 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2845 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2842 : @kernel.Thm, x2843 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2842, x2843))(x2844, x2845)
    }
  })
  let t2840 = @ssreflect.thm_tac(fn(x2838 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2839 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2836 : @kernel.Thm, x2837 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2836, x2837))(x2838, x2839)
    }
  })
  let t2848 = @tactics.then_tac(@tactics.then_tac((x2841 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2r", @list.List([thm_store.get("leq_mul2r")])), t2840, x2841), (x2847 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_mn1", @list.List([])), t2846, x2847)), @ssreflect.done_tac)
  let t2849 = @tactics.disch_then(fn(x2834 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2835 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x2834, x2835)
    }
  })
  let t2831 = @ssreflect.thm_tac(fn(x2829 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2830 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2827 : @kernel.Thm, x2828 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2827, x2828))(x2829, x2830)
    }
  })
  let t2825 = @ssreflect.thm_tac(fn(x2823 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2824 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2821 : @kernel.Thm, x2822 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2821, x2822))(x2823, x2824)
    }
  })
  let t2833 = @tactics.then_tac(@tactics.then_tac((x2826 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2l", @list.List([thm_store.get("leq_mul2l")])), t2825, x2826), (x2832 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_mn2", @list.List([])), t2831, x2832)), @ssreflect.done_tac)
  let t2850 = @ssreflect.thenl_first(@tactics.ants_tac)(t2833)
  let t2851 = @tactics.then_tac((fn(x2792 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x2792
    (fn(x2794 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_1 = x2794
      (fn(x2796 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_2 = x2796
        (x2805 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), fn(x2798 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
          let fst_arg = x2798
          (fn(x2800 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
            let arg_tac_3 = x2800
            arg_tac_3(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m1 : Num) * (n2 : Num)")))
          })(fn(x2802 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg = x2802
            (x2804 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg, snd_arg, x2804)
          })
        }, x2805)
      })(fn(x2806 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let fst_arg_1 = x2806
        (fn(x2808 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
          let arg_tac_4 = x2808
          arg_tac_4(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m1 : Num) * (m2 : Num)")))
        })(fn(x2810 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_1 = x2810
          (x2812 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x2812)
        })
      })
    })(fn(x2813 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg_2 = x2813
      (fn(x2815 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_5 = x2815
        arg_tac_5(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(n1 : Num) * (n2 : Num)")))
      })(fn(x2817 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x2817
        (x2819 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg_2, snd_arg_2, x2819)
      })
    })
  })((x2820 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x2820)), @tactics.beta_tac)
  let t2791 = @ssreflect.move_(@list.List(["le_mn2"]))
  let t2852 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_mn1"]))), t2791), t2851, t2850, t2849, t2848])
  thm_store.set("leq_mul", @sections.section_proof(@list.List(["m1", "m2", "n1", "n2"]), @term_syntax.parse_term("(m1 : Num) <= (n1 : Num) → (m2 : Num) <= (n2 : Num) → m1 * m2 <= n1 * n2"), t2852))
}

///|
/// eqn_mul2l
fn step_186() -> Unit raise {
  let t2877 = @ssreflect.thm_tac(fn(x2875 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2876 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2873 : @kernel.Thm, x2874 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2873, x2874))(x2875, x2876)
    }
  })
  let t2870 = @ssreflect.thm_tac(fn(x2868 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2869 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2866 : @kernel.Thm, x2867 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2866, x2867))(x2868, x2869)
    }
  })
  let t2863 = @ssreflect.thm_tac(fn(x2861 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2862 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2859 : @kernel.Thm, x2860 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2859, x2860))(x2861, x2862)
    }
  })
  let t2865 = @ssreflect.repeat_tactic(1L, 9L, (x2864 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2l", @list.List([thm_store.get("leq_mul2l")])), t2863, x2864))
  let t2857 = @ssreflect.thm_tac(fn(x2855 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2856 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2853 : @kernel.Thm, x2854 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2853, x2854))(x2855, x2856)
    }
  })
  let t2880 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2858 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t2857, x2858), t2865), (x2872 : @tactics.Goal) => @ssreflect.use_arg_then2(("orb_andr", @list.List([@ssrbool.thm("orb_andr")])), (x2871 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2870, x2871), x2872)), (x2879 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), (x2878 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2877, x2878), x2879)), @ssreflect.done_tac)])
  thm_store.set("eqn_mul2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("((m : Num) * (n1 : Num) == m * (n2 : Num)) == (m == 0 || n1 == n2)"), t2880))
}

///|
/// eqn_mul2r
fn step_187() -> Unit raise {
  let t2905 = @ssreflect.thm_tac(fn(x2903 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2904 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2901 : @kernel.Thm, x2902 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2901, x2902))(x2903, x2904)
    }
  })
  let t2898 = @ssreflect.thm_tac(fn(x2896 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2897 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2894 : @kernel.Thm, x2895 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2894, x2895))(x2896, x2897)
    }
  })
  let t2891 = @ssreflect.thm_tac(fn(x2889 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2890 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2887 : @kernel.Thm, x2888 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2887, x2888))(x2889, x2890)
    }
  })
  let t2893 = @ssreflect.repeat_tactic(1L, 9L, (x2892 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2r", @list.List([thm_store.get("leq_mul2r")])), t2891, x2892))
  let t2885 = @ssreflect.thm_tac(fn(x2883 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2884 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2881 : @kernel.Thm, x2882 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2881, x2882))(x2883, x2884)
    }
  })
  let t2908 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x2886 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t2885, x2886), t2893), (x2900 : @tactics.Goal) => @ssreflect.use_arg_then2(("orb_andr", @list.List([@ssrbool.thm("orb_andr")])), (x2899 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2898, x2899), x2900)), (x2907 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), (x2906 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2905, x2906), x2907)), @ssreflect.done_tac)])
  thm_store.set("eqn_mul2r", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("((n1 : Num) * (m : Num) == (n2 : Num) * m) == (m == 0 || n1 == n2)"), t2908))
}

///|
/// leq_pmul2l
fn step_188() -> Unit raise {
  let t2939 = @tactics.then_tac((x2935 : @tactics.Goal) => @ssreflect.use_arg_then2(("NOT_SUC", @list.List([@nums.thm("NOT_SUC")])), fn(x2933 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x2933
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x2935), (x2938 : @tactics.Goal) => @ssreflect.use_arg_then2(("orFb", @list.List([@ssrbool.thm("orFb")])), fn(x2936 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x2936
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x2938))
  let t2931 = @ssreflect.thm_tac(fn(x2929 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2930 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2927 : @kernel.Thm, x2928 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2927, x2928))(x2929, x2930)
    }
  })
  let t2924 = @ssreflect.thm_tac(fn(x2922 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2923 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2920 : @kernel.Thm, x2921 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2920, x2921))(x2922, x2923)
    }
  })
  let t2926 = @ssreflect.conv_thm_tac((x2917 : @tactics.ThmTactic) => @tactics.disch_then(x2917), (x2925 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2924, x2925))
  let t2940 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2909 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x2909
    let t2915 = @ssreflect.thm_tac((x2914 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x2911 : @kernel.Thm) => @tactics.mp_tac(x2911), x2914))
    (x2916 : @tactics.Goal) => @ssreflect.use_arg_then2(("prednK", @list.List([thm_store.get("prednK")])), t2915, x2916)
  }), @tactics.beta_tac), t2926), (x2932 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2l", @list.List([thm_store.get("leq_mul2l")])), t2931, x2932)), t2939), @ssreflect.done_tac)])
  thm_store.set("leq_pmul2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("0 < (m : Num) → (m * (n1 : Num) <= m * (n2 : Num)) == (n1 <= n2)"), t2940))
}

///|
/// leq_pmul2r
fn step_189() -> Unit raise {
  let t2971 = @tactics.then_tac((x2967 : @tactics.Goal) => @ssreflect.use_arg_then2(("NOT_SUC", @list.List([@nums.thm("NOT_SUC")])), fn(x2965 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x2965
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x2967), (x2970 : @tactics.Goal) => @ssreflect.use_arg_then2(("orFb", @list.List([@ssrbool.thm("orFb")])), fn(x2968 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x2968
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x2970))
  let t2963 = @ssreflect.thm_tac(fn(x2961 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2962 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2959 : @kernel.Thm, x2960 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2959, x2960))(x2961, x2962)
    }
  })
  let t2956 = @ssreflect.thm_tac(fn(x2954 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2955 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2952 : @kernel.Thm, x2953 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2952, x2953))(x2954, x2955)
    }
  })
  let t2958 = @ssreflect.conv_thm_tac((x2949 : @tactics.ThmTactic) => @tactics.disch_then(x2949), (x2957 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2956, x2957))
  let t2972 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2941 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x2941
    let t2947 = @ssreflect.thm_tac((x2946 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x2943 : @kernel.Thm) => @tactics.mp_tac(x2943), x2946))
    (x2948 : @tactics.Goal) => @ssreflect.use_arg_then2(("prednK", @list.List([thm_store.get("prednK")])), t2947, x2948)
  }), @tactics.beta_tac), t2958), (x2964 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2r", @list.List([thm_store.get("leq_mul2r")])), t2963, x2964)), t2971), @ssreflect.done_tac)])
  thm_store.set("leq_pmul2r", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("0 < (m : Num) → ((n1 : Num) * m <= (n2 : Num) * m) == (n1 <= n2)"), t2972))
}

///|
/// eqn_pmul2l
fn step_190() -> Unit raise {
  let t3003 = @tactics.then_tac((x2999 : @tactics.Goal) => @ssreflect.use_arg_then2(("NOT_SUC", @list.List([@nums.thm("NOT_SUC")])), fn(x2997 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x2997
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x2999), (x3002 : @tactics.Goal) => @ssreflect.use_arg_then2(("orFb", @list.List([@ssrbool.thm("orFb")])), fn(x3000 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x3000
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x3002))
  let t2995 = @ssreflect.thm_tac(fn(x2993 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2994 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2991 : @kernel.Thm, x2992 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2991, x2992))(x2993, x2994)
    }
  })
  let t2988 = @ssreflect.thm_tac(fn(x2986 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x2987 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x2984 : @kernel.Thm, x2985 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x2984, x2985))(x2986, x2987)
    }
  })
  let t2990 = @ssreflect.conv_thm_tac((x2981 : @tactics.ThmTactic) => @tactics.disch_then(x2981), (x2989 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t2988, x2989))
  let t3004 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2973 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x2973
    let t2979 = @ssreflect.thm_tac((x2978 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x2975 : @kernel.Thm) => @tactics.mp_tac(x2975), x2978))
    (x2980 : @tactics.Goal) => @ssreflect.use_arg_then2(("prednK", @list.List([thm_store.get("prednK")])), t2979, x2980)
  }), @tactics.beta_tac), t2990), (x2996 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_mul2l", @list.List([thm_store.get("eqn_mul2l")])), t2995, x2996)), t3003), @ssreflect.done_tac)])
  thm_store.set("eqn_pmul2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("0 < (m : Num) → (m * (n1 : Num) == m * (n2 : Num)) == (n1 == n2)"), t3004))
}

///|
/// eqn_pmul2r
fn step_191() -> Unit raise {
  let t3035 = @tactics.then_tac((x3031 : @tactics.Goal) => @ssreflect.use_arg_then2(("NOT_SUC", @list.List([@nums.thm("NOT_SUC")])), fn(x3029 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x3029
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x3031), (x3034 : @tactics.Goal) => @ssreflect.use_arg_then2(("orFb", @list.List([@ssrbool.thm("orFb")])), fn(x3032 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x3032
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x3034))
  let t3027 = @ssreflect.thm_tac(fn(x3025 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3026 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3023 : @kernel.Thm, x3024 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3023, x3024))(x3025, x3026)
    }
  })
  let t3020 = @ssreflect.thm_tac(fn(x3018 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3019 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3016 : @kernel.Thm, x3017 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3016, x3017))(x3018, x3019)
    }
  })
  let t3022 = @ssreflect.conv_thm_tac((x3013 : @tactics.ThmTactic) => @tactics.disch_then(x3013), (x3021 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3020, x3021))
  let t3036 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x3005 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x3005
    let t3011 = @ssreflect.thm_tac((x3010 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x3007 : @kernel.Thm) => @tactics.mp_tac(x3007), x3010))
    (x3012 : @tactics.Goal) => @ssreflect.use_arg_then2(("prednK", @list.List([thm_store.get("prednK")])), t3011, x3012)
  }), @tactics.beta_tac), t3022), (x3028 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_mul2r", @list.List([thm_store.get("eqn_mul2r")])), t3027, x3028)), t3035), @ssreflect.done_tac)])
  thm_store.set("eqn_pmul2r", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("0 < (m : Num) → ((n1 : Num) * m == (n2 : Num) * m) == (n1 == n2)"), t3036))
}

///|
/// ltn_mul2l
fn step_192() -> Unit raise {
  let t3060 = @ssreflect.thm_tac(fn(x3058 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3059 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3056 : @kernel.Thm, x3057 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3056, x3057))(x3058, x3059)
    }
  })
  let t3054 = @ssreflect.thm_tac(fn(x3052 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3053 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3050 : @kernel.Thm, x3051 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3050, x3051))(x3052, x3053)
    }
  })
  let t3047 = @ssreflect.thm_tac(fn(x3045 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3046 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3043 : @kernel.Thm, x3044 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3043, x3044))(x3045, x3046)
    }
  })
  let t3049 = @ssreflect.repeat_tactic(1L, 9L, (x3048 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t3047, x3048))
  let t3041 = @ssreflect.thm_tac(fn(x3039 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3040 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3037 : @kernel.Thm, x3038 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3037, x3038))(x3039, x3040)
    }
  })
  let t3062 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3042 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt0n", @list.List([thm_store.get("lt0n")])), t3041, x3042), t3049), (x3055 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2l", @list.List([thm_store.get("leq_mul2l")])), t3054, x3055)), (x3061 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_or", @list.List([@ssrbool.thm("negb_or")])), t3060, x3061)), @ssreflect.done_tac)])
  thm_store.set("ltn_mul2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("((m : Num) * (n1 : Num) < m * (n2 : Num)) == (0 < m && n1 < n2)"), t3062))
}

///|
/// ltn_mul2r
fn step_193() -> Unit raise {
  let t3086 = @ssreflect.thm_tac(fn(x3084 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3085 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3082 : @kernel.Thm, x3083 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3082, x3083))(x3084, x3085)
    }
  })
  let t3080 = @ssreflect.thm_tac(fn(x3078 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3079 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3076 : @kernel.Thm, x3077 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3076, x3077))(x3078, x3079)
    }
  })
  let t3073 = @ssreflect.thm_tac(fn(x3071 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3072 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3069 : @kernel.Thm, x3070 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3069, x3070))(x3071, x3072)
    }
  })
  let t3075 = @ssreflect.repeat_tactic(1L, 9L, (x3074 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t3073, x3074))
  let t3067 = @ssreflect.thm_tac(fn(x3065 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3066 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3063 : @kernel.Thm, x3064 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3063, x3064))(x3065, x3066)
    }
  })
  let t3088 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3068 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt0n", @list.List([thm_store.get("lt0n")])), t3067, x3068), t3075), (x3081 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2r", @list.List([thm_store.get("leq_mul2r")])), t3080, x3081)), (x3087 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_or", @list.List([@ssrbool.thm("negb_or")])), t3086, x3087)), @ssreflect.done_tac)])
  thm_store.set("ltn_mul2r", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("((n1 : Num) * (m : Num) < (n2 : Num) * m) == (0 < m && n1 < n2)"), t3088))
}

///|
/// ltn_pmul2l
fn step_194() -> Unit raise {
  let t3123 = @ssreflect.thm_tac(fn(x3121 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3122 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3119 : @kernel.Thm, x3120 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3119, x3120))(x3121, x3122)
    }
  })
  let t3117 = @ssreflect.thm_tac(fn(x3115 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3116 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3113 : @kernel.Thm, x3114 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3113, x3114))(x3115, x3116)
    }
  })
  let t3111 = @ssreflect.thm_tac(fn(x3109 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3110 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3107 : @kernel.Thm, x3108 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3107, x3108))(x3109, x3110)
    }
  })
  let t3125 = @tactics.then_tac(@tactics.then_tac((x3112 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_mul2l", @list.List([thm_store.get("ltn_mul2l")])), t3111, x3112), (x3118 : @tactics.Goal) => @ssreflect.use_arg_then2(("LT_0", @list.List([@arith.thm("LT_0")])), t3117, x3118)), (x3124 : @tactics.Goal) => @ssreflect.use_arg_then2(("andTb", @list.List([@ssrbool.thm("andTb")])), t3123, x3124))
  let t3104 = @ssreflect.thm_tac(fn(x3102 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3103 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3100 : @kernel.Thm, x3101 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3100, x3101))(x3102, x3103)
    }
  })
  let t3106 = @ssreflect.conv_thm_tac((x3097 : @tactics.ThmTactic) => @tactics.disch_then(x3097), (x3105 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3104, x3105))
  let t3126 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x3089 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x3089
    let t3095 = @ssreflect.thm_tac((x3094 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x3091 : @kernel.Thm) => @tactics.mp_tac(x3091), x3094))
    (x3096 : @tactics.Goal) => @ssreflect.use_arg_then2(("prednK", @list.List([thm_store.get("prednK")])), t3095, x3096)
  }), @tactics.beta_tac), t3106), t3125), @ssreflect.done_tac)])
  thm_store.set("ltn_pmul2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("0 < (m : Num) → (m * (n1 : Num) < m * (n2 : Num)) == (n1 < n2)"), t3126))
}

///|
/// ltn_pmul2r
fn step_195() -> Unit raise {
  let t3155 = @ssreflect.thm_tac(fn(x3153 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3154 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3151 : @kernel.Thm, x3152 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3151, x3152))(x3153, x3154)
    }
  })
  let t3149 = @ssreflect.thm_tac(fn(x3147 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3148 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3145 : @kernel.Thm, x3146 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3145, x3146))(x3147, x3148)
    }
  })
  let t3157 = @tactics.then_tac((x3150 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_mul2r", @list.List([thm_store.get("ltn_mul2r")])), t3149, x3150), (x3156 : @tactics.Goal) => @ssreflect.use_arg_then2(("LT_0", @list.List([@arith.thm("LT_0")])), t3155, x3156))
  let t3142 = @ssreflect.thm_tac(fn(x3140 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3141 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3138 : @kernel.Thm, x3139 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3138, x3139))(x3140, x3141)
    }
  })
  let t3144 = @ssreflect.conv_thm_tac((x3135 : @tactics.ThmTactic) => @tactics.disch_then(x3135), (x3143 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3142, x3143))
  let t3158 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x3127 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x3127
    let t3133 = @ssreflect.thm_tac((x3132 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x3129 : @kernel.Thm) => @tactics.mp_tac(x3129), x3132))
    (x3134 : @tactics.Goal) => @ssreflect.use_arg_then2(("prednK", @list.List([thm_store.get("prednK")])), t3133, x3134)
  }), @tactics.beta_tac), t3144), t3157), @ssreflect.done_tac)])
  thm_store.set("ltn_pmul2r", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("0 < (m : Num) → ((n1 : Num) * m < (n2 : Num) * m) == (n1 < n2)"), t3158))
}

///|
/// ltn_Pmull
fn step_196() -> Unit raise {
  let t3172 = @ssreflect.thm_tac(fn(x3170 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3171 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3168 : @kernel.Thm, x3169 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3168, x3169))(x3170, x3171)
    }
  })
  let t3160 = @list.List([@term_syntax.parse_term("(m : _)")])
  let t3165 = @ssreflect.thm_tac(fn(x3163 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3164 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3161 : @kernel.Thm, x3162 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([1L]), t3160, x3161, x3162))(x3163, x3164)
    }
  })
  let t3174 = @tactics.then_tac((x3167 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul1n", @list.List([thm_store.get("mul1n")])), (x3166 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3165, x3166), x3167), (x3173 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_pmul2r", @list.List([thm_store.get("ltn_pmul2r")])), t3172, x3173))
  let t3159 = @ssreflect.move_(@list.List(["m_gt0"]))
  let t3175 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["lt1n"]))), t3159), t3174), @ssreflect.done_tac)])
  thm_store.set("ltn_Pmull", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("1 < (n : Num) → 0 < (m : Num) → m < n * m"), t3175))
}

///|
/// ltn_Pmulr
fn step_197() -> Unit raise {
  let t3187 = @ssreflect.thm_tac(fn(x3185 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3186 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3183 : @kernel.Thm, x3184 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3183, x3184))(x3185, x3186)
    }
  })
  let t3181 = @ssreflect.thm_tac(fn(x3179 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3180 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3177 : @kernel.Thm, x3178 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3177, x3178))(x3179, x3180)
    }
  })
  let t3189 = @tactics.then_tac((x3182 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), t3181, x3182), (x3188 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_Pmull", @list.List([thm_store.get("ltn_Pmull")])), t3187, x3188))
  let t3176 = @ssreflect.move_(@list.List(["m_gt0"]))
  let t3190 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["lt1n"]))), t3176), t3189), @ssreflect.done_tac)])
  thm_store.set("ltn_Pmulr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("1 < (n : Num) → 0 < (m : Num) → m < m * n"), t3190))
}

///|
/// ltn_mul
fn step_198() -> Unit raise {
  let t3250 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3249 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt_mn2", @list.List([])), (x3248 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3248), x3249), @ssreflect.clear_assumption("lt_mn2")), @tactics.beta_tac), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3247 = @tactics.try_tac(@ssreflect.done_tac)
  let t3245 = @ssreflect.thm_tac(fn(x3243 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3244 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3241 : @kernel.Thm, x3242 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3241, x3242))(x3243, x3244)
    }
  })
  let t3251 = @tactics.then_tac((x3246 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_pmul2r", @list.List([thm_store.get("ltn_pmul2r")])), t3245, x3246), t3247)
  let t3252 = @tactics.disch_then(fn(x3239 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3240 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x3239, x3240)
    }
  })
  let t3237 = @ssreflect.thm_tac(fn(x3235 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3236 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3233 : @kernel.Thm, x3234 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3233, x3234))(x3235, x3236)
    }
  })
  let t3231 = @ssreflect.thm_tac(fn(x3229 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3230 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3227 : @kernel.Thm, x3228 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3227, x3228))(x3229, x3230)
    }
  })
  let t3225 = @ssreflect.thm_tac(fn(x3223 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3224 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3221 : @kernel.Thm, x3222 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3221, x3222))(x3223, x3224)
    }
  })
  let t3253 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3226 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul2l", @list.List([thm_store.get("leq_mul2l")])), t3225, x3226), (x3232 : @tactics.Goal) => @ssreflect.use_arg_then2(("orbC", @list.List([@ssrbool.thm("orbC")])), t3231, x3232)), (x3238 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), t3237, x3238)), @ssreflect.done_tac)
  let t3254 = @tactics.then_tac((fn(x3192 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x3192
    (fn(x3194 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_1 = x3194
      (fn(x3196 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_2 = x3196
        (x3205 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_ltn_trans", @list.List([thm_store.get("leq_ltn_trans")])), fn(x3198 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
          let fst_arg = x3198
          (fn(x3200 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
            let arg_tac_3 = x3200
            arg_tac_3(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m1 : Num) * (n2 : Num)")))
          })(fn(x3202 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg = x3202
            (x3204 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg, snd_arg, x3204)
          })
        }, x3205)
      })(fn(x3206 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let fst_arg_1 = x3206
        (fn(x3208 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
          let arg_tac_4 = x3208
          arg_tac_4(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m1 : Num) * (m2 : Num)")))
        })(fn(x3210 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_1 = x3210
          (x3212 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x3212)
        })
      })
    })(fn(x3213 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg_2 = x3213
      (fn(x3215 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_5 = x3215
        arg_tac_5(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(n1 : Num) * (n2 : Num)")))
      })(fn(x3217 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x3217
        (x3219 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg_2, snd_arg_2, x3219)
      })
    })
  })((x3220 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3220)), @tactics.beta_tac)
  let t3191 = @ssreflect.move_(@list.List(["lt_mn2"]))
  let t3255 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["lt_mn1"]))), t3191), t3254, @tactics.ants_tac, t3253, t3252, t3251, t3250])
  thm_store.set("ltn_mul", @sections.section_proof(@list.List(["m1", "m2", "n1", "n2"]), @term_syntax.parse_term("(m1 : Num) < (n1 : Num) → (m2 : Num) < (n2 : Num) → m1 * m2 < n1 * n2"), t3255))
}

///|
/// maxn_mulr
fn step_199() -> Unit raise {
  let t3296 = @ssreflect.thm_tac(fn(x3294 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3295 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3292 : @kernel.Thm, x3293 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3292, x3293))(x3294, x3295)
    }
  })
  let t3291 = @tactics.try_tac(@ssreflect.done_tac)
  let t3289 = @ssreflect.thm_tac(fn(x3287 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3288 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3285 : @kernel.Thm, x3286 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3285, x3286))(x3287, x3288)
    }
  })
  let t3278 = @list.List([@term_syntax.parse_term("SUC((n : Num)) * (_1 : Num)")])
  let t3283 = @ssreflect.thm_tac(fn(x3281 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3282 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3279 : @kernel.Thm, x3280 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t3278, x3279, x3280))(x3281, x3282)
    }
  })
  let t3276 = @ssreflect.thm_tac(fn(x3274 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3275 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3272 : @kernel.Thm, x3273 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3272, x3273))(x3274, x3275)
    }
  })
  let t3298 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3277 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn", @list.List([thm_store.get("maxn")])), t3276, x3277)), (x3284 : @tactics.Goal) => @ssreflect.use_arg_then2(("fun_if", @list.List([@ssrbool.thm("fun_if#v1")])), t3283, x3284)), (x3290 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_pmul2l", @list.List([thm_store.get("ltn_pmul2l")])), t3289, x3290)), t3291), (x3297 : @tactics.Goal) => @ssreflect.use_arg_then2(("LT_0", @list.List([@arith.thm("LT_0")])), t3296, x3297)), @ssreflect.done_tac)
  let t3269 = @ssreflect.thm_tac(fn(x3267 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3268 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3265 : @kernel.Thm, x3266 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3265, x3266))(x3267, x3268)
    }
  })
  let t3263 = @ssreflect.thm_tac(fn(x3261 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3262 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3259 : @kernel.Thm, x3260 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3259, x3260))(x3261, x3262)
    }
  })
  let t3271 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3264 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t3263, x3264)), (x3270 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxnn", @list.List([thm_store.get("maxnn")])), t3269, x3270)), @ssreflect.done_tac)
  let t3258 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t3299 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3257 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x3256 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3256), x3257), @ssreflect.clear_assumption("m")), @ssreflect.case), t3258))(t3271), t3298])
  thm_store.set("maxn_mulr", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("(m : Num) * maxn((n1 : Num), (n2 : Num)) == maxn(m * n1, m * n2)"), t3299))
}

///|
/// maxn_mull
fn step_200() -> Unit raise {
  let t3320 = @ssreflect.thm_tac(fn(x3318 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3319 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3316 : @kernel.Thm, x3317 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3316, x3317))(x3318, x3319)
    }
  })
  let t3309 = @list.List([@term_syntax.parse_term("(_1 : Num) * (n : Num)")])
  let t3314 = @ssreflect.thm_tac(fn(x3312 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3313 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3310 : @kernel.Thm, x3311 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t3309, x3310, x3311))(x3312, x3313)
    }
  })
  let t3322 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (fn(x3300 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x3300
    (x3308 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), fn(x3302 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x3302
      (x3307 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x3304 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x3304
        (x3306 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x3306)
      }, x3307)
    }, x3308)
  })((x3315 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3314, x3315))), (x3321 : @tactics.Goal) => @ssreflect.use_arg_then2(("maxn_mulr", @list.List([thm_store.get("maxn_mulr")])), t3320, x3321)), @ssreflect.done_tac)])
  thm_store.set("maxn_mull", @sections.section_proof(@list.List(["m1", "m2", "n"]), @term_syntax.parse_term("maxn((m1 : Num), (m2 : Num)) * (n : Num) == maxn(m1 * n, m2 * n)"), t3322))
}

///|
/// minn_mulr
fn step_201() -> Unit raise {
  let t3369 = @ssreflect.thm_tac(fn(x3367 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3368 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3365 : @kernel.Thm, x3366 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3365, x3366))(x3367, x3368)
    }
  })
  let t3364 = @tactics.try_tac(@ssreflect.done_tac)
  let t3362 = @ssreflect.thm_tac(fn(x3360 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3361 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3358 : @kernel.Thm, x3359 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3358, x3359))(x3360, x3361)
    }
  })
  let t3351 = @list.List([@term_syntax.parse_term("SUC((n : Num)) * (_1 : Num)")])
  let t3356 = @ssreflect.thm_tac(fn(x3354 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3355 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3352 : @kernel.Thm, x3353 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t3351, x3352, x3353))(x3354, x3355)
    }
  })
  let t3349 = @ssreflect.thm_tac(fn(x3347 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3348 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3345 : @kernel.Thm, x3346 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3345, x3346))(x3347, x3348)
    }
  })
  let t3371 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3350 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t3349, x3350)), (x3357 : @tactics.Goal) => @ssreflect.use_arg_then2(("fun_if", @list.List([@ssrbool.thm("fun_if#v1")])), t3356, x3357)), (x3363 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_pmul2l", @list.List([thm_store.get("ltn_pmul2l")])), t3362, x3363)), t3364), (x3370 : @tactics.Goal) => @ssreflect.use_arg_then2(("LT_0", @list.List([@arith.thm("LT_0")])), t3369, x3370))
  let t3342 = @ssreflect.thm_tac(fn(x3340 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3341 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3338 : @kernel.Thm, x3339 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3338, x3339))(x3340, x3341)
    }
  })
  let t3336 = @ssreflect.thm_tac(fn(x3334 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3335 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3332 : @kernel.Thm, x3333 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3332, x3333))(x3334, x3335)
    }
  })
  let t3330 = @ssreflect.thm_tac(fn(x3328 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3329 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3326 : @kernel.Thm, x3327 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3326, x3327))(x3328, x3329)
    }
  })
  let t3344 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3331 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t3330, x3331)), (x3337 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn", @list.List([thm_store.get("minn")])), t3336, x3337)), (x3343 : @tactics.Goal) => @ssreflect.use_arg_then2(("if_same", @list.List([@ssrbool.thm("if_same#v1")])), t3342, x3343)), @ssreflect.done_tac)
  let t3325 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t3372 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3324 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x3323 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3323), x3324), @ssreflect.clear_assumption("m")), @ssreflect.case), t3325))(t3344), t3371])
  thm_store.set("minn_mulr", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("(m : Num) * minn((n1 : Num), (n2 : Num)) == minn(m * n1, m * n2)"), t3372))
}

///|
/// minn_mull
fn step_202() -> Unit raise {
  let t3393 = @ssreflect.thm_tac(fn(x3391 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3392 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3389 : @kernel.Thm, x3390 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3389, x3390))(x3391, x3392)
    }
  })
  let t3382 = @list.List([@term_syntax.parse_term("(_1 : Num) * (n : Num)")])
  let t3387 = @ssreflect.thm_tac(fn(x3385 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3386 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3383 : @kernel.Thm, x3384 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t3382, x3383, x3384))(x3385, x3386)
    }
  })
  let t3395 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (fn(x3373 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x3373
    (x3381 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), fn(x3375 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x3375
      (x3380 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x3377 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x3377
        (x3379 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x3379)
      }, x3380)
    }, x3381)
  })((x3388 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3387, x3388))), (x3394 : @tactics.Goal) => @ssreflect.use_arg_then2(("minn_mulr", @list.List([thm_store.get("minn_mulr")])), t3393, x3394)), @ssreflect.done_tac)])
  thm_store.set("minn_mull", @sections.section_proof(@list.List(["m1", "m2", "n"]), @term_syntax.parse_term("minn((m1 : Num), (m2 : Num)) * (n : Num) == minn(m1 * n, m2 * n)"), t3395))
}

///|
/// Formal_ineqs/lib/ssrnat.hl:1403
fn step_203() -> Unit {
  @printer.parse_as_infix("^", (24L, "left"))
}

///|
/// Formal_ineqs/lib/ssrnat.hl:1404
fn step_204() -> Unit raise {
  @preterm.override_interface("^", @term_syntax.parse_term("EXP"))
}

///|
/// expn0
fn step_205() -> Unit raise {
  let t3399 = @list.List([@tactics.then_tac((x3398 : @tactics.Goal) => @ssreflect.use_arg_then2(("EXP", @list.List([@arith.thm("EXP")])), fn(x3396 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x3396
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x3398), @ssreflect.done_tac)])
  thm_store.set("expn0", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("EXP((m : Num), 0) == 1"), t3399))
}

///|
/// expn1
fn step_206() -> Unit raise {
  let t3403 = @list.List([@tactics.then_tac((x3402 : @tactics.Goal) => @ssreflect.use_arg_then2(("EXP_1", @list.List([@arith.thm("EXP_1")])), fn(x3400 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x3400
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x3402), @ssreflect.done_tac)])
  thm_store.set("expn1", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("EXP((m : Num), 1) == m"), t3403))
}

///|
/// expnS
fn step_207() -> Unit raise {
  let t3407 = @list.List([@tactics.then_tac((x3406 : @tactics.Goal) => @ssreflect.use_arg_then2(("EXP", @list.List([@arith.thm("EXP")])), fn(x3404 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x3404
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x3406), @ssreflect.done_tac)])
  thm_store.set("expnS", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("EXP((m : Num), SUC((n : Num))) == m * EXP(m, n)"), t3407))
}

///|
/// expnSr
fn step_208() -> Unit raise {
  let t3418 = @ssreflect.thm_tac(fn(x3416 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3417 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3414 : @kernel.Thm, x3415 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3414, x3415))(x3416, x3417)
    }
  })
  let t3412 = @ssreflect.thm_tac(fn(x3410 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3411 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3408 : @kernel.Thm, x3409 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3408, x3409))(x3410, x3411)
    }
  })
  let t3420 = @list.List([@tactics.then_tac(@tactics.then_tac((x3413 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), t3412, x3413), (x3419 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3418, x3419)), @ssreflect.done_tac)])
  thm_store.set("expnSr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("EXP((m : Num), SUC((n : Num))) == EXP(m, n) * m"), t3420))
}

///|
/// exp0n
fn step_209() -> Unit raise {
  let t3441 = @ssreflect.thm_tac(fn(x3439 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3440 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3437 : @kernel.Thm, x3438 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3437, x3438))(x3439, x3440)
    }
  })
  let t3435 = @ssreflect.thm_tac(fn(x3433 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3434 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3431 : @kernel.Thm, x3432 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3431, x3432))(x3433, x3434)
    }
  })
  let t3443 = @tactics.then_tac(@tactics.then_tac((x3436 : @tactics.Goal) => @ssreflect.use_arg_then2(("EXP", @list.List([@arith.thm("EXP")])), t3435, x3436), (x3442 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t3441, x3442)), @ssreflect.done_tac)
  let t3428 = @ssreflect.thm_tac(fn(x3426 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3427 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3424 : @kernel.Thm, x3425 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3424, x3425))(x3426, x3427)
    }
  })
  let t3430 = @tactics.then_tac((x3429 : @tactics.Goal) => @ssreflect.use_arg_then2(("LT_REFL", @list.List([@arith.thm("LT_REFL")])), t3428, x3429), @ssreflect.done_tac)
  let t3423 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t3444 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3422 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x3421 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3421), x3422), @ssreflect.clear_assumption("n")), @ssreflect.case), t3423))(t3430), t3443])
  thm_store.set("exp0n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("0 < (n : Num) → EXP(0, n) == 0"), t3444))
}

///|
/// exp1n
fn step_210() -> Unit raise {
  let t3463 = @ssreflect.thm_tac(fn(x3461 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3462 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3459 : @kernel.Thm, x3460 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3459, x3460))(x3461, x3462)
    }
  })
  let t3457 = @ssreflect.thm_tac(fn(x3455 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3456 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3453 : @kernel.Thm, x3454 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3453, x3454))(x3455, x3456)
    }
  })
  let t3465 = @tactics.then_tac((x3458 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3457, x3458), (x3464 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul1n", @list.List([thm_store.get("mul1n")])), t3463, x3464))
  let t3451 = @ssreflect.thm_tac(fn(x3449 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3450 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3447 : @kernel.Thm, x3448 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3447, x3448))(x3449, x3450)
    }
  })
  let t3466 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3446 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x3445 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3445), x3446), @ssreflect.clear_assumption("n")), @ssreflect.elim), @list.List([(x3452 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3451, x3452), t3465])), @ssreflect.done_tac)])
  thm_store.set("exp1n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("EXP(1, (n : Num)) == 1"), t3466))
}

///|
/// expn_add
fn step_211() -> Unit raise {
  let t3516 = @ssreflect.thm_tac(fn(x3514 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3515 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3512 : @kernel.Thm, x3513 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3512, x3513))(x3514, x3515)
    }
  })
  let t3510 = @ssreflect.thm_tac(fn(x3508 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3509 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3506 : @kernel.Thm, x3507 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3506, x3507))(x3508, x3509)
    }
  })
  let t3518 = @tactics.then_tac(@tactics.then_tac((x3511 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), t3510, x3511), (x3517 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnA", @list.List([thm_store.get("mulnA")])), t3516, x3517)), @ssreflect.done_tac)
  let t3502 = @ssreflect.thm_tac(fn(x3500 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3501 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3498 : @kernel.Thm, x3499 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3498, x3499))(x3500, x3501)
    }
  })
  let t3504 = @ssreflect.repeat_tactic(1L, 9L, (x3503 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3502, x3503))
  let t3496 = @ssreflect.thm_tac(fn(x3494 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3495 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3492 : @kernel.Thm, x3493 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3492, x3493))(x3494, x3495)
    }
  })
  let t3491 = @tactics.try_tac(@ssreflect.done_tac)
  let t3488 = @ssreflect.thm_tac(fn(x3486 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3487 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3484 : @kernel.Thm, x3485 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3484, x3485))(x3486, x3487)
    }
  })
  let t3490 = @ssreflect.repeat_tactic(0L, 10L, (x3489 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t3488, x3489))
  let t3481 = @ssreflect.thm_tac(fn(x3479 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3480 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3477 : @kernel.Thm, x3478 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3477, x3478))(x3479, x3480)
    }
  })
  let t3483 = @ssreflect.repeat_tactic(0L, 10L, (x3482 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul1n", @list.List([thm_store.get("mul1n")])), t3481, x3482))
  let t3475 = @ssreflect.thm_tac(fn(x3473 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3474 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3471 : @kernel.Thm, x3472 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3471, x3472))(x3473, x3474)
    }
  })
  let t3505 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x3476 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3475, x3476)), t3483), t3490), t3491), (x3497 : @tactics.Goal) => @ssreflect.use_arg_then2(("addSn", @list.List([thm_store.get("addSn")])), t3496, x3497)), t3504)
  let t3469 = @ssreflect.move_(@list.List(["IHn"]))
  let t3470 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n1"])), t3469)])
  let t3519 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3468 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1", @list.List([])), (x3467 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3467), x3468), @ssreflect.clear_assumption("n1")), @ssreflect.elim), t3470), t3505), t3518])
  thm_store.set("expn_add", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("EXP((m : Num), (n1 : Num) + (n2 : Num)) == EXP(m, n1) * EXP(m, n2)"), t3519))
}

///|
/// expn_mull
fn step_212() -> Unit raise {
  let t3557 = @list.List([@term_syntax.parse_term("(m2 : Num) * (_1 : Num)")])
  let t3562 = @ssreflect.thm_tac(fn(x3560 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3561 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3558 : @kernel.Thm, x3559 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t3557, x3558, x3559))(x3560, x3561)
    }
  })
  let t3553 = @ssreflect.thm_tac(fn(x3551 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3552 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3549 : @kernel.Thm, x3550 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3549, x3550))(x3551, x3552)
    }
  })
  let t3556 = @ssreflect.repeat_tactic(1L, 9L, (x3555 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnA", @list.List([thm_store.get("mulnA")])), (x3554 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3553, x3554), x3555))
  let t3547 = @ssreflect.thm_tac(fn(x3545 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3546 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3543 : @kernel.Thm, x3544 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3543, x3544))(x3545, x3546)
    }
  })
  let t3541 = @ssreflect.thm_tac(fn(x3539 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3540 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3537 : @kernel.Thm, x3538 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3537, x3538))(x3539, x3540)
    }
  })
  let t3564 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3542 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3541, x3542)), (x3548 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), t3547, x3548)), t3556), (x3563 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnCA", @list.List([thm_store.get("mulnCA")])), t3562, x3563)), @ssreflect.done_tac)
  let t3534 = @ssreflect.thm_tac(fn(x3532 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3533 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3530 : @kernel.Thm, x3531 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3530, x3531))(x3532, x3533)
    }
  })
  let t3528 = @ssreflect.thm_tac(fn(x3526 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3527 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3524 : @kernel.Thm, x3525 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3524, x3525))(x3526, x3527)
    }
  })
  let t3536 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3529 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3528, x3529)), (x3535 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln1", @list.List([thm_store.get("muln1")])), t3534, x3535)), @ssreflect.done_tac)
  let t3522 = @ssreflect.move_(@list.List(["IHn"]))
  let t3523 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n"])), t3522)])
  let t3565 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3521 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x3520 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3520), x3521), @ssreflect.clear_assumption("n")), @ssreflect.elim), t3523))(t3536), t3564])
  thm_store.set("expn_mull", @sections.section_proof(@list.List(["m1", "m2", "n"]), @term_syntax.parse_term("EXP((m1 : Num) * (m2 : Num), (n : Num)) == EXP(m1, n) * EXP(m2, n)"), t3565))
}

///|
/// expn_mulr
fn step_213() -> Unit raise {
  let t3623 = @ssreflect.thm_tac(fn(x3621 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3622 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3619 : @kernel.Thm, x3620 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3619, x3620))(x3621, x3622)
    }
  })
  let t3617 = @ssreflect.thm_tac(fn(x3615 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3616 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3613 : @kernel.Thm, x3614 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3613, x3614))(x3615, x3616)
    }
  })
  let t3611 = @ssreflect.thm_tac(fn(x3609 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3610 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3607 : @kernel.Thm, x3608 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3607, x3608))(x3609, x3610)
    }
  })
  let t3605 = @ssreflect.thm_tac(fn(x3603 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3604 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3601 : @kernel.Thm, x3602 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3601, x3602))(x3603, x3604)
    }
  })
  let t3599 = @ssreflect.thm_tac(fn(x3597 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3598 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3595 : @kernel.Thm, x3596 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3595, x3596))(x3597, x3598)
    }
  })
  let t3625 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3600 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t3599, x3600), (x3606 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn_add", @list.List([thm_store.get("expn_add")])), t3605, x3606)), (x3612 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3611, x3612)), (x3618 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn_mull", @list.List([thm_store.get("expn_mull")])), t3617, x3618)), (x3624 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), t3623, x3624)), @ssreflect.done_tac)
  let t3592 = @ssreflect.thm_tac(fn(x3590 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3591 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3588 : @kernel.Thm, x3589 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3588, x3589))(x3590, x3591)
    }
  })
  let t3586 = @ssreflect.thm_tac(fn(x3584 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3585 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3582 : @kernel.Thm, x3583 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3582, x3583))(x3584, x3585)
    }
  })
  let t3580 = @ssreflect.thm_tac(fn(x3578 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3579 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3576 : @kernel.Thm, x3577 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3576, x3577))(x3578, x3579)
    }
  })
  let t3574 = @ssreflect.thm_tac(fn(x3572 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3573 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3570 : @kernel.Thm, x3571 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3570, x3571))(x3572, x3573)
    }
  })
  let t3594 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3575 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3574, x3575)), (x3581 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t3580, x3581)), (x3587 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3586, x3587)), (x3593 : @tactics.Goal) => @ssreflect.use_arg_then2(("exp1n", @list.List([thm_store.get("exp1n")])), t3592, x3593)), @ssreflect.done_tac)
  let t3568 = @ssreflect.move_(@list.List(["IHn"]))
  let t3569 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n1"])), t3568)])
  let t3626 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3567 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1", @list.List([])), (x3566 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3566), x3567), @ssreflect.clear_assumption("n1")), @ssreflect.elim), t3569))(t3594), t3625])
  thm_store.set("expn_mulr", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("EXP((m : Num), (n1 : Num) * (n2 : Num)) == EXP(EXP(m, n1), n2)"), t3626))
}

///|
/// expn_gt0
fn step_214() -> Unit raise {
  let t3682 = @ssreflect.thm_tac(fn(x3680 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3681 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3678 : @kernel.Thm, x3679 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3678, x3679))(x3680, x3681)
    }
  })
  let t3676 = @ssreflect.thm_tac(fn(x3674 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3675 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3672 : @kernel.Thm, x3673 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3672, x3673))(x3674, x3675)
    }
  })
  let t3670 = @ssreflect.thm_tac(fn(x3668 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3669 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3666 : @kernel.Thm, x3667 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3666, x3667))(x3668, x3669)
    }
  })
  let t3664 = @ssreflect.thm_tac(fn(x3662 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3663 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3660 : @kernel.Thm, x3661 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3660, x3661))(x3662, x3663)
    }
  })
  let t3684 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3665 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3664, x3665), (x3671 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t3670, x3671)), (x3677 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_gt0", @list.List([thm_store.get("addn_gt0")])), t3676, x3677)), (x3683 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), t3682, x3683)), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3658 = @ssreflect.thm_tac(fn(x3656 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3657 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3654 : @kernel.Thm, x3655 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3654, x3655))(x3656, x3657)
    }
  })
  let t3685 = @tactics.then_tac(@tactics.then_tac((x3659 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3658, x3659), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3652 = @ssreflect.thm_tac(fn(x3650 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3651 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3648 : @kernel.Thm, x3649 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3648, x3649))(x3650, x3651)
    }
  })
  let t3646 = @ssreflect.thm_tac(fn(x3644 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3645 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3642 : @kernel.Thm, x3643 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3642, x3643))(x3644, x3645)
    }
  })
  let t3686 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3647 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3646, x3647), (x3653 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t3652, x3653)), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3639 = @ssreflect.thm_tac(fn(x3637 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3638 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3635 : @kernel.Thm, x3636 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3635, x3636))(x3637, x3638)
    }
  })
  let t3641 = @tactics.then_tac(@tactics.then_tac((x3640 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3639, x3640), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3632 = @ssreflect.move_(@list.List(["IHn"]))
  let t3633 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n"])), t3632)])
  let t3634 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3631 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x3630 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3630), x3631), @ssreflect.clear_assumption("n")), @ssreflect.elim), t3633)
  let t3629 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))])
  let t3687 = @list.List([@ssreflect.thenl_first(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3628 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x3627 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3627), x3628), @ssreflect.clear_assumption("m")), @ssreflect.case), t3629), t3634))(t3641), t3686, t3685, t3684])
  thm_store.set("expn_gt0", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(0 < EXP((m : Num), (n : Num))) == (0 < m || n == 0)"), t3687))
}

///|
/// expn_eq0
fn step_215() -> Unit raise {
  let t3710 = @ssreflect.thm_tac(fn(x3708 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3709 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3706 : @kernel.Thm, x3707 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3706, x3707))(x3708, x3709)
    }
  })
  let t3704 = @ssreflect.thm_tac(fn(x3702 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3703 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3700 : @kernel.Thm, x3701 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3700, x3701))(x3702, x3703)
    }
  })
  let t3698 = @ssreflect.thm_tac(fn(x3696 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3697 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3694 : @kernel.Thm, x3695 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3694, x3695))(x3696, x3697)
    }
  })
  let t3692 = @ssreflect.thm_tac(fn(x3690 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3691 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3688 : @kernel.Thm, x3689 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3688, x3689))(x3690, x3691)
    }
  })
  let t3713 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3693 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn0Ngt", @list.List([thm_store.get("eqn0Ngt")])), t3692, x3693)), (x3699 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn_gt0", @list.List([thm_store.get("expn_gt0")])), t3698, x3699)), (x3705 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_or", @list.List([@ssrbool.thm("negb_or")])), t3704, x3705)), (x3712 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt0n", @list.List([thm_store.get("lt0n")])), (x3711 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3710, x3711), x3712)), @ssreflect.done_tac)])
  thm_store.set("expn_eq0", @sections.section_proof(@list.List(["m", "e"]), @term_syntax.parse_term("(EXP((m : Num), (e : Num)) == 0) == (m == 0 && 0 < e)"), t3713))
}

///|
/// ltn_expl
fn step_216() -> Unit raise {
  let t3804 = @tactics.disch_then(fn(x3802 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3803 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x3802, x3803)
    }
  })
  let t3805 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x3792 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x3792
    (x3800 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_Pmull", @list.List([thm_store.get("ltn_Pmull")])), fn(x3794 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x3794
      (x3799 : @tactics.Goal) => @ssreflect.use_arg_then2(("m_gt1", @list.List([])), fn(x3796 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x3796
        (x3798 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x3798)
      }, x3799)
    }, x3800)
  })((x3801 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3801)), t3804), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3789 = @ssreflect.thm_tac(fn(x3787 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3788 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3785 : @kernel.Thm, x3786 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3785, x3786))(x3787, x3788)
    }
  })
  let t3784 = @tactics.disch_then(fn(x3782 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3783 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x3782, x3783)
    }
  })
  let t3806 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3781 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), (x3780 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3780), x3781), @ssreflect.clear_assumption("leq_trans")), t3784), (x3791 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), (x3790 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3789, x3790), x3791))
  let t3777 = @ssreflect.thm_tac(fn(x3775 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3776 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3773 : @kernel.Thm, x3774 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3773, x3774))(x3775, x3776)
    }
  })
  let t3779 = @ssreflect.conv_thm_tac((x3770 : @tactics.ThmTactic) => @tactics.disch_then(x3770), (x3778 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3777, x3778))
  let t3768 = @ssreflect.thm_tac(fn(x3766 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3767 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3764 : @kernel.Thm, x3765 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3764, x3765))(x3766, x3767)
    }
  })
  let t3762 = @ssreflect.thm_tac(fn(x3760 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3761 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3758 : @kernel.Thm, x3759 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3758, x3759))(x3760, x3761)
    }
  })
  let t3807 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3763 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t3762, x3763)), (x3769 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3768, x3769)), t3779)
  let t3757 = @tactics.then_tac(@tactics.disch_then(fn(x3749 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x3749
    let t3755 = @ssreflect.thm_tac((x3754 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x3751 : @kernel.Thm) => @tactics.mp_tac(x3751), x3754))
    (x3756 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_pmul2l", @list.List([thm_store.get("leq_pmul2l")])), t3755, x3756)
  }), @tactics.beta_tac)
  let t3745 = @ssreflect.thm_tac(fn(x3743 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3744 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3741 : @kernel.Thm, x3742 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3741, x3742))(x3743, x3744)
    }
  })
  let t3739 = @ssreflect.thm_tac(fn(x3737 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3738 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3735 : @kernel.Thm, x3736 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3735, x3736))(x3737, x3738)
    }
  })
  let t3748 = @tactics.then_tac((x3740 : @tactics.Goal) => @ssreflect.use_arg_then2(("ONE", @list.List([@arith.thm("ONE")])), t3739, x3740), (x3747 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), (x3746 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3745, x3746), x3747))
  let t3808 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x3725 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x3725
    (x3733 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), fn(x3727 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x3727
      (x3732 : @tactics.Goal) => @ssreflect.use_arg_then2(("m_gt1", @list.List([])), fn(x3729 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x3729
        (x3731 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x3731)
      }, x3732)
    }, x3733)
  })((x3734 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3734)), @tactics.beta_tac), t3748), t3757)
  let t3722 = @ssreflect.thm_tac(fn(x3720 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3721 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3718 : @kernel.Thm, x3719 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3718, x3719))(x3720, x3721)
    }
  })
  let t3724 = @tactics.then_tac(@tactics.then_tac((x3723 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3722, x3723), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3716 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t3717 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac((x3715 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x3714 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3714), x3715), @ssreflect.clear_assumption("n")), @ssreflect.elim), t3716)
  let t3809 = @list.List([@ssreflect.thenl_first(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m_gt1"]))), t3717))(t3724), t3808, t3807, t3806, t3805])
  thm_store.set("ltn_expl", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("1 < (m : Num) → (n : Num) < EXP(m, n)"), t3809))
}

///|
/// leq_exp2l
fn step_217() -> Unit raise {
  let t3974 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3973 : @tactics.Goal) => @ssreflect.use_arg_then2(("m_gt1", @list.List([])), (x3972 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3972), x3973), @ssreflect.clear_assumption("m_gt1")), @tactics.beta_tac), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3970 = @ssreflect.thm_tac(fn(x3968 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3969 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3966 : @kernel.Thm, x3967 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3966, x3967))(x3968, x3969)
    }
  })
  let t3964 = @ssreflect.thm_tac(fn(x3962 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3963 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3960 : @kernel.Thm, x3961 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3960, x3961))(x3962, x3963)
    }
  })
  let t3958 = @ssreflect.thm_tac(fn(x3956 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3957 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3954 : @kernel.Thm, x3955 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3954, x3955))(x3956, x3957)
    }
  })
  let t3953 = @tactics.try_tac(@ssreflect.done_tac)
  let t3950 = @ssreflect.thm_tac(fn(x3948 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3949 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3946 : @kernel.Thm, x3947 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3946, x3947))(x3948, x3949)
    }
  })
  let t3952 = @ssreflect.repeat_tactic(0L, 10L, (x3951 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn0", @list.List([thm_store.get("ltn0")])), t3950, x3951))
  let t3942 = @ssreflect.thm_tac(fn(x3940 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3941 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3938 : @kernel.Thm, x3939 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3938, x3939))(x3940, x3941)
    }
  })
  let t3945 = @ssreflect.repeat_tactic(0L, 10L, (x3944 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), (x3943 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3942, x3943), x3944))
  let t3937 = (fn(x3924 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x3924
    (x3932 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), fn(x3926 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x3926
      (x3931 : @tactics.Goal) => @ssreflect.use_arg_then2(("m_gt1", @list.List([])), fn(x3928 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x3928
        (x3930 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x3930)
      }, x3931)
    }, x3932)
  })(@ssreflect.thm_tac(fn(x3935 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3936 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3933 : @kernel.Thm, x3934 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3933, x3934))(x3935, x3936)
    }
  }))
  let t3922 = @ssreflect.thm_tac(fn(x3920 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3921 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3918 : @kernel.Thm, x3919 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3918, x3919))(x3920, x3921)
    }
  })
  let t3975 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3923 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t3922, x3923), t3937), t3945), t3952), t3953), (x3959 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3958, x3959)), (x3965 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_pmulr", @list.List([thm_store.get("leq_pmulr")])), t3964, x3965)), (x3971 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn_gt0", @list.List([thm_store.get("expn_gt0")])), t3970, x3971))
  let t3916 = @ssreflect.move_(@list.List(["m_gt1"]))
  let t3914 = @ssreflect.thm_tac(fn(x3912 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3913 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3910 : @kernel.Thm, x3911 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3910, x3911))(x3912, x3913)
    }
  })
  let t3917 = @tactics.then_tac((x3915 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t3914, x3915), t3916)
  let t3976 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3909 : @tactics.Goal) => @ssreflect.use_arg_then2(("m_gt1", @list.List([])), (x3908 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3908), x3909), @ssreflect.clear_assumption("m_gt1")), @tactics.beta_tac), t3917)
  let t3906 = @ssreflect.thm_tac(fn(x3904 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3905 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3902 : @kernel.Thm, x3903 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3902, x3903))(x3904, x3905)
    }
  })
  let t3900 = @ssreflect.thm_tac(fn(x3898 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3899 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3896 : @kernel.Thm, x3897 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3896, x3897))(x3898, x3899)
    }
  })
  let t3977 = @tactics.then_tac((x3901 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t3900, x3901), (x3907 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3906, x3907))
  let t3895 = @tactics.then_tac(@tactics.then_tac((x3894 : @tactics.Goal) => @ssreflect.use_arg_then2(("m_gt1", @list.List([])), (x3893 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3893), x3894), @ssreflect.clear_assumption("m_gt1")), @tactics.beta_tac)
  let t3891 = @ssreflect.thm_tac(fn(x3889 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3890 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3887 : @kernel.Thm, x3888 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3887, x3888))(x3889, x3890)
    }
  })
  let t3884 = @ssreflect.thm_tac(fn(x3882 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3883 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3880 : @kernel.Thm, x3881 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3880, x3881))(x3882, x3883)
    }
  })
  let t3878 = @ssreflect.thm_tac(fn(x3876 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3877 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3874 : @kernel.Thm, x3875 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3874, x3875))(x3876, x3877)
    }
  })
  let t3872 = @ssreflect.thm_tac(fn(x3870 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3871 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3868 : @kernel.Thm, x3869 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3868, x3869))(x3870, x3871)
    }
  })
  let t3978 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3873 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t3872, x3873), (x3879 : @tactics.Goal) => @ssreflect.use_arg_then2(("ONE", @list.List([@arith.thm("ONE")])), t3878, x3879)), (x3886 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), (x3885 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3884, x3885), x3886)), (x3892 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn_gt0", @list.List([thm_store.get("expn_gt0")])), t3891, x3892)), t3895), @ssreflect.arith_tac), @ssreflect.done_tac)
  let t3865 = @ssreflect.thm_tac(fn(x3863 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3864 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3861 : @kernel.Thm, x3862 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3861, x3862))(x3863, x3864)
    }
  })
  let t3859 = @ssreflect.thm_tac(fn(x3857 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3858 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3855 : @kernel.Thm, x3856 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3855, x3856))(x3857, x3858)
    }
  })
  let t3853 = @ssreflect.thm_tac(fn(x3851 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3852 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3849 : @kernel.Thm, x3850 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3849, x3850))(x3851, x3852)
    }
  })
  let t3848 = @tactics.try_tac(@ssreflect.done_tac)
  let t3845 = @ssreflect.thm_tac(fn(x3843 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3844 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3841 : @kernel.Thm, x3842 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3841, x3842))(x3843, x3844)
    }
  })
  let t3847 = @ssreflect.repeat_tactic(0L, 10L, (x3846 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqSS", @list.List([thm_store.get("leqSS")])), t3845, x3846))
  let t3839 = @ssreflect.thm_tac(fn(x3837 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3838 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3835 : @kernel.Thm, x3836 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3835, x3836))(x3837, x3838)
    }
  })
  let t3833 = @ssreflect.thm_tac(fn(x3831 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3832 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3829 : @kernel.Thm, x3830 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3829, x3830))(x3831, x3832)
    }
  })
  let t3979 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3834 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t3833, x3834)), (x3840 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_pmul2l", @list.List([thm_store.get("leq_pmul2l")])), t3839, x3840)), t3847), t3848), (x3854 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t3853, x3854)), (x3860 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), t3859, x3860)), (x3867 : @tactics.Goal) => @ssreflect.use_arg_then2(("ONE", @list.List([@arith.thm("ONE")])), (x3866 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t3865, x3866), x3867)), @ssreflect.done_tac)
  let t3825 = @tactics.try_tac(@ssreflect.done_tac)
  let t3823 = @ssreflect.thm_tac(fn(x3821 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3822 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3819 : @kernel.Thm, x3820 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3819, x3820))(x3821, x3822)
    }
  })
  let t3826 = @tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x3824 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t3823, x3824)), t3825)
  let t3818 = @tactics.then_tac(@tactics.beta_tac, @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["q"]))])))
  let t3815 = @ssreflect.move_(@list.List(["IHn"]))
  let t3816 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n1"])), t3815)])
  let t3814 = @ssreflect.clear_assumption("n1")
  let t3817 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x3811 : @tactics.Goal) => @ssreflect.use_arg_then2(("n2", @list.List([])), (x3810 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3810), x3811), @ssreflect.clear_assumption("n2")), (x3813 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1", @list.List([])), (x3812 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x3812), x3813)), t3814), @ssreflect.elim), t3816)
  let t3827 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m_gt1"]))), t3817), t3818), t3826)
  thm_store.set("leq_exp2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("1 < (m : Num) → (EXP(m, (n1 : Num)) <= EXP(m, (n2 : Num))) == (n1 <= n2)"), @list.List([(x3828 : @tactics.Goal) => @ssreflect.thenl_rot((-1L), t3827, x3828), t3979, t3978, t3977, t3976, t3975, t3974])))
}

///|
/// ltn_exp2l
fn step_218() -> Unit raise {
  let t3990 = @ssreflect.thm_tac(fn(x3988 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3989 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3986 : @kernel.Thm, x3987 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3986, x3987))(x3988, x3989)
    }
  })
  let t3984 = @ssreflect.thm_tac(fn(x3982 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3983 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3980 : @kernel.Thm, x3981 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3980, x3981))(x3982, x3983)
    }
  })
  let t3992 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3985 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t3984, x3985)), (x3991 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_exp2l", @list.List([thm_store.get("leq_exp2l")])), t3990, x3991))
  let t3993 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m_gt1"]))), t3992), @ssreflect.done_tac)])
  thm_store.set("ltn_exp2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("1 < (m : Num) → (EXP(m, (n1 : Num)) < EXP(m, (n2 : Num))) == (n1 < n2)"), t3993))
}

///|
/// eqn_exp2l
fn step_219() -> Unit raise {
  let t4004 = @ssreflect.thm_tac(fn(x4002 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4003 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4000 : @kernel.Thm, x4001 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4000, x4001))(x4002, x4003)
    }
  })
  let t4006 = @ssreflect.repeat_tactic(1L, 9L, (x4005 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_exp2l", @list.List([thm_store.get("leq_exp2l")])), t4004, x4005))
  let t3998 = @ssreflect.thm_tac(fn(x3996 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x3997 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x3994 : @kernel.Thm, x3995 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x3994, x3995))(x3996, x3997)
    }
  })
  let t4007 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x3999 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t3998, x3999)), t4006)
  let t4008 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m_gt1"]))), t4007), @ssreflect.done_tac)])
  thm_store.set("eqn_exp2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("1 < (m : Num) → (EXP(m, (n1 : Num)) == EXP(m, (n2 : Num))) == (n1 == n2)"), t4008))
}

///|
/// expnI
fn step_220() -> Unit raise {
  let t4015 = @ssreflect.thm_tac(fn(x4013 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4014 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4011 : @kernel.Thm, x4012 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4011, x4012))(x4013, x4014)
    }
  })
  let t4010 = @ssreflect.move_(@list.List(["e2"]))
  let t4009 = @ssreflect.move_(@list.List(["e1"]))
  let t4017 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m_gt1"]))), t4009), t4010), (x4016 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_exp2l", @list.List([thm_store.get("eqn_exp2l")])), t4015, x4016)), @ssreflect.done_tac)])
  thm_store.set("expnI", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("1 < (m : Num) → (∀ e1 : Num, ∀ e2 : Num, EXP(m, e1) == EXP(m, e2) → e1 == e2)"), t4017))
}

///|
/// leq_pexp2l
fn step_221() -> Unit raise {
  let t4055 = @tactics.try_tac(@ssreflect.done_tac)
  let t4053 = @ssreflect.thm_tac(fn(x4051 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4052 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4049 : @kernel.Thm, x4050 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4049, x4050))(x4051, x4052)
    }
  })
  let t4056 = @tactics.then_tac((x4054 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_exp2l", @list.List([thm_store.get("leq_exp2l")])), t4053, x4054), t4055)
  let t4047 = @ssreflect.thm_tac(fn(x4045 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4046 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4043 : @kernel.Thm, x4044 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4043, x4044))(x4045, x4046)
    }
  })
  let t4040 = @ssreflect.thm_tac(fn(x4038 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4039 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4036 : @kernel.Thm, x4037 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4036, x4037))(x4038, x4039)
    }
  })
  let t4042 = @ssreflect.repeat_tactic(1L, 9L, (x4041 : @tactics.Goal) => @ssreflect.use_arg_then2(("exp1n", @list.List([thm_store.get("exp1n")])), t4040, x4041))
  let t4033 = @ssreflect.thm_tac(fn(x4031 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4032 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4029 : @kernel.Thm, x4030 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4029, x4030))(x4031, x4032)
    }
  })
  let t4057 = @list.List([@tactics.then_tac(@tactics.then_tac((x4035 : @tactics.Goal) => @ssreflect.use_arg_then2(("ONE", @list.List([@arith.thm("ONE")])), (x4034 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4033, x4034), x4035), t4042), (x4048 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t4047, x4048)), t4056])
  let t4027 = @tactics.try_tac(@ssreflect.done_tac)
  let t4025 = @ssreflect.thm_tac(fn(x4023 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4024 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4021 : @kernel.Thm, x4022 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4021, x4022))(x4023, x4024)
    }
  })
  let t4028 = @tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x4026 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn0", @list.List([thm_store.get("ltn0")])), t4025, x4026)), t4027)
  let t4020 = @list.List([@tactics.all_tac, @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))]))])
  let t4058 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4019 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x4018 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4018), x4019), @ssreflect.clear_assumption("m")), @ssreflect.case), t4020), t4028), t4057), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("leq_pexp2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("0 < (m : Num) → (n1 : Num) <= (n2 : Num) → EXP(m, n1) <= EXP(m, n2)"), t4058))
}

///|
/// ltn_pexp2l
fn step_222() -> Unit raise {
  let t4088 = @ssreflect.thm_tac(fn(x4086 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4087 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4084 : @kernel.Thm, x4085 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4084, x4085))(x4086, x4087)
    }
  })
  let t4081 = @ssreflect.thm_tac(fn(x4079 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4080 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4077 : @kernel.Thm, x4078 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4077, x4078))(x4079, x4080)
    }
  })
  let t4083 = @ssreflect.repeat_tactic(1L, 9L, (x4082 : @tactics.Goal) => @ssreflect.use_arg_then2(("exp1n", @list.List([thm_store.get("exp1n")])), t4081, x4082))
  let t4074 = @ssreflect.thm_tac(fn(x4072 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4073 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4070 : @kernel.Thm, x4071 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4070, x4071))(x4072, x4073)
    }
  })
  let t4090 = @list.List([@tactics.then_tac((x4076 : @tactics.Goal) => @ssreflect.use_arg_then2(("ONE", @list.List([@arith.thm("ONE")])), (x4075 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4074, x4075), x4076), t4083), (x4089 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_exp2l", @list.List([thm_store.get("ltn_exp2l")])), t4088, x4089)])
  let t4068 = @tactics.try_tac(@ssreflect.done_tac)
  let t4066 = @ssreflect.thm_tac(fn(x4064 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4065 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4062 : @kernel.Thm, x4063 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4062, x4063))(x4064, x4065)
    }
  })
  let t4069 = @tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x4067 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn0", @list.List([thm_store.get("ltn0")])), t4066, x4067)), t4068)
  let t4061 = @list.List([@tactics.all_tac, @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))]))])
  let t4091 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4060 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x4059 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4059), x4060), @ssreflect.clear_assumption("m")), @ssreflect.case), t4061), t4069), t4090), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("ltn_pexp2l", @sections.section_proof(@list.List(["m", "n1", "n2"]), @term_syntax.parse_term("0 < (m : Num) → EXP(m, (n1 : Num)) < EXP(m, (n2 : Num)) → n1 < n2"), t4091))
}

///|
/// ltn_exp2r
fn step_223() -> Unit raise {
  let t4192 = @tactics.try_tac(@ssreflect.done_tac)
  let t4190 = @ssreflect.thm_tac(fn(x4188 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4189 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4186 : @kernel.Thm, x4187 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4186, x4187))(x4188, x4189)
    }
  })
  let t4182 = @ssreflect.thm_tac(fn(x4180 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4181 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4178 : @kernel.Thm, x4179 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4178, x4179))(x4180, x4181)
    }
  })
  let t4185 = @ssreflect.repeat_tactic(1L, 9L, (x4184 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), (x4183 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4182, x4183), x4184))
  let t4176 = @ssreflect.thm_tac(fn(x4174 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4175 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4172 : @kernel.Thm, x4173 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4172, x4173))(x4174, x4175)
    }
  })
  let t4170 = @ssreflect.thm_tac(fn(x4168 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4169 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4166 : @kernel.Thm, x4167 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4166, x4167))(x4168, x4169)
    }
  })
  let t4193 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4171 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t4170, x4171)), (x4177 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_mul", @list.List([thm_store.get("ltn_mul")])), t4176, x4177)), @ssreflect.simp_tac), t4185), (x4191 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHe", @list.List([])), t4190, x4191)), t4192), @ssreflect.arith_tac)
  let t4162 = @ssreflect.thm_tac(fn(x4160 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4161 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4158 : @kernel.Thm, x4159 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4158, x4159))(x4160, x4161)
    }
  })
  let t4164 = @ssreflect.repeat_tactic(1L, 9L, (x4163 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn1", @list.List([thm_store.get("expn1")])), t4162, x4163))
  let t4155 = @ssreflect.thm_tac(fn(x4153 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4154 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4151 : @kernel.Thm, x4152 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4151, x4152))(x4153, x4154)
    }
  })
  let t4165 = @tactics.then_tac(@tactics.then_tac((x4157 : @tactics.Goal) => @ssreflect.use_arg_then2(("ONE", @list.List([@arith.thm("ONE")])), (x4156 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4155, x4156), x4157), t4164), @ssreflect.done_tac)
  let t4150 = @ssreflect.move_(@list.List(["IHe"]))
  let t4194 = @ssreflect.thenl_first(@tactics.then_tac(@tactics.beta_tac, @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["e"])), t4150)]))))(t4165)
  let t4147 = @ssreflect.thm_tac(fn(x4145 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4146 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4143 : @kernel.Thm, x4144 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4143, x4144))(x4145, x4146)
    }
  })
  let t4149 = @tactics.then_tac((x4148 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnn", @list.List([thm_store.get("ltnn")])), t4147, x4148), @ssreflect.done_tac)
  let t4142 = @ssreflect.clear_assumption("e")
  let t4195 = @ssreflect.thenl_first(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4139 : @tactics.Goal) => @ssreflect.use_arg_then2(("e_gt0", @list.List([])), (x4138 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4138), x4139), @ssreflect.clear_assumption("e_gt0")), (x4141 : @tactics.Goal) => @ssreflect.use_arg_then2(("e", @list.List([])), (x4140 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4140), x4141)), t4142), @ssreflect.elim))(t4149)
  let t4135 = @ssreflect.thm_tac(fn(x4133 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4134 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4131 : @kernel.Thm, x4132 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4131, x4132))(x4133, x4134)
    }
  })
  let t4128 = @ssreflect.thm_tac(fn(x4126 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4127 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4124 : @kernel.Thm, x4125 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4124, x4125))(x4126, x4127)
    }
  })
  let t4130 = @ssreflect.repeat_tactic(1L, 9L, (x4129 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t4128, x4129))
  let t4123 = @tactics.try_tac(@ssreflect.done_tac)
  let t4120 = @ssreflect.thm_tac(fn(x4118 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4119 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4116 : @kernel.Thm, x4117 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4116, x4117))(x4118, x4119)
    }
  })
  let t4122 = @ssreflect.repeat_tactic(0L, 10L, (x4121 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t4120, x4121))
  let t4114 = @ssreflect.thm_tac(fn(x4112 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4113 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4110 : @kernel.Thm, x4111 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4110, x4111))(x4112, x4113)
    }
  })
  let t4137 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x4115 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t4114, x4115)), t4122), t4123), t4130), (x4136 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_mul", @list.List([thm_store.get("leq_mul")])), t4135, x4136))
  let t4108 = @ssreflect.move_(@list.List(["IHe"]))
  let t4109 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["e'"])), t4108)])
  let t4196 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4107 : @tactics.Goal) => @ssreflect.use_arg_then2(("e", @list.List([])), (x4106 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4106), x4107), @ssreflect.clear_assumption("e")), @ssreflect.elim), t4109), t4137), @ssreflect.done_tac)
  let t4104 = @ssreflect.move_(@list.List(["lemn"]))
  let t4103 = @tactics.disch_then(fn(x4101 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4102 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x4101, x4102)
    }
  })
  let t4105 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4100 : @tactics.Goal) => @ssreflect.use_arg_then2(("contra", @list.List([@ssrbool.thm("contra")])), (x4099 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4099), x4100), @ssreflect.clear_assumption("contra")), t4103), t4104)
  let t4097 = @ssreflect.thm_tac(fn(x4095 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4096 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4093 : @kernel.Thm, x4094 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4093, x4094))(x4095, x4096)
    }
  })
  let t4197 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4098 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t4097, x4098)), t4105)
  let t4092 = @tactics.thenl(@ssreflect.split_tac, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["ltmn"]))]))
  let t4198 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["e_gt0"]))), t4092), t4197, t4196, t4195, t4194, t4193])
  thm_store.set("ltn_exp2r", @sections.section_proof(@list.List(["m", "n", "e"]), @term_syntax.parse_term("0 < (e : Num) → (EXP((m : Num), e) < EXP((n : Num), e)) == (m < n)"), t4198))
}

///|
/// leq_exp2r
fn step_224() -> Unit raise {
  let t4216 = @ssreflect.thm_tac(fn(x4214 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4215 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4212 : @kernel.Thm, x4213 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4212, x4213))(x4214, x4215)
    }
  })
  let t4211 = @tactics.try_tac(@ssreflect.done_tac)
  let t4209 = @ssreflect.thm_tac(fn(x4207 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4208 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4205 : @kernel.Thm, x4206 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4205, x4206))(x4207, x4208)
    }
  })
  let t4203 = @ssreflect.thm_tac(fn(x4201 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4202 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4199 : @kernel.Thm, x4200 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4199, x4200))(x4201, x4202)
    }
  })
  let t4219 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4204 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t4203, x4204), (x4210 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_exp2r", @list.List([thm_store.get("ltn_exp2r")])), t4209, x4210)), t4211), (x4218 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), (x4217 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4216, x4217), x4218))
  let t4220 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["e_gt0"]))), t4219), @ssreflect.done_tac)])
  thm_store.set("leq_exp2r", @sections.section_proof(@list.List(["m", "n", "e"]), @term_syntax.parse_term("0 < (e : Num) → (EXP((m : Num), e) <= EXP((n : Num), e)) == (m <= n)"), t4220))
}

///|
/// eqn_exp2r
fn step_225() -> Unit raise {
  let t4231 = @ssreflect.thm_tac(fn(x4229 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4230 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4227 : @kernel.Thm, x4228 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4227, x4228))(x4229, x4230)
    }
  })
  let t4233 = @ssreflect.repeat_tactic(1L, 9L, (x4232 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_exp2r", @list.List([thm_store.get("leq_exp2r")])), t4231, x4232))
  let t4225 = @ssreflect.thm_tac(fn(x4223 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4224 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4221 : @kernel.Thm, x4222 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4221, x4222))(x4223, x4224)
    }
  })
  let t4234 = @tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4226 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t4225, x4226)), t4233)
  let t4235 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["e_gt0"]))), t4234), @ssreflect.done_tac)])
  thm_store.set("eqn_exp2r", @sections.section_proof(@list.List(["m", "n", "e"]), @term_syntax.parse_term("0 < (e : Num) → (EXP((m : Num), e) == EXP((n : Num), e)) == (m == n)"), t4235))
}

///|
/// expIn
fn step_226() -> Unit raise {
  let t4242 = @ssreflect.thm_tac(fn(x4240 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4241 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4238 : @kernel.Thm, x4239 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4238, x4239))(x4240, x4241)
    }
  })
  let t4237 = @ssreflect.move_(@list.List(["n"]))
  let t4236 = @ssreflect.move_(@list.List(["m"]))
  let t4244 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["e_gt0"]))), t4236), t4237), (x4243 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_exp2r", @list.List([thm_store.get("eqn_exp2r")])), t4242, x4243)), @ssreflect.done_tac)])
  thm_store.set("expIn", @sections.section_proof(@list.List(["e"]), @term_syntax.parse_term("0 < (e : Num) → (∀ m : Num, ∀ n : Num, EXP(m, e) == EXP(n, e) → m == n)"), t4244))
}

///|
/// fact0
fn step_227() -> Unit raise {
  let t4248 = @list.List([@tactics.then_tac((x4247 : @tactics.Goal) => @ssreflect.use_arg_then2(("FACT", @list.List([@arith.thm("FACT")])), fn(x4245 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4245
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4247), @ssreflect.done_tac)])
  thm_store.set("fact0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("FACT(0) == 1"), t4248))
}

///|
/// factS
fn step_228() -> Unit raise {
  let t4252 = @list.List([@tactics.then_tac((x4251 : @tactics.Goal) => @ssreflect.use_arg_then2(("FACT", @list.List([@arith.thm("FACT")])), fn(x4249 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4249
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4251), @ssreflect.done_tac)])
  thm_store.set("factS", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("FACT(SUC((n : Num))) == SUC(n) * FACT(n)"), t4252))
}

///|
/// fact_gt0
fn step_229() -> Unit raise {
  let t4262 = @tactics.then_tac((x4258 : @tactics.Goal) => @ssreflect.use_arg_then2(("FACT", @list.List([@arith.thm("FACT")])), fn(x4256 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4256
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4258), @ssreflect.repeat_tactic(0L, 10L, (x4261 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_gt0", @list.List([thm_store.get("muln_gt0")])), fn(x4259 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x4259
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x4261)))
  let t4255 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t4263 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4254 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x4253 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4253), x4254), @ssreflect.clear_assumption("n")), @ssreflect.elim), t4255), t4262), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("fact_gt0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("0 < FACT((n : Num))"), t4263))
}

///|
/// odd
fn step_230() -> Unit raise {
  thm_store.set("odd", @kernel.new_basic_definition(@term_syntax.parse_term("(odd : (Num) -> Bool) == ODD")))
}

///|
/// odd0
fn step_231() -> Unit raise {
  let t4273 = @ssreflect.repeat_tactic(2L, 0L, (x4272 : @tactics.Goal) => @ssreflect.use_arg_then2(("ODD", @list.List([@arith.thm("ODD")])), fn(x4270 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4270
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4272))
  let t4268 = @ssreflect.thm_tac(fn(x4266 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4267 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4264 : @kernel.Thm, x4265 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4264, x4265))(x4266, x4267)
    }
  })
  let t4274 = @list.List([@tactics.then_tac(@tactics.then_tac((x4269 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd", @list.List([thm_store.get("odd")])), t4268, x4269), t4273), @ssreflect.done_tac)])
  thm_store.set("odd0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("odd(0) == false"), t4274))
}

///|
/// oddS
fn step_232() -> Unit raise {
  let t4281 = @list.List([@tactics.then_tac(@tactics.then_tac((x4277 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd", @list.List([thm_store.get("odd")])), fn(x4275 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4275
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4277), (x4280 : @tactics.Goal) => @ssreflect.use_arg_then2(("ODD", @list.List([@arith.thm("ODD")])), fn(x4278 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x4278
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x4280)), @ssreflect.done_tac)])
  thm_store.set("oddS", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("odd(SUC((n : Num))) == !odd(n)"), t4281))
}

///|
/// odd1
fn step_233() -> Unit raise {
  let t4298 = @ssreflect.thm_tac(fn(x4296 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4297 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4294 : @kernel.Thm, x4295 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4294, x4295))(x4296, x4297)
    }
  })
  let t4292 = @ssreflect.thm_tac(fn(x4290 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4291 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4288 : @kernel.Thm, x4289 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4288, x4289))(x4290, x4291)
    }
  })
  let t4286 = @ssreflect.thm_tac(fn(x4284 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4285 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4282 : @kernel.Thm, x4283 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4282, x4283))(x4284, x4285)
    }
  })
  let t4300 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4287 : @tactics.Goal) => @ssreflect.use_arg_then2(("ONE", @list.List([@arith.thm("ONE")])), t4286, x4287), (x4293 : @tactics.Goal) => @ssreflect.use_arg_then2(("oddS", @list.List([thm_store.get("oddS")])), t4292, x4293)), (x4299 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd0", @list.List([thm_store.get("odd0")])), t4298, x4299)), @ssreflect.done_tac)])
  thm_store.set("odd1", @sections.section_proof(@list.List([]), @term_syntax.parse_term("odd(1) == true"), t4300))
}

///|
/// odd_add
fn step_234() -> Unit raise {
  let t4360 = @ssreflect.thm_tac(fn(x4358 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4359 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4356 : @kernel.Thm, x4357 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4356, x4357))(x4358, x4359)
    }
  })
  let t4354 = @ssreflect.thm_tac(fn(x4352 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4353 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4350 : @kernel.Thm, x4351 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4350, x4351))(x4352, x4353)
    }
  })
  let t4347 = @ssreflect.thm_tac(fn(x4345 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4346 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4343 : @kernel.Thm, x4344 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4343, x4344))(x4345, x4346)
    }
  })
  let t4341 = @ssreflect.thm_tac(fn(x4339 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4340 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4337 : @kernel.Thm, x4338 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4337, x4338))(x4339, x4340)
    }
  })
  let t4334 = @ssreflect.thm_tac(fn(x4332 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4333 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4330 : @kernel.Thm, x4331 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4330, x4331))(x4332, x4333)
    }
  })
  let t4336 = @ssreflect.repeat_tactic(1L, 9L, (x4335 : @tactics.Goal) => @ssreflect.use_arg_then2(("oddS", @list.List([thm_store.get("oddS")])), t4334, x4335))
  let t4328 = @ssreflect.thm_tac(fn(x4326 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4327 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4324 : @kernel.Thm, x4325 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4324, x4325))(x4326, x4327)
    }
  })
  let t4362 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4329 : @tactics.Goal) => @ssreflect.use_arg_then2(("addSn", @list.List([thm_store.get("addSn")])), t4328, x4329), t4336), (x4342 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), t4341, x4342)), (x4349 : @tactics.Goal) => @ssreflect.use_arg_then2(("addTb", @list.List([@ssrbool.thm("addTb")])), (x4348 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4347, x4348), x4349)), (x4355 : @tactics.Goal) => @ssreflect.use_arg_then2(("addbA", @list.List([@ssrbool.thm("addbA")])), t4354, x4355)), (x4361 : @tactics.Goal) => @ssreflect.use_arg_then2(("addTb", @list.List([@ssrbool.thm("addTb")])), t4360, x4361)), @ssreflect.done_tac)
  let t4321 = @ssreflect.thm_tac(fn(x4319 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4320 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4317 : @kernel.Thm, x4318 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4317, x4318))(x4319, x4320)
    }
  })
  let t4315 = @ssreflect.thm_tac(fn(x4313 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4314 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4311 : @kernel.Thm, x4312 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4311, x4312))(x4313, x4314)
    }
  })
  let t4309 = @ssreflect.thm_tac(fn(x4307 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4308 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4305 : @kernel.Thm, x4306 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4305, x4306))(x4307, x4308)
    }
  })
  let t4323 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4310 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t4309, x4310), (x4316 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd0", @list.List([thm_store.get("odd0")])), t4315, x4316)), (x4322 : @tactics.Goal) => @ssreflect.use_arg_then2(("addFb", @list.List([@ssrbool.thm("addFb")])), t4321, x4322)), @ssreflect.done_tac)
  let t4303 = @ssreflect.move_(@list.List(["IHn"]))
  let t4304 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["m"])), t4303)])
  let t4363 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4302 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x4301 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4301), x4302), @ssreflect.clear_assumption("m")), @ssreflect.elim), t4304))(t4323), t4362])
  thm_store.set("odd_add", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("odd((m : Num) + (n : Num)) == odd(m) + odd(n)"), t4363))
}

///|
/// odd_sub
fn step_235() -> Unit raise {
  let t4397 = @ssreflect.thm_tac(fn(x4395 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4396 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4393 : @kernel.Thm, x4394 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4393, x4394))(x4395, x4396)
    }
  })
  let t4392 = @tactics.try_tac(@ssreflect.done_tac)
  let t4390 = @ssreflect.thm_tac(fn(x4388 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4389 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4386 : @kernel.Thm, x4387 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4386, x4387))(x4388, x4389)
    }
  })
  let t4383 = @ssreflect.thm_tac(fn(x4381 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4382 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4379 : @kernel.Thm, x4380 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4379, x4380))(x4381, x4382)
    }
  })
  let t4399 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4385 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd_add", @list.List([thm_store.get("odd_add")])), (x4384 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4383, x4384), x4385), (x4391 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), t4390, x4391)), t4392), (x4398 : @tactics.Goal) => @ssreflect.use_arg_then2(("addbK", @list.List([@ssrbool.thm("addbK")])), t4397, x4398))
  let t4377 = @tactics.disch_then(fn(x4375 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4376 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x4375, x4376)
    }
  })
  let t4378 = @tactics.then_tac((fn(x4364 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x4364
    (x4373 : @tactics.Goal) => @ssreflect.use_arg_then2(("addIb", @list.List([@ssrbool.thm("addIb")])), fn(x4366 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg = x4366
      (fn(x4368 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_1 = x4368
        arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("odd((n : Num))")))
      })(fn(x4370 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x4370
        (x4372 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x4372)
      })
    }, x4373)
  })((x4374 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4374)), t4377)
  let t4400 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_nm"]))), t4378), t4399), @ssreflect.done_tac)])
  thm_store.set("odd_sub", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(n : Num) <= (m : Num) → odd(m - n) == odd(m) + odd(n)"), t4400))
}

///|
/// odd_opp
fn step_236() -> Unit raise {
  let t4433 = @ssreflect.thm_tac(fn(x4431 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4432 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4429 : @kernel.Thm, x4430 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4429, x4430))(x4431, x4432)
    }
  })
  let t4427 = @ssreflect.thm_tac(fn(x4425 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4426 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4423 : @kernel.Thm, x4424 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4423, x4424))(x4425, x4426)
    }
  })
  let t4435 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x4402 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x4402
    (x4418 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd_sub", @list.List([thm_store.get("odd_sub")])), fn(x4404 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x4404
      (fn(x4406 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_1 = x4406
        (x4414 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), fn(x4408 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_1 = x4408
          (x4413 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt_im", @list.List([])), fn(x4410 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg = x4410
            (x4412 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg, x4412)
          }, x4413)
        }, x4414)
      })(fn(x4415 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x4415
        (x4417 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg_1, x4417)
      })
    }, x4418)
  })(@ssreflect.thm_tac(fn(x4421 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4422 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4419 : @kernel.Thm, x4420 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4419, x4420))(x4421, x4422)
    }
  })), (x4428 : @tactics.Goal) => @ssreflect.use_arg_then2(("oddm", @list.List([])), t4427, x4428)), (x4434 : @tactics.Goal) => @ssreflect.use_arg_then2(("addFb", @list.List([@ssrbool.thm("addFb")])), t4433, x4434)), @ssreflect.done_tac)
  let t4401 = @ssreflect.move_(@list.List(["lt_im"]))
  let t4436 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["oddm"]))), t4401), t4435])
  thm_store.set("odd_opp", @sections.section_proof(@list.List(["i", "m"]), @term_syntax.parse_term("odd((m : Num)) == false → (i : Num) < m → odd(m - i) == odd(i)"), t4436))
}

///|
/// odd_mul
fn step_237() -> Unit raise {
  let t4502 = @ssreflect.thm_tac(fn(x4500 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4501 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4498 : @kernel.Thm, x4499 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4498, x4499))(x4500, x4501)
    }
  })
  let t4495 = @ssreflect.thm_tac(fn(x4493 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4494 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4491 : @kernel.Thm, x4492 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4491, x4492))(x4493, x4494)
    }
  })
  let t4489 = @ssreflect.thm_tac(fn(x4487 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4488 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4485 : @kernel.Thm, x4486 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4485, x4486))(x4487, x4488)
    }
  })
  let t4482 = @ssreflect.thm_tac(fn(x4480 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4481 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4478 : @kernel.Thm, x4479 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4478, x4479))(x4480, x4481)
    }
  })
  let t4476 = @ssreflect.thm_tac(fn(x4474 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4475 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4472 : @kernel.Thm, x4473 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4472, x4473))(x4474, x4475)
    }
  })
  let t4470 = @ssreflect.thm_tac(fn(x4468 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4469 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4466 : @kernel.Thm, x4467 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4466, x4467))(x4468, x4469)
    }
  })
  let t4464 = @ssreflect.thm_tac(fn(x4462 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4463 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4460 : @kernel.Thm, x4461 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4460, x4461))(x4462, x4463)
    }
  })
  let t4504 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4465 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t4464, x4465), (x4471 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd_add", @list.List([thm_store.get("odd_add")])), t4470, x4471)), (x4477 : @tactics.Goal) => @ssreflect.use_arg_then2(("oddS", @list.List([thm_store.get("oddS")])), t4476, x4477)), (x4484 : @tactics.Goal) => @ssreflect.use_arg_then2(("addTb", @list.List([@ssrbool.thm("addTb")])), (x4483 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4482, x4483), x4484)), (x4490 : @tactics.Goal) => @ssreflect.use_arg_then2(("andb_addl", @list.List([@ssrbool.thm("andb_addl")])), t4489, x4490)), (x4497 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHm", @list.List([])), (x4496 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4495, x4496), x4497)), (x4503 : @tactics.Goal) => @ssreflect.use_arg_then2(("andTb", @list.List([@ssrbool.thm("andTb")])), t4502, x4503)), @ssreflect.done_tac)
  let t4457 = @ssreflect.thm_tac(fn(x4455 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4456 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4453 : @kernel.Thm, x4454 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4453, x4454))(x4455, x4456)
    }
  })
  let t4451 = @ssreflect.thm_tac(fn(x4449 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4450 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4447 : @kernel.Thm, x4448 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4447, x4448))(x4449, x4450)
    }
  })
  let t4445 = @ssreflect.thm_tac(fn(x4443 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4444 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4441 : @kernel.Thm, x4442 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4441, x4442))(x4443, x4444)
    }
  })
  let t4459 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4446 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t4445, x4446), (x4452 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd0", @list.List([thm_store.get("odd0")])), t4451, x4452)), (x4458 : @tactics.Goal) => @ssreflect.use_arg_then2(("andFb", @list.List([@ssrbool.thm("andFb")])), t4457, x4458)), @ssreflect.done_tac)
  let t4439 = @ssreflect.move_(@list.List(["IHm"]))
  let t4440 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["m"])), t4439)])
  let t4505 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4438 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x4437 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4437), x4438), @ssreflect.clear_assumption("m")), @ssreflect.elim), t4440))(t4459), t4504])
  thm_store.set("odd_mul", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("odd((m : Num) * (n : Num)) == (odd(m) && odd(n))"), t4505))
}

///|
/// odd_exp
fn step_238() -> Unit raise {
  let t4575 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4574 : @tactics.Goal) => @ssreflect.use_arg_then2(("b", @list.List([])), (x4573 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4573), x4574), @ssreflect.clear_assumption("b")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)
  let t4572 = @ssreflect.move_(@list.List(["_"]))
  let t4571 = @ssreflect.move_(@list.List(["_"]))
  let t4570 = @ssreflect.clear_assumption("b_def")
  let t4576 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4567 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), (x4566 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4566), x4567), @ssreflect.clear_assumption("IHn")), (x4569 : @tactics.Goal) => @ssreflect.use_arg_then2(("b_def", @list.List([])), (x4568 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4568), x4569)), t4570), @tactics.beta_tac), t4571), t4572)
  let t4577 = (fn(x4560 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac_1 = x4560
    arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("odd((m : Num))")))
  })(@ssreflect.term_tac(fn(x4564 : @kernel.Term) -> (@tactics.Tactic) {
    fn(x4565 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4562 : @kernel.Term, x4563 : @tactics.Goal) => @ssreflect.set_tac("b", x4562, x4563))(x4564, x4565)
    }
  }))
  let t4558 = @ssreflect.thm_tac(fn(x4556 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4557 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4554 : @kernel.Thm, x4555 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4554, x4555))(x4556, x4557)
    }
  })
  let t4553 = (fn(x4547 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x4547
    arg_tac(@ssreflect.ArgType::Arg_theorem(@int.arith_rule(@term_syntax.parse_term("(SUC((n : Num)) == 0) == false"))))
  })(@ssreflect.thm_tac(fn(x4551 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4552 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4549 : @kernel.Thm, x4550 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4549, x4550))(x4551, x4552)
    }
  }))
  let t4545 = @ssreflect.thm_tac(fn(x4543 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4544 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4541 : @kernel.Thm, x4542 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4541, x4542))(x4543, x4544)
    }
  })
  let t4539 = @ssreflect.thm_tac(fn(x4537 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4538 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4535 : @kernel.Thm, x4536 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4535, x4536))(x4537, x4538)
    }
  })
  let t4533 = @ssreflect.thm_tac(fn(x4531 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4532 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4529 : @kernel.Thm, x4530 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4529, x4530))(x4531, x4532)
    }
  })
  let t4527 = @ssreflect.thm_tac(fn(x4525 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4526 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4523 : @kernel.Thm, x4524 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4523, x4524))(x4525, x4526)
    }
  })
  let t4578 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4528 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t4527, x4528), (x4534 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd_mul", @list.List([thm_store.get("odd_mul")])), t4533, x4534)), (x4540 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), t4539, x4540)), (x4546 : @tactics.Goal) => @ssreflect.use_arg_then2(("orbC", @list.List([@ssrbool.thm("orbC")])), t4545, x4546)), t4553), (x4559 : @tactics.Goal) => @ssreflect.use_arg_then2(("orFb", @list.List([@ssrbool.thm("orFb")])), t4558, x4559))
  let t4520 = @ssreflect.thm_tac(fn(x4518 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4519 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4516 : @kernel.Thm, x4517 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4516, x4517))(x4518, x4519)
    }
  })
  let t4514 = @ssreflect.thm_tac(fn(x4512 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4513 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4510 : @kernel.Thm, x4511 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4510, x4511))(x4512, x4513)
    }
  })
  let t4522 = @tactics.then_tac(@tactics.then_tac((x4515 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t4514, x4515), (x4521 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd1", @list.List([thm_store.get("odd1")])), t4520, x4521)), @ssreflect.done_tac)
  let t4508 = @ssreflect.move_(@list.List(["IHn"]))
  let t4509 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n"])), t4508)])
  let t4579 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4507 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x4506 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4506), x4507), @ssreflect.clear_assumption("n")), @ssreflect.elim), t4509))(t4522), t4578, t4577, t4576, t4575])
  thm_store.set("odd_exp", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("odd(EXP((m : Num), (n : Num))) == (n == 0 || odd(m))"), t4579))
}

///|
/// double
fn step_239() -> Unit raise {
  thm_store.set("double", @define.define_(@term_syntax.parse_term("(double : (Num) -> Num)(0) == 0 && (∀ n : Num, double(SUC(n)) == SUC(SUC(double(n))))")))
}

///|
/// double0
fn step_240() -> Unit raise {
  let t4583 = @list.List([@tactics.then_tac((x4582 : @tactics.Goal) => @ssreflect.use_arg_then2(("double", @list.List([thm_store.get("double")])), fn(x4580 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4580
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4582), @ssreflect.done_tac)])
  thm_store.set("double0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("double(0) == 0"), t4583))
}

///|
/// doubleS
fn step_241() -> Unit raise {
  let t4587 = @list.List([@tactics.then_tac((x4586 : @tactics.Goal) => @ssreflect.use_arg_then2(("double", @list.List([thm_store.get("double")])), fn(x4584 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4584
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4586), @ssreflect.done_tac)])
  thm_store.set("doubleS", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("double(SUC((n : Num))) == SUC(SUC(double(n)))"), t4587))
}

///|
/// addnn
fn step_242() -> Unit raise {
  let t4627 = @ssreflect.thm_tac(fn(x4625 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4626 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4623 : @kernel.Thm, x4624 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4623, x4624))(x4625, x4626)
    }
  })
  let t4621 = @ssreflect.thm_tac(fn(x4619 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4620 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4617 : @kernel.Thm, x4618 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4617, x4618))(x4619, x4620)
    }
  })
  let t4615 = @ssreflect.thm_tac(fn(x4613 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4614 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4611 : @kernel.Thm, x4612 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4611, x4612))(x4613, x4614)
    }
  })
  let t4609 = @ssreflect.thm_tac(fn(x4607 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4608 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4605 : @kernel.Thm, x4606 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4605, x4606))(x4607, x4608)
    }
  })
  let t4629 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4610 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnS", @list.List([thm_store.get("addnS")])), t4609, x4610), (x4616 : @tactics.Goal) => @ssreflect.use_arg_then2(("addSn", @list.List([thm_store.get("addSn")])), t4615, x4616)), (x4622 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), t4621, x4622)), (x4628 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleS", @list.List([thm_store.get("doubleS")])), t4627, x4628)), @ssreflect.done_tac)
  let t4602 = @ssreflect.thm_tac(fn(x4600 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4601 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4598 : @kernel.Thm, x4599 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4598, x4599))(x4600, x4601)
    }
  })
  let t4596 = @ssreflect.thm_tac(fn(x4594 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4595 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4592 : @kernel.Thm, x4593 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4592, x4593))(x4594, x4595)
    }
  })
  let t4604 = @tactics.then_tac(@tactics.then_tac((x4597 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), t4596, x4597), (x4603 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t4602, x4603)), @ssreflect.done_tac)
  let t4590 = @ssreflect.move_(@list.List(["IHn"]))
  let t4591 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n"])), t4590)])
  let t4630 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4589 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x4588 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4588), x4589), @ssreflect.clear_assumption("n")), @ssreflect.elim), t4591))(t4604), t4629])
  thm_store.set("addnn", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(n : Num) + n == double(n)"), t4630))
}

///|
/// mul2n
fn step_243() -> Unit raise {
  let t4653 = @ssreflect.thm_tac(fn(x4651 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4652 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4649 : @kernel.Thm, x4650 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4649, x4650))(x4651, x4652)
    }
  })
  let t4647 = @ssreflect.thm_tac(fn(x4645 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4646 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4643 : @kernel.Thm, x4644 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4643, x4644))(x4645, x4646)
    }
  })
  let t4641 = @ssreflect.thm_tac(fn(x4639 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4640 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4637 : @kernel.Thm, x4638 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4637, x4638))(x4639, x4640)
    }
  })
  let t4655 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x4631 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x4631
    arg_tac(@ssreflect.ArgType::Arg_theorem(@int.arith_rule(@term_syntax.parse_term("2 == SUC(1)"))))
  })(@ssreflect.thm_tac(fn(x4635 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4636 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4633 : @kernel.Thm, x4634 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4633, x4634))(x4635, x4636)
    }
  })), (x4642 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulSn", @list.List([thm_store.get("mulSn")])), t4641, x4642)), (x4648 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul1n", @list.List([thm_store.get("mul1n")])), t4647, x4648)), (x4654 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnn", @list.List([thm_store.get("addnn")])), t4653, x4654)), @ssreflect.done_tac)])
  thm_store.set("mul2n", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("2 * (m : Num) == double(m)"), t4655))
}

///|
/// muln2
fn step_244() -> Unit raise {
  let t4666 = @ssreflect.thm_tac(fn(x4664 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4665 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4662 : @kernel.Thm, x4663 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4662, x4663))(x4664, x4665)
    }
  })
  let t4660 = @ssreflect.thm_tac(fn(x4658 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4659 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4656 : @kernel.Thm, x4657 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4656, x4657))(x4658, x4659)
    }
  })
  let t4668 = @list.List([@tactics.then_tac(@tactics.then_tac((x4661 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), t4660, x4661), (x4667 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul2n", @list.List([thm_store.get("mul2n")])), t4666, x4667)), @ssreflect.done_tac)])
  thm_store.set("muln2", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("(m : Num) * 2 == double(m)"), t4668))
}

///|
/// double_add
fn step_245() -> Unit raise {
  let t4693 = @list.List([@term_syntax.parse_term("(n : Num) + (_1 : Num)")])
  let t4698 = (fn(x4684 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x4684
    (x4692 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnCA", @list.List([thm_store.get("addnCA")])), fn(x4686 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x4686
      (x4691 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x4688 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x4688
        (x4690 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x4690)
      }, x4691)
    }, x4692)
  })(@ssreflect.thm_tac(fn(x4696 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4697 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4694 : @kernel.Thm, x4695 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t4693, x4694, x4695))(x4696, x4697)
    }
  }))
  let t4680 = @ssreflect.thm_tac(fn(x4678 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4679 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4676 : @kernel.Thm, x4677 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4676, x4677))(x4678, x4679)
    }
  })
  let t4683 = @ssreflect.repeat_tactic(1L, 9L, (x4682 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x4681 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4680, x4681), x4682))
  let t4673 = @ssreflect.thm_tac(fn(x4671 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4672 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4669 : @kernel.Thm, x4670 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4669, x4670))(x4671, x4672)
    }
  })
  let t4699 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4675 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnn", @list.List([thm_store.get("addnn")])), (x4674 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4673, x4674), x4675)), t4683), t4698), @ssreflect.done_tac)])
  thm_store.set("double_add", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("double((m : Num) + (n : Num)) == double(m) + double(n)"), t4699))
}

///|
/// double_sub
fn step_246() -> Unit raise {
  let t4761 = @ssreflect.thm_tac(fn(x4759 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4760 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4757 : @kernel.Thm, x4758 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4757, x4758))(x4759, x4760)
    }
  })
  let t4754 = @ssreflect.thm_tac(fn(x4752 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4753 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4750 : @kernel.Thm, x4751 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4750, x4751))(x4752, x4753)
    }
  })
  let t4756 = @ssreflect.repeat_tactic(1L, 9L, (x4755 : @tactics.Goal) => @ssreflect.use_arg_then2(("subSS", @list.List([thm_store.get("subSS")])), t4754, x4755))
  let t4748 = @ssreflect.thm_tac(fn(x4746 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4747 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4744 : @kernel.Thm, x4745 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4744, x4745))(x4746, x4747)
    }
  })
  let t4763 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4749 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleS", @list.List([thm_store.get("doubleS")])), t4748, x4749)), t4756), (x4762 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHm", @list.List([])), t4761, x4762)), @ssreflect.done_tac)
  let t4742 = @tactics.try_tac(@ssreflect.done_tac)
  let t4739 = @ssreflect.thm_tac(fn(x4737 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4738 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4735 : @kernel.Thm, x4736 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4735, x4736))(x4737, x4738)
    }
  })
  let t4741 = @ssreflect.repeat_tactic(0L, 10L, (x4740 : @tactics.Goal) => @ssreflect.use_arg_then2(("sub0n", @list.List([thm_store.get("sub0n")])), t4739, x4740))
  let t4732 = @ssreflect.thm_tac(fn(x4730 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4731 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4728 : @kernel.Thm, x4729 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4728, x4729))(x4730, x4731)
    }
  })
  let t4734 = @ssreflect.repeat_tactic(0L, 10L, (x4733 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn0", @list.List([thm_store.get("subn0")])), t4732, x4733))
  let t4725 = @ssreflect.thm_tac(fn(x4723 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4724 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4721 : @kernel.Thm, x4722 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4721, x4722))(x4723, x4724)
    }
  })
  let t4727 = @ssreflect.repeat_tactic(0L, 10L, (x4726 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t4725, x4726))
  let t4718 = @ssreflect.thm_tac(fn(x4716 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4717 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4714 : @kernel.Thm, x4715 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4714, x4715))(x4716, x4717)
    }
  })
  let t4720 = @ssreflect.repeat_tactic(0L, 10L, (x4719 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn0", @list.List([thm_store.get("subn0")])), t4718, x4719))
  let t4712 = @ssreflect.thm_tac(fn(x4710 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4711 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4708 : @kernel.Thm, x4709 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4708, x4709))(x4710, x4711)
    }
  })
  let t4743 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x4713 : @tactics.Goal) => @ssreflect.use_arg_then2(("sub0n", @list.List([thm_store.get("sub0n")])), t4712, x4713)), t4720), t4727), t4734), t4741), t4742)
  let t4707 = @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))]))
  let t4705 = @ssreflect.move_(@list.List(["IHm"]))
  let t4706 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["m"])), t4705)])
  let t4704 = @ssreflect.clear_assumption("m")
  let t4764 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4701 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x4700 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4700), x4701), @ssreflect.clear_assumption("n")), (x4703 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), (x4702 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4702), x4703)), t4704), @ssreflect.elim), t4706), t4707), t4743), t4763])
  thm_store.set("double_sub", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("double((m : Num) - (n : Num)) == double(m) - double(n)"), t4764))
}

///|
/// leq_double
fn step_247() -> Unit raise {
  let t4787 = @ssreflect.thm_tac(fn(x4785 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4786 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4783 : @kernel.Thm, x4784 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4783, x4784))(x4785, x4786)
    }
  })
  let t4781 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t4782 = @tactics.thenl(@tactics.then_tac((fn(x4778 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x4778
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m : Num) - (n : Num)")))
  })((x4780 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4780)), @ssreflect.case), t4781)
  let t4775 = @ssreflect.thm_tac(fn(x4773 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4774 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4771 : @kernel.Thm, x4772 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4771, x4772))(x4773, x4774)
    }
  })
  let t4769 = @ssreflect.thm_tac(fn(x4767 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4768 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4765 : @kernel.Thm, x4766 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4765, x4766))(x4767, x4768)
    }
  })
  let t4789 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4770 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqE", @list.List([thm_store.get("leqE")])), t4769, x4770)), (x4777 : @tactics.Goal) => @ssreflect.use_arg_then2(("double_sub", @list.List([thm_store.get("double_sub")])), (x4776 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4775, x4776), x4777)), t4782), (x4788 : @tactics.Goal) => @ssreflect.use_arg_then2(("double", @list.List([thm_store.get("double")])), t4787, x4788)), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("leq_double", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(double((m : Num)) <= double((n : Num))) == (m <= n)"), t4789))
}

///|
/// ltn_double
fn step_248() -> Unit raise {
  let t4800 = @ssreflect.thm_tac(fn(x4798 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4799 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4796 : @kernel.Thm, x4797 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4796, x4797))(x4798, x4799)
    }
  })
  let t4794 = @ssreflect.thm_tac(fn(x4792 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4793 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4790 : @kernel.Thm, x4791 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4790, x4791))(x4792, x4793)
    }
  })
  let t4802 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(2L, 0L, (x4795 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t4794, x4795)), (x4801 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_double", @list.List([thm_store.get("leq_double")])), t4800, x4801)), @ssreflect.done_tac)])
  thm_store.set("ltn_double", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(double((m : Num)) < double((n : Num))) == (m < n)"), t4802))
}

///|
/// ltn_Sdouble
fn step_249() -> Unit raise {
  let t4807 = @ssreflect.thm_tac(fn(x4805 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4806 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4803 : @kernel.Thm, x4804 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4803, x4804))(x4805, x4806)
    }
  })
  let t4810 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4809 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln2", @list.List([thm_store.get("muln2")])), (x4808 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4807, x4808), x4809)), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("ltn_Sdouble", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(SUC(double((m : Num))) < double((n : Num))) == (m < n)"), t4810))
}

///|
/// leq_Sdouble
fn step_250() -> Unit raise {
  let t4827 = @ssreflect.thm_tac(fn(x4825 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4826 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4823 : @kernel.Thm, x4824 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4823, x4824))(x4825, x4826)
    }
  })
  let t4821 = @ssreflect.thm_tac(fn(x4819 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4820 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4817 : @kernel.Thm, x4818 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4817, x4818))(x4819, x4820)
    }
  })
  let t4815 = @ssreflect.thm_tac(fn(x4813 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4814 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4811 : @kernel.Thm, x4812 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4811, x4812))(x4813, x4814)
    }
  })
  let t4830 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4816 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t4815, x4816), (x4822 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_Sdouble", @list.List([thm_store.get("ltn_Sdouble")])), t4821, x4822)), (x4829 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), (x4828 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4827, x4828), x4829)), @ssreflect.done_tac)])
  thm_store.set("leq_Sdouble", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(double((m : Num)) <= SUC(double((n : Num)))) == (m <= n)"), t4830))
}

///|
/// odd_double
fn step_251() -> Unit raise {
  let t4848 = @ssreflect.thm_tac(fn(x4846 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4847 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4844 : @kernel.Thm, x4845 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4844, x4845))(x4846, x4847)
    }
  })
  let t4842 = @ssreflect.thm_tac(fn(x4840 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4841 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4838 : @kernel.Thm, x4839 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4838, x4839))(x4840, x4841)
    }
  })
  let t4835 = @ssreflect.thm_tac(fn(x4833 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4834 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4831 : @kernel.Thm, x4832 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4831, x4832))(x4833, x4834)
    }
  })
  let t4850 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4837 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnn", @list.List([thm_store.get("addnn")])), (x4836 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4835, x4836), x4837), (x4843 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd_add", @list.List([thm_store.get("odd_add")])), t4842, x4843)), (x4849 : @tactics.Goal) => @ssreflect.use_arg_then2(("addbb", @list.List([@ssrbool.thm("addbb")])), t4848, x4849)), @ssreflect.done_tac)])
  thm_store.set("odd_double", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("odd(double((n : Num))) == false"), t4850))
}

///|
/// double_gt0
fn step_252() -> Unit raise {
  let t4865 = @ssreflect.thm_tac(fn(x4863 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4864 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4861 : @kernel.Thm, x4862 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4861, x4862))(x4863, x4864)
    }
  })
  let t4860 = @tactics.try_tac(@ssreflect.done_tac)
  let t4858 = @ssreflect.thm_tac(fn(x4856 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4857 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4854 : @kernel.Thm, x4855 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4854, x4855))(x4856, x4857)
    }
  })
  let t4867 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x4859 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t4858, x4859)), t4860), (x4866 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleS", @list.List([thm_store.get("doubleS")])), t4865, x4866))
  let t4853 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t4868 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4852 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x4851 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4851), x4852), @ssreflect.clear_assumption("n")), @ssreflect.case), t4853), t4867), @ssreflect.arith_tac)])
  thm_store.set("double_gt0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(0 < double((n : Num))) == (0 < n)"), t4868))
}

///|
/// double_eq0
fn step_253() -> Unit raise {
  let t4883 = @ssreflect.thm_tac(fn(x4881 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4882 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4879 : @kernel.Thm, x4880 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4879, x4880))(x4881, x4882)
    }
  })
  let t4878 = @tactics.try_tac(@ssreflect.done_tac)
  let t4876 = @ssreflect.thm_tac(fn(x4874 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4875 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4872 : @kernel.Thm, x4873 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4872, x4873))(x4874, x4875)
    }
  })
  let t4885 = @tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x4877 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t4876, x4877)), t4878), (x4884 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleS", @list.List([thm_store.get("doubleS")])), t4883, x4884))
  let t4871 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t4886 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4870 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x4869 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4869), x4870), @ssreflect.clear_assumption("n")), @ssreflect.case), t4871), t4885), @ssreflect.arith_tac)])
  thm_store.set("double_eq0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(double((n : Num)) == 0) == (n == 0)"), t4886))
}

///|
/// double_mull
fn step_254() -> Unit raise {
  let t4898 = @ssreflect.thm_tac(fn(x4896 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4897 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4894 : @kernel.Thm, x4895 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4894, x4895))(x4896, x4897)
    }
  })
  let t4891 = @ssreflect.thm_tac(fn(x4889 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4890 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4887 : @kernel.Thm, x4888 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4887, x4888))(x4889, x4890)
    }
  })
  let t4900 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4893 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul2n", @list.List([thm_store.get("mul2n")])), (x4892 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4891, x4892), x4893)), (x4899 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnA", @list.List([thm_store.get("mulnA")])), t4898, x4899)), @ssreflect.done_tac)])
  thm_store.set("double_mull", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("double((m : Num) * (n : Num)) == double(m) * n"), t4900))
}

///|
/// double_mulr
fn step_255() -> Unit raise {
  let t4912 = @ssreflect.thm_tac(fn(x4910 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4911 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4908 : @kernel.Thm, x4909 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4908, x4909))(x4910, x4911)
    }
  })
  let t4905 = @ssreflect.thm_tac(fn(x4903 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4904 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4901 : @kernel.Thm, x4902 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4901, x4902))(x4903, x4904)
    }
  })
  let t4914 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x4907 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln2", @list.List([thm_store.get("muln2")])), (x4906 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t4905, x4906), x4907)), (x4913 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnA", @list.List([thm_store.get("mulnA")])), t4912, x4913)), @ssreflect.done_tac)])
  thm_store.set("double_mulr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("double((m : Num) * (n : Num)) == m * double(n)"), t4914))
}

///|
/// half_def
fn step_256() -> Unit raise {
  thm_store.set("half_def", @define.define_(@term_syntax.parse_term("(HALF : (Num) -> (Num, Num))(0) == (0, 0) && (∀ n : Num, HALF(SUC(n)) == (SND(HALF(n)), SUC(FST(HALF(n)))))")))
}

///|
/// half
fn step_257() -> Unit raise {
  thm_store.set("half", @kernel.new_basic_definition(@term_syntax.parse_term("(half : (Num) -> Num) == o(FST, HALF)")))
}

///|
/// uphalf
fn step_258() -> Unit raise {
  thm_store.set("uphalf", @kernel.new_basic_definition(@term_syntax.parse_term("(uphalf : (Num) -> Num) == o(SND, HALF)")))
}

///|
/// half0
fn step_259() -> Unit raise {
  let t4924 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4917 : @tactics.Goal) => @ssreflect.use_arg_then2(("half", @list.List([thm_store.get("half")])), fn(x4915 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4915
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4917), (x4920 : @tactics.Goal) => @ssreflect.use_arg_then2(("o_DEF", @list.List([@trivia.thm("o_DEF")])), fn(x4918 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x4918
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x4920)), @ssreflect.simp_tac), (x4923 : @tactics.Goal) => @ssreflect.use_arg_then2(("half_def", @list.List([thm_store.get("half_def")])), fn(x4921 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_2 = x4921
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_2)]))
  }, x4923)), @ssreflect.done_tac)])
  thm_store.set("half0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("half(0) == 0"), t4924))
}

///|
/// uphalf0
fn step_260() -> Unit raise {
  let t4934 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4927 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf", @list.List([thm_store.get("uphalf")])), fn(x4925 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4925
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4927), (x4930 : @tactics.Goal) => @ssreflect.use_arg_then2(("o_DEF", @list.List([@trivia.thm("o_DEF")])), fn(x4928 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x4928
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x4930)), @ssreflect.simp_tac), (x4933 : @tactics.Goal) => @ssreflect.use_arg_then2(("half_def", @list.List([thm_store.get("half_def")])), fn(x4931 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_2 = x4931
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_2)]))
  }, x4933)), @ssreflect.done_tac)])
  thm_store.set("uphalf0", @sections.section_proof(@list.List([]), @term_syntax.parse_term("uphalf(0) == 0"), t4934))
}

///|
/// halfS
fn step_261() -> Unit raise {
  let t4947 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4937 : @tactics.Goal) => @ssreflect.use_arg_then2(("half", @list.List([thm_store.get("half")])), fn(x4935 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4935
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4937), (x4940 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf", @list.List([thm_store.get("uphalf")])), fn(x4938 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x4938
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x4940)), (x4943 : @tactics.Goal) => @ssreflect.use_arg_then2(("o_DEF", @list.List([@trivia.thm("o_DEF")])), fn(x4941 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_2 = x4941
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_2)]))
  }, x4943)), @ssreflect.simp_tac), (x4946 : @tactics.Goal) => @ssreflect.use_arg_then2(("half_def", @list.List([thm_store.get("half_def")])), fn(x4944 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_3 = x4944
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_3)]))
  }, x4946)), @ssreflect.done_tac)])
  thm_store.set("halfS", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("half(SUC((n : Num))) == uphalf(n)"), t4947))
}

///|
/// uphalfS
fn step_262() -> Unit raise {
  let t4960 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4950 : @tactics.Goal) => @ssreflect.use_arg_then2(("half", @list.List([thm_store.get("half")])), fn(x4948 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x4948
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x4950), (x4953 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf", @list.List([thm_store.get("uphalf")])), fn(x4951 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_1 = x4951
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_1)]))
  }, x4953)), (x4956 : @tactics.Goal) => @ssreflect.use_arg_then2(("o_DEF", @list.List([@trivia.thm("o_DEF")])), fn(x4954 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_2 = x4954
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_2)]))
  }, x4956)), @ssreflect.simp_tac), (x4959 : @tactics.Goal) => @ssreflect.use_arg_then2(("half_def", @list.List([thm_store.get("half_def")])), fn(x4957 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg_3 = x4957
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg_3)]))
  }, x4959)), @ssreflect.done_tac)])
  thm_store.set("uphalfS", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("uphalf(SUC((n : Num))) == SUC(half(n))"), t4960))
}

///|
/// doubleK
fn step_263() -> Unit raise {
  let t5002 = @ssreflect.conv_thm_tac((x4995 : @tactics.ThmTactic) => @tactics.disch_then(x4995), @ssreflect.thm_tac(fn(x5000 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5001 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4998 : @kernel.Thm, x4999 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4998, x4999))(x5000, x5001)
    }
  }))
  let t4993 = @ssreflect.thm_tac(fn(x4991 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4992 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4989 : @kernel.Thm, x4990 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4989, x4990))(x4991, x4992)
    }
  })
  let t4987 = @ssreflect.thm_tac(fn(x4985 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4986 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4983 : @kernel.Thm, x4984 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4983, x4984))(x4985, x4986)
    }
  })
  let t4981 = @ssreflect.thm_tac(fn(x4979 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4980 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4977 : @kernel.Thm, x4978 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4977, x4978))(x4979, x4980)
    }
  })
  let t5003 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x4982 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleS", @list.List([thm_store.get("doubleS")])), t4981, x4982), (x4988 : @tactics.Goal) => @ssreflect.use_arg_then2(("halfS", @list.List([thm_store.get("halfS")])), t4987, x4988)), (x4994 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalfS", @list.List([thm_store.get("uphalfS")])), t4993, x4994)), t5002), @ssreflect.done_tac)
  let t4974 = @ssreflect.thm_tac(fn(x4972 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4973 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4970 : @kernel.Thm, x4971 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4970, x4971))(x4972, x4973)
    }
  })
  let t4968 = @ssreflect.thm_tac(fn(x4966 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4967 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x4964 : @kernel.Thm, x4965 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x4964, x4965))(x4966, x4967)
    }
  })
  let t4976 = @tactics.then_tac(@tactics.then_tac((x4969 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t4968, x4969), (x4975 : @tactics.Goal) => @ssreflect.use_arg_then2(("half0", @list.List([thm_store.get("half0")])), t4974, x4975)), @ssreflect.done_tac)
  let t4963 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t5004 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x4962 : @tactics.Goal) => @ssreflect.use_arg_then2(("x", @list.List([])), (x4961 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x4961), x4962), @ssreflect.clear_assumption("x")), @ssreflect.elim), t4963))(t4976), t5003])
  thm_store.set("doubleK", @sections.section_proof(@list.List(["x"]), @term_syntax.parse_term("half(double((x : Num))) == x"), t5004))
}

///|
/// half_double
fn step_264() -> Unit {
  thm_store.set("half_double", thm_store.get("doubleK"))
}

///|
/// double_inj
fn step_265() -> Unit raise {
  let t5029 = @ssreflect.conv_thm_tac((x5022 : @tactics.ThmTactic) => @tactics.disch_then(x5022), @ssreflect.thm_tac(fn(x5027 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5028 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5025 : @kernel.Thm, x5026 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5025, x5026))(x5027, x5028)
    }
  }))
  let t5014 = @list.List([@term_syntax.parse_term("(n : _)")])
  let t5019 = @ssreflect.thm_tac(fn(x5017 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5018 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5015 : @kernel.Thm, x5016 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([2L]), t5014, x5015, x5016))(x5017, x5018)
    }
  })
  let t5006 = @list.List([@term_syntax.parse_term("(m : _)")])
  let t5011 = @ssreflect.thm_tac(fn(x5009 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5010 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5007 : @kernel.Thm, x5008 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([2L]), t5006, x5007, x5008))(x5009, x5010)
    }
  })
  let t5030 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5013 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleK", @list.List([thm_store.get("doubleK")])), (x5012 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5011, x5012), x5013), (x5021 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleK", @list.List([thm_store.get("doubleK")])), (x5020 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5019, x5020), x5021)), t5029), @ssreflect.done_tac)
  let t5005 = @ssreflect.move_(@list.List(["n"]))
  let t5031 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t5005), t5030])
  thm_store.set("double_inj", @sections.section_proof(@list.List([]), @term_syntax.parse_term("∀ m : Num, ∀ n : Num, double(m) == double(n) → m == n"), t5031))
}

///|
/// uphalf_double
fn step_266() -> Unit raise {
  let t5073 = @ssreflect.conv_thm_tac((x5066 : @tactics.ThmTactic) => @tactics.disch_then(x5066), @ssreflect.thm_tac(fn(x5071 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5072 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5069 : @kernel.Thm, x5070 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5069, x5070))(x5071, x5072)
    }
  }))
  let t5064 = @ssreflect.thm_tac(fn(x5062 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5063 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5060 : @kernel.Thm, x5061 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5060, x5061))(x5062, x5063)
    }
  })
  let t5058 = @ssreflect.thm_tac(fn(x5056 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5057 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5054 : @kernel.Thm, x5055 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5054, x5055))(x5056, x5057)
    }
  })
  let t5052 = @ssreflect.thm_tac(fn(x5050 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5051 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5048 : @kernel.Thm, x5049 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5048, x5049))(x5050, x5051)
    }
  })
  let t5074 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5053 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleS", @list.List([thm_store.get("doubleS")])), t5052, x5053), (x5059 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalfS", @list.List([thm_store.get("uphalfS")])), t5058, x5059)), (x5065 : @tactics.Goal) => @ssreflect.use_arg_then2(("halfS", @list.List([thm_store.get("halfS")])), t5064, x5065)), t5073), @ssreflect.done_tac)
  let t5045 = @ssreflect.thm_tac(fn(x5043 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5044 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5041 : @kernel.Thm, x5042 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5041, x5042))(x5043, x5044)
    }
  })
  let t5039 = @ssreflect.thm_tac(fn(x5037 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5038 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5035 : @kernel.Thm, x5036 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5035, x5036))(x5037, x5038)
    }
  })
  let t5047 = @tactics.then_tac(@tactics.then_tac((x5040 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t5039, x5040), (x5046 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf0", @list.List([thm_store.get("uphalf0")])), t5045, x5046)), @ssreflect.done_tac)
  let t5034 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["n"]))])
  let t5075 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x5033 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x5032 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5032), x5033), @ssreflect.clear_assumption("n")), @ssreflect.elim), t5034))(t5047), t5074])
  thm_store.set("uphalf_double", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("uphalf(double((n : Num))) == n"), t5075))
}

///|
/// uphalf_half
fn step_267() -> Unit raise {
  let t5155 = @ssreflect.thm_tac(fn(x5153 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5154 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5151 : @kernel.Thm, x5152 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5151, x5152))(x5153, x5154)
    }
  })
  let t5157 = @tactics.then_tac((fn(x5138 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x5138
    (x5146 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), fn(x5140 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let tmp_arg1 = x5140
      (x5145 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), fn(x5142 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let tmp_arg2 = x5142
        let t5144 = @ssreflect.get_arg_thm(tmp_arg2)
        arg_tac_1(@ssreflect.ArgType::Arg_theorem(@bool.conj(@ssreflect.get_arg_thm(tmp_arg1), t5144)))
      }, x5145)
    }, x5146)
  })(@ssreflect.thm_tac(fn(x5149 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5150 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5147 : @kernel.Thm, x5148 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5147, x5148))(x5149, x5150)
    }
  })), (x5156 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t5155, x5156))
  let t5158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x5135 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x5135
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("odd((n : Num))")))
  })((x5137 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5137)), @ssreflect.case), @ssreflect.simp_tac), t5157), @ssreflect.done_tac)
  let t5133 = @ssreflect.thm_tac(fn(x5131 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5132 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5129 : @kernel.Thm, x5130 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5129, x5130))(x5131, x5132)
    }
  })
  let t5127 = @ssreflect.thm_tac(fn(x5125 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5126 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5123 : @kernel.Thm, x5124 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5123, x5124))(x5125, x5126)
    }
  })
  let t5121 = @ssreflect.thm_tac(fn(x5119 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5120 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5117 : @kernel.Thm, x5118 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5117, x5118))(x5119, x5120)
    }
  })
  let t5115 = @ssreflect.thm_tac(fn(x5113 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5114 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5111 : @kernel.Thm, x5112 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5111, x5112))(x5113, x5114)
    }
  })
  let t5109 = @ssreflect.thm_tac(fn(x5107 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5108 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5105 : @kernel.Thm, x5106 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5105, x5106))(x5107, x5108)
    }
  })
  let t5159 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5110 : @tactics.Goal) => @ssreflect.use_arg_then2(("halfS", @list.List([thm_store.get("halfS")])), t5109, x5110), (x5116 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), t5115, x5116)), (x5122 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), t5121, x5122)), (x5128 : @tactics.Goal) => @ssreflect.use_arg_then2(("oddS", @list.List([thm_store.get("oddS")])), t5127, x5128)), (x5134 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalfS", @list.List([thm_store.get("uphalfS")])), t5133, x5134))
  let t5102 = @ssreflect.thm_tac(fn(x5100 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5101 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5098 : @kernel.Thm, x5099 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5098, x5099))(x5100, x5101)
    }
  })
  let t5096 = @ssreflect.thm_tac(fn(x5094 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5095 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5092 : @kernel.Thm, x5093 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5092, x5093))(x5094, x5095)
    }
  })
  let t5090 = @ssreflect.thm_tac(fn(x5088 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5089 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5086 : @kernel.Thm, x5087 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5086, x5087))(x5088, x5089)
    }
  })
  let t5084 = @ssreflect.thm_tac(fn(x5082 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5083 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5080 : @kernel.Thm, x5081 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5080, x5081))(x5082, x5083)
    }
  })
  let t5104 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5085 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf0", @list.List([thm_store.get("uphalf0")])), t5084, x5085), (x5091 : @tactics.Goal) => @ssreflect.use_arg_then2(("half0", @list.List([thm_store.get("half0")])), t5090, x5091)), (x5097 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd0", @list.List([thm_store.get("odd0")])), t5096, x5097)), (x5103 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), t5102, x5103)), @ssreflect.done_tac)
  let t5078 = @ssreflect.move_(@list.List(["IHn"]))
  let t5079 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n"])), t5078)])
  let t5160 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x5077 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x5076 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5076), x5077), @ssreflect.clear_assumption("n")), @ssreflect.elim), t5079))(t5104), t5159, t5158])
  thm_store.set("uphalf_half", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("uphalf((n : Num)) == (if odd(n) { 1 } else { 0 }) + half(n)"), t5160))
}

///|
/// odd_double_half
fn step_268() -> Unit raise {
  let t5275 = @ssreflect.thm_tac(fn(x5273 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5274 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5271 : @kernel.Thm, x5272 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5271, x5272))(x5273, x5274)
    }
  })
  let t5269 = @ssreflect.thm_tac(fn(x5267 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5268 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5265 : @kernel.Thm, x5266 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5265, x5266))(x5267, x5268)
    }
  })
  let t5262 = @ssreflect.thm_tac(fn(x5260 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5261 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5258 : @kernel.Thm, x5259 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5258, x5259))(x5260, x5261)
    }
  })
  let t5264 = @ssreflect.repeat_tactic(1L, 9L, (x5263 : @tactics.Goal) => @ssreflect.use_arg_then2(("addSn", @list.List([thm_store.get("addSn")])), t5262, x5263))
  let t5256 = @ssreflect.thm_tac(fn(x5254 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5255 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5252 : @kernel.Thm, x5253 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5252, x5253))(x5254, x5255)
    }
  })
  let t5250 = @ssreflect.thm_tac(fn(x5248 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5249 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5246 : @kernel.Thm, x5247 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5246, x5247))(x5248, x5249)
    }
  })
  let t5245 = @tactics.try_tac(@ssreflect.done_tac)
  let t5243 = @ssreflect.thm_tac(fn(x5241 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5242 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5239 : @kernel.Thm, x5240 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5239, x5240))(x5241, x5242)
    }
  })
  let t5237 = @ssreflect.thm_tac(fn(x5235 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5236 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5233 : @kernel.Thm, x5234 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5233, x5234))(x5235, x5236)
    }
  })
  let t5231 = @ssreflect.thm_tac(fn(x5229 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5230 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5227 : @kernel.Thm, x5228 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5227, x5228))(x5229, x5230)
    }
  })
  let t5277 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x5232 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t5231, x5232)), (x5238 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t5237, x5238)), (x5244 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t5243, x5244)), t5245), (x5251 : @tactics.Goal) => @ssreflect.use_arg_then2(("ONE", @list.List([@arith.thm("ONE")])), t5250, x5251)), (x5257 : @tactics.Goal) => @ssreflect.use_arg_then2(("doubleS", @list.List([thm_store.get("doubleS")])), t5256, x5257)), t5264), (x5270 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t5269, x5270)), (x5276 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t5275, x5276))
  let t5278 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x5224 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x5224
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("odd((n : Num))")))
  })((x5226 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5226)), @ssreflect.case), @ssreflect.simp_tac), t5277), @ssreflect.done_tac)
  let t5223 = @ssreflect.move_(@list.List(["_"]))
  let t5279 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5222 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), (x5221 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5221), x5222), @ssreflect.clear_assumption("IHn")), @tactics.beta_tac), t5223)
  let t5219 = @ssreflect.thm_tac(fn(x5217 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5218 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5215 : @kernel.Thm, x5216 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5215, x5216))(x5217, x5218)
    }
  })
  let t5213 = @ssreflect.thm_tac(fn(x5211 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5212 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5209 : @kernel.Thm, x5210 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5209, x5210))(x5211, x5212)
    }
  })
  let t5207 = @ssreflect.thm_tac(fn(x5205 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5206 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5203 : @kernel.Thm, x5204 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5203, x5204))(x5205, x5206)
    }
  })
  let t5201 = @ssreflect.thm_tac(fn(x5199 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5200 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5197 : @kernel.Thm, x5198 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5197, x5198))(x5199, x5200)
    }
  })
  let t5194 = @ssreflect.thm_tac(fn(x5192 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5193 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5190 : @kernel.Thm, x5191 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([3L]), @list.List([]), x5190, x5191))(x5192, x5193)
    }
  })
  let t5280 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5196 : @tactics.Goal) => @ssreflect.use_arg_then2(("IHn", @list.List([])), (x5195 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5194, x5195), x5196), (x5202 : @tactics.Goal) => @ssreflect.use_arg_then2(("halfS", @list.List([thm_store.get("halfS")])), t5201, x5202)), (x5208 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf_half", @list.List([thm_store.get("uphalf_half")])), t5207, x5208)), (x5214 : @tactics.Goal) => @ssreflect.use_arg_then2(("double_add", @list.List([thm_store.get("double_add")])), t5213, x5214)), (x5220 : @tactics.Goal) => @ssreflect.use_arg_then2(("oddS", @list.List([thm_store.get("oddS")])), t5219, x5220))
  let t5187 = @ssreflect.thm_tac(fn(x5185 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5186 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5183 : @kernel.Thm, x5184 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5183, x5184))(x5185, x5186)
    }
  })
  let t5181 = @ssreflect.thm_tac(fn(x5179 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5180 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5177 : @kernel.Thm, x5178 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5177, x5178))(x5179, x5180)
    }
  })
  let t5175 = @ssreflect.thm_tac(fn(x5173 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5174 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5171 : @kernel.Thm, x5172 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5171, x5172))(x5173, x5174)
    }
  })
  let t5169 = @ssreflect.thm_tac(fn(x5167 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5168 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5165 : @kernel.Thm, x5166 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5165, x5166))(x5167, x5168)
    }
  })
  let t5189 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5170 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd0", @list.List([thm_store.get("odd0")])), t5169, x5170), (x5176 : @tactics.Goal) => @ssreflect.use_arg_then2(("half0", @list.List([thm_store.get("half0")])), t5175, x5176)), (x5182 : @tactics.Goal) => @ssreflect.use_arg_then2(("double0", @list.List([thm_store.get("double0")])), t5181, x5182)), @ssreflect.simp_tac), (x5188 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), t5187, x5188)), @ssreflect.done_tac)
  let t5163 = @ssreflect.move_(@list.List(["IHn"]))
  let t5164 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.move_(@list.List(["n"])), t5163)])
  let t5281 = @list.List([@ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x5162 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x5161 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5161), x5162), @ssreflect.clear_assumption("n")), @ssreflect.elim), t5164))(t5189), t5280, t5279, t5278])
  thm_store.set("odd_double_half", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(if odd((n : Num)) { 1 } else { 0 }) + double(half(n)) == n"), t5281))
}

///|
/// half_bit_double
fn step_269() -> Unit raise {
  let t5317 = (fn(x5304 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x5304
    (x5312 : @tactics.Goal) => @ssreflect.use_arg_then2(("half_double", @list.List([thm_store.get("half_double")])), fn(x5306 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let tmp_arg1 = x5306
      (x5311 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf_double", @list.List([thm_store.get("uphalf_double")])), fn(x5308 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let tmp_arg2 = x5308
        let t5310 = @ssreflect.get_arg_thm(tmp_arg2)
        arg_tac(@ssreflect.ArgType::Arg_theorem(@bool.conj(@ssreflect.get_arg_thm(tmp_arg1), t5310)))
      }, x5311)
    }, x5312)
  })(@ssreflect.thm_tac(fn(x5315 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5316 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5313 : @kernel.Thm, x5314 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5313, x5314))(x5315, x5316)
    }
  }))
  let t5301 = @ssreflect.thm_tac(fn(x5299 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5300 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5297 : @kernel.Thm, x5298 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5297, x5298))(x5299, x5300)
    }
  })
  let t5303 = @ssreflect.repeat_tactic(0L, 10L, (x5302 : @tactics.Goal) => @ssreflect.use_arg_then2(("halfS", @list.List([thm_store.get("halfS")])), t5301, x5302))
  let t5294 = @ssreflect.thm_tac(fn(x5292 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5293 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5290 : @kernel.Thm, x5291 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5290, x5291))(x5292, x5293)
    }
  })
  let t5296 = @ssreflect.repeat_tactic(0L, 10L, (x5295 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t5294, x5295))
  let t5288 = @ssreflect.thm_tac(fn(x5286 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5287 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5284 : @kernel.Thm, x5285 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5284, x5285))(x5286, x5287)
    }
  })
  let t5318 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.simp_tac, @ssreflect.repeat_tactic(0L, 10L, (x5289 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t5288, x5289))), t5296), t5303), t5317)
  let t5319 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5283 : @tactics.Goal) => @ssreflect.use_arg_then2(("b", @list.List([])), (x5282 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5282), x5283), @ssreflect.clear_assumption("b")), @ssreflect.case), t5318), @ssreflect.done_tac)])
  thm_store.set("half_bit_double", @sections.section_proof(@list.List(["n", "b"]), @term_syntax.parse_term("half((if (b : Bool) { 1 } else { 0 }) + double((n : Num))) == n"), t5319))
}

///|
/// half_add
fn step_270() -> Unit raise {
  let t5406 = @ssreflect.thm_tac(fn(x5404 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5405 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5402 : @kernel.Thm, x5403 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5402, x5403))(x5404, x5405)
    }
  })
  let t5408 = @tactics.then_tac((x5407 : @tactics.Goal) => @ssreflect.use_arg_then2(("half_double", @list.List([thm_store.get("half_double")])), t5406, x5407), @ssreflect.done_tac)
  let t5400 = @tactics.try_tac(@ssreflect.done_tac)
  let t5397 = @ssreflect.thm_tac(fn(x5395 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5396 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5393 : @kernel.Thm, x5394 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5393, x5394))(x5395, x5396)
    }
  })
  let t5399 = @ssreflect.repeat_tactic(0L, 10L, (x5398 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf_double", @list.List([thm_store.get("uphalf_double")])), t5397, x5398))
  let t5390 = @ssreflect.thm_tac(fn(x5388 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5389 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5386 : @kernel.Thm, x5387 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5386, x5387))(x5388, x5389)
    }
  })
  let t5392 = @ssreflect.repeat_tactic(0L, 10L, (x5391 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalfS", @list.List([thm_store.get("uphalfS")])), t5390, x5391))
  let t5383 = @ssreflect.thm_tac(fn(x5381 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5382 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5379 : @kernel.Thm, x5380 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5379, x5380))(x5381, x5382)
    }
  })
  let t5385 = @ssreflect.repeat_tactic(0L, 10L, (x5384 : @tactics.Goal) => @ssreflect.use_arg_then2(("halfS", @list.List([thm_store.get("halfS")])), t5383, x5384))
  let t5376 = @ssreflect.thm_tac(fn(x5374 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5375 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5372 : @kernel.Thm, x5373 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5372, x5373))(x5374, x5375)
    }
  })
  let t5378 = @ssreflect.repeat_tactic(0L, 10L, (x5377 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t5376, x5377))
  let t5369 = @ssreflect.thm_tac(fn(x5367 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5368 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5365 : @kernel.Thm, x5366 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5365, x5366))(x5367, x5368)
    }
  })
  let t5371 = @ssreflect.repeat_tactic(0L, 10L, (x5370 : @tactics.Goal) => @ssreflect.use_arg_then2(("half_double", @list.List([thm_store.get("half_double")])), t5369, x5370))
  let t5363 = @ssreflect.thm_tac(fn(x5361 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5362 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5359 : @kernel.Thm, x5360 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5359, x5360))(x5361, x5362)
    }
  })
  let t5401 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.simp_tac, @ssreflect.repeat_tactic(0L, 10L, (x5364 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t5363, x5364))), t5371), t5378), t5385), t5392), t5399), t5400)
  let t5409 = @tactics.then_tac(@ssreflect.repeat_tactic(2L, 0L, @tactics.then_tac((fn(x5356 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x5356
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("odd((_any : Num))")))
  })((x5358 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5358)), @ssreflect.case)), t5401)
  let t5353 = @ssreflect.thm_tac(fn(x5351 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5352 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5349 : @kernel.Thm, x5350 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5349, x5350))(x5351, x5352)
    }
  })
  let t5346 = @ssreflect.thm_tac(fn(x5344 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5345 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5342 : @kernel.Thm, x5343 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5342, x5343))(x5344, x5345)
    }
  })
  let t5334 = @list.List([@term_syntax.parse_term("(m : _)")])
  let t5339 = @ssreflect.thm_tac(fn(x5337 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5338 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5335 : @kernel.Thm, x5336 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([1L]), t5334, x5335, x5336))(x5337, x5338)
    }
  })
  let t5332 = @ssreflect.thm_tac(fn(x5330 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5331 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5328 : @kernel.Thm, x5329 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5328, x5329))(x5330, x5331)
    }
  })
  let t5320 = @list.List([@term_syntax.parse_term("(n : _)")])
  let t5325 = @ssreflect.thm_tac(fn(x5323 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5324 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5321 : @kernel.Thm, x5322 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([1L]), t5320, x5321, x5322))(x5323, x5324)
    }
  })
  let t5410 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5327 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd_double_half", @list.List([thm_store.get("odd_double_half")])), (x5326 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5325, x5326), x5327), (x5333 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnCA", @list.List([thm_store.get("addnCA")])), t5332, x5333)), (x5341 : @tactics.Goal) => @ssreflect.use_arg_then2(("odd_double_half", @list.List([thm_store.get("odd_double_half")])), (x5340 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5339, x5340), x5341)), (x5348 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x5347 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5346, x5347), x5348)), (x5355 : @tactics.Goal) => @ssreflect.use_arg_then2(("double_add", @list.List([thm_store.get("double_add")])), (x5354 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5353, x5354), x5355)), t5409, t5408])
  thm_store.set("half_add", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("half((m : Num) + (n : Num)) == (if odd(m) && odd(n) { 1 } else { 0 }) + (half(m) + half(n))"), t5410))
}

///|
/// half_leq
fn step_271() -> Unit raise {
  let t5445 = @ssreflect.thm_tac(fn(x5443 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5444 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5441 : @kernel.Thm, x5442 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5441, x5442))(x5443, x5444)
    }
  })
  let t5439 = @ssreflect.thm_tac(fn(x5437 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5438 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5435 : @kernel.Thm, x5436 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5435, x5436))(x5437, x5438)
    }
  })
  let t5433 = @ssreflect.thm_tac(fn(x5431 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5432 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5429 : @kernel.Thm, x5430 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5429, x5430))(x5431, x5432)
    }
  })
  let t5447 = @tactics.then_tac(@tactics.then_tac((x5434 : @tactics.Goal) => @ssreflect.use_arg_then2(("half_add", @list.List([thm_store.get("half_add")])), t5433, x5434), (x5440 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), t5439, x5440)), (x5446 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_addl", @list.List([thm_store.get("leq_addl")])), t5445, x5446))
  let t5426 = @ssreflect.thm_tac(fn(x5424 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5425 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5422 : @kernel.Thm, x5423 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5422, x5423))(x5424, x5425)
    }
  })
  let t5428 = @ssreflect.conv_thm_tac((x5419 : @tactics.ThmTactic) => @tactics.disch_then(x5419), (x5427 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5426, x5427))
  let t5448 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x5411 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x5411
    let t5417 = @ssreflect.thm_tac((x5416 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x5413 : @kernel.Thm) => @tactics.mp_tac(x5413), x5416))
    (x5418 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), t5417, x5418)
  }), @tactics.beta_tac), t5428), t5447), @ssreflect.done_tac)])
  thm_store.set("half_leq", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) <= (n : Num) → half(m) <= half(n)"), t5448))
}

///|
/// half_gt0
fn step_272() -> Unit raise {
  let t5476 = @ssreflect.thm_tac(fn(x5474 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5475 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5472 : @kernel.Thm, x5473 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5472, x5473))(x5474, x5475)
    }
  })
  let t5478 = @ssreflect.repeat_tactic(0L, 10L, (x5477 : @tactics.Goal) => @ssreflect.use_arg_then2(("half0", @list.List([thm_store.get("half0")])), t5476, x5477))
  let t5469 = @ssreflect.thm_tac(fn(x5467 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5468 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5465 : @kernel.Thm, x5466 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5465, x5466))(x5467, x5468)
    }
  })
  let t5471 = @ssreflect.repeat_tactic(0L, 10L, (x5470 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalf0", @list.List([thm_store.get("uphalf0")])), t5469, x5470))
  let t5462 = @ssreflect.thm_tac(fn(x5460 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5461 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5458 : @kernel.Thm, x5459 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5458, x5459))(x5460, x5461)
    }
  })
  let t5464 = @ssreflect.repeat_tactic(0L, 10L, (x5463 : @tactics.Goal) => @ssreflect.use_arg_then2(("uphalfS", @list.List([thm_store.get("uphalfS")])), t5462, x5463))
  let t5456 = @ssreflect.thm_tac(fn(x5454 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5455 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5452 : @kernel.Thm, x5453 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5452, x5453))(x5454, x5455)
    }
  })
  let t5479 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(0L, 10L, (x5457 : @tactics.Goal) => @ssreflect.use_arg_then2(("halfS", @list.List([thm_store.get("halfS")])), t5456, x5457)), t5464), t5471), t5478)
  let t5451 = @list.List([@tactics.all_tac, @tactics.then_tac(@ssreflect.case, @tactics.all_tac)])
  let t5480 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x5450 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x5449 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5449), x5450), @ssreflect.clear_assumption("n")), @ssreflect.case), t5451), t5479), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("half_gt0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(0 < half((n : Num))) == (1 < n)"), t5480))
}

///|
/// mulnn
fn step_273() -> Unit raise {
  let t5504 = @ssreflect.thm_tac(fn(x5502 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5503 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5500 : @kernel.Thm, x5501 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5500, x5501))(x5502, x5503)
    }
  })
  let t5498 = @ssreflect.thm_tac(fn(x5496 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5497 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5494 : @kernel.Thm, x5495 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5494, x5495))(x5496, x5497)
    }
  })
  let t5491 = @ssreflect.thm_tac(fn(x5489 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5490 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5487 : @kernel.Thm, x5488 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5487, x5488))(x5489, x5490)
    }
  })
  let t5493 = @ssreflect.repeat_tactic(1L, 9L, (x5492 : @tactics.Goal) => @ssreflect.use_arg_then2(("expnS", @list.List([thm_store.get("expnS")])), t5491, x5492))
  let t5506 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x5481 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x5481
    arg_tac(@ssreflect.ArgType::Arg_theorem(@int.arith_rule(@term_syntax.parse_term("2 == SUC(SUC(0))"))))
  })(@ssreflect.thm_tac(fn(x5485 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5486 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5483 : @kernel.Thm, x5484 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5483, x5484))(x5485, x5486)
    }
  })), t5493), (x5499 : @tactics.Goal) => @ssreflect.use_arg_then2(("expn0", @list.List([thm_store.get("expn0")])), t5498, x5499)), (x5505 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln1", @list.List([thm_store.get("muln1")])), t5504, x5505)), @ssreflect.done_tac)])
  thm_store.set("mulnn", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("(m : Num) * m == EXP(m, 2)"), t5506))
}

///|
/// sqrn_add
fn step_274() -> Unit raise {
  let t5577 = @ssreflect.thm_tac(fn(x5575 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5576 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5573 : @kernel.Thm, x5574 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5573, x5574))(x5575, x5576)
    }
  })
  let t5571 = @ssreflect.thm_tac(fn(x5569 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5570 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5567 : @kernel.Thm, x5568 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5567, x5568))(x5569, x5570)
    }
  })
  let t5565 = @ssreflect.thm_tac(fn(x5563 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5564 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5561 : @kernel.Thm, x5562 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5561, x5562))(x5563, x5564)
    }
  })
  let t5559 = @ssreflect.thm_tac(fn(x5557 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5558 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5555 : @kernel.Thm, x5556 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5555, x5556))(x5557, x5558)
    }
  })
  let t5579 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5560 : @tactics.Goal) => @ssreflect.use_arg_then2(("EQ_ADD_LCANCEL", @list.List([@arith.thm("EQ_ADD_LCANCEL")])), t5559, x5560), (x5566 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), t5565, x5566)), (x5572 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnn", @list.List([thm_store.get("addnn")])), t5571, x5572)), (x5578 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t5577, x5578)), @ssreflect.done_tac)
  let t5551 = @ssreflect.thm_tac(fn(x5549 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5550 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5547 : @kernel.Thm, x5548 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5547, x5548))(x5549, x5550)
    }
  })
  let t5554 = @ssreflect.repeat_tactic(1L, 9L, (x5553 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x5552 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5551, x5552), x5553))
  let t5546 = (fn(x5533 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x5533
    (x5541 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), fn(x5535 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x5535
      (x5540 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x5537 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x5537
        (x5539 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x5539)
      }, x5540)
    }, x5541)
  })(@ssreflect.thm_tac(fn(x5544 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5545 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5542 : @kernel.Thm, x5543 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5542, x5543))(x5544, x5545)
    }
  }))
  let t5530 = @ssreflect.thm_tac(fn(x5528 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5529 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5526 : @kernel.Thm, x5527 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5526, x5527))(x5528, x5529)
    }
  })
  let t5532 = @ssreflect.repeat_tactic(1L, 9L, (x5531 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_addl", @list.List([thm_store.get("muln_addl")])), t5530, x5531))
  let t5524 = @ssreflect.thm_tac(fn(x5522 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5523 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5520 : @kernel.Thm, x5521 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5520, x5521))(x5522, x5523)
    }
  })
  let t5518 = @ssreflect.thm_tac(fn(x5516 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5517 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5514 : @kernel.Thm, x5515 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5514, x5515))(x5516, x5517)
    }
  })
  let t5511 = @ssreflect.thm_tac(fn(x5509 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5510 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5507 : @kernel.Thm, x5508 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5507, x5508))(x5509, x5510)
    }
  })
  let t5580 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x5513 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnn", @list.List([thm_store.get("mulnn")])), (x5512 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5511, x5512), x5513)), (x5519 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul2n", @list.List([thm_store.get("mul2n")])), t5518, x5519)), (x5525 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_addr", @list.List([thm_store.get("muln_addr")])), t5524, x5525)), t5532), t5546), t5554), t5579])
  thm_store.set("sqrn_add", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("EXP((m : Num) + (n : Num), 2) == EXP(m, 2) + EXP(n, 2) + 2 * (m * n)"), t5580))
}

///|
/// sqrn_sub
fn step_275() -> Unit raise {
  let t5668 = @ssreflect.thm_tac(fn(x5666 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5667 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5664 : @kernel.Thm, x5665 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5664, x5665))(x5666, x5667)
    }
  })
  let t5662 = @ssreflect.thm_tac(fn(x5660 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5661 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5658 : @kernel.Thm, x5659 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5658, x5659))(x5660, x5661)
    }
  })
  let t5655 = @ssreflect.thm_tac(fn(x5653 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5654 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5651 : @kernel.Thm, x5652 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5651, x5652))(x5653, x5654)
    }
  })
  let t5643 = @list.List([@term_syntax.parse_term("EXP((n : Num), 2)")])
  let t5648 = @ssreflect.thm_tac(fn(x5646 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5647 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5644 : @kernel.Thm, x5645 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t5643, x5644, x5645))(x5646, x5647)
    }
  })
  let t5640 = @ssreflect.thm_tac(fn(x5638 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5639 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5636 : @kernel.Thm, x5637 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5636, x5637))(x5638, x5639)
    }
  })
  let t5633 = @ssreflect.thm_tac(fn(x5631 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5632 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5629 : @kernel.Thm, x5630 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5629, x5630))(x5631, x5632)
    }
  })
  let t5627 = @ssreflect.thm_tac(fn(x5625 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5626 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5623 : @kernel.Thm, x5624 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5623, x5624))(x5625, x5626)
    }
  })
  let t5620 = @ssreflect.thm_tac(fn(x5618 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5619 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5616 : @kernel.Thm, x5617 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5616, x5617))(x5618, x5619)
    }
  })
  let t5670 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(2L, 0L, (x5622 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x5621 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5620, x5621), x5622)), (x5628 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnn", @list.List([thm_store.get("addnn")])), t5627, x5628)), (x5635 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul2n", @list.List([thm_store.get("mul2n")])), (x5634 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5633, x5634), x5635)), (x5642 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_addr", @list.List([thm_store.get("muln_addr")])), (x5641 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5640, x5641), x5642)), (x5650 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnn", @list.List([thm_store.get("mulnn")])), (x5649 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5648, x5649), x5650)), (x5657 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_addl", @list.List([thm_store.get("muln_addl")])), (x5656 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5655, x5656), x5657)), (x5663 : @tactics.Goal) => @ssreflect.use_arg_then2(("def_m", @list.List([])), t5662, x5663)), (x5669 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnK", @list.List([thm_store.get("addnK")])), t5668, x5669)), @ssreflect.done_tac)
  let t5614 = @ssreflect.thm_tac(fn(x5612 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5613 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5610 : @kernel.Thm, x5611 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5610, x5611))(x5612, x5613)
    }
  })
  let t5607 = @ssreflect.thm_tac(fn(x5605 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5606 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5603 : @kernel.Thm, x5604 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5603, x5604))(x5605, x5606)
    }
  })
  let t5601 = @ssreflect.thm_tac(fn(x5599 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5600 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5597 : @kernel.Thm, x5598 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5597, x5598))(x5599, x5600)
    }
  })
  let t5594 = @ssreflect.thm_tac(fn(x5592 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5593 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5590 : @kernel.Thm, x5591 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([2L]), @list.List([]), x5590, x5591))(x5592, x5593)
    }
  })
  let t5671 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5596 : @tactics.Goal) => @ssreflect.use_arg_then2(("def_m", @list.List([])), (x5595 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5594, x5595), x5596), (x5602 : @tactics.Goal) => @ssreflect.use_arg_then2(("sqrn_add", @list.List([thm_store.get("sqrn_add")])), t5601, x5602)), (x5609 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x5608 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5607, x5608), x5609)), (x5615 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnAC", @list.List([thm_store.get("addnAC")])), t5614, x5615))
  let t5589 = @ssreflect.move_(@list.List(["def_m"]))
  let t5672 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x5581 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x5581
    let t5587 = @ssreflect.thm_tac((x5586 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x5583 : @kernel.Thm) => @tactics.mp_tac(x5583), x5586))
    (x5588 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), t5587, x5588)
  }), @tactics.beta_tac), t5589), t5671, t5670])
  thm_store.set("sqrn_sub", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(n : Num) <= (m : Num) → EXP(m - n, 2) == EXP(m, 2) + EXP(n, 2) - 2 * (m * n)"), t5672))
}

///|
/// sqrn_add_sub
fn step_276() -> Unit raise {
  let t5723 = @ssreflect.thm_tac(fn(x5721 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5722 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5719 : @kernel.Thm, x5720 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5719, x5720))(x5721, x5722)
    }
  })
  let t5717 = @ssreflect.thm_tac(fn(x5715 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5716 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5713 : @kernel.Thm, x5714 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5713, x5714))(x5715, x5716)
    }
  })
  let t5711 = @ssreflect.thm_tac(fn(x5709 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5710 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5707 : @kernel.Thm, x5708 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5707, x5708))(x5709, x5710)
    }
  })
  let t5725 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5712 : @tactics.Goal) => @ssreflect.use_arg_then2(("sqrn_add", @list.List([thm_store.get("sqrn_add")])), t5711, x5712), (x5718 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnK", @list.List([thm_store.get("addnK")])), t5717, x5718)), (x5724 : @tactics.Goal) => @ssreflect.use_arg_then2(("sqrn_sub", @list.List([thm_store.get("sqrn_sub")])), t5723, x5724)), @ssreflect.done_tac)
  let t5703 = @ssreflect.thm_tac(fn(x5701 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5702 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5699 : @kernel.Thm, x5700 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5699, x5700))(x5701, x5702)
    }
  })
  let t5696 = @ssreflect.thm_tac(fn(x5694 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5695 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5692 : @kernel.Thm, x5693 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5692, x5693))(x5694, x5695)
    }
  })
  let t5690 = @ssreflect.thm_tac(fn(x5688 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5689 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5686 : @kernel.Thm, x5687 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5686, x5687))(x5688, x5689)
    }
  })
  let t5683 = @ssreflect.thm_tac(fn(x5681 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5682 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5679 : @kernel.Thm, x5680 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5679, x5680))(x5681, x5682)
    }
  })
  let t5706 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x5673 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x5673
    arg_tac(@ssreflect.ArgType::Arg_theorem(@int.arith_rule(@term_syntax.parse_term("4 == 2 * 2"))))
  })(@ssreflect.thm_tac(fn(x5677 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5678 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5675 : @kernel.Thm, x5676 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5675, x5676))(x5677, x5678)
    }
  })), (x5685 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnA", @list.List([thm_store.get("mulnA")])), (x5684 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5683, x5684), x5685)), (x5691 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul2n", @list.List([thm_store.get("mul2n")])), t5690, x5691)), (x5698 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnn", @list.List([thm_store.get("addnn")])), (x5697 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5696, x5697), x5698)), (x5705 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_sub", @list.List([thm_store.get("subn_sub")])), (x5704 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5703, x5704), x5705))
  let t5726 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_nm"]))), t5706), t5725])
  thm_store.set("sqrn_add_sub", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(n : Num) <= (m : Num) → EXP(m + n, 2) - 4 * (m * n) == EXP(m - n, 2)"), t5726))
}

///|
/// subn_sqr
fn step_277() -> Unit raise {
  let t5770 = @ssreflect.thm_tac(fn(x5768 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5769 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5766 : @kernel.Thm, x5767 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5766, x5767))(x5768, x5769)
    }
  })
  let t5772 = @ssreflect.repeat_tactic(1L, 9L, (x5771 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnn", @list.List([thm_store.get("mulnn")])), t5770, x5771))
  let t5764 = @ssreflect.thm_tac(fn(x5762 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5763 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5760 : @kernel.Thm, x5761 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5760, x5761))(x5762, x5763)
    }
  })
  let t5759 = (fn(x5746 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x5746
    (x5754 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), fn(x5748 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x5748
      (x5753 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x5750 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x5750
        (x5752 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x5752)
      }, x5753)
    }, x5754)
  })(@ssreflect.thm_tac(fn(x5757 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5758 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5755 : @kernel.Thm, x5756 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5755, x5756))(x5757, x5758)
    }
  }))
  let t5744 = @ssreflect.thm_tac(fn(x5742 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5743 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5740 : @kernel.Thm, x5741 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5740, x5741))(x5742, x5743)
    }
  })
  let t5737 = @ssreflect.thm_tac(fn(x5735 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5736 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5733 : @kernel.Thm, x5734 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5733, x5734))(x5735, x5736)
    }
  })
  let t5739 = @ssreflect.repeat_tactic(1L, 9L, (x5738 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_addr", @list.List([thm_store.get("muln_addr")])), t5737, x5738))
  let t5731 = @ssreflect.thm_tac(fn(x5729 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5730 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5727 : @kernel.Thm, x5728 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5727, x5728))(x5729, x5730)
    }
  })
  let t5773 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5732 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_subl", @list.List([thm_store.get("muln_subl")])), t5731, x5732), t5739), (x5745 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t5744, x5745)), t5759), (x5765 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2l", @list.List([thm_store.get("subn_add2l")])), t5764, x5765)), t5772), @ssreflect.done_tac)])
  thm_store.set("subn_sqr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("EXP((m : Num), 2) - EXP((n : Num), 2) == (m - n) * (m + n)"), t5773))
}

///|
/// ltn_sqr
fn step_278() -> Unit raise {
  let t5780 = @tactics.try_tac(@ssreflect.done_tac)
  let t5778 = @ssreflect.thm_tac(fn(x5776 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5777 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5774 : @kernel.Thm, x5775 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5774, x5775))(x5776, x5777)
    }
  })
  let t5781 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5779 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_exp2r", @list.List([thm_store.get("ltn_exp2r")])), t5778, x5779), t5780), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("ltn_sqr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(EXP((m : Num), 2) < EXP((n : Num), 2)) == (m < n)"), t5781))
}

///|
/// leq_sqr
fn step_279() -> Unit raise {
  let t5788 = @tactics.try_tac(@ssreflect.done_tac)
  let t5786 = @ssreflect.thm_tac(fn(x5784 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5785 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5782 : @kernel.Thm, x5783 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5782, x5783))(x5784, x5785)
    }
  })
  let t5789 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5787 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_exp2r", @list.List([thm_store.get("leq_exp2r")])), t5786, x5787), t5788), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("leq_sqr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(EXP((m : Num), 2) <= EXP((n : Num), 2)) == (m <= n)"), t5789))
}

///|
/// sqrn_gt0
fn step_280() -> Unit raise {
  let t5815 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.conv_thm_tac((x5808 : @tactics.ThmTactic) => @tactics.disch_then(x5808), @ssreflect.thm_tac(fn(x5813 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5814 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5811 : @kernel.Thm, x5812 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5811, x5812))(x5813, x5814)
    }
  }))), @ssreflect.done_tac)
  let t5807 = @tactics.then_tac(@ssreflect.arith_tac, @ssreflect.done_tac)
  let t5805 = @ssreflect.thm_tac(fn(x5803 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5804 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5801 : @kernel.Thm, x5802 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5801, x5802))(x5803, x5804)
    }
  })
  let t5816 = @list.List([@ssreflect.thenl_first(@tactics.then_tac(@tactics.then_tac((fn(x5790 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x5790
    (x5799 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_sqr", @list.List([thm_store.get("ltn_sqr")])), fn(x5792 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg = x5792
      (fn(x5794 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_1 = x5794
        arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("0")))
      })(fn(x5796 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x5796
        (x5798 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x5798)
      })
    }, x5799)
  })((x5800 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5800)), @tactics.beta_tac), (x5806 : @tactics.Goal) => @ssreflect.use_arg_then2(("exp0n", @list.List([thm_store.get("exp0n")])), t5805, x5806)))(t5807), t5815])
  thm_store.set("sqrn_gt0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("(0 < EXP((n : Num), 2)) == (0 < n)"), t5816))
}

///|
/// eqn_sqr
fn step_281() -> Unit raise {
  let t5823 = @tactics.try_tac(@ssreflect.done_tac)
  let t5821 = @ssreflect.thm_tac(fn(x5819 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5820 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5817 : @kernel.Thm, x5818 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5817, x5818))(x5819, x5820)
    }
  })
  let t5824 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5822 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_exp2r", @list.List([thm_store.get("eqn_exp2r")])), t5821, x5822), t5823), @ssreflect.arith_tac), @ssreflect.done_tac)])
  thm_store.set("eqn_sqr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(EXP((m : Num), 2) == EXP((n : Num), 2)) == (m == n)"), t5824))
}

///|
/// sqrn_inj
fn step_282() -> Unit raise {
  let t5850 = @tactics.then_tac((fn(x5837 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_2 = x5837
    (x5845 : @tactics.Goal) => @ssreflect.use_arg_then2(("inj", @list.List([])), fn(x5839 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x5839
      (x5844 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq", @list.List([])), fn(x5841 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x5841
        (x5843 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_1, snd_arg_1, x5843)
      }, x5844)
    }, x5845)
  })(@ssreflect.thm_tac(fn(x5848 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5849 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5846 : @kernel.Thm, x5847 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5846, x5847))(x5848, x5849)
    }
  })), @ssreflect.done_tac)
  let t5836 = @ssreflect.move_(@list.List(["inj"]))
  let t5851 = @tactics.then_tac(@tactics.then_tac((fn(x5825 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x5825
    (x5834 : @tactics.Goal) => @ssreflect.use_arg_then2(("expIn", @list.List([thm_store.get("expIn")])), fn(x5827 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg = x5827
      (fn(x5829 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_1 = x5829
        arg_tac_1(@ssreflect.ArgType::Arg_theorem(@int.arith_rule(@term_syntax.parse_term("0 < 2"))))
      })(fn(x5831 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x5831
        (x5833 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x5833)
      })
    }, x5834)
  })((x5835 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5835)), @tactics.beta_tac), t5836)
  let t5852 = @list.List([@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["eq"]))), t5851, t5850])
  thm_store.set("sqrn_inj", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("EXP((m : Num), 2) == EXP((n : Num), 2) → m == n"), t5852))
}

///|
/// leqif
fn step_283() -> Unit raise {
  thm_store.set("leqif", @pair.new_definition(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ c : Bool, (leqif : (Num, Num, Bool) -> Bool)(m, n, c) == (m <= n && (m == n) == c)")))
}

///|
/// leqifP
fn step_284() -> Unit raise {
  let t5874 = @ssreflect.thm_tac(fn(x5872 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5873 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5870 : @kernel.Thm, x5871 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5870, x5871))(x5872, x5873)
    }
  })
  let t5876 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5869 : @tactics.Goal) => @ssreflect.use_arg_then2(("c", @list.List([])), (x5868 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5868), x5869), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac), (x5875 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t5874, x5875)), @ssreflect.done_tac)
  let t5867 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5866 : @tactics.Goal) => @ssreflect.use_arg_then2(("c", @list.List([])), (x5865 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5865), x5866), @ssreflect.clear_assumption("c")), @ssreflect.case), @ssreflect.simp_tac), @ssreflect.done_tac)
  let t5863 = @ssreflect.thm_tac(fn(x5861 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5862 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5859 : @kernel.Thm, x5860 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5859, x5860))(x5861, x5862)
    }
  })
  let t5857 = @ssreflect.thm_tac(fn(x5855 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5856 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5853 : @kernel.Thm, x5854 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5853, x5854))(x5855, x5856)
    }
  })
  let t5877 = @list.List([@ssreflect.thenl_first(@tactics.then_tac(@tactics.then_tac((x5858 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_neqAle", @list.List([thm_store.get("ltn_neqAle")])), t5857, x5858), (x5864 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t5863, x5864)), @ssreflect.split_tac))(t5867), t5876])
  thm_store.set("leqifP", @sections.section_proof(@list.List(["m", "n", "c"]), @term_syntax.parse_term("leqif((m : Num), (n : Num), (c : Bool)) == (if c { m == n } else { m < n })"), t5877))
}

///|
/// leqif_imp_le
fn step_285() -> Unit raise {
  let t5882 = @ssreflect.thm_tac(fn(x5880 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5881 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5878 : @kernel.Thm, x5879 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5878, x5879))(x5880, x5881)
    }
  })
  let t5884 = @list.List([@tactics.then_tac(@tactics.then_tac((x5883 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t5882, x5883), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("leqif_imp_le", @sections.section_proof(@list.List(["m", "n", "c"]), @term_syntax.parse_term("leqif((m : Num), (n : Num), (c : Bool)) → m <= n"), t5884))
}

///|
/// leqif_imp_eq
fn step_286() -> Unit raise {
  let t5889 = @ssreflect.thm_tac(fn(x5887 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5888 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5885 : @kernel.Thm, x5886 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5885, x5886))(x5887, x5888)
    }
  })
  let t5891 = @list.List([@tactics.then_tac(@tactics.then_tac((x5890 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t5889, x5890), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("leqif_imp_eq", @sections.section_proof(@list.List(["m", "n", "c"]), @term_syntax.parse_term("leqif((m : Num), (n : Num), (c : Bool)) → (m == n) == c"), t5891))
}

///|
/// leqif_refl
fn step_287() -> Unit raise {
  let t5902 = @ssreflect.thm_tac(fn(x5900 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5901 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5898 : @kernel.Thm, x5899 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5898, x5899))(x5900, x5901)
    }
  })
  let t5896 = @ssreflect.thm_tac(fn(x5894 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5895 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5892 : @kernel.Thm, x5893 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5892, x5893))(x5894, x5895)
    }
  })
  let t5904 = @list.List([@tactics.then_tac(@tactics.then_tac((x5897 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t5896, x5897), (x5903 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t5902, x5903)), @ssreflect.done_tac)])
  thm_store.set("leqif_refl", @sections.section_proof(@list.List(["m", "c"]), @term_syntax.parse_term("leqif((m : Num), m, (c : Bool)) == c"), t5904))
}

///|
/// leqif_trans
fn step_288() -> Unit raise {
  let t5947 = @tactics.then_tac(@tactics.then_tac((x5946 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), (x5945 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5945), x5946), @ssreflect.clear_assumption("ltnW")), @ssreflect.exact_tac)
  let t5943 = @ssreflect.thm_tac(fn(x5941 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5942 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5939 : @kernel.Thm, x5940 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5939, x5940))(x5941, x5942)
    }
  })
  let t5937 = @tactics.disch_then(fn(x5935 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5936 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x5935, x5936)
    }
  })
  let t5938 = @tactics.then_tac(@tactics.then_tac((x5934 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_trans", @list.List([thm_store.get("leq_trans")])), (x5933 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5933), x5934), @ssreflect.clear_assumption("leq_trans")), t5937)
  let t5931 = @ssreflect.thm_tac(fn(x5929 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5930 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5927 : @kernel.Thm, x5928 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5927, x5928))(x5929, x5930)
    }
  })
  let t5948 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x5932 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltE", @list.List([thm_store.get("ltE")])), t5931, x5932)), t5938), (x5944 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqSS", @list.List([thm_store.get("leqSS")])), t5943, x5944)), t5947), @ssreflect.done_tac)
  let t5924 = @ssreflect.thm_tac(fn(x5922 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5923 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5920 : @kernel.Thm, x5921 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5920, x5921))(x5922, x5923)
    }
  })
  let t5926 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.conv_thm_tac((x5917 : @tactics.ThmTactic) => @tactics.disch_then(x5917), (x5925 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t5924, x5925))), @ssreflect.done_tac)
  let t5915 = @ssreflect.move_(@list.List(["lt12"]))
  let t5916 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5914 : @tactics.Goal) => @ssreflect.use_arg_then2(("c2", @list.List([])), (x5913 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5913), x5914), @ssreflect.clear_assumption("c2")), @ssreflect.case), @ssreflect.simp_tac), t5915)
  let t5949 = @ssreflect.thenl_first(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x5912 : @tactics.Goal) => @ssreflect.use_arg_then2(("c1", @list.List([])), (x5911 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x5911), x5912), @ssreflect.clear_assumption("c1")), @ssreflect.case), t5916))(t5926)
  let t5909 = @ssreflect.thm_tac(fn(x5907 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5908 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5905 : @kernel.Thm, x5906 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5905, x5906))(x5907, x5908)
    }
  })
  let t5950 = @list.List([@ssreflect.repeat_tactic(1L, 9L, (x5910 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t5909, x5910)), t5949, t5948])
  thm_store.set("leqif_trans", @sections.section_proof(@list.List(["m1", "m2", "m3", "c1", "c2"]), @term_syntax.parse_term("leqif((m1 : Num), (m2 : Num), (c1 : Bool)) → leqif(m2, (m3 : Num), (c2 : Bool)) → leqif(m1, m3, c1 && c2)"), t5950))
}

///|
/// monotone_leqif
fn step_289() -> Unit raise {
  let t5978 = @ssreflect.thm_tac(fn(x5976 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5977 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5974 : @kernel.Thm, x5975 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5974, x5975))(x5976, x5977)
    }
  })
  let t5980 = @ssreflect.repeat_tactic(1L, 9L, (x5979 : @tactics.Goal) => @ssreflect.use_arg_then2(("f_mono", @list.List([])), t5978, x5979))
  let t5971 = @ssreflect.thm_tac(fn(x5969 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5970 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5967 : @kernel.Thm, x5968 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5967, x5968))(x5969, x5970)
    }
  })
  let t5973 = @ssreflect.repeat_tactic(1L, 9L, (x5972 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t5971, x5972))
  let t5964 = @ssreflect.thm_tac(fn(x5962 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5963 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5960 : @kernel.Thm, x5961 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5960, x5961))(x5962, x5963)
    }
  })
  let t5966 = @ssreflect.repeat_tactic(1L, 9L, (x5965 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t5964, x5965))
  let t5958 = @ssreflect.thm_tac(fn(x5956 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5957 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5954 : @kernel.Thm, x5955 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5954, x5955))(x5956, x5957)
    }
  })
  let t5981 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x5959 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t5958, x5959)), t5966), t5973), t5980), @ssreflect.done_tac)
  let t5953 = @ssreflect.move_(@list.List(["c"]))
  let t5952 = @ssreflect.move_(@list.List(["n"]))
  let t5951 = @ssreflect.move_(@list.List(["m"]))
  let t5982 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["f_mono"]))), t5951), t5952), t5953), t5981])
  thm_store.set("monotone_leqif", @sections.section_proof(@list.List(["f"]), @term_syntax.parse_term("(∀ m : Num, ∀ n : Num, ((f : (Num) -> Num)(m) <= f(n)) == (m <= n)) → (∀ m : Num, ∀ n : Num, ∀ c : Bool, leqif(f(m), f(n), c) == leqif(m, n, c))"), t5982))
}

///|
/// leqif_geq
fn step_290() -> Unit raise {
  let t6000 = @ssreflect.thm_tac(fn(x5998 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5999 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5996 : @kernel.Thm, x5997 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5996, x5997))(x5998, x5999)
    }
  })
  let t6002 = @tactics.then_tac((x6001 : @tactics.Goal) => @ssreflect.use_arg_then2(("lemn", @list.List([])), t6000, x6001), @ssreflect.done_tac)
  let t5994 = @ssreflect.thm_tac(fn(x5992 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5993 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5990 : @kernel.Thm, x5991 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5990, x5991))(x5992, x5993)
    }
  })
  let t5989 = @tactics.then_tac(@ssreflect.split_tac, @tactics.try_tac(@ssreflect.done_tac))
  let t5987 = @ssreflect.thm_tac(fn(x5985 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x5986 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x5983 : @kernel.Thm, x5984 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x5983, x5984))(x5985, x5986)
    }
  })
  let t6003 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["lemn"]))), (x5988 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t5987, x5988)), t5989), (x5995 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t5994, x5995)), t6002])
  thm_store.set("leqif_geq", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) <= (n : Num) → leqif(m, n, n <= m)"), t6003))
}

///|
/// leqif_eq
fn step_291() -> Unit raise {
  let t6008 = @ssreflect.thm_tac(fn(x6006 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6007 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6004 : @kernel.Thm, x6005 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6004, x6005))(x6006, x6007)
    }
  })
  let t6010 = @list.List([@tactics.then_tac((x6009 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t6008, x6009), @ssreflect.done_tac)])
  thm_store.set("leqif_eq", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) <= (n : Num) → leqif(m, n, m == n)"), t6010))
}

///|
/// geq_leqif
fn step_292() -> Unit raise {
  let t6028 = @ssreflect.thm_tac(fn(x6026 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6027 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6024 : @kernel.Thm, x6025 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6024, x6025))(x6026, x6027)
    }
  })
  let t6030 = @tactics.then_tac((x6029 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_ab", @list.List([])), t6028, x6029), @ssreflect.done_tac)
  let t6022 = @ssreflect.thm_tac(fn(x6020 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6021 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6018 : @kernel.Thm, x6019 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6018, x6019))(x6020, x6021)
    }
  })
  let t6017 = @tactics.then_tac(@ssreflect.case, @ssreflect.move_(@list.List(["le_ab"])))
  let t6015 = @ssreflect.thm_tac(fn(x6013 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6014 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6011 : @kernel.Thm, x6012 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6011, x6012))(x6013, x6014)
    }
  })
  let t6031 = @list.List([@tactics.then_tac(@tactics.then_tac((x6016 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t6015, x6016), t6017), (x6023 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t6022, x6023)), t6030])
  thm_store.set("geq_leqif", @sections.section_proof(@list.List(["a", "b", "C"]), @term_syntax.parse_term("leqif((a : Num), (b : Num), (C : Bool)) → (b <= a) == C"), t6031))
}

///|
/// ltn_leqif
fn step_293() -> Unit raise {
  let t6051 = (fn(x6038 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x6038
    (x6046 : @tactics.Goal) => @ssreflect.use_arg_then2(("geq_leqif", @list.List([thm_store.get("geq_leqif")])), fn(x6040 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x6040
      (x6045 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_ab", @list.List([])), fn(x6042 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x6042
        (x6044 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x6044)
      }, x6045)
    }, x6046)
  })(@ssreflect.thm_tac(fn(x6049 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6050 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6047 : @kernel.Thm, x6048 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6047, x6048))(x6049, x6050)
    }
  }))
  let t6036 = @ssreflect.thm_tac(fn(x6034 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6035 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6032 : @kernel.Thm, x6033 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6032, x6033))(x6034, x6035)
    }
  })
  let t6052 = @tactics.then_tac(@tactics.then_tac((x6037 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t6036, x6037), t6051), @ssreflect.done_tac)
  let t6053 = @list.List([@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_ab"]))), t6052])
  thm_store.set("ltn_leqif", @sections.section_proof(@list.List(["a", "b", "C"]), @term_syntax.parse_term("leqif((a : Num), (b : Num), (C : Bool)) → (a < b) == !C"), t6053))
}

///|
/// leqif_add
fn step_294() -> Unit raise {
  let t6103 = @tactics.then_tac(@tactics.then_tac((x6102 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif_trans", @list.List([thm_store.get("leqif_trans")])), (x6101 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6101), x6102), @ssreflect.clear_assumption("leqif_trans")), @ssreflect.exact_tac)
  let t6099 = @ssreflect.thm_tac(fn(x6097 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6098 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6095 : @kernel.Thm, x6096 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6095, x6096))(x6097, x6098)
    }
  })
  let t6104 = (fn(x6078 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_2 = x6078
    (x6094 : @tactics.Goal) => @ssreflect.use_arg_then2(("monotone_leqif", @list.List([thm_store.get("monotone_leqif")])), fn(x6080 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_2 = x6080
      (fn(x6082 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_3 = x6082
        (x6090 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2l", @list.List([thm_store.get("leq_add2l")])), fn(x6084 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_3 = x6084
          (x6089 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1", @list.List([])), fn(x6086 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg_2 = x6086
            (x6088 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_3, snd_arg_2, x6088)
          }, x6089)
        }, x6090)
      })(fn(x6091 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x6091
        (x6093 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_2, snd_arg_3, x6093)
      })
    }, x6094)
  })((x6100 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6099, x6100))
  let t6077 = @ssreflect.move_(@list.List(["le1"]))
  let t6075 = @ssreflect.thm_tac(fn(x6073 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6074 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6071 : @kernel.Thm, x6072 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6071, x6072))(x6073, x6074)
    }
  })
  let t6105 = @list.List([@tactics.then_tac((fn(x6054 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x6054
    (x6070 : @tactics.Goal) => @ssreflect.use_arg_then2(("monotone_leqif", @list.List([thm_store.get("monotone_leqif")])), fn(x6056 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x6056
      (fn(x6058 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_1 = x6058
        (x6066 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_add2r", @list.List([thm_store.get("leq_add2r")])), fn(x6060 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_1 = x6060
          (x6065 : @tactics.Goal) => @ssreflect.use_arg_then2(("m2", @list.List([])), fn(x6062 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg = x6062
            (x6064 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg, x6064)
          }, x6065)
        }, x6066)
      })(fn(x6067 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x6067
        (x6069 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg_1, x6069)
      })
    }, x6070)
  })((x6076 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6075, x6076)), t6077), t6104, t6103])
  thm_store.set("leqif_add", @sections.section_proof(@list.List(["m1", "n1", "c1", "m2", "n2", "c2"]), @term_syntax.parse_term("leqif((m1 : Num), (n1 : Num), (c1 : Bool)) → leqif((m2 : Num), (n2 : Num), (c2 : Bool)) → leqif(m1 + m2, n1 + n2, c1 && c2)"), t6105))
}

///|
/// leqif_mul
fn step_295() -> Unit raise {
  let t6408 = @ssreflect.thm_tac(fn(x6406 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6407 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6404 : @kernel.Thm, x6405 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6404, x6405))(x6406, x6407)
    }
  })
  let t6402 = @ssreflect.thm_tac(fn(x6400 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6401 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6398 : @kernel.Thm, x6399 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6398, x6399))(x6400, x6401)
    }
  })
  let t6396 = @ssreflect.thm_tac(fn(x6394 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6395 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6392 : @kernel.Thm, x6393 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6392, x6393))(x6394, x6395)
    }
  })
  let t6390 = @ssreflect.thm_tac(fn(x6388 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6389 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6386 : @kernel.Thm, x6387 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6386, x6387))(x6388, x6389)
    }
  })
  let t6384 = @ssreflect.thm_tac(fn(x6382 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6383 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6380 : @kernel.Thm, x6381 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6380, x6381))(x6382, x6383)
    }
  })
  let t6410 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6385 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t6384, x6385), (x6391 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t6390, x6391)), (x6397 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_gt0", @list.List([thm_store.get("muln_gt0")])), t6396, x6397)), (x6403 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1_gt0", @list.List([])), t6402, x6403)), (x6409 : @tactics.Goal) => @ssreflect.use_arg_then2(("n2_gt0", @list.List([])), t6408, x6409)), @ssreflect.done_tac)
  let t6411 = @tactics.then_tac(@tactics.then_tac((fn(x6377 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac_5 = x6377
    arg_tac_5(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(c1 : Bool) && (c2 : Bool)")))
  })((x6379 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6379)), @ssreflect.case), @ssreflect.simp_tac)
  let t6374 = @ssreflect.thm_tac(fn(x6372 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6373 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6370 : @kernel.Thm, x6371 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6370, x6371))(x6372, x6373)
    }
  })
  let t6376 = @ssreflect.repeat_tactic(1L, 9L, (x6375 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t6374, x6375))
  let t6412 = @tactics.then_tac(@tactics.then_tac((fn(x6352 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_3 = x6352
    (fn(x6354 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_4 = x6354
      (x6362 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif_trans", @list.List([thm_store.get("leqif_trans")])), fn(x6356 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg_2 = x6356
        (x6361 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq1", @list.List([])), fn(x6358 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_2 = x6358
          (x6360 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_4, fst_arg_2, snd_arg_2, x6360)
        }, x6361)
      }, x6362)
    })(fn(x6363 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_3 = x6363
      (x6368 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq2", @list.List([])), fn(x6365 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x6365
        (x6367 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_3, snd_arg_3, x6367)
      }, x6368)
    })
  })((x6369 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6369)), @tactics.beta_tac), t6376)
  let t6351 = @ssreflect.move_(@list.List(["leq2"]))
  let t6413 = @tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["leq1"]))), t6351)
  let t6348 = @ssreflect.thm_tac(fn(x6346 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6347 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6344 : @kernel.Thm, x6345 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6344, x6345))(x6346, x6347)
    }
  })
  let t6350 = @ssreflect.conv_thm_tac((x6341 : @tactics.ThmTactic) => @tactics.disch_then(x6341), (x6349 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6348, x6349))
  let t6340 = @ssreflect.clear_assumption("Mm2")
  let t6414 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6337 : @tactics.Goal) => @ssreflect.use_arg_then2(("le1", @list.List([])), (x6336 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6336), x6337), @ssreflect.clear_assumption("le1")), (x6339 : @tactics.Goal) => @ssreflect.use_arg_then2(("Mm2", @list.List([])), (x6338 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6338), x6339)), t6340), @tactics.beta_tac), t6350)
  let t6334 = @ssreflect.move_(@list.List(["Mm2"]))
  let t6335 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x6326 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th_3 = x6326
    let t6332 = @ssreflect.thm_tac((x6331 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th_3, (x6328 : @kernel.Thm) => @tactics.mp_tac(x6328), x6331))
    (x6333 : @tactics.Goal) => @ssreflect.use_arg_then2(("monotone_leqif", @list.List([thm_store.get("monotone_leqif")])), t6332, x6333)
  }), @tactics.beta_tac), t6334)
  let t6325 = @tactics.disch_then(fn(x6317 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th_2 = x6317
    let t6323 = @ssreflect.thm_tac((x6322 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th_2, (x6319 : @kernel.Thm) => @tactics.mp_tac(x6319), x6322))
    (x6324 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_pmul2r", @list.List([thm_store.get("leq_pmul2r")])), t6323, x6324)
  })
  let t6415 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6316 : @tactics.Goal) => @ssreflect.use_arg_then2(("m2_gt0", @list.List([])), (x6315 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6315), x6316), @ssreflect.clear_assumption("m2_gt0")), t6325), @tactics.beta_tac), t6335)
  let t6312 = @ssreflect.thm_tac(fn(x6310 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6311 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6308 : @kernel.Thm, x6309 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6308, x6309))(x6310, x6311)
    }
  })
  let t6314 = @ssreflect.conv_thm_tac((x6305 : @tactics.ThmTactic) => @tactics.disch_then(x6305), (x6313 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6312, x6313))
  let t6304 = @ssreflect.clear_assumption("Mn1")
  let t6416 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6301 : @tactics.Goal) => @ssreflect.use_arg_then2(("le2", @list.List([])), (x6300 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6300), x6301), @ssreflect.clear_assumption("le2")), (x6303 : @tactics.Goal) => @ssreflect.use_arg_then2(("Mn1", @list.List([])), (x6302 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6302), x6303)), t6304), @tactics.beta_tac), t6314)
  let t6298 = @ssreflect.move_(@list.List(["Mn1"]))
  let t6299 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x6290 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th_1 = x6290
    let t6296 = @ssreflect.thm_tac((x6295 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th_1, (x6292 : @kernel.Thm) => @tactics.mp_tac(x6292), x6295))
    (x6297 : @tactics.Goal) => @ssreflect.use_arg_then2(("monotone_leqif", @list.List([thm_store.get("monotone_leqif")])), t6296, x6297)
  }), @tactics.beta_tac), t6298)
  let t6417 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6281 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1_gt0", @list.List([])), (x6280 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6280), x6281), @tactics.disch_then(fn(x6282 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x6282
    let t6288 = @ssreflect.thm_tac((x6287 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x6284 : @kernel.Thm) => @tactics.mp_tac(x6284), x6287))
    (x6289 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_pmul2l", @list.List([thm_store.get("leq_pmul2l")])), t6288, x6289)
  })), @tactics.beta_tac), t6299)
  let t6278 = @ssreflect.thm_tac(fn(x6276 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6277 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6274 : @kernel.Thm, x6275 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6274, x6275))(x6276, x6277)
    }
  })
  let t6272 = @ssreflect.thm_tac(fn(x6270 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6271 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6268 : @kernel.Thm, x6269 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6268, x6269))(x6270, x6271)
    }
  })
  let t6266 = @ssreflect.thm_tac(fn(x6264 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6265 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6262 : @kernel.Thm, x6263 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6262, x6263))(x6264, x6265)
    }
  })
  let t6260 = @ssreflect.thm_tac(fn(x6258 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6259 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6256 : @kernel.Thm, x6257 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6256, x6257))(x6258, x6259)
    }
  })
  let t6254 = @ssreflect.thm_tac(fn(x6252 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6253 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6250 : @kernel.Thm, x6251 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6250, x6251))(x6252, x6253)
    }
  })
  let t6247 = @ssreflect.thm_tac(fn(x6245 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6246 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6243 : @kernel.Thm, x6244 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6243, x6244))(x6245, x6246)
    }
  })
  let t6249 = @ssreflect.repeat_tactic(1L, 9L, (x6248 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t6247, x6248))
  let t6240 = @ssreflect.thm_tac(fn(x6238 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6239 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6236 : @kernel.Thm, x6237 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6236, x6237))(x6238, x6239)
    }
  })
  let t6242 = @ssreflect.repeat_tactic(1L, 9L, (x6241 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), t6240, x6241))
  let t6234 = @ssreflect.thm_tac(fn(x6232 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6233 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6230 : @kernel.Thm, x6231 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6230, x6231))(x6232, x6233)
    }
  })
  let t6418 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6235 : @tactics.Goal) => @ssreflect.use_arg_then2(("andbC", @list.List([@ssrbool.thm("andbC")])), t6234, x6235), t6242), t6249), (x6255 : @tactics.Goal) => @ssreflect.use_arg_then2(("m2_0", @list.List([])), t6254, x6255)), (x6261 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln0", @list.List([thm_store.get("muln0")])), t6260, x6261)), (x6267 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_gt0", @list.List([thm_store.get("muln_gt0")])), t6266, x6267)), (x6273 : @tactics.Goal) => @ssreflect.use_arg_then2(("n1_gt0", @list.List([])), t6272, x6273)), (x6279 : @tactics.Goal) => @ssreflect.use_arg_then2(("n2_gt0", @list.List([])), t6278, x6279)), @ssreflect.done_tac)
  let t6225 = @ssreflect.thm_tac(fn(x6223 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6224 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6221 : @kernel.Thm, x6222 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6221, x6222))(x6223, x6224)
    }
  })
  let t6227 = @ssreflect.conv_thm_tac((x6218 : @tactics.ThmTactic) => @tactics.disch_then(x6218), (x6226 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6225, x6226))
  let t6228 = @tactics.then_tac(@ssreflect.case, @tactics.then_tac(@ssreflect.move_(@list.List(["_"])), t6227))
  let t6216 = @ssreflect.thm_tac(fn(x6214 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6215 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6212 : @kernel.Thm, x6213 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6212, x6213))(x6214, x6215)
    }
  })
  let t6229 = @tactics.then_tac(@tactics.then_tac((x6217 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t6216, x6217), @tactics.all_tac), t6228)
  let t6211 = @tactics.then_tac((x6210 : @tactics.Goal) => @ssreflect.use_arg_then2(("le2", @list.List([])), (x6209 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6209), x6210), @tactics.beta_tac)
  let t6207 = @ssreflect.thm_tac(fn(x6205 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6206 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6203 : @kernel.Thm, x6204 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6203, x6204))(x6205, x6206)
    }
  })
  let t6419 = @tactics.then_tac(@tactics.then_tac((x6208 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t6207, x6208), t6211), t6229)
  let t6201 = @ssreflect.move_(@list.List(["m2_gt0"]))
  let t6202 = @tactics.thenl(@ssreflect.case, @list.List([@ssreflect.move_(@list.List(["m2_0"])), t6201]))
  let t6420 = @tactics.then_tac(@tactics.then_tac((fn(x6191 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_2 = x6191
    (x6199 : @tactics.Goal) => @ssreflect.use_arg_then2(("posnP", @list.List([thm_store.get("posnP")])), fn(x6193 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x6193
      (x6198 : @tactics.Goal) => @ssreflect.use_arg_then2(("m2", @list.List([])), fn(x6195 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x6195
        (x6197 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_1, snd_arg_1, x6197)
      }, x6198)
    }, x6199)
  })((x6200 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6200)), @tactics.beta_tac), t6202)
  let t6189 = @ssreflect.move_(@list.List(["n2_gt0"]))
  let t6190 = @tactics.then_tac(@tactics.beta_tac, @tactics.then_tac(@ssreflect.case, @tactics.then_tac(@ssreflect.move_(@list.List(["n1_gt0"])), t6189)))
  let t6187 = @ssreflect.thm_tac(fn(x6185 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6186 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6183 : @kernel.Thm, x6184 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6183, x6184))(x6185, x6186)
    }
  })
  let t6421 = @tactics.then_tac((x6188 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_gt0", @list.List([thm_store.get("muln_gt0")])), t6187, x6188), t6190)
  let t6179 = @ssreflect.thm_tac(fn(x6177 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6178 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6175 : @kernel.Thm, x6176 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6175, x6176))(x6177, x6178)
    }
  })
  let t6181 = @ssreflect.repeat_tactic(0L, 10L, (x6180 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqnn", @list.List([thm_store.get("leqnn")])), t6179, x6180))
  let t6172 = @ssreflect.thm_tac(fn(x6170 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6171 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6168 : @kernel.Thm, x6169 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6168, x6169))(x6170, x6171)
    }
  })
  let t6174 = @ssreflect.repeat_tactic(0L, 10L, (x6173 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul0n", @list.List([thm_store.get("mul0n")])), t6172, x6173))
  let t6165 = @ssreflect.thm_tac(fn(x6163 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6164 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6161 : @kernel.Thm, x6162 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6161, x6162))(x6163, x6164)
    }
  })
  let t6167 = @ssreflect.repeat_tactic(0L, 10L, (x6166 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln0", @list.List([thm_store.get("muln0")])), t6165, x6166))
  let t6159 = @ssreflect.thm_tac(fn(x6157 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6158 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6155 : @kernel.Thm, x6156 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6155, x6156))(x6157, x6158)
    }
  })
  let t6182 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x6160 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif", @list.List([thm_store.get("leqif")])), t6159, x6160)), t6167), t6174), t6181), @ssreflect.simp_tac)
  let t6154 = @tactics.thenl(@ssreflect.case, @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m'"]))]))
  let t6152 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))])
  let t6151 = @ssreflect.clear_assumption("m1")
  let t6153 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6148 : @tactics.Goal) => @ssreflect.use_arg_then2(("m2", @list.List([])), (x6147 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6147), x6148), @ssreflect.clear_assumption("m2")), (x6150 : @tactics.Goal) => @ssreflect.use_arg_then2(("m1", @list.List([])), (x6149 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6149), x6150)), t6151), @ssreflect.case), t6152)
  let t6422 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.case, @ssreflect.conv_thm_tac((x6140 : @tactics.ThmTactic) => @tactics.disch_then(x6140), @ssreflect.thm_tac(fn(x6145 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6146 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6143 : @kernel.Thm, x6144 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6143, x6144))(x6145, x6146)
    }
  }))), t6153), t6154), t6182), @ssreflect.arith_tac)
  let t6138 = @ssreflect.thm_tac(fn(x6136 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6137 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6134 : @kernel.Thm, x6135 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6134, x6135))(x6136, x6137)
    }
  })
  let t6132 = @ssreflect.clear_assumption("n12_0")
  let t6129 = @ssreflect.clear_assumption("le1")
  let t6133 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6126 : @tactics.Goal) => @ssreflect.use_arg_then2(("le2", @list.List([])), (x6125 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6125), x6126), @ssreflect.clear_assumption("le2")), (x6128 : @tactics.Goal) => @ssreflect.use_arg_then2(("le1", @list.List([])), (x6127 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6127), x6128)), t6129), (x6131 : @tactics.Goal) => @ssreflect.use_arg_then2(("n12_0", @list.List([])), (x6130 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6130), x6131)), t6132), @tactics.beta_tac)
  let t6123 = @ssreflect.thm_tac(fn(x6121 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6122 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6119 : @kernel.Thm, x6120 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6119, x6120))(x6121, x6122)
    }
  })
  let t6423 = @tactics.then_tac(@tactics.then_tac((x6124 : @tactics.Goal) => @ssreflect.use_arg_then2(("n12_0", @list.List([])), t6123, x6124), t6133), (x6139 : @tactics.Goal) => @ssreflect.use_arg_then2(("muln_eq0", @list.List([thm_store.get("muln_eq0")])), t6138, x6139))
  let t6118 = @list.List([@ssreflect.move_(@list.List(["n12_0"])), @tactics.all_tac])
  let t6424 = @tactics.thenl(@tactics.then_tac((fn(x6107 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x6107
    (x6116 : @tactics.Goal) => @ssreflect.use_arg_then2(("posnP", @list.List([thm_store.get("posnP")])), fn(x6109 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg = x6109
      (fn(x6111 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_1 = x6111
        arg_tac_1(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(n1 : Num) * (n2 : Num)")))
      })(fn(x6113 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x6113
        (x6115 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x6115)
      })
    }, x6116)
  })((x6117 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6117)), @ssreflect.case), t6118)
  let t6106 = @ssreflect.move_(@list.List(["le2"]))
  let t6425 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le1"]))), t6106), t6424, t6423, t6422, t6421, t6420, t6419, t6418, t6417, t6416, t6415, t6414, t6413, t6412, t6411, t6410])
  thm_store.set("leqif_mul", @sections.section_proof(@list.List(["m1", "n1", "c1", "m2", "n2", "c2"]), @term_syntax.parse_term("leqif((m1 : Num), (n1 : Num), (c1 : Bool)) → leqif((m2 : Num), (n2 : Num), (c2 : Bool)) → leqif(m1 * m2, n1 * n2, n1 * n2 == 0 || c1 && c2)"), t6425))
}

///|
/// nat_Cauchy
fn step_296() -> Unit raise {
  let t6576 = @ssreflect.thm_tac(fn(x6574 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6575 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6572 : @kernel.Thm, x6573 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6572, x6573))(x6574, x6575)
    }
  })
  let t6570 = @ssreflect.thm_tac(fn(x6568 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6569 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6566 : @kernel.Thm, x6567 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6566, x6567))(x6568, x6569)
    }
  })
  let t6564 = @ssreflect.thm_tac(fn(x6562 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6563 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6560 : @kernel.Thm, x6561 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6560, x6561))(x6562, x6563)
    }
  })
  let t6558 = @ssreflect.thm_tac(fn(x6556 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6557 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6554 : @kernel.Thm, x6555 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6554, x6555))(x6556, x6557)
    }
  })
  let t6553 = @tactics.try_tac(@ssreflect.done_tac)
  let t6550 = @ssreflect.thm_tac(fn(x6548 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6549 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6546 : @kernel.Thm, x6547 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6546, x6547))(x6548, x6549)
    }
  })
  let t6543 = @ssreflect.thm_tac(fn(x6541 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6542 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6539 : @kernel.Thm, x6540 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6539, x6540))(x6541, x6542)
    }
  })
  let t6578 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6545 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_gt0", @list.List([thm_store.get("subn_gt0")])), (x6544 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6543, x6544), x6545), (x6552 : @tactics.Goal) => @ssreflect.use_arg_then2(("sqrn_sub", @list.List([thm_store.get("sqrn_sub")])), (x6551 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6550, x6551), x6552)), t6553), (x6559 : @tactics.Goal) => @ssreflect.use_arg_then2(("sqrn_gt0", @list.List([thm_store.get("sqrn_gt0")])), t6558, x6559)), (x6565 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_gt0", @list.List([thm_store.get("subn_gt0")])), t6564, x6565)), (x6571 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_neqAle", @list.List([thm_store.get("ltn_neqAle")])), t6570, x6571)), (x6577 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_sym", @list.List([thm_store.get("eq_sym")])), t6576, x6577))
  let t6579 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6538 : @tactics.Goal) => @ssreflect.use_arg_then2(("ne_mn", @list.List([])), fn(x6536 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
    let arg = x6536
    @simp.once_rewrite_tac(@list.List([@ssreflect.get_arg_thm(arg)]))
  }, x6538), @ssreflect.simp_tac), t6578), @ssreflect.done_tac)
  let t6533 = @ssreflect.thm_tac(fn(x6531 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6532 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6529 : @kernel.Thm, x6530 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6529, x6530))(x6531, x6532)
    }
  })
  let t6527 = @ssreflect.thm_tac(fn(x6525 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6526 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6523 : @kernel.Thm, x6524 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6523, x6524))(x6525, x6526)
    }
  })
  let t6521 = @ssreflect.thm_tac(fn(x6519 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6520 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6517 : @kernel.Thm, x6518 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6517, x6518))(x6519, x6520)
    }
  })
  let t6535 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6522 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnn", @list.List([thm_store.get("mulnn")])), t6521, x6522), (x6528 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnn", @list.List([thm_store.get("addnn")])), t6527, x6528)), (x6534 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul2n", @list.List([thm_store.get("mul2n")])), t6533, x6534)), @ssreflect.done_tac)
  let t6515 = @ssreflect.move_(@list.List(["ne_mn"]))
  let t6516 = @list.List([@ssreflect.conv_thm_tac((x6508 : @tactics.ThmTactic) => @tactics.disch_then(x6508), @ssreflect.thm_tac(fn(x6513 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6514 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6511 : @kernel.Thm, x6512 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6511, x6512))(x6513, x6514)
    }
  })), t6515])
  let t6580 = @ssreflect.thenl_first(@tactics.thenl(@tactics.then_tac((fn(x6497 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_4 = x6497
    (x6506 : @tactics.Goal) => @ssreflect.use_arg_then2(("EXCLUDED_MIDDLE", @list.List([@class.thm("EXCLUDED_MIDDLE")])), fn(x6499 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg_3 = x6499
      (fn(x6501 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_5 = x6501
        arg_tac_5(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m : _) == (n : _)")))
      })(fn(x6503 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x6503
        (x6505 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_4, fst_arg_3, snd_arg_3, x6505)
      })
    }, x6506)
  })((x6507 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6507)), @ssreflect.case), t6516))(t6535)
  let t6495 = @ssreflect.thm_tac(fn(x6493 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6494 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6491 : @kernel.Thm, x6492 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6491, x6492))(x6493, x6494)
    }
  })
  let t6581 = @tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_nm"])))
  let t6490 = @tactics.then_tac((fn(x6480 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_3 = x6480
    (x6488 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), fn(x6482 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_2 = x6482
      (x6487 : @tactics.Goal) => @ssreflect.use_arg_then2(("mn", @list.List([])), fn(x6484 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x6484
        (x6486 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_2, snd_arg_2, x6486)
      }, x6487)
    }, x6488)
  })((x6489 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6489)), @tactics.beta_tac)
  let t6479 = @tactics.disch_then(fn(x6477 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6478 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x6477, x6478)
    }
  })
  let t6582 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6476 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_nm", @list.List([])), (x6475 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6475), x6476), @ssreflect.clear_assumption("le_nm")), t6479), t6490), @ssreflect.done_tac)
  let t6473 = @ssreflect.move_(@list.List(["mn"]))
  let t6466 = @list.List([@term_syntax.parse_term("(m : Num) * (_1 : Num)")])
  let t6471 = @ssreflect.thm_tac(fn(x6469 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6470 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6467 : @kernel.Thm, x6468 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t6466, x6467, x6468))(x6469, x6470)
    }
  })
  let t6464 = @ssreflect.thm_tac(fn(x6462 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6463 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6460 : @kernel.Thm, x6461 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6460, x6461))(x6462, x6463)
    }
  })
  let t6458 = @ssreflect.thm_tac(fn(x6456 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6457 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6454 : @kernel.Thm, x6455 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6454, x6455))(x6456, x6457)
    }
  })
  let t6474 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6459 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_sym", @list.List([thm_store.get("eq_sym")])), t6458, x6459), (x6465 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t6464, x6465)), (x6472 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), t6471, x6472)), t6473)
  let t6453 = @tactics.try_tac(@ssreflect.done_tac)
  let t6583 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x6435 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x6435
    (fn(x6437 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_2 = x6437
      (x6445 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqP", @list.List([thm_store.get("leqP")])), fn(x6439 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x6439
        (x6444 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x6441 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x6441
          (x6443 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg, snd_arg, x6443)
        }, x6444)
      }, x6445)
    })(fn(x6446 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x6446
      (x6451 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x6448 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x6448
        (x6450 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x6450)
      }, x6451)
    })
  })((x6452 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6452)), @ssreflect.case), t6453), t6474)
  let t6428 = @term_syntax.parse_term("(n : _)")
  let t6429 = @list.List([@term_syntax.parse_term("(m : _)"), t6428])
  let t6430 = @ssreflect.move_(@list.List(["le_nm"]))
  let t6584 = @list.List([(fn(x6426 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x6426
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(n : Num) <= (m : Num)")))
  })(@ssreflect.term_tac(fn(x6433 : @kernel.Term) -> (@tactics.Tactic) {
    fn(x6434 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6431 : @kernel.Term, x6432 : @tactics.Goal) => @ssreflect.wlog_tac(t6430, t6429, x6431, x6432))(x6433, x6434)
    }
  })), t6583, t6582, t6581, (x6496 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t6495, x6496), t6580, t6579])
  thm_store.set("nat_Cauchy", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("leqif(2 * ((m : Num) * (n : Num)), EXP(m, 2) + EXP(n, 2), m == n)"), t6584))
}

///|
/// nat_AGM2
fn step_297() -> Unit raise {
  let t6704 = @ssreflect.thm_tac(fn(x6702 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6703 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6700 : @kernel.Thm, x6701 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6700, x6701))(x6702, x6703)
    }
  })
  let t6699 = (fn(x6670 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_4 = x6670
    (x6694 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif_imp_le", @list.List([thm_store.get("leqif_imp_le")])), fn(x6672 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_3 = x6672
      (fn(x6674 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_5 = x6674
        (fn(x6676 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
          let arg_tac_6 = x6676
          (x6684 : @tactics.Goal) => @ssreflect.use_arg_then2(("nat_Cauchy", @list.List([thm_store.get("nat_Cauchy")])), fn(x6678 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let fst_arg_4 = x6678
            (x6683 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x6680 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let snd_arg_3 = x6680
              (x6682 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_6, fst_arg_4, snd_arg_3, x6682)
            }, x6683)
          }, x6684)
        })(fn(x6685 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_5 = x6685
          (x6690 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x6687 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg_4 = x6687
            (x6689 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_5, fst_arg_5, snd_arg_4, x6689)
          }, x6690)
        })
      })(fn(x6691 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_5 = x6691
        (x6693 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_4, fst_arg_3, snd_arg_5, x6693)
      })
    }, x6694)
  })(@ssreflect.thm_tac(fn(x6697 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6698 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6695 : @kernel.Thm, x6696 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6695, x6696))(x6697, x6698)
    }
  }))
  let t6706 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x6641 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x6641
    (x6665 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif_imp_eq", @list.List([thm_store.get("leqif_imp_eq")])), fn(x6643 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x6643
      (fn(x6645 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_2 = x6645
        (fn(x6647 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
          let arg_tac_3 = x6647
          (x6655 : @tactics.Goal) => @ssreflect.use_arg_then2(("nat_Cauchy", @list.List([thm_store.get("nat_Cauchy")])), fn(x6649 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let fst_arg_1 = x6649
            (x6654 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x6651 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let snd_arg = x6651
              (x6653 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_1, snd_arg, x6653)
            }, x6654)
          }, x6655)
        })(fn(x6656 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_2 = x6656
          (x6661 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x6658 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg_1 = x6658
            (x6660 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_2, snd_arg_1, x6660)
          }, x6661)
        })
      })(fn(x6662 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x6662
        (x6664 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg, snd_arg_2, x6664)
      })
    }, x6665)
  })(@ssreflect.thm_tac(fn(x6668 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6669 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6666 : @kernel.Thm, x6667 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6666, x6667))(x6668, x6669)
    }
  })), t6699), @ssreflect.simp_tac), (x6705 : @tactics.Goal) => @ssreflect.use_arg_then2(("if_same", @list.List([@ssrbool.thm("if_same#v1")])), t6704, x6705)), @ssreflect.done_tac)
  let t6639 = @ssreflect.thm_tac(fn(x6637 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6638 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6635 : @kernel.Thm, x6636 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6635, x6636))(x6637, x6638)
    }
  })
  let t6633 = @ssreflect.thm_tac(fn(x6631 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6632 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6629 : @kernel.Thm, x6630 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6629, x6630))(x6631, x6632)
    }
  })
  let t6627 = @ssreflect.thm_tac(fn(x6625 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6626 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6623 : @kernel.Thm, x6624 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6623, x6624))(x6625, x6626)
    }
  })
  let t6707 = @tactics.then_tac(@tactics.then_tac((x6628 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_add2r", @list.List([thm_store.get("ltn_add2r")])), t6627, x6628), (x6634 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addr", @list.List([thm_store.get("eqn_addr")])), t6633, x6634)), (x6640 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_neqAle", @list.List([thm_store.get("ltn_neqAle")])), t6639, x6640))
  let t6621 = @ssreflect.thm_tac(fn(x6619 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6620 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6617 : @kernel.Thm, x6618 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6617, x6618))(x6619, x6620)
    }
  })
  let t6615 = @ssreflect.thm_tac(fn(x6613 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6614 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6611 : @kernel.Thm, x6612 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6611, x6612))(x6613, x6614)
    }
  })
  let t6608 = @ssreflect.thm_tac(fn(x6606 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6607 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6604 : @kernel.Thm, x6605 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6604, x6605))(x6606, x6607)
    }
  })
  let t6602 = @ssreflect.thm_tac(fn(x6600 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6601 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6598 : @kernel.Thm, x6599 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6598, x6599))(x6600, x6601)
    }
  })
  let t6595 = @ssreflect.thm_tac(fn(x6593 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6594 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6591 : @kernel.Thm, x6592 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6591, x6592))(x6593, x6594)
    }
  })
  let t6708 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x6585 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x6585
    arg_tac(@ssreflect.ArgType::Arg_theorem(@int.arith_rule(@term_syntax.parse_term("4 == 2 * 2"))))
  })(@ssreflect.thm_tac(fn(x6589 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6590 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6587 : @kernel.Thm, x6588 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6587, x6588))(x6589, x6590)
    }
  })), (x6597 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnA", @list.List([thm_store.get("mulnA")])), (x6596 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6595, x6596), x6597)), (x6603 : @tactics.Goal) => @ssreflect.use_arg_then2(("mul2n", @list.List([thm_store.get("mul2n")])), t6602, x6603)), (x6610 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnn", @list.List([thm_store.get("addnn")])), (x6609 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6608, x6609), x6610)), (x6616 : @tactics.Goal) => @ssreflect.use_arg_then2(("sqrn_add", @list.List([thm_store.get("sqrn_add")])), t6615, x6616)), (x6622 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t6621, x6622)), t6707, t6706])
  thm_store.set("nat_AGM2", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("leqif(4 * ((m : Num) * (n : Num)), EXP(m + n, 2), m == n)"), t6708))
}

///|
/// distn
fn step_298() -> Unit raise {
  thm_store.set("distn", @pair.new_definition(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, (distn : (Num, Num) -> Num)(m, n) == m - n + (n - m)")))
}

///|
/// distnC
fn step_299() -> Unit raise {
  let t6719 = @ssreflect.thm_tac(fn(x6717 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6718 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6715 : @kernel.Thm, x6716 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6715, x6716))(x6717, x6718)
    }
  })
  let t6713 = @ssreflect.thm_tac(fn(x6711 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6712 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6709 : @kernel.Thm, x6710 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6709, x6710))(x6711, x6712)
    }
  })
  let t6721 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x6714 : @tactics.Goal) => @ssreflect.use_arg_then2(("distn", @list.List([thm_store.get("distn")])), t6713, x6714)), (x6720 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t6719, x6720)), @ssreflect.done_tac)])
  thm_store.set("distnC", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("distn((m : Num), (n : Num)) == distn(n, m)"), t6721))
}

///|
/// distn_add2l
fn step_300() -> Unit raise {
  let t6732 = @ssreflect.thm_tac(fn(x6730 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6731 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6728 : @kernel.Thm, x6729 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6728, x6729))(x6730, x6731)
    }
  })
  let t6734 = @ssreflect.repeat_tactic(1L, 9L, (x6733 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2l", @list.List([thm_store.get("subn_add2l")])), t6732, x6733))
  let t6726 = @ssreflect.thm_tac(fn(x6724 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6725 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6722 : @kernel.Thm, x6723 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6722, x6723))(x6724, x6725)
    }
  })
  let t6735 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x6727 : @tactics.Goal) => @ssreflect.use_arg_then2(("distn", @list.List([thm_store.get("distn")])), t6726, x6727)), t6734), @ssreflect.done_tac)])
  thm_store.set("distn_add2l", @sections.section_proof(@list.List(["d", "m", "n"]), @term_syntax.parse_term("distn((d : Num) + (m : Num), d + (n : Num)) == distn(m, n)"), t6735))
}

///|
/// distn_add2r
fn step_301() -> Unit raise {
  let t6746 = @ssreflect.thm_tac(fn(x6744 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6745 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6742 : @kernel.Thm, x6743 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6742, x6743))(x6744, x6745)
    }
  })
  let t6748 = @ssreflect.repeat_tactic(1L, 9L, (x6747 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_add2r", @list.List([thm_store.get("subn_add2r")])), t6746, x6747))
  let t6740 = @ssreflect.thm_tac(fn(x6738 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6739 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6736 : @kernel.Thm, x6737 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6736, x6737))(x6738, x6739)
    }
  })
  let t6749 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x6741 : @tactics.Goal) => @ssreflect.use_arg_then2(("distn", @list.List([thm_store.get("distn")])), t6740, x6741)), t6748), @ssreflect.done_tac)])
  thm_store.set("distn_add2r", @sections.section_proof(@list.List(["d", "m", "n"]), @term_syntax.parse_term("distn((m : Num) + (d : Num), (n : Num) + d) == distn(m, n)"), t6749))
}

///|
/// distnEr
fn step_302() -> Unit raise {
  let t6798 = @ssreflect.thm_tac(fn(x6796 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6797 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6794 : @kernel.Thm, x6795 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6794, x6795))(x6796, x6797)
    }
  })
  let t6793 = (fn(x6756 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x6756
    (fn(x6758 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_1 = x6758
      (x6782 : @tactics.Goal) => @ssreflect.use_arg_then2(("EQ_IMP", @list.List([@theorems.thm("EQ_IMP")])), fn(x6760 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x6760
        (fn(x6762 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
          let arg_tac_2 = x6762
          (fn(x6764 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
            let arg_tac_3 = x6764
            (x6772 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqE", @list.List([thm_store.get("leqE")])), fn(x6766 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let fst_arg_1 = x6766
              (x6771 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x6768 : @ssreflect.ArgType) -> (@tactics.Tactic) {
                let snd_arg = x6768
                (x6770 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_1, snd_arg, x6770)
              }, x6771)
            }, x6772)
          })(fn(x6773 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let fst_arg_2 = x6773
            (x6778 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x6775 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let snd_arg_1 = x6775
              (x6777 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_2, snd_arg_1, x6777)
            }, x6778)
          })
        })(fn(x6779 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_2 = x6779
          (x6781 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg, snd_arg_2, x6781)
        })
      }, x6782)
    })(fn(x6783 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_3 = x6783
      (x6788 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_m_n", @list.List([])), fn(x6785 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x6785
        (x6787 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg_3, snd_arg_3, x6787)
      }, x6788)
    })
  })(@ssreflect.thm_tac(fn(x6791 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6792 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6789 : @kernel.Thm, x6790 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6789, x6790))(x6791, x6792)
    }
  }))
  let t6754 = @ssreflect.thm_tac(fn(x6752 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6753 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6750 : @kernel.Thm, x6751 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6750, x6751))(x6752, x6753)
    }
  })
  let t6800 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6755 : @tactics.Goal) => @ssreflect.use_arg_then2(("distn", @list.List([thm_store.get("distn")])), t6754, x6755), t6793), (x6799 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t6798, x6799)), @ssreflect.done_tac)
  let t6801 = @list.List([@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_m_n"]))), t6800])
  thm_store.set("distnEr", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(m : Num) <= (n : Num) → distn(m, n) == n - m"), t6801))
}

///|
/// distnEl
fn step_303() -> Unit raise {
  let t6812 = @ssreflect.thm_tac(fn(x6810 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6811 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6808 : @kernel.Thm, x6809 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6808, x6809))(x6810, x6811)
    }
  })
  let t6806 = @ssreflect.thm_tac(fn(x6804 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6805 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6802 : @kernel.Thm, x6803 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6802, x6803))(x6804, x6805)
    }
  })
  let t6814 = @tactics.then_tac((x6807 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnC", @list.List([thm_store.get("distnC")])), t6806, x6807), (x6813 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnEr", @list.List([thm_store.get("distnEr")])), t6812, x6813))
  let t6815 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_n_m"]))), t6814), @ssreflect.done_tac)])
  thm_store.set("distnEl", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(n : Num) <= (m : Num) → distn(m, n) == m - n"), t6815))
}

///|
/// dist0n
fn step_304() -> Unit raise {
  let t6842 = @ssreflect.thm_tac(fn(x6840 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6841 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6838 : @kernel.Thm, x6839 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6838, x6839))(x6840, x6841)
    }
  })
  let t6835 = @ssreflect.thm_tac(fn(x6833 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6834 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6831 : @kernel.Thm, x6832 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6831, x6832))(x6833, x6834)
    }
  })
  let t6837 = @ssreflect.repeat_tactic(0L, 10L, (x6836 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn0", @list.List([thm_store.get("subn0")])), t6835, x6836))
  let t6829 = @ssreflect.thm_tac(fn(x6827 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6828 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6825 : @kernel.Thm, x6826 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6825, x6826))(x6827, x6828)
    }
  })
  let t6823 = @ssreflect.thm_tac(fn(x6821 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6822 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6819 : @kernel.Thm, x6820 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6819, x6820))(x6821, x6822)
    }
  })
  let t6844 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6824 : @tactics.Goal) => @ssreflect.use_arg_then2(("distn", @list.List([thm_store.get("distn")])), t6823, x6824), (x6830 : @tactics.Goal) => @ssreflect.use_arg_then2(("sub0n", @list.List([thm_store.get("sub0n")])), t6829, x6830)), t6837), (x6843 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t6842, x6843))
  let t6818 = @list.List([@tactics.all_tac, @ssreflect.move_(@list.List(["m"]))])
  let t6845 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac((x6817 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), (x6816 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6816), x6817), @ssreflect.clear_assumption("n")), @ssreflect.case), t6818), t6844), @ssreflect.done_tac)])
  thm_store.set("dist0n", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("distn(0, (n : Num)) == n"), t6845))
}

///|
/// distn0
fn step_305() -> Unit raise {
  let t6856 = @ssreflect.thm_tac(fn(x6854 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6855 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6852 : @kernel.Thm, x6853 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6852, x6853))(x6854, x6855)
    }
  })
  let t6850 = @ssreflect.thm_tac(fn(x6848 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6849 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6846 : @kernel.Thm, x6847 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6846, x6847))(x6848, x6849)
    }
  })
  let t6858 = @list.List([@tactics.then_tac(@tactics.then_tac((x6851 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnC", @list.List([thm_store.get("distnC")])), t6850, x6851), (x6857 : @tactics.Goal) => @ssreflect.use_arg_then2(("dist0n", @list.List([thm_store.get("dist0n")])), t6856, x6857)), @ssreflect.done_tac)])
  thm_store.set("distn0", @sections.section_proof(@list.List(["n"]), @term_syntax.parse_term("distn((n : Num), 0) == n"), t6858))
}

///|
/// distnn
fn step_306() -> Unit raise {
  let t6875 = @ssreflect.thm_tac(fn(x6873 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6874 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6871 : @kernel.Thm, x6872 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6871, x6872))(x6873, x6874)
    }
  })
  let t6869 = @ssreflect.thm_tac(fn(x6867 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6868 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6865 : @kernel.Thm, x6866 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6865, x6866))(x6867, x6868)
    }
  })
  let t6863 = @ssreflect.thm_tac(fn(x6861 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6862 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6859 : @kernel.Thm, x6860 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6859, x6860))(x6861, x6862)
    }
  })
  let t6877 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x6864 : @tactics.Goal) => @ssreflect.use_arg_then2(("distn", @list.List([thm_store.get("distn")])), t6863, x6864)), (x6870 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnn", @list.List([thm_store.get("subnn")])), t6869, x6870)), (x6876 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn0", @list.List([thm_store.get("addn0")])), t6875, x6876)), @ssreflect.done_tac)])
  thm_store.set("distnn", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("distn((m : Num), m) == 0"), t6877))
}

///|
/// distn_eq0
fn step_307() -> Unit raise {
  let t6901 = @ssreflect.thm_tac(fn(x6899 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6900 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6897 : @kernel.Thm, x6898 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6897, x6898))(x6899, x6900)
    }
  })
  let t6894 = @ssreflect.thm_tac(fn(x6892 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6893 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6890 : @kernel.Thm, x6891 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6890, x6891))(x6892, x6893)
    }
  })
  let t6896 = @ssreflect.repeat_tactic(1L, 9L, (x6895 : @tactics.Goal) => @ssreflect.use_arg_then2(("subn_eq0", @list.List([thm_store.get("subn_eq0")])), t6894, x6895))
  let t6888 = @ssreflect.thm_tac(fn(x6886 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6887 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6884 : @kernel.Thm, x6885 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6884, x6885))(x6886, x6887)
    }
  })
  let t6882 = @ssreflect.thm_tac(fn(x6880 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6881 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6878 : @kernel.Thm, x6879 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6878, x6879))(x6880, x6881)
    }
  })
  let t6904 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6883 : @tactics.Goal) => @ssreflect.use_arg_then2(("distn", @list.List([thm_store.get("distn")])), t6882, x6883), (x6889 : @tactics.Goal) => @ssreflect.use_arg_then2(("addn_eq0", @list.List([thm_store.get("addn_eq0")])), t6888, x6889)), t6896), (x6903 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_leq", @list.List([thm_store.get("eqn_leq")])), (x6902 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t6901, x6902), x6903)), @ssreflect.done_tac)])
  thm_store.set("distn_eq0", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(distn((m : Num), (n : Num)) == 0) == (m == n)"), t6904))
}

///|
/// distnS
fn step_308() -> Unit raise {
  let t6949 = @ssreflect.thm_tac(fn(x6947 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6948 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6945 : @kernel.Thm, x6946 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6945, x6946))(x6947, x6948)
    }
  })
  let t6943 = @ssreflect.thm_tac(fn(x6941 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6942 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6939 : @kernel.Thm, x6940 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6939, x6940))(x6941, x6942)
    }
  })
  let t6937 = @ssreflect.thm_tac(fn(x6935 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6936 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6933 : @kernel.Thm, x6934 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6933, x6934))(x6935, x6936)
    }
  })
  let t6951 = @tactics.then_tac(@tactics.then_tac((x6938 : @tactics.Goal) => @ssreflect.use_arg_then2(("add0n", @list.List([thm_store.get("add0n")])), t6937, x6938), (x6944 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t6943, x6944)), (x6950 : @tactics.Goal) => @ssreflect.use_arg_then2(("dist0n", @list.List([thm_store.get("dist0n")])), t6949, x6950))
  let t6952 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x6905 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x6905
    (fn(x6907 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_1 = x6907
      (fn(x6909 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_2 = x6909
        (x6917 : @tactics.Goal) => @ssreflect.use_arg_then2(("distn_add2r", @list.List([thm_store.get("distn_add2r")])), fn(x6911 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg = x6911
          (x6916 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x6913 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg = x6913
            (x6915 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg, snd_arg, x6915)
          }, x6916)
        }, x6917)
      })(fn(x6918 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
        let fst_arg_1 = x6918
        (fn(x6920 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
          let arg_tac_3 = x6920
          arg_tac_3(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("0")))
        })(fn(x6922 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_1 = x6922
          (x6924 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x6924)
        })
      })
    })(fn(x6925 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg_2 = x6925
      (fn(x6927 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_4 = x6927
        arg_tac_4(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("1")))
      })(fn(x6929 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x6929
        (x6931 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg_2, snd_arg_2, x6931)
      })
    })
  })((x6932 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6932)), @tactics.beta_tac), t6951), @ssreflect.done_tac)])
  thm_store.set("distnS", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("distn((m : Num), SUC(m)) == 1"), t6952))
}

///|
/// distSn
fn step_309() -> Unit raise {
  let t6963 = @ssreflect.thm_tac(fn(x6961 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6962 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6959 : @kernel.Thm, x6960 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6959, x6960))(x6961, x6962)
    }
  })
  let t6957 = @ssreflect.thm_tac(fn(x6955 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6956 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6953 : @kernel.Thm, x6954 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x6953, x6954))(x6955, x6956)
    }
  })
  let t6965 = @list.List([@tactics.then_tac(@tactics.then_tac((x6958 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnC", @list.List([thm_store.get("distnC")])), t6957, x6958), (x6964 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnS", @list.List([thm_store.get("distnS")])), t6963, x6964)), @ssreflect.done_tac)])
  thm_store.set("distSn", @sections.section_proof(@list.List(["m"]), @term_syntax.parse_term("distn(SUC((m : Num)), m) == 1"), t6965))
}

///|
/// distn_eq1
fn step_310() -> Unit raise {
  let t7081 = @ssreflect.thm_tac(fn(x7079 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7080 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7077 : @kernel.Thm, x7078 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7077, x7078))(x7079, x7080)
    }
  })
  let t7075 = @ssreflect.thm_tac(fn(x7073 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7074 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7071 : @kernel.Thm, x7072 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7071, x7072))(x7073, x7074)
    }
  })
  let t7069 = @ssreflect.thm_tac(fn(x7067 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7068 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7065 : @kernel.Thm, x7066 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7065, x7066))(x7067, x7068)
    }
  })
  let t7064 = @tactics.try_tac(@ssreflect.done_tac)
  let t7061 = @ssreflect.thm_tac(fn(x7059 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7060 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7057 : @kernel.Thm, x7058 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7057, x7058))(x7059, x7060)
    }
  })
  let t7063 = @ssreflect.repeat_tactic(0L, 10L, (x7062 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), t7061, x7062))
  let t7055 = @ssreflect.thm_tac(fn(x7053 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7054 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7051 : @kernel.Thm, x7052 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7051, x7052))(x7053, x7054)
    }
  })
  let t7049 = @ssreflect.thm_tac(fn(x7047 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7048 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7045 : @kernel.Thm, x7046 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7045, x7046))(x7047, x7048)
    }
  })
  let t7083 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x7036 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_3 = x7036
    (x7044 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addr", @list.List([thm_store.get("eqn_addr")])), fn(x7038 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_3 = x7038
      (x7043 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x7040 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x7040
        (x7042 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_3, snd_arg_3, x7042)
      }, x7043)
    }, x7044)
  })((x7050 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t7049, x7050)), (x7056 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnEl", @list.List([thm_store.get("distnEl")])), t7055, x7056)), t7063), t7064), (x7070 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t7069, x7070)), (x7076 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), t7075, x7076)), (x7082 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_mn", @list.List([])), t7081, x7082)), @ssreflect.simp_tac), @ssreflect.done_tac)
  let t7034 = @ssreflect.thm_tac(fn(x7032 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7033 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7030 : @kernel.Thm, x7031 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7030, x7031))(x7032, x7033)
    }
  })
  let t7029 = @tactics.try_tac(@ssreflect.done_tac)
  let t7026 = @ssreflect.thm_tac(fn(x7024 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7025 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7022 : @kernel.Thm, x7023 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7022, x7023))(x7024, x7025)
    }
  })
  let t7028 = @ssreflect.repeat_tactic(0L, 10L, (x7027 : @tactics.Goal) => @ssreflect.use_arg_then2(("add1n", @list.List([thm_store.get("add1n")])), t7026, x7027))
  let t7019 = @ssreflect.thm_tac(fn(x7017 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7018 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7015 : @kernel.Thm, x7016 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7015, x7016))(x7017, x7018)
    }
  })
  let t7021 = @ssreflect.repeat_tactic(0L, 10L, (x7020 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), t7019, x7020))
  let t7013 = @ssreflect.thm_tac(fn(x7011 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7012 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7009 : @kernel.Thm, x7010 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7009, x7010))(x7011, x7012)
    }
  })
  let t7006 = @ssreflect.thm_tac(fn(x7004 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7005 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7002 : @kernel.Thm, x7003 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7002, x7003))(x7004, x7005)
    }
  })
  let t7008 = (fn(x6993 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_2 = x6993
    (x7001 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addr", @list.List([thm_store.get("eqn_addr")])), fn(x6995 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_2 = x6995
      (x7000 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x6997 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x6997
        (x6999 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_2, snd_arg_2, x6999)
      }, x7000)
    }, x7001)
  })((x7007 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t7006, x7007))
  let t6986 = @list.List([@term_syntax.parse_term("(_any : Num) == 1")])
  let t6991 = @ssreflect.thm_tac(fn(x6989 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x6990 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x6987 : @kernel.Thm, x6988 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t6986, x6987, x6988))(x6989, x6990)
    }
  })
  let t7084 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6992 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_sym", @list.List([thm_store.get("eq_sym")])), t6991, x6992), t7008), (x7014 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnEr", @list.List([thm_store.get("distnEr")])), t7013, x7014)), t7021), t7028), t7029), (x7035 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), t7034, x7035)), @ssreflect.done_tac)
  let t6984 = @ssreflect.move_(@list.List(["le_mn"]))
  let t6985 = @list.List([@ssreflect.move_(@list.List(["lt_mn"])), t6984])
  let t7085 = @list.List([@tactics.thenl(@tactics.then_tac((fn(x6966 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x6966
    (fn(x6968 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_1 = x6968
      (x6976 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnP", @list.List([thm_store.get("ltnP")])), fn(x6970 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x6970
        (x6975 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x6972 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x6972
          (x6974 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg, snd_arg, x6974)
        }, x6975)
      }, x6976)
    })(fn(x6977 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x6977
      (x6982 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x6979 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x6979
        (x6981 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg_1, snd_arg_1, x6981)
      }, x6982)
    })
  })((x6983 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x6983)), @ssreflect.case), t6985), t7084, t7083])
  thm_store.set("distn_eq1", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("(distn((m : Num), (n : Num)) == 1) == (if m < n { SUC(m) == n } else { m == SUC(n) })"), t7085))
}

///|
/// leqif_add_distn
fn step_311() -> Unit raise {
  let t7384 = @ssreflect.thm_tac(fn(x7382 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7383 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7380 : @kernel.Thm, x7381 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7380, x7381))(x7382, x7383)
    }
  })
  let t7379 = @tactics.try_tac(@ssreflect.done_tac)
  let t7376 = @ssreflect.thm_tac(fn(x7374 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7375 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7372 : @kernel.Thm, x7373 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7372, x7373))(x7374, x7375)
    }
  })
  let t7378 = @ssreflect.repeat_tactic(0L, 10L, (x7377 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_sub2r", @list.List([thm_store.get("ltn_sub2r")])), t7376, x7377))
  let t7370 = @ssreflect.thm_tac(fn(x7368 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7369 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7366 : @kernel.Thm, x7367 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7366, x7367))(x7368, x7369)
    }
  })
  let t7364 = @ssreflect.thm_tac(fn(x7362 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7363 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7360 : @kernel.Thm, x7361 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7360, x7361))(x7362, x7363)
    }
  })
  let t7358 = @ssreflect.thm_tac(fn(x7356 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7357 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7354 : @kernel.Thm, x7355 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7354, x7355))(x7356, x7357)
    }
  })
  let t7352 = @ssreflect.thm_tac(fn(x7350 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7351 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7348 : @kernel.Thm, x7349 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7348, x7349))(x7350, x7351)
    }
  })
  let t7345 = @ssreflect.thm_tac(fn(x7343 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7344 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7341 : @kernel.Thm, x7342 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7341, x7342))(x7343, x7344)
    }
  })
  let t7347 = @ssreflect.repeat_tactic(1L, 9L, (x7346 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t7345, x7346))
  let t7339 = @ssreflect.thm_tac(fn(x7337 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7338 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7335 : @kernel.Thm, x7336 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7335, x7336))(x7337, x7338)
    }
  })
  let t7386 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x7340 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t7339, x7340), t7347), (x7353 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt_mn", @list.List([])), t7352, x7353)), (x7359 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt_pn", @list.List([])), t7358, x7359)), @ssreflect.simp_tac), (x7365 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_addr", @list.List([thm_store.get("ltn_addr")])), t7364, x7365)), (x7371 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnEr", @list.List([thm_store.get("distnEr")])), t7370, x7371)), t7378), t7379), (x7385 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), t7384, x7385)), @ssreflect.done_tac)
  let t7334 = @ssreflect.move_(@list.List(["lt_mn"]))
  let t7387 = @tactics.then_tac(@tactics.then_tac((fn(x7316 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_9 = x7316
    (fn(x7318 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_10 = x7318
      (x7326 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_ltn_trans", @list.List([thm_store.get("leq_ltn_trans")])), fn(x7320 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg_7 = x7320
        (x7325 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_mp", @list.List([])), fn(x7322 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_7 = x7322
          (x7324 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_10, fst_arg_7, snd_arg_7, x7324)
        }, x7325)
      }, x7326)
    })(fn(x7327 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_8 = x7327
      (x7332 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt_pn", @list.List([])), fn(x7329 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_8 = x7329
        (x7331 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_9, fst_arg_8, snd_arg_8, x7331)
      }, x7332)
    })
  })((x7333 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x7333)), @tactics.beta_tac), t7334)
  let t7314 = @ssreflect.thm_tac(fn(x7312 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7313 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7310 : @kernel.Thm, x7311 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7310, x7311))(x7312, x7313)
    }
  })
  let t7309 = @tactics.try_tac(@ssreflect.done_tac)
  let t7306 = @ssreflect.thm_tac(fn(x7304 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7305 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7302 : @kernel.Thm, x7303 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7302, x7303))(x7304, x7305)
    }
  })
  let t7308 = @ssreflect.repeat_tactic(0L, 10L, (x7307 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnW", @list.List([thm_store.get("ltnW")])), t7306, x7307))
  let t7300 = @ssreflect.thm_tac(fn(x7298 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7299 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7296 : @kernel.Thm, x7297 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7296, x7297))(x7298, x7299)
    }
  })
  let t7294 = @ssreflect.thm_tac(fn(x7292 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7293 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7290 : @kernel.Thm, x7291 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7290, x7291))(x7292, x7293)
    }
  })
  let t7288 = @ssreflect.thm_tac(fn(x7286 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7287 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7284 : @kernel.Thm, x7285 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7284, x7285))(x7286, x7287)
    }
  })
  let t7282 = @ssreflect.thm_tac(fn(x7280 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7281 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7278 : @kernel.Thm, x7279 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7278, x7279))(x7280, x7281)
    }
  })
  let t7275 = @ssreflect.thm_tac(fn(x7273 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7274 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7271 : @kernel.Thm, x7272 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7271, x7272))(x7273, x7274)
    }
  })
  let t7277 = @ssreflect.repeat_tactic(1L, 9L, (x7276 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqNgt", @list.List([thm_store.get("leqNgt")])), t7275, x7276))
  let t7269 = @ssreflect.thm_tac(fn(x7267 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7268 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7265 : @kernel.Thm, x7266 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7265, x7266))(x7267, x7268)
    }
  })
  let t7388 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x7270 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t7269, x7270), t7277), (x7283 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt_nm", @list.List([])), t7282, x7283)), (x7289 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt_np", @list.List([])), t7288, x7289)), @ssreflect.simp_tac), (x7295 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_addl", @list.List([thm_store.get("ltn_addl")])), t7294, x7295)), (x7301 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnEr", @list.List([thm_store.get("distnEr")])), t7300, x7301)), t7308), t7309), (x7315 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_sub2l", @list.List([thm_store.get("ltn_sub2l")])), t7314, x7315)), @ssreflect.done_tac)
  let t7264 = @ssreflect.move_(@list.List(["lt_np"]))
  let t7389 = @tactics.then_tac(@tactics.then_tac((fn(x7246 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_7 = x7246
    (fn(x7248 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_8 = x7248
      (x7256 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltn_leq_trans", @list.List([thm_store.get("ltn_leq_trans")])), fn(x7250 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg_5 = x7250
        (x7255 : @tactics.Goal) => @ssreflect.use_arg_then2(("lt_nm", @list.List([])), fn(x7252 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_5 = x7252
          (x7254 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_8, fst_arg_5, snd_arg_5, x7254)
        }, x7255)
      }, x7256)
    })(fn(x7257 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_6 = x7257
      (x7262 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_mp", @list.List([])), fn(x7259 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_6 = x7259
        (x7261 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_7, fst_arg_6, snd_arg_6, x7261)
      }, x7262)
    })
  })((x7263 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x7263)), @tactics.beta_tac), t7264)
  let t7244 = @ssreflect.move_(@list.List(["lt_pn"]))
  let t7245 = @tactics.thenl(@ssreflect.case, @list.List([@ssreflect.move_(@list.List(["lt_nm"])), t7244]))
  let t7240 = @ssreflect.thm_tac(fn(x7238 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7239 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7236 : @kernel.Thm, x7237 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7236, x7237))(x7238, x7239)
    }
  })
  let t7243 = @ssreflect.repeat_tactic(1L, 9L, (x7242 : @tactics.Goal) => @ssreflect.use_arg_then2(("ltnNge", @list.List([thm_store.get("ltnNge")])), (x7241 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t7240, x7241), x7242))
  let t7234 = @ssreflect.thm_tac(fn(x7232 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7233 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7230 : @kernel.Thm, x7231 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7230, x7231))(x7232, x7233)
    }
  })
  let t7390 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x7235 : @tactics.Goal) => @ssreflect.use_arg_then2(("negb_and", @list.List([@ssrbool.thm("negb_and")])), t7234, x7235), t7243), @tactics.all_tac), t7245)
  let t7227 = @ssreflect.thm_tac(fn(x7225 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7226 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7223 : @kernel.Thm, x7224 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7223, x7224))(x7225, x7226)
    }
  })
  let t7229 = @ssreflect.repeat_tactic(1L, 9L, (x7228 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), t7227, x7228))
  let t7220 = @ssreflect.thm_tac(fn(x7218 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7219 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7216 : @kernel.Thm, x7217 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7216, x7217))(x7218, x7219)
    }
  })
  let t7213 = @ssreflect.thm_tac(fn(x7211 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7212 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7209 : @kernel.Thm, x7210 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7209, x7210))(x7211, x7212)
    }
  })
  let t7215 = (fn(x7200 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_6 = x7200
    (x7208 : @tactics.Goal) => @ssreflect.use_arg_then2(("eqn_addr", @list.List([thm_store.get("eqn_addr")])), fn(x7202 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_4 = x7202
      (x7207 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x7204 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_4 = x7204
        (x7206 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_6, fst_arg_4, snd_arg_4, x7206)
      }, x7207)
    }, x7208)
  })((x7214 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t7213, x7214))
  let t7198 = @ssreflect.thm_tac(fn(x7196 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7197 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7194 : @kernel.Thm, x7195 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7194, x7195))(x7196, x7197)
    }
  })
  let t7192 = @ssreflect.thm_tac(fn(x7190 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7191 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7188 : @kernel.Thm, x7189 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7188, x7189))(x7190, x7191)
    }
  })
  let t7187 = @tactics.try_tac(@ssreflect.done_tac)
  let t7185 = @ssreflect.thm_tac(fn(x7183 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7184 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7181 : @kernel.Thm, x7182 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7181, x7182))(x7183, x7184)
    }
  })
  let t7391 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x7186 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnEr", @list.List([thm_store.get("distnEr")])), t7185, x7186)), t7187), (x7193 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t7192, x7193)), (x7199 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqifP", @list.List([thm_store.get("leqifP")])), t7198, x7199)), @ssreflect.simp_tac), t7215), (x7222 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnA", @list.List([thm_store.get("addnA")])), (x7221 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t7220, x7221), x7222)), t7229), @ssreflect.done_tac)
  let t7179 = @tactics.then_tac(@ssreflect.simp_tac, @tactics.try_tac(@ssreflect.done_tac))
  let t7178 = @ssreflect.move_(@list.List(["le_np"]))
  let t7180 = @list.List([@tactics.then_tac(@tactics.then_tac(@ssreflect.case, @tactics.then_tac(@ssreflect.move_(@list.List(["le_mn"])), t7178)), t7179), @tactics.all_tac])
  let t7392 = @tactics.thenl(@tactics.then_tac((fn(x7167 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_4 = x7167
    (x7176 : @tactics.Goal) => @ssreflect.use_arg_then2(("EXCLUDED_MIDDLE", @list.List([@class.thm("EXCLUDED_MIDDLE")])), fn(x7169 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg_3 = x7169
      (fn(x7171 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_5 = x7171
        arg_tac_5(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(m : Num) <= (n : Num) && n <= (p : Num)")))
      })(fn(x7173 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x7173
        (x7175 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_4, fst_arg_3, snd_arg_3, x7175)
      })
    }, x7176)
  })((x7177 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x7177)), @ssreflect.case), t7180)
  let t7166 = @tactics.try_tac(@ssreflect.done_tac)
  let t7164 = @ssreflect.thm_tac(fn(x7162 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7163 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7160 : @kernel.Thm, x7161 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7160, x7161))(x7162, x7163)
    }
  })
  let t7393 = @tactics.then_tac((x7165 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnEr", @list.List([thm_store.get("distnEr")])), t7164, x7165), t7166)
  let t7159 = @ssreflect.move_(@list.List(["le_mp"]))
  let t7158 = @ssreflect.move_(@list.List(["p"]))
  let t7394 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["m"]))), t7158), t7159)
  let t7150 = @list.List([@term_syntax.parse_term("distn((p : Num), (_any : Num))")])
  let t7155 = @ssreflect.thm_tac(fn(x7153 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7154 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7151 : @kernel.Thm, x7152 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t7150, x7151, x7152))(x7153, x7154)
    }
  })
  let t7157 = @ssreflect.repeat_tactic(1L, 9L, (x7156 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnC", @list.List([thm_store.get("distnC")])), t7155, x7156))
  let t7144 = @list.List([@term_syntax.parse_term("distn((n : Num), (_any : Num))")])
  let t7149 = (fn(x7135 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_3 = x7135
    (x7143 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnC", @list.List([thm_store.get("distnC")])), fn(x7137 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_2 = x7137
      (x7142 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x7139 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x7139
        (x7141 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_2, snd_arg_2, x7141)
      }, x7142)
    }, x7143)
  })(@ssreflect.thm_tac(fn(x7147 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7148 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7145 : @kernel.Thm, x7146 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), t7144, x7145, x7146))(x7147, x7148)
    }
  }))
  let t7133 = @ssreflect.thm_tac(fn(x7131 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7132 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7129 : @kernel.Thm, x7130 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7129, x7130))(x7131, x7132)
    }
  })
  let t7127 = @ssreflect.thm_tac(fn(x7125 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7126 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7123 : @kernel.Thm, x7124 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7123, x7124))(x7125, x7126)
    }
  })
  let t7395 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x7128 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), t7127, x7128), (x7134 : @tactics.Goal) => @ssreflect.use_arg_then2(("orbC", @list.List([@ssrbool.thm("orbC")])), t7133, x7134)), t7149), t7157), @ssreflect.done_tac)
  let t7122 = @tactics.then_tac(@tactics.disch_then(fn(x7114 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x7114
    let t7120 = @ssreflect.thm_tac((x7119 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x7116 : @kernel.Thm) => @tactics.mp_tac(x7116), x7119))
    (x7121 : @tactics.Goal) => @ssreflect.use_arg_then2(("IH", @list.List([])), t7120, x7121)
  }), @tactics.beta_tac)
  let t7113 = @tactics.try_tac(@ssreflect.done_tac)
  let t7396 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x7095 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x7095
    (fn(x7097 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_2 = x7097
      (x7105 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_total", @list.List([thm_store.get("leq_total")])), fn(x7099 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x7099
        (x7104 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x7101 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x7101
          (x7103 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg, snd_arg, x7103)
        }, x7104)
      }, x7105)
    })(fn(x7106 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x7106
      (x7111 : @tactics.Goal) => @ssreflect.use_arg_then2(("p", @list.List([])), fn(x7108 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x7108
        (x7110 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x7110)
      }, x7111)
    })
  })((x7112 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x7112)), @ssreflect.case), t7113), t7122)
  let t7088 = @ssreflect.move_(@list.List(["IH"]))
  let t7093 = (fn(x7086 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x7086
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("∀ m : Num, ∀ p : Num, m <= p → leqif(distn(m, p), distn(m, (n : Num)) + distn(n, p), m <= n && n <= p || p <= n && n <= m)")))
  })(@ssreflect.term_tac(fn(x7091 : @kernel.Term) -> (@tactics.Tactic) {
    fn(x7092 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7089 : @kernel.Term, x7090 : @tactics.Goal) => @ssreflect.have_gen_tac(@list.List([]), t7088, x7089, x7090))(x7091, x7092)
    }
  }))
  thm_store.set("leqif_add_distn", @sections.section_proof(@list.List(["m", "n", "p"]), @term_syntax.parse_term("leqif(distn((m : Num), (p : Num)), distn(m, (n : Num)) + distn(n, p), m <= n && n <= p || p <= n && n <= m)"), @list.List([(x7094 : @tactics.Goal) => @ssreflect.thenl_rot(1L, t7093, x7094), t7396, t7395, t7394, t7393, t7392, t7391, t7390, t7389, t7388, t7387, t7386])))
}

///|
/// leq_add_distn
fn step_312() -> Unit raise {
  let t7431 = @list.List([@tactics.then_tac(@tactics.then_tac((fn(x7397 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x7397
    (x7429 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif_imp_le", @list.List([thm_store.get("leqif_imp_le")])), fn(x7399 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x7399
      (fn(x7401 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_1 = x7401
        (fn(x7403 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
          let arg_tac_2 = x7403
          (fn(x7405 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
            let arg_tac_3 = x7405
            (x7413 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif_add_distn", @list.List([thm_store.get("leqif_add_distn")])), fn(x7407 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let fst_arg_1 = x7407
              (x7412 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x7409 : @ssreflect.ArgType) -> (@tactics.Tactic) {
                let snd_arg = x7409
                (x7411 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_1, snd_arg, x7411)
              }, x7412)
            }, x7413)
          })(fn(x7414 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let fst_arg_2 = x7414
            (x7419 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x7416 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let snd_arg_1 = x7416
              (x7418 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_2, snd_arg_1, x7418)
            }, x7419)
          })
        })(fn(x7420 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_3 = x7420
          (x7425 : @tactics.Goal) => @ssreflect.use_arg_then2(("p", @list.List([])), fn(x7422 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg_2 = x7422
            (x7424 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_3, snd_arg_2, x7424)
          }, x7425)
        })
      })(fn(x7426 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x7426
        (x7428 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg_3, x7428)
      })
    }, x7429)
  })((x7430 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x7430)), @tactics.beta_tac), @ssreflect.done_tac)])
  thm_store.set("leq_add_distn", @sections.section_proof(@list.List(["m", "n", "p"]), @term_syntax.parse_term("distn((m : Num), (p : Num)) <= distn(m, (n : Num)) + distn(n, p)"), t7431))
}

///|
/// sqrn_distn
fn step_313() -> Unit raise {
  let t7553 = (fn(x7524 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_6 = x7524
    (x7548 : @tactics.Goal) => @ssreflect.use_arg_then2(("leqif_imp_le", @list.List([thm_store.get("leqif_imp_le")])), fn(x7526 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_4 = x7526
      (fn(x7528 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_7 = x7528
        (fn(x7530 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
          let arg_tac_8 = x7530
          (x7538 : @tactics.Goal) => @ssreflect.use_arg_then2(("nat_Cauchy", @list.List([thm_store.get("nat_Cauchy")])), fn(x7532 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let fst_arg_5 = x7532
            (x7537 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x7534 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let snd_arg_4 = x7534
              (x7536 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_8, fst_arg_5, snd_arg_4, x7536)
            }, x7537)
          }, x7538)
        })(fn(x7539 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_6 = x7539
          (x7544 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x7541 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg_5 = x7541
            (x7543 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_7, fst_arg_6, snd_arg_5, x7543)
          }, x7544)
        })
      })(fn(x7545 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_6 = x7545
        (x7547 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_6, fst_arg_4, snd_arg_6, x7547)
      })
    }, x7548)
  })(@ssreflect.thm_tac(fn(x7551 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7552 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7549 : @kernel.Thm, x7550 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7549, x7550))(x7551, x7552)
    }
  }))
  let t7523 = @tactics.try_tac(@ssreflect.done_tac)
  let t7521 = @ssreflect.thm_tac(fn(x7519 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7520 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7517 : @kernel.Thm, x7518 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7517, x7518))(x7519, x7520)
    }
  })
  let t7516 = @tactics.try_tac(@ssreflect.done_tac)
  let t7514 = @ssreflect.thm_tac(fn(x7512 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7513 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7510 : @kernel.Thm, x7511 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7510, x7511))(x7512, x7513)
    }
  })
  let t7509 = @tactics.try_tac(@ssreflect.done_tac)
  let t7507 = @ssreflect.thm_tac(fn(x7505 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7506 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7503 : @kernel.Thm, x7504 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7503, x7504))(x7505, x7506)
    }
  })
  let t7554 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x7508 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnEl", @list.List([thm_store.get("distnEl")])), t7507, x7508), t7509), (x7515 : @tactics.Goal) => @ssreflect.use_arg_then2(("sqrn_sub", @list.List([thm_store.get("sqrn_sub")])), t7514, x7515)), t7516), (x7522 : @tactics.Goal) => @ssreflect.use_arg_then2(("subnK", @list.List([thm_store.get("subnK")])), t7521, x7522)), t7523), t7553)
  let t7555 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.move_(@list.List(["le_nm"]))), t7554), @ssreflect.done_tac)
  let t7501 = @ssreflect.thm_tac(fn(x7499 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7500 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7497 : @kernel.Thm, x7498 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7497, x7498))(x7499, x7500)
    }
  })
  let t7496 = (fn(x7483 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_5 = x7483
    (x7491 : @tactics.Goal) => @ssreflect.use_arg_then2(("mulnC", @list.List([thm_store.get("mulnC")])), fn(x7485 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_3 = x7485
      (x7490 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x7487 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x7487
        (x7489 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_5, fst_arg_3, snd_arg_3, x7489)
      }, x7490)
    }, x7491)
  })(@ssreflect.thm_tac(fn(x7494 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7495 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7492 : @kernel.Thm, x7493 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7492, x7493))(x7494, x7495)
    }
  }))
  let t7556 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x7469 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_3 = x7469
    (x7478 : @tactics.Goal) => @ssreflect.use_arg_then2(("addnC", @list.List([thm_store.get("addnC")])), fn(x7471 : @ssreflect.ArgType) -> (@tactics.Tactic) raise {
      let fst_arg_2 = x7471
      (fn(x7473 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
        let arg_tac_4 = x7473
        arg_tac_4(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("EXP((n : Num), 2)")))
      })(fn(x7475 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_2 = x7475
        (x7477 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_2, snd_arg_2, x7477)
      })
    }, x7478)
  })(@ssreflect.thm_tac(fn(x7481 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x7482 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7479 : @kernel.Thm, x7480 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7479, x7480))(x7481, x7482)
    }
  })), t7496), (x7502 : @tactics.Goal) => @ssreflect.use_arg_then2(("distnC", @list.List([thm_store.get("distnC")])), t7501, x7502)), @ssreflect.done_tac)
  let t7468 = @tactics.try_tac(@ssreflect.done_tac)
  let t7467 = @tactics.disch_then(fn(x7459 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x7459
    let t7465 = @ssreflect.thm_tac((x7464 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x7461 : @kernel.Thm) => @tactics.mp_tac(x7461), x7464))
    (x7466 : @tactics.Goal) => @ssreflect.use_arg_then2(("le_nm", @list.List([])), t7465, x7466)
  })
  let t7557 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x7441 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x7441
    (fn(x7443 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_2 = x7443
      (x7451 : @tactics.Goal) => @ssreflect.use_arg_then2(("leq_total", @list.List([thm_store.get("leq_total")])), fn(x7445 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg = x7445
        (x7450 : @tactics.Goal) => @ssreflect.use_arg_then2(("n", @list.List([])), fn(x7447 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg = x7447
          (x7449 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg, snd_arg, x7449)
        }, x7450)
      }, x7451)
    })(fn(x7452 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x7452
      (x7457 : @tactics.Goal) => @ssreflect.use_arg_then2(("m", @list.List([])), fn(x7454 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x7454
        (x7456 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x7456)
      }, x7457)
    })
  })((x7458 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x7458)), @ssreflect.case), t7467), t7468)
  let t7434 = @term_syntax.parse_term("(n : _)")
  let t7435 = @list.List([@term_syntax.parse_term("(m : _)"), t7434])
  let t7436 = @ssreflect.move_(@list.List(["le_nm"]))
  let t7558 = @list.List([(fn(x7432 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x7432
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("(n : Num) <= (m : Num)")))
  })(@ssreflect.term_tac(fn(x7439 : @kernel.Term) -> (@tactics.Tactic) {
    fn(x7440 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7437 : @kernel.Term, x7438 : @tactics.Goal) => @ssreflect.wlog_tac(t7436, t7435, x7437, x7438))(x7439, x7440)
    }
  })), t7557, t7556, t7555])
  thm_store.set("sqrn_distn", @sections.section_proof(@list.List(["m", "n"]), @term_syntax.parse_term("EXP(distn((m : Num), (n : Num)), 2) + 2 * (m * n) == EXP(m, 2) + EXP(n, 2)"), t7558))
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
}

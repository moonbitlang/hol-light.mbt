// Translated from upstream Formal_ineqs/lib/ssrfun.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Formal_ineqs/lib/ssrfun")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// oapp
fn step_1() -> Unit raise {
  thm_store.set("oapp", @define.define_(@term_syntax.parse_term("∀ f : (_) -> _, ∀ x : _, ∀ y : _, (oapp : ((_) -> _, _, Option[_]) -> _)(f, x, SOME(y)) == f(y) && oapp(f, x, NONE) == x")))
}

///|
/// odflt
fn step_2() -> Unit raise {
  thm_store.set("odflt", @pair.new_definition(@term_syntax.parse_term("(odflt : (_, Option[_]) -> _) == oapp(I)")))
}

///|
/// obind
fn step_3() -> Unit raise {
  thm_store.set("obind", @pair.new_definition(@term_syntax.parse_term("(obind : ((_) -> Option[_], Option[_]) -> Option[_])((f : (_) -> Option[_])) == oapp(f, NONE)")))
}

///|
/// omap
fn step_4() -> Unit raise {
  thm_store.set("omap", @pair.new_definition(@term_syntax.parse_term("(omap : ((_) -> _, Option[_]) -> Option[_])((f : (_) -> _)) == obind((x : _) => SOME(f(x)))")))
}

///|
/// pcomp
fn step_5() -> Unit raise {
  thm_store.set("pcomp", @pair.new_definition(@term_syntax.parse_term("(pcomp : ((_) -> Option[_], (_) -> Option[_], _) -> Option[_])((f : (_) -> Option[_]), (g : (_) -> Option[_]), (x : _)) == obind(f, g(x))")))
}

///|
/// odflt_alt
fn step_6() -> Unit raise {
  let t18 = @ssreflect.thm_tac(fn(x16 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x17 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x14 : @kernel.Thm, x15 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x14, x15))(x16, x17)
    }
  })
  let t11 = @ssreflect.thm_tac(fn(x9 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x10 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x7 : @kernel.Thm, x8 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x7, x8))(x9, x10)
    }
  })
  let t13 = @ssreflect.repeat_tactic(1L, 9L, (x12 : @tactics.Goal) => @ssreflect.use_arg_then2(("oapp", @list.List([thm_store.get("oapp")])), t11, x12))
  let t5 = @ssreflect.thm_tac(fn(x3 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x4 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x1 : @kernel.Thm, x2 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x1, x2))(x3, x4)
    }
  })
  let t20 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x6 : @tactics.Goal) => @ssreflect.use_arg_then2(("odflt", @list.List([thm_store.get("odflt")])), t5, x6), t13), (x19 : @tactics.Goal) => @ssreflect.use_arg_then2(("I_THM", @list.List([@trivia.thm("I_THM")])), t18, x19)), @ssreflect.done_tac)])
  thm_store.set("odflt_alt", @sections.section_proof(@list.List(["x"]), @term_syntax.parse_term("(∀ y : _, odflt((x : _), SOME(y)) == y) && odflt(x, NONE) == x"), t20))
}

///|
/// obind_alt
fn step_7() -> Unit raise {
  let t31 = @ssreflect.thm_tac(fn(x29 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x30 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x27 : @kernel.Thm, x28 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x27, x28))(x29, x30)
    }
  })
  let t33 = @ssreflect.repeat_tactic(1L, 9L, (x32 : @tactics.Goal) => @ssreflect.use_arg_then2(("oapp", @list.List([thm_store.get("oapp")])), t31, x32))
  let t25 = @ssreflect.thm_tac(fn(x23 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x24 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x21 : @kernel.Thm, x22 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x21, x22))(x23, x24)
    }
  })
  let t34 = @list.List([@tactics.then_tac(@tactics.then_tac((x26 : @tactics.Goal) => @ssreflect.use_arg_then2(("obind", @list.List([thm_store.get("obind")])), t25, x26), t33), @ssreflect.done_tac)])
  thm_store.set("obind_alt", @sections.section_proof(@list.List(["f"]), @term_syntax.parse_term("obind((f : (_) -> Option[_]), NONE) == NONE && (∀ x : _, obind(f, SOME(x)) == f(x))"), t34))
}

///|
/// omap_alt
fn step_8() -> Unit raise {
  let t51 = @ssreflect.thm_tac(fn(x49 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x50 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x47 : @kernel.Thm, x48 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x47, x48))(x49, x50)
    }
  })
  let t53 = @ssreflect.repeat_tactic(1L, 9L, (x52 : @tactics.Goal) => @ssreflect.use_arg_then2(("oapp", @list.List([thm_store.get("oapp")])), t51, x52))
  let t45 = @ssreflect.thm_tac(fn(x43 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x44 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x41 : @kernel.Thm, x42 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x41, x42))(x43, x44)
    }
  })
  let t39 = @ssreflect.thm_tac(fn(x37 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x38 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x35 : @kernel.Thm, x36 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x35, x36))(x37, x38)
    }
  })
  let t54 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x40 : @tactics.Goal) => @ssreflect.use_arg_then2(("omap", @list.List([thm_store.get("omap")])), t39, x40), (x46 : @tactics.Goal) => @ssreflect.use_arg_then2(("obind", @list.List([thm_store.get("obind")])), t45, x46)), t53), @ssreflect.done_tac)])
  thm_store.set("omap_alt", @sections.section_proof(@list.List(["f"]), @term_syntax.parse_term("omap((f : (_) -> _), NONE) == NONE && (∀ x : _, omap(f, SOME(x)) == SOME(f(x)))"), t54))
}

///|
/// eq_sym
fn step_9() -> Unit raise {
  let t62 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.conv_thm_tac((x55 : @tactics.ThmTactic) => @tactics.disch_then(x55), @ssreflect.thm_tac(fn(x60 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x61 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x58 : @kernel.Thm, x59 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x58, x59))(x60, x61)
    }
  }))), @ssreflect.done_tac)])
  thm_store.set("eq_sym", @sections.section_proof(@list.List(["x", "y"]), @term_syntax.parse_term("(x : _) == (y : _) → y == x"), t62))
}

///|
/// eq_trans
fn step_10() -> Unit raise {
  let t77 = @ssreflect.conv_thm_tac((x70 : @tactics.ThmTactic) => @tactics.disch_then(x70), @ssreflect.thm_tac(fn(x75 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x76 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x73 : @kernel.Thm, x74 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x73, x74))(x75, x76)
    }
  }))
  let t78 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.conv_thm_tac((x63 : @tactics.ThmTactic) => @tactics.disch_then(x63), @ssreflect.thm_tac(fn(x68 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x69 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x66 : @kernel.Thm, x67 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x66, x67))(x68, x69)
    }
  }))), t77), @ssreflect.done_tac)])
  thm_store.set("eq_trans", @sections.section_proof(@list.List(["x", "y", "z"]), @term_syntax.parse_term("(x : _) == (y : _) → y == (z : _) → x == z"), t78))
}

///|
/// f_equal
fn step_11() -> Unit raise {
  let t86 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.conv_thm_tac((x79 : @tactics.ThmTactic) => @tactics.disch_then(x79), @ssreflect.thm_tac(fn(x84 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x85 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x82 : @kernel.Thm, x83 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x82, x83))(x84, x85)
    }
  }))), @ssreflect.done_tac)])
  thm_store.set("f_equal", @sections.section_proof(@list.List(["f", "x", "y"]), @term_syntax.parse_term("(x : _) == (y : _) → (f : (_) -> _)(x) == f(y)"), t86))
}

///|
/// f_equal2
fn step_12() -> Unit raise {
  let t101 = @ssreflect.conv_thm_tac((x94 : @tactics.ThmTactic) => @tactics.disch_then(x94), @ssreflect.thm_tac(fn(x99 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x100 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x97 : @kernel.Thm, x98 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x97, x98))(x99, x100)
    }
  }))
  let t102 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @ssreflect.conv_thm_tac((x87 : @tactics.ThmTactic) => @tactics.disch_then(x87), @ssreflect.thm_tac(fn(x92 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x93 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x90 : @kernel.Thm, x91 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x90, x91))(x92, x93)
    }
  }))), t101), @ssreflect.done_tac)])
  thm_store.set("f_equal2", @sections.section_proof(@list.List(["f", "x1", "y1", "x2", "y2"]), @term_syntax.parse_term("(x1 : _) == (y1 : _) → (x2 : _) == (y2 : _) → (f : (_, _) -> _)(x1, x2) == f(y1, y2)"), t102))
}

///|
/// erefl
fn step_13() -> Unit {
  thm_store.set("erefl", thm_store.get("eq_sym"))
}

///|
/// esym
fn step_14() -> Unit {
  thm_store.set("esym", thm_store.get("eq_sym"))
}

///|
/// etrans
fn step_15() -> Unit {
  thm_store.set("etrans", thm_store.get("eq_trans"))
}

///|
/// congr1
fn step_16() -> Unit {
  thm_store.set("congr1", thm_store.get("f_equal"))
}

///|
/// congr2
fn step_17() -> Unit {
  thm_store.set("congr2", thm_store.get("f_equal2"))
}

///|
/// eq_ext
fn step_18() -> Unit raise {
  let t118 = @ssreflect.conv_thm_tac((x111 : @tactics.ThmTactic) => @tactics.disch_then(x111), @ssreflect.thm_tac(fn(x116 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x117 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x114 : @kernel.Thm, x115 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x114, x115))(x116, x117)
    }
  }))
  let t119 = @list.List([@tactics.then_tac(@tactics.thenl(@ssreflect.split_tac, @list.List([@tactics.disch_then(fn(x103 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x103
    let t109 = @ssreflect.thm_tac((x108 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x105 : @kernel.Thm) => @tactics.mp_tac(x105), x108))
    (x110 : @tactics.Goal) => @ssreflect.use_arg_then2(("EQ_EXT", @list.List([@class.thm("EQ_EXT")])), t109, x110)
  }), t118])), @ssreflect.done_tac)])
  thm_store.set("eq_ext", @sections.section_proof(@list.List(["f", "g"]), @term_syntax.parse_term("(∀ x : _, (f : (_) -> _)(x) == (g : (_) -> _)(x)) == (f == g)"), t119))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:77
fn step_19() -> Unit raise {
  @sections.begin_section("Injections")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:78
fn step_20() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("f", @term_syntax.parse_type("(A) -> R")))
}

///|
/// injective
fn step_21() -> Unit raise {
  thm_store.set("injective", @pair.new_definition(@term_syntax.parse_term("(injective : ((_) -> _) -> Bool)((f : (_) -> _)) == (∀ x1 : _, ∀ x2 : _, f(x1) == f(x2) → x1 == x2)")))
}

///|
/// cancel
fn step_22() -> Unit raise {
  thm_store.set("cancel", @pair.new_definition(@term_syntax.parse_term("(cancel : ((_) -> _, (_) -> _) -> Bool)((f : (_) -> _), (g : (_) -> _)) == (∀ x : _, g(f(x)) == x)")))
}

///|
/// pcancel
fn step_23() -> Unit raise {
  thm_store.set("pcancel", @pair.new_definition(@term_syntax.parse_term("(pcancel : ((_) -> _, (_) -> Option[_]) -> Bool)((f : (_) -> _), (g : (_) -> Option[_])) == (∀ x : _, g(f(x)) == SOME(x))")))
}

///|
/// ocancel
fn step_24() -> Unit raise {
  thm_store.set("ocancel", @pair.new_definition(@term_syntax.parse_term("(ocancel : ((_) -> Option[_], (_) -> _) -> Bool)((g : (_) -> Option[_]), (h : (_) -> _)) == (∀ x : _, oapp(h, x, g(x)) == x)")))
}

///|
/// can_pcan
fn step_25() -> Unit raise {
  let t130 = @ssreflect.thm_tac(fn(x128 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x129 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x126 : @kernel.Thm, x127 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x126, x127))(x128, x129)
    }
  })
  let t124 = @ssreflect.thm_tac(fn(x122 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x123 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x120 : @kernel.Thm, x121 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x120, x121))(x122, x123)
    }
  })
  let t132 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x125 : @tactics.Goal) => @ssreflect.use_arg_then2(("cancel", @list.List([thm_store.get("cancel")])), t124, x125), (x131 : @tactics.Goal) => @ssreflect.use_arg_then2(("pcancel", @list.List([thm_store.get("pcancel")])), t130, x131)), @ssreflect.simp_tac), @ssreflect.done_tac)])
  thm_store.set("can_pcan", @sections.section_proof(@list.List(["g"]), @term_syntax.parse_term("cancel((f : (_) -> _), (g : (_) -> _)) → pcancel(f, (y : _) => SOME(g(y)))"), t132))
}

///|
/// pcan_inj
fn step_26() -> Unit raise {
  let t191 = (fn(x185 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac_2 = x185
    arg_tac_2(@ssreflect.ArgType::Arg_theorem(@ind_types.injectivity("option")))
  })(@ssreflect.thm_tac(fn(x189 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x190 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x187 : @kernel.Thm, x188 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x187, x188))(x189, x190)
    }
  }))
  let t183 = @ssreflect.conv_thm_tac((x176 : @tactics.ThmTactic) => @tactics.disch_then(x176), @ssreflect.thm_tac(fn(x181 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x182 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x179 : @kernel.Thm, x180 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x179, x180))(x181, x182)
    }
  }))
  let t174 = @ssreflect.thm_tac(fn(x172 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x173 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x170 : @kernel.Thm, x171 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x170, x171))(x172, x173)
    }
  })
  let t184 = @tactics.then_tac((x175 : @tactics.Goal) => @ssreflect.use_arg_then2(("f_eq", @list.List([])), t174, x175), t183)
  let t169 = (fn(x159 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x159
    (x167 : @tactics.Goal) => @ssreflect.use_arg_then2(("can", @list.List([])), fn(x161 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x161
      (x166 : @tactics.Goal) => @ssreflect.use_arg_then2(("x1", @list.List([])), fn(x163 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x163
        (x165 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x165)
      }, x166)
    }, x167)
  })((x168 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x168))
  let t192 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x149 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x149
    (x157 : @tactics.Goal) => @ssreflect.use_arg_then2(("can", @list.List([])), fn(x151 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x151
      (x156 : @tactics.Goal) => @ssreflect.use_arg_then2(("x2", @list.List([])), fn(x153 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x153
        (x155 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x155)
      }, x156)
    }, x157)
  })((x158 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x158)), t169), @tactics.beta_tac), t184), t191), @ssreflect.done_tac)
  let t148 = @ssreflect.move_(@list.List(["f_eq"]))
  let t147 = @ssreflect.move_(@list.List(["x2"]))
  let t146 = @ssreflect.move_(@list.List(["x1"]))
  let t145 = @ssreflect.move_(@list.List(["can"]))
  let t143 = @ssreflect.thm_tac(fn(x141 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x142 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x139 : @kernel.Thm, x140 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x139, x140))(x141, x142)
    }
  })
  let t137 = @ssreflect.thm_tac(fn(x135 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x136 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x133 : @kernel.Thm, x134 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x133, x134))(x135, x136)
    }
  })
  let t193 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x138 : @tactics.Goal) => @ssreflect.use_arg_then2(("pcancel", @list.List([thm_store.get("pcancel")])), t137, x138), (x144 : @tactics.Goal) => @ssreflect.use_arg_then2(("injective", @list.List([thm_store.get("injective")])), t143, x144)), t145), t146), t147), t148), t192])
  thm_store.set("pcan_inj", @sections.section_proof(@list.List(["g"]), @term_syntax.parse_term("pcancel((f : (_) -> _), (g : (_) -> Option[_])) → injective(f)"), t193))
}

///|
/// can_inj
fn step_27() -> Unit raise {
  let t245 = @ssreflect.thm_tac(fn(x243 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x244 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x241 : @kernel.Thm, x242 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x241, x242))(x243, x244)
    }
  })
  let t238 = @ssreflect.thm_tac(fn(x236 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x237 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x234 : @kernel.Thm, x235 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x234, x235))(x236, x237)
    }
  })
  let t240 = (fn(x225 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x225
    (x233 : @tactics.Goal) => @ssreflect.use_arg_then2(("can", @list.List([])), fn(x227 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x227
      (x232 : @tactics.Goal) => @ssreflect.use_arg_then2(("x2", @list.List([])), fn(x229 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x229
        (x231 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x231)
      }, x232)
    }, x233)
  })((x239 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t238, x239))
  let t223 = @ssreflect.thm_tac(fn(x221 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x222 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x219 : @kernel.Thm, x220 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x219, x220))(x221, x222)
    }
  })
  let t247 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x210 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x210
    (x218 : @tactics.Goal) => @ssreflect.use_arg_then2(("can", @list.List([])), fn(x212 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x212
      (x217 : @tactics.Goal) => @ssreflect.use_arg_then2(("x1", @list.List([])), fn(x214 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x214
        (x216 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x216)
      }, x217)
    }, x218)
  })((x224 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t223, x224)), t240), (x246 : @tactics.Goal) => @ssreflect.use_arg_then2(("f_eq", @list.List([])), t245, x246)), @ssreflect.done_tac)
  let t209 = @ssreflect.move_(@list.List(["f_eq"]))
  let t208 = @ssreflect.move_(@list.List(["x2"]))
  let t207 = @ssreflect.move_(@list.List(["x1"]))
  let t206 = @ssreflect.move_(@list.List(["can"]))
  let t204 = @ssreflect.thm_tac(fn(x202 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x203 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x200 : @kernel.Thm, x201 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x200, x201))(x202, x203)
    }
  })
  let t198 = @ssreflect.thm_tac(fn(x196 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x197 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x194 : @kernel.Thm, x195 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x194, x195))(x196, x197)
    }
  })
  let t248 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x199 : @tactics.Goal) => @ssreflect.use_arg_then2(("cancel", @list.List([thm_store.get("cancel")])), t198, x199), (x205 : @tactics.Goal) => @ssreflect.use_arg_then2(("injective", @list.List([thm_store.get("injective")])), t204, x205)), t206), t207), t208), t209), t247])
  thm_store.set("can_inj", @sections.section_proof(@list.List(["g"]), @term_syntax.parse_term("cancel((f : (_) -> _), (g : (_) -> _)) → injective(f)"), t248))
}

///|
/// canLR
fn step_28() -> Unit raise {
  let t263 = @ssreflect.conv_thm_tac((x256 : @tactics.ThmTactic) => @tactics.disch_then(x256), @ssreflect.thm_tac(fn(x261 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x262 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x259 : @kernel.Thm, x260 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x259, x260))(x261, x262)
    }
  }))
  let t255 = @ssreflect.move_(@list.List(["can"]))
  let t253 = @ssreflect.thm_tac(fn(x251 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x252 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x249 : @kernel.Thm, x250 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x249, x250))(x251, x252)
    }
  })
  let t264 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x254 : @tactics.Goal) => @ssreflect.use_arg_then2(("cancel", @list.List([thm_store.get("cancel")])), t253, x254), t255), t263), @ssreflect.done_tac)])
  thm_store.set("canLR", @sections.section_proof(@list.List(["g", "x", "y"]), @term_syntax.parse_term("cancel((f : (_) -> _), (g : (_) -> _)) → (x : _) == f((y : _)) → g(x) == y"), t264))
}

///|
/// canRL
fn step_29() -> Unit raise {
  let t279 = @ssreflect.thm_tac(fn(x277 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x278 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x275 : @kernel.Thm, x276 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x275, x276))(x277, x278)
    }
  })
  let t281 = @ssreflect.conv_thm_tac((x272 : @tactics.ThmTactic) => @tactics.disch_then(x272), (x280 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t279, x280))
  let t271 = @ssreflect.move_(@list.List(["can"]))
  let t269 = @ssreflect.thm_tac(fn(x267 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x268 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x265 : @kernel.Thm, x266 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x265, x266))(x267, x268)
    }
  })
  let t282 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x270 : @tactics.Goal) => @ssreflect.use_arg_then2(("cancel", @list.List([thm_store.get("cancel")])), t269, x270), t271), t281), @ssreflect.done_tac)])
  thm_store.set("canRL", @sections.section_proof(@list.List(["g", "x", "y"]), @term_syntax.parse_term("cancel((f : (_) -> _), (g : (_) -> _)) → f((x : _)) == (y : _) → x == g(y)"), t282))
}

///|
/// can_pcan
fn step_30() -> Unit raise {
  thm_store.set("can_pcan#v1", @sections.finalize_theorem(thm_store.get("can_pcan")))
}

///|
/// pcan_inj
fn step_31() -> Unit raise {
  thm_store.set("pcan_inj#v1", @sections.finalize_theorem(thm_store.get("pcan_inj")))
}

///|
/// can_inj
fn step_32() -> Unit raise {
  thm_store.set("can_inj#v1", @sections.finalize_theorem(thm_store.get("can_inj")))
}

///|
/// canLR
fn step_33() -> Unit raise {
  thm_store.set("canLR#v1", @sections.finalize_theorem(thm_store.get("canLR")))
}

///|
/// canRL
fn step_34() -> Unit raise {
  thm_store.set("canRL#v1", @sections.finalize_theorem(thm_store.get("canRL")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:127
fn step_35() -> Unit raise {
  @sections.end_section("Injections")
}

///|
/// some_inj
fn step_36() -> Unit raise {
  let t295 = (fn(x289 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x289
    arg_tac(@ssreflect.ArgType::Arg_theorem(@ind_types.injectivity("option")))
  })(@ssreflect.thm_tac(fn(x293 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x294 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x291 : @kernel.Thm, x292 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x291, x292))(x293, x294)
    }
  }))
  let t287 = @ssreflect.thm_tac(fn(x285 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x286 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x283 : @kernel.Thm, x284 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x283, x284))(x285, x286)
    }
  })
  let t296 = @list.List([@tactics.then_tac(@tactics.then_tac((x288 : @tactics.Goal) => @ssreflect.use_arg_then2(("injective", @list.List([thm_store.get("injective")])), t287, x288), t295), @ssreflect.done_tac)])
  thm_store.set("some_inj", @sections.section_proof(@list.List([]), @term_syntax.parse_term("(injective : ((_) -> Option[_]) -> Bool)((SOME : (_) -> Option[_]))"), t296))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:137
fn step_37() -> Unit raise {
  @sections.begin_section("InjectionsTheory")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:138
fn step_38() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("f", @term_syntax.parse_type("(B) -> A")))
  @sections.add_section_var(@kernel.mk_var("g", @term_syntax.parse_type("(B) -> A")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:139
fn step_39() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("h", @term_syntax.parse_type("(C) -> B")))
}

///|
/// inj_id
fn step_40() -> Unit raise {
  let t307 = @ssreflect.thm_tac(fn(x305 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x306 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x303 : @kernel.Thm, x304 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x303, x304))(x305, x306)
    }
  })
  let t309 = @ssreflect.repeat_tactic(1L, 9L, (x308 : @tactics.Goal) => @ssreflect.use_arg_then2(("I_THM", @list.List([@trivia.thm("I_THM")])), t307, x308))
  let t301 = @ssreflect.thm_tac(fn(x299 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x300 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x297 : @kernel.Thm, x298 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x297, x298))(x299, x300)
    }
  })
  let t310 = @list.List([@tactics.then_tac(@tactics.then_tac((x302 : @tactics.Goal) => @ssreflect.use_arg_then2(("injective", @list.List([thm_store.get("injective")])), t301, x302), t309), @ssreflect.done_tac)])
  thm_store.set("inj_id", @sections.section_proof(@list.List([]), @term_syntax.parse_term("(injective : ((_) -> _) -> Bool)((I : (_) -> _))"), t310))
}

///|
/// inj_can_sym
fn step_41() -> Unit raise {
  let t335 = @ssreflect.thm_tac(fn(x333 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x334 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x331 : @kernel.Thm, x332 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x331, x332))(x333, x334)
    }
  })
  let t330 = @tactics.disch_then(fn(x328 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x329 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x328, x329)
    }
  })
  let t337 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x327 : @tactics.Goal) => @ssreflect.use_arg_then2(("inj", @list.List([])), (x326 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x326), x327), @ssreflect.clear_assumption("inj")), t330), (x336 : @tactics.Goal) => @ssreflect.use_arg_then2(("can1", @list.List([])), t335, x336)), @ssreflect.done_tac)
  let t325 = @ssreflect.move_(@list.List(["x"]))
  let t324 = @ssreflect.move_(@list.List(["inj"]))
  let t323 = @ssreflect.move_(@list.List(["can1"]))
  let t321 = @ssreflect.thm_tac(fn(x319 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x320 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x317 : @kernel.Thm, x318 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x317, x318))(x319, x320)
    }
  })
  let t315 = @ssreflect.thm_tac(fn(x313 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x314 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x311 : @kernel.Thm, x312 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x311, x312))(x313, x314)
    }
  })
  let t338 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(2L, 0L, (x316 : @tactics.Goal) => @ssreflect.use_arg_then2(("cancel", @list.List([thm_store.get("cancel")])), t315, x316)), (x322 : @tactics.Goal) => @ssreflect.use_arg_then2(("injective", @list.List([thm_store.get("injective")])), t321, x322)), t323), t324), t325), t337])
  thm_store.set("inj_can_sym", @sections.section_proof(@list.List(["f'"]), @term_syntax.parse_term("cancel((f : (_) -> _), (f' : (_) -> _)) → injective(f') → cancel(f', f)"), t338))
}

///|
/// inj_comp
fn step_42() -> Unit raise {
  let t372 = @tactics.disch_then(fn(x364 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th_1 = x364
    let t370 = @ssreflect.thm_tac((x369 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th_1, (x366 : @kernel.Thm) => @tactics.mp_tac(x366), x369))
    (x371 : @tactics.Goal) => @ssreflect.use_arg_then2(("inj_h", @list.List([])), t370, x371)
  })
  let t373 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.beta_tac, @tactics.disch_then(fn(x356 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x356
    let t362 = @ssreflect.thm_tac((x361 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x358 : @kernel.Thm) => @tactics.mp_tac(x358), x361))
    (x363 : @tactics.Goal) => @ssreflect.use_arg_then2(("inj_f", @list.List([])), t362, x363)
  })), t372), @ssreflect.done_tac)
  let t355 = @ssreflect.move_(@list.List(["x2"]))
  let t354 = @ssreflect.move_(@list.List(["x1"]))
  let t353 = @ssreflect.move_(@list.List(["inj_h"]))
  let t352 = @ssreflect.move_(@list.List(["inj_f"]))
  let t349 = @ssreflect.thm_tac(fn(x347 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x348 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x345 : @kernel.Thm, x346 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x345, x346))(x347, x348)
    }
  })
  let t351 = @ssreflect.repeat_tactic(2L, 0L, (x350 : @tactics.Goal) => @ssreflect.use_arg_then2(("o_THM", @list.List([@trivia.thm("o_THM")])), t349, x350))
  let t343 = @ssreflect.thm_tac(fn(x341 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x342 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x339 : @kernel.Thm, x340 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x339, x340))(x341, x342)
    }
  })
  let t374 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(3L, 0L, (x344 : @tactics.Goal) => @ssreflect.use_arg_then2(("injective", @list.List([thm_store.get("injective")])), t343, x344)), t351), t352), t353), t354), t355), t373])
  thm_store.set("inj_comp", @sections.section_proof(@list.List([]), @term_syntax.parse_term("injective((f : (_) -> _)) → injective((h : (_) -> _)) → injective(o(f, h))"), t374))
}

///|
/// can_comp
fn step_43() -> Unit raise {
  let t390 = @ssreflect.move_(@list.List(["x"]))
  let t389 = @ssreflect.move_(@list.List(["h_can"]))
  let t388 = @ssreflect.move_(@list.List(["f_can"]))
  let t385 = @ssreflect.thm_tac(fn(x383 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x384 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x381 : @kernel.Thm, x382 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x381, x382))(x383, x384)
    }
  })
  let t387 = @ssreflect.repeat_tactic(2L, 0L, (x386 : @tactics.Goal) => @ssreflect.use_arg_then2(("o_THM", @list.List([@trivia.thm("o_THM")])), t385, x386))
  let t379 = @ssreflect.thm_tac(fn(x377 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x378 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x375 : @kernel.Thm, x376 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x375, x376))(x377, x378)
    }
  })
  let t391 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(3L, 0L, (x380 : @tactics.Goal) => @ssreflect.use_arg_then2(("cancel", @list.List([thm_store.get("cancel")])), t379, x380)), t387), t388), t389), t390), @ssreflect.done_tac)])
  thm_store.set("can_comp", @sections.section_proof(@list.List(["f'", "h'"]), @term_syntax.parse_term("cancel((f : (_) -> _), (f' : (_) -> _)) → cancel((h : (_) -> _), (h' : (_) -> _)) → cancel(o(f, h), o(h', f'))"), t391))
}

///|
/// pcan_pcomp
fn step_44() -> Unit raise {
  let t428 = @ssreflect.thm_tac(fn(x426 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x427 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x424 : @kernel.Thm, x425 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x424, x425))(x426, x427)
    }
  })
  let t422 = @ssreflect.thm_tac(fn(x420 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x421 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x418 : @kernel.Thm, x419 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x418, x419))(x420, x421)
    }
  })
  let t430 = @tactics.then_tac((x423 : @tactics.Goal) => @ssreflect.use_arg_then2(("obind", @list.List([thm_store.get("obind")])), t422, x423), (x429 : @tactics.Goal) => @ssreflect.use_arg_then2(("oapp", @list.List([thm_store.get("oapp")])), t428, x429))
  let t417 = @ssreflect.conv_thm_tac((x410 : @tactics.ThmTactic) => @tactics.disch_then(x410), @ssreflect.thm_tac(fn(x415 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x416 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x413 : @kernel.Thm, x414 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x413, x414))(x415, x416)
    }
  }))
  let t408 = @ssreflect.thm_tac(fn(x406 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x407 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x404 : @kernel.Thm, x405 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x404, x405))(x406, x407)
    }
  })
  let t402 = @ssreflect.thm_tac(fn(x400 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x401 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x398 : @kernel.Thm, x399 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x398, x399))(x400, x401)
    }
  })
  let t396 = @ssreflect.thm_tac(fn(x394 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x395 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x392 : @kernel.Thm, x393 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x392, x393))(x394, x395)
    }
  })
  let t431 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(3L, 0L, (x397 : @tactics.Goal) => @ssreflect.use_arg_then2(("pcancel", @list.List([thm_store.get("pcancel")])), t396, x397)), (x403 : @tactics.Goal) => @ssreflect.use_arg_then2(("pcomp", @list.List([thm_store.get("pcomp")])), t402, x403)), (x409 : @tactics.Goal) => @ssreflect.use_arg_then2(("o_THM", @list.List([@trivia.thm("o_THM")])), t408, x409)), t417), t430), @ssreflect.done_tac)])
  thm_store.set("pcan_pcomp", @sections.section_proof(@list.List(["f'", "h'"]), @term_syntax.parse_term("pcancel((f : (_) -> _), (f' : (_) -> Option[_])) → pcancel((h : (_) -> _), (h' : (_) -> Option[_])) → pcancel(o(f, h), pcomp(h', f'))"), t431))
}

///|
/// eq_inj
fn step_45() -> Unit raise {
  let t446 = @ssreflect.thm_tac(fn(x444 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x445 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x442 : @kernel.Thm, x443 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x442, x443))(x444, x445)
    }
  })
  let t448 = @ssreflect.conv_thm_tac((x439 : @tactics.ThmTactic) => @tactics.disch_then(x439), (x447 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t446, x447))
  let t438 = @ssreflect.move_(@list.List(["inj"]))
  let t436 = @ssreflect.thm_tac(fn(x434 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x435 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x432 : @kernel.Thm, x433 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x432, x433))(x434, x435)
    }
  })
  let t449 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x437 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_ext", @list.List([thm_store.get("eq_ext")])), t436, x437), t438), t448), @ssreflect.done_tac)])
  thm_store.set("eq_inj", @sections.section_proof(@list.List([]), @term_syntax.parse_term("injective((f : (_) -> _)) → (∀ x : _, f(x) == (g : (_) -> _)(x)) → injective(g)"), t449))
}

///|
/// eq_can
fn step_46() -> Unit raise {
  let t474 = @ssreflect.thm_tac(fn(x472 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x473 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x470 : @kernel.Thm, x471 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x470, x471))(x472, x473)
    }
  })
  let t476 = @ssreflect.conv_thm_tac((x467 : @tactics.ThmTactic) => @tactics.disch_then(x467), (x475 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t474, x475))
  let t464 = @ssreflect.thm_tac(fn(x462 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x463 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x460 : @kernel.Thm, x461 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x460, x461))(x462, x463)
    }
  })
  let t466 = @ssreflect.conv_thm_tac((x457 : @tactics.ThmTactic) => @tactics.disch_then(x457), (x465 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t464, x465))
  let t456 = @ssreflect.move_(@list.List(["can"]))
  let t454 = @ssreflect.thm_tac(fn(x452 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x453 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x450 : @kernel.Thm, x451 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x450, x451))(x452, x453)
    }
  })
  let t477 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x455 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_ext", @list.List([thm_store.get("eq_ext")])), t454, x455)), t456), t466), t476), @ssreflect.done_tac)])
  thm_store.set("eq_can", @sections.section_proof(@list.List(["f'", "g'"]), @term_syntax.parse_term("cancel((f : (_) -> _), (f' : (_) -> _)) → (∀ x : _, f(x) == (g : (_) -> _)(x)) → (∀ x : _, f'(x) == (g' : (_) -> _)(x)) → cancel(g, g')"), t477))
}

///|
/// inj_can_eq
fn step_47() -> Unit raise {
  let t506 = @tactics.disch_then(fn(x504 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x505 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x504, x505)
    }
  })
  let t507 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x503 : @tactics.Goal) => @ssreflect.use_arg_then2(("inj", @list.List([])), (x502 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x502), x503), @ssreflect.clear_assumption("inj")), t506), @ssreflect.done_tac)
  let t500 = @ssreflect.move_(@list.List(["x"]))
  let t497 = @ssreflect.thm_tac(fn(x495 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x496 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x493 : @kernel.Thm, x494 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x493, x494))(x495, x496)
    }
  })
  let t501 = @tactics.then_tac((x499 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_ext", @list.List([thm_store.get("eq_ext")])), (x498 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t497, x498), x499), t500)
  let t492 = @ssreflect.move_(@list.List(["g_can"]))
  let t491 = @ssreflect.move_(@list.List(["inj"]))
  let t490 = @ssreflect.move_(@list.List(["f_can"]))
  let t488 = @ssreflect.thm_tac(fn(x486 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x487 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x484 : @kernel.Thm, x485 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x484, x485))(x486, x487)
    }
  })
  let t482 = @ssreflect.thm_tac(fn(x480 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x481 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x478 : @kernel.Thm, x479 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x478, x479))(x480, x481)
    }
  })
  let t508 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(2L, 0L, (x483 : @tactics.Goal) => @ssreflect.use_arg_then2(("cancel", @list.List([thm_store.get("cancel")])), t482, x483)), (x489 : @tactics.Goal) => @ssreflect.use_arg_then2(("injective", @list.List([thm_store.get("injective")])), t488, x489)), t490), t491), t492), t501), t507])
  thm_store.set("inj_can_eq", @sections.section_proof(@list.List(["f'"]), @term_syntax.parse_term("cancel((f : (_) -> _), (f' : (_) -> _)) → injective(f') → cancel((g : (_) -> _), f') → f == g"), t508))
}

///|
/// inj_id
fn step_48() -> Unit raise {
  thm_store.set("inj_id#v1", @sections.finalize_theorem(thm_store.get("inj_id")))
}

///|
/// inj_can_sym
fn step_49() -> Unit raise {
  thm_store.set("inj_can_sym#v1", @sections.finalize_theorem(thm_store.get("inj_can_sym")))
}

///|
/// inj_comp
fn step_50() -> Unit raise {
  thm_store.set("inj_comp#v1", @sections.finalize_theorem(thm_store.get("inj_comp")))
}

///|
/// can_comp
fn step_51() -> Unit raise {
  thm_store.set("can_comp#v1", @sections.finalize_theorem(thm_store.get("can_comp")))
}

///|
/// pcan_pcomp
fn step_52() -> Unit raise {
  thm_store.set("pcan_pcomp#v1", @sections.finalize_theorem(thm_store.get("pcan_pcomp")))
}

///|
/// eq_inj
fn step_53() -> Unit raise {
  thm_store.set("eq_inj#v1", @sections.finalize_theorem(thm_store.get("eq_inj")))
}

///|
/// eq_can
fn step_54() -> Unit raise {
  thm_store.set("eq_can#v1", @sections.finalize_theorem(thm_store.get("eq_can")))
}

///|
/// inj_can_eq
fn step_55() -> Unit raise {
  thm_store.set("inj_can_eq#v1", @sections.finalize_theorem(thm_store.get("inj_can_eq")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:209
fn step_56() -> Unit raise {
  @sections.end_section("InjectionsTheory")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:212
fn step_57() -> Unit raise {
  @sections.begin_section("Bijections")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:213
fn step_58() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("f", @term_syntax.parse_type("(B) -> A")))
}

///|
/// bijective
fn step_59() -> Unit raise {
  thm_store.set("bijective", @pair.new_definition(@term_syntax.parse_term("(bijective : ((_) -> _) -> Bool)((f : (_) -> _)) == (∃ g : (_) -> _, cancel(f, g) && cancel(g, f))")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:215
fn step_60() -> Unit raise {
  @sections.add_section_hyp("bijf", @term_syntax.parse_term("bijective((f : (_) -> _))"))
}

///|
/// bij_inj
fn step_61() -> Unit raise {
  let t533 = @ssreflect.conv_thm_tac((x526 : @tactics.ThmTactic) => @tactics.disch_then(x526), @ssreflect.thm_tac(fn(x531 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x532 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x529 : @kernel.Thm, x530 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x529, x530))(x531, x532)
    }
  }))
  let t534 = @tactics.then_tac(@ssreflect.case, @tactics.then_tac(@tactics.disch_then(fn(x518 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x518
    let t524 = @ssreflect.thm_tac((x523 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x520 : @kernel.Thm) => @tactics.mp_tac(x520), x523))
    (x525 : @tactics.Goal) => @ssreflect.use_arg_then2(("can_inj", @list.List([thm_store.get("can_inj#v1")])), t524, x525)
  }), t533))
  let t517 = @tactics.then_tac(@ssreflect.case, @ssreflect.move_(@list.List(["g"])))
  let t515 = @ssreflect.thm_tac(fn(x513 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x514 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x511 : @kernel.Thm, x512 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x511, x512))(x513, x514)
    }
  })
  let t535 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x516 : @tactics.Goal) => @ssreflect.use_arg_then2(("bijective", @list.List([thm_store.get("bijective")])), t515, x516), @tactics.all_tac), t517), t534)
  let t536 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x510 : @tactics.Goal) => @ssreflect.use_arg_then2(("bijf", @list.List([])), (x509 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x509), x510), @ssreflect.clear_assumption("bijf")), @tactics.beta_tac), t535), @ssreflect.done_tac)])
  thm_store.set("bij_inj", @sections.section_proof(@list.List([]), @term_syntax.parse_term("injective((f : (_) -> _))"), t536))
}

///|
/// bij_can_sym
fn step_62() -> Unit raise {
  let t602 = @ssreflect.thm_tac(fn(x600 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x601 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x598 : @kernel.Thm, x599 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x598, x599))(x600, x601)
    }
  })
  let t596 = @ssreflect.thm_tac(fn(x594 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x595 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x592 : @kernel.Thm, x593 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x592, x593))(x594, x595)
    }
  })
  let t604 = @tactics.then_tac(@tactics.then_tac((fn(x583 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x583
    (x591 : @tactics.Goal) => @ssreflect.use_arg_then2(("fg", @list.List([])), fn(x585 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_1 = x585
      (x590 : @tactics.Goal) => @ssreflect.use_arg_then2(("x", @list.List([])), fn(x587 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_1 = x587
        (x589 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_1, snd_arg_1, x589)
      }, x590)
    }, x591)
  })((x597 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t596, x597)), (x603 : @tactics.Goal) => @ssreflect.use_arg_then2(("f'f", @list.List([])), t602, x603)), @ssreflect.done_tac)
  let t581 = @ssreflect.move_(@list.List(["x"]))
  let t580 = @ssreflect.move_(@list.List(["f'f"]))
  let t579 = @ssreflect.move_(@list.List(["fg"]))
  let t578 = @ssreflect.move_(@list.List(["gf"]))
  let t576 = @ssreflect.thm_tac(fn(x574 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x575 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x572 : @kernel.Thm, x573 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x572, x573))(x574, x575)
    }
  })
  let t582 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(1L, 9L, (x577 : @tactics.Goal) => @ssreflect.use_arg_then2(("cancel", @list.List([thm_store.get("cancel")])), t576, x577)), t578), t579), t580), t581)
  let t570 = @tactics.then_tac(@ssreflect.case, @tactics.all_tac)
  let t569 = @tactics.then_tac(@ssreflect.case, @ssreflect.move_(@list.List(["g"])))
  let t567 = @ssreflect.thm_tac(fn(x565 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x566 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x563 : @kernel.Thm, x564 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x563, x564))(x565, x566)
    }
  })
  let t571 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x568 : @tactics.Goal) => @ssreflect.use_arg_then2(("bijective", @list.List([thm_store.get("bijective")])), t567, x568), @tactics.all_tac), t569), t570)
  let t605 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x562 : @tactics.Goal) => @ssreflect.use_arg_then2(("bijf", @list.List([])), (x561 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x561), x562), @ssreflect.clear_assumption("bijf")), @tactics.beta_tac), t571), t582)
  let t559 = (fn(x545 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x545
    @ssreflect.conv_thm_tac((x547 : @tactics.ThmTactic) => @tactics.disch_then(x547), fn(x550 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x550
      (x555 : @tactics.Goal) => @ssreflect.use_arg_then2(("bij_inj", @list.List([thm_store.get("bij_inj")])), fn(x552 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x552
        (x554 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x554)
      }, x555)
    })
  })(@ssreflect.thm_tac((x556 : @kernel.Thm) => @tactics.mp_tac(x556)))
  let t560 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x537 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x537
    let t543 = @ssreflect.thm_tac((x542 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x539 : @kernel.Thm) => @tactics.mp_tac(x539), x542))
    (x544 : @tactics.Goal) => @ssreflect.use_arg_then2(("inj_can_sym", @list.List([thm_store.get("inj_can_sym#v1")])), t543, x544)
  }), @tactics.beta_tac), t559), @ssreflect.done_tac)
  let t606 = @list.List([@ssreflect.thenl_first(@ssreflect.split_tac)(t560), t605, t604])
  thm_store.set("bij_can_sym", @sections.section_proof(@list.List(["f'"]), @term_syntax.parse_term("cancel((f' : (_) -> _), (f : (_) -> _)) == cancel(f, f')"), t606))
}

///|
/// bij_can_eq
fn step_63() -> Unit raise {
  let t657 = @tactics.then_tac(@tactics.then_tac((fn(x631 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x631
    (fn(x633 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_2 = x633
      (fn(x635 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_3 = x635
        (x643 : @tactics.Goal) => @ssreflect.use_arg_then2(("inj_can_eq", @list.List([thm_store.get("inj_can_eq#v1")])), fn(x637 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_1 = x637
          (x642 : @tactics.Goal) => @ssreflect.use_arg_then2(("can1", @list.List([])), fn(x639 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg_1 = x639
            (x641 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_1, snd_arg_1, x641)
          }, x642)
        }, x643)
      })(fn(x644 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg_2 = x644
        (x649 : @tactics.Goal) => @ssreflect.use_arg_then2(("bij_inj", @list.List([thm_store.get("bij_inj")])), fn(x646 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_2 = x646
          (x648 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_2, snd_arg_2, x648)
        }, x649)
      })
    })(fn(x650 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_3 = x650
      (x655 : @tactics.Goal) => @ssreflect.use_arg_then2(("can2", @list.List([])), fn(x652 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x652
        (x654 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_3, snd_arg_3, x654)
      }, x655)
    })
  })((x656 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x656)), @tactics.beta_tac), @ssreflect.done_tac)
  let t630 = @ssreflect.move_(@list.List(["can2"]))
  let t629 = @ssreflect.move_(@list.List(["can1"]))
  let t626 = @ssreflect.thm_tac(fn(x624 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x625 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x622 : @kernel.Thm, x623 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x622, x623))(x624, x625)
    }
  })
  let t620 = @ssreflect.thm_tac(fn(x618 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x619 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x616 : @kernel.Thm, x617 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x616, x617))(x618, x619)
    }
  })
  let t658 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x607 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac = x607
    (x615 : @tactics.Goal) => @ssreflect.use_arg_then2(("bij_can_sym", @list.List([thm_store.get("bij_can_sym")])), fn(x609 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg = x609
      (x614 : @tactics.Goal) => @ssreflect.use_arg_then2(("f''", @list.List([])), fn(x611 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg = x611
        (x613 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac, fst_arg, snd_arg, x613)
      }, x614)
    }, x615)
  })((x621 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t620, x621)), (x628 : @tactics.Goal) => @ssreflect.use_arg_then2(("bij_can_sym", @list.List([thm_store.get("bij_can_sym")])), (x627 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t626, x627), x628)), t629), t630), t657])
  thm_store.set("bij_can_eq", @sections.section_proof(@list.List(["f'", "f''"]), @term_syntax.parse_term("cancel((f : (_) -> _), (f' : (_) -> _)) → cancel(f, (f'' : (_) -> _)) → f' == f''"), t658))
}

///|
/// bij_inj
fn step_64() -> Unit raise {
  thm_store.set("bij_inj#v1", @sections.finalize_theorem(thm_store.get("bij_inj")))
}

///|
/// bij_can_sym
fn step_65() -> Unit raise {
  thm_store.set("bij_can_sym#v1", @sections.finalize_theorem(thm_store.get("bij_can_sym")))
}

///|
/// bij_can_eq
fn step_66() -> Unit raise {
  thm_store.set("bij_can_eq#v1", @sections.finalize_theorem(thm_store.get("bij_can_eq")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:245
fn step_67() -> Unit raise {
  @sections.end_section("Bijections")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:248
fn step_68() -> Unit raise {
  @sections.begin_section("BijectionsTheory")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:249
fn step_69() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("f", @term_syntax.parse_type("(BB) -> AA")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:250
fn step_70() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("h", @term_syntax.parse_type("(CC) -> BB")))
}

///|
/// eq_bij
fn step_71() -> Unit raise {
  let t674 = @ssreflect.thm_tac(fn(x672 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x673 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x670 : @kernel.Thm, x671 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x670, x671))(x672, x673)
    }
  })
  let t676 = @ssreflect.conv_thm_tac((x667 : @tactics.ThmTactic) => @tactics.disch_then(x667), (x675 : @ssreflect.ArgType) => @ssreflect.gsym_then_v1(t674, x675))
  let t666 = @ssreflect.move_(@list.List(["g"]))
  let t665 = @ssreflect.move_(@list.List(["bij"]))
  let t663 = @ssreflect.thm_tac(fn(x661 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x662 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x659 : @kernel.Thm, x660 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x659, x660))(x661, x662)
    }
  })
  let t677 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x664 : @tactics.Goal) => @ssreflect.use_arg_then2(("eq_ext", @list.List([thm_store.get("eq_ext")])), t663, x664), t665), t666), t676), @ssreflect.done_tac)])
  thm_store.set("eq_bij", @sections.section_proof(@list.List([]), @term_syntax.parse_term("bijective((f : (_) -> _)) → (∀ g : (_) -> _, (∀ x : _, f(x) == g(x)) → bijective(g))"), t677))
}

///|
/// bij_comp
fn step_72() -> Unit raise {
  let t795 = @tactics.disch_then(fn(x793 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x794 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x793, x794)
    }
  })
  let t796 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x779 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac_10 = x779
    @ssreflect.conv_thm_tac((x781 : @tactics.ThmTactic) => @tactics.disch_then(x781), fn(x784 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_9 = x784
      (x789 : @tactics.Goal) => @ssreflect.use_arg_then2(("can_rh", @list.List([])), fn(x786 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_9 = x786
        (x788 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_10, fst_arg_9, snd_arg_9, x788)
      }, x789)
    })
  })(@ssreflect.thm_tac((x790 : @kernel.Thm) => @tactics.mp_tac(x790))), @tactics.beta_tac), t795), @ssreflect.done_tac)
  let t797 = @tactics.then_tac((fn(x745 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_6 = x745
    (fn(x747 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_7 = x747
      (fn(x749 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_8 = x749
        (fn(x751 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
          let arg_tac_9 = x751
          (x759 : @tactics.Goal) => @ssreflect.use_arg_then2(("can_comp", @list.List([thm_store.get("can_comp#v1")])), fn(x753 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let fst_arg_5 = x753
            (x758 : @tactics.Goal) => @ssreflect.use_arg_then2(("r", @list.List([])), fn(x755 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let snd_arg_5 = x755
              (x757 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_9, fst_arg_5, snd_arg_5, x757)
            }, x758)
          }, x759)
        })(fn(x760 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_6 = x760
          (x765 : @tactics.Goal) => @ssreflect.use_arg_then2(("g", @list.List([])), fn(x762 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg_6 = x762
            (x764 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_8, fst_arg_6, snd_arg_6, x764)
          }, x765)
        })
      })(fn(x766 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg_7 = x766
        (x771 : @tactics.Goal) => @ssreflect.use_arg_then2(("h", @list.List([])), fn(x768 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_7 = x768
          (x770 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_7, fst_arg_7, snd_arg_7, x770)
        }, x771)
      })
    })(fn(x772 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_8 = x772
      (x777 : @tactics.Goal) => @ssreflect.use_arg_then2(("f", @list.List([])), fn(x774 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_8 = x774
        (x776 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_6, fst_arg_8, snd_arg_8, x776)
      }, x777)
    })
  })((x778 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x778)), @tactics.beta_tac)
  let t744 = @tactics.disch_then(fn(x742 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x743 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.apply_tac(x742, x743)
    }
  })
  let t798 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac((fn(x728 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac_5 = x728
    @ssreflect.conv_thm_tac((x730 : @tactics.ThmTactic) => @tactics.disch_then(x730), fn(x733 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_4 = x733
      (x738 : @tactics.Goal) => @ssreflect.use_arg_then2(("can_fg", @list.List([])), fn(x735 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_4 = x735
        (x737 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_5, fst_arg_4, snd_arg_4, x737)
      }, x738)
    })
  })(@ssreflect.thm_tac((x739 : @kernel.Thm) => @tactics.mp_tac(x739))), @tactics.beta_tac), t744), @ssreflect.done_tac)
  let t799 = @tactics.then_tac((fn(x694 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
    let arg_tac_1 = x694
    (fn(x696 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
      let arg_tac_2 = x696
      (fn(x698 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
        let arg_tac_3 = x698
        (fn(x700 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) {
          let arg_tac_4 = x700
          (x708 : @tactics.Goal) => @ssreflect.use_arg_then2(("can_comp", @list.List([thm_store.get("can_comp#v1")])), fn(x702 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let fst_arg = x702
            (x707 : @tactics.Goal) => @ssreflect.use_arg_then2(("f", @list.List([])), fn(x704 : @ssreflect.ArgType) -> (@tactics.Tactic) {
              let snd_arg = x704
              (x706 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_4, fst_arg, snd_arg, x706)
            }, x707)
          }, x708)
        })(fn(x709 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let fst_arg_1 = x709
          (x714 : @tactics.Goal) => @ssreflect.use_arg_then2(("h", @list.List([])), fn(x711 : @ssreflect.ArgType) -> (@tactics.Tactic) {
            let snd_arg_1 = x711
            (x713 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_3, fst_arg_1, snd_arg_1, x713)
          }, x714)
        })
      })(fn(x715 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let fst_arg_2 = x715
        (x720 : @tactics.Goal) => @ssreflect.use_arg_then2(("g", @list.List([])), fn(x717 : @ssreflect.ArgType) -> (@tactics.Tactic) {
          let snd_arg_2 = x717
          (x719 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_2, fst_arg_2, snd_arg_2, x719)
        }, x720)
      })
    })(fn(x721 : @ssreflect.ArgType) -> (@tactics.Tactic) {
      let fst_arg_3 = x721
      (x726 : @tactics.Goal) => @ssreflect.use_arg_then2(("r", @list.List([])), fn(x723 : @ssreflect.ArgType) -> (@tactics.Tactic) {
        let snd_arg_3 = x723
        (x725 : @tactics.Goal) => @ssreflect.combine_args_then(arg_tac_1, fst_arg_3, snd_arg_3, x725)
      }, x726)
    })
  })((x727 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x727)), @tactics.beta_tac)
  let t800 = @tactics.then_tac((fn(x690 : (@ssreflect.ArgType) -> (@tactics.Tactic) raise) -> (@tactics.Tactic) raise {
    let arg_tac = x690
    arg_tac(@ssreflect.ArgType::Arg_term(@term_syntax.parse_term("o((r : (_) -> _), (g : (_) -> _))")))
  })(@ssreflect.term_tac(fn(x692 : @kernel.Term) -> (@tactics.Tactic) {
    fn(x693 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.exists_tac(x692, x693)
    }
  })), @ssreflect.split_tac)
  let t687 = @ssreflect.move_(@list.List(["can_rh"]))
  let t688 = @tactics.then_tac(@ssreflect.case, @tactics.then_tac(@ssreflect.move_(@list.List(["can_hr"])), t687))
  let t689 = @tactics.then_tac(@ssreflect.case, @tactics.then_tac(@ssreflect.move_(@list.List(["r"])), t688))
  let t685 = @ssreflect.move_(@list.List(["can_gf"]))
  let t686 = @tactics.then_tac(@ssreflect.case, @tactics.then_tac(@ssreflect.move_(@list.List(["can_fg"])), t685))
  let t684 = @tactics.then_tac(@ssreflect.case, @ssreflect.move_(@list.List(["g"])))
  let t682 = @ssreflect.thm_tac(fn(x680 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x681 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x678 : @kernel.Thm, x679 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x678, x679))(x680, x681)
    }
  })
  let t801 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@ssreflect.repeat_tactic(3L, 0L, (x683 : @tactics.Goal) => @ssreflect.use_arg_then2(("bijective", @list.List([thm_store.get("bijective")])), t682, x683)), @tactics.all_tac), t684), t686), t689), t800, t799, t798, t797, t796])
  thm_store.set("bij_comp", @sections.section_proof(@list.List([]), @term_syntax.parse_term("bijective((f : (_) -> _)) → bijective((h : (_) -> _)) → bijective(o(f, h))"), t801))
}

///|
/// bij_can_bij
fn step_73() -> Unit raise {
  let t827 = @ssreflect.thm_tac(fn(x825 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x826 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x823 : @kernel.Thm, x824 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x823, x824))(x825, x826)
    }
  })
  let t821 = @ssreflect.term_tac(fn(x819 : @kernel.Term) -> (@tactics.Tactic) {
    fn(x820 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.exists_tac(x819, x820)
    }
  })
  let t829 = @tactics.then_tac(@tactics.then_tac((x822 : @tactics.Goal) => @ssreflect.use_arg_then2(("f", @list.List([])), t821, x822), (x828 : @tactics.Goal) => @ssreflect.use_arg_then2(("can_sym", @list.List([])), t827, x828)), @ssreflect.done_tac)
  let t817 = @ssreflect.thm_tac(fn(x815 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x816 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x813 : @kernel.Thm, x814 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x813, x814))(x815, x816)
    }
  })
  let t812 = @ssreflect.move_(@list.List(["can_ff'"]))
  let t811 = @ssreflect.move_(@list.List(["f'"]))
  let t810 = @ssreflect.move_(@list.List(["can_sym"]))
  let t830 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x802 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x802
    let t808 = @ssreflect.thm_tac((x807 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x804 : @kernel.Thm) => @tactics.mp_tac(x804), x807))
    (x809 : @tactics.Goal) => @ssreflect.use_arg_then2(("bij_can_sym", @list.List([thm_store.get("bij_can_sym#v1")])), t808, x809)
  }), @tactics.beta_tac), t810), t811), t812), (x818 : @tactics.Goal) => @ssreflect.use_arg_then2(("bijective", @list.List([thm_store.get("bijective")])), t817, x818)), t829])
  thm_store.set("bij_can_bij", @sections.section_proof(@list.List([]), @term_syntax.parse_term("bijective((f : (_) -> _)) → (∀ f' : (_) -> _, cancel(f, f') → bijective(f'))"), t830))
}

///|
/// eq_bij
fn step_74() -> Unit raise {
  thm_store.set("eq_bij#v1", @sections.finalize_theorem(thm_store.get("eq_bij")))
}

///|
/// bij_comp
fn step_75() -> Unit raise {
  thm_store.set("bij_comp#v1", @sections.finalize_theorem(thm_store.get("bij_comp")))
}

///|
/// bij_can_bij
fn step_76() -> Unit raise {
  thm_store.set("bij_can_bij#v1", @sections.finalize_theorem(thm_store.get("bij_can_bij")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:283
fn step_77() -> Unit raise {
  @sections.end_section("BijectionsTheory")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:286
fn step_78() -> Unit raise {
  @sections.begin_section("Involutions")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:287
fn step_79() -> Unit raise {
  @sections.add_section_var(@kernel.mk_var("f", @term_syntax.parse_type("(A) -> A")))
}

///|
/// involutive
fn step_80() -> Unit raise {
  thm_store.set("involutive", @pair.new_definition(@term_syntax.parse_term("(involutive : ((_) -> _) -> Bool)((f : (_) -> _)) == cancel(f, f)")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:289
fn step_81() -> Unit raise {
  @sections.add_section_hyp("Hf", @term_syntax.parse_term("involutive((f : (_) -> _))"))
}

///|
/// inv_inj
fn step_82() -> Unit raise {
  let t847 = @tactics.disch_then(fn(x839 : @kernel.Thm) -> (@tactics.Tactic) {
    let snd_th = x839
    let t845 = @ssreflect.thm_tac((x844 : @kernel.Thm) => @ssreflect.match_mp_then_v1(snd_th, (x841 : @kernel.Thm) => @tactics.mp_tac(x841), x844))
    (x846 : @tactics.Goal) => @ssreflect.use_arg_then2(("can_inj", @list.List([thm_store.get("can_inj#v1")])), t845, x846)
  })
  let t837 = @ssreflect.thm_tac(fn(x835 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x836 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x833 : @kernel.Thm, x834 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x833, x834))(x835, x836)
    }
  })
  let t848 = @tactics.then_tac((x838 : @tactics.Goal) => @ssreflect.use_arg_then2(("involutive", @list.List([thm_store.get("involutive")])), t837, x838), t847)
  let t849 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x832 : @tactics.Goal) => @ssreflect.use_arg_then2(("Hf", @list.List([])), (x831 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x831), x832), @ssreflect.clear_assumption("Hf")), @tactics.beta_tac), t848), @ssreflect.done_tac)])
  thm_store.set("inv_inj", @sections.section_proof(@list.List([]), @term_syntax.parse_term("injective((f : (_) -> _))"), t849))
}

///|
/// inv_bij
fn step_83() -> Unit raise {
  let t867 = @ssreflect.thm_tac(fn(x865 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x866 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x863 : @kernel.Thm, x864 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x863, x864))(x865, x866)
    }
  })
  let t862 = @tactics.then_tac(@tactics.then_tac((x861 : @tactics.Goal) => @ssreflect.use_arg_then2(("Hf", @list.List([])), (x860 : @ssreflect.ArgType) => @ssreflect.disch_tac(@list.List([]), x860), x861), @ssreflect.clear_assumption("Hf")), @tactics.beta_tac)
  let t858 = @ssreflect.term_tac(fn(x856 : @kernel.Term) -> (@tactics.Tactic) {
    fn(x857 : @tactics.Goal) -> @tactics.Goalstate raise {
      @ssreflect.exists_tac(x856, x857)
    }
  })
  let t854 = @ssreflect.thm_tac(fn(x852 : @kernel.Thm) -> (@tactics.Tactic) {
    fn(x853 : @tactics.Goal) -> @tactics.Goalstate raise {
      ((x850 : @kernel.Thm, x851 : @tactics.Goal) => @ssreflect.new_rewrite(@list.List([]), @list.List([]), x850, x851))(x852, x853)
    }
  })
  let t869 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac((x855 : @tactics.Goal) => @ssreflect.use_arg_then2(("bijective", @list.List([thm_store.get("bijective")])), t854, x855), (x859 : @tactics.Goal) => @ssreflect.use_arg_then2(("f", @list.List([])), t858, x859)), t862), (x868 : @tactics.Goal) => @ssreflect.use_arg_then2(("involutive", @list.List([thm_store.get("involutive")])), t867, x868)), @ssreflect.done_tac)])
  thm_store.set("inv_bij", @sections.section_proof(@list.List([]), @term_syntax.parse_term("bijective((f : (_) -> _))"), t869))
}

///|
/// inv_inj
fn step_84() -> Unit raise {
  thm_store.set("inv_inj#v1", @sections.finalize_theorem(thm_store.get("inv_inj")))
}

///|
/// inv_bij
fn step_85() -> Unit raise {
  thm_store.set("inv_bij#v1", @sections.finalize_theorem(thm_store.get("inv_bij")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:308
fn step_86() -> Unit raise {
  @sections.end_section("Involutions")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:311
fn step_87() -> Unit raise {
  @sections.begin_section("OperationProperties")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:314
fn step_88() -> Unit raise {
  @sections.begin_section("SopTisR")
}

///|
/// left_inverse
fn step_89() -> Unit raise {
  thm_store.set("left_inverse", @pair.new_definition(@term_syntax.parse_term("(left_inverse : (_, (Real) -> Real, (Real, Real) -> _) -> Bool)((e : _), inv, (op : (Real, Real) -> _)) == (∀ x : Real, op(inv(x), x) == e)")))
}

///|
/// right_inverse
fn step_90() -> Unit raise {
  thm_store.set("right_inverse", @pair.new_definition(@term_syntax.parse_term("(right_inverse : (_, (Real) -> Real, (Real, Real) -> _) -> Bool)((e : _), inv, (op : (Real, Real) -> _)) == (∀ x : Real, op(x, inv(x)) == e)")))
}

///|
/// left_injective
fn step_91() -> Unit raise {
  thm_store.set("left_injective", @pair.new_definition(@term_syntax.parse_term("(left_injective : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (∀ x : _, injective((y : _) => op(y, x)))")))
}

///|
/// right_injective
fn step_92() -> Unit raise {
  thm_store.set("right_injective", @pair.new_definition(@term_syntax.parse_term("(right_injective : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (∀ y : _, injective(op(y)))")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:321
fn step_93() -> Unit raise {
  @sections.end_section("SopTisR")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:324
fn step_94() -> Unit raise {
  @sections.begin_section("SopTisS")
}

///|
/// right_id
fn step_95() -> Unit raise {
  thm_store.set("right_id", @pair.new_definition(@term_syntax.parse_term("(right_id : (_, (_, _) -> _) -> Bool)((e : _), (op : (_, _) -> _)) == (∀ x : _, op(x, e) == x)")))
}

///|
/// left_zero
fn step_96() -> Unit raise {
  thm_store.set("left_zero", @pair.new_definition(@term_syntax.parse_term("(left_zero : (_, (_, _) -> _) -> Bool)((z : _), (op : (_, _) -> _)) == (∀ x : _, op(z, x) == z)")))
}

///|
/// right_commutative
fn step_97() -> Unit raise {
  thm_store.set("right_commutative", @pair.new_definition(@term_syntax.parse_term("(right_commutative : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (∀ x : _, ∀ y : _, ∀ z : _, op(op(x, y), z) == op(op(x, z), y))")))
}

///|
/// left_distributive
fn step_98() -> Unit raise {
  thm_store.set("left_distributive", @pair.new_definition(@term_syntax.parse_term("(left_distributive : ((_, _) -> _, (_, _) -> _) -> Bool)((op : (_, _) -> _), (add : (_, _) -> _)) == (∀ x : _, ∀ y : _, ∀ z : _, op(add(x, y), z) == add(op(x, z), op(y, z)))")))
}

///|
/// right_loop
fn step_99() -> Unit raise {
  thm_store.set("right_loop", @pair.new_definition(@term_syntax.parse_term("(right_loop : ((Real) -> Real, (_, Real) -> _) -> Bool)(inv, (op : (_, Real) -> _)) == (∀ y : Real, cancel((x : _) => op(x, y), (x : _) => op(x, inv(y))))")))
}

///|
/// rev_right_loop
fn step_100() -> Unit raise {
  thm_store.set("rev_right_loop", @pair.new_definition(@term_syntax.parse_term("(rev_right_loop : ((Real) -> Real, (_, Real) -> _) -> Bool)(inv, (op : (_, Real) -> _)) == (∀ y : Real, cancel((x : _) => op(x, inv(y)), (x : _) => op(x, y)))")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:337
fn step_101() -> Unit raise {
  @sections.end_section("SopTisS")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:340
fn step_102() -> Unit raise {
  @sections.begin_section("SopTisT")
}

///|
/// left_id
fn step_103() -> Unit raise {
  thm_store.set("left_id", @pair.new_definition(@term_syntax.parse_term("(left_id : (_, (_, _) -> _) -> Bool)((e : _), (op : (_, _) -> _)) == (∀ x : _, op(e, x) == x)")))
}

///|
/// right_zero
fn step_104() -> Unit raise {
  thm_store.set("right_zero", @pair.new_definition(@term_syntax.parse_term("(right_zero : (_, (_, _) -> _) -> Bool)((z : _), (op : (_, _) -> _)) == (∀ x : _, op(x, z) == z)")))
}

///|
/// left_commutative
fn step_105() -> Unit raise {
  thm_store.set("left_commutative", @pair.new_definition(@term_syntax.parse_term("(left_commutative : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (∀ x : _, ∀ y : _, ∀ z : _, op(x, op(y, z)) == op(y, op(x, z)))")))
}

///|
/// right_distributive
fn step_106() -> Unit raise {
  thm_store.set("right_distributive", @pair.new_definition(@term_syntax.parse_term("(right_distributive : ((_, _) -> _, (_, _) -> _) -> Bool)((op : (_, _) -> _), (add : (_, _) -> _)) == (∀ x : _, ∀ y : _, ∀ z : _, op(x, add(y, z)) == add(op(x, y), op(x, z)))")))
}

///|
/// left_loop
fn step_107() -> Unit raise {
  thm_store.set("left_loop", @pair.new_definition(@term_syntax.parse_term("(left_loop : ((Real) -> Real, (Real, _) -> _) -> Bool)(inv, (op : (Real, _) -> _)) == (∀ x : Real, cancel(op(x), op(inv(x))))")))
}

///|
/// rev_left_loop
fn step_108() -> Unit raise {
  thm_store.set("rev_left_loop", @pair.new_definition(@term_syntax.parse_term("(rev_left_loop : ((Real) -> Real, (Real, _) -> _) -> Bool)(inv, (op : (Real, _) -> _)) == (∀ x : Real, cancel(op(inv(x)), op(x)))")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:353
fn step_109() -> Unit raise {
  @sections.end_section("SopTisT")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:356
fn step_110() -> Unit raise {
  @sections.begin_section("SopSisT")
}

///|
/// self_inverse
fn step_111() -> Unit raise {
  thm_store.set("self_inverse", @pair.new_definition(@term_syntax.parse_term("(self_inverse : (_, (_, _) -> _) -> Bool)((e : _), (op : (_, _) -> _)) == (∀ x : _, op(x, x) == e)")))
}

///|
/// commutative
fn step_112() -> Unit raise {
  thm_store.set("commutative", @pair.new_definition(@term_syntax.parse_term("(commutative : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (∀ x : _, ∀ y : _, op(x, y) == op(y, x))")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:361
fn step_113() -> Unit raise {
  @sections.end_section("SopSisT")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:364
fn step_114() -> Unit raise {
  @sections.begin_section("SopSisS")
}

///|
/// idempotent
fn step_115() -> Unit raise {
  thm_store.set("idempotent", @pair.new_definition(@term_syntax.parse_term("(idempotent : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (∀ x : _, op(x, x) == x)")))
}

///|
/// associative
fn step_116() -> Unit raise {
  thm_store.set("associative", @pair.new_definition(@term_syntax.parse_term("(associative : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (∀ x : _, ∀ y : _, ∀ z : _, op(x, op(y, z)) == op(op(x, y), z))")))
}

///|
/// Formal_ineqs/lib/ssrfun.hl:369
fn step_117() -> Unit raise {
  @sections.end_section("SopSisS")
}

///|
/// Formal_ineqs/lib/ssrfun.hl:372
fn step_118() -> Unit raise {
  @sections.end_section("OperationProperties")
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
}

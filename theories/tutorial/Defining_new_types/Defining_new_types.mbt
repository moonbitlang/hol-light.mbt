// Translated from upstream Tutorial/Defining_new_types.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Tutorial/Defining_new_types")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// direction_tybij
fn step_1() -> Unit raise {
  thm_store.set("direction_tybij", @class.new_type_definition("direction", ("mk_dir", "dest_dir"), @meson.meson(@list.List([@Vectors.thm("LEMMA_0")]), @term_syntax.parse_term("∃ x : Cart[Real, 3], !(x == vec(0))"))))
}

///|
/// Tutorial/Defining_new_types.ml:6
fn step_2() -> Unit {
  @printer.parse_as_infix("||", (11L, "right"))
}

///|
/// Tutorial/Defining_new_types.ml:7
fn step_3() -> Unit {
  @printer.parse_as_infix("_|_", (11L, "right"))
}

///|
/// perpdir
fn step_4() -> Unit raise {
  thm_store.set("perpdir", @pair.new_definition(@term_syntax.parse_term("(op_us_bar_us : (Direction, Direction) -> Bool)((x : Direction), (y : Direction)) == orthogonal(dest_dir(x), dest_dir(y))")))
}

///|
/// pardir
fn step_5() -> Unit raise {
  thm_store.set("pardir", @pair.new_definition(@term_syntax.parse_term("(op_bar_bar : (Direction, Direction) -> Bool)((x : Direction), (y : Direction)) == (cross(dest_dir(x), dest_dir(y)) == vec(0))")))
}

///|
/// DIRECTION_CLAUSES
fn step_6() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([thm_store.get("direction_tybij")]))
  thm_store.set("DIRECTION_CLAUSES", @tactics.prove(@term_syntax.parse_term("(∀ x : Direction, (P : (Cart[Real, 3]) -> Bool)(dest_dir(x))) == (∀ x : Cart[Real, 3], !(x == vec(0)) → P(x)) && (∃ x : Direction, P(dest_dir(x))) == (∃ x : Cart[Real, 3], !(x == vec(0)) && P(x))"), t1))
}

///|
/// PARDIR_REFL, PARDIR_SYM, PARDIR_TRANS
fn step_7() -> Unit raise {
  let t3 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("pardir"), thm_store.get("DIRECTION_CLAUSES")])), @Vectors.vec3_tac)
  let t4 = (@term_syntax.parse_term("(∀ x : Direction, op_bar_bar(x, x)) && (∀ x : Direction, ∀ y : Direction, op_bar_bar(x, y) == op_bar_bar(y, x)) && (∀ x : Direction, ∀ y : Direction, ∀ z : Direction, op_bar_bar(x, y) && op_bar_bar(y, z) → op_bar_bar(x, z))"), t3)
  match @bool.conjuncts_rule((fn(x2 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2.0, x2.1)
  })(t4)) {
    More(pardir_refl, tail=More(pardir_sym, tail=More(pardir_trans, tail=Empty))) => {
      thm_store.set("PARDIR_REFL", pardir_refl)
      thm_store.set("PARDIR_SYM", pardir_sym)
      thm_store.set("PARDIR_TRANS", pardir_trans)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:20:4")
  }
}

///|
/// DIRECTION_AXIOM_1
fn step_8() -> Unit raise {
  let t14 = @tactics.pop_assum_list(fn(x13 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s10 = @tactics.mp_tac(x9)
      fn(x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s10(x11)
      }
    })(((x12 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x12))(x13))
  })
  let t8 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t6 = @term_syntax.parse_term("(p' : Cart[Real, 3])")
  let t7 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Cart[Real, 3])"), t6]), @Vectors.thm("NORMAL_EXISTS")))
  let t5 = @tactics.repeat_tac(@tactics.strip_tac)
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("perpdir"), thm_store.get("pardir"), thm_store.get("DIRECTION_CLAUSES")])), t5), t7), t8), t14), @Vectors.vec3_tac)
  thm_store.set("DIRECTION_AXIOM_1", @tactics.prove(@term_syntax.parse_term("∀ p : Direction, ∀ p' : Direction, !op_bar_bar(p, p') → (∃ l : Direction, op_us_bar_us(p, l) && op_us_bar_us(p', l) && (∀ l' : Direction, op_us_bar_us(p, l') && op_us_bar_us(p', l') → op_bar_bar(l', l)))"), t15))
}

///|
/// DIRECTION_AXIOM_2
fn step_9() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([@Vectors.thm("NORMAL_EXISTS"), @vectors.thm("ORTHOGONAL_SYM")]))
  let t17 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("perpdir"), thm_store.get("DIRECTION_CLAUSES")])), t16)
  thm_store.set("DIRECTION_AXIOM_2", @tactics.prove(@term_syntax.parse_term("∀ l : Direction, ∀ l' : Direction, ∃ p : Direction, op_us_bar_us(p, l) && op_us_bar_us(p, l')"), t17))
}

///|
/// DIRECTION_AXIOM_3
fn step_10() -> Unit raise {
  let t21 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(3)")
  let t22 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(2)")
  let t23 = @tactics.map_every(fn(x18 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x18
    let t20 = @simp.rewrite_tac(@list.List([@Vectors.thm("LEMMA_0")]))
    @tactics.then_tac(@rqe_tactics_ext.exists_tac(t), t20)
  }, @list.List([@term_syntax.parse_term("(basis : (Num) -> Cart[Real, 3])(1)"), t22, t21]))
  let t24 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("perpdir"), thm_store.get("pardir"), thm_store.get("DIRECTION_CLAUSES")])), t23), @Vectors.vec3_tac)
  thm_store.set("DIRECTION_AXIOM_3", @tactics.prove(@term_syntax.parse_term("∃ p : Direction, ∃ p' : Direction, ∃ p'' : Direction, !op_bar_bar(p, p') && !op_bar_bar(p', p'') && !op_bar_bar(p, p'') && !(∃ l : Direction, op_us_bar_us(p, l) && op_us_bar_us(p', l) && op_us_bar_us(p'', l))"), t24))
}

///|
/// CROSS_0
fn step_11() -> Unit raise {
  thm_store.set("CROSS_0", @Vectors.vec3_rule(@term_syntax.parse_term("cross((x : Cart[Real, 3]), vec(0)) == vec(0) && cross(vec(0), x) == vec(0)")))
}

///|
/// DIRECTION_AXIOM_4_WEAK
fn step_12() -> Unit raise {
  let t33 = @meson.meson_tac(@list.List([thm_store.get("CROSS_0")]))
  let t34 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s31 = @tactics.mp_tac(x30)
    fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s31(x32)
    }
  }), @Vectors.vec3_tac), t33])
  let t29 = @tactics.subgoal_then(@term_syntax.parse_term("orthogonal(cross((l : Cart[Real, 3]), basis(1)), l) && orthogonal(cross(l, basis(2)), l) && !(cross(cross(l, basis(1)), cross(l, basis(2))) == vec(0)) || orthogonal(cross(l, basis(1)), l) && orthogonal(cross(l, basis(3)), l) && !(cross(cross(l, basis(1)), cross(l, basis(3))) == vec(0)) || orthogonal(cross(l, basis(2)), l) && orthogonal(cross(l, basis(3)), l) && !(cross(cross(l, basis(2)), cross(l, basis(3))) == vec(0))"), fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s27 = @tactics.mp_tac(x26)
    fn(x28 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s27(x28)
    }
  })
  let t25 = @tactics.repeat_tac(@tactics.strip_tac)
  let t35 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DIRECTION_CLAUSES"), thm_store.get("pardir"), thm_store.get("perpdir")])), t25), t29), t34)
  thm_store.set("DIRECTION_AXIOM_4_WEAK", @tactics.prove(@term_syntax.parse_term("∀ l : Direction, ∃ p : Direction, ∃ p' : Direction, !op_bar_bar(p, p') && op_us_bar_us(p, l) && op_us_bar_us(p', l)"), t35))
}

///|
/// ORTHOGONAL_COMBINE
fn step_13() -> Unit raise {
  let t43 = @tactics.pop_assum_list(fn(x42 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s39 = @tactics.mp_tac(x38)
      fn(x40 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s39(x40)
      }
    })(((x41 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x41))(x42))
  })
  let t37 = @rqe_tactics_ext.exists_tac(@term_syntax.parse_term("(a : Cart[Real, 3]) + (b : Cart[Real, 3])"))
  let t36 = @tactics.repeat_tac(@tactics.strip_tac)
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DIRECTION_CLAUSES"), thm_store.get("pardir"), thm_store.get("perpdir")])), t36), t37), t43), @Vectors.vec3_tac)
  thm_store.set("ORTHOGONAL_COMBINE", @tactics.prove(@term_syntax.parse_term("∀ x : Direction, ∀ a : Direction, ∀ b : Direction, op_us_bar_us(a, x) && op_us_bar_us(b, x) && !op_bar_bar(a, b) → (∃ c : Direction, op_us_bar_us(c, x) && !op_bar_bar(a, c) && !op_bar_bar(b, c))"), t44))
}

///|
/// DIRECTION_AXIOM_4
fn step_14() -> Unit raise {
  let t45 = @meson.meson_tac(@list.List([thm_store.get("DIRECTION_AXIOM_4_WEAK"), thm_store.get("ORTHOGONAL_COMBINE")]))
  thm_store.set("DIRECTION_AXIOM_4", @tactics.prove(@term_syntax.parse_term("∀ l : Direction, ∃ p : Direction, ∃ p' : Direction, ∃ p'' : Direction, !op_bar_bar(p, p') && !op_bar_bar(p', p'') && !op_bar_bar(p, p'') && op_us_bar_us(p, l) && op_us_bar_us(p', l) && op_us_bar_us(p'', l)"), t45))
}

///|
/// line_tybij
fn step_15() -> Unit raise {
  let tb = @quot.define_quotient_type("line", ("mk_line", "dest_line"), @term_syntax.parse_term("op_bar_bar"))
  thm_store.set("line_tybij_1", tb.0)
  thm_store.set("line_tybij_2", tb.1)
  line_tybij_c.set(tb)
}

///|
let line_tybij_c : @lib.Cell[(@kernel.Thm, @kernel.Thm)] = @lib.Cell::new("line_tybij")

///|
/// `line_tybij`
pub fn line_tybij() -> (@kernel.Thm, @kernel.Thm) {
  line_tybij_c.get()
}

///|
/// PERPDIR_WELLDEF
fn step_16() -> Unit raise {
  let t46 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("perpdir"), thm_store.get("pardir"), thm_store.get("DIRECTION_CLAUSES")])), @Vectors.vec3_tac)
  thm_store.set("PERPDIR_WELLDEF", @tactics.prove(@term_syntax.parse_term("∀ x : Direction, ∀ y : Direction, ∀ x' : Direction, ∀ y' : Direction, op_bar_bar(x, x') && op_bar_bar(y, y') → op_us_bar_us(x, y) == op_us_bar_us(x', y')"), t46))
}

///|
/// perpl, perpl_th
fn step_17() -> Unit raise {
  let (perpl, perpl_th) = @quot.lift_function(line_tybij().1)((thm_store.get("PARDIR_REFL"), thm_store.get("PARDIR_TRANS")))("perpl")(thm_store.get("PERPDIR_WELLDEF"))
  thm_store.set("perpl", perpl)
  thm_store.set("perpl_th", perpl_th)
}

///|
/// line_lift_thm
fn step_18() -> Unit raise {
  line_lift_thm_c.set(@quot.lift_theorem(line_tybij())((thm_store.get("PARDIR_REFL"), thm_store.get("PARDIR_SYM"), thm_store.get("PARDIR_TRANS")))(@list.List([thm_store.get("perpl_th")])))
}

///|
let line_lift_thm_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("line_lift_thm")

///|
/// `line_lift_thm`
pub fn line_lift_thm(x : @kernel.Thm) -> @kernel.Thm raise {
  (line_lift_thm_c.get())(x)
}

///|
/// LINE_AXIOM_1
fn step_19() -> Unit raise {
  thm_store.set("LINE_AXIOM_1", line_lift_thm(thm_store.get("DIRECTION_AXIOM_1")))
}

///|
/// LINE_AXIOM_2
fn step_20() -> Unit raise {
  thm_store.set("LINE_AXIOM_2", line_lift_thm(thm_store.get("DIRECTION_AXIOM_2")))
}

///|
/// LINE_AXIOM_3
fn step_21() -> Unit raise {
  thm_store.set("LINE_AXIOM_3", line_lift_thm(thm_store.get("DIRECTION_AXIOM_3")))
}

///|
/// LINE_AXIOM_4
fn step_22() -> Unit raise {
  thm_store.set("LINE_AXIOM_4", line_lift_thm(thm_store.get("DIRECTION_AXIOM_4")))
}

///|
/// point_tybij
fn step_23() -> Unit raise {
  let t47 = @simp.rewrite_tac(@list.List([]))
  thm_store.set("point_tybij", @class.new_type_definition("point", ("mk_point", "dest_point"), @tactics.prove(@term_syntax.parse_term("∃ x : Line, true"), t47)))
}

///|
/// Tutorial/Defining_new_types.ml:95
fn step_24() -> Unit {
  @printer.parse_as_infix("on", (11L, "right"))
}

///|
/// on
fn step_25() -> Unit raise {
  thm_store.set("on", @pair.new_definition(@term_syntax.parse_term("(on : (Point, Line) -> Bool)((p : Point), (l : Line)) == perpl(dest_point(p), l)")))
}

///|
/// POINT_CLAUSES
fn step_26() -> Unit raise {
  let t48 = @meson.meson_tac(@list.List([thm_store.get("point_tybij")]))
  thm_store.set("POINT_CLAUSES", @tactics.prove(@term_syntax.parse_term("((p : Point) == (p' : Point)) == (dest_point(p) == dest_point(p')) && (∀ p : Point, (P : (Line) -> Bool)(dest_point(p))) == (∀ l : Line, P(l)) && (∃ p : Point, P(dest_point(p))) == (∃ l : Line, P(l))"), t48))
}

///|
/// `POINT_TAC`
pub fn point_tac(x49 : @kernel.Thm) -> @tactics.Tactic raise {
  let th = x49
  let t51 = @tactics.accept_tac(th)
  @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("on"), thm_store.get("POINT_CLAUSES")])), t51)
}

///|
/// AXIOM_1
fn step_27() -> Unit raise {
  let t52 = point_tac(thm_store.get("LINE_AXIOM_1"))
  thm_store.set("AXIOM_1", @tactics.prove(@term_syntax.parse_term("∀ p : Point, ∀ p' : Point, !(p == p') → (∃ l : Line, on(p, l) && on(p', l) && (∀ l' : Line, on(p, l') && on(p', l') → l' == l))"), t52))
}

///|
/// AXIOM_2
fn step_28() -> Unit raise {
  let t53 = point_tac(thm_store.get("LINE_AXIOM_2"))
  thm_store.set("AXIOM_2", @tactics.prove(@term_syntax.parse_term("∀ l : Line, ∀ l' : Line, ∃ p : Point, on(p, l) && on(p, l')"), t53))
}

///|
/// AXIOM_3
fn step_29() -> Unit raise {
  let t54 = point_tac(thm_store.get("LINE_AXIOM_3"))
  thm_store.set("AXIOM_3", @tactics.prove(@term_syntax.parse_term("∃ p : Point, ∃ p' : Point, ∃ p'' : Point, !(p == p') && !(p' == p'') && !(p == p'') && !(∃ l : Line, on(p, l) && on(p', l) && on(p'', l))"), t54))
}

///|
/// AXIOM_4
fn step_30() -> Unit raise {
  let t55 = point_tac(thm_store.get("LINE_AXIOM_4"))
  thm_store.set("AXIOM_4", @tactics.prove(@term_syntax.parse_term("∀ l : Line, ∃ p : Point, ∃ p' : Point, ∃ p'' : Point, !(p == p') && !(p' == p'') && !(p == p'') && on(p, l) && on(p', l) && on(p'', l)"), t55))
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
}

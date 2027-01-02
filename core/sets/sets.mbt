// Translated from upstream sets.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("sets")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// sets.ml:18
fn step_1() -> Unit {
  @printer.parse_as_infix("IN", (11L, "right"))
}

///|
/// sets.ml:19
fn step_2() -> Unit {
  @printer.parse_as_infix("SUBSET", (12L, "right"))
}

///|
/// sets.ml:20
fn step_3() -> Unit {
  @printer.parse_as_infix("PSUBSET", (12L, "right"))
}

///|
/// sets.ml:21
fn step_4() -> Unit {
  @printer.parse_as_infix("INTER", (20L, "right"))
}

///|
/// sets.ml:22
fn step_5() -> Unit {
  @printer.parse_as_infix("UNION", (16L, "right"))
}

///|
/// sets.ml:23
fn step_6() -> Unit {
  @printer.parse_as_infix("DIFF", (18L, "left"))
}

///|
/// sets.ml:24
fn step_7() -> Unit {
  @printer.parse_as_infix("INSERT", (21L, "right"))
}

///|
/// sets.ml:25
fn step_8() -> Unit {
  @printer.parse_as_infix("DELETE", (21L, "left"))
}

///|
/// sets.ml:27
fn step_9() -> Unit {
  @printer.parse_as_infix("HAS_SIZE", (12L, "right"))
}

///|
/// sets.ml:28
fn step_10() -> Unit {
  @printer.parse_as_infix("<=_c", (12L, "right"))
}

///|
/// sets.ml:29
fn step_11() -> Unit {
  @printer.parse_as_infix("<_c", (12L, "right"))
}

///|
/// sets.ml:30
fn step_12() -> Unit {
  @printer.parse_as_infix(">=_c", (12L, "right"))
}

///|
/// sets.ml:31
fn step_13() -> Unit {
  @printer.parse_as_infix(">_c", (12L, "right"))
}

///|
/// sets.ml:32
fn step_14() -> Unit {
  @printer.parse_as_infix("=_c", (12L, "right"))
}

///|
/// IN
fn step_15() -> Unit raise {
  thm_store.set("IN",
    @pair.new_definition(@term_syntax.parse_term("∀ P : (A) -> Bool, ∀ x : A, (IN : (A, (A) -> Bool) -> Bool)(x, P) == P(x)")),
  )
}

///|
/// EXTENSION
fn step_16() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("IN"), @class.thm("FUN_EQ_THM")]))
  thm_store.set("EXTENSION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, (s == t) == (∀ x : A, IN(x, s) == IN(x, t))"),
      t1,
    ),
  )
}

///|
/// GSPEC
fn step_17() -> Unit raise {
  thm_store.set("GSPEC", @pair.new_definition(@term_syntax.parse_term("(GSPEC : ((A) -> Bool, A) -> Bool)((p : (A) -> Bool)) == p")))
}

///|
/// SETSPEC
fn step_18() -> Unit raise {
  thm_store.set("SETSPEC",
    @pair.new_definition(
      @term_syntax.parse_term("(SETSPEC : (A, Bool, A) -> Bool)((v : A), (P : Bool), (t : A)) == (P && v == t)"),
    ),
  )
}

///|
/// IN_ELIM_THM
fn step_19() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([]))
  let t4 = @simp.rewrite_tac(@list.List([thm_store.get("SETSPEC")]))
  let t3 = @tactics.try_tac(
    @tactics.then_tac(
      @tactics.ap_term_tac,
      @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])),
    ),
  )
  let t2 = @simp.rewrite_tac(@list.List([thm_store.get("IN"), thm_store.get("GSPEC")]))
  let t6 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2),
        t3,
      ),
      t4,
    ),
    t5,
  )
  thm_store.set("IN_ELIM_THM",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : ((Bool, A) -> Bool) -> Bool, ∀ x : A, IN(x, GSPEC((v : A) => P(SETSPEC(v)))) == P((p : Bool) => (t : A) => p && x == t)) && (∀ p : (A) -> Bool, ∀ x : A, IN(x, GSPEC((v : A) => ∃ y : A, SETSPEC(v, p(y), y))) == p(x)) && (∀ P : ((Bool, A) -> Bool) -> Bool, ∀ x : A, GSPEC((v : A) => P(SETSPEC(v)), x) == P((p : Bool) => (t : A) => p && x == t)) && (∀ p : (A) -> Bool, ∀ x : A, GSPEC((v : A) => ∃ y : A, SETSPEC(v, p(y), y), x) == p(x)) && (∀ p : (A) -> Bool, ∀ x : A, IN(x, (y : A) => p(y)) == p(x))"),
      t6,
    ),
  )
}

///|
/// EMPTY
fn step_20() -> Unit raise {
  thm_store.set("EMPTY", @pair.new_definition(@term_syntax.parse_term("(EMPTY : (A) -> Bool) == ((x : A) => false)")))
}

///|
/// INSERT_DEF
fn step_21() -> Unit raise {
  thm_store.set("INSERT_DEF",
    @pair.new_definition(
      @term_syntax.parse_term("(INSERT : (A, (A) -> Bool, A) -> Bool)((x : A), (s : (A) -> Bool)) == ((y : A) => IN(y, s) || y == x)"),
    ),
  )
}

///|
/// UNIV
fn step_22() -> Unit raise {
  thm_store.set("UNIV", @pair.new_definition(@term_syntax.parse_term("(UNIV : (A) -> Bool) == ((x : A) => true)")))
}

///|
/// UNION
fn step_23() -> Unit raise {
  thm_store.set("UNION",
    @pair.new_definition(
      @term_syntax.parse_term("(UNION : ((A) -> Bool, (A) -> Bool, A) -> Bool)((s : (A) -> Bool), (t : (A) -> Bool)) == {(x : A) | IN(x, s) || IN(x, t)}"),
    ),
  )
}

///|
/// UNIONS
fn step_24() -> Unit raise {
  thm_store.set("UNIONS",
    @pair.new_definition(
      @term_syntax.parse_term("(UNIONS : (((A) -> Bool) -> Bool, A) -> Bool)((s : ((A) -> Bool) -> Bool)) == {(x : A) | ∃ u : (A) -> Bool, IN(u, s) && IN(x, u)}"),
    ),
  )
}

///|
/// INTER
fn step_25() -> Unit raise {
  thm_store.set("INTER",
    @pair.new_definition(
      @term_syntax.parse_term("(INTER : ((A) -> Bool, (A) -> Bool, A) -> Bool)((s : (A) -> Bool), (t : (A) -> Bool)) == {(x : A) | IN(x, s) && IN(x, t)}"),
    ),
  )
}

///|
/// INTERS
fn step_26() -> Unit raise {
  thm_store.set("INTERS",
    @pair.new_definition(
      @term_syntax.parse_term("(INTERS : (((A) -> Bool) -> Bool, A) -> Bool)((s : ((A) -> Bool) -> Bool)) == {(x : A) | ∀ u : (A) -> Bool, IN(u, s) → IN(x, u)}"),
    ),
  )
}

///|
/// DIFF
fn step_27() -> Unit raise {
  thm_store.set("DIFF",
    @pair.new_definition(
      @term_syntax.parse_term("(DIFF : ((A) -> Bool, (A) -> Bool, A) -> Bool)((s : (A) -> Bool), (t : (A) -> Bool)) == {(x : A) | IN(x, s) && !IN(x, t)}"),
    ),
  )
}

///|
/// INSERT
fn step_28() -> Unit raise {
  let t7 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("INSERT_DEF"), thm_store.get("IN_ELIM_THM")]),
  )
  thm_store.set("INSERT",
    @tactics.prove(
      @term_syntax.parse_term("INSERT((x : A), (s : (A) -> Bool)) == {(y : A) | IN(y, s) || y == x}"),
      t7,
    ),
  )
}

///|
/// DELETE
fn step_29() -> Unit raise {
  thm_store.set("DELETE",
    @pair.new_definition(
      @term_syntax.parse_term("(DELETE : ((A) -> Bool, A, A) -> Bool)((s : (A) -> Bool), (x : A)) == {(y : A) | IN(y, s) && !(y == x)}"),
    ),
  )
}

///|
/// SUBSET
fn step_30() -> Unit raise {
  thm_store.set("SUBSET",
    @pair.new_definition(
      @term_syntax.parse_term("(SUBSET : ((A) -> Bool, (A) -> Bool) -> Bool)((s : (A) -> Bool), (t : (A) -> Bool)) == (∀ x : A, IN(x, s) → IN(x, t))"),
    ),
  )
}

///|
/// PSUBSET
fn step_31() -> Unit raise {
  thm_store.set("PSUBSET",
    @pair.new_definition(
      @term_syntax.parse_term("(PSUBSET : ((A) -> Bool, (A) -> Bool) -> Bool)((s : (A) -> Bool), (t : (A) -> Bool)) == (SUBSET(s, t) && !(s == t))"),
    ),
  )
}

///|
/// DISJOINT
fn step_32() -> Unit raise {
  thm_store.set("DISJOINT",
    @pair.new_definition(
      @term_syntax.parse_term("(DISJOINT : ((A) -> Bool, (A) -> Bool) -> Bool)((s : (A) -> Bool), (t : (A) -> Bool)) == (INTER(s, t) == {})"),
    ),
  )
}

///|
/// SING
fn step_33() -> Unit raise {
  thm_store.set("SING", @pair.new_definition(@term_syntax.parse_term("(SING : ((A) -> Bool) -> Bool)((s : (A) -> Bool)) == (∃ x : A, s == {x})")))
}

///|
/// FINITE_RULES, FINITE_INDUCT, FINITE_CASES
fn step_34() -> Unit raise {
  let (finite_rules, finite_induct, finite_cases) = @ind_defs.new_inductive_definition(
    @term_syntax.parse_term("(FINITE : ((A) -> Bool) -> Bool)({}) && (∀ x : A, ∀ s : (A) -> Bool, FINITE(s) → FINITE(INSERT(x, s)))"),
  )
  thm_store.set("FINITE_RULES", finite_rules)
  thm_store.set("FINITE_INDUCT", finite_induct)
  thm_store.set("FINITE_CASES", finite_cases)
}

///|
/// INFINITE
fn step_35() -> Unit raise {
  thm_store.set("INFINITE",
    @pair.new_definition(
      @term_syntax.parse_term("(INFINITE : ((A) -> Bool) -> Bool)((s : (A) -> Bool)) == !FINITE(s)"),
    ),
  )
}

///|
/// IMAGE
fn step_36() -> Unit raise {
  thm_store.set("IMAGE",
    @pair.new_definition(
      @term_syntax.parse_term("(IMAGE : ((A) -> B, (A) -> Bool, B) -> Bool)((f : (A) -> B), (s : (A) -> Bool)) == {(y : B) | ∃ x : A, IN(x, s) && y == f(x)}"),
    ),
  )
}

///|
/// INJ
fn step_37() -> Unit raise {
  thm_store.set("INJ",
    @pair.new_definition(
      @term_syntax.parse_term("(INJ : ((A) -> B, (A) -> Bool, (B) -> Bool) -> Bool)((f : (A) -> B), (s : (A) -> Bool), (t : (B) -> Bool)) == ((∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y))"),
    ),
  )
}

///|
/// SURJ
fn step_38() -> Unit raise {
  thm_store.set("SURJ",
    @pair.new_definition(
      @term_syntax.parse_term("(SURJ : ((A) -> B, (A) -> Bool, (B) -> Bool) -> Bool)((f : (A) -> B), (s : (A) -> Bool), (t : (B) -> Bool)) == ((∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : B, IN(x, t) → (∃ y : A, IN(y, s) && f(y) == x)))"),
    ),
  )
}

///|
/// BIJ
fn step_39() -> Unit raise {
  thm_store.set("BIJ",
    @pair.new_definition(
      @term_syntax.parse_term("(BIJ : ((A) -> B, (A) -> Bool, (B) -> Bool) -> Bool)((f : (A) -> B), (s : (A) -> Bool), (t : (B) -> Bool)) == (INJ(f, s, t) && SURJ(f, s, t))"),
    ),
  )
}

///|
/// CHOICE
fn step_40() -> Unit raise {
  thm_store.set("CHOICE",
    @pair.new_definition(@term_syntax.parse_term("(CHOICE : ((A) -> Bool) -> A)((s : (A) -> Bool)) == select((x : A) => IN(x, s))")),
  )
}

///|
/// REST
fn step_41() -> Unit raise {
  thm_store.set("REST",
    @pair.new_definition(
      @term_syntax.parse_term("(REST : ((A) -> Bool, A) -> Bool)((s : (A) -> Bool)) == DELETE(s, CHOICE(s))"),
    ),
  )
}

///|
/// NOT_IN_EMPTY
fn step_42() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([thm_store.get("IN"), thm_store.get("EMPTY")]))
  thm_store.set("NOT_IN_EMPTY",
    @tactics.prove(@term_syntax.parse_term("∀ x : A, !IN(x, {})"), t8),
  )
}

///|
/// IN_UNIV
fn step_43() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([thm_store.get("UNIV"), thm_store.get("IN")]))
  thm_store.set("IN_UNIV", @tactics.prove(@term_syntax.parse_term("∀ x : A, IN(x, UNIV)"), t9))
}

///|
/// IN_UNION
fn step_44() -> Unit raise {
  let t10 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("UNION")]))
  thm_store.set("IN_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ x : A, IN(x, UNION(s, t)) == (IN(x, s) || IN(x, t))"),
      t10,
    ),
  )
}

///|
/// IN_UNIONS
fn step_45() -> Unit raise {
  let t11 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("UNIONS")]))
  thm_store.set("IN_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ x : A, IN(x, UNIONS(s)) == (∃ t : (A) -> Bool, IN(t, s) && IN(x, t))"),
      t11,
    ),
  )
}

///|
/// IN_INTER
fn step_46() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("INTER")]))
  thm_store.set("IN_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ x : A, IN(x, INTER(s, t)) == (IN(x, s) && IN(x, t))"),
      t12,
    ),
  )
}

///|
/// IN_INTERS
fn step_47() -> Unit raise {
  let t13 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("INTERS")]))
  thm_store.set("IN_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ x : A, IN(x, INTERS(s)) == (∀ t : (A) -> Bool, IN(t, s) → IN(x, t))"),
      t13,
    ),
  )
}

///|
/// IN_DIFF
fn step_48() -> Unit raise {
  let t14 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("DIFF")]))
  thm_store.set("IN_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ x : A, IN(x, DIFF(s, t)) == (IN(x, s) && !IN(x, t))"),
      t14,
    ),
  )
}

///|
/// IN_INSERT
fn step_49() -> Unit raise {
  let t15 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("INSERT")]))
  let t16 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([@theorems.thm("DISJ_SYM")])),
    t15,
  )
  thm_store.set("IN_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ y : A, ∀ s : (A) -> Bool, IN(x, INSERT(y, s)) == (x == y || IN(x, s))"),
      t16,
    ),
  )
}

///|
/// IN_DELETE
fn step_50() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("DELETE")]))
  thm_store.set("IN_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ x : A, ∀ y : A, IN(x, DELETE(s, y)) == (IN(x, s) && !(x == y))"),
      t17,
    ),
  )
}

///|
/// IN_SING
fn step_51() -> Unit raise {
  let t18 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY")]))
  thm_store.set("IN_SING",
    @tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ y : A, IN(x, {y}) == (x == y)"), t18),
  )
}

///|
/// IN_IMAGE
fn step_52() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("IMAGE")]))
  let t20 = @tactics.then_tac(
    @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")])),
    t19,
  )
  thm_store.set("IN_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ y : B, ∀ s : (A) -> Bool, ∀ f : (A) -> B, IN(y, IMAGE(f, s)) == (∃ x : A, y == f(x) && IN(x, s))"),
      t20,
    ),
  )
}

///|
/// IN_REST
fn step_53() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([thm_store.get("REST"), thm_store.get("IN_DELETE")]))
  thm_store.set("IN_REST",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, IN(x, REST(s)) == (IN(x, s) && !(x == CHOICE(s)))"),
      t21,
    ),
  )
}

///|
/// FORALL_IN_INSERT
fn step_54() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([]))
  let t23 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT")])), t22)
  thm_store.set("FORALL_IN_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ a : A, ∀ s : (A) -> Bool, (∀ x : A, IN(x, INSERT(a, s)) → P(x)) == (P(a) && (∀ x : A, IN(x, s) → P(x)))"),
      t23,
    ),
  )
}

///|
/// EXISTS_IN_INSERT
fn step_55() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([]))
  let t25 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT")])), t24)
  thm_store.set("EXISTS_IN_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ a : A, ∀ s : (A) -> Bool, (∃ x : A, IN(x, INSERT(a, s)) && P(x)) == (P(a) || (∃ x : A, IN(x, s) && P(x)))"),
      t25,
    ),
  )
}

///|
/// FORALL_IN_UNION
fn step_56() -> Unit raise {
  let t26 = @meson.meson_tac(@list.List([]))
  let t27 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("IN_UNION")])), t26)
  thm_store.set("FORALL_IN_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, (∀ x : A, IN(x, UNION(s, t)) → P(x)) == ((∀ x : A, IN(x, s) → P(x)) && (∀ x : A, IN(x, t) → P(x)))"),
      t27,
    ),
  )
}

///|
/// EXISTS_IN_UNION
fn step_57() -> Unit raise {
  let t28 = @meson.meson_tac(@list.List([]))
  let t29 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("IN_UNION")])), t28)
  thm_store.set("EXISTS_IN_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, (∃ x : A, IN(x, UNION(s, t)) && P(x)) == ((∃ x : A, IN(x, s) && P(x)) || (∃ x : A, IN(x, t) && P(x)))"),
      t29,
    ),
  )
}

///|
/// FORALL_IN_IMAGE
fn step_58() -> Unit raise {
  let t30 = @meson.meson_tac(@list.List([]))
  let t31 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("IN_IMAGE")])), t30)
  thm_store.set("FORALL_IN_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, (∀ y : B, IN(y, IMAGE(f, s)) → (P : (B) -> Bool)(y)) == (∀ x : A, IN(x, s) → P(f(x)))"),
      t31,
    ),
  )
}

///|
/// EXISTS_IN_IMAGE
fn step_59() -> Unit raise {
  let t32 = @meson.meson_tac(@list.List([]))
  let t33 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("IN_IMAGE")])), t32)
  thm_store.set("EXISTS_IN_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, (∃ y : B, IN(y, IMAGE(f, s)) && (P : (B) -> Bool)(y)) == (∃ x : A, IN(x, s) && P(f(x)))"),
      t33,
    ),
  )
}

///|
/// FORALL_IN_GSPEC
fn step_60() -> Unit raise {
  let t34 = @meson.meson_tac(@list.List([]))
  let t35 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("GSPEC"), thm_store.get("IN_ELIM_THM")])),
    t34,
  )
  thm_store.set("FORALL_IN_GSPEC",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : (A) -> Bool, ∀ Q : (B) -> Bool, ∀ f : (A) -> B, (∀ z : B, IN(z, {f((x : A)) | P(x)}) → Q(z)) == (∀ x : A, P(x) → Q(f(x)))) && (∀ P : (A, B) -> Bool, ∀ Q : (C) -> Bool, ∀ f : (A, B) -> C, (∀ z : C, IN(z, {f((x : A), (y : B)) | P(x, y)}) → Q(z)) == (∀ x : A, ∀ y : B, P(x, y) → Q(f(x, y)))) && (∀ P : (A, B, C) -> Bool, ∀ Q : (D) -> Bool, ∀ f : (A, B, C) -> D, (∀ z : D, IN(z, {f((w : A), (x : B), (y : C)) | P(w, x, y)}) → Q(z)) == (∀ w : A, ∀ x : B, ∀ y : C, P(w, x, y) → Q(f(w, x, y)))) && (∀ P : (A, B, C, D) -> Bool, ∀ Q : (E) -> Bool, ∀ f : (A, B, C, D) -> E, (∀ z : E, IN(z, {f((v : A), (w : B), (x : C), (y : D)) | P(v, w, x, y)}) → Q(z)) == (∀ v : A, ∀ w : B, ∀ x : C, ∀ y : D, P(v, w, x, y) → Q(f(v, w, x, y))))"),
      t35,
    ),
  )
}

///|
/// EXISTS_IN_GSPEC
fn step_61() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([]))
  let t37 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("GSPEC"), thm_store.get("IN_ELIM_THM")])),
    t36,
  )
  thm_store.set("EXISTS_IN_GSPEC",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : (A) -> Bool, ∀ Q : (B) -> Bool, ∀ f : (A) -> B, (∃ z : B, IN(z, {f((x : A)) | P(x)}) && Q(z)) == (∃ x : A, P(x) && Q(f(x)))) && (∀ P : (A, B) -> Bool, ∀ Q : (C) -> Bool, ∀ f : (A, B) -> C, (∃ z : C, IN(z, {f((x : A), (y : B)) | P(x, y)}) && Q(z)) == (∃ x : A, ∃ y : B, P(x, y) && Q(f(x, y)))) && (∀ P : (A, B, C) -> Bool, ∀ Q : (D) -> Bool, ∀ f : (A, B, C) -> D, (∃ z : D, IN(z, {f((w : A), (x : B), (y : C)) | P(w, x, y)}) && Q(z)) == (∃ w : A, ∃ x : B, ∃ y : C, P(w, x, y) && Q(f(w, x, y)))) && (∀ P : (A, B, C, D) -> Bool, ∀ Q : (E) -> Bool, ∀ f : (A, B, C, D) -> E, (∃ z : E, IN(z, {f((v : A), (w : B), (x : C), (y : D)) | P(v, w, x, y)}) && Q(z)) == (∃ v : A, ∃ w : B, ∃ x : C, ∃ y : D, P(v, w, x, y) && Q(f(v, w, x, y))))"),
      t37,
    ),
  )
}

///|
/// UNIONS_IMAGE
fn step_62() -> Unit raise {
  let t41 = @meson.meson_tac(@list.List([]))
  let t40 = @simp.rewrite_tac(
    @list.List([thm_store.get("IN_UNIONS"), thm_store.get("IN_IMAGE"), thm_store.get("IN_ELIM_THM")]),
  )
  let t39 = @simp.gen_rewrite_tac(
    fn(
      x38 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x38
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t42 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t39),
      t40,
    ),
    t41,
  )
  thm_store.set("UNIONS_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> Bool, ∀ s : (A) -> Bool, UNIONS(IMAGE(f, s)) == {(y : B) | ∃ x : A, IN(x, s) && IN(y, f(x))}"),
      t42,
    ),
  )
}

///|
/// INTERS_IMAGE
fn step_63() -> Unit raise {
  let t46 = @meson.meson_tac(@list.List([]))
  let t45 = @simp.rewrite_tac(
    @list.List([thm_store.get("IN_INTERS"), thm_store.get("IN_IMAGE"), thm_store.get("IN_ELIM_THM")]),
  )
  let t44 = @simp.gen_rewrite_tac(
    fn(
      x43 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x43
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t47 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t44),
      t45,
    ),
    t46,
  )
  thm_store.set("INTERS_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> Bool, ∀ s : (A) -> Bool, INTERS(IMAGE(f, s)) == {(y : B) | ∀ x : A, IN(x, s) → IN(y, f(x))}"),
      t47,
    ),
  )
}

///|
/// UNIONS_GSPEC
fn step_64() -> Unit raise {
  let t51 = @meson.meson_tac(@list.List([]))
  let t50 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIONS"), thm_store.get("IN_ELIM_THM")]))
  let t49 = @simp.gen_rewrite_tac(
    fn(
      x48 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x48
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t52 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t49),
      t50,
    ),
    t51,
  )
  thm_store.set("UNIONS_GSPEC",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : (A) -> Bool, ∀ f : (A, B) -> Bool, UNIONS({f((x : A)) | P(x)}) == {(a : B) | ∃ x : A, P(x) && IN(a, f(x))}) && (∀ P : (A, B) -> Bool, ∀ f : (A, B, C) -> Bool, UNIONS({f((x : A), (y : B)) | P(x, y)}) == {(a : C) | ∃ x : A, ∃ y : B, P(x, y) && IN(a, f(x, y))}) && (∀ P : (A, B, C) -> Bool, ∀ f : (A, B, C, D) -> Bool, UNIONS({f((x : A), (y : B), (z : C)) | P(x, y, z)}) == {(a : D) | ∃ x : A, ∃ y : B, ∃ z : C, P(x, y, z) && IN(a, f(x, y, z))})"),
      t52,
    ),
  )
}

///|
/// INTERS_GSPEC
fn step_65() -> Unit raise {
  let t56 = @meson.meson_tac(@list.List([]))
  let t55 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INTERS"), thm_store.get("IN_ELIM_THM")]))
  let t54 = @simp.gen_rewrite_tac(
    fn(
      x53 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x53
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t57 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t54),
      t55,
    ),
    t56,
  )
  thm_store.set("INTERS_GSPEC",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : (A) -> Bool, ∀ f : (A, B) -> Bool, INTERS({f((x : A)) | P(x)}) == {(a : B) | ∀ x : A, P(x) → IN(a, f(x))}) && (∀ P : (A, B) -> Bool, ∀ f : (A, B, C) -> Bool, INTERS({f((x : A), (y : B)) | P(x, y)}) == {(a : C) | ∀ x : A, ∀ y : B, P(x, y) → IN(a, f(x, y))}) && (∀ P : (A, B, C) -> Bool, ∀ f : (A, B, C, D) -> Bool, INTERS({f((x : A), (y : B), (z : C)) | P(x, y, z)}) == {(a : D) | ∀ x : A, ∀ y : B, ∀ z : C, P(x, y, z) → IN(a, f(x, y, z))})"),
      t57,
    ),
  )
}

///|
/// CHOICE_DEF
fn step_66() -> Unit raise {
  let t58 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("CHOICE"),
      thm_store.get("EXTENSION"),
      thm_store.get("NOT_IN_EMPTY"),
      @class.thm("NOT_FORALL_THM"),
      @class.thm("EXISTS_THM"),
    ]),
  )
  thm_store.set("CHOICE_DEF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, !(s == {}) → IN(CHOICE(s), s)"),
      t58,
    ),
  )
}

///|
/// SET_TAC
fn step_67() -> Unit raise {
  let t60 = @simp.rewrite_conv(
    @list.List([
      thm_store.get("NOT_IN_EMPTY"),
      thm_store.get("IN_UNIV"),
      thm_store.get("IN_UNION"),
      thm_store.get("IN_INTER"),
      thm_store.get("IN_DIFF"),
      thm_store.get("IN_INSERT"),
      thm_store.get("IN_DELETE"),
      thm_store.get("IN_REST"),
      thm_store.get("IN_INTERS"),
      thm_store.get("IN_UNIONS"),
      thm_store.get("IN_IMAGE"),
      thm_store.get("IN_ELIM_THM"),
      thm_store.get("IN"),
    ]),
  )
  let t59 = @simp.rewrite_conv(
    @list.List([
      thm_store.get("EXTENSION"),
      thm_store.get("SUBSET"),
      thm_store.get("PSUBSET"),
      thm_store.get("DISJOINT"),
      thm_store.get("SING"),
      thm_store.get("BIJ"),
      thm_store.get("INJ"),
      thm_store.get("SURJ"),
    ]),
  )
  let preset_conv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(
    @equal.thenc(
      @simp.rewrite_conv(
        @list.List([
          thm_store.get("INTERS_IMAGE"),
          thm_store.get("INTERS_GSPEC"),
          thm_store.get("UNIONS_IMAGE"),
          thm_store.get("UNIONS_GSPEC"),
        ]),
      ),
      t59,
    ),
    t60,
  )
  set_tac_c.set(fn(
    x61 : @list.List[@kernel.Thm],
  ) -> @tactics.Tactic raise {
    let ths = x61
    let t79 = @meson.meson_tac(@list.List([]))
    let t78 = @simp.rewrite_tac(@list.List([thm_store.get("IN")]))
    let t77 = @tactics.map_every(
      @tactics.mp_tac,
      @lib.filter(
        fn(x76 : @kernel.Thm) -> Bool raise {
          let th = x76
          @equal.conv_rule(preset_conv, th) == @bool.thm("TRUTH")
        },
        ths,
      ),
    )
    let t72 = @tactics.conv_tac(preset_conv)
    let t71 = @tactics.repeat_tac(
      @tactics.then_tac(
        @class.cond_cases_tac,
        @tactics.pop_assum((x68 : @kernel.Thm) => @tactics.mp_tac(x68)),
      ),
    )
    let t67 = @tactics.pop_assum_list(fn(
      _ : @list.List[@kernel.Thm],
    ) -> @tactics.Tactic {
      @tactics.all_tac
    })
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.map_every(
                  @tactics.mp_tac,
                  ths,
                ),
                t67,
              ),
              t71,
            ),
            t72,
          ),
          t77,
        ),
        t78,
      ),
      t79,
    )
  })
}

///|
let set_tac_c : @lib.Cell[(@list.List[@kernel.Thm]) -> @tactics.Tactic raise] = @lib.Cell::new(
  "SET_TAC",
)

///|
/// `SET_TAC`
pub fn set_tac(x : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  set_tac_c.get()(x)
}

///|
/// `SET_RULE`
pub fn set_rule(x80 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x80
  @tactics.prove(tm, set_tac(@list.List([])))
}

///|
/// NOT_EQUAL_SETS
fn step_68() -> Unit raise {
  let t81 = set_tac(@list.List([]))
  thm_store.set("NOT_EQUAL_SETS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, !(s == t) == (∃ x : A, IN(x, t) == !IN(x, s))"),
      t81,
    ),
  )
}

///|
/// INSERT_RESTRICT
fn step_69() -> Unit raise {
  let t82 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t83 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.gen_tac),
      @class.cond_cases_tac,
    ),
    t82,
  )
  thm_store.set("INSERT_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ a : A, {(x : A) | IN(x, INSERT(a, s)) && P(x)} == (if P(a) { INSERT(a, {(x : A) | IN(x, s) && P(x)}) } else { {(x : A) | IN(x, s) && P(x)} })"),
      t83,
    ),
  )
}

///|
/// UNIV_1
fn step_70() -> Unit raise {
  let t84 = set_tac(@list.List([@trivia.thm("one")]))
  thm_store.set("UNIV_1", @tactics.prove(@term_syntax.parse_term("UNIV == {one}"), t84))
}

///|
/// MEMBER_NOT_EMPTY
fn step_71() -> Unit raise {
  let t85 = set_tac(@list.List([]))
  thm_store.set("MEMBER_NOT_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, (∃ x : A, IN(x, s)) == !(s == {})"),
      t85,
    ),
  )
}

///|
/// UNIV_NOT_EMPTY
fn step_72() -> Unit raise {
  let t86 = set_tac(@list.List([]))
  thm_store.set("UNIV_NOT_EMPTY",
    @tactics.prove(@term_syntax.parse_term("!((UNIV : (A) -> Bool) == ({} : (A) -> Bool))"), t86),
  )
}

///|
/// EMPTY_NOT_UNIV
fn step_73() -> Unit raise {
  let t87 = set_tac(@list.List([]))
  thm_store.set("EMPTY_NOT_UNIV",
    @tactics.prove(@term_syntax.parse_term("!(({} : (A) -> Bool) == (UNIV : (A) -> Bool))"), t87),
  )
}

///|
/// EQ_UNIV
fn step_74() -> Unit raise {
  let t88 = set_tac(@list.List([]))
  thm_store.set("EQ_UNIV",
    @tactics.prove(@term_syntax.parse_term("(∀ x : A, IN(x, (s : (A) -> Bool))) == (s == UNIV)"), t88),
  )
}

///|
/// SUBSET_TRANS
fn step_75() -> Unit raise {
  let t89 = set_tac(@list.List([]))
  thm_store.set("SUBSET_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, SUBSET(s, t) && SUBSET(t, u) → SUBSET(s, u)"),
      t89,
    ),
  )
}

///|
/// SUBSET_REFL
fn step_76() -> Unit raise {
  let t90 = set_tac(@list.List([]))
  thm_store.set("SUBSET_REFL",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, SUBSET(s, s)"), t90),
  )
}

///|
/// SUBSET_ANTISYM
fn step_77() -> Unit raise {
  let t91 = set_tac(@list.List([]))
  thm_store.set("SUBSET_ANTISYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, t) && SUBSET(t, s) → s == t"),
      t91,
    ),
  )
}

///|
/// SUBSET_ANTISYM_EQ
fn step_78() -> Unit raise {
  let t92 = set_tac(@list.List([]))
  thm_store.set("SUBSET_ANTISYM_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, (SUBSET(s, t) && SUBSET(t, s)) == (s == t)"),
      t92,
    ),
  )
}

///|
/// EMPTY_SUBSET
fn step_79() -> Unit raise {
  let t93 = set_tac(@list.List([]))
  thm_store.set("EMPTY_SUBSET",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, SUBSET({}, s)"), t93),
  )
}

///|
/// SUBSET_EMPTY
fn step_80() -> Unit raise {
  let t94 = set_tac(@list.List([]))
  thm_store.set("SUBSET_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, SUBSET(s, {}) == (s == {})"),
      t94,
    ),
  )
}

///|
/// SUBSET_UNIV
fn step_81() -> Unit raise {
  let t95 = set_tac(@list.List([]))
  thm_store.set("SUBSET_UNIV",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, SUBSET(s, UNIV)"), t95),
  )
}

///|
/// UNIV_SUBSET
fn step_82() -> Unit raise {
  let t96 = set_tac(@list.List([]))
  thm_store.set("UNIV_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, SUBSET(UNIV, s) == (s == UNIV)"),
      t96,
    ),
  )
}

///|
/// SING_SUBSET
fn step_83() -> Unit raise {
  let t97 = set_tac(@list.List([]))
  thm_store.set("SING_SUBSET",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ x : A, SUBSET({x}, s) == IN(x, s)"), t97),
  )
}

///|
/// SUBSET_RESTRICT
fn step_84() -> Unit raise {
  let t98 = @simp.simp_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_ELIM_THM")]))
  thm_store.set("SUBSET_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ P : (A) -> Bool, SUBSET({(x : A) | IN(x, s) && P(x)}, s)"),
      t98,
    ),
  )
}

///|
/// PSUBSET_TRANS
fn step_85() -> Unit raise {
  let t99 = set_tac(@list.List([]))
  thm_store.set("PSUBSET_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, PSUBSET(s, t) && PSUBSET(t, u) → PSUBSET(s, u)"),
      t99,
    ),
  )
}

///|
/// PSUBSET_SUBSET_TRANS
fn step_86() -> Unit raise {
  let t100 = set_tac(@list.List([]))
  thm_store.set("PSUBSET_SUBSET_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, PSUBSET(s, t) && SUBSET(t, u) → PSUBSET(s, u)"),
      t100,
    ),
  )
}

///|
/// SUBSET_PSUBSET_TRANS
fn step_87() -> Unit raise {
  let t101 = set_tac(@list.List([]))
  thm_store.set("SUBSET_PSUBSET_TRANS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, SUBSET(s, t) && PSUBSET(t, u) → PSUBSET(s, u)"),
      t101,
    ),
  )
}

///|
/// PSUBSET_IRREFL
fn step_88() -> Unit raise {
  let t102 = set_tac(@list.List([]))
  thm_store.set("PSUBSET_IRREFL",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, !PSUBSET(s, s)"), t102),
  )
}

///|
/// NOT_PSUBSET_EMPTY
fn step_89() -> Unit raise {
  let t103 = set_tac(@list.List([]))
  thm_store.set("NOT_PSUBSET_EMPTY",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, !PSUBSET(s, {})"), t103),
  )
}

///|
/// NOT_UNIV_PSUBSET
fn step_90() -> Unit raise {
  let t104 = set_tac(@list.List([]))
  thm_store.set("NOT_UNIV_PSUBSET",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, !PSUBSET(UNIV, s)"), t104),
  )
}

///|
/// PSUBSET_UNIV
fn step_91() -> Unit raise {
  let t105 = set_tac(@list.List([]))
  thm_store.set("PSUBSET_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, PSUBSET(s, UNIV) == (∃ x : A, !IN(x, s))"),
      t105,
    ),
  )
}

///|
/// PSUBSET_ALT
fn step_92() -> Unit raise {
  let t106 = set_tac(@list.List([]))
  let t107 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("PSUBSET")])), t106)
  thm_store.set("PSUBSET_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, PSUBSET(s, t) == (SUBSET(s, t) && (∃ a : A, IN(a, t) && !IN(a, s)))"),
      t107,
    ),
  )
}

///|
/// UNION_ASSOC
fn step_93() -> Unit raise {
  let t108 = set_tac(@list.List([]))
  thm_store.set("UNION_ASSOC",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, UNION(UNION(s, t), u) == UNION(s, UNION(t, u))"),
      t108,
    ),
  )
}

///|
/// UNION_IDEMPOT
fn step_94() -> Unit raise {
  let t109 = set_tac(@list.List([]))
  thm_store.set("UNION_IDEMPOT",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, UNION(s, s) == s"), t109),
  )
}

///|
/// UNION_COMM
fn step_95() -> Unit raise {
  let t110 = set_tac(@list.List([]))
  thm_store.set("UNION_COMM",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION(s, t) == UNION(t, s)"),
      t110,
    ),
  )
}

///|
/// SUBSET_UNION
fn step_96() -> Unit raise {
  let t111 = set_tac(@list.List([]))
  thm_store.set("SUBSET_UNION",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, UNION(s, t))) && (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, UNION(t, s)))"),
      t111,
    ),
  )
}

///|
/// SUBSET_UNION_ABSORPTION
fn step_97() -> Unit raise {
  let t112 = set_tac(@list.List([]))
  thm_store.set("SUBSET_UNION_ABSORPTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, t) == (UNION(s, t) == t)"),
      t112,
    ),
  )
}

///|
/// UNION_EMPTY
fn step_98() -> Unit raise {
  let t113 = set_tac(@list.List([]))
  thm_store.set("UNION_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, UNION({}, s) == s) && (∀ s : (A) -> Bool, UNION(s, {}) == s)"),
      t113,
    ),
  )
}

///|
/// UNION_UNIV
fn step_99() -> Unit raise {
  let t114 = set_tac(@list.List([]))
  thm_store.set("UNION_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, UNION(UNIV, s) == UNIV) && (∀ s : (A) -> Bool, UNION(s, UNIV) == UNIV)"),
      t114,
    ),
  )
}

///|
/// EMPTY_UNION
fn step_100() -> Unit raise {
  let t115 = set_tac(@list.List([]))
  thm_store.set("EMPTY_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, (UNION(s, t) == {}) == (s == {} && t == {})"),
      t115,
    ),
  )
}

///|
/// UNION_SUBSET
fn step_101() -> Unit raise {
  let t116 = set_tac(@list.List([]))
  thm_store.set("UNION_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, SUBSET(UNION(s, t), u) == (SUBSET(s, u) && SUBSET(t, u))"),
      t116,
    ),
  )
}

///|
/// UNION_RESTRICT
fn step_102() -> Unit raise {
  let t117 = set_tac(@list.List([]))
  thm_store.set("UNION_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, {(x : A) | IN(x, UNION(s, t)) && P(x)} == UNION({(x : A) | IN(x, s) && P(x)}, {(x : A) | IN(x, t) && P(x)})"),
      t117,
    ),
  )
}

///|
/// FORALL_SUBSET_UNION
fn step_103() -> Unit raise {
  let t129 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t128 = @list.List([
    @tactics.all_tac,
    @tactics.then_tac(
      @tactics.match_mp_tac(@theorems.thm("EQ_IMP")),
      @tactics.ap_term_tac,
    ),
  ])
  let t123 = @term_syntax.parse_term("INTER((s : (A) -> Bool), (u : (A) -> Bool))")
  let t124 = @list.List([@term_syntax.parse_term("INTER((s : (A) -> Bool), (t : (A) -> Bool))"), t123])
  let t127 = @tactics.first_assum(fn(
    x126 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x125 : @kernel.Thm) => @bool.specl(t124, x125))(x126))
  })
  let t130 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.disch_tac,
              @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)")),
            ),
            @tactics.disch_tac,
          ),
          t127,
        ),
        @tactics.ants_tac,
      ),
      t128,
    ),
    t129,
  )
  let t119 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t118 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t131 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t118),
      t119,
    ),
    t130,
  ])
  let t132 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
    t131,
  )
  thm_store.set("FORALL_SUBSET_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ t : (A) -> Bool, ∀ u : (A) -> Bool, (∀ s : (A) -> Bool, SUBSET(s, UNION(t, u)) → (P : ((A) -> Bool) -> Bool)(s)) == (∀ t' : (A) -> Bool, ∀ u' : (A) -> Bool, SUBSET(t', t) && SUBSET(u', u) → P(UNION(t', u')))"),
      t132,
    ),
  )
}

///|
/// EXISTS_SUBSET_UNION
fn step_104() -> Unit raise {
  let t134 = @meson.meson_tac(@list.List([]))
  let t133 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_SUBSET_UNION")]))
  let t135 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @meson.meson(
            @list.List([]),
            @term_syntax.parse_term("(∃ x : _, (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)) == !(∀ x : _, P(x) → !Q(x))"),
          ),
        ]),
      ),
      t133,
    ),
    t134,
  )
  thm_store.set("EXISTS_SUBSET_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ t : (A) -> Bool, ∀ u : (A) -> Bool, (∃ s : (A) -> Bool, SUBSET(s, UNION(t, u)) && (P : ((A) -> Bool) -> Bool)(s)) == (∃ t' : (A) -> Bool, ∃ u' : (A) -> Bool, SUBSET(t', t) && SUBSET(u', u) && P(UNION(t', u')))"),
      t135,
    ),
  )
}

///|
/// FORALL_SUBSET_INSERT
fn step_105() -> Unit raise {
  let t138 = @meson.meson_tac(@list.List([thm_store.get("UNION_EMPTY")]))
  let t137 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("FORALL_SUBSET_UNION"),
      set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), {(a : _)}) == (s == {} || s == {a})")),
    ]),
  )
  let t136 = @simp.once_rewrite_tac(
    @list.List([set_rule(@term_syntax.parse_term("INSERT((a : _), (s : (_) -> Bool)) == UNION({a}, s)"))]),
  )
  let t139 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t136),
      t137,
    ),
    t138,
  )
  thm_store.set("FORALL_SUBSET_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : A, ∀ t : (A) -> Bool, (∀ s : (A) -> Bool, SUBSET(s, INSERT(a, t)) → (P : ((A) -> Bool) -> Bool)(s)) == (∀ s : (A) -> Bool, SUBSET(s, t) → P(s) && P(INSERT(a, s)))"),
      t139,
    ),
  )
}

///|
/// EXISTS_SUBSET_INSERT
fn step_106() -> Unit raise {
  let t141 = @meson.meson_tac(@list.List([]))
  let t140 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_SUBSET_INSERT")]))
  let t142 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          @meson.meson(
            @list.List([]),
            @term_syntax.parse_term("(∃ x : _, (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)) == !(∀ x : _, P(x) → !Q(x))"),
          ),
        ]),
      ),
      t140,
    ),
    t141,
  )
  thm_store.set("EXISTS_SUBSET_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : A, ∀ t : (A) -> Bool, (∃ s : (A) -> Bool, SUBSET(s, INSERT(a, t)) && (P : ((A) -> Bool) -> Bool)(s)) == (∃ s : (A) -> Bool, SUBSET(s, t) && (P(s) || P(INSERT(a, s))))"),
      t142,
    ),
  )
}

///|
/// INTER_ASSOC
fn step_107() -> Unit raise {
  let t143 = set_tac(@list.List([]))
  thm_store.set("INTER_ASSOC",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, INTER(INTER(s, t), u) == INTER(s, INTER(t, u))"),
      t143,
    ),
  )
}

///|
/// INTER_IDEMPOT
fn step_108() -> Unit raise {
  let t144 = set_tac(@list.List([]))
  thm_store.set("INTER_IDEMPOT",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, INTER(s, s) == s"), t144),
  )
}

///|
/// INTER_COMM
fn step_109() -> Unit raise {
  let t145 = set_tac(@list.List([]))
  thm_store.set("INTER_COMM",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTER(s, t) == INTER(t, s)"),
      t145,
    ),
  )
}

///|
/// INTER_SUBSET
fn step_110() -> Unit raise {
  let t146 = set_tac(@list.List([]))
  thm_store.set("INTER_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(INTER(s, t), s)) && (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(INTER(t, s), s))"),
      t146,
    ),
  )
}

///|
/// SUBSET_INTER_ABSORPTION
fn step_111() -> Unit raise {
  let t147 = set_tac(@list.List([]))
  thm_store.set("SUBSET_INTER_ABSORPTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, t) == (INTER(s, t) == s)"),
      t147,
    ),
  )
}

///|
/// INTER_EMPTY
fn step_112() -> Unit raise {
  let t148 = set_tac(@list.List([]))
  thm_store.set("INTER_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, INTER({}, s) == {}) && (∀ s : (A) -> Bool, INTER(s, {}) == {})"),
      t148,
    ),
  )
}

///|
/// INTER_UNIV
fn step_113() -> Unit raise {
  let t149 = set_tac(@list.List([]))
  thm_store.set("INTER_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, INTER(UNIV, s) == s) && (∀ s : (A) -> Bool, INTER(s, UNIV) == s)"),
      t149,
    ),
  )
}

///|
/// SUBSET_INTER
fn step_114() -> Unit raise {
  let t150 = set_tac(@list.List([]))
  thm_store.set("SUBSET_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, SUBSET(s, INTER(t, u)) == (SUBSET(s, t) && SUBSET(s, u))"),
      t150,
    ),
  )
}

///|
/// INTER_RESTRICT
fn step_115() -> Unit raise {
  let t151 = set_tac(@list.List([]))
  thm_store.set("INTER_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, {(x : A) | IN(x, INTER(s, t)) && P(x)} == INTER({(x : A) | IN(x, s) && P(x)}, {(x : A) | IN(x, t) && P(x)})"),
      t151,
    ),
  )
}

///|
/// UNION_OVER_INTER
fn step_116() -> Unit raise {
  let t152 = set_tac(@list.List([]))
  thm_store.set("UNION_OVER_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, INTER(s, UNION(t, u)) == UNION(INTER(s, t), INTER(s, u))"),
      t152,
    ),
  )
}

///|
/// INTER_OVER_UNION
fn step_117() -> Unit raise {
  let t153 = set_tac(@list.List([]))
  thm_store.set("INTER_OVER_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, UNION(s, INTER(t, u)) == INTER(UNION(s, t), UNION(s, u))"),
      t153,
    ),
  )
}

///|
/// IN_DISJOINT
fn step_118() -> Unit raise {
  let t154 = set_tac(@list.List([]))
  thm_store.set("IN_DISJOINT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, DISJOINT(s, t) == !(∃ x : A, IN(x, s) && IN(x, t))"),
      t154,
    ),
  )
}

///|
/// DISJOINT_SYM
fn step_119() -> Unit raise {
  let t155 = set_tac(@list.List([]))
  thm_store.set("DISJOINT_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, DISJOINT(s, t) == DISJOINT(t, s)"),
      t155,
    ),
  )
}

///|
/// DISJOINT_EMPTY
fn step_120() -> Unit raise {
  let t156 = set_tac(@list.List([]))
  thm_store.set("DISJOINT_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, DISJOINT({}, s) && DISJOINT(s, {})"),
      t156,
    ),
  )
}

///|
/// DISJOINT_EMPTY_REFL
fn step_121() -> Unit raise {
  let t157 = set_tac(@list.List([]))
  thm_store.set("DISJOINT_EMPTY_REFL",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, (s == {}) == DISJOINT(s, s)"),
      t157,
    ),
  )
}

///|
/// DISJOINT_UNION
fn step_122() -> Unit raise {
  let t158 = set_tac(@list.List([]))
  thm_store.set("DISJOINT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, DISJOINT(UNION(s, t), u) == (DISJOINT(s, u) && DISJOINT(t, u))"),
      t158,
    ),
  )
}

///|
/// DISJOINT_SING
fn step_123() -> Unit raise {
  let t159 = set_tac(@list.List([]))
  thm_store.set("DISJOINT_SING",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, ∀ a : A, DISJOINT(s, {a}) == !IN(a, s)) && (∀ s : (A) -> Bool, ∀ a : A, DISJOINT({a}, s) == !IN(a, s))"),
      t159,
    ),
  )
}

///|
/// DIFF_EMPTY
fn step_124() -> Unit raise {
  let t160 = set_tac(@list.List([]))
  thm_store.set("DIFF_EMPTY",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, DIFF(s, {}) == s"), t160),
  )
}

///|
/// EMPTY_DIFF
fn step_125() -> Unit raise {
  let t161 = set_tac(@list.List([]))
  thm_store.set("EMPTY_DIFF",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, DIFF({}, s) == {}"), t161),
  )
}

///|
/// DIFF_UNIV
fn step_126() -> Unit raise {
  let t162 = set_tac(@list.List([]))
  thm_store.set("DIFF_UNIV",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, DIFF(s, UNIV) == {}"), t162),
  )
}

///|
/// DIFF_DIFF
fn step_127() -> Unit raise {
  let t163 = set_tac(@list.List([]))
  thm_store.set("DIFF_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, DIFF(DIFF(s, t), t) == DIFF(s, t)"),
      t163,
    ),
  )
}

///|
/// DIFF_EQ_EMPTY
fn step_128() -> Unit raise {
  let t164 = set_tac(@list.List([]))
  thm_store.set("DIFF_EQ_EMPTY",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, DIFF(s, s) == {}"), t164),
  )
}

///|
/// SUBSET_DIFF
fn step_129() -> Unit raise {
  let t165 = set_tac(@list.List([]))
  thm_store.set("SUBSET_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(DIFF(s, t), s)"),
      t165,
    ),
  )
}

///|
/// COMPL_COMPL
fn step_130() -> Unit raise {
  let t166 = set_tac(@list.List([]))
  thm_store.set("COMPL_COMPL",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, DIFF(UNIV, DIFF(UNIV, s)) == s"), t166),
  )
}

///|
/// DIFF_RESTRICT
fn step_131() -> Unit raise {
  let t167 = set_tac(@list.List([]))
  thm_store.set("DIFF_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, {(x : A) | IN(x, DIFF(s, t)) && P(x)} == DIFF({(x : A) | IN(x, s) && P(x)}, {(x : A) | IN(x, t) && P(x)})"),
      t167,
    ),
  )
}

///|
/// COMPONENT
fn step_132() -> Unit raise {
  let t168 = set_tac(@list.List([]))
  thm_store.set("COMPONENT",
    @tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, IN(x, INSERT(x, s))"), t168),
  )
}

///|
/// DECOMPOSITION
fn step_133() -> Unit raise {
  let t175 = set_tac(@list.List([]))
  let t174 = @tactics.pop_assum((x171 : @kernel.Thm) => @tactics.mp_tac(x171))
  let t170 = @tactics.exists_tac(@term_syntax.parse_term("DELETE((s : (A) -> Bool), (x : A))"))
  let t169 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t176 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.gen_tac),
              @tactics.eq_tac,
            ),
            @tactics.strip_tac,
          ),
          t169,
        ),
        t170,
      ),
      t174,
    ),
    t175,
  )
  thm_store.set("DECOMPOSITION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ x : A, IN(x, s) == (∃ t : (A) -> Bool, s == INSERT(x, t) && !IN(x, t))"),
      t176,
    ),
  )
}

///|
/// SET_CASES
fn step_134() -> Unit raise {
  let t177 = @meson.meson_tac(@list.List([thm_store.get("MEMBER_NOT_EMPTY"), thm_store.get("DECOMPOSITION")]))
  thm_store.set("SET_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, s == {} || (∃ x : A, ∃ t : (A) -> Bool, s == INSERT(x, t) && !IN(x, t))"),
      t177,
    ),
  )
}

///|
/// ABSORPTION
fn step_135() -> Unit raise {
  let t178 = set_tac(@list.List([]))
  thm_store.set("ABSORPTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, IN(x, s) == (INSERT(x, s) == s)"),
      t178,
    ),
  )
}

///|
/// INSERT_INSERT
fn step_136() -> Unit raise {
  let t179 = set_tac(@list.List([]))
  thm_store.set("INSERT_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, INSERT(x, INSERT(x, s)) == INSERT(x, s)"),
      t179,
    ),
  )
}

///|
/// INSERT_COMM
fn step_137() -> Unit raise {
  let t180 = set_tac(@list.List([]))
  thm_store.set("INSERT_COMM",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ y : A, ∀ s : (A) -> Bool, INSERT(x, INSERT(y, s)) == INSERT(y, INSERT(x, s))"),
      t180,
    ),
  )
}

///|
/// INSERT_UNIV
fn step_138() -> Unit raise {
  let t181 = set_tac(@list.List([]))
  thm_store.set("INSERT_UNIV",
    @tactics.prove(@term_syntax.parse_term("∀ x : A, INSERT(x, UNIV) == UNIV"), t181),
  )
}

///|
/// NOT_INSERT_EMPTY
fn step_139() -> Unit raise {
  let t182 = set_tac(@list.List([]))
  thm_store.set("NOT_INSERT_EMPTY",
    @tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, !(INSERT(x, s) == {})"), t182),
  )
}

///|
/// NOT_EMPTY_INSERT
fn step_140() -> Unit raise {
  let t183 = set_tac(@list.List([]))
  thm_store.set("NOT_EMPTY_INSERT",
    @tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, !({} == INSERT(x, s))"), t183),
  )
}

///|
/// INSERT_UNION
fn step_141() -> Unit raise {
  let t188 = set_tac(@list.List([]))
  let t187 = @tactics.pop_assum((x184 : @kernel.Thm) => @tactics.mp_tac(x184))
  let t189 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @class.cond_cases_tac,
      ),
      t187,
    ),
    t188,
  )
  thm_store.set("INSERT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION(INSERT(x, s), t) == (if IN(x, t) { UNION(s, t) } else { INSERT(x, UNION(s, t)) })"),
      t189,
    ),
  )
}

///|
/// INSERT_UNION_EQ
fn step_142() -> Unit raise {
  let t190 = set_tac(@list.List([]))
  thm_store.set("INSERT_UNION_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION(INSERT(x, s), t) == INSERT(x, UNION(s, t))"),
      t190,
    ),
  )
}

///|
/// INSERT_INTER
fn step_143() -> Unit raise {
  let t195 = set_tac(@list.List([]))
  let t194 = @tactics.pop_assum((x191 : @kernel.Thm) => @tactics.mp_tac(x191))
  let t196 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @class.cond_cases_tac,
      ),
      t194,
    ),
    t195,
  )
  thm_store.set("INSERT_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTER(INSERT(x, s), t) == (if IN(x, t) { INSERT(x, INTER(s, t)) } else { INTER(s, t) })"),
      t196,
    ),
  )
}

///|
/// DISJOINT_INSERT
fn step_144() -> Unit raise {
  let t197 = set_tac(@list.List([]))
  thm_store.set("DISJOINT_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, DISJOINT(INSERT(x, s), t) == (DISJOINT(s, t) && !IN(x, t))"),
      t197,
    ),
  )
}

///|
/// INSERT_SUBSET
fn step_145() -> Unit raise {
  let t198 = set_tac(@list.List([]))
  thm_store.set("INSERT_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(INSERT(x, s), t) == (IN(x, t) && SUBSET(s, t))"),
      t198,
    ),
  )
}

///|
/// SUBSET_INSERT
fn step_146() -> Unit raise {
  let t199 = set_tac(@list.List([]))
  thm_store.set("SUBSET_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, !IN(x, s) → (∀ t : (A) -> Bool, SUBSET(s, INSERT(x, t)) == SUBSET(s, t))"),
      t199,
    ),
  )
}

///|
/// INSERT_DIFF
fn step_147() -> Unit raise {
  let t204 = set_tac(@list.List([]))
  let t203 = @tactics.pop_assum((x200 : @kernel.Thm) => @tactics.mp_tac(x200))
  let t205 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @class.cond_cases_tac,
      ),
      t203,
    ),
    t204,
  )
  thm_store.set("INSERT_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ x : A, DIFF(INSERT(x, s), t) == (if IN(x, t) { DIFF(s, t) } else { INSERT(x, DIFF(s, t)) })"),
      t205,
    ),
  )
}

///|
/// INSERT_AC
fn step_148() -> Unit raise {
  let t206 = @simp.rewrite_tac(@list.List([thm_store.get("INSERT_COMM"), thm_store.get("INSERT_INSERT")]))
  thm_store.set("INSERT_AC",
    @tactics.prove(
      @term_syntax.parse_term("INSERT((x : A), INSERT((y : A), (s : (A) -> Bool))) == INSERT(y, INSERT(x, s)) && INSERT(x, INSERT(x, s)) == INSERT(x, s)"),
      t206,
    ),
  )
}

///|
/// INTER_ACI
fn step_149() -> Unit raise {
  let t207 = set_tac(@list.List([]))
  thm_store.set("INTER_ACI",
    @tactics.prove(
      @term_syntax.parse_term("INTER((p : (A) -> Bool), (q : (A) -> Bool)) == INTER(q, p) && INTER(INTER(p, q), (r : (A) -> Bool)) == INTER(p, INTER(q, r)) && INTER(p, INTER(q, r)) == INTER(q, INTER(p, r)) && INTER(p, p) == p && INTER(p, INTER(p, q)) == INTER(p, q)"),
      t207,
    ),
  )
}

///|
/// UNION_ACI
fn step_150() -> Unit raise {
  let t208 = set_tac(@list.List([]))
  thm_store.set("UNION_ACI",
    @tactics.prove(
      @term_syntax.parse_term("UNION((p : (A) -> Bool), (q : (A) -> Bool)) == UNION(q, p) && UNION(UNION(p, q), (r : (A) -> Bool)) == UNION(p, UNION(q, r)) && UNION(p, UNION(q, r)) == UNION(q, UNION(p, r)) && UNION(p, p) == p && UNION(p, UNION(p, q)) == UNION(p, q)"),
      t208,
    ),
  )
}

///|
/// DELETE_NON_ELEMENT
fn step_151() -> Unit raise {
  let t209 = set_tac(@list.List([]))
  thm_store.set("DELETE_NON_ELEMENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, !IN(x, s) == (DELETE(s, x) == s)"),
      t209,
    ),
  )
}

///|
/// IN_DELETE_EQ
fn step_152() -> Unit raise {
  let t210 = set_tac(@list.List([]))
  thm_store.set("IN_DELETE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ x : A, ∀ x' : A, (IN(x, s) == IN(x', s)) == (IN(x, DELETE(s, x')) == IN(x', DELETE(s, x)))"),
      t210,
    ),
  )
}

///|
/// EMPTY_DELETE
fn step_153() -> Unit raise {
  let t211 = set_tac(@list.List([]))
  thm_store.set("EMPTY_DELETE",
    @tactics.prove(@term_syntax.parse_term("∀ x : A, DELETE({}, x) == {}"), t211),
  )
}

///|
/// DELETE_DELETE
fn step_154() -> Unit raise {
  let t212 = set_tac(@list.List([]))
  thm_store.set("DELETE_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, DELETE(DELETE(s, x), x) == DELETE(s, x)"),
      t212,
    ),
  )
}

///|
/// DELETE_COMM
fn step_155() -> Unit raise {
  let t213 = set_tac(@list.List([]))
  thm_store.set("DELETE_COMM",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ y : A, ∀ s : (A) -> Bool, DELETE(DELETE(s, x), y) == DELETE(DELETE(s, y), x)"),
      t213,
    ),
  )
}

///|
/// DELETE_SUBSET
fn step_156() -> Unit raise {
  let t214 = set_tac(@list.List([]))
  thm_store.set("DELETE_SUBSET",
    @tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, SUBSET(DELETE(s, x), s)"), t214),
  )
}

///|
/// SUBSET_DELETE
fn step_157() -> Unit raise {
  let t215 = set_tac(@list.List([]))
  thm_store.set("SUBSET_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, DELETE(t, x)) == (!IN(x, s) && SUBSET(s, t))"),
      t215,
    ),
  )
}

///|
/// SUBSET_INSERT_DELETE
fn step_158() -> Unit raise {
  let t216 = set_tac(@list.List([]))
  thm_store.set("SUBSET_INSERT_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, INSERT(x, t)) == SUBSET(DELETE(s, x), t)"),
      t216,
    ),
  )
}

///|
/// DIFF_INSERT
fn step_159() -> Unit raise {
  let t217 = set_tac(@list.List([]))
  thm_store.set("DIFF_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ x : A, DIFF(s, INSERT(x, t)) == DIFF(DELETE(s, x), t)"),
      t217,
    ),
  )
}

///|
/// PSUBSET_INSERT_SUBSET
fn step_160() -> Unit raise {
  let t218 = set_tac(@list.List([]))
  thm_store.set("PSUBSET_INSERT_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, PSUBSET(s, t) == (∃ x : A, !IN(x, s) && SUBSET(INSERT(x, s), t))"),
      t218,
    ),
  )
}

///|
/// DELETE_INSERT
fn step_161() -> Unit raise {
  let t223 = set_tac(@list.List([]))
  let t222 = @tactics.pop_assum((x219 : @kernel.Thm) => @tactics.mp_tac(x219))
  let t224 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @class.cond_cases_tac,
      ),
      t222,
    ),
    t223,
  )
  thm_store.set("DELETE_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ y : A, ∀ s : (A) -> Bool, DELETE(INSERT(x, s), y) == (if x == y { DELETE(s, y) } else { INSERT(x, DELETE(s, y)) })"),
      t224,
    ),
  )
}

///|
/// INSERT_DELETE
fn step_162() -> Unit raise {
  let t225 = set_tac(@list.List([]))
  thm_store.set("INSERT_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, IN(x, s) → INSERT(x, DELETE(s, x)) == s"),
      t225,
    ),
  )
}

///|
/// DELETE_INTER
fn step_163() -> Unit raise {
  let t226 = set_tac(@list.List([]))
  thm_store.set("DELETE_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ x : A, INTER(DELETE(s, x), t) == DELETE(INTER(s, t), x)"),
      t226,
    ),
  )
}

///|
/// DISJOINT_DELETE_SYM
fn step_164() -> Unit raise {
  let t227 = set_tac(@list.List([]))
  thm_store.set("DISJOINT_DELETE_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ x : A, DISJOINT(DELETE(s, x), t) == DISJOINT(DELETE(t, x), s)"),
      t227,
    ),
  )
}

///|
/// UNIONS_0
fn step_165() -> Unit raise {
  let t228 = set_tac(@list.List([]))
  thm_store.set("UNIONS_0",
    @tactics.prove(@term_syntax.parse_term("(UNIONS : (((A) -> Bool) -> Bool, A) -> Bool)(({} : ((A) -> Bool) -> Bool)) == ({} : (A) -> Bool)"), t228),
  )
}

///|
/// UNIONS_1
fn step_166() -> Unit raise {
  let t229 = set_tac(@list.List([]))
  thm_store.set("UNIONS_1",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, UNIONS({s}) == s"), t229),
  )
}

///|
/// UNIONS_2
fn step_167() -> Unit raise {
  let t230 = set_tac(@list.List([]))
  thm_store.set("UNIONS_2",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNIONS({s, t}) == UNION(s, t)"),
      t230,
    ),
  )
}

///|
/// UNIONS_INSERT
fn step_168() -> Unit raise {
  let t231 = set_tac(@list.List([]))
  thm_store.set("UNIONS_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ u : ((A) -> Bool) -> Bool, UNIONS(INSERT(s, u)) == UNION(s, UNIONS(u))"),
      t231,
    ),
  )
}

///|
/// FORALL_IN_UNIONS
fn step_169() -> Unit raise {
  let t232 = set_tac(@list.List([]))
  thm_store.set("FORALL_IN_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : ((A) -> Bool) -> Bool, (∀ x : A, IN(x, UNIONS(s)) → P(x)) == (∀ t : (A) -> Bool, ∀ x : A, IN(t, s) && IN(x, t) → P(x))"),
      t232,
    ),
  )
}

///|
/// EXISTS_IN_UNIONS
fn step_170() -> Unit raise {
  let t233 = set_tac(@list.List([]))
  thm_store.set("EXISTS_IN_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ s : ((A) -> Bool) -> Bool, (∃ x : A, IN(x, UNIONS(s)) && P(x)) == (∃ t : (A) -> Bool, ∃ x : A, IN(t, s) && IN(x, t) && P(x))"),
      t233,
    ),
  )
}

///|
/// EMPTY_UNIONS
fn step_171() -> Unit raise {
  let t234 = set_tac(@list.List([]))
  thm_store.set("EMPTY_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, (UNIONS(s) == {}) == (∀ t : (A) -> Bool, IN(t, s) → t == {})"),
      t234,
    ),
  )
}

///|
/// INTER_UNIONS
fn step_172() -> Unit raise {
  let t236 = @meson.meson_tac(@list.List([thm_store.get("IN_INTER")]))
  let t235 = @simp.rewrite_tac(
    @list.List([thm_store.get("IN_UNIONS"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_INTER")]),
  )
  let t237 = @tactics.then_tac(
    @tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("EXTENSION")])), t235),
    t236,
  )
  thm_store.set("INTER_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : ((A) -> Bool) -> Bool, ∀ t : (A) -> Bool, INTER(UNIONS(s), t) == UNIONS({INTER((x : (A) -> Bool), t) | IN(x, s)})) && (∀ s : ((A) -> Bool) -> Bool, ∀ t : (A) -> Bool, INTER(t, UNIONS(s)) == UNIONS({INTER(t, (x : (A) -> Bool)) | IN(x, s)}))"),
      t237,
    ),
  )
}

///|
/// UNIONS_SUBSET
fn step_173() -> Unit raise {
  let t238 = set_tac(@list.List([]))
  thm_store.set("UNIONS_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ t : (A) -> Bool, SUBSET(UNIONS(f), t) == (∀ s : (A) -> Bool, IN(s, f) → SUBSET(s, t))"),
      t238,
    ),
  )
}

///|
/// SUBSET_UNIONS
fn step_174() -> Unit raise {
  let t239 = set_tac(@list.List([]))
  thm_store.set("SUBSET_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ g : ((A) -> Bool) -> Bool, SUBSET(f, g) → SUBSET(UNIONS(f), UNIONS(g))"),
      t239,
    ),
  )
}

///|
/// UNIONS_UNION
fn step_175() -> Unit raise {
  let t240 = set_tac(@list.List([]))
  thm_store.set("UNIONS_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ t : ((A) -> Bool) -> Bool, UNIONS(UNION(s, t)) == UNION(UNIONS(s), UNIONS(t))"),
      t240,
    ),
  )
}

///|
/// INTERS_UNION
fn step_176() -> Unit raise {
  let t241 = set_tac(@list.List([]))
  thm_store.set("INTERS_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ t : ((A) -> Bool) -> Bool, INTERS(UNION(s, t)) == INTER(INTERS(s), INTERS(t))"),
      t241,
    ),
  )
}

///|
/// UNIONS_MONO
fn step_177() -> Unit raise {
  let t242 = set_tac(@list.List([]))
  thm_store.set("UNIONS_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ t : ((A) -> Bool) -> Bool, (∀ x : (A) -> Bool, IN(x, s) → (∃ y : (A) -> Bool, IN(y, t) && SUBSET(x, y))) → SUBSET(UNIONS(s), UNIONS(t))"),
      t242,
    ),
  )
}

///|
/// UNIONS_MONO_IMAGE
fn step_178() -> Unit raise {
  let t243 = set_tac(@list.List([]))
  thm_store.set("UNIONS_MONO_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> Bool, ∀ g : (A, B) -> Bool, ∀ s : (A) -> Bool, (∀ x : A, IN(x, s) → SUBSET(f(x), g(x))) → SUBSET(UNIONS(IMAGE(f, s)), UNIONS(IMAGE(g, s)))"),
      t243,
    ),
  )
}

///|
/// UNIONS_UNIV
fn step_179() -> Unit raise {
  let t244 = @meson.meson_tac(@list.List([thm_store.get("IN_SING")]))
  let t245 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_UNIONS"), thm_store.get("IN_UNIV")])),
    t244,
  )
  thm_store.set("UNIONS_UNIV",
    @tactics.prove(@term_syntax.parse_term("(UNIONS : (((A) -> Bool) -> Bool, A) -> Bool)((UNIV : ((A) -> Bool) -> Bool)) == (UNIV : (A) -> Bool)"), t245),
  )
}

///|
/// UNIONS_INSERT_EMPTY
fn step_180() -> Unit raise {
  let t247 = @meson.meson_tac(@list.List([thm_store.get("NOT_IN_EMPTY")]))
  let t246 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIONS"), thm_store.get("IN_INSERT")]))
  let t248 = @tactics.then_tac(
    @tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("EXTENSION")])), t246),
    t247,
  )
  thm_store.set("UNIONS_INSERT_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, UNIONS(INSERT({}, s)) == UNIONS(s)"),
      t248,
    ),
  )
}

///|
/// UNIONS_DELETE_EMPTY
fn step_181() -> Unit raise {
  let t250 = @meson.meson_tac(@list.List([thm_store.get("NOT_IN_EMPTY")]))
  let t249 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIONS"), thm_store.get("IN_DELETE")]))
  let t251 = @tactics.then_tac(
    @tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("EXTENSION")])), t249),
    t250,
  )
  thm_store.set("UNIONS_DELETE_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, UNIONS(DELETE(s, {})) == UNIONS(s)"),
      t251,
    ),
  )
}

///|
/// INTERS_0
fn step_182() -> Unit raise {
  let t252 = set_tac(@list.List([]))
  thm_store.set("INTERS_0", @tactics.prove(@term_syntax.parse_term("(INTERS : (((A) -> Bool) -> Bool, A) -> Bool)(({} : ((A) -> Bool) -> Bool)) == (UNIV : (A) -> Bool)"), t252))
}

///|
/// INTERS_1
fn step_183() -> Unit raise {
  let t253 = set_tac(@list.List([]))
  thm_store.set("INTERS_1",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, INTERS({s}) == s"), t253),
  )
}

///|
/// INTERS_2
fn step_184() -> Unit raise {
  let t254 = set_tac(@list.List([]))
  thm_store.set("INTERS_2",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTERS({s, t}) == INTER(s, t)"),
      t254,
    ),
  )
}

///|
/// INTERS_INSERT
fn step_185() -> Unit raise {
  let t255 = set_tac(@list.List([]))
  thm_store.set("INTERS_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ u : ((A) -> Bool) -> Bool, INTERS(INSERT(s, u)) == INTER(s, INTERS(u))"),
      t255,
    ),
  )
}

///|
/// SUBSET_INTERS
fn step_186() -> Unit raise {
  let t256 = set_tac(@list.List([]))
  thm_store.set("SUBSET_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : ((A) -> Bool) -> Bool, SUBSET(s, INTERS(f)) == (∀ t : (A) -> Bool, IN(t, f) → SUBSET(s, t))"),
      t256,
    ),
  )
}

///|
/// INTERS_SUBSET
fn step_187() -> Unit raise {
  let t257 = set_tac(@list.List([]))
  thm_store.set("INTERS_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ u : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, !(u == {}) && (∀ t : (A) -> Bool, IN(t, u) → SUBSET(t, s)) → SUBSET(INTERS(u), s)"),
      t257,
    ),
  )
}

///|
/// INTERS_SUBSET_STRONG
fn step_188() -> Unit raise {
  let t258 = set_tac(@list.List([]))
  thm_store.set("INTERS_SUBSET_STRONG",
    @tactics.prove(
      @term_syntax.parse_term("∀ u : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, (∃ t : (A) -> Bool, IN(t, u) && SUBSET(t, s)) → SUBSET(INTERS(u), s)"),
      t258,
    ),
  )
}

///|
/// INTERS_ANTIMONO
fn step_189() -> Unit raise {
  let t259 = set_tac(@list.List([]))
  thm_store.set("INTERS_ANTIMONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ g : ((A) -> Bool) -> Bool, SUBSET(g, f) → SUBSET(INTERS(f), INTERS(g))"),
      t259,
    ),
  )
}

///|
/// INTERS_EQ_UNIV
fn step_190() -> Unit raise {
  let t260 = set_tac(@list.List([]))
  thm_store.set("INTERS_EQ_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, (INTERS(f) == UNIV) == (∀ s : (A) -> Bool, IN(s, f) → s == UNIV)"),
      t260,
    ),
  )
}

///|
/// INTERS_ANTIMONO_GEN
fn step_191() -> Unit raise {
  let t261 = set_tac(@list.List([]))
  thm_store.set("INTERS_ANTIMONO_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ t : ((A) -> Bool) -> Bool, (∀ y : (A) -> Bool, IN(y, t) → (∃ x : (A) -> Bool, IN(x, s) && SUBSET(x, y))) → SUBSET(INTERS(s), INTERS(t))"),
      t261,
    ),
  )
}

///|
/// IMAGE_CLAUSES
fn step_192() -> Unit raise {
  let t262 = @meson.meson_tac(@list.List([]))
  let t263 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("IMAGE"),
        thm_store.get("IN_ELIM_THM"),
        thm_store.get("NOT_IN_EMPTY"),
        thm_store.get("IN_INSERT"),
        thm_store.get("EXTENSION"),
      ]),
    ),
    t262,
  )
  thm_store.set("IMAGE_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("IMAGE((f : (A) -> B), {}) == {} && IMAGE(f, INSERT((x : A), (s : (A) -> Bool))) == INSERT(f(x), IMAGE(f, s))"),
      t263,
    ),
  )
}

///|
/// IMAGE_UNION
fn step_193() -> Unit raise {
  let t264 = @meson.meson_tac(@list.List([]))
  let t265 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE"), thm_store.get("IN_UNION")])),
    t264,
  )
  thm_store.set("IMAGE_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, IMAGE(f, UNION(s, t)) == UNION(IMAGE(f, s), IMAGE(f, t))"),
      t265,
    ),
  )
}

///|
/// IMAGE_ID
fn step_194() -> Unit raise {
  let t266 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE"), @theorems.thm("UNWIND_THM1")]),
  )
  thm_store.set("IMAGE_ID",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, IMAGE((x : A) => x, s) == s"), t266),
  )
}

///|
/// IMAGE_I
fn step_195() -> Unit raise {
  let t267 = @simp.rewrite_tac(@list.List([@trivia.thm("I_DEF"), thm_store.get("IMAGE_ID")]))
  thm_store.set("IMAGE_I",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, IMAGE(I, s) == s"), t267),
  )
}

///|
/// IMAGE_o
fn step_196() -> Unit raise {
  let t268 = @meson.meson_tac(@list.List([]))
  let t269 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE"), @trivia.thm("o_THM")])),
    t268,
  )
  thm_store.set("IMAGE_o",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (B) -> C, ∀ g : (A) -> B, ∀ s : (A) -> Bool, IMAGE(o(f, g), s) == IMAGE(f, IMAGE(g, s))"),
      t269,
    ),
  )
}

///|
/// IMAGE_SUBSET
fn step_197() -> Unit raise {
  let t270 = @meson.meson_tac(@list.List([]))
  let t271 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_IMAGE")])),
    t270,
  )
  thm_store.set("IMAGE_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, t) → SUBSET(IMAGE(f, s), IMAGE(f, t))"),
      t271,
    ),
  )
}

///|
/// IMAGE_INTER_INJ
fn step_198() -> Unit raise {
  let t272 = @meson.meson_tac(@list.List([]))
  let t273 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE"), thm_store.get("IN_INTER")])),
    t272,
  )
  thm_store.set("IMAGE_INTER_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, (∀ x : A, ∀ y : A, f(x) == f(y) → x == y) → IMAGE(f, INTER(s, t)) == INTER(IMAGE(f, s), IMAGE(f, t))"),
      t273,
    ),
  )
}

///|
/// IMAGE_DIFF_INJ
fn step_199() -> Unit raise {
  let t274 = set_tac(@list.List([]))
  thm_store.set("IMAGE_DIFF_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, t) && f(x) == f(y) → x == y) → IMAGE(f, DIFF(s, t)) == DIFF(IMAGE(f, s), IMAGE(f, t))"),
      t274,
    ),
  )
}

///|
/// IMAGE_DIFF_INJ_ALT
fn step_200() -> Unit raise {
  let t275 = set_tac(@list.List([]))
  thm_store.set("IMAGE_DIFF_INJ_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) && SUBSET(t, s) → IMAGE(f, DIFF(s, t)) == DIFF(IMAGE(f, s), IMAGE(f, t))"),
      t275,
    ),
  )
}

///|
/// IMAGE_DELETE_INJ
fn step_201() -> Unit raise {
  let t276 = set_tac(@list.List([]))
  thm_store.set("IMAGE_DELETE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ a : A, (∀ x : A, IN(x, s) && f(x) == f(a) → x == a) → IMAGE(f, DELETE(s, a)) == DELETE(IMAGE(f, s), f(a))"),
      t276,
    ),
  )
}

///|
/// IMAGE_DELETE_INJ_ALT
fn step_202() -> Unit raise {
  let t277 = set_tac(@list.List([]))
  thm_store.set("IMAGE_DELETE_INJ_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ a : A, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) && IN(a, s) → IMAGE(f, DELETE(s, a)) == DELETE(IMAGE(f, s), f(a))"),
      t277,
    ),
  )
}

///|
/// IMAGE_EQ_EMPTY
fn step_203() -> Unit raise {
  let t278 = @meson.meson_tac(@list.List([]))
  let t279 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("NOT_IN_EMPTY"), thm_store.get("IN_IMAGE")])),
    t278,
  )
  thm_store.set("IMAGE_EQ_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, (IMAGE(f, s) == {}) == (s == {})"),
      t279,
    ),
  )
}

///|
/// FORALL_IN_IMAGE_2
fn step_204() -> Unit raise {
  let t280 = set_tac(@list.List([]))
  thm_store.set("FORALL_IN_IMAGE_2",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ P : (B, B) -> Bool, ∀ s : (A) -> Bool, (∀ x : B, ∀ y : B, IN(x, IMAGE(f, s)) && IN(y, IMAGE(f, s)) → P(x, y)) == (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) → P(f(x), f(y)))"),
      t280,
    ),
  )
}

///|
/// IMAGE_CONST
fn step_205() -> Unit raise {
  let t283 = @meson.asm_meson_tac(@list.List([thm_store.get("MEMBER_NOT_EMPTY")]))
  let t282 = @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE"), thm_store.get("IN_SING")]))
  let t281 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IMAGE_CLAUSES")]))
  let t284 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.gen_tac),
          @class.cond_cases_tac,
        ),
        t281,
      ),
      t282,
    ),
    t283,
  )
  thm_store.set("IMAGE_CONST",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ c : B, IMAGE((x : A) => c, s) == (if s == {} { {} } else { {c} })"),
      t284,
    ),
  )
}

///|
/// SIMPLE_IMAGE
fn step_206() -> Unit raise {
  let t285 = @meson.meson_tac(@list.List([]))
  let t286 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_IMAGE")])),
    t285,
  )
  thm_store.set("SIMPLE_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, {f((x : A)) | IN(x, s)} == IMAGE(f, s)"),
      t286,
    ),
  )
}

///|
/// SIMPLE_IMAGE_GEN
fn step_207() -> Unit raise {
  let t287 = set_tac(@list.List([]))
  thm_store.set("SIMPLE_IMAGE_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ P : (A) -> Bool, {f((x : A)) | P(x)} == IMAGE(f, {(x : A) | P(x)})"),
      t287,
    ),
  )
}

///|
/// IMAGE_UNIONS
fn step_208() -> Unit raise {
  let t292 = @meson.meson_tac(@list.List([]))
  let t291 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
      @theorems.thm("UNWIND_THM2"),
      thm_store.get("IN_IMAGE"),
    ]),
  )
  let t290 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t289 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")]))
  let t288 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIONS"), thm_store.get("IN_IMAGE")]))
  let t293 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.once_rewrite_tac(@list.List([thm_store.get("EXTENSION")])),
            t288,
          ),
          t289,
        ),
        t290,
      ),
      t291,
    ),
    t292,
  )
  thm_store.set("IMAGE_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : ((A) -> Bool) -> Bool, IMAGE(f, UNIONS(s)) == UNIONS(IMAGE(IMAGE(f), s))"),
      t293,
    ),
  )
}

///|
/// FUN_IN_IMAGE
fn step_209() -> Unit raise {
  let t294 = set_tac(@list.List([]))
  thm_store.set("FUN_IN_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ x : A, IN(x, s) → IN(f(x), IMAGE(f, s))"),
      t294,
    ),
  )
}

///|
/// SURJECTIVE_IMAGE_EQ
fn step_210() -> Unit raise {
  let t295 = set_tac(@list.List([]))
  thm_store.set("SURJECTIVE_IMAGE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, (∀ y : B, IN(y, t) → (∃ x : A, f(x) == y)) && (∀ x : A, IN(f(x), t) == IN(x, s)) → IMAGE(f, s) == t"),
      t295,
    ),
  )
}

///|
/// IMAGE_EQ
fn step_211() -> Unit raise {
  let t296 = set_tac(@list.List([]))
  thm_store.set("IMAGE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (A) -> B, ∀ s : (A) -> Bool, (∀ x : A, IN(x, s) → f(x) == g(x)) → IMAGE(f, s) == IMAGE(g, s)"),
      t296,
    ),
  )
}

///|
/// EMPTY_GSPEC
fn step_212() -> Unit raise {
  let t297 = set_tac(@list.List([]))
  thm_store.set("EMPTY_GSPEC", @tactics.prove(@term_syntax.parse_term("{(x : A) | false} == {}"), t297))
}

///|
/// UNIV_GSPEC
fn step_213() -> Unit raise {
  let t298 = set_tac(@list.List([]))
  thm_store.set("UNIV_GSPEC", @tactics.prove(@term_syntax.parse_term("{(x : A) | true} == UNIV"), t298))
}

///|
/// SING_GSPEC
fn step_214() -> Unit raise {
  let t299 = set_tac(@list.List([]))
  thm_store.set("SING_GSPEC",
    @tactics.prove(
      @term_syntax.parse_term("(∀ a : A, {(x : A) | x == a} == {a}) && (∀ a : A, {(x : A) | a == x} == {a})"),
      t299,
    ),
  )
}

///|
/// SING_ALT
fn step_215() -> Unit raise {
  let t300 = set_tac(@list.List([]))
  thm_store.set("SING_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, (∃ x : A, s == {x}) == existsunique((x : A) => IN(x, s))"),
      t300,
    ),
  )
}

///|
/// IN_GSPEC
fn step_216() -> Unit raise {
  let t301 = set_tac(@list.List([]))
  thm_store.set("IN_GSPEC",
    @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, {(x : A) | IN(x, s)} == s"), t301),
  )
}

///|
/// IN_ELIM_PAIR_THM
fn step_217() -> Unit raise {
  let t302 = @meson.meson_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t303 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM")])),
    t302,
  )
  thm_store.set("IN_ELIM_PAIR_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A, B) -> Bool, ∀ a : A, ∀ b : B, IN((a, b), {((x : A), (y : B)) | P(x, y)}) == P(a, b)"),
      t303,
    ),
  )
}

///|
/// IN_ELIM_TRIPLE_THM
fn step_218() -> Unit raise {
  let t304 = @meson.meson_tac(@list.List([]))
  let t305 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), @pair.thm("PAIR_EQ")])),
    t304,
  )
  thm_store.set("IN_ELIM_TRIPLE_THM",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : (A, B, C) -> Bool, ∀ a : A, ∀ b : B, ∀ c : C, IN((a, b, c), {((x : A), (y : B), (z : C)) | P(x, y, z)}) == P(a, b, c)) && (∀ P : (A, B, C) -> Bool, ∀ a : A, ∀ b : B, ∀ c : C, IN(((a, b), c), {(((x : A), (y : B)), (z : C)) | P(x, y, z)}) == P(a, b, c))"),
      t305,
    ),
  )
}

///|
/// IN_ELIM_QUAD_THM
fn step_219() -> Unit raise {
  let t306 = @meson.meson_tac(@list.List([]))
  let t307 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), @pair.thm("PAIR_EQ")])),
    t306,
  )
  thm_store.set("IN_ELIM_QUAD_THM",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : (A, B, C, D) -> Bool, ∀ a : A, ∀ b : B, ∀ c : C, ∀ d : D, IN((a, b, c, d), {((w : A), (x : B), (y : C), (z : D)) | P(w, x, y, z)}) == P(a, b, c, d)) && (∀ P : (A, B, C, D) -> Bool, ∀ a : A, ∀ b : B, ∀ c : C, ∀ d : D, IN(((a, b), c, d), {(((w : A), (x : B)), (y : C), (z : D)) | P(w, x, y, z)}) == P(a, b, c, d)) && (∀ P : (A, B, C, D) -> Bool, ∀ a : A, ∀ b : B, ∀ c : C, ∀ d : D, IN((((a, b), c), d), {((((w : A), (x : B)), (y : C)), (z : D)) | P(w, x, y, z)}) == P(a, b, c, d))"),
      t307,
    ),
  )
}

///|
/// SET_PAIR_THM
fn step_220() -> Unit raise {
  let t308 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("EXTENSION"),
      @pair.thm("FORALL_PAIR_THM"),
      thm_store.get("IN_ELIM_THM"),
      thm_store.get("IN_ELIM_PAIR_THM"),
    ]),
  )
  thm_store.set("SET_PAIR_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A, B)) -> Bool, {(p : (A, B)) | P(p)} == {((a : A), (b : B)) | P((a, b))}"),
      t308,
    ),
  )
}

///|
/// SET_PROVE_CASES
fn step_221() -> Unit raise {
  let t309 = @meson.meson_tac(@list.List([thm_store.get("SET_CASES")]))
  thm_store.set("SET_PROVE_CASES",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, P({}) && (∀ a : A, ∀ s : (A) -> Bool, !IN(a, s) → P(INSERT(a, s))) → (∀ s : (A) -> Bool, P(s))"),
      t309,
    ),
  )
}

///|
/// UNIONS_SINGS_GEN
fn step_222() -> Unit raise {
  let t310 = set_tac(@list.List([]))
  let t311 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("UNIONS_GSPEC")])),
    t310,
  )
  thm_store.set("UNIONS_SINGS_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, UNIONS({{(x : A)} | P(x)}) == {(x : A) | P(x)}"),
      t311,
    ),
  )
}

///|
/// UNIONS_SINGS
fn step_223() -> Unit raise {
  let t312 = set_tac(@list.List([]))
  let t313 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("UNIONS_GSPEC")])),
    t312,
  )
  thm_store.set("UNIONS_SINGS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, UNIONS({{(x : A)} | IN(x, s)}) == s"),
      t313,
    ),
  )
}

///|
/// IMAGE_INTERS
fn step_224() -> Unit raise {
  let t314 = set_tac(@list.List([]))
  let t315 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INTERS_IMAGE")])),
    t314,
  )
  thm_store.set("IMAGE_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : ((A) -> Bool) -> Bool, !(s == {}) && (∀ x : A, ∀ y : A, IN(x, UNIONS(s)) && IN(y, UNIONS(s)) && f(x) == f(y) → x == y) → IMAGE(f, INTERS(s)) == INTERS(IMAGE(IMAGE(f), s))"),
      t315,
    ),
  )
}

///|
/// DIFF_INTERS
fn step_225() -> Unit raise {
  let t316 = set_tac(@list.List([]))
  let t317 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("UNIONS_GSPEC")])),
    t316,
  )
  thm_store.set("DIFF_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : ((A) -> Bool) -> Bool, DIFF(u, INTERS(s)) == UNIONS({DIFF(u, (t : (A) -> Bool)) | IN(t, s)})"),
      t317,
    ),
  )
}

///|
/// INTERS_UNIONS
fn step_226() -> Unit raise {
  let t318 = set_tac(@list.List([]))
  let t319 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("DIFF_INTERS"))])),
    t318,
  )
  thm_store.set("INTERS_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, INTERS(s) == DIFF(UNIV, UNIONS({DIFF(UNIV, (t : (A) -> Bool)) | IN(t, s)}))"),
      t319,
    ),
  )
}

///|
/// UNIONS_INTERS
fn step_227() -> Unit raise {
  let t322 = @meson.meson_tac(@list.List([]))
  let t321 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("IN_UNIONS"),
      thm_store.get("IN_UNIV"),
      thm_store.get("IN_DIFF"),
      thm_store.get("INTERS_GSPEC"),
      thm_store.get("IN_ELIM_THM"),
    ]),
  )
  let t323 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.gen_rewrite_tac(
          fn(
            x320 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            x320
          },
          @list.List([thm_store.get("EXTENSION")]),
        ),
      ),
      t321,
    ),
    t322,
  )
  thm_store.set("UNIONS_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, UNIONS(s) == DIFF(UNIV, INTERS({DIFF(UNIV, (t : (A) -> Bool)) | IN(t, s)}))"),
      t323,
    ),
  )
}

///|
/// UNIONS_DIFF
fn step_228() -> Unit raise {
  let t324 = set_tac(@list.List([]))
  let t325 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("UNIONS_GSPEC")])),
    t324,
  )
  thm_store.set("UNIONS_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ t : (A) -> Bool, DIFF(UNIONS(s), t) == UNIONS({DIFF((x : (A) -> Bool), t) | IN(x, s)})"),
      t325,
    ),
  )
}

///|
/// DIFF_UNIONS
fn step_229() -> Unit raise {
  let t326 = set_tac(@list.List([]))
  let t327 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INTERS_GSPEC")])),
    t326,
  )
  thm_store.set("DIFF_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : ((A) -> Bool) -> Bool, DIFF(u, UNIONS(s)) == INTER(u, INTERS({DIFF(u, (t : (A) -> Bool)) | IN(t, s)}))"),
      t327,
    ),
  )
}

///|
/// DIFF_UNIONS_NONEMPTY
fn step_230() -> Unit raise {
  let t328 = set_tac(@list.List([]))
  let t329 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INTERS_GSPEC")])),
    t328,
  )
  thm_store.set("DIFF_UNIONS_NONEMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ u : (A) -> Bool, ∀ s : ((A) -> Bool) -> Bool, !(s == {}) → DIFF(u, UNIONS(s)) == INTERS({DIFF(u, (t : (A) -> Bool)) | IN(t, s)})"),
      t329,
    ),
  )
}

///|
/// INTERS_OVER_UNIONS
fn step_231() -> Unit raise {
  let t336 = @meson.meson_tac(@list.List([]))
  let t335 = @simp.rewrite_tac(
    @list.List([@class.thm("RIGHT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM")]),
  )
  let t334 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : B)"))
  let t333 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIONS"), thm_store.get("IN_ELIM_THM")]))
  let t332 = @simp.rewrite_tac(
    @list.List([thm_store.get("SIMPLE_IMAGE"), thm_store.get("INTERS_IMAGE"), thm_store.get("UNIONS_IMAGE"), thm_store.get("UNIONS_GSPEC")]),
  )
  let t331 = @simp.gen_rewrite_tac(
    fn(
      x330 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x330
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t337 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t331),
            t332,
          ),
          t333,
        ),
        t334,
      ),
      t335,
    ),
    t336,
  )
  thm_store.set("INTERS_OVER_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, (B) -> Bool) -> Bool, ∀ s : (A) -> Bool, INTERS({UNIONS(f((x : A))) | IN(x, s)}) == UNIONS({INTERS({g((x : A)) | IN(x, s)}) | g : (A, B) -> Bool | ∀ x : A, IN(x, s) → IN(g(x), f(x))})"),
      t337,
    ),
  )
}

///|
/// INTER_INTERS
fn step_232() -> Unit raise {
  let t339 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t338 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INTERS_0"), thm_store.get("INTER_UNIV"), thm_store.get("INTERS_GSPEC")]),
  )
  let t340 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.strip_tac),
        @class.cond_cases_tac,
      ),
      t338,
    ),
    t339,
  )
  thm_store.set("INTER_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("(∀ f : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, INTER(s, INTERS(f)) == (if f == {} { s } else { INTERS({INTER(s, (t : (A) -> Bool)) | IN(t, f)}) })) && (∀ f : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, INTER(INTERS(f), s) == (if f == {} { s } else { INTERS({INTER((t : (A) -> Bool), s) | IN(t, f)}) }))"),
      t340,
    ),
  )
}

///|
/// UNIONS_OVER_INTERS
fn step_233() -> Unit raise {
  let t348 = @meson.meson_tac(@list.List([]))
  let t347 = @simp.rewrite_tac(
    @list.List([@theorems.thm("AND_FORALL_THM"), @equal.gsym(@class.thm("SKOLEM_THM"))]),
  )
  let t346 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_FORALL_THM"),
      @class.thm("NOT_IMP"),
      @class.thm("NOT_EXISTS_THM"),
    ]),
  )
  let t345 = @simp.once_rewrite_tac(
    @list.List([@class.taut(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == (!p == !q)"))]),
  )
  let t344 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INTERS"), thm_store.get("IN_ELIM_THM")]))
  let t343 = @simp.rewrite_tac(
    @list.List([thm_store.get("SIMPLE_IMAGE"), thm_store.get("INTERS_IMAGE"), thm_store.get("UNIONS_IMAGE"), thm_store.get("INTERS_GSPEC")]),
  )
  let t342 = @simp.gen_rewrite_tac(
    fn(
      x341 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x341
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t349 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t342),
                t343,
              ),
              t344,
            ),
            @tactics.gen_tac,
          ),
          t345,
        ),
        t346,
      ),
      t347,
    ),
    t348,
  )
  thm_store.set("UNIONS_OVER_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, (B) -> Bool) -> Bool, ∀ s : (A) -> Bool, UNIONS({INTERS(f((x : A))) | IN(x, s)}) == INTERS({UNIONS({g((x : A)) | IN(x, s)}) | g : (A, B) -> Bool | ∀ x : A, IN(x, s) → IN(g(x), f(x))})"),
      t349,
    ),
  )
}

///|
/// UNIONS_EQ_INTERS
fn step_234() -> Unit raise {
  let t350 = set_tac(@list.List([]))
  let t351 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        set_rule(
          @term_syntax.parse_term("(∃ s : _, (f : (_) -> Bool) == {s}) == (!(f == {}) && (∀ s : _, ∀ t : _, IN(s, f) && IN(t, f) → s == t))"),
        ),
      ]),
    ),
    t350,
  )
  thm_store.set("UNIONS_EQ_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, (UNIONS(f) == INTERS(f)) == (∃ s : (A) -> Bool, f == {s})"),
      t351,
    ),
  )
}

///|
/// EXISTS_UNIQUE_UNIONS_INTERS
fn step_235() -> Unit raise {
  let t352 = set_tac(@list.List([]))
  let t353 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("UNIONS_EQ_INTERS")])),
    t352,
  )
  thm_store.set("EXISTS_UNIQUE_UNIONS_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, existsunique((s : (A) -> Bool) => P(s)) == (UNIONS({(s : (A) -> Bool) | P(s)}) == INTERS({(s : (A) -> Bool) | P(s)}))"),
      t353,
    ),
  )
}

///|
/// IMAGE_INTERS_SUBSET
fn step_236() -> Unit raise {
  let t354 = set_tac(@list.List([]))
  let t355 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INTERS_IMAGE")])),
    t354,
  )
  thm_store.set("IMAGE_INTERS_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : ((A) -> Bool) -> Bool, SUBSET(IMAGE(f, INTERS(g)), INTERS(IMAGE(IMAGE(f), g)))"),
      t355,
    ),
  )
}

///|
/// IMAGE_INTER_SUBSET
fn step_237() -> Unit raise {
  let t356 = set_tac(@list.List([]))
  thm_store.set("IMAGE_INTER_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(IMAGE(f, INTER(s, t)), INTER(IMAGE(f, s), IMAGE(f, t)))"),
      t356,
    ),
  )
}

///|
/// IMAGE_INTER_SATURATED_GEN
fn step_238() -> Unit raise {
  let t357 = set_tac(@list.List([]))
  thm_store.set("IMAGE_INTER_SATURATED_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, SUBSET({(x : A) | IN(x, u) && IN(f(x), IMAGE(f, s))}, s) && SUBSET(t, u) || SUBSET({(x : A) | IN(x, u) && IN(f(x), IMAGE(f, t))}, t) && SUBSET(s, u) → IMAGE(f, INTER(s, t)) == INTER(IMAGE(f, s), IMAGE(f, t))"),
      t357,
    ),
  )
}

///|
/// IMAGE_INTERS_SATURATED_GEN
fn step_239() -> Unit raise {
  let t362 = set_tac(@list.List([]))
  let t361 = @simp.rewrite_tac(
    @list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("FORALL_UNWIND_THM2")]),
  )
  let t360 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t359 = @simp.rewrite_tac(
    @list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), thm_store.get("IN_ELIM_THM"), thm_store.get("NOT_IN_EMPTY")]),
  )
  let t358 = @simp.rewrite_tac(
    @list.List([thm_store.get("INTERS_IMAGE"), thm_store.get("IN_INTERS"), thm_store.get("IN_IMAGE")]),
  )
  let t363 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.once_rewrite_tac(@list.List([thm_store.get("EXTENSION")])),
            t358,
          ),
          t359,
        ),
        t360,
      ),
      t361,
    ),
    t362,
  )
  let lemma = @tactics.prove(
    @term_syntax.parse_term("!((g : ((_) -> Bool) -> Bool) == {}) && (∀ t : (_) -> Bool, IN(t, g) → SUBSET(t, (u : (_) -> Bool)) && SUBSET({(x : _) | IN(x, u) && IN((f : (_) -> _)(x), IMAGE(f, t))}, t)) → IMAGE(f, INTERS(g)) == INTERS(IMAGE(IMAGE(f), g))"),
    t363,
  )
  let t388 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t389 = @tactics.then_tac(@tactics.match_mp_tac(lemma), t388)
  let t387 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t386 = @tactics.exists_tac(@term_syntax.parse_term("(u : (A) -> Bool)"))
  let t390 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.match_mp_tac(thm_store.get("IMAGE_INTER_SATURATED_GEN")),
        t386,
      ),
      t387,
    ),
    t389,
  ])
  let t385 = @tactics.match_mp_tac(
    set_rule(
      @term_syntax.parse_term("IMAGE((f : (_) -> _), INTER((s : (_) -> Bool), (t : (_) -> Bool))) == INTER(IMAGE(f, s), IMAGE(f, t)) && IMAGE(f, t) == (u : (_) -> Bool) → IMAGE(f, INTER(s, t)) == INTER(IMAGE(f, s), u)"),
    ),
  )
  let t384 = @simp.rewrite_tac(@list.List([thm_store.get("IMAGE_CLAUSES"), thm_store.get("INTERS_INSERT")]))
  let t383 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("IMAGE_CLAUSES"), thm_store.get("INTERS_0"), thm_store.get("INTERS_1")]),
  )
  let t382 = @class.asm_cases_tac(
    @term_syntax.parse_term("DELETE((g : ((A) -> Bool) -> Bool), (s : (A) -> Bool)) == {}"),
  )
  let t381 = @simp.rewrite_tac(
    @list.List([thm_store.get("FORALL_IN_INSERT"), thm_store.get("NOT_INSERT_EMPTY")]),
  )
  let t378 = @drule.match_mp(
    set_rule(@term_syntax.parse_term("IN((x : _), (s : (_) -> Bool)) → s == INSERT(x, DELETE(s, x))")),
  )
  let t380 = @tactics.first_x_assum(fn(
    x379 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(t378(x379))
  })
  let t374 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x368 : @kernel.Thm) => @tactics.mp_tac(x368),
      (x371 : @kernel.Thm) => @tactics.assume_tac(x371),
    ),
  )
  let t367 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t366 = @list.List([
    @tactics.all_tac,
    @meson.meson_tac(@list.List([lemma])),
  ])
  let t365 = @simp.asm_simp_tac(
    @list.List([set_rule(@term_syntax.parse_term("!IN((s : _), (g : (_) -> Bool)) → DELETE(g, s) == g"))]),
  )
  let t364 = @class.asm_cases_tac(@term_syntax.parse_term("IN((s : (A) -> Bool), (g : ((A) -> Bool) -> Bool))"))
  let t391 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.thenl(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.repeat_tac(@tactics.gen_tac),
                              t364,
                            ),
                            t365,
                          ),
                          t366,
                        ),
                        t367,
                      ),
                      t374,
                    ),
                    t380,
                  ),
                  t381,
                ),
                @tactics.strip_tac,
              ),
              t382,
            ),
            t383,
          ),
          t384,
        ),
        t385,
      ),
      @tactics.conj_tac,
    ),
    t390,
  )
  thm_store.set("IMAGE_INTERS_SATURATED_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, ∀ u : (A) -> Bool, !(g == {}) && (∀ t : (A) -> Bool, IN(t, g) → SUBSET(t, u)) && (∀ t : (A) -> Bool, IN(t, DELETE(g, s)) → SUBSET({(x : A) | IN(x, u) && IN(f(x), IMAGE(f, t))}, t)) → IMAGE(f, INTERS(g)) == INTERS(IMAGE(IMAGE(f), g))"),
      t391,
    ),
  )
}

///|
/// IMAGE_INTER_SATURATED
fn step_240() -> Unit raise {
  let t392 = set_tac(@list.List([]))
  thm_store.set("IMAGE_INTER_SATURATED",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET({(x : A) | IN(f(x), IMAGE(f, s))}, s) || SUBSET({(x : A) | IN(f(x), IMAGE(f, t))}, t) → IMAGE(f, INTER(s, t)) == INTER(IMAGE(f, s), IMAGE(f, t))"),
      t392,
    ),
  )
}

///|
/// IMAGE_INTERS_SATURATED
fn step_241() -> Unit raise {
  let t399 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_UNIV"), thm_store.get("SUBSET_UNIV")]))
  let t397 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t398 = @tactics.map_every(
    @tactics.exists_tac,
    @list.List([@term_syntax.parse_term("(s : (A) -> Bool)"), t397]),
  )
  let t393 = @tactics.match_mp_tac(thm_store.get("IMAGE_INTERS_SATURATED_GEN"))
  let t400 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t393),
      t398,
    ),
    t399,
  )
  thm_store.set("IMAGE_INTERS_SATURATED",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, !(g == {}) && (∀ t : (A) -> Bool, IN(t, DELETE(g, s)) → SUBSET({(x : A) | IN(f(x), IMAGE(f, t))}, t)) → IMAGE(f, INTERS(g)) == INTERS(IMAGE(IMAGE(f), g))"),
      t400,
    ),
  )
}

///|
/// FINITE_INDUCT_STRONG
fn step_242() -> Unit raise {
  let t415 = @simp.asm_rewrite_tac(@list.List([]))
  let t416 = @tactics.then_tac(
    @tactics.first_assum(@tactics.match_mp_tac),
    t415,
  )
  let t414 = set_tac(@list.List([]))
  let t413 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t417 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.subgoal_then(@term_syntax.parse_term("INSERT((x : A), (s : (A) -> Bool)) == s"), fn(
          x411 : @kernel.Thm,
        ) -> @tactics.Tactic raise {
          let th = x411
          @simp.asm_rewrite_tac(@list.List([th]))
        }),
        t413,
      ),
      t414,
    ),
    t416,
  ])
  let t410 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t409 = @simp.asm_rewrite_tac(@list.List([]))
  let t408 = @tactics.repeat_tac(@tactics.strip_tac)
  let t407 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_RULES")]))
  let t406 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT"))
  let t405 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t404 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → FINITE(s) && (P : ((A) -> Bool) -> Bool)(s)"),
    (x401 : @kernel.Thm) => @tactics.mp_tac(x401),
  )
  let t418 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac),
                  t404,
                ),
                t405,
              ),
              t406,
            ),
            t407,
          ),
          t408,
        ),
        t409,
      ),
      t410,
    ),
    t417,
  )
  thm_store.set("FINITE_INDUCT_STRONG",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, P({}) && (∀ x : A, ∀ s : (A) -> Bool, P(s) && !IN(x, s) && FINITE(s) → P(INSERT(x, s))) → (∀ s : (A) -> Bool, FINITE(s) → P(s))"),
      t418,
    ),
  )
}

///|
/// INJECTIVE_ON_ALT
fn step_243() -> Unit raise {
  let t419 = @meson.meson_tac(@list.List([]))
  thm_store.set("INJECTIVE_ON_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ f : (A) -> B, (∀ x : A, ∀ y : A, P(x) && P(y) && f(x) == f(y) → x == y) == (∀ x : A, ∀ y : A, P(x) && P(y) → (f(x) == f(y)) == (x == y))"),
      t419,
    ),
  )
}

///|
/// INJECTIVE_ALT
fn step_244() -> Unit raise {
  let t420 = @meson.meson_tac(@list.List([]))
  thm_store.set("INJECTIVE_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ x : A, ∀ y : A, f(x) == f(y) → x == y) == (∀ x : A, ∀ y : A, (f(x) == f(y)) == (x == y))"),
      t420,
    ),
  )
}

///|
/// SURJECTIVE_ON_RIGHT_INVERSE
fn step_245() -> Unit raise {
  let t421 = @simp.rewrite_tac(
    @list.List([@class.thm("RIGHT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM")]),
  )
  thm_store.set("SURJECTIVE_ON_RIGHT_INVERSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ t : (B) -> Bool, (∀ y : B, IN(y, t) → (∃ x : A, IN(x, (s : (A) -> Bool)) && f(x) == y)) == (∃ g : (B) -> A, ∀ y : B, IN(y, t) → IN(g(y), s) && f(g(y)) == y)"),
      t421,
    ),
  )
}

///|
/// INJECTIVE_ON_LEFT_INVERSE
fn step_246() -> Unit raise {
  let lemma = @meson.meson(
    @list.List([]),
    @term_syntax.parse_term("(∀ x : A, IN(x, (s : (A) -> Bool)) → (g : (B) -> A)((f : (A) -> B)(x)) == x) == (∀ y : B, ∀ x : A, IN(x, s) && y == f(x) → g(y) == x)"),
  )
  let t422 = @meson.meson_tac(@list.List([]))
  let t423 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([lemma, @equal.gsym(@class.thm("SKOLEM_THM"))])),
    t422,
  )
  thm_store.set("INJECTIVE_ON_LEFT_INVERSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) == (∃ g : (B) -> A, ∀ x : A, IN(x, s) → g(f(x)) == x)"),
      t423,
    ),
  )
}

///|
/// BIJECTIVE_ON_LEFT_RIGHT_INVERSE
fn step_247() -> Unit raise {
  let t426 = @meson.asm_meson_tac(@list.List([]))
  let t425 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t424 = @simp.rewrite_tac(
    @list.List([thm_store.get("INJECTIVE_ON_LEFT_INVERSE"), thm_store.get("SURJECTIVE_ON_RIGHT_INVERSE")]),
  )
  let t427 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.disch_tac,
              ),
              t424,
            ),
            t425,
          ),
          @tactics.ap_term_tac,
        ),
        @tactics.abs_tac,
      ),
      @tactics.eq_tac,
    ),
    t426,
  )
  thm_store.set("BIJECTIVE_ON_LEFT_RIGHT_INVERSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, (∀ x : A, IN(x, s) → IN(f(x), t)) → ((∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) && (∀ y : B, IN(y, t) → (∃ x : A, IN(x, s) && f(x) == y))) == (∃ g : (B) -> A, (∀ y : B, IN(y, t) → IN(g(y), s)) && (∀ y : B, IN(y, t) → f(g(y)) == y) && (∀ x : A, IN(x, s) → g(f(x)) == x))"),
      t427,
    ),
  )
}

///|
/// SURJECTIVE_RIGHT_INVERSE
fn step_248() -> Unit raise {
  let t428 = @meson.meson_tac(
    @list.List([thm_store.get("SURJECTIVE_ON_RIGHT_INVERSE"), thm_store.get("IN_UNIV")]),
  )
  thm_store.set("SURJECTIVE_RIGHT_INVERSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ y : B, ∃ x : A, f(x) == y) == (∃ g : (B) -> A, ∀ y : B, f(g(y)) == y)"),
      t428,
    ),
  )
}

///|
/// INJECTIVE_LEFT_INVERSE
fn step_249() -> Unit raise {
  let t429 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t430 = @bool.ispecl(
    @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t429]),
    thm_store.get("INJECTIVE_ON_LEFT_INVERSE"),
  )
  let th = @simp.rewrite_rule(@list.List([thm_store.get("IN_UNIV")]))(t430)
  let t431 = @simp.rewrite_tac(@list.List([th]))
  thm_store.set("INJECTIVE_LEFT_INVERSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ x : A, ∀ y : A, f(x) == f(y) → x == y) == (∃ g : (B) -> A, ∀ x : A, g(f(x)) == x)"),
      t431,
    ),
  )
}

///|
/// BIJECTIVE_LEFT_RIGHT_INVERSE
fn step_250() -> Unit raise {
  let t434 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIV")]))
  let t432 = @term_syntax.parse_term("(UNIV : (B) -> Bool)")
  let t433 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t435 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.mp_tac(
        @bool.ispecl(
          @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t433, t432]),
          thm_store.get("BIJECTIVE_ON_LEFT_RIGHT_INVERSE"),
        ),
      ),
    ),
    t434,
  )
  thm_store.set("BIJECTIVE_LEFT_RIGHT_INVERSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ((∀ x : A, ∀ y : A, f(x) == f(y) → x == y) && (∀ y : B, ∃ x : A, f(x) == y)) == (∃ g : (B) -> A, (∀ y : B, f(g(y)) == y) && (∀ x : A, g(f(x)) == x))"),
      t435,
    ),
  )
}

///|
/// FUNCTION_FACTORS_LEFT_GEN
fn step_251() -> Unit raise {
  let t437 = @meson.meson_tac(@list.List([]))
  let t436 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("SKOLEM_THM"))]))
  let t438 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.once_rewrite_tac(
        @list.List([
          @meson.meson(
            @list.List([]),
            @term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x) → (f : (_) -> _)(x) == (g : (_) -> _)((k : (_) -> _)(x))) == (∀ y : _, ∀ x : _, P(x) && y == k(x) → f(x) == g(y))"),
          ),
        ]),
      ),
      t436,
    ),
    t437,
  )
  thm_store.set("FUNCTION_FACTORS_LEFT_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ f : (A) -> B, ∀ g : (A) -> C, (∀ x : A, ∀ y : A, P(x) && P(y) && g(x) == g(y) → f(x) == f(y)) == (∃ h : (C) -> B, ∀ x : A, P(x) → f(x) == h(g(x)))"),
      t438,
    ),
  )
}

///|
/// FUNCTION_FACTORS_LEFT
fn step_252() -> Unit raise {
  let t439 = @bool.ispec(
    @term_syntax.parse_term("(x : _) => true"),
    thm_store.get("FUNCTION_FACTORS_LEFT_GEN"),
  )
  let t440 = @simp.rewrite_tac(
    @list.List([
      @class.thm("FUN_EQ_THM"),
      @trivia.thm("o_THM"),
      @equal.gsym(@simp.rewrite_rule(@list.List([]))(t439)),
    ]),
  )
  thm_store.set("FUNCTION_FACTORS_LEFT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (A) -> C, (∀ x : A, ∀ y : A, g(x) == g(y) → f(x) == f(y)) == (∃ h : (C) -> B, f == o(h, g))"),
      t440,
    ),
  )
}

///|
/// FUNCTION_FACTORS_RIGHT_GEN
fn step_253() -> Unit raise {
  let t441 = @meson.meson_tac(@list.List([]))
  let t442 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("SKOLEM_THM"))])),
    t441,
  )
  thm_store.set("FUNCTION_FACTORS_RIGHT_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ f : (A) -> C, ∀ g : (B) -> C, (∀ x : A, P(x) → (∃ y : B, g(y) == f(x))) == (∃ h : (A) -> B, ∀ x : A, P(x) → f(x) == g(h(x)))"),
      t442,
    ),
  )
}

///|
/// FUNCTION_FACTORS_RIGHT
fn step_254() -> Unit raise {
  let t443 = @meson.meson_tac(@list.List([]))
  let t444 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        @class.thm("FUN_EQ_THM"),
        @trivia.thm("o_THM"),
        @equal.gsym(@class.thm("SKOLEM_THM")),
      ]),
    ),
    t443,
  )
  thm_store.set("FUNCTION_FACTORS_RIGHT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> C, ∀ g : (B) -> C, (∀ x : A, ∃ y : B, g(y) == f(x)) == (∃ h : (A) -> B, f == o(g, h))"),
      t444,
    ),
  )
}

///|
/// SURJECTIVE_FORALL_THM
fn step_255() -> Unit raise {
  let t449 = @meson.meson_tac(@list.List([]))
  let t448 = @tactics.disch_then(fn(
    x446 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    let th = x446
    @simp.once_rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t445 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t450 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t445),
      t448,
    ),
    t449,
  )
  thm_store.set("SURJECTIVE_FORALL_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ y : B, ∃ x : A, f(x) == y) == (∀ P : (B) -> Bool, (∀ x : A, P(f(x))) == (∀ y : B, P(y)))"),
      t450,
    ),
  )
}

///|
/// SURJECTIVE_EXISTS_THM
fn step_256() -> Unit raise {
  let t459 = @meson.meson_tac(@list.List([]))
  let t455 = @term_syntax.parse_term("(y : B) => ∀ x : A, !((f : (A) -> B)(x) == y)")
  let t458 = @tactics.disch_then(fn(
    x457 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x456 : @kernel.Thm) => @bool.spec(t455, x456))(x457))
  })
  let t451 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t460 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t451),
      t458,
    ),
    t459,
  )
  thm_store.set("SURJECTIVE_EXISTS_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ y : B, ∃ x : A, f(x) == y) == (∀ P : (B) -> Bool, (∃ x : A, P(f(x))) == (∃ y : B, P(y)))"),
      t460,
    ),
  )
}

///|
/// SURJECTIVE_IMAGE_THM
fn step_257() -> Unit raise {
  let t468 = @meson.meson_tac(@list.List([]))
  let t464 = @term_syntax.parse_term("(y : B) => true")
  let t467 = @list.List([
    @tactics.all_tac,
    @tactics.disch_then(fn(
      x466 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x465 : @kernel.Thm) => @bool.spec(t464, x465))(x466))
    }),
  ])
  let t469 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.rewrite_tac(
            @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE"), thm_store.get("IN_ELIM_THM")]),
          ),
        ),
        @tactics.eq_tac,
      ),
      t467,
    ),
    t468,
  )
  thm_store.set("SURJECTIVE_IMAGE_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ y : B, ∃ x : A, f(x) == y) == (∀ P : (B) -> Bool, IMAGE(f, {(x : A) | P(f(x))}) == {(x : B) | P(x)})"),
      t469,
    ),
  )
}

///|
/// IMAGE_INJECTIVE_IMAGE_OF_SUBSET
fn step_258() -> Unit raise {
  let t472 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t473 = @tactics.then_tac(
    @tactics.exists_tac(@term_syntax.parse_term("IMAGE((g : (B) -> A), IMAGE((f : (A) -> B), (s : (A) -> Bool)))")),
    t472,
  )
  let t471 = set_tac(@list.List([]))
  let t474 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([@equal.gsym(thm_store.get("SURJECTIVE_ON_RIGHT_INVERSE"))]),
      ),
      t471,
    ),
    t473,
  ])
  let t470 = @tactics.subgoal_then(
    @term_syntax.parse_term("∃ g : (B) -> A, ∀ y : B, IN(y, IMAGE((f : (A) -> B), (s : (A) -> Bool))) → IN(g(y), s) && f(g(y)) == y"),
    @tactics.strip_assume_tac,
  )
  let t475 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t470),
    t474,
  )
  thm_store.set("IMAGE_INJECTIVE_IMAGE_OF_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∃ t : (A) -> Bool, SUBSET(t, s) && IMAGE(f, s) == IMAGE(f, t) && (∀ x : A, ∀ y : A, IN(x, t) && IN(y, t) && f(x) == f(y) → x == y)"),
      t475,
    ),
  )
}

///|
/// FINITE_EMPTY
fn step_259() -> Unit raise {
  let t476 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_RULES")]))
  thm_store.set("FINITE_EMPTY",
    @tactics.prove(@term_syntax.parse_term("(FINITE : ((A) -> Bool) -> Bool)(({} : (A) -> Bool))"), t476),
  )
}

///|
/// FINITE_SUBSET
fn step_260() -> Unit raise {
  let t499 = set_tac(@list.List([]))
  let t498 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : A), (t : (A) -> Bool))"))
  let t497 = @tactics.undisch_tac(@term_syntax.parse_term("SUBSET((t : (A) -> Bool), INSERT((x : A), (u : (A) -> Bool)))"))
  let t500 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t497),
      t498,
    ),
    t499,
  )
  let t495 = @simp.asm_rewrite_tac(@list.List([]))
  let t494 = set_tac(@list.List([]))
  let t496 = @list.List([
    @tactics.then_tac(
      @tactics.undisch_tac(@term_syntax.parse_term("IN((x : A), (t : (A) -> Bool))")),
      t494,
    ),
    t495,
  ])
  let t501 = @list.List([
    @tactics.thenl(
      @tactics.subgoal_then(@term_syntax.parse_term("INSERT((x : A), DELETE((t : (A) -> Bool), x)) == t"), (x491 : @kernel.Thm) => @tactics.subst_all_tac(x491)),
      t496,
    ),
    t500,
  ])
  let t502 = @tactics.thenl(
    @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (t : (A) -> Bool))")),
    t501,
  )
  let t490 = set_tac(@list.List([]))
  let t489 = @tactics.undisch_tac(@term_syntax.parse_term("SUBSET((t : (A) -> Bool), INSERT((x : A), (u : (A) -> Bool)))"))
  let t488 = @tactics.first_assum(@tactics.match_mp_tac)
  let t503 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.match_mp_tac(@bool.conjunct2(thm_store.get("FINITE_RULES"))),
          t488,
        ),
        t489,
      ),
      t490,
    ),
    t502,
  ])
  let t487 = @tactics.subgoal_then(
    @term_syntax.parse_term("FINITE(INSERT((x : A), DELETE((t : (A) -> Bool), x)))"),
    (x484 : @kernel.Thm) => @tactics.assume_tac(x484),
  )
  let t483 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))
  let t482 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : (A) -> Bool)"))
  let t481 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t480 = @list.List([
    @meson.meson_tac(@list.List([thm_store.get("SUBSET_EMPTY"), thm_store.get("FINITE_RULES")])),
    @tactics.all_tac,
  ])
  let t479 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT"))
  let t478 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t477 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t504 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.thenl(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @simp.once_rewrite_tac(
                            @list.List([@theorems.thm("SWAP_FORALL_THM")]),
                          ),
                          t477,
                        ),
                        t478,
                      ),
                      t479,
                    ),
                    @tactics.conj_tac,
                  ),
                  t480,
                ),
                t481,
              ),
              t482,
            ),
            @tactics.disch_tac,
          ),
          t483,
        ),
        @tactics.disch_tac,
      ),
      t487,
    ),
    t503,
  )
  thm_store.set("FINITE_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(t) && SUBSET(s, t) → FINITE(s)"),
      t504,
    ),
  )
}

///|
/// FINITE_RESTRICT
fn step_261() -> Unit raise {
  let t505 = @meson.meson_tac(@list.List([thm_store.get("SUBSET_RESTRICT"), thm_store.get("FINITE_SUBSET")]))
  thm_store.set("FINITE_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ P : (A) -> Bool, FINITE(s) → FINITE({(x : A) | IN(x, s) && P(x)})"),
      t505,
    ),
  )
}

///|
/// FINITE_UNION_IMP
fn step_262() -> Unit raise {
  let t512 = @meson.meson_tac(@list.List([thm_store.get("FINITE_RULES")]))
  let t513 = @list.List([set_tac(@list.List([])), t512])
  let t511 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION(INSERT(x, s), t) == INSERT(x, UNION(s, t))"),
    fn(
      x509 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      let th = x509
      @simp.rewrite_tac(@list.List([th]))
    },
  )
  let t508 = @simp.rewrite_tac(@list.List([thm_store.get("UNION_EMPTY")]))
  let t507 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT"))
  let t506 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t514 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
            t506,
          ),
          t507,
        ),
        t508,
      ),
      t511,
    ),
    t513,
  )
  thm_store.set("FINITE_UNION_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) && FINITE(t) → FINITE(UNION(s, t))"),
      t514,
    ),
  )
}

///|
/// FINITE_UNION
fn step_263() -> Unit raise {
  let t519 = @tactics.match_accept_tac(thm_store.get("FINITE_UNION_IMP"))
  let t518 = set_tac(@list.List([]))
  let t517 = @simp.asm_rewrite_tac(@list.List([]))
  let t516 = @tactics.exists_tac(@term_syntax.parse_term("UNION((s : (A) -> Bool), (t : (A) -> Bool))"))
  let t515 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t520 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t515),
          t516,
        ),
        t517,
      ),
      t518,
    ),
    t519,
  ])
  let t521 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
    t520,
  )
  thm_store.set("FINITE_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(UNION(s, t)) == (FINITE(s) && FINITE(t))"),
      t521,
    ),
  )
}

///|
/// FINITE_INTER
fn step_264() -> Unit raise {
  let t522 = @meson.meson_tac(@list.List([thm_store.get("INTER_SUBSET"), thm_store.get("FINITE_SUBSET")]))
  thm_store.set("FINITE_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) || FINITE(t) → FINITE(INTER(s, t))"),
      t522,
    ),
  )
}

///|
/// FINITE_INSERT
fn step_265() -> Unit raise {
  let t526 = @simp.asm_rewrite_tac(@list.List([]))
  let t527 = @tactics.then_tac(
    @tactics.match_mp_tac(@bool.conjunct2(thm_store.get("FINITE_RULES"))),
    t526,
  )
  let t525 = set_tac(@list.List([]))
  let t524 = @simp.asm_rewrite_tac(@list.List([]))
  let t523 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((x : A), (s : (A) -> Bool))"))
  let t528 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FINITE_SUBSET")), t523),
        t524,
      ),
      t525,
    ),
    t527,
  ])
  let t529 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
      @tactics.disch_tac,
    ),
    t528,
  )
  thm_store.set("FINITE_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ x : A, FINITE(INSERT(x, s)) == FINITE(s)"),
      t529,
    ),
  )
}

///|
/// FINITE_SING
fn step_266() -> Unit raise {
  let t530 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_INSERT"), thm_store.get("FINITE_RULES")]))
  thm_store.set("FINITE_SING",
    @tactics.prove(@term_syntax.parse_term("∀ a : A, FINITE({a})"), t530),
  )
}

///|
/// FINITE_DELETE_IMP
fn step_267() -> Unit raise {
  let t533 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t532 = @simp.asm_rewrite_tac(@list.List([]))
  let t531 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t534 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t531),
      t532,
    ),
    t533,
  )
  thm_store.set("FINITE_DELETE_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ x : A, FINITE(s) → FINITE(DELETE(s, x))"),
      t534,
    ),
  )
}

///|
/// FINITE_DELETE
fn step_268() -> Unit raise {
  let t558 = set_tac(@list.List([]))
  let t557 = @tactics.pop_assum((x554 : @kernel.Thm) => @tactics.mp_tac(x554))
  let t559 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.subgoal_then(@term_syntax.parse_term("DELETE((s : (A) -> Bool), (x : A)) == s"), fn(
        x552 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        let th_1 = x552
        @simp.rewrite_tac(@list.List([th_1]))
      }),
      t557,
    ),
    t558,
  )
  let t551 = set_tac(@list.List([]))
  let t550 = @tactics.pop_assum((x547 : @kernel.Thm) => @tactics.mp_tac(x547))
  let t546 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_INSERT")]))
  let t560 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.subgoal_then(
            @term_syntax.parse_term("(s : (A) -> Bool) == INSERT((x : A), DELETE(s, x))"),
            fn(
              x537 : @kernel.Thm,
            ) -> @tactics.Tactic raise {
              let th = x537
              @simp.gen_rewrite_tac(
                fn(
                  x545 : (@kernel.Term) -> @kernel.Thm raise,
                ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                  (fn(
                    x539 : (@kernel.Term) -> @kernel.Thm raise,
                  ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                    let s540 = @equal.rand_conv(x539)
                    fn(x541 : @kernel.Term) -> @kernel.Thm raise { s540(x541) }
                  })(
                    (fn(
                      x542 : (@kernel.Term) -> @kernel.Thm raise,
                    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                      let s543 = @equal.rand_conv(x542)
                      fn(x544 : @kernel.Term) -> @kernel.Thm raise {
                        s543(x544)
                      }
                    })(x545),
                  )
                },
                @list.List([th]),
              )
            },
          ),
          t546,
        ),
        t550,
      ),
      t551,
    ),
    t559,
  ])
  let t536 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t535 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_DELETE_IMP")]))
  let t561 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.gen_tac),
          @tactics.eq_tac,
        ),
        t535,
      ),
      t536,
    ),
    t560,
  )
  thm_store.set("FINITE_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ x : A, FINITE(DELETE(s, x)) == FINITE(s)"),
      t561,
    ),
  )
}

///|
/// FINITE_FINITE_UNIONS
fn step_269() -> Unit raise {
  let t564 = @meson.meson_tac(@list.List([]))
  let t563 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_UNION"), thm_store.get("FINITE_RULES")]))
  let t562 = @simp.rewrite_tac(
    @list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY"), thm_store.get("UNIONS_0"), thm_store.get("UNIONS_INSERT")]),
  )
  let t565 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FINITE_INDUCT")), t562),
      t563,
    ),
    t564,
  )
  thm_store.set("FINITE_FINITE_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, FINITE(s) → FINITE(UNIONS(s)) == (∀ t : (A) -> Bool, IN(t, s) → FINITE(t))"),
      t565,
    ),
  )
}

///|
/// FINITE_IMAGE_EXPAND
fn step_270() -> Unit raise {
  let t572 = @simp.rewrite_tac(
    @list.List([thm_store.get("FINITE_UNION"), thm_store.get("FINITE_INSERT"), thm_store.get("FINITE_RULES")]),
  )
  let t571 = @meson.meson_tac(@list.List([]))
  let t573 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          thm_store.get("EXTENSION"),
          thm_store.get("IN_ELIM_THM"),
          thm_store.get("IN_INSERT"),
          thm_store.get("IN_UNION"),
          thm_store.get("NOT_IN_EMPTY"),
        ]),
      ),
      t571,
    ),
    t572,
  ])
  let t570 = @tactics.subgoal_then(
    @term_syntax.parse_term("{(y : B) | ∃ z : A, IN(z, INSERT((x : A), (s : (A) -> Bool))) && y == (f : (A) -> B)(z)} == UNION({(y : B) | ∃ z : A, IN(z, s) && y == f(z)}, {f(x)})"),
    fn(
      x568 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      let th = x568
      @simp.rewrite_tac(@list.List([th]))
    },
  )
  let t567 = @tactics.repeat_tac(@tactics.gen_tac)
  let t566 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("NOT_IN_EMPTY"),
      @simp.rewrite_rule(@list.List([]))(thm_store.get("EMPTY_GSPEC")),
      thm_store.get("FINITE_RULES"),
    ]),
  )
  let t574 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.gen_tac,
            @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT")),
          ),
          t566,
        ),
        t567,
      ),
      t570,
    ),
    t573,
  )
  thm_store.set("FINITE_IMAGE_EXPAND",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, FINITE(s) → FINITE({(y : B) | ∃ x : A, IN(x, s) && y == f(x)})"),
      t574,
    ),
  )
}

///|
/// FINITE_IMAGE
fn step_271() -> Unit raise {
  let t575 = @simp.rewrite_tac(@list.List([thm_store.get("IMAGE"), thm_store.get("FINITE_IMAGE_EXPAND")]))
  thm_store.set("FINITE_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, FINITE(s) → FINITE(IMAGE(f, s))"),
      t575,
    ),
  )
}

///|
/// FINITE_IMAGE_INJ_GENERAL
fn step_272() -> Unit raise {
  let t589 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t588 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_IMAGE")]))
  let t587 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((g : (B) -> A), (A : (B) -> Bool))"))
  let t586 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t583 = @term_syntax.parse_term("(g : (B) -> A)")
  let t585 = @tactics.disch_then((x584 : @kernel.Thm) => {
    @tactics.x_choose_tac(t583, x584)
  })
  let t580 = @simp.gen_rewrite_rule(
    fn(
      x579 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x579
    },
    @list.List([thm_store.get("INJECTIVE_ON_LEFT_INVERSE")]),
  )
  let t582 = @tactics.first_x_assum(fn(
    x581 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t580(x581))
  })
  let t590 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t582),
            t585,
          ),
          t586,
        ),
        t587,
      ),
      t588,
    ),
    t589,
  )
  thm_store.set("FINITE_IMAGE_INJ_GENERAL",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ A : (B) -> Bool, ∀ s : (A) -> Bool, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) && FINITE(A) → FINITE({(x : A) | IN(x, s) && IN(f(x), A)})"),
      t590,
    ),
  )
}

///|
/// FINITE_FINITE_PREIMAGE_GENERAL
fn step_273() -> Unit raise {
  let t599 = @simp.asm_simp_tac(
    @list.List([thm_store.get("FINITE_FINITE_UNIONS"), thm_store.get("FINITE_IMAGE"), thm_store.get("FORALL_IN_IMAGE")]),
  )
  let t598 = set_tac(@list.List([]))
  let t597 = @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_IN_IMAGE")]))
  let t596 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("IN_UNIONS")]))
  let t600 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.gen_rewrite_tac(
            fn(
              x595 : (@kernel.Term) -> @kernel.Thm raise,
            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
              x595
            },
            @list.List([thm_store.get("EXTENSION")]),
          ),
          t596,
        ),
        t597,
      ),
      t598,
    ),
    t599,
  ])
  let t594 = @tactics.subgoal_then(
    @term_syntax.parse_term("{(x : A) | IN(x, (s : (A) -> Bool)) && IN((f : (A) -> B)(x), (t : (B) -> Bool))} == UNIONS(IMAGE((a : B) => {(x : A) | IN(x, s) && f(x) == a}, t))"),
    (x591 : @kernel.Thm) => @tactics.subst1_tac(x591),
  )
  let t601 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t594),
    t600,
  )
  thm_store.set("FINITE_FINITE_PREIMAGE_GENERAL",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(t) && (∀ y : B, IN(y, t) → FINITE({(x : A) | IN(x, s) && f(x) == y})) → FINITE({(x : A) | IN(x, s) && IN(f(x), t)})"),
      t601,
    ),
  )
}

///|
/// FINITE_FINITE_PREIMAGE
fn step_274() -> Unit raise {
  let t605 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIV")]))
  let t602 = @term_syntax.parse_term("(t : (B) -> Bool)")
  let t603 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t604 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t603, t602]),
      thm_store.get("FINITE_FINITE_PREIMAGE_GENERAL"),
    ),
  )
  let t606 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t604),
    t605,
  )
  thm_store.set("FINITE_FINITE_PREIMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ t : (B) -> Bool, FINITE(t) && (∀ y : B, IN(y, t) → FINITE({(x : A) | f(x) == y})) → FINITE({(x : A) | IN(f(x), t)})"),
      t606,
    ),
  )
}

///|
/// FINITE_IMAGE_INJ_EQ
fn step_275() -> Unit raise {
  let t620 = set_tac(@list.List([]))
  let t619 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t616 = @drule.match_mp(thm_store.get("FINITE_IMAGE_INJ_GENERAL"))
  let t618 = @tactics.disch_then(fn(
    x617 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t616(x617))
  })
  let t612 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t611 = @tactics.pop_assum((x608 : @kernel.Thm) => @tactics.mp_tac(x608))
  let t607 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_IMAGE")]))
  let t621 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.repeat_tac(@tactics.strip_tac),
                  @tactics.eq_tac,
                ),
                t607,
              ),
              t611,
            ),
            t612,
          ),
          t618,
        ),
        t619,
      ),
      @tactics.ap_term_tac,
    ),
    t620,
  )
  thm_store.set("FINITE_IMAGE_INJ_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) → FINITE(IMAGE(f, s)) == FINITE(s)"),
      t621,
    ),
  )
}

///|
/// FINITE_IMAGE_INJ
fn step_276() -> Unit raise {
  let t625 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIV")]))
  let t622 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t623 = @term_syntax.parse_term("(A : (B) -> Bool)")
  let t624 = @tactics.mp_tac(
    @bool.specl(
      @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t623, t622]),
      thm_store.get("FINITE_IMAGE_INJ_GENERAL"),
    ),
  )
  let t626 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t624),
    t625,
  )
  thm_store.set("FINITE_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ A : (B) -> Bool, (∀ x : A, ∀ y : A, f(x) == f(y) → x == y) && FINITE(A) → FINITE({(x : A) | IN(f(x), A)})"),
      t626,
    ),
  )
}

///|
/// FINITE_IMAGE_GEN
fn step_277() -> Unit raise {
  let t641 = @meson.asm_meson_tac(@list.List([thm_store.get("FINITE_IMAGE"), thm_store.get("FINITE_SUBSET")]))
  let t642 = @list.List([@tactics.asm_tac(set_tac)(@list.List([])), t641])
  let t640 = @tactics.subgoal_then(
    @term_syntax.parse_term("IMAGE((g : (A) -> C), (s : (A) -> Bool)) == IMAGE((h : (B) -> C), IMAGE((f : (A) -> B), s))"),
    (x637 : @kernel.Thm) => @tactics.subst1_tac(x637),
  )
  let t634 = @term_syntax.parse_term("(h : (B) -> C)")
  let t636 = @tactics.disch_then((x635 : @kernel.Thm) => {
    @tactics.x_choose_tac(t634, x635)
  })
  let t631 = @simp.gen_rewrite_rule(
    fn(
      x630 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x630
    },
    @list.List([thm_store.get("FUNCTION_FACTORS_LEFT_GEN")]),
  )
  let t633 = @tactics.first_x_assum(fn(
    x632 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t631(x632))
  })
  let t643 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t633),
        t636,
      ),
      t640,
    ),
    t642,
  )
  thm_store.set("FINITE_IMAGE_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (A) -> C, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, SUBSET(IMAGE(f, s), t) && FINITE(t) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → g(x) == g(y)) → FINITE(IMAGE(g, s))"),
      t643,
    ),
  )
}

///|
/// INFINITE_IMAGE
fn step_278() -> Unit raise {
  let t653 = @simp.asm_rewrite_tac(@list.List([]))
  let t654 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FINITE_IMAGE")), t653)
  let t655 = @list.List([@tactics.asm_tac(set_tac)(@list.List([])), t654])
  let t652 = @tactics.subgoal_then(
    @term_syntax.parse_term("(s : (A) -> Bool) == IMAGE((g : (B) -> A), IMAGE((f : (A) -> B), s))"),
    (x649 : @kernel.Thm) => @tactics.subst1_tac(x649),
  )
  let t648 = @simp.rewrite_tac(@list.List([thm_store.get("INFINITE"), @class.thm("CONTRAPOS_THM")]))
  let t645 = @term_syntax.parse_term("(g : (B) -> A)")
  let t647 = @tactics.disch_then((x646 : @kernel.Thm) => {
    @tactics.x_choose_tac(t645, x646)
  })
  let t644 = @simp.rewrite_tac(
    @list.List([@theorems.thm("IMP_CONJ_ALT"), thm_store.get("INJECTIVE_ON_LEFT_INVERSE")]),
  )
  let t656 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t644),
            t647,
          ),
          t648,
        ),
        @tactics.disch_tac,
      ),
      t652,
    ),
    t655,
  )
  thm_store.set("INFINITE_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, INFINITE(s) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) → INFINITE(IMAGE(f, s))"),
      t656,
    ),
  )
}

///|
/// INFINITE_IMAGE_INJ
fn step_279() -> Unit raise {
  let t657 = @meson.meson_tac(@list.List([thm_store.get("INFINITE_IMAGE")]))
  thm_store.set("INFINITE_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ x : A, ∀ y : A, f(x) == f(y) → x == y) → (∀ s : (A) -> Bool, INFINITE(s) → INFINITE(IMAGE(f, s)))"),
      t657,
    ),
  )
}

///|
/// INFINITE_NONEMPTY
fn step_280() -> Unit raise {
  let t658 = @meson.meson_tac(@list.List([thm_store.get("INFINITE"), thm_store.get("FINITE_RULES")]))
  thm_store.set("INFINITE_NONEMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, INFINITE(s) → !(s == {})"),
      t658,
    ),
  )
}

///|
/// INFINITE_DIFF_FINITE
fn step_281() -> Unit raise {
  let t664 = set_tac(@list.List([]))
  let t663 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FINITE_UNION")]))
  let t662 = @tactics.exists_tac(
    @term_syntax.parse_term("UNION((t : (A) -> Bool), DIFF((s : (A) -> Bool), t))"),
  )
  let t661 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t660 = @simp.rewrite_tac(@list.List([thm_store.get("INFINITE")]))
  let t659 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("((b : Bool) && !(c : Bool) → !(a : Bool)) → a && b → c")),
  )
  let t665 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t659),
              t660,
            ),
            @tactics.strip_tac,
          ),
          t661,
        ),
        t662,
      ),
      t663,
    ),
    t664,
  )
  thm_store.set("INFINITE_DIFF_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INFINITE(s) && FINITE(t) → INFINITE(DIFF(s, t))"),
      t665,
    ),
  )
}

///|
/// SUBSET_IMAGE_INJ
fn step_282() -> Unit raise {
  let t678 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t677 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((g : (B) -> A), (s : (B) -> Bool))"))
  let t674 = @term_syntax.parse_term("(g : (B) -> A)")
  let t676 = @tactics.disch_then((x675 : @kernel.Thm) => {
    @tactics.x_choose_tac(t674, x675)
  })
  let t673 = @simp.rewrite_tac(@list.List([thm_store.get("SURJECTIVE_ON_RIGHT_INVERSE")]))
  let t670 = @drule.match_mp(
    set_rule(
      @term_syntax.parse_term("SUBSET((s : (_) -> Bool), IMAGE((f : (_) -> _), (t : (_) -> Bool))) → (∀ x : _, IN(x, s) → (∃ y : _, IN(y, t) && f(y) == x))"),
    ),
  )
  let t672 = @tactics.first_assum(fn(
    x671 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t670(x671))
  })
  let t666 = @list.List([
    @tactics.all_tac,
    @meson.meson_tac(@list.List([thm_store.get("IMAGE_SUBSET")])),
  ])
  let t679 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.repeat_tac(@tactics.gen_tac),
                  @tactics.eq_tac,
                ),
                t666,
              ),
              @tactics.disch_tac,
            ),
            t672,
          ),
          t673,
        ),
        t676,
      ),
      t677,
    ),
    t678,
  )
  thm_store.set("SUBSET_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (B) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, IMAGE(f, t)) == (∃ u : (A) -> Bool, SUBSET(u, t) && (∀ x : A, ∀ y : A, IN(x, u) && IN(y, u) → (f(x) == f(y)) == (x == y)) && s == IMAGE(f, u))"),
      t679,
    ),
  )
}

///|
/// SUBSET_IMAGE
fn step_283() -> Unit raise {
  let t683 = set_tac(@list.List([]))
  let t682 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t681 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSET_IMAGE_INJ")]))
  let t680 = @list.List([
    @tactics.all_tac,
    @meson.meson_tac(@list.List([thm_store.get("IMAGE_SUBSET")])),
  ])
  let t684 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.eq_tac,
          ),
          t680,
        ),
        t681,
      ),
      t682,
    ),
    t683,
  )
  thm_store.set("SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (B) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, IMAGE(f, t)) == (∃ u : (A) -> Bool, SUBSET(u, t) && s == IMAGE(f, u))"),
      t684,
    ),
  )
}

///|
/// EXISTS_SUBSET_IMAGE
fn step_284() -> Unit raise {
  let t685 = @meson.meson_tac(@list.List([]))
  let t686 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("SUBSET_IMAGE")])),
    t685,
  )
  thm_store.set("EXISTS_SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, (∃ t : (B) -> Bool, SUBSET(t, IMAGE(f, s)) && P(t)) == (∃ t : (A) -> Bool, SUBSET(t, s) && P(IMAGE(f, t)))"),
      t686,
    ),
  )
}

///|
/// FORALL_SUBSET_IMAGE
fn step_285() -> Unit raise {
  let t687 = @meson.meson_tac(@list.List([]))
  let t688 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("SUBSET_IMAGE")])),
    t687,
  )
  thm_store.set("FORALL_SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, (∀ t : (B) -> Bool, SUBSET(t, IMAGE(f, s)) → P(t)) == (∀ t : (A) -> Bool, SUBSET(t, s) → P(IMAGE(f, t)))"),
      t688,
    ),
  )
}

///|
/// EXISTS_SUBSET_IMAGE_INJ
fn step_286() -> Unit raise {
  let t689 = @meson.meson_tac(@list.List([]))
  let t690 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("SUBSET_IMAGE_INJ")])),
    t689,
  )
  thm_store.set("EXISTS_SUBSET_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, (∃ t : (B) -> Bool, SUBSET(t, IMAGE(f, s)) && P(t)) == (∃ t : (A) -> Bool, SUBSET(t, s) && (∀ x : A, ∀ y : A, IN(x, t) && IN(y, t) → (f(x) == f(y)) == (x == y)) && P(IMAGE(f, t)))"),
      t690,
    ),
  )
}

///|
/// FORALL_SUBSET_IMAGE_INJ
fn step_287() -> Unit raise {
  let t692 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_IMP"),
      thm_store.get("EXISTS_SUBSET_IMAGE_INJ"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
    ]),
  )
  let t691 = @simp.once_rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([]),
        @term_syntax.parse_term("(∀ t : _, (p : (_) -> Bool)(t)) == !(∃ t : _, !p(t))"),
      ),
    ]),
  )
  let t693 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t691),
    t692,
  )
  thm_store.set("FORALL_SUBSET_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, (∀ t : (B) -> Bool, SUBSET(t, IMAGE(f, s)) → P(t)) == (∀ t : (A) -> Bool, SUBSET(t, s) && (∀ x : A, ∀ y : A, IN(x, t) && IN(y, t) → (f(x) == f(y)) == (x == y)) → P(IMAGE(f, t)))"),
      t693,
    ),
  )
}

///|
/// EXISTS_FINITE_SUBSET_IMAGE_INJ
fn step_288() -> Unit raise {
  let t696 = @meson.meson_tac(@list.List([thm_store.get("FINITE_IMAGE_INJ_EQ")]))
  let t695 = @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_SUBSET_IMAGE_INJ")]))
  let t694 = @tactics.repeat_tac(@tactics.gen_tac)
  let t697 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.once_rewrite_tac(
              @list.List([
                @class.taut(
                  @term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool)) == (q && p && r)"),
                ),
              ]),
            ),
            t694,
          ),
          t695,
        ),
        @tactics.ap_term_tac,
      ),
      @tactics.abs_tac,
    ),
    t696,
  )
  thm_store.set("EXISTS_FINITE_SUBSET_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, (∃ t : (B) -> Bool, FINITE(t) && SUBSET(t, IMAGE(f, s)) && P(t)) == (∃ t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && (∀ x : A, ∀ y : A, IN(x, t) && IN(y, t) → (f(x) == f(y)) == (x == y)) && P(IMAGE(f, t)))"),
      t697,
    ),
  )
}

///|
/// FORALL_FINITE_SUBSET_IMAGE_INJ
fn step_289() -> Unit raise {
  let t699 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_IMP"),
      thm_store.get("EXISTS_FINITE_SUBSET_IMAGE_INJ"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
    ]),
  )
  let t698 = @simp.once_rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([]),
        @term_syntax.parse_term("(∀ t : _, (p : (_) -> Bool)(t)) == !(∃ t : _, !p(t))"),
      ),
    ]),
  )
  let t700 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t698),
    t699,
  )
  thm_store.set("FORALL_FINITE_SUBSET_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, (∀ t : (B) -> Bool, FINITE(t) && SUBSET(t, IMAGE(f, s)) → P(t)) == (∀ t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && (∀ x : A, ∀ y : A, IN(x, t) && IN(y, t) → (f(x) == f(y)) == (x == y)) → P(IMAGE(f, t)))"),
      t700,
    ),
  )
}

///|
/// EXISTS_FINITE_SUBSET_IMAGE
fn step_290() -> Unit raise {
  let t702 = @meson.meson_tac(@list.List([thm_store.get("FINITE_IMAGE"), thm_store.get("IMAGE_SUBSET")]))
  let t701 = @meson.meson_tac(@list.List([]))
  let t703 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_FINITE_SUBSET_IMAGE_INJ")])),
      t701,
    ),
    t702,
  ])
  let t704 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
    t703,
  )
  thm_store.set("EXISTS_FINITE_SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, (∃ t : (B) -> Bool, FINITE(t) && SUBSET(t, IMAGE(f, s)) && P(t)) == (∃ t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && P(IMAGE(f, t)))"),
      t704,
    ),
  )
}

///|
/// FORALL_FINITE_SUBSET_IMAGE
fn step_291() -> Unit raise {
  let t706 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_IMP"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
      thm_store.get("EXISTS_FINITE_SUBSET_IMAGE"),
    ]),
  )
  let t705 = @simp.once_rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([]),
        @term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x)) == !(∃ x : _, !P(x))"),
      ),
    ]),
  )
  let t707 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t705),
    t706,
  )
  thm_store.set("FORALL_FINITE_SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, (∀ t : (B) -> Bool, FINITE(t) && SUBSET(t, IMAGE(f, s)) → P(t)) == (∀ t : (A) -> Bool, FINITE(t) && SUBSET(t, s) → P(IMAGE(f, t)))"),
      t707,
    ),
  )
}

///|
/// FINITE_SUBSET_IMAGE
fn step_292() -> Unit raise {
  let t712 = @meson.meson_tac(@list.List([]))
  let t711 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_FINITE_SUBSET_IMAGE")]))
  let t709 = @term_syntax.parse_term("(t : (B) -> Bool)")
  let t710 = @tactics.spec_tac(@term_syntax.parse_term("(t : (B) -> Bool)"), t709)
  let t708 = @list.List([
    @tactics.all_tac,
    @meson.asm_meson_tac(@list.List([thm_store.get("FINITE_IMAGE"), thm_store.get("IMAGE_SUBSET")])),
  ])
  let t713 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.eq_tac,
          ),
          t708,
        ),
        t710,
      ),
      t711,
    ),
    t712,
  )
  thm_store.set("FINITE_SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, (FINITE(t) && SUBSET(t, IMAGE(f, s))) == (∃ s' : (A) -> Bool, FINITE(s') && SUBSET(s', s) && t == IMAGE(f, s'))"),
      t713,
    ),
  )
}

///|
/// FINITE_SUBSET_IMAGE_IMP
fn step_293() -> Unit raise {
  let t714 = @meson.meson_tac(
    @list.List([thm_store.get("SUBSET_REFL"), thm_store.get("FINITE_SUBSET_IMAGE")]),
  )
  thm_store.set("FINITE_SUBSET_IMAGE_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(t) && SUBSET(t, IMAGE(f, s)) → (∃ s' : (A) -> Bool, FINITE(s') && SUBSET(s', s) && SUBSET(t, IMAGE(f, s')))"),
      t714,
    ),
  )
}

///|
/// FINITE_IMAGE_EQ
fn step_294() -> Unit raise {
  let t715 = @meson.meson_tac(
    @list.List([thm_store.get("FINITE_SUBSET_IMAGE"), thm_store.get("FINITE_IMAGE"), thm_store.get("SUBSET_REFL")]),
  )
  thm_store.set("FINITE_IMAGE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, FINITE(IMAGE(f, s)) == (∃ t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && IMAGE(f, s) == IMAGE(f, t))"),
      t715,
    ),
  )
}

///|
/// FINITE_IMAGE_EQ_INJ
fn step_295() -> Unit raise {
  let t722 = @metis.asm_metis_tac(@list.List([thm_store.get("FINITE_IMAGE_INJ_EQ")]))
  let t721 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t720 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSET_REFL")]))
  let t717 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t718 = @term_syntax.parse_term("IMAGE((f : (A) -> B), (s : (A) -> Bool))")
  let t719 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t718, t717]),
      thm_store.get("SUBSET_IMAGE_INJ"),
    ),
  )
  let t716 = @list.List([
    @tactics.all_tac,
    @meson.meson_tac(@list.List([thm_store.get("FINITE_IMAGE")])),
  ])
  let t723 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.eq_tac,
              ),
              t716,
            ),
            @tactics.disch_tac,
          ),
          t719,
        ),
        t720,
      ),
      t721,
    ),
    t722,
  )
  thm_store.set("FINITE_IMAGE_EQ_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, FINITE(IMAGE(f, s)) == (∃ t : (A) -> Bool, FINITE(t) && SUBSET(t, s) && IMAGE(f, s) == IMAGE(f, t) && (∀ x : A, ∀ y : A, IN(x, t) && IN(y, t) → (f(x) == f(y)) == (x == y)))"),
      t723,
    ),
  )
}

///|
/// FINITE_DIFF
fn step_296() -> Unit raise {
  let t724 = @meson.meson_tac(@list.List([thm_store.get("FINITE_SUBSET"), thm_store.get("SUBSET_DIFF")]))
  thm_store.set("FINITE_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) → FINITE(DIFF(s, t))"),
      t724,
    ),
  )
}

///|
/// INFINITE_SUPERSET
fn step_297() -> Unit raise {
  let t725 = @meson.meson_tac(@list.List([thm_store.get("FINITE_SUBSET")]))
  let t726 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INFINITE")])),
    t725,
  )
  thm_store.set("INFINITE_SUPERSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INFINITE(s) && SUBSET(s, t) → INFINITE(t)"),
      t726,
    ),
  )
}

///|
/// FINITE_TRANSITIVITY_CHAIN
fn step_298() -> Unit raise {
  let t729 = set_tac(@list.List([]))
  let t728 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_IN_EMPTY")]))
  let t727 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t730 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
        ),
        t727,
      ),
      t728,
    ),
    t729,
  )
  thm_store.set("FINITE_TRANSITIVITY_CHAIN",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ s : (A) -> Bool, FINITE(s) && (∀ x : A, !R(x, x)) && (∀ x : A, ∀ y : A, ∀ z : A, R(x, y) && R(y, z) → R(x, z)) && (∀ x : A, IN(x, s) → (∃ y : A, IN(y, s) && R(x, y))) → s == {}"),
      t730,
    ),
  )
}

///|
/// UNIONS_MAXIMAL_SETS
fn step_299() -> Unit raise {
  let t744 = @meson.asm_meson_tac(
    @list.List([thm_store.get("PSUBSET_TRANS"), thm_store.get("SUBSET_PSUBSET_TRANS"), thm_store.get("PSUBSET")]),
  )
  let t741 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t742 = set_tac(@list.List([]))
  let t743 = @list.List([set_tac(@list.List([])), t742, @tactics.all_tac, t741])
  let t740 = @tactics.repeat_tac(@tactics.conj_tac)
  let t739 = @simp.asm_simp_tac(
    @list.List([
      @class.thm("NOT_IMP"),
      thm_store.get("FINITE_RESTRICT"),
      thm_store.get("FORALL_IN_GSPEC"),
      thm_store.get("EXISTS_IN_GSPEC"),
    ]),
  )
  let t737 = @term_syntax.parse_term("{(t : (A) -> Bool) | IN(t, (f : ((A) -> Bool) -> Bool)) && SUBSET((s : (A) -> Bool), t)}")
  let t738 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([
        @term_syntax.parse_term("(t : (A) -> Bool) => (u : (A) -> Bool) => SUBSET((s : (A) -> Bool), t) && PSUBSET(t, u)"),
        t737,
      ]),
      thm_store.get("FINITE_TRANSITIVITY_CHAIN"),
    ),
  )
  let t736 = @simp.gen_rewrite_tac(
    fn(
      x735 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x735
    },
    @list.List([@class.taut(@term_syntax.parse_term("(p : Bool) == !!p"))]),
  )
  let t734 = @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_IN_GSPEC")]))
  let t733 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t732 = @tactics.match_mp_tac(thm_store.get("UNIONS_MONO"))
  let t731 = @tactics.repeat_tac(@tactics.strip_tac)
  let t745 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @simp.simp_tac(
                            @list.List([
                              @equal.gsym(thm_store.get("SUBSET_ANTISYM_EQ")),
                              thm_store.get("SUBSET_UNIONS"),
                              thm_store.get("SUBSET_RESTRICT"),
                            ]),
                          ),
                          t731,
                        ),
                        t732,
                      ),
                      t733,
                    ),
                    @tactics.disch_tac,
                  ),
                  t734,
                ),
                t736,
              ),
              @tactics.disch_tac,
            ),
            t738,
          ),
          t739,
        ),
        t740,
      ),
      t743,
    ),
    t744,
  )
  thm_store.set("UNIONS_MAXIMAL_SETS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, FINITE(f) → UNIONS({(t : (A) -> Bool) | IN(t, f) && (∀ u : (A) -> Bool, IN(u, f) → !PSUBSET(t, u))}) == UNIONS(f)"),
      t745,
    ),
  )
}

///|
/// FINITE_SUBSET_UNIONS
fn step_300() -> Unit raise {
  let t765 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t764 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_IMAGE"), thm_store.get("UNIONS_IMAGE")]))
  let t763 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((u : (A, A) -> Bool), (s : (A) -> Bool))"))
  let t762 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : (A, A) -> Bool)"))
  let t761 = @simp.rewrite_tac(
    @list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t760 = @simp.gen_rewrite_tac(
    fn(
      x759 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x753 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s754 = @equal.land_conv(x753)
        fn(x755 : @kernel.Term) -> @kernel.Thm raise { s754(x755) }
      })(
        (fn(
          x756 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s757 = @equal.top_depth_conv(x756)
          fn(x758 : @kernel.Term) -> @kernel.Thm raise { s757(x758) }
        })(x759),
      )
    },
    @list.List([thm_store.get("IN_UNIONS"), @class.thm("RIGHT_IMP_EXISTS_THM")]),
  )
  let t750 = @simp.gen_rewrite_rule(
    fn(
      x749 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x749
    },
    @list.List([thm_store.get("SUBSET")]),
  )
  let t752 = @tactics.first_x_assum(fn(
    x751 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t750(x751))
  })
  let t766 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t752),
                t760,
              ),
              t761,
            ),
            t762,
          ),
          @tactics.disch_tac,
        ),
        t763,
      ),
      t764,
    ),
    t765,
  )
  thm_store.set("FINITE_SUBSET_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, FINITE(s) && SUBSET(s, UNIONS(f)) → (∃ f' : ((A) -> Bool) -> Bool, FINITE(f') && SUBSET(f', f) && SUBSET(s, UNIONS(f')))"),
      t766,
    ),
  )
}

///|
/// UNIONS_IN_CHAIN
fn step_301() -> Unit raise {
  let t779 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t778 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([]),
      @term_syntax.parse_term("UNION((s : (_) -> Bool), (t : (_) -> Bool)) == s || UNION(s, t) == t → IN(t, (f : ((_) -> Bool) -> Bool)) → UNION(s, t) == s || IN(UNION(s, t), f)"),
    ),
  )
  let t777 = @simp.asm_rewrite_tac(@list.List([]))
  let t776 = @tactics.disch_then(fn(
    x774 : @kernel.Thm,
  ) -> @tactics.Tactic {
    let th = x774
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t773 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("UNIONS_0"), thm_store.get("IN_INSERT"), thm_store.get("UNION_EMPTY")]),
  )
  let t772 = @class.asm_cases_tac(@term_syntax.parse_term("(f : ((A) -> Bool) -> Bool) == {}"))
  let t770 = @term_syntax.parse_term("(f : ((A) -> Bool) -> Bool)")
  let t771 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(s : (A) -> Bool)"), t770]),
  )
  let t769 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("FORALL_AND_THM"),
      @class.taut(
        @term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool)) == ((p → q) && (p → r))"),
      ),
      thm_store.get("NOT_INSERT_EMPTY"),
    ]),
  )
  let t768 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("RIGHT_FORALL_IMP_THM"),
      thm_store.get("FORALL_IN_INSERT"),
      thm_store.get("UNIONS_INSERT"),
    ]),
  )
  let t767 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT"))
  let t780 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
                      t767,
                    ),
                    t768,
                  ),
                  t769,
                ),
                t771,
              ),
              t772,
            ),
            t773,
          ),
          t776,
        ),
        t777,
      ),
      t778,
    ),
    t779,
  )
  thm_store.set("UNIONS_IN_CHAIN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, FINITE(f) && !(f == {}) && (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, IN(s, f) && IN(t, f) → SUBSET(s, t) || SUBSET(t, s)) → IN(UNIONS(f), f)"),
      t780,
    ),
  )
}

///|
/// INTERS_IN_CHAIN
fn step_302() -> Unit raise {
  let t793 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t792 = @tactics.match_mp_tac(
    @meson.meson(
      @list.List([]),
      @term_syntax.parse_term("INTER((s : (_) -> Bool), (t : (_) -> Bool)) == s || INTER(s, t) == t → IN(t, (f : ((_) -> Bool) -> Bool)) → INTER(s, t) == s || IN(INTER(s, t), f)"),
    ),
  )
  let t791 = @simp.asm_rewrite_tac(@list.List([]))
  let t790 = @tactics.disch_then(fn(
    x788 : @kernel.Thm,
  ) -> @tactics.Tactic {
    let th = x788
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t787 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("INTERS_0"), thm_store.get("IN_INSERT"), thm_store.get("INTER_UNIV")]),
  )
  let t786 = @class.asm_cases_tac(@term_syntax.parse_term("(f : ((A) -> Bool) -> Bool) == {}"))
  let t784 = @term_syntax.parse_term("(f : ((A) -> Bool) -> Bool)")
  let t785 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(s : (A) -> Bool)"), t784]),
  )
  let t783 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("FORALL_AND_THM"),
      @class.taut(
        @term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool)) == ((p → q) && (p → r))"),
      ),
      thm_store.get("NOT_INSERT_EMPTY"),
    ]),
  )
  let t782 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("RIGHT_FORALL_IMP_THM"),
      thm_store.get("FORALL_IN_INSERT"),
      thm_store.get("INTERS_INSERT"),
    ]),
  )
  let t781 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT"))
  let t794 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
                      t781,
                    ),
                    t782,
                  ),
                  t783,
                ),
                t785,
              ),
              t786,
            ),
            t787,
          ),
          t790,
        ),
        t791,
      ),
      t792,
    ),
    t793,
  )
  thm_store.set("INTERS_IN_CHAIN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, FINITE(f) && !(f == {}) && (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, IN(s, f) && IN(t, f) → SUBSET(s, t) || SUBSET(t, s)) → IN(INTERS(f), f)"),
      t794,
    ),
  )
}

///|
/// FINITE_SUBSET_UNIONS_DIRECTED_EQ
fn step_303() -> Unit raise {
  let t798 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t797 = @simp.simp_tac(@list.List([thm_store.get("INSERT_SUBSET")]))
  let t796 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t795 = @tactics.repeat_tac(@tactics.disch_tac)
  let t799 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(
              @list.List([
                @theorems.thm("IMP_CONJ"),
                @theorems.thm("RIGHT_FORALL_IMP_THM"),
              ]),
            ),
            @tactics.gen_tac,
          ),
          t795,
        ),
        t796,
      ),
      t797,
    ),
    t798,
  )
  thm_store.set("FINITE_SUBSET_UNIONS_DIRECTED_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, !(f == {}) && (∀ t : (A) -> Bool, ∀ u : (A) -> Bool, IN(t, f) && IN(u, f) → (∃ v : (A) -> Bool, IN(v, f) && SUBSET(t, v) && SUBSET(u, v))) && FINITE(s) → SUBSET(s, UNIONS(f)) == (∃ t : (A) -> Bool, IN(t, f) && SUBSET(s, t))"),
      t799,
    ),
  )
}

///|
/// FINITE_SUBSET_UNIONS_CHAIN_EQ
fn step_304() -> Unit raise {
  let t802 = @meson.asm_meson_tac(@list.List([thm_store.get("SUBSET_REFL")]))
  let t801 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET_UNIONS_DIRECTED_EQ"))
  let t803 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t801),
    t802,
  )
  thm_store.set("FINITE_SUBSET_UNIONS_CHAIN_EQ",
    @lib.time(
      fn(
        x800 : (
          @kernel.Term,
          @tactics.Tactic,
        ),
      ) -> @kernel.Thm raise {
        @tactics.prove(x800.0, x800.1)
      },
      (
        @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, !(f == {}) && (∀ t : (A) -> Bool, ∀ u : (A) -> Bool, IN(t, f) && IN(u, f) → SUBSET(t, u) || SUBSET(u, t)) && FINITE(s) → SUBSET(s, UNIONS(f)) == (∃ t : (A) -> Bool, IN(t, f) && SUBSET(s, t))"),
        t803,
      ),
    ),
  )
}

///|
/// FINITE_SUBSET_UNIONS_CHAIN
fn step_305() -> Unit raise {
  let t804 = @meson.meson_tac(@list.List([thm_store.get("FINITE_SUBSET_UNIONS_CHAIN_EQ")]))
  thm_store.set("FINITE_SUBSET_UNIONS_CHAIN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, FINITE(s) && SUBSET(s, UNIONS(f)) && !(f == {}) && (∀ t : (A) -> Bool, ∀ u : (A) -> Bool, IN(t, f) && IN(u, f) → SUBSET(t, u) || SUBSET(u, t)) → (∃ t : (A) -> Bool, IN(t, f) && SUBSET(s, t))"),
      t804,
    ),
  )
}

///|
/// FINREC
fn step_306() -> Unit raise {
  let t805 = @term_syntax.parse_term("(FINREC : ((A, B) -> B, B, (A) -> Bool, B, Num) -> Bool)((f : (A, B) -> B), (b : B), (s : (A) -> Bool), (a : B), 0) == (s == {} && a == b) && FINREC(f, b, s, a, SUC((n : Num))) == (∃ x : A, ∃ c : B, IN(x, s) && FINREC(f, b, DELETE(s, x), c, n) && a == f(x, c))")
  thm_store.set("FINREC", @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(t805))
}

///|
/// FINREC_1_LEMMA
fn step_307() -> Unit raise {
  let t807 = set_tac(@list.List([]))
  let t806 = @tactics.repeat_tac(@tactics.gen_tac)
  let t808 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("FINREC")])), t806),
        @tactics.ap_term_tac,
      ),
      @tactics.abs_tac,
    ),
    t807,
  )
  thm_store.set("FINREC_1_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> B, ∀ b : B, ∀ s : (A) -> Bool, ∀ a : B, FINREC(f, b, s, a, SUC(0)) == (∃ x : A, s == {x} && a == f(x, b))"),
      t808,
    ),
  )
}

///|
/// FINREC_SUC_LEMMA
fn step_308() -> Unit raise {
  let t809 = set_tac(@list.List([]))
  let lem = @tactics.prove(
    @term_syntax.parse_term("DELETE(DELETE((s : (A) -> Bool), (x : A)), (y : A)) == DELETE(DELETE(s, y), x)"),
    t809,
  )
  let t850 = @simp.asm_rewrite_tac(@list.List([]))
  let t851 = @tactics.then_tac(
    @tactics.first_assum(@tactics.match_mp_tac),
    t850,
  )
  let t849 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_DELETE")]))
  let t848 = @simp.once_rewrite_tac(@list.List([lem]))
  let t847 = @term_syntax.parse_term("(v : B)")
  let t852 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.map_every(
          @tactics.exists_tac,
          @list.List([@term_syntax.parse_term("(y : A)"), t847]),
        ),
        t848,
      ),
      t849,
    ),
    t851,
  ])
  let t843 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FINREC")]))
  let t842 = @tactics.exists_tac(@term_syntax.parse_term("(f : (A, B) -> B)((y : A), (v : B))"))
  let t841 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(v : B)"))(@tactics.strip_assume_tac),
  )
  let t840 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_DELETE")]))
  let t836 = @term_syntax.parse_term("(x : A)")
  let t839 = @tactics.disch_then(
    @tactics.ante_res_then(fn(
      x838 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x837 : @kernel.Thm) => @bool.spec(t836, x837))(x838))
    }),
  )
  let t853 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.undisch_tac(
                  @term_syntax.parse_term("FINREC((f : (A, B) -> B), (b : B), DELETE((s : (A) -> Bool), (y : A)), (c : B), SUC((n : Num)))"),
                ),
                t839,
              ),
              t840,
            ),
            t841,
          ),
          t842,
        ),
        t843,
      ),
      @tactics.conj_tac,
    ),
    t852,
  )
  let t832 = @simp.asm_rewrite_tac(@list.List([]))
  let t854 = @list.List([
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(c : B)")), t832),
    t853,
  ])
  let t831 = @simp.asm_rewrite_tac(@list.List([]))
  let t830 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (y : A)"))
  let t829 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t828 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(c : B)"))(@tactics.strip_assume_tac),
  )
  let t827 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(y : A)"))((x824 : @kernel.Thm) => @tactics.mp_tac(x824)),
  )
  let t823 = @simp.gen_rewrite_tac(
    fn(
      x820 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s821 = @equal.land_conv(x820)
      fn(x822 : @kernel.Term) -> @kernel.Thm raise { s821(x822) }
    },
    @list.List([thm_store.get("FINREC")]),
  )
  let t855 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t823),
                t827,
              ),
              t828,
            ),
            t829,
          ),
          @tactics.disch_tac,
        ),
        t830,
      ),
      t831,
    ),
    t854,
  )
  let t819 = set_tac(@list.List([]))
  let t818 = @simp.asm_rewrite_tac(@list.List([]))
  let t817 = @tactics.exists_tac(@term_syntax.parse_term("(b : B)"))
  let t816 = @tactics.disch_then((x813 : @kernel.Thm) => @tactics.subst1_tac(x813))
  let t812 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY")]))
  let t811 = @tactics.repeat_tac(@tactics.gen_tac)
  let t810 = @simp.rewrite_tac(@list.List([thm_store.get("FINREC")]))
  let t856 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @simp.rewrite_tac(@list.List([thm_store.get("FINREC_1_LEMMA")])),
                      t810,
                    ),
                    t811,
                  ),
                  @tactics.strip_tac,
                ),
                @tactics.strip_tac,
              ),
              t812,
            ),
            t816,
          ),
          t817,
        ),
        t818,
      ),
      t819,
    ),
    t855,
  ])
  let t857 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.gen_tac),
        @tactics.disch_tac,
      ),
      @nums.induct_tac,
    ),
    t856,
  )
  thm_store.set("FINREC_SUC_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> B, ∀ b : B, (∀ x : A, ∀ y : A, ∀ s : B, !(x == y) → f(x, f(y, s)) == f(y, f(x, s))) → (∀ n : Num, ∀ s : (A) -> Bool, ∀ z : B, FINREC(f, b, s, z, SUC(n)) → (∀ x : A, IN(x, s) → (∃ w : B, FINREC(f, b, DELETE(s, x), w, n) && z == f(x, w))))"),
      t857,
    ),
  )
}

///|
/// FINREC_UNIQUE_LEMMA
fn step_309() -> Unit raise {
  let t874 = @meson.asm_meson_tac(@list.List([]))
  let t873 = @simp.rewrite_tac(@list.List([thm_store.get("FINREC")]))
  let t872 = @tactics.disch_then(
    @tactics.conjuncts_then(
      @tactics.ante_res_then((x869 : @kernel.Thm) => @tactics.assume_tac(x869)),
    ),
  )
  let t868 = @tactics.disch_then(fn(
    x865 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    let th = x865
    let t867 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.mp_tac(@bool.conjunct1(th)), t867)
  })
  let t864 = @tactics.repeat_tac(@tactics.gen_tac)
  let t875 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.imp_res_then((x861 : @kernel.Thm) => @tactics.assume_tac(x861))(thm_store.get("FINREC_SUC_LEMMA")),
              t864,
            ),
            t868,
          ),
          t872,
        ),
        t873,
      ),
      @tactics.strip_tac,
    ),
    t874,
  )
  let t860 = @meson.meson_tac(@list.List([thm_store.get("NOT_IN_EMPTY")]))
  let t876 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("FINREC")])), t860)
  let t859 = @meson.meson_tac(@list.List([thm_store.get("NOT_IN_EMPTY")]))
  let t877 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("FINREC")])), t859)
  let t858 = @meson.meson_tac(@list.List([thm_store.get("NOT_IN_EMPTY")]))
  let t878 = @list.List([
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("FINREC")])), t858),
    t877,
    t876,
    t875,
  ])
  let t879 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.gen_tac),
          @tactics.disch_tac,
        ),
        @nums.induct_tac,
      ),
      @nums.induct_tac,
    ),
    t878,
  )
  thm_store.set("FINREC_UNIQUE_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> B, ∀ b : B, (∀ x : A, ∀ y : A, ∀ s : B, !(x == y) → f(x, f(y, s)) == f(y, f(x, s))) → (∀ n1 : Num, ∀ n2 : Num, ∀ s : (A) -> Bool, ∀ a1 : B, ∀ a2 : B, FINREC(f, b, s, a1, n1) && FINREC(f, b, s, a2, n2) → a1 == a2 && n1 == n2)"),
      t879,
    ),
  )
}

///|
/// FINREC_EXISTS_LEMMA
fn step_310() -> Unit raise {
  let t880 = set_tac(@list.List([]))
  let lem = @tactics.prove(
    @term_syntax.parse_term("!IN((x : A), (s : (A) -> Bool)) → DELETE(INSERT(x, s), x) == s"),
    t880,
  )
  let t900 = @tactics.first_assum(fn(
    x898 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    let th = x898
    @simp.asm_rewrite_tac(@list.List([@drule.match_mp(lem)(th), thm_store.get("IN_INSERT")]))
  })
  let t896 = @term_syntax.parse_term("(a : B)")
  let t897 = @tactics.map_every(
    @tactics.exists_tac,
    @list.List([@term_syntax.parse_term("(x : A)"), t896]),
  )
  let t892 = @simp.rewrite_tac(@list.List([thm_store.get("FINREC")]))
  let t891 = @term_syntax.parse_term("SUC((n : Num))")
  let t901 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.map_every(
          @tactics.exists_tac,
          @list.List([@term_syntax.parse_term("(f : (A, B) -> B)((x : A), (a : B))"), t891]),
        ),
        t892,
      ),
      t897,
    ),
    t900,
  )
  let t887 = @simp.rewrite_tac(@list.List([thm_store.get("FINREC")]))
  let t886 = @term_syntax.parse_term("0")
  let t902 = @list.List([
    @tactics.then_tac(
      @tactics.map_every(
        @tactics.exists_tac,
        @list.List([@term_syntax.parse_term("(b : B)"), t886]),
      ),
      t887,
    ),
    t901,
  ])
  let t882 = @tactics.repeat_tac(@tactics.strip_tac)
  let t881 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t903 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
        t881,
      ),
      t882,
    ),
    t902,
  )
  thm_store.set("FINREC_EXISTS_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> B, ∀ b : B, ∀ s : (A) -> Bool, FINITE(s) → (∃ a : B, ∃ n : Num, FINREC(f, b, s, a, n))"),
      t903,
    ),
  )
}

///|
/// FINREC_FUN_LEMMA
fn step_311() -> Unit raise {
  let t912 = @meson.asm_meson_tac(@list.List([]))
  let t911 = @tactics.conv_tac(@class.select_conv)
  let t913 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.disch_then(fn(
        x910 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.subst1_tac)(@equal.sym(x910))
      }),
      t911,
    ),
    t912,
  )
  let t906 = @meson.asm_meson_tac(@list.List([]))
  let t914 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.strip_tac,
        @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE")),
      ),
      t906,
    ),
    t913,
  ])
  let t905 = @tactics.repeat_tac(@tactics.strip_tac)
  let t904 = @tactics.exists_tac(
    @term_syntax.parse_term("(s : A) => select((a : B) => ∃ n : C, (R : (A, B, C) -> Bool)(s, a, n))"),
  )
  let t915 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t904),
          t905,
        ),
        @tactics.beta_tac,
      ),
      @tactics.eq_tac,
    ),
    t914,
  )
  thm_store.set("FINREC_FUN_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A) -> Bool, ∀ R : (A, B, C) -> Bool, (∀ s : A, P(s) → (∃ a : B, ∃ n : C, R(s, a, n))) && (∀ n1 : C, ∀ n2 : C, ∀ s : A, ∀ a1 : B, ∀ a2 : B, R(s, a1, n1) && R(s, a2, n2) → a1 == a2 && n1 == n2) → (∃ f : (A) -> B, ∀ s : A, ∀ a : B, P(s) → (∃ n : C, R(s, a, n)) == (f(s) == a))"),
      t915,
    ),
  )
}

///|
/// FINREC_FUN
fn step_312() -> Unit raise {
  let t1011 = @simp.asm_rewrite_tac(@list.List([]))
  let t1008 = @simp.asm_rewrite_tac(@list.List([]))
  let t1007 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t1006 = @tactics.disch_then(fn(
    x1004 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    let th_1 = x1004
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1009 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.disch_then(
          @tactics.ante_res_then(fn(
            x1003 : @kernel.Thm,
          ) -> @tactics.Tactic raise {
            (@tactics.mp_tac)(@equal.gsym(x1003))
          }),
        ),
        t1006,
      ),
      t1007,
    ),
    t1008,
  )
  let t999 = set_tac(@list.List([]))
  let t998 = @simp.asm_rewrite_tac(@list.List([]))
  let t997 = @tactics.exists_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t1010 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FINITE_SUBSET")), t997),
        t998,
      ),
      t999,
    ),
    t1009,
  ])
  let t1012 = @list.List([
    @tactics.thenl(
      @tactics.subgoal_then(@term_syntax.parse_term("FINITE(DELETE((s : (A) -> Bool), (x : A)))"), (x994 : @kernel.Thm) => @tactics.mp_tac(x994)),
      t1010,
    ),
    t1011,
  ])
  let t993 = @tactics.subgoal_then(
    @term_syntax.parse_term("(g : ((A) -> Bool) -> B)(DELETE((s : (A) -> Bool), (x : A))) == (w : B)"),
    (x990 : @kernel.Thm) => @tactics.subst1_tac(x990),
  )
  let t988 = @tactics.conjuncts_then((x985 : @kernel.Thm) => @tactics.assume_tac(x985))
  let t989 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(w : B)"))(t988),
  )
  let t984 = @simp.asm_rewrite_tac(@list.List([]))
  let t980 = @term_syntax.parse_term("(x : A)")
  let t983 = @tactics.disch_then(
    @tactics.ante_res_then(fn(
      x982 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x981 : @kernel.Thm) => @bool.spec(t980, x981))(x982))
    }),
  )
  let t1013 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.imp_res_then((x974 : @kernel.Thm) => @tactics.assume_tac(x974))(thm_store.get("FINREC_SUC_LEMMA")),
            t983,
          ),
          t984,
        ),
        t989,
      ),
      t993,
    ),
    t1012,
  )
  let t973 = @simp.asm_rewrite_tac(@list.List([thm_store.get("NOT_IN_EMPTY")]))
  let t972 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t1014 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.asm_rewrite_tac(@list.List([thm_store.get("FINREC")])),
          @tactics.disch_tac,
        ),
        t972,
      ),
      t973,
    ),
    t1013,
  ])
  let t971 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t970 = @simp.rewrite_tac(@list.List([]))
  let t966 = @term_syntax.parse_term("(g : ((A) -> Bool) -> B)((s : (A) -> Bool))")
  let t969 = @tactics.first_assum(fn(
    x968 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x967 : @kernel.Thm) => @bool.spec(t966, x967))(x968))
  })
  let t962 = @simp.asm_rewrite_tac(@list.List([]))
  let t961 = @tactics.disch_then(fn(
    x960 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(@equal.gsym(x960))
  })
  let t955 = @kernel.assume_rule(@term_syntax.parse_term("FINITE((s : (A) -> Bool))"))
  let t956 = @tactics.ante_res_then((x952 : @kernel.Thm) => @tactics.mp_tac(x952))(t955)
  let t1015 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t956),
                t961,
              ),
              t962,
            ),
            t969,
          ),
          t970,
        ),
        t971,
      ),
      @nums.induct_tac,
    ),
    t1014,
  )
  let t949 = @simp.rewrite_tac(@list.List([thm_store.get("FINREC")]))
  let t950 = @tactics.then_tac(
    @tactics.exists_tac(@term_syntax.parse_term("0")),
    t949,
  )
  let t951 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("FINITE_RULES")])), t950])
  let t948 = @tactics.ante_res_then(fn(
    x945 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    let th = x945
    @simp.gen_rewrite_tac(
      fn(
        x947 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x947
      },
      @list.List([@equal.gsym(th)]),
    )
  })
  let t1016 = @list.List([
    @tactics.thenl(
      @tactics.subgoal_then(@term_syntax.parse_term("(FINITE : ((A) -> Bool) -> Bool)(({} : (A) -> Bool))"), t948),
      t951,
    ),
    t1015,
  ])
  let t944 = @tactics.exists_tac(@term_syntax.parse_term("(g : ((A) -> Bool) -> B)"))
  let t941 = @term_syntax.parse_term("(g : ((A) -> Bool) -> B)")
  let t943 = @tactics.disch_then((x942 : @kernel.Thm) => {
    @tactics.x_choose_tac(t941, x942)
  })
  let t938 = @drule.match_mp(thm_store.get("FINREC_FUN_LEMMA"))
  let t940 = @tactics.disch_then(fn(
    x939 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t938(x939))
  })
  let t930 = @term_syntax.parse_term("(b : B)")
  let t931 = @bool.specl(
    @list.List([@term_syntax.parse_term("(f : (A, B) -> B)"), t930]),
    thm_store.get("FINREC_EXISTS_LEMMA"),
  )
  let t934 = @tactics.disch_then(fn(
    x933 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x932 : @kernel.Thm) => @bool.conj(t931, x932))(x933))
  })
  let t923 = @term_syntax.parse_term("(b : B)")
  let t926 = @tactics.disch_then(fn(
    x925 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x924 : @kernel.Thm) => @bool.spec(t923, x924))(x925))
  })
  let t919 = @tactics.imp_res_then((x916 : @kernel.Thm) => @tactics.mp_tac(x916))(thm_store.get("FINREC_UNIQUE_LEMMA"))
  let t1017 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t919),
                t926,
              ),
              t934,
            ),
            t940,
          ),
          t943,
        ),
        t944,
      ),
      @tactics.conj_tac,
    ),
    t1016,
  )
  thm_store.set("FINREC_FUN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> B, ∀ b : B, (∀ x : A, ∀ y : A, ∀ s : B, !(x == y) → f(x, f(y, s)) == f(y, f(x, s))) → (∃ g : ((A) -> Bool) -> B, g({}) == b && (∀ s : (A) -> Bool, ∀ x : A, FINITE(s) && IN(x, s) → g(s) == f(x, g(DELETE(s, x)))))"),
      t1017,
    ),
  )
}

///|
/// SET_RECURSION_LEMMA
fn step_313() -> Unit raise {
  let t1042 = set_tac(@list.List([]))
  let t1041 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : A), (s : (A) -> Bool))"))
  let t1040 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t1043 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.disch_then(
          @tactics.ante_res_then((x1037 : @kernel.Thm) => @tactics.subst1_tac(x1037)),
        ),
        t1040,
      ),
      t1041,
    ),
    t1042,
  )
  let t1036 = @meson.asm_meson_tac(@list.List([thm_store.get("FINITE_RULES")]))
  let t1044 = @list.List([
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT")])), t1036),
    t1043,
  ])
  let t1045 = @tactics.thenl(
    @tactics.subgoal_then(
      @term_syntax.parse_term("FINITE(INSERT((x : A), (s : (A) -> Bool))) && IN(x, INSERT(x, s))"),
      (x1033 : @kernel.Thm) => @tactics.mp_tac(x1033),
    ),
    t1044,
  )
  let t1032 = @simp.asm_rewrite_tac(@list.List([]))
  let t1046 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.ap_term_tac,
        @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ABSORPTION"))])),
      ),
      t1032,
    ),
    t1045,
  ])
  let t1031 = @simp.asm_rewrite_tac(@list.List([]))
  let t1030 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1029 = @simp.asm_rewrite_tac(@list.List([]))
  let t1028 = @tactics.exists_tac(@term_syntax.parse_term("(g : ((A) -> Bool) -> B)"))
  let t1027 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(g : ((A) -> Bool) -> B)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t1024 = @drule.match_mp(thm_store.get("FINREC_FUN"))
  let t1021 = @term_syntax.parse_term("(b : B)")
  let t1026 = @tactics.disch_then(fn(
    x1025 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (fn(
      x1023 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x1022 : @kernel.Thm) => @bool.spec(t1021, x1022))(x1023))
    })(t1024(x1025))
  })
  let t1047 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.repeat_tac(@tactics.gen_tac),
                    t1026,
                  ),
                  t1027,
                ),
                t1028,
              ),
              t1029,
            ),
            t1030,
          ),
          @class.cond_cases_tac,
        ),
        t1031,
      ),
      @tactics.disch_tac,
    ),
    t1046,
  )
  thm_store.set("SET_RECURSION_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> B, ∀ b : B, (∀ x : A, ∀ y : A, ∀ s : B, !(x == y) → f(x, f(y, s)) == f(y, f(x, s))) → (∃ g : ((A) -> Bool) -> B, g({}) == b && (∀ x : A, ∀ s : (A) -> Bool, FINITE(s) → g(INSERT(x, s)) == (if IN(x, s) { g(s) } else { f(x, g(s)) })))"),
      t1047,
    ),
  )
}

///|
/// ITSET
fn step_314() -> Unit raise {
  thm_store.set("ITSET",
    @pair.new_definition(
      @term_syntax.parse_term("(ITSET : ((A, B) -> B, (A) -> Bool, B) -> B)((f : (A, B) -> B), (s : (A) -> Bool), (b : B)) == select((g : ((A) -> Bool) -> B) => g({}) == b && (∀ x : A, ∀ s : (A) -> Bool, FINITE(s) → g(INSERT(x, s)) == (if IN(x, s) { g(s) } else { f(x, g(s)) })), s)"),
    ),
  )
}

///|
/// FINITE_RECURSION
fn step_315() -> Unit raise {
  let t1051 = @simp.asm_rewrite_tac(@list.List([]))
  let t1050 = @tactics.match_mp_tac(thm_store.get("SET_RECURSION_LEMMA"))
  let t1049 = @tactics.conv_tac(@class.select_conv)
  let t1048 = @simp.rewrite_tac(@list.List([thm_store.get("ITSET")]))
  let t1052 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.disch_tac,
          ),
          t1048,
        ),
        t1049,
      ),
      t1050,
    ),
    t1051,
  )
  thm_store.set("FINITE_RECURSION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> B, ∀ b : B, (∀ x : A, ∀ y : A, ∀ s : B, !(x == y) → f(x, f(y, s)) == f(y, f(x, s))) → ITSET(f, {}, b) == b && (∀ x : A, ∀ s : (A) -> Bool, FINITE(s) → ITSET(f, INSERT(x, s), b) == (if IN(x, s) { ITSET(f, s, b) } else { f(x, ITSET(f, s, b)) }))"),
      t1052,
    ),
  )
}

///|
/// FINITE_RECURSION_DELETE
fn step_316() -> Unit raise {
  let t1096 = set_tac(@list.List([]))
  let t1095 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : A), (s : (A) -> Bool))"))
  let t1097 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.disch_tac, @tactics.ap_thm_tac),
        @tactics.ap_term_tac,
      ),
      t1095,
    ),
    t1096,
  )
  let t1094 = set_tac(@list.List([]))
  let t1093 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t1092 = @tactics.disch_then(fn(
    x1091 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x1091))
  })
  let t1087 = @simp.rewrite_tac(@list.List([thm_store.get("IN_DELETE")]))
  let t1083 = @term_syntax.parse_term("(x : A)")
  let t1086 = @tactics.disch_then(fn(
    x1085 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1084 : @kernel.Thm) => @bool.spec(t1083, x1084))(x1085))
  })
  let t1075 = @term_syntax.parse_term("(x : A)")
  let t1077 = @tactics.ante_res_then((x1072 : @kernel.Thm) => @tactics.mp_tac(x1072))
  let t1079 = @tactics.disch_then(fn(
    x1078 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    t1077(((x1076 : @kernel.Thm) => @bool.spec(t1075, x1076))(x1078))
  })
  let t1070 = @drule.match_mp(thm_store.get("FINITE_DELETE_IMP"))
  let t1098 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.disch_then(fn(
                      x1071 : @kernel.Thm,
                    ) -> @tactics.Tactic raise {
                      (@tactics.mp_tac)(t1070(x1071))
                    }),
                    t1079,
                  ),
                  t1086,
                ),
                t1087,
              ),
              t1092,
            ),
            @tactics.ap_thm_tac,
          ),
          @tactics.ap_term_tac,
        ),
        t1093,
      ),
      t1094,
    ),
    t1097,
  ])
  let t1066 = @simp.asm_rewrite_tac(@list.List([]))
  let t1065 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t1064 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1063 = @simp.asm_rewrite_tac(@list.List([]))
  let t1059 = @term_syntax.parse_term("(b : B)")
  let t1062 = @tactics.disch_then(fn(
    x1061 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(
      ((x1060 : @kernel.Thm) => @bool.spec(t1059, x1060))(x1061),
    )
  })
  let t1056 = @drule.match_mp(thm_store.get("FINITE_RECURSION"))
  let t1058 = @tactics.disch_then(fn(
    x1057 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1056(x1057))
  })
  let t1099 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1058),
              t1062,
            ),
            t1063,
          ),
          t1064,
        ),
        t1065,
      ),
      t1066,
    ),
    t1098,
  )
  thm_store.set("FINITE_RECURSION_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> B, ∀ b : B, (∀ x : A, ∀ y : A, ∀ s : B, !(x == y) → f(x, f(y, s)) == f(y, f(x, s))) → ITSET(f, {}, b) == b && (∀ x : A, ∀ s : (A) -> Bool, FINITE(s) → ITSET(f, s, b) == (if IN(x, s) { f(x, ITSET(f, DELETE(s, x), b)) } else { ITSET(f, DELETE(s, x), b) }))"),
      t1099,
    ),
  )
}

///|
/// ITSET_EQ
fn step_317() -> Unit raise {
  let t1107 = @meson.asm_meson_tac(@list.List([]))
  let t1104 = @simp.rewrite_rule(@list.List([@theorems.thm("RIGHT_IMP_FORALL_THM")]))
  let t1106 = @tactics.first_assum(fn(
    x1105 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.match_mp_tac(t1104(x1105))
  })
  let t1103 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1102 = @simp.simp_tac(
    @list.List([thm_store.get("FINITE_RECURSION"), thm_store.get("NOT_IN_EMPTY"), thm_store.get("IN_INSERT")]),
  )
  let t1101 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t1100 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1108 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
                t1100,
              ),
              t1101,
            ),
            t1102,
          ),
          t1103,
        ),
        @tactics.ap_term_tac,
      ),
      t1106,
    ),
    t1107,
  )
  thm_store.set("ITSET_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A, B) -> B, ∀ g : (A, B) -> B, ∀ b : B, FINITE(s) && (∀ x : A, IN(x, s) → f(x) == g(x)) && (∀ x : A, ∀ y : A, ∀ s : B, !(x == y) → f(x, f(y, s)) == f(y, f(x, s))) && (∀ x : A, ∀ y : A, ∀ s : B, !(x == y) → g(x, g(y, s)) == g(y, g(x, s))) → ITSET(f, s, b) == ITSET(g, s, b)"),
      t1108,
    ),
  )
}

///|
/// CARD
fn step_318() -> Unit raise {
  thm_store.set("CARD",
    @pair.new_definition(
      @term_syntax.parse_term("(CARD : ((A) -> Bool) -> Num)((s : (A) -> Bool)) == ITSET((x : A) => (n : Num) => SUC(n), s, 0)"),
    ),
  )
}

///|
/// CARD_CLAUSES
fn step_319() -> Unit raise {
  let t1110 = @simp.rewrite_tac(@list.List([thm_store.get("CARD")]))
  let t1109 = @term_syntax.parse_term("0")
  let t1111 = @tactics.then_tac(
    @tactics.mp_tac(
      @bool.ispecl(
        @list.List([@term_syntax.parse_term("(x : A) => (n : Num) => SUC(n)"), t1109]),
        thm_store.get("FINITE_RECURSION"),
      ),
    ),
    t1110,
  )
  thm_store.set("CARD_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("(CARD : ((A) -> Bool) -> Num)(({} : (A) -> Bool)) == 0 && (∀ x : A, ∀ s : (A) -> Bool, (FINITE : ((A) -> Bool) -> Bool)(s) → (CARD : ((A) -> Bool) -> Num)((INSERT : (A, (A) -> Bool, A) -> Bool)(x, s)) == (if (IN : (A, (A) -> Bool) -> Bool)(x, s) { (CARD : ((A) -> Bool) -> Num)(s) } else { SUC((CARD : ((A) -> Bool) -> Num)(s)) }))"),
      t1111,
    ),
  )
}

///|
/// CARD_UNION
fn step_320() -> Unit raise {
  let t1145 = set_tac(@list.List([]))
  let t1144 = @tactics.undisch_tac(
    @term_syntax.parse_term("INTER(INSERT((x : A), (s : (A) -> Bool)), (t : (A) -> Bool)) == {}"),
  )
  let t1143 = @simp.asm_rewrite_tac(@list.List([]))
  let t1142 = @tactics.first_assum(@tactics.match_mp_tac)
  let t1146 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.asm_rewrite_tac(
            @list.List([@nums.thm("SUC_INJ"), @arith.thm("ADD_CLAUSES")]),
          ),
          t1142,
        ),
        t1143,
      ),
      t1144,
    ),
    t1145,
  )
  let t1141 = @meson.meson_tac(@list.List([]))
  let t1140 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_INSERT"), thm_store.get("IN_INTER"), thm_store.get("NOT_IN_EMPTY")]),
  )
  let t1139 = @tactics.undisch_tac(
    @term_syntax.parse_term("INTER(INSERT((x : A), (s : (A) -> Bool)), (t : (A) -> Bool)) == {}"),
  )
  let t1147 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_UNION")])),
          t1139,
        ),
        t1140,
      ),
      t1141,
    ),
    t1146,
  ])
  let t1138 = @tactics.subgoal_then(
    @term_syntax.parse_term("!IN((x : A), UNION((s : (A) -> Bool), (t : (A) -> Bool)))"),
    (x1135 : @kernel.Thm) => @tactics.assume_tac(x1135),
  )
  let t1134 = @simp.asm_rewrite_tac(@list.List([]))
  let t1133 = @simp.asm_rewrite_tac(@list.List([]))
  let t1131 = @bool.conjunct2(thm_store.get("CARD_CLAUSES"))
  let t1130 = @term_syntax.parse_term("UNION((s : (A) -> Bool), (t : (A) -> Bool))")
  let t1132 = @tactics.mp_tac(
    @bool.ispecl(@list.List([@term_syntax.parse_term("(x : A)"), t1130]), t1131),
  )
  let t1128 = @bool.conjunct2(thm_store.get("CARD_CLAUSES"))
  let t1127 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1129 = @tactics.mp_tac(
    @bool.ispecl(@list.List([@term_syntax.parse_term("(x : A)"), t1127]), t1128),
  )
  let t1125 = @simp.asm_rewrite_tac(@list.List([]))
  let t1124 = @tactics.match_mp_tac(thm_store.get("FINITE_UNION_IMP"))
  let t1126 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t1124),
      t1125,
    ),
    @tactics.all_tac,
  ])
  let t1123 = @tactics.subgoal_then(
    @term_syntax.parse_term("FINITE(UNION((s : (A) -> Bool), (t : (A) -> Bool))) && FINITE(s)"),
    @tactics.strip_assume_tac,
  )
  let t1122 = @list.List([set_tac(@list.List([])), @tactics.all_tac])
  let t1121 = @tactics.subgoal_then(
    @term_syntax.parse_term("UNION(INSERT((x : A), (s : (A) -> Bool)), (t : (A) -> Bool)) == INSERT(x, UNION(s, t))"),
    (x1118 : @kernel.Thm) => @tactics.subst1_tac(x1118),
  )
  let t1117 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1116 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t1115 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1114 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("UNION_EMPTY"),
      thm_store.get("CARD_CLAUSES"),
      thm_store.get("INTER_EMPTY"),
      @arith.thm("ADD_CLAUSES"),
    ]),
  )
  let t1113 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t1112 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1148 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.thenl(
                    @tactics.then_tac(
                      @tactics.thenl(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @simp.rewrite_tac(
                                        @list.List([
                                          @class.taut(
                                            @term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a → b && c → d)"),
                                          ),
                                        ]),
                                      ),
                                      t1112,
                                    ),
                                    t1113,
                                  ),
                                  t1114,
                                ),
                                t1115,
                              ),
                              t1116,
                            ),
                            t1117,
                          ),
                          t1121,
                        ),
                        t1122,
                      ),
                      t1123,
                    ),
                    t1126,
                  ),
                  t1129,
                ),
                t1132,
              ),
              t1133,
            ),
            @tactics.disch_tac,
          ),
          @tactics.disch_tac,
        ),
        t1134,
      ),
      t1138,
    ),
    t1147,
  )
  thm_store.set("CARD_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) && FINITE(t) && INTER(s, t) == {} → CARD(UNION(s, t)) == CARD(s) + CARD(t)"),
      t1148,
    ),
  )
}

///|
/// CARD_DELETE
fn step_321() -> Unit raise {
  let t1161 = set_tac(@list.List([]))
  let t1162 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.ap_term_tac,
      @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : A), (s : (A) -> Bool))")),
    ),
    t1161,
  )
  let t1160 = @simp.asm_simp_tac(
    @list.List([thm_store.get("CARD_CLAUSES"), thm_store.get("FINITE_DELETE"), thm_store.get("IN_DELETE"), @arith.thm("SUC_SUB1")]),
  )
  let t1158 = set_tac(@list.List([]))
  let t1159 = @list.List([
    @tactics.then_tac(
      @tactics.undisch_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))")),
      t1158,
    ),
    @tactics.all_tac,
  ])
  let t1163 = @list.List([
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.subgoal_then(
          @term_syntax.parse_term("(s : (A) -> Bool) == INSERT((x : A), DELETE(s, x))"),
          fn(
            x1149 : @kernel.Thm,
          ) -> @tactics.Tactic raise {
            let th = x1149
            @simp.gen_rewrite_tac(
              fn(
                x1157 : (@kernel.Term) -> @kernel.Thm raise,
              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                (fn(
                  x1151 : (@kernel.Term) -> @kernel.Thm raise,
                ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                  let s1152 = @equal.rand_conv(x1151)
                  fn(x1153 : @kernel.Term) -> @kernel.Thm raise { s1152(x1153) }
                })(
                  (fn(
                    x1154 : (@kernel.Term) -> @kernel.Thm raise,
                  ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                    let s1155 = @equal.once_depth_conv(x1154)
                    fn(x1156 : @kernel.Term) -> @kernel.Thm raise {
                      s1155(x1156)
                    }
                  })(x1157),
                )
              },
              @list.List([th]),
            )
          },
        ),
        t1159,
      ),
      t1160,
    ),
    t1162,
  ])
  let t1164 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @class.cond_cases_tac,
    ),
    t1163,
  )
  thm_store.set("CARD_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, FINITE(s) → CARD(DELETE(s, x)) == (if IN(x, s) { CARD(s) - 1 } else { CARD(s) })"),
      t1164,
    ),
  )
}

///|
/// CARD_UNION_EQ
fn step_322() -> Unit raise {
  let t1165 = @meson.meson_tac(
    @list.List([thm_store.get("CARD_UNION"), thm_store.get("FINITE_SUBSET"), thm_store.get("SUBSET_UNION")]),
  )
  thm_store.set("CARD_UNION_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (A) -> Bool, FINITE(u) && INTER(s, t) == {} && UNION(s, t) == u → CARD(s) + CARD(t) == CARD(u)"),
      t1165,
    ),
  )
}

///|
/// CARD_DIFF
fn step_323() -> Unit raise {
  let t1169 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1168 = @simp.asm_simp_tac(@list.List([]))
  let t1167 = @tactics.match_mp_tac(thm_store.get("CARD_UNION_EQ"))
  let t1166 = @tactics.match_mp_tac(
    @int.arith_rule(@term_syntax.parse_term("(a : Num) + (b : Num) == (c : Num) → a == c - b")),
  )
  let t1170 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1166),
        t1167,
      ),
      t1168,
    ),
    t1169,
  )
  thm_store.set("CARD_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) && SUBSET(t, s) → CARD(DIFF(s, t)) == CARD(s) - CARD(t)"),
      t1170,
    ),
  )
}

///|
/// CARD_EQ_0
fn step_324() -> Unit raise {
  let t1171 = @simp.simp_tac(
    @list.List([thm_store.get("CARD_CLAUSES"), thm_store.get("NOT_INSERT_EMPTY"), @nums.thm("NOT_SUC")]),
  )
  let t1172 = @tactics.then_tac(
    @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG")),
    t1171,
  )
  thm_store.set("CARD_EQ_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → (CARD(s) == 0) == (s == {})"),
      t1172,
    ),
  )
}

///|
/// CARD_SING
fn step_325() -> Unit raise {
  let t1173 = @simp.simp_tac(
    @list.List([
      thm_store.get("CARD_CLAUSES"),
      thm_store.get("FINITE_INSERT"),
      thm_store.get("FINITE_EMPTY"),
      thm_store.get("NOT_IN_EMPTY"),
      @calc_num.thm("ARITH"),
    ]),
  )
  thm_store.set("CARD_SING",
    @tactics.prove(@term_syntax.parse_term("∀ a : A, CARD({a}) == 1"), t1173),
  )
}

///|
/// CARD_LE_2
fn step_326() -> Unit raise {
  let t1174 = @tactics.repeat_tac(
    @tactics.orelse_tac(@tactics.gen_tac, @class.cond_cases_tac),
  )
  let t1175 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.simp_tac(
        @list.List([
          thm_store.get("CARD_CLAUSES"),
          thm_store.get("FINITE_INSERT"),
          thm_store.get("FINITE_EMPTY"),
          thm_store.get("IN_INSERT"),
          thm_store.get("NOT_IN_EMPTY"),
        ]),
      ),
      t1174,
    ),
    @int.arith_tac,
  )
  thm_store.set("CARD_LE_2",
    @tactics.prove(@term_syntax.parse_term("∀ a : A, ∀ b : A, CARD({a, b}) <= 2"), t1175),
  )
}

///|
/// CARD_LE_3
fn step_327() -> Unit raise {
  let t1176 = @tactics.repeat_tac(
    @tactics.orelse_tac(@tactics.gen_tac, @class.cond_cases_tac),
  )
  let t1177 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.simp_tac(
        @list.List([
          thm_store.get("CARD_CLAUSES"),
          thm_store.get("FINITE_INSERT"),
          thm_store.get("FINITE_EMPTY"),
          thm_store.get("IN_INSERT"),
          thm_store.get("NOT_IN_EMPTY"),
        ]),
      ),
      t1176,
    ),
    @int.arith_tac,
  )
  thm_store.set("CARD_LE_3",
    @tactics.prove(@term_syntax.parse_term("∀ a : A, ∀ b : A, ∀ c : A, CARD({a, b, c}) <= 3"), t1177),
  )
}

///|
/// CARD_LE_4
fn step_328() -> Unit raise {
  let t1178 = @tactics.repeat_tac(
    @tactics.orelse_tac(@tactics.gen_tac, @class.cond_cases_tac),
  )
  let t1179 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.simp_tac(
        @list.List([
          thm_store.get("CARD_CLAUSES"),
          thm_store.get("FINITE_INSERT"),
          thm_store.get("FINITE_EMPTY"),
          thm_store.get("IN_INSERT"),
          thm_store.get("NOT_IN_EMPTY"),
        ]),
      ),
      t1178,
    ),
    @int.arith_tac,
  )
  thm_store.set("CARD_LE_4",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : A, ∀ b : A, ∀ c : A, ∀ d : A, CARD({a, b, c, d}) <= 4"),
      t1179,
    ),
  )
}

///|
/// FINITE_INDUCT_DELETE
fn step_329() -> Unit raise {
  let t1204 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("FINITE_DELETE"),
      thm_store.get("CARD_DELETE"),
      thm_store.get("CARD_EQ_0"),
      @int.arith_rule(@term_syntax.parse_term("((n : Num) - 1 < n) == !(n == 0)")),
    ]),
  )
  let t1200 = @term_syntax.parse_term("DELETE((s : (A) -> Bool), (x : A))")
  let t1203 = @tactics.first_x_assum(fn(
    x1202 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1201 : @kernel.Thm) => @bool.spec(t1200, x1201))(x1202))
  })
  let t1195 = @tactics.conjuncts_then2(
    (x1192 : @kernel.Thm) => @tactics.assume_tac(x1192),
    @tactics.match_mp_tac,
  )
  let t1196 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(x : A)"))(t1195),
  )
  let t1191 = @simp.asm_rewrite_tac(@list.List([]))
  let t1187 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1190 = @tactics.disch_then(fn(
    x1189 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1188 : @kernel.Thm) => @bool.spec(t1187, x1188))(x1189))
  })
  let t1183 = @tactics.undisch_tac(
    @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) && !(s == {}) → (∃ x : A, IN(x, s) && ((P : ((A) -> Bool) -> Bool)(DELETE(s, x)) → P(s)))"),
  )
  let t1182 = @simp.asm_rewrite_tac(@list.List([]))
  let t1181 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (A) -> Bool) == {}"))
  let t1180 = @wf.wf_induct_tac(@term_syntax.parse_term("CARD((s : (A) -> Bool))"))
  let t1205 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac),
                        @tactics.gen_tac,
                      ),
                      t1180,
                    ),
                    t1181,
                  ),
                  t1182,
                ),
                @tactics.disch_tac,
              ),
              t1183,
            ),
            t1190,
          ),
          t1191,
        ),
        t1196,
      ),
      t1203,
    ),
    t1204,
  )
  thm_store.set("FINITE_INDUCT_DELETE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, P({}) && (∀ s : (A) -> Bool, FINITE(s) && !(s == {}) → (∃ x : A, IN(x, s) && (P(DELETE(s, x)) → P(s)))) → (∀ s : (A) -> Bool, FINITE(s) → P(s))"),
      t1205,
    ),
  )
}

///|
/// HAS_SIZE
fn step_330() -> Unit raise {
  thm_store.set("HAS_SIZE",
    @pair.new_definition(
      @term_syntax.parse_term("(HAS_SIZE : ((A) -> Bool, Num) -> Bool)((s : (A) -> Bool), (n : Num)) == (FINITE(s) && CARD(s) == n)"),
    ),
  )
}

///|
/// HAS_SIZE_CARD
fn step_331() -> Unit raise {
  let t1206 = @simp.simp_tac(@list.List([thm_store.get("HAS_SIZE")]))
  thm_store.set("HAS_SIZE_CARD",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ n : Num, HAS_SIZE(s, n) → CARD(s) == n"),
      t1206,
    ),
  )
}

///|
/// HAS_SIZE_0
fn step_332() -> Unit raise {
  let t1227 = @simp.asm_rewrite_tac(@list.List([@nums.thm("NOT_SUC")]))
  let t1226 = @tactics.first_assum(fn(
    x1224 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    let th = x1224
    @simp.rewrite_tac(
      @list.List([@drule.match_mp(@bool.conjunct2(thm_store.get("CARD_CLAUSES")))(th)]),
    )
  })
  let t1223 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1222 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_INSERT_EMPTY")]))
  let t1221 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t1219 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1220 = @tactics.spec_tac(@term_syntax.parse_term("(s : (A) -> Bool)"), t1219)
  let t1218 = @tactics.first_assum(fn(
    x1217 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(@bool.conjunct1(x1217))
  })
  let t1213 = @tactics.first_assum(fn(
    x1212 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(@bool.conjunct2(x1212))
  })
  let t1208 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("FINITE_RULES"), thm_store.get("CARD_CLAUSES")]),
  )
  let t1207 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t1228 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.repeat_tac(@tactics.gen_tac),
                            t1207,
                          ),
                          @tactics.eq_tac,
                        ),
                        @tactics.disch_tac,
                      ),
                      t1208,
                    ),
                    t1213,
                  ),
                  t1218,
                ),
                t1220,
              ),
              t1221,
            ),
            t1222,
          ),
          t1223,
        ),
        @tactics.strip_tac,
      ),
      t1226,
    ),
    t1227,
  )
  thm_store.set("HAS_SIZE_0",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, HAS_SIZE(s, 0) == (s == {})"),
      t1228,
    ),
  )
}

///|
/// HAS_SIZE_SUC
fn step_333() -> Unit raise {
  let t1265 = @meson.asm_meson_tac(@list.List([]))
  let t1264 = set_tac(@list.List([]))
  let t1266 = @list.List([
    @tactics.then_tac(
      @tactics.undisch_tac(@term_syntax.parse_term("IN((a : A), (s : (A) -> Bool))")),
      t1264,
    ),
    t1265,
  ])
  let t1263 = @tactics.subgoal_then(
    @term_syntax.parse_term("INSERT((a : A), DELETE((s : (A) -> Bool), a)) == s"),
    (x1260 : @kernel.Thm) => @tactics.subst1_tac(x1260),
  )
  let t1259 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FINITE_DELETE"), thm_store.get("IN_DELETE")]))
  let t1257 = @bool.conjunct2(thm_store.get("CARD_CLAUSES"))
  let t1256 = @term_syntax.parse_term("DELETE((s : (A) -> Bool), (a : A))")
  let t1258 = @tactics.mp_tac(
    @bool.ispecl(@list.List([@term_syntax.parse_term("(a : A)"), t1256]), t1257),
  )
  let t1253 = @term_syntax.parse_term("(a : A)")
  let t1255 = @tactics.disch_then((x1254 : @kernel.Thm) => {
    @tactics.x_choose_tac(t1253, x1254)
  })
  let t1251 = @simp.gen_rewrite_rule(
    fn(
      x1250 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1250
    },
    @list.List([@equal.gsym(thm_store.get("MEMBER_NOT_EMPTY"))]),
  )
  let t1267 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.first_assum(fn(
              x1252 : @kernel.Thm,
            ) -> @tactics.Tactic raise {
              (@tactics.mp_tac)(t1251(x1252))
            }),
            t1255,
          ),
          t1258,
        ),
        t1259,
      ),
      t1263,
    ),
    t1266,
  )
  let t1244 = @meson.meson_tac(@list.List([]))
  let t1245 = @tactics.then_tac(
    @simp.asm_rewrite_tac(@list.List([@nums.thm("SUC_INJ")])),
    t1244,
  )
  let t1243 = set_tac(@list.List([]))
  let t1246 = @list.List([
    @tactics.then_tac(
      @tactics.undisch_tac(@term_syntax.parse_term("IN((a : A), (s : (A) -> Bool))")),
      t1243,
    ),
    t1245,
  ])
  let t1242 = @tactics.subgoal_then(
    @term_syntax.parse_term("INSERT((a : A), DELETE((s : (A) -> Bool), a)) == s"),
    (x1239 : @kernel.Thm) => @tactics.subst1_tac(x1239),
  )
  let t1238 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FINITE_DELETE"), thm_store.get("IN_DELETE")]))
  let t1237 = @bool.conjunct2(thm_store.get("CARD_CLAUSES"))
  let t1236 = @term_syntax.parse_term("DELETE((s : (A) -> Bool), (a : A))")
  let t1268 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.mp_tac(
            @bool.ispecl(@list.List([@term_syntax.parse_term("(a : A)"), t1236]), t1237),
          ),
          t1238,
        ),
        t1242,
      ),
      t1246,
    ),
    t1267,
  ])
  let t1235 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1234 = @simp.asm_rewrite_tac(
    @list.List([@class.thm("NOT_FORALL_THM"), thm_store.get("MEMBER_NOT_EMPTY")]),
  )
  let t1233 = @class.asm_cases_tac(@term_syntax.parse_term("FINITE((s : (A) -> Bool))"))
  let t1232 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_DELETE")]))
  let t1231 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("CARD_CLAUSES"), thm_store.get("FINITE_RULES"), thm_store.get("NOT_IN_EMPTY"), @nums.thm("NOT_SUC")]),
  )
  let t1230 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (A) -> Bool) == {}"))
  let t1229 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t1269 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.repeat_tac(@tactics.gen_tac),
                    t1229,
                  ),
                  t1230,
                ),
                t1231,
              ),
              t1232,
            ),
            t1233,
          ),
          t1234,
        ),
        @tactics.eq_tac,
      ),
      t1235,
    ),
    t1268,
  )
  thm_store.set("HAS_SIZE_SUC",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ n : Num, HAS_SIZE(s, SUC(n)) == (!(s == {}) && (∀ a : A, IN(a, s) → HAS_SIZE(DELETE(s, a), n)))"),
      t1269,
    ),
  )
}

///|
/// HAS_SIZE_UNION
fn step_334() -> Unit raise {
  let t1270 = @simp.simp_tac(
    @list.List([thm_store.get("HAS_SIZE"), thm_store.get("FINITE_UNION"), thm_store.get("DISJOINT"), thm_store.get("CARD_UNION")]),
  )
  thm_store.set("HAS_SIZE_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) && DISJOINT(s, t) → HAS_SIZE(UNION(s, t), m + n)"),
      t1270,
    ),
  )
}

///|
/// HAS_SIZE_DIFF
fn step_335() -> Unit raise {
  let t1271 = @simp.simp_tac(
    @list.List([thm_store.get("HAS_SIZE"), thm_store.get("FINITE_DIFF"), thm_store.get("CARD_DIFF")]),
  )
  thm_store.set("HAS_SIZE_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) && SUBSET(t, s) → HAS_SIZE(DIFF(s, t), m - n)"),
      t1271,
    ),
  )
}

///|
/// HAS_SIZE_UNIONS
fn step_336() -> Unit raise {
  let t1312 = @meson.asm_meson_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t1311 = @simp.asm_simp_tac(
    @list.List([thm_store.get("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t1310 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("DISJOINT((a : (_) -> Bool), UNIONS((s : ((_) -> Bool) -> Bool))) == (∀ x : (_) -> Bool, IN(x, s) → DISJOINT(a, x))"),
      ),
    ]),
  )
  let t1309 = @simp.asm_simp_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t1308 = @tactics.match_mp_tac(thm_store.get("HAS_SIZE_UNION"))
  let t1307 = @simp.rewrite_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("SUC((a : Num)) * (b : Num) == b + a * b"))]),
  )
  let t1306 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("UNIONS({(t : (_, _) -> Bool)((y : _)) | IN(y, INSERT((x : _), (s : (_) -> Bool)))}) == UNION(t(x), UNIONS({t((y : _)) | IN(y, s)}))"),
      ),
    ]),
  )
  let t1305 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      fn(
        x1304 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.subst1_tac)(@equal.sym(x1304))
      },
      @tactics.strip_assume_tac,
    ),
  )
  let t1300 = @simp.asm_simp_tac(@list.List([thm_store.get("CARD_CLAUSES")]))
  let t1297 = @term_syntax.parse_term("(n : Num)")
  let t1298 = @term_syntax.parse_term("(m : Num)")
  let t1299 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(t : (A, B) -> Bool)"), t1298, t1297]),
  )
  let t1295 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1296 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(x : A)"), t1295]),
  )
  let t1293 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("NOT_IN_EMPTY")]))
  let t1292 = @simp.rewrite_tac(
    @list.List([@arith.thm("MULT_CLAUSES"), thm_store.get("HAS_SIZE_0"), thm_store.get("EMPTY_UNIONS")]),
  )
  let t1291 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      fn(
        x1289 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.subst1_tac)(@equal.sym(x1289))
      },
      fn(
        _ : @kernel.Thm,
      ) -> @tactics.Tactic {
        @tactics.all_tac
      },
    ),
  )
  let t1285 = @simp.rewrite_tac(@list.List([thm_store.get("CARD_CLAUSES")]))
  let t1294 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1285),
          t1291,
        ),
        t1292,
      ),
      t1293,
    ),
    @tactics.all_tac,
  ])
  let t1284 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t1283 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1282 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t1281 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]),
  )
  let t1313 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.thenl(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @simp.gen_rewrite_tac(
                                        fn(
                                          x1280 : (@kernel.Term) -> @kernel.Thm raise,
                                        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                          ((
                                            x1275 : (@kernel.Term) -> @kernel.Thm raise,
                                          ) => {
                                            @lib.funpow(
                                              4,
                                              fn(
                                                x1272 : (@kernel.Term) -> @kernel.Thm raise,
                                              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                                let s1273 = @equal.binder_conv(
                                                  x1272,
                                                )
                                                fn(
                                                  x1274 : @kernel.Term,
                                                ) -> @kernel.Thm raise {
                                                  s1273(x1274)
                                                }
                                              },
                                              x1275,
                                            )
                                          })(
                                            ((
                                              x1279 : (@kernel.Term) -> @kernel.Thm raise,
                                            ) => {
                                              @lib.funpow(
                                                2,
                                                fn(
                                                  x1276 : (@kernel.Term) -> @kernel.Thm raise,
                                                ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                                  let s1277 = @equal.land_conv(
                                                    x1276,
                                                  )
                                                  fn(
                                                    x1278 : @kernel.Term,
                                                  ) -> @kernel.Thm raise {
                                                    s1277(x1278)
                                                  }
                                                },
                                                x1279,
                                              )
                                            })(x1280),
                                          )
                                        },
                                        @list.List([thm_store.get("HAS_SIZE")]),
                                      ),
                                      t1281,
                                    ),
                                    t1282,
                                  ),
                                  t1283,
                                ),
                                t1284,
                              ),
                              @tactics.conj_tac,
                            ),
                            t1294,
                          ),
                          t1296,
                        ),
                        @tactics.strip_tac,
                      ),
                      t1299,
                    ),
                    t1300,
                  ),
                  t1305,
                ),
                t1306,
              ),
              t1307,
            ),
            t1308,
          ),
          t1309,
        ),
        t1310,
      ),
      t1311,
    ),
    t1312,
  )
  thm_store.set("HAS_SIZE_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A, B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && (∀ x : A, IN(x, s) → HAS_SIZE(t(x), n)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && !(x == y) → DISJOINT(t(x), t(y))) → HAS_SIZE(UNIONS({t((x : A)) | IN(x, s)}), m * n)"),
      t1313,
    ),
  )
}

///|
/// FINITE_HAS_SIZE
fn step_337() -> Unit raise {
  let t1314 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE")]))
  thm_store.set("FINITE_HAS_SIZE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) == HAS_SIZE(s, CARD(s))"),
      t1314,
    ),
  )
}

///|
/// HAS_SIZE_CLAUSES
fn step_338() -> Unit raise {
  let lemma = set_rule(
    @term_syntax.parse_term("IN((a : _), (s : (_) -> Bool)) → s == INSERT(a, DELETE(s, a))"),
  )
  let t1317 = @simp.simp_tac(
    @list.List([
      @theorems.thm("LEFT_IMP_EXISTS_THM"),
      thm_store.get("HAS_SIZE"),
      thm_store.get("CARD_CLAUSES"),
      thm_store.get("FINITE_INSERT"),
    ]),
  )
  let t1316 = @meson.meson_tac(@list.List([lemma, thm_store.get("IN_DELETE")]))
  let t1318 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([thm_store.get("HAS_SIZE_SUC"), @equal.gsym(thm_store.get("MEMBER_NOT_EMPTY"))]),
      ),
      t1316,
    ),
    t1317,
  ])
  let t1315 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1319 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE_0")])), t1315),
      @tactics.eq_tac,
    ),
    t1318,
  )
  thm_store.set("HAS_SIZE_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("HAS_SIZE((s : (A) -> Bool), 0) == (s == {}) && HAS_SIZE(s, SUC((n : Num))) == (∃ a : A, ∃ t : (A) -> Bool, HAS_SIZE(t, n) && !IN(a, t) && s == INSERT(a, t))"),
      t1319,
    ),
  )
}

///|
/// HAS_SIZE_CONV
fn step_339() -> Unit raise {
  let t1320 = set_tac(@list.List([]))
  let pth = @tactics.prove(
    @term_syntax.parse_term("(!IN((a : A), {}) && (P : Bool)) == P && (!IN(a, {(b : A)}) && P) == (!(a == b) && P) && (!IN(a, INSERT(b, (cs : (A) -> Bool))) && P) == (!(a == b) && !IN(a, cs) && P)"),
    t1320,
  )
  let t1321 = @meson.meson_tac(@list.List([]))
  let t1322 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE_CLAUSES")])),
    t1321,
  )
  let qth = @tactics.prove(
    @term_syntax.parse_term("(∃ s : (A) -> Bool, HAS_SIZE(s, 0) && (P : ((A) -> Bool) -> Bool)(s)) == P({}) && (∃ s : (A) -> Bool, HAS_SIZE(s, SUC((n : Num))) && P(s)) == (∃ a : A, ∃ s : (A) -> Bool, HAS_SIZE(s, n) && !IN(a, s) && P(INSERT(a, s)))"),
    t1322,
  )
  let qconv_0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1323 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1323
    },
    @list.List([@bool.conjunct1(qth)]),
  )
  let qconv_1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1324 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1324
    },
    @list.List([@bool.conjunct2(qth)]),
  )
  let rconv_0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1325 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1325
    },
    @list.List([@bool.conjunct1(pth)]),
  )
  let rconv_1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(
    fn(
      x1326 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1326
    },
    @list.List([@bool.conjunct2(pth)]),
  )
  fn exists_has_size_and_conv(x1327 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x1327
    let t1328 = @equal.binder_conv(exists_has_size_and_conv)
    @equal.orelsec(
      qconv_0,
      @equal.thenc(
        @equal.thenc(
          @equal.binder_conv(
            @equal.land_conv(@equal.rand_conv(@calc_num.num_conv)),
          ),
          qconv_1,
        ),
        t1328,
      ),
    )(tm)
  }
  fn not_in_insert_conv(x1329 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x1329
    let t1330 = @equal.thenc(rconv_1, @equal.rand_conv(not_in_insert_conv))
    @equal.orelsec(
      @equal.orelsec(@equal.thenc(rconv_0, not_in_insert_conv), t1330),
      @equal.all_conv,
    )(tm_1)
  }
  let t1334 = @equal.binder_conv(exists_has_size_and_conv)
  let t1333 = @simp.gen_rewrite_conv(
    fn(
      x1332 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1332
    },
    @list.List([@bool.conjunct2(thm_store.get("HAS_SIZE_CLAUSES"))]),
  )
  let t1335 = @equal.thenc(
    @equal.thenc(@equal.rand_conv(@calc_num.num_conv), t1333),
    t1334,
  )
  let has_size_conv_1 : (@kernel.Term) -> @kernel.Thm raise = @equal.orelsec(
    @simp.gen_rewrite_conv(
      fn(
        x1331 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        x1331
      },
      @list.List([@bool.conjunct1(thm_store.get("HAS_SIZE_CLAUSES"))]),
    ),
    t1335,
  )
  has_size_conv_c.set(fn(x1336 : @kernel.Term) -> @kernel.Thm raise {
    let tm_2 = x1336
    let th = has_size_conv_1(tm_2)
    let tm_p = @kernel.rand(@kernel.concl(th))
    let (evs, _) = @basics.strip_exists(tm_p)
    if evs == @list.List([]) {
      th
    } else {
      let th_p = @lib.funpow(
        evs.length(),
        fn(
          x1337 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1338 = @equal.binder_conv(x1337)
          fn(x1339 : @kernel.Term) -> @kernel.Thm raise { s1338(x1339) }
        },
        not_in_insert_conv,
      )(tm_p)
      @kernel.trans(th, th_p)
    }
  })
}

///|
let has_size_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new(
  "HAS_SIZE_CONV",
)

///|
/// `HAS_SIZE_CONV`
pub fn has_size_conv(x : @kernel.Term) -> @kernel.Thm raise {
  has_size_conv_c.get()(x)
}

///|
/// CARD_SUBSET_EQ
fn step_340() -> Unit raise {
  let t1374 = set_tac(@list.List([]))
  let t1375 = @tactics.then_tac(
    @tactics.undisch_tac(@term_syntax.parse_term("SUBSET((a : (A) -> Bool), (b : (A) -> Bool))")),
    t1374,
  )
  let t1373 = @simp.asm_rewrite_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t1376 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("HAS_SIZE_0"))])),
      t1373,
    ),
    t1375,
  ])
  let t1372 = @tactics.subgoal_then(
    @term_syntax.parse_term("DIFF((b : (A) -> Bool), (a : (A) -> Bool)) == {}"),
    (x1369 : @kernel.Thm) => @tactics.mp_tac(x1369),
  )
  let t1368 = @simp.rewrite_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) == a + (b : Num)) == (b == 0)"))]),
  )
  let t1367 = @simp.asm_rewrite_tac(@list.List([]))
  let t1365 = set_tac(@list.List([]))
  let t1366 = @list.List([
    @tactics.then_tac(
      @tactics.undisch_tac(@term_syntax.parse_term("SUBSET((a : (A) -> Bool), (b : (A) -> Bool))")),
      t1365,
    ),
    @tactics.all_tac,
  ])
  let t1364 = @tactics.subgoal_then(
    @term_syntax.parse_term("UNION((a : (A) -> Bool), DIFF((b : (A) -> Bool), a)) == b"),
    (x1361 : @kernel.Thm) => @tactics.assume_tac(x1361),
  )
  let t1360 = @simp.asm_rewrite_tac(@list.List([]))
  let t1359 = @list.List([set_tac(@list.List([])), @tactics.all_tac])
  let t1358 = @tactics.subgoal_then(
    @term_syntax.parse_term("INTER((a : (A) -> Bool), DIFF((b : (A) -> Bool), a)) == {}"),
    (x1355 : @kernel.Thm) => @tactics.assume_tac(x1355),
  )
  let t1353 = set_tac(@list.List([]))
  let t1352 = @simp.asm_rewrite_tac(@list.List([]))
  let t1351 = @tactics.exists_tac(@term_syntax.parse_term("(b : (A) -> Bool)"))
  let t1354 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FINITE_SUBSET")), t1351),
        t1352,
      ),
      t1353,
    ),
    @tactics.all_tac,
  ])
  let t1350 = @tactics.subgoal_then(
    @term_syntax.parse_term("FINITE(DIFF((b : (A) -> Bool), (a : (A) -> Bool)))"),
    (x1347 : @kernel.Thm) => @tactics.assume_tac(x1347),
  )
  let t1346 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("FINITE_SUBSET")])),
    @tactics.all_tac,
  ])
  let t1345 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE((a : (A) -> Bool))"), (x1342 : @kernel.Thm) => @tactics.assume_tac(x1342))
  let t1340 = @term_syntax.parse_term("DIFF((b : (A) -> Bool), (a : (A) -> Bool))")
  let t1341 = @tactics.mp_tac(
    @bool.specl(
      @list.List([@term_syntax.parse_term("(a : (A) -> Bool)"), t1340]),
      thm_store.get("CARD_UNION"),
    ),
  )
  let t1377 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.thenl(
                    @tactics.then_tac(
                      @tactics.thenl(
                        @tactics.then_tac(
                          @tactics.thenl(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.repeat_tac(@tactics.strip_tac),
                                t1341,
                              ),
                              t1345,
                            ),
                            t1346,
                          ),
                          t1350,
                        ),
                        t1354,
                      ),
                      t1358,
                    ),
                    t1359,
                  ),
                  t1360,
                ),
                t1364,
              ),
              t1366,
            ),
            t1367,
          ),
          t1368,
        ),
        @tactics.disch_tac,
      ),
      t1372,
    ),
    t1376,
  )
  thm_store.set("CARD_SUBSET_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, FINITE(b) && SUBSET(a, b) && CARD(a) == CARD(b) → a == b"),
      t1377,
    ),
  )
}

///|
/// CARD_SUBSET
fn step_341() -> Unit raise {
  let t1394 = set_tac(@list.List([]))
  let t1393 = set_tac(@list.List([]))
  let t1392 = @simp.asm_rewrite_tac(@list.List([]))
  let t1391 = @tactics.exists_tac(@term_syntax.parse_term("(b : (A) -> Bool)"))
  let t1395 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FINITE_SUBSET")), t1391),
      t1392,
    ),
    t1393,
  )
  let t1390 = @simp.asm_rewrite_tac(@list.List([]))
  let t1389 = @tactics.exists_tac(@term_syntax.parse_term("(b : (A) -> Bool)"))
  let t1396 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FINITE_SUBSET")), t1389),
      t1390,
    ),
    t1395,
    t1394,
  ])
  let t1388 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1397 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CARD_UNION")), t1388),
      t1396,
    ),
    @int.arith_tac,
  ])
  let t1387 = @tactics.subgoal_then(
    @term_syntax.parse_term("CARD(UNION((a : (A) -> Bool), DIFF((b : (A) -> Bool), a))) == CARD(a) + CARD(DIFF(b, a))"),
    (x1384 : @kernel.Thm) => @tactics.subst1_tac(x1384),
  )
  let t1382 = set_tac(@list.List([]))
  let t1383 = @list.List([
    @tactics.then_tac(
      @tactics.undisch_tac(@term_syntax.parse_term("SUBSET((a : (A) -> Bool), (b : (A) -> Bool))")),
      t1382,
    ),
    @tactics.all_tac,
  ])
  let t1381 = @tactics.subgoal_then(
    @term_syntax.parse_term("(b : (A) -> Bool) == UNION((a : (A) -> Bool), DIFF(b, a))"),
    (x1378 : @kernel.Thm) => @tactics.subst1_tac(x1378),
  )
  let t1398 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1381),
        t1383,
      ),
      t1387,
    ),
    t1397,
  )
  thm_store.set("CARD_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, SUBSET(a, b) && FINITE(b) → CARD(a) <= CARD(b)"),
      t1398,
    ),
  )
}

///|
/// CARD_SUBSET_LE
fn step_342() -> Unit raise {
  let t1399 = @meson.meson_tac(
    @list.List([thm_store.get("CARD_SUBSET"), thm_store.get("CARD_SUBSET_EQ"), @arith.thm("LE_ANTISYM")]),
  )
  thm_store.set("CARD_SUBSET_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, FINITE(b) && SUBSET(a, b) && CARD(b) <= CARD(a) → a == b"),
      t1399,
    ),
  )
}

///|
/// SUBSET_CARD_EQ
fn step_343() -> Unit raise {
  let t1400 = @meson.meson_tac(
    @list.List([thm_store.get("CARD_SUBSET_EQ"), @arith.thm("LE_ANTISYM"), thm_store.get("CARD_SUBSET")]),
  )
  thm_store.set("SUBSET_CARD_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(t) && SUBSET(s, t) → (CARD(s) == CARD(t)) == (s == t)"),
      t1400,
    ),
  )
}

///|
/// FINITE_CARD_LE_SUBSET
fn step_344() -> Unit raise {
  let t1401 = @meson.meson_tac(
    @list.List([thm_store.get("FINITE_SUBSET"), thm_store.get("CARD_SUBSET"), @arith.thm("LE_TRANS")]),
  )
  thm_store.set("FINITE_CARD_LE_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ n : Num, SUBSET(s, t) && FINITE(t) && CARD(t) <= n → FINITE(s) && CARD(s) <= n"),
      t1401,
    ),
  )
}

///|
/// CARD_PSUBSET
fn step_345() -> Unit raise {
  let t1415 = @meson.asm_meson_tac(
    @list.List([thm_store.get("CARD_EQ_0"), thm_store.get("MEMBER_NOT_EMPTY")]),
  )
  let t1414 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("CARD_DELETE"),
      @int.arith_rule(@term_syntax.parse_term("((n : Num) - 1 < n) == !(n == 0)")),
    ]),
  )
  let t1413 = @simp.asm_simp_tac(@list.List([thm_store.get("CARD_SUBSET"), thm_store.get("FINITE_DELETE")]))
  let t1412 = @tactics.exists_tac(@term_syntax.parse_term("CARD(DELETE((b : (A) -> Bool), (x : A)))"))
  let t1411 = @tactics.match_mp_tac(@arith.thm("LET_TRANS"))
  let t1410 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(x : A)"))(@tactics.strip_assume_tac),
  )
  let t1409 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x1403 : @kernel.Thm) => @tactics.mp_tac(x1403),
      (x1406 : @kernel.Thm) => @tactics.assume_tac(x1406),
    ),
  )
  let t1402 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("PSUBSET((a : (_) -> Bool), (b : (_) -> Bool)) == (∃ x : _, IN(x, b) && !IN(x, a) && SUBSET(a, DELETE(b, x)))"),
      ),
    ]),
  )
  let t1416 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1402),
                t1409,
              ),
              t1410,
            ),
            t1411,
          ),
          t1412,
        ),
        t1413,
      ),
      t1414,
    ),
    t1415,
  )
  thm_store.set("CARD_PSUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, PSUBSET(a, b) && FINITE(b) → CARD(a) < CARD(b)"),
      t1416,
    ),
  )
}

///|
/// CARD_PSUBSET_IMP
fn step_346() -> Unit raise {
  let t1417 = @meson.meson_tac(@list.List([]))
  let t1418 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("PSUBSET")])),
    t1417,
  )
  thm_store.set("CARD_PSUBSET_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, SUBSET(a, b) && !(CARD(a) == CARD(b)) → PSUBSET(a, b)"),
      t1418,
    ),
  )
}

///|
/// CARD_PSUBSET_EQ
fn step_347() -> Unit raise {
  let t1419 = @meson.meson_tac(
    @list.List([thm_store.get("CARD_PSUBSET_IMP"), thm_store.get("CARD_PSUBSET"), @arith.thm("LT_REFL")]),
  )
  thm_store.set("CARD_PSUBSET_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, FINITE(b) && SUBSET(a, b) → PSUBSET(a, b) == (CARD(a) < CARD(b))"),
      t1419,
    ),
  )
}

///|
/// CARD_UNION_LE
fn step_348() -> Unit raise {
  let t1427 = set_tac(@list.List([]))
  let t1426 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_DIFF")]))
  let t1425 = @tactics.match_mp_tac(thm_store.get("CARD_UNION"))
  let t1424 = @simp.once_rewrite_tac(
    @list.List([set_rule(@term_syntax.parse_term("UNION((s : (_) -> Bool), (t : (_) -> Bool)) == UNION(s, DIFF(t, s))"))]),
  )
  let t1423 = @tactics.match_mp_tac(@arith.thm("EQ_IMP_LE"))
  let t1422 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("LE_ADD_LCANCEL"),
      thm_store.get("CARD_SUBSET"),
      thm_store.get("SUBSET_DIFF"),
      thm_store.get("FINITE_DIFF"),
    ]),
  )
  let t1421 = @tactics.exists_tac(
    @term_syntax.parse_term("CARD((s : (A) -> Bool)) + CARD(DIFF((t : (A) -> Bool), s))"),
  )
  let t1420 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t1428 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.repeat_tac(@tactics.strip_tac),
                  t1420,
                ),
                t1421,
              ),
              t1422,
            ),
            t1423,
          ),
          t1424,
        ),
        t1425,
      ),
      t1426,
    ),
    t1427,
  )
  thm_store.set("CARD_UNION_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) && FINITE(t) → CARD(UNION(s, t)) <= CARD(s) + CARD(t)"),
      t1428,
    ),
  )
}

///|
/// FINITE_CARD_LE_UNION
fn step_349() -> Unit raise {
  let t1429 = @meson.meson_tac(
    @list.List([
      thm_store.get("FINITE_UNION"),
      thm_store.get("CARD_UNION_LE"),
      @arith.thm("LE_ADD2"),
      @arith.thm("LE_TRANS"),
    ]),
  )
  thm_store.set("FINITE_CARD_LE_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ m : Num, ∀ n : Num, (FINITE(s) && CARD(s) <= m) && FINITE(t) && CARD(t) <= n → FINITE(UNION(s, t)) && CARD(UNION(s, t)) <= m + n"),
      t1429,
    ),
  )
}

///|
/// CARD_UNIONS_LE
fn step_350() -> Unit raise {
  let t1461 = @simp.asm_simp_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t1462 = @tactics.then_tac(
    @tactics.match_mp_tac(
      @int.arith_rule(
        @term_syntax.parse_term("(a : Num) <= (n : Num) && (b : Num) <= (x : Num) * n → a + b <= SUC(x) * n"),
      ),
    ),
    t1461,
  )
  let t1460 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("FINITE_FINITE_UNIONS"),
      thm_store.get("FINITE_IMAGE"),
      thm_store.get("FORALL_IN_IMAGE"),
      thm_store.get("IN_INSERT"),
    ]),
  )
  let t1459 = @simp.rewrite_tac(
    @list.List([set_rule(@term_syntax.parse_term("{(t : (_) -> _)((x : _)) | IN(x, (s : (_) -> Bool))} == IMAGE(t, s)"))]),
  )
  let t1458 = @simp.asm_simp_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t1463 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CARD_UNION_LE")), t1458),
        t1459,
      ),
      t1460,
    ),
    t1462,
  ])
  let t1457 = @tactics.exists_tac(
    @term_syntax.parse_term("CARD((t : (A, B) -> Bool)((x : A))) + CARD(UNIONS({t((y : A)) | IN(y, (s : (A) -> Bool))}))"),
  )
  let t1456 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t1455 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("UNIONS({(t : (_, _) -> Bool)((x : _)) | IN(x, INSERT((a : _), (s : (_) -> Bool)))}) == UNION(t(a), UNIONS({t((x : _)) | IN(x, s)}))"),
      ),
    ]),
  )
  let t1454 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      fn(
        x1450 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.subst_all_tac)(@equal.sym(x1450))
      },
      (x1451 : @kernel.Thm) => @tactics.assume_tac(x1451),
    ),
  )
  let t1446 = @simp.asm_simp_tac(@list.List([thm_store.get("CARD_CLAUSES"), thm_store.get("FINITE_RULES")]))
  let t1445 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1444 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1443 = @simp.rewrite_tac(
    @list.List([
      set_rule(@term_syntax.parse_term("UNIONS({(t : (_, _) -> Bool)((x : _)) | IN(x, {})}) == {}")),
      thm_store.get("CARD_CLAUSES"),
      @arith.thm("LE_0"),
    ]),
  )
  let t1442 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t1441 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1440 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t1439 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]),
  )
  let t1464 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @simp.gen_rewrite_tac(
                                    fn(
                                      x1438 : (@kernel.Term) -> @kernel.Thm raise,
                                    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                      ((
                                        x1433 : (@kernel.Term) -> @kernel.Thm raise,
                                      ) => {
                                        @lib.funpow(
                                          4,
                                          fn(
                                            x1430 : (@kernel.Term) -> @kernel.Thm raise,
                                          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                            let s1431 = @equal.binder_conv(
                                              x1430,
                                            )
                                            fn(
                                              x1432 : @kernel.Term,
                                            ) -> @kernel.Thm raise {
                                              s1431(x1432)
                                            }
                                          },
                                          x1433,
                                        )
                                      })(
                                        ((
                                          x1437 : (@kernel.Term) -> @kernel.Thm raise,
                                        ) => {
                                          @lib.funpow(
                                            2,
                                            fn(
                                              x1434 : (@kernel.Term) -> @kernel.Thm raise,
                                            ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                              let s1435 = @equal.land_conv(
                                                x1434,
                                              )
                                              fn(
                                                x1436 : @kernel.Term,
                                              ) -> @kernel.Thm raise {
                                                s1435(x1436)
                                              }
                                            },
                                            x1437,
                                          )
                                        })(x1438),
                                      )
                                    },
                                    @list.List([thm_store.get("HAS_SIZE")]),
                                  ),
                                  t1439,
                                ),
                                t1440,
                              ),
                              t1441,
                            ),
                            t1442,
                          ),
                          @tactics.conj_tac,
                        ),
                        t1443,
                      ),
                      t1444,
                    ),
                    @tactics.strip_tac,
                  ),
                  t1445,
                ),
                t1446,
              ),
              t1454,
            ),
            t1455,
          ),
          t1456,
        ),
        t1457,
      ),
      @tactics.conj_tac,
    ),
    t1463,
  )
  thm_store.set("CARD_UNIONS_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A, B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && (∀ x : A, IN(x, s) → FINITE(t(x)) && CARD(t(x)) <= n) → CARD(UNIONS({t((x : A)) | IN(x, s)})) <= m * n"),
      t1464,
    ),
  )
}

///|
/// CARD_UNION_GEN
fn step_351() -> Unit raise {
  let t1471 = set_tac(@list.List([]))
  let t1470 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_DIFF")]))
  let t1469 = @tactics.match_mp_tac(thm_store.get("CARD_UNION"))
  let t1468 = @simp.rewrite_tac(
    @list.List([set_rule(@term_syntax.parse_term("DIFF((t : (_) -> Bool), INTER((s : (_) -> Bool), t)) == DIFF(t, s)"))]),
  )
  let t1466 = @equal.gsym(thm_store.get("CARD_DIFF"))
  let t1467 = @simp.asm_simp_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("(x : Num) <= (y : Num) → (a : Num) + y - x == a + (y - x)"),
      ),
      thm_store.get("CARD_SUBSET"),
      thm_store.get("INTER_SUBSET"),
      t1466,
    ]),
  )
  let t1465 = @simp.once_rewrite_tac(
    @list.List([set_rule(@term_syntax.parse_term("UNION((s : (_) -> Bool), (t : (_) -> Bool)) == UNION(s, DIFF(t, s))"))]),
  )
  let t1472 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1465),
            t1467,
          ),
          t1468,
        ),
        t1469,
      ),
      t1470,
    ),
    t1471,
  )
  thm_store.set("CARD_UNION_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) && FINITE(t) → CARD(UNION(s, t)) == CARD(s) + CARD(t) - CARD(INTER(s, t))"),
      t1472,
    ),
  )
}

///|
/// CARD_UNION_OVERLAP_EQ
fn step_352() -> Unit raise {
  let t1476 = set_tac(@list.List([]))
  let t1475 = @simp.asm_simp_tac(
    @list.List([@arith.thm("ADD_EQ_0"), thm_store.get("CARD_EQ_0"), thm_store.get("FINITE_INTER")]),
  )
  let t1474 = @simp.rewrite_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("((a : Num) - (b : Num) == a) == (b == 0 || a == 0)")),
    ]),
  )
  let t1473 = @simp.asm_simp_tac(@list.List([thm_store.get("CARD_UNION_GEN")]))
  let t1477 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.repeat_tac(@tactics.gen_tac),
            @tactics.strip_tac,
          ),
          t1473,
        ),
        t1474,
      ),
      t1475,
    ),
    t1476,
  )
  thm_store.set("CARD_UNION_OVERLAP_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) && FINITE(t) → (CARD(UNION(s, t)) == CARD(s) + CARD(t)) == (INTER(s, t) == {})"),
      t1477,
    ),
  )
}

///|
/// CARD_UNION_OVERLAP
fn step_353() -> Unit raise {
  let t1478 = @tactics.then_tac(
    @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("CARD_UNION_OVERLAP_EQ"))])),
    @int.arith_tac,
  )
  thm_store.set("CARD_UNION_OVERLAP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, FINITE(s) && FINITE(t) && CARD(UNION(s, t)) < CARD(s) + CARD(t) → !(INTER(s, t) == {})"),
      t1478,
    ),
  )
}

///|
/// CARD_IMAGE_INJ
fn step_354() -> Unit raise {
  let t1483 = @meson.asm_meson_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t1482 = @simp.asm_simp_tac(
    @list.List([thm_store.get("CARD_CLAUSES"), thm_store.get("FINITE_IMAGE"), thm_store.get("IN_IMAGE")]),
  )
  let t1481 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1480 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_IN_EMPTY"), thm_store.get("IMAGE_CLAUSES")]))
  let t1479 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t1484 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.gen_tac,
                @simp.rewrite_tac(
                  @list.List([
                    @class.taut(
                      @term_syntax.parse_term("((a : Bool) && (b : Bool) → (c : Bool)) == (b → a → c)"),
                    ),
                  ]),
                ),
              ),
              t1479,
            ),
            t1480,
          ),
          t1481,
        ),
        t1482,
      ),
      @class.cond_cases_tac,
    ),
    t1483,
  )
  thm_store.set("CARD_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) && FINITE(s) → CARD(IMAGE(f, s)) == CARD(s)"),
      t1484,
    ),
  )
}

///|
/// HAS_SIZE_IMAGE_INJ
fn step_355() -> Unit raise {
  let t1485 = @meson.meson_tac(@list.List([thm_store.get("CARD_IMAGE_INJ")]))
  let t1486 = @tactics.then_tac(
    @simp.simp_tac(@list.List([thm_store.get("HAS_SIZE"), thm_store.get("FINITE_IMAGE")])),
    t1485,
  )
  thm_store.set("HAS_SIZE_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ n : Num, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) && HAS_SIZE(s, n) → HAS_SIZE(IMAGE(f, s), n)"),
      t1486,
    ),
  )
}

///|
/// CARD_IMAGE_LE
fn step_356() -> Unit raise {
  let t1493 = @tactics.disch_then(fn(
    x1492 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(@bool.conjunct1(x1492))
  })
  let t1488 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1487 = @simp.simp_tac(
    @list.List([
      thm_store.get("IMAGE_CLAUSES"),
      thm_store.get("CARD_CLAUSES"),
      thm_store.get("FINITE_IMAGE"),
      @arith.thm("LE_REFL"),
    ]),
  )
  let t1494 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.gen_tac,
              @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG")),
            ),
            t1487,
          ),
          t1488,
        ),
        @class.cond_cases_tac,
      ),
      t1493,
    ),
    @int.arith_tac,
  )
  thm_store.set("CARD_IMAGE_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, FINITE(s) → CARD(IMAGE(f, s)) <= CARD(s)"),
      t1494,
    ),
  )
}

///|
/// FINITE_CARD_LE_IMAGE
fn step_357() -> Unit raise {
  let t1495 = @meson.meson_tac(
    @list.List([thm_store.get("CARD_IMAGE_LE"), @arith.thm("LE_TRANS"), thm_store.get("FINITE_IMAGE")]),
  )
  thm_store.set("FINITE_CARD_LE_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ n : Num, FINITE(s) && CARD(s) <= n → FINITE(IMAGE(f, s)) && CARD(IMAGE(f, s)) <= n"),
      t1495,
    ),
  )
}

///|
/// CARD_IMAGE_INJ_EQ
fn step_358() -> Unit raise {
  let t1501 = @meson.asm_meson_tac(@list.List([]))
  let t1502 = @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CARD_IMAGE_INJ")), t1501)
  let t1500 = @meson.asm_meson_tac(@list.List([]))
  let t1503 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE")])),
      t1500,
    ),
    t1502,
  ])
  let t1499 = @tactics.subgoal_then(
    @term_syntax.parse_term("(t : (B) -> Bool) == IMAGE((f : (A) -> B), (s : (A) -> Bool))"),
    (x1496 : @kernel.Thm) => @tactics.subst1_tac(x1496),
  )
  let t1504 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1499),
    t1503,
  )
  thm_store.set("CARD_IMAGE_INJ_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ y : B, IN(y, t) → existsunique((x : A) => IN(x, s) && f(x) == y)) → CARD(t) == CARD(s)"),
      t1504,
    ),
  )
}

///|
/// CARD_SUBSET_IMAGE
fn step_359() -> Unit raise {
  let t1505 = @meson.meson_tac(
    @list.List([
      @arith.thm("LE_TRANS"),
      thm_store.get("FINITE_IMAGE"),
      thm_store.get("CARD_IMAGE_LE"),
      thm_store.get("CARD_SUBSET"),
    ]),
  )
  thm_store.set("CARD_SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (B) -> Bool, ∀ t : (A) -> Bool, FINITE(t) && SUBSET(s, IMAGE(f, t)) → CARD(s) <= CARD(t)"),
      t1505,
    ),
  )
}

///|
/// HAS_SIZE_IMAGE_INJ_EQ
fn step_360() -> Unit raise {
  let t1511 = @simp.asm_rewrite_tac(@list.List([]))
  let t1508 = @tactics.match_mp_tac(thm_store.get("CARD_IMAGE_INJ"))
  let t1509 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.disch_tac, @tactics.ap_thm_tac),
      @tactics.ap_term_tac,
    ),
    t1508,
  )
  let t1510 = @list.List([@tactics.match_mp_tac(thm_store.get("FINITE_IMAGE_INJ_EQ")), t1509])
  let t1507 = @tactics.match_mp_tac(
    @class.taut(
      @term_syntax.parse_term("(a' : Bool) == (a : Bool) && (a → (b' : Bool) == (b : Bool)) → (a' && b') == (a && b)"),
    ),
  )
  let t1506 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t1512 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1506),
          t1507,
        ),
        @tactics.conj_tac,
      ),
      t1510,
    ),
    t1511,
  )
  thm_store.set("HAS_SIZE_IMAGE_INJ_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ n : Num, (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) → HAS_SIZE(IMAGE(f, s), n) == HAS_SIZE(s, n)"),
      t1512,
    ),
  )
}

///|
/// CARD_IMAGE_EQ_INJ
fn step_361() -> Unit raise {
  let t1529 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1528 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("CARD_DELETE"),
      thm_store.get("CARD_EQ_0"),
      @int.arith_rule(@term_syntax.parse_term("((n : Num) - 1 < n) == !(n == 0)")),
    ]),
  )
  let t1527 = @simp.asm_simp_tac(@list.List([thm_store.get("CARD_IMAGE_LE"), thm_store.get("FINITE_DELETE")]))
  let t1526 = @tactics.exists_tac(@term_syntax.parse_term("CARD(DELETE((s : (A) -> Bool), (y : A)))"))
  let t1525 = @tactics.match_mp_tac(
    @int.arith_rule(@term_syntax.parse_term("∀ n : Num, (m : Num) <= n && n < (p : Num) → !(m == p)")),
  )
  let t1523 = @simp.rewrite_tac(@list.List([]))
  let t1524 = @list.List([@tactics.asm_tac(set_tac)(@list.List([])), t1523])
  let t1522 = @tactics.subgoal_then(
    @term_syntax.parse_term("IMAGE((f : (A) -> B), (s : (A) -> Bool)) == IMAGE(f, DELETE(s, (y : A)))"),
    (x1519 : @kernel.Thm) => @tactics.subst1_tac(x1519),
  )
  let t1518 = @tactics.undisch_tac(
    @term_syntax.parse_term("CARD(IMAGE((f : (A) -> B), (s : (A) -> Bool))) == CARD(s)"),
  )
  let t1517 = @simp.asm_rewrite_tac(@list.List([]))
  let t1516 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (y : A)"))
  let t1514 = @term_syntax.parse_term("(y : A)")
  let t1515 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(x : A)"), t1514]),
  )
  let t1513 = @list.List([
    @tactics.disch_tac,
    @meson.asm_meson_tac(@list.List([thm_store.get("CARD_IMAGE_INJ")])),
  ])
  let t1530 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.thenl(
                            @tactics.then_tac(
                              @tactics.repeat_tac(@tactics.strip_tac),
                              @tactics.eq_tac,
                            ),
                            t1513,
                          ),
                          t1515,
                        ),
                        @tactics.strip_tac,
                      ),
                      t1516,
                    ),
                    t1517,
                  ),
                  t1518,
                ),
                t1522,
              ),
              t1524,
            ),
            t1525,
          ),
          t1526,
        ),
        t1527,
      ),
      t1528,
    ),
    t1529,
  )
  thm_store.set("CARD_IMAGE_EQ_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, FINITE(s) → (CARD(IMAGE(f, s)) == CARD(s)) == (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)"),
      t1530,
    ),
  )
}

///|
/// EXISTS_SMALL_SUBSET_IMAGE_INJ
fn step_362() -> Unit raise {
  let t1535 = @meson.meson_tac(
    @list.List([thm_store.get("CARD_IMAGE_INJ"), thm_store.get("FINITE_IMAGE_INJ_EQ")]),
  )
  let t1534 = @tactics.match_mp_tac(
    @class.taut(
      @term_syntax.parse_term("((p : Bool) → (q : Bool) == (s : Bool)) && (p && s → (r : Bool) == (t : Bool)) → ((p && q) && r) == ((p && s) && t)"),
    ),
  )
  let t1533 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t1532 = @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_SUBSET_IMAGE_INJ")]))
  let t1531 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1536 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @simp.once_rewrite_tac(
                  @list.List([
                    @class.taut(
                      @term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool) && (s : Bool)) == (r && s && p && q)"),
                    ),
                  ]),
                ),
                t1531,
              ),
              t1532,
            ),
            t1533,
          ),
          @tactics.ap_term_tac,
        ),
        @tactics.abs_tac,
      ),
      t1534,
    ),
    t1535,
  )
  thm_store.set("EXISTS_SMALL_SUBSET_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ n : Num, (∃ t : (B) -> Bool, FINITE(t) && CARD(t) < n && SUBSET(t, IMAGE(f, s)) && P(t)) == (∃ t : (A) -> Bool, FINITE(t) && CARD(t) < n && SUBSET(t, s) && (∀ x : A, ∀ y : A, IN(x, t) && IN(y, t) → (f(x) == f(y)) == (x == y)) && P(IMAGE(f, t)))"),
      t1536,
    ),
  )
}

///|
/// FORALL_SMALL_SUBSET_IMAGE_INJ
fn step_363() -> Unit raise {
  let t1538 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_IMP"),
      thm_store.get("EXISTS_SMALL_SUBSET_IMAGE_INJ"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
    ]),
  )
  let t1537 = @simp.once_rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([]),
        @term_syntax.parse_term("(∀ t : _, (p : (_) -> Bool)(t)) == !(∃ t : _, !p(t))"),
      ),
    ]),
  )
  let t1539 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1537),
    t1538,
  )
  thm_store.set("FORALL_SMALL_SUBSET_IMAGE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ n : Num, (∀ t : (B) -> Bool, FINITE(t) && CARD(t) < n && SUBSET(t, IMAGE(f, s)) → P(t)) == (∀ t : (A) -> Bool, FINITE(t) && CARD(t) < n && SUBSET(t, s) && (∀ x : A, ∀ y : A, IN(x, t) && IN(y, t) → (f(x) == f(y)) == (x == y)) → P(IMAGE(f, t)))"),
      t1539,
    ),
  )
}

///|
/// EXISTS_SMALL_SUBSET_IMAGE
fn step_364() -> Unit raise {
  let t1541 = @meson.meson_tac(
    @list.List([
      thm_store.get("FINITE_IMAGE"),
      thm_store.get("CARD_IMAGE_LE"),
      @arith.thm("LET_TRANS"),
      thm_store.get("IMAGE_SUBSET"),
    ]),
  )
  let t1540 = @meson.meson_tac(@list.List([]))
  let t1542 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_SMALL_SUBSET_IMAGE_INJ")])),
      t1540,
    ),
    t1541,
  ])
  let t1543 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
    t1542,
  )
  thm_store.set("EXISTS_SMALL_SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ n : Num, (∃ t : (B) -> Bool, FINITE(t) && CARD(t) < n && SUBSET(t, IMAGE(f, s)) && P(t)) == (∃ t : (A) -> Bool, FINITE(t) && CARD(t) < n && SUBSET(t, s) && P(IMAGE(f, t)))"),
      t1543,
    ),
  )
}

///|
/// FORALL_SMALL_SUBSET_IMAGE
fn step_365() -> Unit raise {
  let t1545 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_IMP"),
      thm_store.get("EXISTS_SMALL_SUBSET_IMAGE"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
    ]),
  )
  let t1544 = @simp.once_rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([]),
        @term_syntax.parse_term("(∀ t : _, (p : (_) -> Bool)(t)) == !(∃ t : _, !p(t))"),
      ),
    ]),
  )
  let t1546 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1544),
    t1545,
  )
  thm_store.set("FORALL_SMALL_SUBSET_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ n : Num, (∀ t : (B) -> Bool, FINITE(t) && CARD(t) < n && SUBSET(t, IMAGE(f, s)) → P(t)) == (∀ t : (A) -> Bool, FINITE(t) && CARD(t) < n && SUBSET(t, s) → P(IMAGE(f, t)))"),
      t1546,
    ),
  )
}

///|
/// CARD_IMAGE_LE2
fn step_366() -> Unit raise {
  let t1557 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1556 = @tactics.match_mp_tac(@arith.thm("EQ_IMP_LE"))
  let t1555 = @simp.asm_simp_tac(
    @list.List([thm_store.get("IMAGE_o"), thm_store.get("CARD_IMAGE_LE"), thm_store.get("FINITE_IMAGE")]),
  )
  let t1553 = @term_syntax.parse_term("CARD(IMAGE(o((h : (C) -> B), (g : (A) -> C)), (s : (A) -> Bool)))")
  let t1554 = @tactics.trans_tac(@arith.thm("LE_TRANS"))(t1553)
  let t1550 = @simp.gen_rewrite_rule(
    fn(
      x1549 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1549
    },
    @list.List([thm_store.get("FUNCTION_FACTORS_LEFT_GEN")]),
  )
  let t1547 = @term_syntax.parse_term("(h : (C) -> B)")
  let t1552 = @tactics.first_x_assum(fn(
    x1551 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    ((x1548 : @kernel.Thm) => @tactics.x_choose_tac(t1547, x1548))(t1550(x1551))
  })
  let t1558 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1552),
            t1554,
          ),
          t1555,
        ),
        t1556,
      ),
      @tactics.ap_term_tac,
    ),
    t1557,
  )
  thm_store.set("CARD_IMAGE_LE2",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (A) -> C, ∀ s : (A) -> Bool, FINITE(s) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && g(x) == g(y) → f(x) == f(y)) → CARD(IMAGE(f, s)) <= CARD(IMAGE(g, s))"),
      t1558,
    ),
  )
}

///|
/// CARD_IMAGE_LT2
fn step_367() -> Unit raise {
  let t1571 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1570 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("LT_LE"),
      thm_store.get("CARD_IMAGE_LE"),
      thm_store.get("FINITE_IMAGE"),
      thm_store.get("CARD_IMAGE_EQ_INJ"),
    ]),
  )
  let t1569 = @list.List([
    @tactics.asm_tac(set_tac)(@list.List([])),
    @tactics.all_tac,
  ])
  let t1568 = @tactics.subgoal_then(
    @term_syntax.parse_term("IMAGE((f : (A) -> B), (s : (A) -> Bool)) == IMAGE((h : (C) -> B), IMAGE((g : (A) -> C), s))"),
    (x1565 : @kernel.Thm) => @tactics.subst1_tac(x1565),
  )
  let t1562 = @simp.gen_rewrite_rule(
    fn(
      x1561 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1561
    },
    @list.List([thm_store.get("FUNCTION_FACTORS_LEFT_GEN")]),
  )
  let t1559 = @term_syntax.parse_term("(h : (C) -> B)")
  let t1564 = @tactics.first_x_assum(fn(
    x1563 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    ((x1560 : @kernel.Thm) => @tactics.x_choose_tac(t1559, x1560))(t1562(x1563))
  })
  let t1572 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1564),
          t1568,
        ),
        t1569,
      ),
      t1570,
    ),
    t1571,
  )
  thm_store.set("CARD_IMAGE_LT2",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (A) -> C, ∀ s : (A) -> Bool, FINITE(s) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && g(x) == g(y) → f(x) == f(y)) && !(∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → g(x) == g(y)) → CARD(IMAGE(f, s)) < CARD(IMAGE(g, s))"),
      t1572,
    ),
  )
}

///|
/// CHOOSE_SUBSET_STRONG
fn step_368() -> Unit raise {
  let t1593 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1592 = @simp.rewrite_tac(@list.List([@arith.thm("SUC_SUB1")]))
  let t1591 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("HAS_SIZE"),
      thm_store.get("CARD_DELETE"),
      thm_store.get("FINITE_INSERT"),
      thm_store.get("FINITE_DELETE"),
      thm_store.get("CARD_CLAUSES"),
    ]),
  )
  let t1590 = @tactics.rule_assum_tac(
    @simp.rewrite_rule(@list.List([thm_store.get("HAS_SIZE")])),
  )
  let t1589 = @tactics.repeat_tac(
    @tactics.thenl(
      @tactics.conj_tac,
      @list.List([@tactics.asm_tac(set_tac)(@list.List([])), @tactics.all_tac]),
    ),
  )
  let t1588 = @tactics.exists_tac(@term_syntax.parse_term("INSERT((a : A), (t : (A) -> Bool))"))
  let t1587 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(t : (A) -> Bool)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t1586 = @simp.asm_rewrite_tac(@list.List([]))
  let t1582 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1585 = @tactics.first_x_assum(fn(
    x1584 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1583 : @kernel.Thm) => @bool.spec(t1582, x1583))(x1584))
  })
  let t1578 = @simp.asm_simp_tac(
    @list.List([thm_store.get("CARD_CLAUSES"), thm_store.get("FINITE_INSERT"), @arith.thm("LE_SUC")]),
  )
  let t1576 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1577 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(a : A)"), t1576]),
  )
  let t1575 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("FINITE_EMPTY"),
      thm_store.get("CARD_CLAUSES"),
      @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= 0)")),
    ]),
  )
  let t1574 = @tactics.match_mp_tac(thm_store.get("SET_PROVE_CASES"))
  let t1573 = @list.List([
    @meson.meson_tac(@list.List([thm_store.get("EMPTY_SUBSET")])),
    @tactics.all_tac,
  ])
  let t1594 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.thenl(
                                      @tactics.then_tac(
                                        @nums.induct_tac,
                                        @simp.rewrite_tac(
                                          @list.List([
                                            thm_store.get("HAS_SIZE_0"),
                                            thm_store.get("HAS_SIZE_SUC"),
                                          ]),
                                        ),
                                      ),
                                      t1573,
                                    ),
                                    t1574,
                                  ),
                                  t1575,
                                ),
                                t1577,
                              ),
                              @tactics.disch_tac,
                            ),
                            t1578,
                          ),
                          @tactics.disch_tac,
                        ),
                        t1585,
                      ),
                      t1586,
                    ),
                    t1587,
                  ),
                  t1588,
                ),
                t1589,
              ),
              t1590,
            ),
            t1591,
          ),
          @tactics.gen_tac,
        ),
        @class.cond_cases_tac,
      ),
      t1592,
    ),
    t1593,
  )
  thm_store.set("CHOOSE_SUBSET_STRONG",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ s : (A) -> Bool, (FINITE(s) → n <= CARD(s)) → (∃ t : (A) -> Bool, SUBSET(t, s) && HAS_SIZE(t, n))"),
      t1594,
    ),
  )
}

///|
/// CHOOSE_SUBSET_EQ
fn step_369() -> Unit raise {
  let t1599 = @meson.asm_meson_tac(
    @list.List([thm_store.get("CARD_SUBSET"), thm_store.get("HAS_SIZE"), @arith.thm("LE_REFL")]),
  )
  let t1597 = @term_syntax.parse_term("CARD((t : (A) -> Bool))")
  let t1598 = @tactics.trans_tac(@arith.thm("LE_TRANS"))(t1597)
  let t1596 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(t : (A) -> Bool)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t1595 = @simp.rewrite_tac(@list.List([thm_store.get("CHOOSE_SUBSET_STRONG")]))
  let t1600 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.gen_tac),
              @tactics.eq_tac,
            ),
            t1595,
          ),
          t1596,
        ),
        @tactics.disch_tac,
      ),
      t1598,
    ),
    t1599,
  )
  thm_store.set("CHOOSE_SUBSET_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ s : (A) -> Bool, (FINITE(s) → n <= CARD(s)) == (∃ t : (A) -> Bool, SUBSET(t, s) && HAS_SIZE(t, n))"),
      t1600,
    ),
  )
}

///|
/// CHOOSE_SUBSET
fn step_370() -> Unit raise {
  let t1601 = @meson.meson_tac(@list.List([thm_store.get("CHOOSE_SUBSET_STRONG")]))
  thm_store.set("CHOOSE_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → (∀ n : Num, n <= CARD(s) → (∃ t : (A) -> Bool, SUBSET(t, s) && HAS_SIZE(t, n)))"),
      t1601,
    ),
  )
}

///|
/// CHOOSE_SUBSET_BETWEEN
fn step_371() -> Unit raise {
  let t1616 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1615 = @simp.asm_rewrite_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t1614 = @simp.asm_rewrite_tac(@list.List([]))
  let t1613 = @list.List([
    @int.asm_arith_tac,
    @tactics.match_mp_tac(thm_store.get("HAS_SIZE_UNION")),
  ])
  let t1612 = @tactics.subgoal_then(
    @term_syntax.parse_term("(n : Num) == CARD((s : (A) -> Bool)) + (n - CARD(s))"),
    (x1609 : @kernel.Thm) => @tactics.subst1_tac(x1609),
  )
  let t1608 = @tactics.repeat_tac(
    @tactics.thenl(
      @tactics.conj_tac,
      @list.List([@tactics.asm_tac(set_tac)(@list.List([])), @tactics.all_tac]),
    ),
  )
  let t1607 = @tactics.exists_tac(@term_syntax.parse_term("UNION((s : (A) -> Bool), (t : (A) -> Bool))"))
  let t1617 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.disch_then(
                  @tactics.x_choose_then(@term_syntax.parse_term("(t : (A) -> Bool)"))(
                    @tactics.strip_assume_tac,
                  ),
                ),
                t1607,
              ),
              t1608,
            ),
            t1612,
          ),
          t1613,
        ),
        t1614,
      ),
      t1615,
    ),
    t1616,
  )
  let t1606 = @meson.asm_meson_tac(
    @list.List([
      thm_store.get("FINITE_UNION"),
      thm_store.get("FINITE_SUBSET"),
      set_rule(@term_syntax.parse_term("SUBSET((u : (_) -> Bool), UNION(DIFF(u, (s : (_) -> Bool)), s))")),
    ]),
  )
  let t1605 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("!(p : Bool) → p → (q : Bool)")),
  )
  let t1604 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("CARD_DIFF"),
      @int.arith_rule(@term_syntax.parse_term("(n : Num) <= (m : Num) → n - (x : Num) <= m - x")),
    ]),
  )
  let t1618 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @class.asm_cases_tac(@term_syntax.parse_term("FINITE((u : (A) -> Bool))")),
          t1604,
        ),
        t1605,
      ),
      t1606,
    ),
    t1617,
  ])
  let t1602 = @term_syntax.parse_term("DIFF((u : (A) -> Bool), (s : (A) -> Bool))")
  let t1603 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([@term_syntax.parse_term("(n : Num) - CARD((s : (A) -> Bool))"), t1602]),
      thm_store.get("CHOOSE_SUBSET_STRONG"),
    ),
  )
  let t1619 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1603),
      @tactics.ants_tac,
    ),
    t1618,
  )
  thm_store.set("CHOOSE_SUBSET_BETWEEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, ∀ s : (A) -> Bool, ∀ u : (A) -> Bool, SUBSET(s, u) && FINITE(s) && CARD(s) <= n && (FINITE(u) → n <= CARD(u)) → (∃ t : (A) -> Bool, SUBSET(s, t) && SUBSET(t, u) && HAS_SIZE(t, n))"),
      t1619,
    ),
  )
}

///|
/// CARD_LE_UNIONS_CHAIN
fn step_372() -> Unit raise {
  let t1641 = @simp.asm_rewrite_tac(@list.List([]))
  let t1640 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET_UNIONS_CHAIN"))
  let t1639 = @simp.asm_rewrite_tac(@list.List([]))
  let t1638 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t1637 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t1636 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t1635 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t1634 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t1633 = @simp.rewrite_tac(@list.List([thm_store.get("CHOOSE_SUBSET_EQ")]))
  let t1632 = @simp.rewrite_tac(
    @list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) <= (n : Num)) == (SUC(n) <= x)"))]),
  )
  let t1631 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_FORALL_THM"),
      @class.thm("NOT_IMP"),
      @class.taut(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (p → !q)")),
    ]),
  )
  let t1630 = @simp.gen_rewrite_tac(
    fn(
      x1629 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1629
    },
    @list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]),
  )
  let t1628 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x1622 : @kernel.Thm) => @tactics.assume_tac(x1622),
      (x1625 : @kernel.Thm) => @tactics.mp_tac(x1625),
    ),
  )
  let t1621 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("UNIONS_0"), thm_store.get("FINITE_EMPTY"), thm_store.get("CARD_CLAUSES"), @arith.thm("LE_0")]),
  )
  let t1620 = @class.asm_cases_tac(@term_syntax.parse_term("(f : ((A) -> Bool) -> Bool) == {}"))
  let t1642 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.repeat_tac(@tactics.gen_tac),
                                  t1620,
                                ),
                                t1621,
                              ),
                              t1628,
                            ),
                            t1630,
                          ),
                          t1631,
                        ),
                        t1632,
                      ),
                      t1633,
                    ),
                    t1634,
                  ),
                  t1635,
                ),
                t1636,
              ),
              t1637,
            ),
            t1638,
          ),
          @tactics.strip_tac,
        ),
        t1639,
      ),
      t1640,
    ),
    t1641,
  )
  thm_store.set("CARD_LE_UNIONS_CHAIN",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : ((A) -> Bool) -> Bool, ∀ n : Num, (∀ t : (A) -> Bool, ∀ u : (A) -> Bool, IN(t, f) && IN(u, f) → SUBSET(t, u) || SUBSET(u, t)) && (∀ t : (A) -> Bool, IN(t, f) → FINITE(t) && CARD(t) <= n) → FINITE(UNIONS(f)) && CARD(UNIONS(f)) <= n"),
      t1642,
    ),
  )
}

///|
/// CARD_LE_1
fn step_373() -> Unit raise {
  let t1645 = set_tac(@list.List([]))
  let t1644 = @tactics.conv_tac(@equal.once_depth_conv(has_size_conv))
  let t1643 = @simp.rewrite_tac(
    @list.List([@theorems.thm("LEFT_OR_DISTRIB"), @equal.gsym(thm_store.get("HAS_SIZE"))]),
  )
  let t1646 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @simp.rewrite_tac(
            @list.List([
              @int.arith_rule(@term_syntax.parse_term("((c : Num) <= 1) == (c == 0 || c == 1)")),
            ]),
          ),
        ),
        t1643,
      ),
      t1644,
    ),
    t1645,
  )
  thm_store.set("CARD_LE_1",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, (FINITE(s) && CARD(s) <= 1) == (∃ a : A, SUBSET(s, {a}))"),
      t1646,
    ),
  )
}

///|
/// INVOLUTION_EVEN_NOFIXPOINTS
fn step_374() -> Unit raise {
  let t1691 = @list.List([
    @int.asm_arith_tac,
    @tactics.asm_tac(set_tac)(@list.List([])),
  ])
  let t1690 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1689 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t1688 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 2"))
  let t1687 = @simp.asm_rewrite_tac(
    @list.List([
      @int.arith_rule(
        @term_syntax.parse_term("((n : Num) <= 2) == (n == 0 || n == 1 || n == 2)"),
      ),
    ]),
  )
  let t1686 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("FINITE_DELETE"),
      thm_store.get("CARD_DELETE"),
      @arith.thm("EVEN_SUB"),
      @calc_num.thm("ARITH"),
    ]),
  )
  let t1682 = @term_syntax.parse_term("DELETE((s : (A) -> Bool), (f : (A) -> A)((a : A)))")
  let t1685 = @tactics.disch_then(fn(
    x1684 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1683 : @kernel.Thm) => @bool.spec(t1682, x1683))(x1684))
  })
  let t1675 = @term_syntax.parse_term("(n : Num) - 2")
  let t1678 = @tactics.first_x_assum(fn(
    x1677 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1676 : @kernel.Thm) => @bool.spec(t1675, x1676))(x1677))
  })
  let t1671 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1670 = @simp.asm_simp_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("(SUC((n : Num)) == 1) == (n == 0)")),
      thm_store.get("CARD_EQ_0"),
      thm_store.get("NOT_IN_EMPTY"),
    ]),
  )
  let t1669 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 1"))
  let t1668 = @simp.asm_rewrite_tac(@list.List([]))
  let t1667 = @class.asm_cases_tac(@term_syntax.parse_term("(f : (A) -> A)((a : A)) == a"))
  let t1666 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t1665 = @simp.simp_tac(
    @list.List([
      thm_store.get("FINITE_INSERT"),
      @theorems.thm("IMP_CONJ"),
      thm_store.get("CARD_CLAUSES"),
      thm_store.get("FORALL_IN_INSERT"),
    ]),
  )
  let t1663 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1664 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(a : A)"), t1663]),
  )
  let t1662 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CARD_CLAUSES")]))
  let t1661 = @tactics.match_mp_tac(thm_store.get("SET_PROVE_CASES"))
  let t1660 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t1659 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1658 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t1657 = @tactics.match_mp_tac(@arith.thm("num_WF"))
  let t1655 = @term_syntax.parse_term("(n : Num)")
  let t1656 = @tactics.map_every(
    fn(
      x1653 : @kernel.Term,
    ) -> @tactics.Tactic {
      let t = x1653
      @tactics.spec_tac(t, t)
    },
    @list.List([@term_syntax.parse_term("(s : (A) -> Bool)"), t1655]),
  )
  let t1652 = @simp.rewrite_tac(
    @list.List([
      @class.taut(
        @term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool) → (s : Bool)) == ((q && p) && r → s)"),
      ),
    ]),
  )
  let t1651 = @tactics.pop_assum((x1648 : @kernel.Thm) => @tactics.mp_tac(x1648))
  let t1647 = @simp.abbrev_tac(@term_syntax.parse_term("(n : Num) == CARD((s : (A) -> Bool))"))
  let t1692 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.thenl(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.then_tac(
                                            @tactics.then_tac(
                                              @tactics.then_tac(
                                                @tactics.then_tac(
                                                  @tactics.then_tac(
                                                    @tactics.then_tac(
                                                      @tactics.then_tac(
                                                        @tactics.then_tac(
                                                          @tactics.then_tac(
                                                            @tactics.then_tac(
                                                              @tactics.repeat_tac(
                                                                @tactics.gen_tac,
                                                              ),
                                                              t1647,
                                                            ),
                                                            t1651,
                                                          ),
                                                          t1652,
                                                        ),
                                                        t1656,
                                                      ),
                                                      t1657,
                                                    ),
                                                    t1658,
                                                  ),
                                                  @tactics.disch_tac,
                                                ),
                                                t1659,
                                              ),
                                              t1660,
                                            ),
                                            t1661,
                                          ),
                                          t1662,
                                        ),
                                        t1664,
                                      ),
                                      t1665,
                                    ),
                                    t1666,
                                  ),
                                  t1667,
                                ),
                                t1668,
                              ),
                              t1669,
                            ),
                            t1670,
                          ),
                          t1671,
                        ),
                        t1678,
                      ),
                      @tactics.ants_tac,
                    ),
                    @list.List([@int.asm_arith_tac, @tactics.all_tac]),
                  ),
                  t1685,
                ),
                t1686,
              ),
              t1687,
            ),
            t1688,
          ),
          t1689,
        ),
        t1690,
      ),
      @tactics.conj_tac,
    ),
    t1691,
  )
  thm_store.set("INVOLUTION_EVEN_NOFIXPOINTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> A, ∀ s : (A) -> Bool, FINITE(s) && (∀ x : A, IN(x, s) → IN(f(x), s) && !(f(x) == x) && f(f(x)) == x) → EVEN(CARD(s))"),
      t1692,
    ),
  )
}

///|
/// INVOLUTION_EVEN_FIXPOINTS
fn step_375() -> Unit raise {
  let t1702 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1701 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_RESTRICT")]))
  let t1700 = @tactics.exists_tac(@term_syntax.parse_term("(f : (A) -> A)"))
  let t1699 = @tactics.match_mp_tac(thm_store.get("INVOLUTION_EVEN_NOFIXPOINTS"))
  let t1698 = @simp.rewrite_tac(
    @list.List([@class.taut(@term_syntax.parse_term("((p : Bool) == (p == (q : Bool))) == q"))]),
  )
  let t1697 = @simp.asm_simp_tac(
    @list.List([
      @arith.thm("EVEN_ADD"),
      thm_store.get("CARD_UNION"),
      thm_store.get("FINITE_RESTRICT"),
      set_rule(
        @term_syntax.parse_term("INTER({(x : _) | IN(x, (s : (_) -> Bool)) && (P : (_) -> Bool)(x)}, {(x : _) | IN(x, s) && !P(x)}) == {}"),
      ),
    ]),
  )
  let t1695 = set_tac(@list.List([]))
  let t1696 = @list.List([
    @tactics.all_tac,
    @tactics.then_tac(
      @tactics.then_tac(@tactics.ap_term_tac, @tactics.ap_term_tac),
      t1695,
    ),
  ])
  let t1693 = @term_syntax.parse_term("EVEN(CARD(UNION({(x : A) | IN(x, (s : (A) -> Bool)) && (f : (A) -> A)(x) == x}, {(x : A) | IN(x, s) && !(f(x) == x)})))")
  let t1694 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t1693)
  let t1703 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.repeat_tac(@tactics.strip_tac),
                    t1694,
                  ),
                  @tactics.conj_tac,
                ),
                t1696,
              ),
              t1697,
            ),
            t1698,
          ),
          t1699,
        ),
        t1700,
      ),
      t1701,
    ),
    t1702,
  )
  thm_store.set("INVOLUTION_EVEN_FIXPOINTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> A, ∀ s : (A) -> Bool, FINITE(s) && (∀ x : A, IN(x, s) → IN(f(x), s) && f(f(x)) == x) → EVEN(CARD({(x : A) | IN(x, s) && f(x) == x})) == EVEN(CARD(s))"),
      t1703,
    ),
  )
}

///|
/// HAS_SIZE_PRODUCT_DEPENDENT
fn step_376() -> Unit raise {
  let t1748 = @meson.asm_meson_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t1747 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1746 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("DISJOINT"),
      thm_store.get("IN_IMAGE"),
      thm_store.get("IN_ELIM_THM"),
      thm_store.get("IN_INTER"),
      thm_store.get("EXTENSION"),
      thm_store.get("NOT_IN_EMPTY"),
      @pair.thm("EXISTS_PAIR_THM"),
      @pair.thm("PAIR_EQ"),
    ]),
  )
  let t1745 = @simp.asm_simp_tac(
    @list.List([thm_store.get("HAS_SIZE_IMAGE_INJ"), @pair.thm("PAIR_EQ")]),
  )
  let t1744 = @tactics.match_mp_tac(thm_store.get("HAS_SIZE_UNION"))
  let t1743 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("{((x : _), (y : _)) | (x == (a : _) || IN(x, (s : (_) -> Bool))) && IN(y, (t : (_, _) -> Bool)(x))} == UNION({((x : _), (y : _)) | IN(x, s) && IN(y, t(x))}, IMAGE((y : _) => (a, y), t(a)))"),
      ),
    ]),
  )
  let t1742 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES")]))
  let t1738 = @term_syntax.parse_term("CARD((s : (A) -> Bool))")
  let t1741 = @tactics.first_x_assum(fn(
    x1740 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1739 : @kernel.Thm) => @bool.spec(t1738, x1739))(x1740))
  })
  let t1734 = @simp.simp_tac(
    @list.List([
      @theorems.thm("FORALL_AND_THM"),
      @theorems.thm("LEFT_FORALL_IMP_THM"),
      @theorems.thm("EXISTS_REFL"),
    ]),
  )
  let t1733 = @simp.rewrite_tac(
    @list.List([
      @class.taut(
        @term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))"),
      ),
    ]),
  )
  let t1731 = @term_syntax.parse_term("(n : Num)")
  let t1732 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(t : (A, B) -> Bool)"), t1731]),
  )
  let t1730 = @tactics.disch_then(fn(
    x1729 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(@equal.sym(x1729))
  })
  let t1725 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t1723 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1724 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(x : A)"), t1723]),
  )
  let t1721 = set_tac(@list.List([]))
  let t1720 = @simp.rewrite_tac(
    @list.List([@arith.thm("MULT_CLAUSES"), thm_store.get("HAS_SIZE_0")]),
  )
  let t1722 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.gen_tac,
          @tactics.disch_then(fn(
            x1719 : @kernel.Thm,
          ) -> @tactics.Tactic raise {
            (@tactics.subst1_tac)(@equal.sym(x1719))
          }),
        ),
        t1720,
      ),
      t1721,
    ),
    @tactics.all_tac,
  ])
  let t1715 = @simp.simp_tac(
    @list.List([thm_store.get("CARD_CLAUSES"), thm_store.get("NOT_IN_EMPTY"), thm_store.get("IN_INSERT")]),
  )
  let t1714 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t1713 = @simp.rewrite_tac(
    @list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]),
  )
  let t1749 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.thenl(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.then_tac(
                                            @tactics.then_tac(
                                              @simp.gen_rewrite_tac(
                                                fn(
                                                  x1712 : (@kernel.Term) -> @kernel.Thm raise,
                                                ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                                  ((
                                                    x1707 : (@kernel.Term) -> @kernel.Thm raise,
                                                  ) => {
                                                    @lib.funpow(
                                                      4,
                                                      fn(
                                                        x1704 : (@kernel.Term) -> @kernel.Thm raise,
                                                      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                                        let s1705 = @equal.binder_conv(
                                                          x1704,
                                                        )
                                                        fn(
                                                          x1706 : @kernel.Term,
                                                        ) -> @kernel.Thm raise {
                                                          s1705(x1706)
                                                        }
                                                      },
                                                      x1707,
                                                    )
                                                  })(
                                                    ((
                                                      x1711 : (@kernel.Term) -> @kernel.Thm raise,
                                                    ) => {
                                                      @lib.funpow(
                                                        2,
                                                        fn(
                                                          x1708 : (@kernel.Term) -> @kernel.Thm raise,
                                                        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                                                          let s1709 = @equal.land_conv(
                                                            x1708,
                                                          )
                                                          fn(
                                                            x1710 : @kernel.Term,
                                                          ) -> @kernel.Thm raise {
                                                            s1709(x1710)
                                                          }
                                                        },
                                                        x1711,
                                                      )
                                                    })(x1712),
                                                  )
                                                },
                                                @list.List([thm_store.get("HAS_SIZE")]),
                                              ),
                                              t1713,
                                            ),
                                            t1714,
                                          ),
                                          t1715,
                                        ),
                                        @tactics.conj_tac,
                                      ),
                                      t1722,
                                    ),
                                    t1724,
                                  ),
                                  @tactics.strip_tac,
                                ),
                                t1725,
                              ),
                              t1730,
                            ),
                            t1732,
                          ),
                          t1733,
                        ),
                        t1734,
                      ),
                      @tactics.strip_tac,
                    ),
                    t1741,
                  ),
                  t1742,
                ),
                @tactics.disch_tac,
              ),
              t1743,
            ),
            t1744,
          ),
          t1745,
        ),
        t1746,
      ),
      t1747,
    ),
    t1748,
  )
  thm_store.set("HAS_SIZE_PRODUCT_DEPENDENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ m : Num, ∀ t : (A, B) -> Bool, ∀ n : Num, HAS_SIZE(s, m) && (∀ x : A, IN(x, s) → HAS_SIZE(t(x), n)) → HAS_SIZE({((x : A), (y : B)) | IN(x, s) && IN(y, t(x))}, m * n)"),
      t1749,
    ),
  )
}

///|
/// FINITE_PRODUCT_DEPENDENT
fn step_377() -> Unit raise {
  let t1778 = @meson.meson_tac(@list.List([]))
  let t1777 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_INSERT"), thm_store.get("IN_UNION")]),
  )
  let t1776 = @tactics.subgoal_then(
    @term_syntax.parse_term("{((x : A), (y : B)) | IN(x, INSERT((a : A), (s : (A) -> Bool))) && IN(y, (t : (A, B) -> Bool)(x))} == UNION(IMAGE((y : B) => (a, y), t(a)), {((x : A), (y : B)) | IN(x, s) && IN(y, t(x))})"),
    fn(
      x1774 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      let th_1 = x1774
      @simp.asm_simp_tac(
        @list.List([thm_store.get("IN_INSERT"), thm_store.get("FINITE_IMAGE"), thm_store.get("FINITE_UNION"), th_1]),
      )
    },
  )
  let t1773 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A, B) -> Bool)"))
  let t1771 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1772 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(a : A)"), t1771]),
  )
  let t1769 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_ELIM_THM"), thm_store.get("NOT_IN_EMPTY")]),
  )
  let t1770 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @tactics.subgoal_then(
          @term_syntax.parse_term("{((x : A), (y : B)) | IN(x, {}) && IN(y, (t : (A, B) -> Bool)(x))} == {}"),
          fn(
            x1767 : @kernel.Thm,
          ) -> @tactics.Tactic raise {
            let th = x1767
            @simp.rewrite_tac(@list.List([th, thm_store.get("FINITE_RULES")]))
          },
        ),
      ),
      t1769,
    ),
    @tactics.all_tac,
  ])
  let t1766 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t1765 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t1763 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t1764 = @tactics.map_every(
    fn(
      x1761 : @kernel.Term,
    ) -> @tactics.Tactic {
      let t = x1761
      @tactics.spec_tac(t, t)
    },
    @list.List([@term_syntax.parse_term("(t : (A, B) -> Bool)"), t1763]),
  )
  let t1759 = @term_syntax.parse_term("FINITE((s : (A) -> Bool))")
  let t1760 = @tactics.map_every(
    @tactics.undisch_tac,
    @list.List([
      @term_syntax.parse_term("∀ x : A, IN(x, (s : (A) -> Bool)) → FINITE((t : (A, B) -> Bool)(x))"),
      t1759,
    ]),
  )
  let t1754 = @meson.meson_tac(@list.List([]))
  let t1755 = @list.List([@tactics.match_mp_tac(thm_store.get("FINITE_IMAGE")), t1754])
  let t1753 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_IN_GSPEC")]))
  let t1752 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("SUBSET"),
      thm_store.get("IN_IMAGE"),
      @pair.thm("EXISTS_PAIR_THM"),
      thm_store.get("IN_ELIM_PAIR_THM"),
    ]),
  )
  let t1751 = @tactics.exists_tac(
    @term_syntax.parse_term("IMAGE(fn { (x, y) => (f : (A, B) -> C)(x, y) }, {((x : A), (y : B)) | IN(x, (s : (A) -> Bool)) && IN(y, (t : (A, B) -> Bool)(x))})"),
  )
  let t1750 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t1779 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.thenl(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.repeat_tac(@tactics.strip_tac),
                                      t1750,
                                    ),
                                    t1751,
                                  ),
                                  t1752,
                                ),
                                t1753,
                              ),
                              @tactics.conj_tac,
                            ),
                            t1755,
                          ),
                          t1760,
                        ),
                        t1764,
                      ),
                      t1765,
                    ),
                    t1766,
                  ),
                  @tactics.conj_tac,
                ),
                t1770,
              ),
              t1772,
            ),
            @tactics.strip_tac,
          ),
          t1773,
        ),
        t1776,
      ),
      t1777,
    ),
    t1778,
  )
  thm_store.set("FINITE_PRODUCT_DEPENDENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A, B) -> C, ∀ s : (A) -> Bool, ∀ t : (A, B) -> Bool, FINITE(s) && (∀ x : A, IN(x, s) → FINITE(t(x))) → FINITE({f((x : A), (y : B)) | IN(x, s) && IN(y, t(x))})"),
      t1779,
    ),
  )
}

///|
/// FINITE_PRODUCT
fn step_378() -> Unit raise {
  let t1780 = @simp.simp_tac(@list.List([thm_store.get("FINITE_PRODUCT_DEPENDENT")]))
  thm_store.set("FINITE_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) → FINITE({((x : A), (y : B)) | IN(x, s) && IN(y, t)})"),
      t1780,
    ),
  )
}

///|
/// CARD_PRODUCT
fn step_379() -> Unit raise {
  let t1785 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t1781 = @term_syntax.parse_term("CARD((t : (B) -> Bool))")
  let t1782 = @term_syntax.parse_term("(x : A) => (t : (B) -> Bool)")
  let t1783 = @term_syntax.parse_term("CARD((s : (A) -> Bool))")
  let t1784 = @tactics.mp_tac(
    @bool.specl(
      @list.List([@term_syntax.parse_term("(s : (A) -> Bool)"), t1783, t1782, t1781]),
      thm_store.get("HAS_SIZE_PRODUCT_DEPENDENT"),
    ),
  )
  let t1786 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1784),
    t1785,
  )
  thm_store.set("CARD_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) → CARD({((x : A), (y : B)) | IN(x, s) && IN(y, t)}) == CARD(s) * CARD(t)"),
      t1786,
    ),
  )
}

///|
/// HAS_SIZE_PRODUCT
fn step_380() -> Unit raise {
  let t1787 = @simp.simp_tac(
    @list.List([thm_store.get("HAS_SIZE"), thm_store.get("CARD_PRODUCT"), thm_store.get("FINITE_PRODUCT")]),
  )
  thm_store.set("HAS_SIZE_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ m : Num, ∀ t : (B) -> Bool, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE({((x : A), (y : B)) | IN(x, s) && IN(y, t)}, m * n)"),
      t1787,
    ),
  )
}

///|
/// sets.ml:2732
fn step_381() -> Unit {
  @printer.parse_as_infix("CROSS", (22L, "right"))
}

///|
/// CROSS
fn step_382() -> Unit raise {
  thm_store.set("CROSS",
    @pair.new_definition(
      @term_syntax.parse_term("(CROSS : ((A) -> Bool, (B) -> Bool, (A, B)) -> Bool)((s : (A) -> Bool), (t : (B) -> Bool)) == {((x : A), (y : B)) | IN(x, s) && IN(y, t)}"),
    ),
  )
}

///|
/// IN_CROSS
fn step_383() -> Unit raise {
  let t1788 = @simp.rewrite_tac(@list.List([thm_store.get("CROSS"), thm_store.get("IN_ELIM_PAIR_THM")]))
  thm_store.set("IN_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ y : B, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, IN((x, y), CROSS(s, t)) == (IN(x, s) && IN(y, t))"),
      t1788,
    ),
  )
}

///|
/// HAS_SIZE_CROSS
fn step_384() -> Unit raise {
  let t1789 = @simp.rewrite_tac(@list.List([thm_store.get("CROSS"), thm_store.get("HAS_SIZE_PRODUCT")]))
  thm_store.set("HAS_SIZE_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE(CROSS(s, t), m * n)"),
      t1789,
    ),
  )
}

///|
/// FINITE_CROSS
fn step_385() -> Unit raise {
  let t1790 = @simp.simp_tac(@list.List([thm_store.get("CROSS"), thm_store.get("FINITE_PRODUCT")]))
  thm_store.set("FINITE_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) → FINITE(CROSS(s, t))"),
      t1790,
    ),
  )
}

///|
/// CARD_CROSS
fn step_386() -> Unit raise {
  let t1791 = @simp.simp_tac(@list.List([thm_store.get("CROSS"), thm_store.get("CARD_PRODUCT")]))
  thm_store.set("CARD_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) → CARD(CROSS(s, t)) == CARD(s) * CARD(t)"),
      t1791,
    ),
  )
}

///|
/// CROSS_EQ_EMPTY
fn step_387() -> Unit raise {
  let t1792 = @meson.meson_tac(@list.List([]))
  let t1793 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("EXTENSION"),
        @pair.thm("FORALL_PAIR_THM"),
        thm_store.get("IN_CROSS"),
        thm_store.get("NOT_IN_EMPTY"),
      ]),
    ),
    t1792,
  )
  thm_store.set("CROSS_EQ_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, (CROSS(s, t) == {}) == (s == {} || t == {})"),
      t1793,
    ),
  )
}

///|
/// CROSS_EMPTY
fn step_388() -> Unit raise {
  let t1794 = @simp.rewrite_tac(@list.List([thm_store.get("CROSS_EQ_EMPTY")]))
  thm_store.set("CROSS_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, (CROSS : ((A) -> Bool, (_) -> Bool, (A, _)) -> Bool)(s, ({} : (_) -> Bool)) == ({} : ((A, _)) -> Bool)) && (∀ t : (B) -> Bool, (CROSS : ((_) -> Bool, (B) -> Bool, (_, B)) -> Bool)(({} : (_) -> Bool), t) == ({} : ((_, B)) -> Bool))"),
      t1794,
    ),
  )
}

///|
/// CROSS_SING
fn step_389() -> Unit raise {
  let t1795 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("EXTENSION"),
      @pair.thm("FORALL_PAIR_THM"),
      thm_store.get("IN_SING"),
      thm_store.get("IN_CROSS"),
      @pair.thm("PAIR_EQ"),
    ]),
  )
  thm_store.set("CROSS_SING",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ y : B, CROSS({x}, {y}) == {(x, y)}"),
      t1795,
    ),
  )
}

///|
/// CROSS_UNIV
fn step_390() -> Unit raise {
  let t1796 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("CROSS"),
      thm_store.get("EXTENSION"),
      thm_store.get("IN_ELIM_PAIR_THM"),
      @pair.thm("FORALL_PAIR_THM"),
      thm_store.get("IN_UNIV"),
    ]),
  )
  thm_store.set("CROSS_UNIV",
    @tactics.prove(@term_syntax.parse_term("(CROSS : ((A) -> Bool, (B) -> Bool, (A, B)) -> Bool)((UNIV : (A) -> Bool), (UNIV : (B) -> Bool)) == (UNIV : ((A, B)) -> Bool)"), t1796),
  )
}

///|
/// FINITE_CROSS_EQ
fn step_391() -> Unit raise {
  let t1817 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1816 = @simp.rewrite_tac(
    @list.List([thm_store.get("SUBSET"), thm_store.get("IN_IMAGE"), @pair.thm("EXISTS_PAIR_THM"), thm_store.get("IN_CROSS")]),
  )
  let t1815 = @tactics.match_mp_tac(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t1811 = @drule.match_mp(
    @bool.ispec(@term_syntax.parse_term("(SND : ((A, B)) -> B)"), thm_store.get("FINITE_IMAGE")),
  )
  let t1813 = @tactics.first_assum(fn(
    x1812 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1811(x1812))
  })
  let t1806 = @drule.match_mp(
    @bool.ispec(@term_syntax.parse_term("(FST : ((A, B)) -> A)"), thm_store.get("FINITE_IMAGE")),
  )
  let t1814 = @list.List([
    @tactics.first_assum(fn(
      x1807 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(t1806(x1807))
    }),
    t1813,
  ])
  let t1802 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1801 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_CROSS")]))
  let t1800 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CROSS_EMPTY"), thm_store.get("FINITE_EMPTY")]))
  let t1799 = @class.asm_cases_tac(@term_syntax.parse_term("(t : (B) -> Bool) == {}"))
  let t1798 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CROSS_EMPTY"), thm_store.get("FINITE_EMPTY")]))
  let t1797 = @class.asm_cases_tac(@term_syntax.parse_term("(s : (A) -> Bool) == {}"))
  let t1818 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.repeat_tac(@tactics.gen_tac),
                        t1797,
                      ),
                      t1798,
                    ),
                    t1799,
                  ),
                  t1800,
                ),
                @tactics.eq_tac,
              ),
              t1801,
            ),
            t1802,
          ),
          t1814,
        ),
        t1815,
      ),
      t1816,
    ),
    t1817,
  )
  thm_store.set("FINITE_CROSS_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(CROSS(s, t)) == (s == {} || t == {} || FINITE(s) && FINITE(t))"),
      t1818,
    ),
  )
}

///|
/// INFINITE_CROSS_EQ
fn step_392() -> Unit raise {
  let t1819 = @meson.meson_tac(@list.List([thm_store.get("FINITE_EMPTY")]))
  let t1820 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INFINITE"), thm_store.get("FINITE_CROSS_EQ")])),
    t1819,
  )
  thm_store.set("INFINITE_CROSS_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, INFINITE(CROSS(s, t)) == (!(s == {}) && INFINITE(t) || INFINITE(s) && !(t == {}))"),
      t1820,
    ),
  )
}

///|
/// FINITE_CROSS_UNIV
fn step_393() -> Unit raise {
  let t1821 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("CROSS_UNIV")), thm_store.get("FINITE_CROSS_EQ"), thm_store.get("UNIV_NOT_EMPTY")]),
  )
  thm_store.set("FINITE_CROSS_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("(FINITE : (((A, B)) -> Bool) -> Bool)((UNIV : ((A, B)) -> Bool)) == ((FINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) && (FINITE : ((B) -> Bool) -> Bool)((UNIV : (B) -> Bool)))"),
      t1821,
    ),
  )
}

///|
/// INFINITE_CROSS_UNIV
fn step_394() -> Unit raise {
  let t1822 = @meson.meson_tac(@list.List([]))
  let t1823 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        @equal.gsym(thm_store.get("CROSS_UNIV")),
        thm_store.get("INFINITE_CROSS_EQ"),
        thm_store.get("UNIV_NOT_EMPTY"),
      ]),
    ),
    t1822,
  )
  thm_store.set("INFINITE_CROSS_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("(INFINITE : (((A, B)) -> Bool) -> Bool)((UNIV : ((A, B)) -> Bool)) == ((INFINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) || (INFINITE : ((B) -> Bool) -> Bool)((UNIV : (B) -> Bool)))"),
      t1823,
    ),
  )
}

///|
/// FINITE_UNIV_PAIR
fn step_395() -> Unit raise {
  let t1824 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_CROSS_UNIV")]))
  thm_store.set("FINITE_UNIV_PAIR",
    @tactics.prove(@term_syntax.parse_term("(FINITE : (((A, A)) -> Bool) -> Bool)((UNIV : ((A, A)) -> Bool)) == (FINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool))"), t1824),
  )
}

///|
/// INFINITE_UNIV_PAIR
fn step_396() -> Unit raise {
  let t1825 = @simp.rewrite_tac(@list.List([thm_store.get("INFINITE_CROSS_UNIV")]))
  thm_store.set("INFINITE_UNIV_PAIR",
    @tactics.prove(@term_syntax.parse_term("(INFINITE : (((A, A)) -> Bool) -> Bool)((UNIV : ((A, A)) -> Bool)) == (INFINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool))"), t1825),
  )
}

///|
/// FORALL_IN_CROSS
fn step_397() -> Unit raise {
  let t1826 = @simp.rewrite_tac(
    @list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("IN_CROSS")]),
  )
  thm_store.set("FORALL_IN_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A, B)) -> Bool, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, (∀ z : (A, B), IN(z, CROSS(s, t)) → P(z)) == (∀ x : A, ∀ y : B, IN(x, s) && IN(y, t) → P((x, y)))"),
      t1826,
    ),
  )
}

///|
/// EXISTS_IN_CROSS
fn step_398() -> Unit raise {
  let t1827 = @simp.rewrite_tac(
    @list.List([
      @pair.thm("EXISTS_PAIR_THM"),
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
      thm_store.get("IN_CROSS"),
    ]),
  )
  thm_store.set("EXISTS_IN_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A, B)) -> Bool, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, (∃ z : (A, B), IN(z, CROSS(s, t)) && P(z)) == (∃ x : A, ∃ y : B, IN(x, s) && IN(y, t) && P((x, y)))"),
      t1827,
    ),
  )
}

///|
/// SUBSET_CROSS
fn step_399() -> Unit raise {
  let t1828 = @meson.meson_tac(@list.List([]))
  let t1829 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        thm_store.get("CROSS"),
        thm_store.get("EXTENSION"),
        thm_store.get("IN_ELIM_PAIR_THM"),
        thm_store.get("SUBSET"),
        @pair.thm("FORALL_PAIR_THM"),
        thm_store.get("IN_CROSS"),
        thm_store.get("NOT_IN_EMPTY"),
      ]),
    ),
    t1828,
  )
  thm_store.set("SUBSET_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ s' : (A) -> Bool, ∀ t' : (B) -> Bool, SUBSET(CROSS(s, t), CROSS(s', t')) == (s == {} || t == {} || SUBSET(s, s') && SUBSET(t, t'))"),
      t1829,
    ),
  )
}

///|
/// CROSS_MONO
fn step_400() -> Unit raise {
  let t1830 = @simp.simp_tac(@list.List([thm_store.get("SUBSET_CROSS")]))
  thm_store.set("CROSS_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ s' : (A) -> Bool, ∀ t' : (B) -> Bool, SUBSET(s, s') && SUBSET(t, t') → SUBSET(CROSS(s, t), CROSS(s', t'))"),
      t1830,
    ),
  )
}

///|
/// CROSS_EQ
fn step_401() -> Unit raise {
  let t1831 = set_tac(@list.List([]))
  let t1832 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@equal.gsym(thm_store.get("SUBSET_ANTISYM_EQ")), thm_store.get("SUBSET_CROSS")]),
    ),
    t1831,
  )
  thm_store.set("CROSS_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ s' : (A) -> Bool, ∀ t : (B) -> Bool, ∀ t' : (B) -> Bool, (CROSS(s, t) == CROSS(s', t')) == ((s == {} || t == {}) && (s' == {} || t' == {}) || s == s' && t == t')"),
      t1832,
    ),
  )
}

///|
/// IMAGE_FST_CROSS
fn step_402() -> Unit raise {
  let t1837 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1836 = @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_IN_CROSS"), @pair.thm("FST")]))
  let t1835 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t1834 = @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE")]))
  let t1833 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("CROSS_EMPTY"), thm_store.get("IMAGE_CLAUSES")]),
  )
  let t1838 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.gen_tac),
              @class.cond_cases_tac,
            ),
            t1833,
          ),
          t1834,
        ),
        t1835,
      ),
      t1836,
    ),
    t1837,
  )
  thm_store.set("IMAGE_FST_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, IMAGE(FST, CROSS(s, t)) == (if t == {} { {} } else { s })"),
      t1838,
    ),
  )
}

///|
/// IMAGE_SND_CROSS
fn step_403() -> Unit raise {
  let t1843 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1842 = @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_IN_CROSS"), @pair.thm("SND")]))
  let t1841 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t1840 = @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE")]))
  let t1839 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("CROSS_EMPTY"), thm_store.get("IMAGE_CLAUSES")]),
  )
  let t1844 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.gen_tac),
              @class.cond_cases_tac,
            ),
            t1839,
          ),
          t1840,
        ),
        t1841,
      ),
      t1842,
    ),
    t1843,
  )
  thm_store.set("IMAGE_SND_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, IMAGE(SND, CROSS(s, t)) == (if s == {} { {} } else { t })"),
      t1844,
    ),
  )
}

///|
/// IMAGE_PAIRED_CROSS
fn step_404() -> Unit raise {
  let t1845 = @meson.meson_tac(@list.List([]))
  let t1846 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("EXTENSION"),
        thm_store.get("IN_IMAGE"),
        @pair.thm("EXISTS_PAIR_THM"),
        thm_store.get("IN_CROSS"),
        @pair.thm("FORALL_PAIR_THM"),
        @pair.thm("PAIR_EQ"),
      ]),
    ),
    t1845,
  )
  thm_store.set("IMAGE_PAIRED_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (C) -> D, ∀ s : (A) -> Bool, ∀ t : (C) -> Bool, IMAGE(fn { (x, y) => (f(x), g(y)) }, CROSS(s, t)) == CROSS(IMAGE(f, s), IMAGE(g, t))"),
      t1846,
    ),
  )
}

///|
/// CROSS_INTER
fn step_405() -> Unit raise {
  let t1848 = @tactics.conv_tac(@class.taut)
  let t1847 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1849 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          thm_store.get("EXTENSION"),
          @pair.thm("FORALL_PAIR_THM"),
          thm_store.get("IN_INTER"),
          thm_store.get("IN_CROSS"),
        ]),
      ),
      t1847,
    ),
    t1848,
  )
  thm_store.set("CROSS_INTER",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ u : (B) -> Bool, CROSS(s, INTER(t, u)) == INTER(CROSS(s, t), CROSS(s, u))) && (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (B) -> Bool, CROSS(INTER(s, t), u) == INTER(CROSS(s, u), CROSS(t, u)))"),
      t1849,
    ),
  )
}

///|
/// CROSS_UNION
fn step_406() -> Unit raise {
  let t1851 = @tactics.conv_tac(@class.taut)
  let t1850 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1852 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          thm_store.get("EXTENSION"),
          @pair.thm("FORALL_PAIR_THM"),
          thm_store.get("IN_UNION"),
          thm_store.get("IN_CROSS"),
        ]),
      ),
      t1850,
    ),
    t1851,
  )
  thm_store.set("CROSS_UNION",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ u : (B) -> Bool, CROSS(s, UNION(t, u)) == UNION(CROSS(s, t), CROSS(s, u))) && (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (B) -> Bool, CROSS(UNION(s, t), u) == UNION(CROSS(s, u), CROSS(t, u)))"),
      t1852,
    ),
  )
}

///|
/// CROSS_DIFF
fn step_407() -> Unit raise {
  let t1854 = @tactics.conv_tac(@class.taut)
  let t1853 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1855 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([thm_store.get("EXTENSION"), @pair.thm("FORALL_PAIR_THM"), thm_store.get("IN_DIFF"), thm_store.get("IN_CROSS")]),
      ),
      t1853,
    ),
    t1854,
  )
  thm_store.set("CROSS_DIFF",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ u : (B) -> Bool, CROSS(s, DIFF(t, u)) == DIFF(CROSS(s, t), CROSS(s, u))) && (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ u : (B) -> Bool, CROSS(DIFF(s, t), u) == DIFF(CROSS(s, u), CROSS(t, u)))"),
      t1855,
    ),
  )
}

///|
/// INTER_CROSS
fn step_408() -> Unit raise {
  let t1856 = @tactics.conv_tac(@class.taut)
  let t1857 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_INTER"), @pair.thm("FORALL_PAIR_THM"), thm_store.get("IN_CROSS")]),
    ),
    t1856,
  )
  thm_store.set("INTER_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ s' : (A) -> Bool, ∀ t : (B) -> Bool, ∀ t' : (B) -> Bool, INTER(CROSS(s, t), CROSS(s', t')) == CROSS(INTER(s, s'), INTER(t, t'))"),
      t1857,
    ),
  )
}

///|
/// CROSS_UNIONS_UNIONS, CROSS_UNIONS
fn step_409() -> Unit raise {
  let t1859 = set_tac(@list.List([]))
  let t1860 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("UNIONS_GSPEC"),
        thm_store.get("EXTENSION"),
        @pair.thm("FORALL_PAIR_THM"),
        thm_store.get("IN_ELIM_THM"),
        thm_store.get("IN_CROSS"),
      ]),
    ),
    t1859,
  )
  let t1861 = (
    @term_syntax.parse_term("(∀ f : ((A) -> Bool) -> Bool, ∀ g : ((B) -> Bool) -> Bool, CROSS(UNIONS(f), UNIONS(g)) == UNIONS({CROSS((s : (A) -> Bool), (t : (B) -> Bool)) | IN(s, f) && IN(t, g)})) && (∀ s : (A) -> Bool, ∀ f : ((A) -> Bool) -> Bool, CROSS(s, UNIONS(f)) == UNIONS({CROSS(s, (t : (A) -> Bool)) | IN(t, f)})) && (∀ f : ((A) -> Bool) -> Bool, ∀ t : (B) -> Bool, CROSS(UNIONS(f), t) == UNIONS({CROSS((s : (A) -> Bool), t) | IN(s, f)}))"),
    t1860,
  )
  let (cross_unions_unions, cross_unions) = @bool.conj_pair(
    (fn(
      x1858 : (
        @kernel.Term,
        @tactics.Tactic,
      ),
    ) -> @kernel.Thm raise {
      @tactics.prove(x1858.0, x1858.1)
    })(t1861),
  )
  thm_store.set("CROSS_UNIONS_UNIONS", cross_unions_unions)
  thm_store.set("CROSS_UNIONS", cross_unions)
}

///|
/// CROSS_INTERS_INTERS, CROSS_INTERS
fn step_410() -> Unit raise {
  let t1865 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1864 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("INTERS_GSPEC"),
      thm_store.get("EXTENSION"),
      @pair.thm("FORALL_PAIR_THM"),
      thm_store.get("IN_ELIM_THM"),
      thm_store.get("IN_CROSS"),
      thm_store.get("NOT_IN_EMPTY"),
    ]),
  )
  let t1863 = @tactics.repeat_tac(
    @tactics.then_tac(@class.cond_cases_tac, @simp.rewrite_tac(@list.List([]))),
  )
  let t1866 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1863),
      t1864,
    ),
    t1865,
  )
  let t1867 = (
    @term_syntax.parse_term("(∀ f : ((A) -> Bool) -> Bool, ∀ g : ((B) -> Bool) -> Bool, CROSS(INTERS(f), INTERS(g)) == (if f == {} { INTERS({CROSS(UNIV, (t : (B) -> Bool)) | IN(t, g)}) } else { if g == {} { INTERS({CROSS((s : (A) -> Bool), UNIV) | IN(s, f)}) } else { INTERS({CROSS((s : (A) -> Bool), (t : (B) -> Bool)) | IN(s, f) && IN(t, g)}) } })) && (∀ s : (A) -> Bool, ∀ f : ((A) -> Bool) -> Bool, CROSS(s, INTERS(f)) == (if f == {} { CROSS(s, UNIV) } else { INTERS({CROSS(s, (t : (A) -> Bool)) | IN(t, f)}) })) && (∀ f : ((A) -> Bool) -> Bool, ∀ t : (B) -> Bool, CROSS(INTERS(f), t) == (if f == {} { CROSS(UNIV, t) } else { INTERS({CROSS((s : (A) -> Bool), t) | IN(s, f)}) }))"),
    t1866,
  )
  let (cross_inters_inters, cross_inters) = @bool.conj_pair(
    (fn(
      x1862 : (
        @kernel.Term,
        @tactics.Tactic,
      ),
    ) -> @kernel.Thm raise {
      @tactics.prove(x1862.0, x1862.1)
    })(t1867),
  )
  thm_store.set("CROSS_INTERS_INTERS", cross_inters_inters)
  thm_store.set("CROSS_INTERS", cross_inters)
}

///|
/// DISJOINT_CROSS
fn step_411() -> Unit raise {
  let t1868 = @simp.rewrite_tac(
    @list.List([thm_store.get("DISJOINT"), thm_store.get("INTER_CROSS"), thm_store.get("CROSS_EQ_EMPTY")]),
  )
  thm_store.set("DISJOINT_CROSS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ s' : (A) -> Bool, ∀ t' : (B) -> Bool, DISJOINT(CROSS(s, t), CROSS(s', t')) == (DISJOINT(s, s') || DISJOINT(t, t'))"),
      t1868,
    ),
  )
}

///|
/// ARB
fn step_412() -> Unit raise {
  thm_store.set("ARB", @pair.new_definition(@term_syntax.parse_term("(ARB : A) == select((x : A) => false)")))
}

///|
/// EXTENSIONAL
fn step_413() -> Unit raise {
  thm_store.set("EXTENSIONAL",
    @pair.new_definition(
      @term_syntax.parse_term("(EXTENSIONAL : ((A) -> Bool, (A) -> B) -> Bool)((s : (A) -> Bool)) == {(f : (A) -> B) | ∀ x : A, !IN(x, s) → f(x) == ARB}"),
    ),
  )
}

///|
/// IN_EXTENSIONAL
fn step_414() -> Unit raise {
  let t1869 = @simp.rewrite_tac(@list.List([thm_store.get("EXTENSIONAL"), thm_store.get("IN_ELIM_THM")]))
  thm_store.set("IN_EXTENSIONAL",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, IN(f, EXTENSIONAL(s)) == (∀ x : A, !IN(x, s) → f(x) == ARB)"),
      t1869,
    ),
  )
}

///|
/// IN_EXTENSIONAL_UNDEFINED
fn step_415() -> Unit raise {
  let t1870 = @simp.simp_tac(@list.List([thm_store.get("IN_EXTENSIONAL")]))
  thm_store.set("IN_EXTENSIONAL_UNDEFINED",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, ∀ x : A, IN(f, EXTENSIONAL(s)) && !IN(x, s) → f(x) == ARB"),
      t1870,
    ),
  )
}

///|
/// EXTENSIONAL_EMPTY
fn step_416() -> Unit raise {
  let t1871 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1872 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_EXTENSIONAL"), thm_store.get("IN_SING"), thm_store.get("NOT_IN_EMPTY")]),
    ),
    t1871,
  )
  thm_store.set("EXTENSIONAL_EMPTY",
    @tactics.prove(@term_syntax.parse_term("(EXTENSIONAL : ((A) -> Bool, (A) -> B) -> Bool)({}) == {(x : A) => (ARB : B)}"), t1872),
  )
}

///|
/// EXTENSIONAL_UNIV
fn step_417() -> Unit raise {
  let t1873 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSIONAL"), thm_store.get("IN_UNIV"), thm_store.get("IN_ELIM_THM")]),
  )
  thm_store.set("EXTENSIONAL_UNIV",
    @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, EXTENSIONAL(UNIV, f)"), t1873),
  )
}

///|
/// EXTENSIONAL_EQ
fn step_418() -> Unit raise {
  let t1876 = @meson.asm_meson_tac(@list.List([thm_store.get("IN_EXTENSIONAL_UNDEFINED")]))
  let t1877 = @list.List([@simp.asm_simp_tac(@list.List([])), t1876])
  let t1875 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (s : (A) -> Bool))"))
  let t1874 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1878 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1874),
        @tactics.gen_tac,
      ),
      t1875,
    ),
    t1877,
  )
  thm_store.set("EXTENSIONAL_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, ∀ g : (A) -> B, IN(f, EXTENSIONAL(s)) && IN(g, EXTENSIONAL(s)) && (∀ x : A, IN(x, s) → f(x) == g(x)) → f == g"),
      t1878,
    ),
  )
}

///|
/// RESTRICTION
fn step_419() -> Unit raise {
  thm_store.set("RESTRICTION",
    @pair.new_definition(
      @term_syntax.parse_term("(RESTRICTION : ((A) -> Bool, (A) -> B, A) -> B)((s : (A) -> Bool), (f : (A) -> B), (x : A)) == (if IN(x, s) { f(x) } else { ARB })"),
    ),
  )
}

///|
/// RESTRICTION_THM
fn step_420() -> Unit raise {
  let t1879 = @simp.rewrite_tac(
    @list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RESTRICTION")]),
  )
  thm_store.set("RESTRICTION_THM",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, RESTRICTION(s, f) == ((x : A) => if IN(x, s) { f(x) } else { ARB })"),
      t1879,
    ),
  )
}

///|
/// RESTRICTION_DEFINED
fn step_421() -> Unit raise {
  let t1880 = @simp.simp_tac(@list.List([thm_store.get("RESTRICTION")]))
  thm_store.set("RESTRICTION_DEFINED",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, ∀ x : A, IN(x, s) → RESTRICTION(s, f, x) == f(x)"),
      t1880,
    ),
  )
}

///|
/// RESTRICTION_UNDEFINED
fn step_422() -> Unit raise {
  let t1881 = @simp.simp_tac(@list.List([thm_store.get("RESTRICTION")]))
  thm_store.set("RESTRICTION_UNDEFINED",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, ∀ x : A, !IN(x, s) → RESTRICTION(s, f, x) == ARB"),
      t1881,
    ),
  )
}

///|
/// RESTRICTION_EQ
fn step_423() -> Unit raise {
  let t1882 = @simp.simp_tac(@list.List([thm_store.get("RESTRICTION_DEFINED")]))
  thm_store.set("RESTRICTION_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, ∀ x : A, ∀ y : B, IN(x, s) && f(x) == y → RESTRICTION(s, f, x) == y"),
      t1882,
    ),
  )
}

///|
/// RESTRICTION_IN_EXTENSIONAL
fn step_424() -> Unit raise {
  let t1883 = @simp.simp_tac(@list.List([thm_store.get("IN_EXTENSIONAL"), thm_store.get("RESTRICTION")]))
  thm_store.set("RESTRICTION_IN_EXTENSIONAL",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, IN(RESTRICTION(s, f), EXTENSIONAL(s))"),
      t1883,
    ),
  )
}

///|
/// RESTRICTION_EXTENSION
fn step_425() -> Unit raise {
  let t1885 = @meson.meson_tac(@list.List([]))
  let t1884 = @simp.rewrite_tac(
    @list.List([thm_store.get("RESTRICTION"), @class.thm("FUN_EQ_THM")]),
  )
  let t1886 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1884),
    t1885,
  )
  thm_store.set("RESTRICTION_EXTENSION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, ∀ g : (A) -> B, (RESTRICTION(s, f) == RESTRICTION(s, g)) == (∀ x : A, IN(x, s) → f(x) == g(x))"),
      t1886,
    ),
  )
}

///|
/// RESTRICTION_FIXPOINT
fn step_426() -> Unit raise {
  let t1887 = @meson.meson_tac(@list.List([]))
  let t1888 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("IN_EXTENSIONAL"), @class.thm("FUN_EQ_THM"), thm_store.get("RESTRICTION")]),
    ),
    t1887,
  )
  thm_store.set("RESTRICTION_FIXPOINT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, (RESTRICTION(s, f) == f) == IN(f, EXTENSIONAL(s))"),
      t1888,
    ),
  )
}

///|
/// RESTRICTION_UNIV
fn step_427() -> Unit raise {
  let t1889 = @simp.rewrite_tac(
    @list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RESTRICTION"), thm_store.get("IN_UNIV")]),
  )
  thm_store.set("RESTRICTION_UNIV",
    @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, RESTRICTION(UNIV, f) == f"), t1889),
  )
}

///|
/// RESTRICTION_RESTRICTION
fn step_428() -> Unit raise {
  let t1890 = set_tac(@list.List([]))
  let t1891 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RESTRICTION")])),
    t1890,
  )
  thm_store.set("RESTRICTION_RESTRICTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ f : (A) -> B, SUBSET(s, t) → RESTRICTION(s, RESTRICTION(t, f)) == RESTRICTION(s, f)"),
      t1891,
    ),
  )
}

///|
/// RESTRICTION_IDEMP
fn step_429() -> Unit raise {
  let t1892 = @simp.rewrite_tac(
    @list.List([thm_store.get("RESTRICTION_FIXPOINT"), thm_store.get("RESTRICTION_IN_EXTENSIONAL")]),
  )
  thm_store.set("RESTRICTION_IDEMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, RESTRICTION(s, RESTRICTION(s, f)) == RESTRICTION(s, f)"),
      t1892,
    ),
  )
}

///|
/// IMAGE_RESTRICTION
fn step_430() -> Unit raise {
  let t1893 = set_tac(@list.List([]))
  let t1894 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE"), thm_store.get("RESTRICTION")])),
    t1893,
  )
  thm_store.set("IMAGE_RESTRICTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, t) → IMAGE(RESTRICTION(t, f), s) == IMAGE(f, s)"),
      t1894,
    ),
  )
}

///|
/// RESTRICTION_COMPOSE_RIGHT
fn step_431() -> Unit raise {
  let t1896 = set_tac(@list.List([]))
  let t1895 = @simp.simp_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE")]))
  let t1897 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_DEF"), thm_store.get("RESTRICTION")]),
      ),
      t1895,
    ),
    t1896,
  )
  thm_store.set("RESTRICTION_COMPOSE_RIGHT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (B) -> C, ∀ s : (A) -> Bool, RESTRICTION(s, o(g, RESTRICTION(s, f))) == RESTRICTION(s, o(g, f))"),
      t1897,
    ),
  )
}

///|
/// RESTRICTION_COMPOSE_LEFT
fn step_432() -> Unit raise {
  let t1899 = set_tac(@list.List([]))
  let t1898 = @simp.simp_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE")]))
  let t1900 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_DEF"), thm_store.get("RESTRICTION")]),
      ),
      t1898,
    ),
    t1899,
  )
  thm_store.set("RESTRICTION_COMPOSE_LEFT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (B) -> C, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, SUBSET(IMAGE(f, s), t) → RESTRICTION(s, o(RESTRICTION(t, g), f)) == RESTRICTION(s, o(g, f))"),
      t1900,
    ),
  )
}

///|
/// RESTRICTION_COMPOSE
fn step_433() -> Unit raise {
  let t1901 = @simp.simp_tac(
    @list.List([thm_store.get("RESTRICTION_COMPOSE_LEFT"), thm_store.get("RESTRICTION_COMPOSE_RIGHT")]),
  )
  thm_store.set("RESTRICTION_COMPOSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (B) -> C, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, SUBSET(IMAGE(f, s), t) → RESTRICTION(s, o(RESTRICTION(t, g), RESTRICTION(s, f))) == RESTRICTION(s, o(g, f))"),
      t1901,
    ),
  )
}

///|
/// RESTRICTION_UNIQUE
fn step_434() -> Unit raise {
  let t1902 = @meson.meson_tac(@list.List([]))
  let t1903 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        @class.thm("FUN_EQ_THM"),
        thm_store.get("RESTRICTION"),
        thm_store.get("EXTENSIONAL"),
        thm_store.get("IN_ELIM_THM"),
      ]),
    ),
    t1902,
  )
  thm_store.set("RESTRICTION_UNIQUE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, ∀ g : (A) -> B, (RESTRICTION(s, f) == g) == (EXTENSIONAL(s, g) && (∀ x : A, IN(x, s) → f(x) == g(x)))"),
      t1903,
    ),
  )
}

///|
/// RESTRICTION_UNIQUE_ALT
fn step_435() -> Unit raise {
  let t1904 = @meson.meson_tac(@list.List([]))
  let t1905 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        @class.thm("FUN_EQ_THM"),
        thm_store.get("RESTRICTION"),
        thm_store.get("EXTENSIONAL"),
        thm_store.get("IN_ELIM_THM"),
      ]),
    ),
    t1904,
  )
  thm_store.set("RESTRICTION_UNIQUE_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> B, ∀ g : (A) -> B, (f == RESTRICTION(s, g)) == (EXTENSIONAL(s, f) && (∀ x : A, IN(x, s) → f(x) == g(x)))"),
      t1905,
    ),
  )
}

///|
/// cartesian_product
fn step_436() -> Unit raise {
  thm_store.set("cartesian_product",
    @pair.new_definition(
      @term_syntax.parse_term("(cartesian_product : ((K) -> Bool, (K, A) -> Bool, (K) -> A) -> Bool)((k : (K) -> Bool), (s : (K, A) -> Bool)) == {(f : (K) -> A) | EXTENSIONAL(k, f) && (∀ i : K, IN(i, k) → IN(f(i), s(i)))}"),
    ),
  )
}

///|
/// IN_CARTESIAN_PRODUCT
fn step_437() -> Unit raise {
  let t1906 = @simp.rewrite_tac(
    @list.List([thm_store.get("cartesian_product"), thm_store.get("IN_ELIM_THM")]),
  )
  thm_store.set("IN_CARTESIAN_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ x : (K) -> A, IN(x, cartesian_product(k, s)) == (EXTENSIONAL(k, x) && (∀ i : K, IN(i, k) → IN(x(i), s(i))))"),
      t1906,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT
fn step_438() -> Unit raise {
  let t1910 = @meson.meson_tac(@list.List([thm_store.get("IN_SING")]))
  let t1909 = @simp.rewrite_tac(
    @list.List([thm_store.get("cartesian_product"), thm_store.get("IN_ELIM_THM"), thm_store.get("EXTENSIONAL")]),
  )
  let t1908 = @simp.gen_rewrite_tac(
    fn(
      x1907 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x1907
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t1911 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1908),
      t1909,
    ),
    t1910,
  )
  thm_store.set("CARTESIAN_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, cartesian_product(k, s) == {(f : (K) -> A) | ∀ i : K, IN(f(i), if IN(i, k) { s(i) } else { {ARB} })}"),
      t1911,
    ),
  )
}

///|
/// RESTRICTION_IN_CARTESIAN_PRODUCT
fn step_439() -> Unit raise {
  let t1912 = set_tac(@list.List([]))
  let t1913 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("RESTRICTION"),
        thm_store.get("cartesian_product"),
        thm_store.get("EXTENSIONAL"),
        thm_store.get("IN_ELIM_THM"),
      ]),
    ),
    t1912,
  )
  thm_store.set("RESTRICTION_IN_CARTESIAN_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ f : (K) -> A, IN(RESTRICTION(k, f), cartesian_product(k, s)) == (∀ i : K, IN(i, k) → IN(f(i), s(i)))"),
      t1913,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_AS_RESTRICTIONS
fn step_440() -> Unit raise {
  let t1920 = @meson.asm_meson_tac(@list.List([]))
  let t1919 = @simp.asm_rewrite_tac(
    @list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RESTRICTION")]),
  )
  let t1918 = @tactics.exists_tac(@term_syntax.parse_term("(x : (K) -> A)"))
  let t1917 = @simp.rewrite_tac(
    @list.List([thm_store.get("cartesian_product"), thm_store.get("IN_ELIM_THM"), thm_store.get("EXTENSIONAL")]),
  )
  let t1916 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : (K) -> A)"))
  let t1915 = @simp.rewrite_tac(
    @list.List([thm_store.get("RESTRICTION_IN_CARTESIAN_PRODUCT")]),
  )
  let t1914 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("SUBSET_ANTISYM_EQ")), thm_store.get("SUBSET"), thm_store.get("FORALL_IN_GSPEC")]),
  )
  let t1921 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1914),
                t1915,
              ),
              t1916,
            ),
            t1917,
          ),
          @tactics.strip_tac,
        ),
        t1918,
      ),
      t1919,
    ),
    t1920,
  )
  thm_store.set("CARTESIAN_PRODUCT_AS_RESTRICTIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, cartesian_product(k, s) == {RESTRICTION(k, f) | f : (K) -> A | ∀ i : K, IN(i, k) → IN(f(i), s(i))}"),
      t1921,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_EQ_EMPTY
fn step_441() -> Unit raise {
  let t1938 = @simp.simp_tac(@list.List([]))
  let t1937 = @simp.rewrite_tac(@list.List([thm_store.get("EXTENSIONAL"), thm_store.get("IN_ELIM_THM")]))
  let t1933 = @term_syntax.parse_term("(i : K) => if IN(i, (k : (K) -> Bool)) { (f : (K) -> A)(i) } else { ARB }")
  let t1936 = @tactics.first_x_assum(fn(
    x1935 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1934 : @kernel.Thm) => @bool.spec(t1933, x1934))(x1935))
  })
  let t1929 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (K) -> A)"))
  let t1928 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("NOT_IN_EMPTY")]))
  let t1927 = @simp.rewrite_tac(
    @list.List([
      @class.thm("SKOLEM_THM"),
      @class.thm("NOT_EXISTS_THM"),
      thm_store.get("cartesian_product"),
    ]),
  )
  let t1926 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("(∃ i : _, IN(i, (k : (_) -> Bool)) && (s : (_, _) -> Bool)(i) == {}) == !(∀ i : _, ∃ a : _, IN(i, k) → IN(a, s(i)))"),
      ),
    ]),
  )
  let t1925 = @simp.gen_rewrite_tac(
    fn(
      x1922 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1923 = @equal.land_conv(x1922)
      fn(x1924 : @kernel.Term) -> @kernel.Thm raise { s1923(x1924) }
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t1939 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.gen_tac),
                      t1925,
                    ),
                    t1926,
                  ),
                  t1927,
                ),
                t1928,
              ),
              @tactics.eq_tac,
            ),
            @tactics.disch_tac,
          ),
          t1929,
        ),
        t1936,
      ),
      t1937,
    ),
    t1938,
  )
  thm_store.set("CARTESIAN_PRODUCT_EQ_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, (cartesian_product(k, s) == {}) == (∃ i : K, IN(i, k) && s(i) == {})"),
      t1939,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_EMPTY
fn step_442() -> Unit raise {
  let t1941 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1940 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("IN_SING")]))
  let t1942 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([thm_store.get("CARTESIAN_PRODUCT"), thm_store.get("NOT_IN_EMPTY"), thm_store.get("EXTENSION")]),
      ),
      t1940,
    ),
    t1941,
  )
  thm_store.set("CARTESIAN_PRODUCT_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (K, A) -> Bool, cartesian_product({}, s) == {(i : K) => ARB}"),
      t1942,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_EQ_MEMBERS
fn step_443() -> Unit raise {
  let t1946 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN")]))
  let t1945 = @tactics.exists_tac(@term_syntax.parse_term("(k : (K) -> Bool)"))
  let t1944 = @tactics.match_mp_tac(thm_store.get("EXTENSIONAL_EQ"))
  let t1943 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1947 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([thm_store.get("cartesian_product"), thm_store.get("IN_ELIM_THM")])),
          t1943,
        ),
        t1944,
      ),
      t1945,
    ),
    t1946,
  )
  thm_store.set("CARTESIAN_PRODUCT_EQ_MEMBERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ x : (K) -> A, ∀ y : (K) -> A, IN(x, cartesian_product(k, s)) && IN(y, cartesian_product(k, s)) && (∀ i : K, IN(i, k) → x(i) == y(i)) → x == y"),
      t1947,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_EQ_MEMBERS_EQ
fn step_444() -> Unit raise {
  let t1948 = @meson.meson_tac(@list.List([thm_store.get("CARTESIAN_PRODUCT_EQ_MEMBERS")]))
  thm_store.set("CARTESIAN_PRODUCT_EQ_MEMBERS_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ x : (K) -> A, ∀ y : (K) -> A, IN(x, cartesian_product(k, s)) && IN(y, cartesian_product(k, s)) → (x == y) == (∀ i : K, IN(i, k) → x(i) == y(i))"),
      t1948,
    ),
  )
}

///|
/// SUBSET_CARTESIAN_PRODUCT
fn step_445() -> Unit raise {
  let t1976 = @meson.asm_meson_tac(@list.List([]))
  let t1975 = @simp.simp_tac(@list.List([]))
  let t1974 = @simp.rewrite_tac(@list.List([thm_store.get("EXTENSIONAL"), thm_store.get("IN_ELIM_THM")]))
  let t1970 = @term_syntax.parse_term("(j : K) => if IN(j, (k : (K) -> Bool)) { if j == (i : K) { (x : A) } else { (z : (K) -> A)(j) } } else { ARB }")
  let t1973 = @tactics.first_x_assum(fn(
    x1972 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x1971 : @kernel.Thm) => @bool.spec(t1970, x1971))(x1972))
  })
  let t1966 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t1965 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : K)"))
  let t1964 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : (K) -> A)"))
  let t1963 = @simp.rewrite_tac(
    @list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t1962 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("!(∃ i : _, IN(i, (k : (_) -> Bool)) && (s : (_, _) -> Bool)(i) == {}) == (∀ i : _, ∃ a : _, IN(i, k) → IN(a, s(i)))"),
      ),
    ]),
  )
  let t1959 = @simp.gen_rewrite_rule(
    fn(
      x1956 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1957 = @equal.rand_conv(x1956)
      fn(x1958 : @kernel.Term) -> @kernel.Thm raise { s1957(x1958) }
    },
    @list.List([thm_store.get("CARTESIAN_PRODUCT_EQ_EMPTY")]),
  )
  let t1961 = @tactics.first_x_assum(fn(
    x1960 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t1959(x1960))
  })
  let t1952 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t1951 = @simp.rewrite_tac(
    @list.List([thm_store.get("SUBSET"), thm_store.get("cartesian_product"), thm_store.get("IN_ELIM_THM")]),
  )
  let t1950 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EMPTY_SUBSET")]))
  let t1949 = @class.asm_cases_tac(
    @term_syntax.parse_term("cartesian_product((k : (K) -> Bool), (s : (K, A) -> Bool)) == {}"),
  )
  let t1977 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.thenl(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.repeat_tac(@tactics.gen_tac),
                                        t1949,
                                      ),
                                      t1950,
                                    ),
                                    t1951,
                                  ),
                                  @tactics.eq_tac,
                                ),
                                t1952,
                              ),
                              t1961,
                            ),
                            t1962,
                          ),
                          t1963,
                        ),
                        t1964,
                      ),
                      @tactics.disch_tac,
                    ),
                    @tactics.disch_tac,
                  ),
                  t1965,
                ),
                @tactics.disch_tac,
              ),
              t1966,
            ),
            @tactics.disch_tac,
          ),
          t1973,
        ),
        t1974,
      ),
      t1975,
    ),
    t1976,
  )
  thm_store.set("SUBSET_CARTESIAN_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ t : (K, A) -> Bool, SUBSET(cartesian_product(k, s), cartesian_product(k, t)) == (cartesian_product(k, s) == {} || (∀ i : K, IN(i, k) → SUBSET(s(i), t(i))))"),
      t1977,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_EQ
fn step_446() -> Unit raise {
  let t1984 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t1983 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("SUBSET_ANTISYM_EQ")), thm_store.get("SUBSET_CARTESIAN_PRODUCT")]),
  )
  let t1982 = @simp.asm_rewrite_tac(@list.List([]))
  let t1981 = @class.asm_cases_tac(
    @term_syntax.parse_term("cartesian_product((k : (K) -> Bool), (s : (K, A) -> Bool)) == {}"),
  )
  let t1980 = @simp.asm_rewrite_tac(@list.List([]))
  let t1985 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @class.asm_cases_tac(
              @term_syntax.parse_term("cartesian_product((k : (K) -> Bool), (t : (K, A) -> Bool)) == {}"),
            ),
            t1980,
          ),
          t1981,
        ),
        t1982,
      ),
      t1983,
    ),
    t1984,
  )
  let t1986 = @list.List([
    @simp.asm_simp_tac(
      @list.List([thm_store.get("cartesian_product"), thm_store.get("EXTENSION"), thm_store.get("IN_ELIM_THM")]),
    ),
    t1985,
  ])
  let t1979 = @simp.asm_rewrite_tac(@list.List([]))
  let t1978 = @class.asm_cases_tac(
    @term_syntax.parse_term("∀ i : K, IN(i, (k : (K) -> Bool)) → (s : (K, A) -> Bool)(i) == (t : (K, A) -> Bool)(i)"),
  )
  let t1987 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1978),
      t1979,
    ),
    t1986,
  )
  thm_store.set("CARTESIAN_PRODUCT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ t : (K, A) -> Bool, (cartesian_product(k, s) == cartesian_product(k, t)) == (cartesian_product(k, s) == {} && cartesian_product(k, t) == {} || (∀ i : K, IN(i, k) → s(i) == t(i)))"),
      t1987,
    ),
  )
}

///|
/// INTER_CARTESIAN_PRODUCT
fn step_447() -> Unit raise {
  let t1988 = set_tac(@list.List([]))
  let t1989 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("EXTENSION"), thm_store.get("cartesian_product"), thm_store.get("IN_INTER"), thm_store.get("IN_ELIM_THM")]),
    ),
    t1988,
  )
  thm_store.set("INTER_CARTESIAN_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ t : (K, A) -> Bool, INTER(cartesian_product(k, s), cartesian_product(k, t)) == cartesian_product(k, (i : K) => INTER(s(i), t(i)))"),
      t1989,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_UNIV
fn step_448() -> Unit raise {
  let t1990 = @simp.rewrite_tac(@list.List([thm_store.get("EXTENSIONAL_UNIV")]))
  let t1991 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_UNIV"), thm_store.get("cartesian_product"), thm_store.get("IN_ELIM_THM")]),
    ),
    t1990,
  )
  thm_store.set("CARTESIAN_PRODUCT_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("(cartesian_product : ((K) -> Bool, (K, A) -> Bool, (K) -> A) -> Bool)(UNIV, (i : K) => (UNIV : (A) -> Bool)) == (UNIV : ((K) -> A) -> Bool)"),
      t1991,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_SINGS
fn step_449() -> Unit raise {
  let t1994 = @meson.meson_tac(@list.List([]))
  let t1993 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t1992 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("EXTENSIONAL"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_SING")]),
  )
  let t1995 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([thm_store.get("cartesian_product"), thm_store.get("IN_SING")])),
        t1992,
      ),
      t1993,
    ),
    t1994,
  )
  thm_store.set("CARTESIAN_PRODUCT_SINGS",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ x : (K) -> A, EXTENSIONAL(k, x) → cartesian_product(k, (i : K) => {x(i)}) == {x}"),
      t1995,
    ),
  )
}

///|
/// CARTESIAN_PRODUCT_SINGS_GEN
fn step_450() -> Unit raise {
  let t1998 = @meson.meson_tac(@list.List([]))
  let t1997 = @simp.rewrite_tac(
    @list.List([@class.thm("FUN_EQ_THM"), thm_store.get("RESTRICTION")]),
  )
  let t1996 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("EXTENSIONAL"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_SING")]),
  )
  let t1999 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([thm_store.get("cartesian_product"), thm_store.get("IN_SING")])),
        t1996,
      ),
      t1997,
    ),
    t1998,
  )
  thm_store.set("CARTESIAN_PRODUCT_SINGS_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ x : (K) -> A, cartesian_product(k, (i : K) => {x(i)}) == {RESTRICTION(k, x)}"),
      t1999,
    ),
  )
}

///|
/// IMAGE_PROJECTION_CARTESIAN_PRODUCT
fn step_451() -> Unit raise {
  let t2020 = @meson.asm_meson_tac(@list.List([thm_store.get("IN_SING")]))
  let t2019 = @simp.asm_rewrite_tac(@list.List([]))
  let t2018 = @tactics.exists_tac(
    @term_syntax.parse_term("(j : K) => if j == (i : K) { (x : A) } else { if IN(j, (k : (K) -> Bool)) { (z : (K) -> A)(j) } else { ARB } }"),
  )
  let t2017 = @simp.rewrite_tac(@list.List([thm_store.get("IN_IMAGE"), thm_store.get("IN_ELIM_THM")]))
  let t2016 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : (K) -> A)"))
  let t2015 = @simp.rewrite_tac(
    @list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t2014 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("!(∃ i : _, IN(i, (k : (_) -> Bool)) && (s : (_, _) -> Bool)(i) == {}) == (∀ i : _, ∃ a : _, IN(i, k) → IN(a, s(i)))"),
      ),
    ]),
  )
  let t2011 = @simp.gen_rewrite_rule(
    fn(
      x2008 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2009 = @equal.rand_conv(x2008)
      fn(x2010 : @kernel.Term) -> @kernel.Thm raise { s2009(x2010) }
    },
    @list.List([thm_store.get("CARTESIAN_PRODUCT_EQ_EMPTY")]),
  )
  let t2013 = @tactics.first_x_assum(fn(
    x2012 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2011(x2012))
  })
  let t2004 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t2003 = @simp.simp_tac(
    @list.List([thm_store.get("CARTESIAN_PRODUCT"), thm_store.get("IN_ELIM_THM")]),
  )
  let t2002 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("SUBSET_ANTISYM_EQ")), thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE")]),
  )
  let t2001 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IMAGE_CLAUSES")]))
  let t2000 = @class.asm_cases_tac(
    @term_syntax.parse_term("cartesian_product((k : (K) -> Bool), (s : (K, A) -> Bool)) == {}"),
  )
  let t2021 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.repeat_tac(@tactics.gen_tac),
                                t2000,
                              ),
                              t2001,
                            ),
                            t2002,
                          ),
                          t2003,
                        ),
                        t2004,
                      ),
                      @tactics.disch_tac,
                    ),
                    t2013,
                  ),
                  t2014,
                ),
                t2015,
              ),
              t2016,
            ),
            @tactics.disch_tac,
          ),
          t2017,
        ),
        t2018,
      ),
      t2019,
    ),
    t2020,
  )
  thm_store.set("IMAGE_PROJECTION_CARTESIAN_PRODUCT",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ i : K, IMAGE((x : (K) -> A) => x(i), cartesian_product(k, s)) == (if cartesian_product(k, s) == {} { {} } else { if IN(i, k) { s(i) } else { {ARB} } })"),
      t2021,
    ),
  )
}

///|
/// FORALL_CARTESIAN_PRODUCT_ELEMENTS
fn step_452() -> Unit raise {
  let t2048 = @meson.asm_meson_tac(@list.List([]))
  let t2047 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EXTENSIONAL"), thm_store.get("IN_ELIM_THM")]))
  let t2042 = @term_syntax.parse_term("(i : K)")
  let t2043 = @list.List([
    @term_syntax.parse_term("(j : K) => if j == (i : K) { (x : A) } else { if IN(j, (k : (K) -> Bool)) { (z : (K) -> A)(j) } else { ARB } }"),
    t2042,
  ])
  let t2046 = @tactics.first_x_assum(fn(
    x2045 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2044 : @kernel.Thm) => @bool.specl(t2043, x2044))(x2045))
  })
  let t2037 = @term_syntax.parse_term("(x : A)")
  let t2038 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(i : K)"), t2037]),
  )
  let t2036 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : (K) -> A)"))
  let t2035 = @simp.rewrite_tac(
    @list.List([
      @class.thm("SKOLEM_THM"),
      @theorems.thm("LEFT_IMP_EXISTS_THM"),
      set_rule(
        @term_syntax.parse_term("!(∃ i : _, IN(i, (k : (_) -> Bool)) && (s : (_, _) -> Bool)(i) == {}) == (∀ i : _, ∃ x : _, IN(i, k) → IN(x, s(i)))"),
      ),
    ]),
  )
  let t2032 = @simp.gen_rewrite_rule(
    fn(
      x2029 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2030 = @equal.rand_conv(x2029)
      fn(x2031 : @kernel.Term) -> @kernel.Thm raise { s2030(x2031) }
    },
    @list.List([thm_store.get("CARTESIAN_PRODUCT_EQ_EMPTY")]),
  )
  let t2034 = @tactics.first_assum(fn(
    x2033 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2032(x2033))
  })
  let t2025 = @list.List([@tactics.disch_tac, @meson.meson_tac(@list.List([]))])
  let t2024 = @simp.rewrite_tac(
    @list.List([thm_store.get("cartesian_product"), thm_store.get("IN_ELIM_THM")]),
  )
  let t2023 = @simp.asm_rewrite_tac(@list.List([thm_store.get("NOT_IN_EMPTY")]))
  let t2022 = @class.asm_cases_tac(
    @term_syntax.parse_term("cartesian_product((k : (K) -> Bool), (s : (K, A) -> Bool)) == {}"),
  )
  let t2049 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.thenl(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.repeat_tac(@tactics.gen_tac),
                              t2022,
                            ),
                            t2023,
                          ),
                          t2024,
                        ),
                        @tactics.eq_tac,
                      ),
                      t2025,
                    ),
                    t2034,
                  ),
                  t2035,
                ),
                t2036,
              ),
              @tactics.disch_tac,
            ),
            t2038,
          ),
          @tactics.strip_tac,
        ),
        t2046,
      ),
      t2047,
    ),
    t2048,
  )
  thm_store.set("FORALL_CARTESIAN_PRODUCT_ELEMENTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (K, A) -> Bool, ∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, (∀ z : (K) -> A, ∀ i : K, IN(z, cartesian_product(k, s)) && IN(i, k) → P(i, z(i))) == (cartesian_product(k, s) == {} || (∀ i : K, ∀ x : A, IN(i, k) && IN(x, s(i)) → P(i, x)))"),
      t2049,
    ),
  )
}

///|
/// FORALL_CARTESIAN_PRODUCT_ELEMENTS_EQ
fn step_453() -> Unit raise {
  let t2050 = @simp.simp_tac(@list.List([thm_store.get("FORALL_CARTESIAN_PRODUCT_ELEMENTS")]))
  thm_store.set("FORALL_CARTESIAN_PRODUCT_ELEMENTS_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (K, A) -> Bool, ∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, !(cartesian_product(k, s) == {}) → (∀ i : K, ∀ x : A, IN(i, k) && IN(x, s(i)) → P(i, x)) == (∀ z : (K) -> A, ∀ i : K, IN(z, cartesian_product(k, s)) && IN(i, k) → P(i, z(i)))"),
      t2050,
    ),
  )
}

///|
/// EXISTS_CARTESIAN_PRODUCT_ELEMENT
fn step_454() -> Unit raise {
  let t2053 = @meson.meson_tac(@list.List([]))
  let t2052 = @simp.simp_tac(@list.List([thm_store.get("RESTRICTION")]))
  let t2051 = @simp.rewrite_tac(
    @list.List([thm_store.get("CARTESIAN_PRODUCT_AS_RESTRICTIONS"), thm_store.get("EXISTS_IN_GSPEC")]),
  )
  let t2054 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2051),
      t2052,
    ),
    t2053,
  )
  thm_store.set("EXISTS_CARTESIAN_PRODUCT_ELEMENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (K, A) -> Bool, ∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, (∃ z : (K) -> A, IN(z, cartesian_product(k, s)) && (∀ i : K, IN(i, k) → P(i, z(i)))) == (∀ i : K, IN(i, k) → (∃ x : A, IN(x, s(i)) && P(i, x)))"),
      t2054,
    ),
  )
}

///|
/// product_map
fn step_455() -> Unit raise {
  thm_store.set("product_map",
    @pair.new_definition(
      @term_syntax.parse_term("(product_map : ((K) -> Bool, (K, A) -> B, (K) -> A, K) -> B)((k : (K) -> Bool), (f : (K, A) -> B)) == ((x : (K) -> A) => RESTRICTION(k, (i : K) => f(i, x(i))))"),
    ),
  )
}

///|
/// PRODUCT_MAP_RESTRICTION
fn step_456() -> Unit raise {
  let t2055 = @simp.simp_tac(
    @list.List([
      thm_store.get("product_map"),
      thm_store.get("RESTRICTION"),
      @trivia.thm("o_THM"),
      @class.thm("FUN_EQ_THM"),
    ]),
  )
  thm_store.set("PRODUCT_MAP_RESTRICTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (K, A) -> B, ∀ k : (K) -> Bool, ∀ x : (K) -> A, product_map(k, f, RESTRICTION(k, x)) == RESTRICTION(k, (i : K) => f(i, x(i)))"),
      t2055,
    ),
  )
}

///|
/// IMAGE_PRODUCT_MAP
fn step_457() -> Unit raise {
  let t2064 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2063 = @simp.asm_rewrite_tac(@list.List([thm_store.get("RESTRICTION_EXTENSION")]))
  let t2062 = @simp.rewrite_tac(
    @list.List([thm_store.get("IN_IMAGE"), thm_store.get("RESTRICTION"), thm_store.get("IN_ELIM_THM")]),
  )
  let t2061 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (K) -> B)"))
  let t2060 = @simp.gen_rewrite_tac(
    fn(
      x2059 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x2059
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t2058 = @simp.rewrite_tac(
    @list.List([thm_store.get("product_map"), @equal.gsym(thm_store.get("IMAGE_o")), @trivia.thm("o_DEF")]),
  )
  let t2057 = @simp.once_rewrite_tac(@list.List([thm_store.get("SIMPLE_IMAGE_GEN")]))
  let t2056 = @simp.rewrite_tac(
    @list.List([thm_store.get("CARTESIAN_PRODUCT_AS_RESTRICTIONS")]),
  )
  let t2065 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.gen_tac),
                      t2056,
                    ),
                    t2057,
                  ),
                  t2058,
                ),
                t2060,
              ),
              t2061,
            ),
            t2062,
          ),
          @tactics.eq_tac,
        ),
        @tactics.strip_tac,
      ),
      t2063,
    ),
    t2064,
  )
  thm_store.set("IMAGE_PRODUCT_MAP",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (K, A) -> B, ∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, IMAGE(product_map(k, f), cartesian_product(k, s)) == cartesian_product(k, (i : K) => IMAGE(f(i), s(i)))"),
      t2065,
    ),
  )
}

///|
/// disjoint_union
fn step_458() -> Unit raise {
  thm_store.set("disjoint_union",
    @pair.new_definition(
      @term_syntax.parse_term("(disjoint_union : ((K) -> Bool, (K, A) -> Bool, (K, A)) -> Bool)((k : (K) -> Bool), (s : (K, A) -> Bool)) == {((i : K), (x : A)) | IN(i, k) && IN(x, s(i))}"),
    ),
  )
}

///|
/// SUBSET_DISJOINT_UNION
fn step_459() -> Unit raise {
  let t2067 = set_tac(@list.List([]))
  let t2066 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_PAIR_THM")]))
  let t2068 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([thm_store.get("SUBSET"), thm_store.get("disjoint_union"), thm_store.get("FORALL_IN_GSPEC")]),
      ),
      t2066,
    ),
    t2067,
  )
  thm_store.set("SUBSET_DISJOINT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ t : (K, A) -> Bool, SUBSET(disjoint_union(k, s), disjoint_union(k, t)) == (∀ i : K, IN(i, k) → SUBSET(s(i), t(i)))"),
      t2068,
    ),
  )
}

///|
/// DISJOINT_UNION_EQ
fn step_460() -> Unit raise {
  let t2069 = set_tac(@list.List([]))
  let t2070 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([@equal.gsym(thm_store.get("SUBSET_ANTISYM_EQ")), thm_store.get("SUBSET_DISJOINT_UNION")]),
    ),
    t2069,
  )
  thm_store.set("DISJOINT_UNION_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ t : (K, A) -> Bool, (disjoint_union(k, s) == disjoint_union(k, t)) == (∀ i : K, IN(i, k) → s(i) == t(i))"),
      t2070,
    ),
  )
}

///|
/// SUBSET_DISJOINT_UNION_EXISTS
fn step_461() -> Unit raise {
  let t2079 = set_tac(@list.List([]))
  let t2078 = @simp.rewrite_tac(
    @list.List([
      thm_store.get("disjoint_union"),
      @pair.thm("FORALL_PAIR_THM"),
      thm_store.get("IN_ELIM_PAIR_THM"),
    ]),
  )
  let t2077 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("EXTENSION")]))
  let t2076 = @tactics.pop_assum((x2073 : @kernel.Thm) => @tactics.mp_tac(x2073))
  let t2072 = @tactics.exists_tac(
    @term_syntax.parse_term("(i : K) => {(x : A) | IN((i, x), (u : ((K, A)) -> Bool))}"),
  )
  let t2071 = @list.List([
    @tactics.disch_tac,
    @meson.meson_tac(@list.List([thm_store.get("SUBSET_DISJOINT_UNION")])),
  ])
  let t2080 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.eq_tac,
              ),
              t2071,
            ),
            t2072,
          ),
          t2076,
        ),
        t2077,
      ),
      t2078,
    ),
    t2079,
  )
  thm_store.set("SUBSET_DISJOINT_UNION_EXISTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ u : ((K, A)) -> Bool, SUBSET(u, disjoint_union(k, s)) == (∃ t : (K, A) -> Bool, u == disjoint_union(k, t) && (∀ i : K, IN(i, k) → SUBSET(t(i), s(i))))"),
      t2080,
    ),
  )
}

///|
/// INTER_DISJOINT_UNION
fn step_462() -> Unit raise {
  let t2082 = @meson.meson_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t2081 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("disjoint_union"), thm_store.get("IN_INTER"), thm_store.get("IN_ELIM_THM")]),
  )
  let t2083 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2081),
    t2082,
  )
  thm_store.set("INTER_DISJOINT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ t : (K, A) -> Bool, INTER(disjoint_union(k, s), disjoint_union(k, t)) == disjoint_union(k, (i : K) => INTER(s(i), t(i)))"),
      t2083,
    ),
  )
}

///|
/// UNION_DISJOINT_UNION
fn step_463() -> Unit raise {
  let t2085 = @meson.meson_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t2084 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("disjoint_union"), thm_store.get("IN_UNION"), thm_store.get("IN_ELIM_THM")]),
  )
  let t2086 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2084),
    t2085,
  )
  thm_store.set("UNION_DISJOINT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ t : (K, A) -> Bool, UNION(disjoint_union(k, s), disjoint_union(k, t)) == disjoint_union(k, (i : K) => UNION(s(i), t(i)))"),
      t2086,
    ),
  )
}

///|
/// DISJOINT_UNION_EQ_EMPTY
fn step_464() -> Unit raise {
  let t2087 = set_tac(@list.List([]))
  let t2088 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("EXTENSION"),
        @pair.thm("FORALL_PAIR_THM"),
        thm_store.get("disjoint_union"),
        thm_store.get("IN_ELIM_PAIR_THM"),
        thm_store.get("NOT_IN_EMPTY"),
      ]),
    ),
    t2087,
  )
  thm_store.set("DISJOINT_UNION_EQ_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, (disjoint_union(k, s) == {}) == (∀ i : K, IN(i, k) → s(i) == {})"),
      t2088,
    ),
  )
}

///|
/// DISJOINT_DISJOINT_UNION
fn step_465() -> Unit raise {
  let t2089 = @simp.rewrite_tac(
    @list.List([thm_store.get("DISJOINT"), thm_store.get("INTER_DISJOINT_UNION"), thm_store.get("DISJOINT_UNION_EQ_EMPTY")]),
  )
  let t2090 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2089)
  thm_store.set("DISJOINT_DISJOINT_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ k : (K) -> Bool, ∀ s : (K, A) -> Bool, ∀ t : (K, A) -> Bool, DISJOINT(disjoint_union(k, s), disjoint_union(k, t)) == (∀ i : K, IN(i, k) → DISJOINT(s(i), t(i)))"),
      t2090,
    ),
  )
}

///|
/// HAS_SIZE_FUNSPACE
fn step_466() -> Unit raise {
  let t2150 = @meson.asm_meson_tac(@list.List([]))
  let t2146 = @term_syntax.parse_term("(x : A)")
  let t2149 = @tactics.first_x_assum(fn(
    x2148 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2147 : @kernel.Thm) => @bool.spec(t2146, x2147))(x2148))
  })
  let t2151 = @tactics.then_tac(
    @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : A)")), t2149),
    t2150,
  )
  let t2142 = @simp.rewrite_tac(@list.List([]))
  let t2139 = @term_syntax.parse_term("(a : A)")
  let t2152 = @list.List([
    @tactics.then_tac(
      @tactics.first_x_assum(fn(
        x2141 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.mp_tac)(((x2140 : @kernel.Thm) => @bool.spec(t2139, x2140))(x2141))
      }),
      t2142,
    ),
    t2151,
  ])
  let t2135 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2134 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2133 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t2132 = @simp.rewrite_tac(
    @list.List([
      @simp.once_rewrite_rule(@list.List([@theorems.thm("CONJ_SYM")]))(
        @theorems.thm("UNWIND_THM1"),
      ),
    ]),
  )
  let t2131 = @simp.rewrite_tac(
    @list.List([
      @pair.thm("FORALL_PAIR_THM"),
      thm_store.get("IN_ELIM_THM"),
      @pair.thm("PAIR_EQ"),
      @theorems.thm("CONJ_ASSOC"),
    ]),
  )
  let t2130 = @simp.asm_simp_tac(@list.List([@arith.thm("EXP"), thm_store.get("HAS_SIZE_PRODUCT")]))
  let t2129 = @tactics.match_mp_tac(thm_store.get("HAS_SIZE_IMAGE_INJ"))
  let t2125 = @meson.asm_meson_tac(@list.List([]))
  let t2124 = @simp.asm_rewrite_tac(@list.List([]))
  let t2123 = @tactics.x_choose_then(@term_syntax.parse_term("(g : (A) -> B)"))(
    @tactics.strip_assume_tac,
  )
  let t2126 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.disch_then(
        @tactics.x_choose_then(@term_syntax.parse_term("(b : B)"))(t2123),
      ),
      t2124,
    ),
    t2125,
  )
  let t2122 = @meson.asm_meson_tac(@list.List([]))
  let t2121 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2120 = @term_syntax.parse_term("(x : A) => if IN(x, (s : (A) -> Bool)) { (f : (A) -> B)(x) } else { (d : B) }")
  let t2127 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.strip_tac,
          @tactics.map_every(
            @tactics.exists_tac,
            @list.List([@term_syntax.parse_term("(f : (A) -> B)((a : A))"), t2120]),
          ),
        ),
        t2121,
      ),
      t2122,
    ),
    t2126,
  ])
  let t2116 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t2115 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (A) -> B)"))
  let t2114 = @simp.rewrite_tac(
    @list.List([
      @pair.thm("PAIR_EQ"),
      @theorems.thm("CONJ_ASSOC"),
      @simp.once_rewrite_rule(@list.List([@theorems.thm("CONJ_SYM")]))(
        @theorems.thm("UNWIND_THM1"),
      ),
    ]),
  )
  let t2128 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.rewrite_tac(
                @list.List([
                  thm_store.get("EXTENSION"),
                  thm_store.get("IN_IMAGE"),
                  @pair.thm("FORALL_PAIR_THM"),
                  thm_store.get("IN_ELIM_THM"),
                  @pair.thm("EXISTS_PAIR_THM"),
                ]),
              ),
              t2114,
            ),
            t2115,
          ),
          t2116,
        ),
        @tactics.eq_tac,
      ),
      t2127,
    ),
    @tactics.all_tac,
  ])
  let t2113 = @tactics.subgoal_then(
    @term_syntax.parse_term("{(f : (A) -> B) | (∀ x : A, IN(x, INSERT((a : A), (s : (A) -> Bool))) → IN(f(x), (t : (B) -> Bool))) && (∀ x : A, !IN(x, INSERT(a, s)) → f(x) == (d : B))} == IMAGE(fn { (b, g) => (x : A) => if x == a { b } else { g(x) } }, {((b : B), (g : (A) -> B)) | IN(b, t) && IN(g, {(f : (A) -> B) | (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : A, !IN(x, s) → f(x) == d)})})"),
    (x2110 : @kernel.Thm) => @tactics.subst1_tac(x2110),
  )
  let t2109 = @simp.asm_rewrite_tac(@list.List([]))
  let t2105 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t2108 = @tactics.first_x_assum(fn(
    x2107 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2106 : @kernel.Thm) => @bool.spec(t2105, x2106))(x2107))
  })
  let t2099 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t2100 = @term_syntax.parse_term("(a : A)")
  let t2101 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(s0 : (A) -> Bool)"), t2100, t2099]),
  )
  let t2097 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("LEFT_IMP_EXISTS_THM"),
      @theorems.thm("LEFT_AND_EXISTS_THM"),
    ]),
  )
  let t2096 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2095 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_SING")]),
  )
  let t2094 = @tactics.exists_tac(@term_syntax.parse_term("(x : A) => (d : B)"))
  let t2093 = @tactics.conv_tac(has_size_conv)
  let t2092 = @simp.asm_rewrite_tac(@list.List([thm_store.get("NOT_IN_EMPTY"), @arith.thm("EXP")]))
  let t2098 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2092),
            t2093,
          ),
          t2094,
        ),
        t2095,
      ),
      t2096,
    ),
    t2097,
  ])
  let t2091 = @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE_CLAUSES")]))
  let t2153 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.thenl(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.thenl(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.then_tac(
                                            @tactics.then_tac(
                                              @tactics.gen_tac, @tactics.gen_tac,
                                            ),
                                            @tactics.gen_tac,
                                          ),
                                          @nums.induct_tac,
                                        ),
                                        t2091,
                                      ),
                                      t2098,
                                    ),
                                    t2101,
                                  ),
                                  @tactics.strip_tac,
                                ),
                                t2108,
                              ),
                              t2109,
                            ),
                            @tactics.strip_tac,
                          ),
                          t2113,
                        ),
                        t2128,
                      ),
                      t2129,
                    ),
                    t2130,
                  ),
                  t2131,
                ),
                t2132,
              ),
              t2133,
            ),
            t2134,
          ),
          t2135,
        ),
        @tactics.strip_tac,
      ),
      @tactics.conj_tac,
    ),
    t2152,
  )
  thm_store.set("HAS_SIZE_FUNSPACE",
    @tactics.prove(
      @term_syntax.parse_term("∀ d : B, ∀ n : Num, ∀ t : (B) -> Bool, ∀ m : Num, ∀ s : (A) -> Bool, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE({(f : (A) -> B) | (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : A, !IN(x, s) → f(x) == d)}, EXP(n, m))"),
      t2153,
    ),
  )
}

///|
/// CARD_FUNSPACE
fn step_467() -> Unit raise {
  let t2154 = @meson.meson_tac(@list.List([thm_store.get("HAS_SIZE_FUNSPACE"), thm_store.get("HAS_SIZE")]))
  thm_store.set("CARD_FUNSPACE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) → CARD({(f : (A) -> B) | (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : A, !IN(x, s) → f(x) == (d : B))}) == EXP(CARD(t), CARD(s))"),
      t2154,
    ),
  )
}

///|
/// FINITE_FUNSPACE
fn step_468() -> Unit raise {
  let t2155 = @meson.meson_tac(@list.List([thm_store.get("HAS_SIZE_FUNSPACE"), thm_store.get("HAS_SIZE")]))
  thm_store.set("FINITE_FUNSPACE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) → FINITE({(f : (A) -> B) | (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : A, !IN(x, s) → f(x) == (d : B))})"),
      t2155,
    ),
  )
}

///|
/// HAS_SIZE_FUNSPACE_UNIV
fn step_469() -> Unit raise {
  let t2162 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIV"), thm_store.get("UNIV_GSPEC")]))
  let t2159 = @drule.match_mp(thm_store.get("HAS_SIZE_FUNSPACE"))
  let t2161 = @tactics.disch_then(fn(
    x2160 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2159(x2160))
  })
  let t2163 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2161),
    t2162,
  )
  thm_store.set("HAS_SIZE_FUNSPACE_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("∀ m : Num, ∀ n : Num, (HAS_SIZE : ((A) -> Bool, Num) -> Bool)((UNIV : (A) -> Bool), m) && (HAS_SIZE : ((B) -> Bool, Num) -> Bool)((UNIV : (B) -> Bool), n) → (HAS_SIZE : (((A) -> B) -> Bool, Num) -> Bool)((UNIV : ((A) -> B) -> Bool), EXP(n, m))"),
      t2163,
    ),
  )
}

///|
/// CARD_FUNSPACE_UNIV
fn step_470() -> Unit raise {
  let t2164 = @meson.meson_tac(
    @list.List([thm_store.get("HAS_SIZE_FUNSPACE_UNIV"), thm_store.get("HAS_SIZE")]),
  )
  thm_store.set("CARD_FUNSPACE_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("(FINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) && (FINITE : ((B) -> Bool) -> Bool)((UNIV : (B) -> Bool)) → (CARD : (((A) -> B) -> Bool) -> Num)((UNIV : ((A) -> B) -> Bool)) == EXP((CARD : ((B) -> Bool) -> Num)((UNIV : (B) -> Bool)), (CARD : ((A) -> Bool) -> Num)((UNIV : (A) -> Bool)))"),
      t2164,
    ),
  )
}

///|
/// FINITE_FUNSPACE_UNIV
fn step_471() -> Unit raise {
  let t2165 = @meson.meson_tac(
    @list.List([thm_store.get("HAS_SIZE_FUNSPACE_UNIV"), thm_store.get("HAS_SIZE")]),
  )
  thm_store.set("FINITE_FUNSPACE_UNIV",
    @tactics.prove(
      @term_syntax.parse_term("(FINITE : ((A) -> Bool) -> Bool)((UNIV : (A) -> Bool)) && (FINITE : ((B) -> Bool) -> Bool)((UNIV : (B) -> Bool)) → (FINITE : (((A) -> B) -> Bool) -> Bool)((UNIV : ((A) -> B) -> Bool))"),
      t2165,
    ),
  )
}

///|
/// HAS_SIZE_BOOL
fn step_472() -> Unit raise {
  let t2170 = @simp.simp_tac(
    @list.List([
      thm_store.get("HAS_SIZE"),
      thm_store.get("CARD_CLAUSES"),
      thm_store.get("FINITE_INSERT"),
      thm_store.get("FINITE_EMPTY"),
      @calc_num.thm("ARITH"),
      thm_store.get("IN_SING"),
      thm_store.get("NOT_IN_EMPTY"),
    ]),
  )
  let t2169 = @tactics.conv_tac(@class.taut)
  let t2171 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_UNIV"), thm_store.get("IN_INSERT")])),
      t2169,
    ),
    t2170,
  ])
  let t2172 = @tactics.thenl(
    @tactics.subgoal_then(@term_syntax.parse_term("UNIV == {false, true}"), (x2166 : @kernel.Thm) => @tactics.subst1_tac(x2166)),
    t2171,
  )
  thm_store.set("HAS_SIZE_BOOL",
    @tactics.prove(@term_syntax.parse_term("(HAS_SIZE : ((Bool) -> Bool, Num) -> Bool)((UNIV : (Bool) -> Bool), 2)"), t2172),
  )
}

///|
/// CARD_BOOL
fn step_473() -> Unit raise {
  let t2173 = @meson.meson_tac(@list.List([thm_store.get("HAS_SIZE_BOOL"), thm_store.get("HAS_SIZE")]))
  thm_store.set("CARD_BOOL", @tactics.prove(@term_syntax.parse_term("(CARD : ((Bool) -> Bool) -> Num)((UNIV : (Bool) -> Bool)) == 2"), t2173))
}

///|
/// FINITE_BOOL
fn step_474() -> Unit raise {
  let t2174 = @meson.meson_tac(@list.List([thm_store.get("HAS_SIZE_BOOL"), thm_store.get("HAS_SIZE")]))
  thm_store.set("FINITE_BOOL", @tactics.prove(@term_syntax.parse_term("(FINITE : ((Bool) -> Bool) -> Bool)((UNIV : (Bool) -> Bool))"), t2174))
}

///|
/// HAS_SIZE_POWERSET
fn step_475() -> Unit raise {
  let t2187 = @tactics.conv_tac(@class.taut)
  let t2186 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_UNIV"), thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY")]),
  )
  let t2184 = @term_syntax.parse_term("false")
  let t2185 = @tactics.map_every(
    @tactics.exists_tac,
    @list.List([@term_syntax.parse_term("true"), t2184]),
  )
  let t2180 = @tactics.conv_tac(has_size_conv)
  let t2179 = @simp.asm_rewrite_tac(@list.List([]))
  let t2188 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("HAS_SIZE_FUNSPACE")), t2179),
          t2180,
        ),
        t2185,
      ),
      t2186,
    ),
    t2187,
  )
  let t2189 = @list.List([
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("EXTENSION"),
        thm_store.get("IN_ELIM_THM"),
        thm_store.get("IN_UNIV"),
        thm_store.get("SUBSET"),
        thm_store.get("IN"),
        @class.thm("CONTRAPOS_THM"),
      ]),
    ),
    t2188,
  ])
  let t2178 = @tactics.subgoal_then(
    @term_syntax.parse_term("{(t : (A) -> Bool) | SUBSET(t, (s : (A) -> Bool))} == {(f : (A) -> Bool) | (∀ x : A, IN(x, s) → IN(f(x), UNIV)) && (∀ x : A, !IN(x, s) → f(x) == false)}"),
    (x2175 : @kernel.Thm) => @tactics.subst1_tac(x2175),
  )
  let t2190 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2178),
    t2189,
  )
  thm_store.set("HAS_SIZE_POWERSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ n : Num, HAS_SIZE(s, n) → HAS_SIZE({(t : (A) -> Bool) | SUBSET(t, s)}, EXP(2, n))"),
      t2190,
    ),
  )
}

///|
/// CARD_POWERSET
fn step_476() -> Unit raise {
  let t2191 = @meson.meson_tac(@list.List([thm_store.get("HAS_SIZE_POWERSET"), thm_store.get("HAS_SIZE")]))
  thm_store.set("CARD_POWERSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → CARD({(t : (A) -> Bool) | SUBSET(t, s)}) == EXP(2, CARD(s))"),
      t2191,
    ),
  )
}

///|
/// FINITE_POWERSET
fn step_477() -> Unit raise {
  let t2192 = @meson.meson_tac(@list.List([thm_store.get("HAS_SIZE_POWERSET"), thm_store.get("HAS_SIZE")]))
  thm_store.set("FINITE_POWERSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → FINITE({(t : (A) -> Bool) | SUBSET(t, s)})"),
      t2192,
    ),
  )
}

///|
/// FINITE_POWERSET_EQ
fn step_478() -> Unit raise {
  let t2202 = set_tac(@list.List([]))
  let t2201 = @tactics.match_mp_tac(thm_store.get("FINITE_IMAGE_INJ_EQ"))
  let t2203 = @tactics.then_tac(
    @tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), t2201),
    t2202,
  )
  let t2200 = @simp.simp_tac(
    @list.List([thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_SING")]),
  )
  let t2198 = @drule.match_mp(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t2204 = @list.List([
    @tactics.then_tac(
      @tactics.first_x_assum(fn(
        x2199 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        @tactics.match_mp_tac(t2198(x2199))
      }),
      t2200,
    ),
    t2203,
  ])
  let t2197 = @tactics.subgoal_then(
    @term_syntax.parse_term("FINITE(IMAGE((x : A) => {x}, (s : (A) -> Bool)))"),
    (x2194 : @kernel.Thm) => @tactics.mp_tac(x2194),
  )
  let t2193 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_POWERSET")]))
  let t2205 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
          t2193,
        ),
        @tactics.disch_tac,
      ),
      t2197,
    ),
    t2204,
  )
  thm_store.set("FINITE_POWERSET_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE({(t : (A) -> Bool) | SUBSET(t, s)}) == FINITE(s)"),
      t2205,
    ),
  )
}

///|
/// FINITE_RESTRICTED_SUBSETS
fn step_479() -> Unit raise {
  let t2209 = set_tac(@list.List([]))
  let t2208 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_POWERSET")]))
  let t2207 = @tactics.exists_tac(
    @term_syntax.parse_term("{(t : (A) -> Bool) | SUBSET(t, (s : (A) -> Bool))}"),
  )
  let t2206 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t2210 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2206),
        t2207,
      ),
      t2208,
    ),
    t2209,
  )
  thm_store.set("FINITE_RESTRICTED_SUBSETS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, FINITE(s) → FINITE({(t : (A) -> Bool) | SUBSET(t, s) && P(t)})"),
      t2210,
    ),
  )
}

///|
/// FINITE_UNIONS
fn step_480() -> Unit raise {
  let t2224 = set_tac(@list.List([]))
  let t2223 = @tactics.match_mp_tac(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t2222 = @simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM")]))
  let t2221 = @tactics.pop_assum((x2218 : @kernel.Thm) => @tactics.mp_tac(x2218))
  let t2215 = @drule.match_mp(thm_store.get("FINITE_POWERSET"))
  let t2217 = @tactics.disch_then(fn(
    x2216 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2215(x2216))
  })
  let t2211 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_FINITE_UNIONS")]))
  let t2225 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.gen_tac,
                @class.asm_cases_tac(
                  @term_syntax.parse_term("FINITE((s : ((A) -> Bool) -> Bool))"),
                ),
              ),
              t2211,
            ),
            t2217,
          ),
          t2221,
        ),
        t2222,
      ),
      t2223,
    ),
    t2224,
  )
  thm_store.set("FINITE_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, FINITE(UNIONS(s)) == (FINITE(s) && (∀ t : (A) -> Bool, IN(t, s) → FINITE(t)))"),
      t2225,
    ),
  )
}

///|
/// FINITE_CARD_LE_UNIONS
fn step_481() -> Unit raise {
  let t2231 = @simp.asm_rewrite_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t2230 = @tactics.match_mp_tac(thm_store.get("CARD_UNIONS_LE"))
  let t2229 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("SIMPLE_IMAGE")), @arith.thm("LE_MULT_RCANCEL")]),
  )
  let t2227 = @term_syntax.parse_term("CARD((s : (A) -> Bool)) * (n : Num)")
  let t2228 = @tactics.trans_tac(@arith.thm("LE_TRANS"))(t2227)
  let t2226 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("FINITE_UNIONS"),
      thm_store.get("FORALL_IN_GSPEC"),
      thm_store.get("FINITE_IMAGE"),
      thm_store.get("SIMPLE_IMAGE"),
    ]),
  )
  let t2232 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2226),
          t2228,
        ),
        t2229,
      ),
      t2230,
    ),
    t2231,
  )
  thm_store.set("FINITE_CARD_LE_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A, B) -> Bool, ∀ m : Num, ∀ n : Num, (∀ x : A, IN(x, s) → FINITE(t(x)) && CARD(t(x)) <= n) && FINITE(s) && CARD(s) <= m → FINITE(UNIONS({t((x : A)) | IN(x, s)})) && CARD(UNIONS({t((x : A)) | IN(x, s)})) <= m * n"),
      t2232,
    ),
  )
}

///|
/// POWERSET_CLAUSES
fn step_482() -> Unit raise {
  let t2245 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2244 = @tactics.exists_tac(@term_syntax.parse_term("DELETE((s : (A) -> Bool), (a : A))"))
  let t2243 = @list.List([
    @tactics.all_tac,
    @tactics.asm_tac(set_tac)(@list.List([])),
  ])
  let t2242 = @class.asm_cases_tac(@term_syntax.parse_term("IN((a : A), (s : (A) -> Bool))"))
  let t2241 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t2240 = @list.List([@tactics.all_tac, set_tac(@list.List([]))])
  let t2239 = @simp.rewrite_tac(
    @list.List([thm_store.get("IN_ELIM_THM"), thm_store.get("IN_UNION"), thm_store.get("IN_IMAGE")]),
  )
  let t2238 = @simp.rewrite_tac(
    @list.List([thm_store.get("FORALL_IN_IMAGE"), thm_store.get("FORALL_IN_GSPEC")]),
  )
  let t2237 = @simp.once_rewrite_tac(@list.List([thm_store.get("SUBSET")]))
  let t2236 = @simp.rewrite_tac(@list.List([thm_store.get("UNION_SUBSET")]))
  let t2235 = @tactics.match_mp_tac(thm_store.get("SUBSET_ANTISYM"))
  let t2233 = @term_syntax.parse_term("(t : (A) -> Bool)")
  let t2234 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(a : A)"), t2233]),
  )
  let t2246 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.thenl(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @simp.rewrite_tac(
                                  @list.List([
                                    thm_store.get("SUBSET_INSERT_DELETE"),
                                    thm_store.get("SUBSET_EMPTY"),
                                    thm_store.get("SING_GSPEC"),
                                  ]),
                                ),
                                t2234,
                              ),
                              t2235,
                            ),
                            t2236,
                          ),
                          t2237,
                        ),
                        t2238,
                      ),
                      t2239,
                    ),
                    @tactics.conj_tac,
                  ),
                  t2240,
                ),
                t2241,
              ),
              t2242,
            ),
            t2243,
          ),
          @tactics.strip_tac,
        ),
        @tactics.disj2_tac,
      ),
      t2244,
    ),
    t2245,
  )
  thm_store.set("POWERSET_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("{(s : (A) -> Bool) | SUBSET(s, {})} == {{}} && (∀ a : A, ∀ t : (A) -> Bool, {(s : (A) -> Bool) | SUBSET(s, INSERT(a, t))} == UNION({(s : (A) -> Bool) | SUBSET(s, t)}, IMAGE((s : (A) -> Bool) => INSERT(a, s), {(s : (A) -> Bool) | SUBSET(s, t)})))"),
      t2246,
    ),
  )
}

///|
/// FINITE_IMAGE_INFINITE
fn step_483() -> Unit raise {
  let t2257 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("FINITE_UNIONS"),
      thm_store.get("SIMPLE_IMAGE"),
      thm_store.get("FINITE_IMAGE"),
      thm_store.get("FORALL_IN_IMAGE"),
    ]),
  )
  let t2255 = set_tac(@list.List([]))
  let t2256 = @list.List([
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("UNIONS_GSPEC")])), t2255),
    @tactics.all_tac,
  ])
  let t2254 = @tactics.subgoal_then(
    @term_syntax.parse_term("(s : (A) -> Bool) == UNIONS({{(x : A) | IN(x, s) && (f : (A) -> B)(x) == y} | y : B | IN(y, IMAGE(f, s))})"),
    (x2251 : @kernel.Thm) => @tactics.subst1_tac(x2251),
  )
  let t2250 = @simp.rewrite_tac(
    @list.List([
      @class.thm("NOT_EXISTS_THM"),
      thm_store.get("INFINITE"),
      @class.taut(@term_syntax.parse_term("!((p : Bool) && (q : Bool)) == (p → !q)")),
    ]),
  )
  let t2249 = @simp.gen_rewrite_tac(
    fn(
      x2248 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x2248
    },
    @list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]),
  )
  let t2247 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ_ALT")]))
  let t2258 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2247),
                @tactics.disch_tac,
              ),
              t2249,
            ),
            t2250,
          ),
          @tactics.disch_tac,
        ),
        t2254,
      ),
      t2256,
    ),
    t2257,
  )
  thm_store.set("FINITE_IMAGE_INFINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, INFINITE(s) && FINITE(IMAGE(f, s)) → (∃ a : A, IN(a, s) && INFINITE({(x : A) | IN(x, s) && f(x) == f(a)}))"),
      t2258,
    ),
  )
}

///|
/// FINITE_RESTRICTED_POWERSET
fn step_484() -> Unit raise {
  let t2277 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_1")]))
  let t2276 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("SING_SUBSET"), thm_store.get("FINITE_SING"), thm_store.get("CARD_SING")]),
  )
  let t2275 = @tactics.match_mp_tac(thm_store.get("CHOOSE_SUBSET_BETWEEN"))
  let t2274 = @simp.once_rewrite_tac(
    @list.List([
      set_rule(@term_syntax.parse_term("((P : Bool) && IN((x : _), (t : (_) -> Bool))) == (SUBSET({x}, t) && P)")),
    ]),
  )
  let t2273 = @simp.rewrite_tac(@list.List([thm_store.get("UNIONS_GSPEC"), thm_store.get("IN_ELIM_THM")]))
  let t2272 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t2278 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @simp.gen_rewrite_tac(
                  fn(
                    x2271 : (@kernel.Term) -> @kernel.Thm raise,
                  ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                    x2271
                  },
                  @list.List([thm_store.get("SUBSET")]),
                ),
                t2272,
              ),
              @tactics.disch_tac,
            ),
            t2273,
          ),
          t2274,
        ),
        t2275,
      ),
      t2276,
    ),
    t2277,
  )
  let t2270 = @simp.simp_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t2279 = @list.List([
    @tactics.then_tac(
      @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_UNIONS"), thm_store.get("FORALL_IN_GSPEC")])),
      t2270,
    ),
    t2278,
  ])
  let t2269 = @tactics.exists_tac(
    @term_syntax.parse_term("UNIONS({(t : (A) -> Bool) | SUBSET(t, (s : (A) -> Bool)) && HAS_SIZE(t, (n : Num))})"),
  )
  let t2268 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t2267 = @list.List([
    @tactics.all_tac,
    @simp.asm_rewrite_tac(@list.List([])),
  ])
  let t2280 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.disch_tac,
              @tactics.subgoal_then(@term_syntax.parse_term("FINITE((s : (A) -> Bool))"), (x2264 : @kernel.Thm) => @tactics.mp_tac(x2264)),
            ),
            t2267,
          ),
          t2268,
        ),
        t2269,
      ),
      @tactics.conj_tac,
    ),
    t2279,
  )
  let t2263 = @simp.asm_simp_tac(
    @list.List([thm_store.get("FINITE_RESTRICT"), thm_store.get("FINITE_POWERSET")]),
  )
  let t2281 = @list.List([
    @tactics.then_tac(
      @simp.once_rewrite_tac(
        @list.List([
          set_rule(
            @term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)} == {(x : _) | IN(x, {(y : _) | P(y)}) && Q(x)}"),
          ),
        ]),
      ),
      t2263,
    ),
    t2280,
  ])
  let t2262 = @simp.asm_rewrite_tac(@list.List([]))
  let t2282 = @tactics.thenl(
    @tactics.then_tac(
      @class.asm_cases_tac(@term_syntax.parse_term("FINITE((s : (A) -> Bool))")),
      t2262,
    ),
    t2281,
  )
  let t2261 = @simp.rewrite_tac(@list.List([thm_store.get("SING_GSPEC"), thm_store.get("FINITE_SING")]))
  let t2283 = @list.List([
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([
          thm_store.get("HAS_SIZE_0"),
          set_rule(@term_syntax.parse_term("(SUBSET((t : (_) -> Bool), (s : (_) -> Bool)) && t == {}) == (t == {})")),
        ]),
      ),
      t2261,
    ),
    t2282,
  ])
  let t2260 = @simp.asm_rewrite_tac(@list.List([]))
  let t2259 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t2284 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2259),
      t2260,
    ),
    t2283,
  )
  thm_store.set("FINITE_RESTRICTED_POWERSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ n : Num, FINITE({(t : (A) -> Bool) | SUBSET(t, s) && HAS_SIZE(t, n)}) == (FINITE(s) || n == 0)"),
      t2284,
    ),
  )
}

///|
/// FINITE_RESTRICTED_FUNSPACE
fn step_485() -> Unit raise {
  let t2302 = @simp.asm_rewrite_tac(@list.List([]))
  let t2301 = @class.asm_cases_tac(@term_syntax.parse_term("(f : (A) -> B)((x : A)) == (k : (A) -> B)(x)"))
  let t2300 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(@theorems.thm("CONJ_ASSOC")),
      @theorems.thm("UNWIND_THM1"),
      @theorems.thm("UNWIND_THM2"),
    ]),
  )
  let t2299 = @simp.rewrite_tac(
    @list.List([thm_store.get("IN_IMAGE"), thm_store.get("IN_ELIM_THM"), @pair.thm("PAIR_EQ")]),
  )
  let t2298 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t2297 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2295 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2296 = @list.List([
    @tactics.all_tac,
    @tactics.then_tac(
      @simp.rewrite_tac(
        @list.List([thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_CROSS")]),
      ),
      t2295,
    ),
  ])
  let t2294 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_IMAGE")]))
  let t2293 = @tactics.exists_tac(
    @term_syntax.parse_term("IMAGE((x : A) => (x, (f : (A) -> B)(x)), {(x : A) | !(f(x) == (k : (A) -> B)(x))})"),
  )
  let t2292 = @simp.rewrite_tac(@list.List([thm_store.get("IN_IMAGE"), thm_store.get("IN_ELIM_THM")]))
  let t2291 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (A) -> B)"))
  let t2290 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_IN_GSPEC")]))
  let t2289 = @simp.gen_rewrite_tac(
    fn(
      x2288 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x2288
    },
    @list.List([thm_store.get("SUBSET")]),
  )
  let t2287 = @simp.asm_simp_tac(
    @list.List([thm_store.get("FINITE_POWERSET"), thm_store.get("FINITE_CROSS"), thm_store.get("FINITE_IMAGE")]),
  )
  let t2286 = @tactics.exists_tac(
    @term_syntax.parse_term("IMAGE((u : ((A, B)) -> Bool) => (x : A) => if (∃ y : B, IN((x, y), u)) { select((y : B) => IN((x, y), u)) } else { (k : (A) -> B)(x) }, {(u : ((A, B)) -> Bool) | SUBSET(u, CROSS((s : (A) -> Bool), (t : (B) -> Bool)))})"),
  )
  let t2285 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t2303 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.repeat_tac(@tactics.strip_tac),
                                      t2285,
                                    ),
                                    t2286,
                                  ),
                                  t2287,
                                ),
                                t2289,
                              ),
                              t2290,
                            ),
                            t2291,
                          ),
                          @tactics.strip_tac,
                        ),
                        t2292,
                      ),
                      t2293,
                    ),
                    t2294,
                  ),
                  @tactics.conj_tac,
                ),
                t2296,
              ),
              t2297,
            ),
            t2298,
          ),
          t2299,
        ),
        t2300,
      ),
      t2301,
    ),
    t2302,
  )
  thm_store.set("FINITE_RESTRICTED_FUNSPACE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ k : (A) -> B, FINITE(s) && FINITE(t) → FINITE({(f : (A) -> B) | SUBSET(IMAGE(f, s), t) && SUBSET({(x : A) | !(f(x) == k(x))}, s)})"),
      t2303,
    ),
  )
}

///|
/// NUMSEG_CLAUSES_LT
fn step_486() -> Unit raise {
  let t2304 = set_tac(@list.List([]))
  let t2305 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@arith.thm("LT")])),
    t2304,
  )
  thm_store.set("NUMSEG_CLAUSES_LT",
    @tactics.prove(
      @term_syntax.parse_term("{(i : Num) | i < 0} == {} && (∀ k : Num, {(i : Num) | i < SUC(k)} == INSERT(k, {(i : Num) | i < k}))"),
      t2305,
    ),
  )
}

///|
/// HAS_SIZE_NUMSEG_LT
fn step_487() -> Unit raise {
  let t2306 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("NUMSEG_CLAUSES_LT"),
      thm_store.get("FINITE_EMPTY"),
      thm_store.get("CARD_CLAUSES"),
      thm_store.get("FINITE_INSERT"),
      thm_store.get("IN_ELIM_THM"),
      @arith.thm("LT_REFL"),
    ]),
  )
  let t2307 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE")])),
      @nums.induct_tac,
    ),
    t2306,
  )
  thm_store.set("HAS_SIZE_NUMSEG_LT",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, HAS_SIZE({(m : Num) | m < n}, n)"), t2307),
  )
}

///|
/// CARD_NUMSEG_LT
fn step_488() -> Unit raise {
  let t2308 = @simp.rewrite_tac(
    @list.List([
      @simp.rewrite_rule(@list.List([thm_store.get("HAS_SIZE")]))(thm_store.get("HAS_SIZE_NUMSEG_LT")),
    ]),
  )
  thm_store.set("CARD_NUMSEG_LT",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, CARD({(m : Num) | m < n}) == n"), t2308),
  )
}

///|
/// FINITE_NUMSEG_LT
fn step_489() -> Unit raise {
  let t2309 = @simp.rewrite_tac(
    @list.List([
      @simp.rewrite_rule(@list.List([thm_store.get("HAS_SIZE")]))(thm_store.get("HAS_SIZE_NUMSEG_LT")),
    ]),
  )
  thm_store.set("FINITE_NUMSEG_LT",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, FINITE({(m : Num) | m < n})"), t2309),
  )
}

///|
/// NUMSEG_CLAUSES_LE
fn step_490() -> Unit raise {
  let t2310 = set_tac(@list.List([]))
  let t2311 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@arith.thm("LE")])),
    t2310,
  )
  thm_store.set("NUMSEG_CLAUSES_LE",
    @tactics.prove(
      @term_syntax.parse_term("{(i : Num) | i <= 0} == {0} && (∀ k : Num, {(i : Num) | i <= SUC(k)} == INSERT(SUC(k), {(i : Num) | i <= k}))"),
      t2311,
    ),
  )
}

///|
/// HAS_SIZE_NUMSEG_LE
fn step_491() -> Unit raise {
  let t2312 = @simp.rewrite_tac(
    @list.List([
      @equal.gsym(@arith.thm("LT_SUC_LE")),
      thm_store.get("HAS_SIZE_NUMSEG_LT"),
      @arith.thm("ADD1"),
    ]),
  )
  thm_store.set("HAS_SIZE_NUMSEG_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ n : Num, HAS_SIZE({(m : Num) | m <= n}, n + 1)"),
      t2312,
    ),
  )
}

///|
/// FINITE_NUMSEG_LE
fn step_492() -> Unit raise {
  let t2313 = @simp.rewrite_tac(
    @list.List([
      @simp.rewrite_rule(@list.List([thm_store.get("HAS_SIZE")]))(thm_store.get("HAS_SIZE_NUMSEG_LE")),
    ]),
  )
  thm_store.set("FINITE_NUMSEG_LE",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, FINITE({(m : Num) | m <= n})"), t2313),
  )
}

///|
/// CARD_NUMSEG_LE
fn step_493() -> Unit raise {
  let t2314 = @simp.rewrite_tac(
    @list.List([
      @simp.rewrite_rule(@list.List([thm_store.get("HAS_SIZE")]))(thm_store.get("HAS_SIZE_NUMSEG_LE")),
    ]),
  )
  thm_store.set("CARD_NUMSEG_LE",
    @tactics.prove(@term_syntax.parse_term("∀ n : Num, CARD({(m : Num) | m <= n}) == n + 1"), t2314),
  )
}

///|
/// num_FINITE
fn step_494() -> Unit raise {
  let t2324 = @simp.asm_simp_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_ELIM_THM")]))
  let t2323 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_NUMSEG_LE")]))
  let t2322 = @tactics.exists_tac(@term_syntax.parse_term("{(m : Num) | m <= (n : Num)}"))
  let t2321 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t2319 = @term_syntax.parse_term("(n : Num)")
  let t2325 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.disch_then((x2320 : @kernel.Thm) => {
            @tactics.x_choose_tac(t2319, x2320)
          }),
          t2321,
        ),
        t2322,
      ),
      t2323,
    ),
    t2324,
  )
  let t2318 = @meson.meson_tac(
    @list.List([@arith.thm("LE_CASES"), @arith.thm("LE_TRANS")]),
  )
  let t2317 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY")]))
  let t2316 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t2315 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t2326 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.spec_tac(@term_syntax.parse_term("(s : (Num) -> Bool)"), t2315),
          t2316,
        ),
        t2317,
      ),
      t2318,
    ),
    t2325,
  ])
  let t2327 = @tactics.thenl(
    @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
    t2326,
  )
  thm_store.set("num_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, FINITE(s) == (∃ a : Num, ∀ x : Num, IN(x, s) → x <= a)"),
      t2327,
    ),
  )
}

///|
/// num_FINITE_AVOID
fn step_495() -> Unit raise {
  let t2328 = @meson.meson_tac(
    @list.List([thm_store.get("num_FINITE"), @arith.thm("LT"), @arith.thm("NOT_LT")]),
  )
  thm_store.set("num_FINITE_AVOID",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, FINITE(s) → (∃ a : Num, !IN(a, s))"),
      t2328,
    ),
  )
}

///|
/// num_INFINITE_EQ
fn step_496() -> Unit raise {
  let t2329 = @meson.meson_tac(
    @list.List([@arith.thm("NOT_LE"), @arith.thm("LT_IMP_LE"), @arith.thm("LE_SUC_LT")]),
  )
  let t2330 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @simp.rewrite_tac(@list.List([thm_store.get("INFINITE"), thm_store.get("num_FINITE")])),
    ),
    t2329,
  )
  thm_store.set("num_INFINITE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, INFINITE(s) == (∀ N : Num, ∃ n : Num, N <= n && IN(n, s))"),
      t2330,
    ),
  )
}

///|
/// num_INFINITE
fn step_497() -> Unit raise {
  let t2331 = @meson.meson_tac(@list.List([thm_store.get("num_FINITE_AVOID"), thm_store.get("IN_UNIV")]))
  let t2332 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INFINITE")])),
    t2331,
  )
  thm_store.set("num_INFINITE",
    @tactics.prove(@term_syntax.parse_term("(INFINITE : ((Num) -> Bool) -> Bool)((UNIV : (Num) -> Bool))"), t2332),
  )
}

///|
/// string_INFINITE
fn step_498() -> Unit raise {
  let t2345 = @meson.meson_tac(@list.List([@lists.thm("LENGTH_REPLICATE")]))
  let t2344 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_UNIV"), thm_store.get("IN_IMAGE")]),
  )
  let t2343 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t2340 = @drule.match_mp(thm_store.get("FINITE_IMAGE"))
  let t2337 = @term_syntax.parse_term("(LENGTH : (List[Char]) -> Num)")
  let t2342 = @tactics.disch_then(fn(
    x2341 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (fn(
      x2339 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x2338 : @kernel.Thm) => @bool.ispec(t2337, x2338))(x2339))
    })(t2340(x2341))
  })
  let t2333 = @simp.rewrite_tac(
    @list.List([thm_store.get("INFINITE"), @class.thm("CONTRAPOS_THM")]),
  )
  let t2346 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.mp_tac(thm_store.get("num_INFINITE")), t2333),
            t2342,
          ),
          t2343,
        ),
        @tactics.ap_term_tac,
      ),
      t2344,
    ),
    t2345,
  )
  thm_store.set("string_INFINITE",
    @tactics.prove(@term_syntax.parse_term("(INFINITE : ((List[Char]) -> Bool) -> Bool)((UNIV : (List[Char]) -> Bool))"), t2346),
  )
}

///|
/// FINITE_REAL_INTERVAL
fn step_499() -> Unit raise {
  let t2429 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EMPTY_GSPEC"), thm_store.get("FINITE_EMPTY")]))
  let t2428 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) <= (a : Real)"))
  let t2427 = @simp.asm_rewrite_tac(
    @list.List([
      thm_store.get("FINITE_UNION"),
      set_rule(
        @term_syntax.parse_term("{(x : _) | (p : (_) -> Bool)(x) || (q : (_) -> Bool)(x)} == UNION({(x : _) | p(x)}, {(x : _) | q(x)})"),
      ),
    ]),
  )
  let t2419 = @simp.asm_simp_tac(
    @list.List([
      @calc_rat.real_arith(
        @term_syntax.parse_term("!((b : Real) == (a : Real)) → (a <= (x : Real) && x <= b) == (a < x && x < b || !(b <= a) && x == a || !(b <= a) && x == b)"),
      ),
    ]),
  )
  let t2418 = @simp.asm_simp_tac(
    @list.List([
      @realax.thm("REAL_LE_ANTISYM"),
      @realax.thm("REAL_LE_REFL"),
      thm_store.get("SING_GSPEC"),
      thm_store.get("FINITE_SING"),
    ]),
  )
  let t2420 = @tactics.then_tac(
    @tactics.then_tac(
      @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) == (a : Real)")),
      t2418,
    ),
    t2419,
  )
  let t2421 = @simp.rewrite_tac(
    @list.List([
      @calc_rat.real_arith(
        @term_syntax.parse_term("((a : Real) < (x : Real) && x <= (b : Real)) == (a < x && x < b || !(b <= a) && x == b)"),
      ),
    ]),
  )
  let t2422 = @simp.rewrite_tac(
    @list.List([
      @calc_rat.real_arith(
        @term_syntax.parse_term("((a : Real) <= (x : Real) && x < (b : Real)) == (a < x && x < b || !(b <= a) && x == a)"),
      ),
    ]),
  )
  let t2417 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_ELIM_THM")]))
  let t2415 = @drule.match_mp(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t2412 = @term_syntax.parse_term("{(x : Real) | (b : Real) - real_of_num(1) < x && x < b}")
  let t2423 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.disch_then(fn(
        x2416 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (fn(
          x2414 : @kernel.Thm,
        ) -> @tactics.Tactic raise {
          (@tactics.mp_tac)(((x2413 : @kernel.Thm) => @bool.spec(t2412, x2413))(x2414))
        })(t2415(x2416))
      }),
      t2417,
    ),
    @calc_rat.real_arith_tac,
  )
  let t2408 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_ELIM_THM")]))
  let t2406 = @drule.match_mp(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t2403 = @term_syntax.parse_term("{(x : Real) | (b : Real) - real_of_num(1) < x && x < b}")
  let t2424 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.disch_then(fn(
        x2407 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (fn(
          x2405 : @kernel.Thm,
        ) -> @tactics.Tactic raise {
          (@tactics.mp_tac)(((x2404 : @kernel.Thm) => @bool.spec(t2403, x2404))(x2405))
        })(t2406(x2407))
      }),
      t2408,
    ),
    @calc_rat.real_arith_tac,
  )
  let t2399 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_ELIM_THM")]))
  let t2397 = @drule.match_mp(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t2394 = @term_syntax.parse_term("{(x : Real) | (a : Real) < x && x < a + real_of_num(1)}")
  let t2425 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.disch_then(fn(
        x2398 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (fn(
          x2396 : @kernel.Thm,
        ) -> @tactics.Tactic raise {
          (@tactics.mp_tac)(((x2395 : @kernel.Thm) => @bool.spec(t2394, x2395))(x2396))
        })(t2397(x2398))
      }),
      t2399,
    ),
    @calc_rat.real_arith_tac,
  )
  let t2390 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_ELIM_THM")]))
  let t2388 = @drule.match_mp(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t2385 = @term_syntax.parse_term("{(x : Real) | (a : Real) < x && x < a + real_of_num(1)}")
  let t2426 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.disch_then(fn(
          x2389 : @kernel.Thm,
        ) -> @tactics.Tactic raise {
          (fn(
            x2387 : @kernel.Thm,
          ) -> @tactics.Tactic raise {
            (@tactics.mp_tac)(((x2386 : @kernel.Thm) => @bool.spec(t2385, x2386))(x2387))
          })(t2388(x2389))
        }),
        t2390,
      ),
      @calc_rat.real_arith_tac,
    ),
    t2425,
    t2424,
    t2423,
    t2422,
    t2421,
    t2420,
  ])
  let t2381 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2380 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2379 = @simp.asm_rewrite_tac(@list.List([]))
  let t2377 = @simp.asm_simp_tac(
    @list.List([
      @realax.thm("REAL_OF_NUM_EQ"),
      @calc_rat.real_field(
        @term_syntax.parse_term("(a : Real) < (b : Real) → (a + (b - a) / (real_of_num((n : Num)) + real_of_num(2)) == a + (b - a) / (real_of_num((m : Num)) + real_of_num(2))) == (real_of_num(n) == real_of_num(m))"),
      ),
    ]),
  )
  let t2376 = @tactics.match_mp_tac(thm_store.get("FINITE_IMAGE_INJ_EQ"))
  let t2375 = @tactics.conv_tac(@equal.sym_conv)
  let t2374 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t2373 = @simp.rewrite_tac(@list.List([thm_store.get("INFINITE")]))
  let t2372 = @tactics.mp_tac(thm_store.get("num_INFINITE"))
  let t2371 = @simp.asm_simp_tac(
    @list.List([
      @realarith.thm("REAL_SUB_LT"),
      @real.thm("REAL_LT_MUL"),
      @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(1)")),
    ]),
  )
  let t2370 = @simp.rewrite_tac(
    @list.List([
      @calc_rat.real_arith(
        @term_syntax.parse_term("((x : Real) < x * ((n : Real) + real_of_num(2))) == (real_of_num(0) < x * (n + real_of_num(1)))"),
      ),
    ]),
  )
  let t2369 = @simp.asm_simp_tac(
    @list.List([
      @real.thm("REAL_LT_DIV"),
      @realarith.thm("REAL_SUB_LT"),
      @real.thm("REAL_LT_LDIV_EQ"),
      @class.thm("NOT_IMP"),
      @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(2)")),
    ]),
  )
  let t2368 = @simp.simp_tac(
    @list.List([
      @real.thm("REAL_LT_ADDR"),
      @calc_rat.real_arith(
        @term_syntax.parse_term("((a : Real) + (x : Real) / (y : Real) < (b : Real)) == (x / y < b - a)"),
      ),
    ]),
  )
  let t2367 = @simp.rewrite_tac(
    @list.List([thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE"), thm_store.get("IN_UNIV"), thm_store.get("IN_ELIM_THM")]),
  )
  let t2363 = @term_syntax.parse_term("IMAGE((n : Num) => (a : Real) + ((b : Real) - a) / (real_of_num(n) + real_of_num(2)), UNIV)")
  let t2366 = @tactics.disch_then(fn(
    x2365 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2364 : @kernel.Thm) => @bool.spec(t2363, x2364))(x2365))
  })
  let t2357 = @drule.match_mp(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t2359 = @tactics.disch_then(fn(
    x2358 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2357(x2358))
  })
  let t2353 = @simp.rewrite_tac(@list.List([thm_store.get("EMPTY_GSPEC"), thm_store.get("FINITE_EMPTY")]))
  let t2352 = @simp.asm_simp_tac(
    @list.List([
      @calc_rat.real_arith(
        @term_syntax.parse_term("!((a : Real) < (b : Real)) → !(a < (x : Real) && x < b)"),
      ),
    ]),
  )
  let t2351 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) < (b : Real)"))
  let t2350 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]),
  )
  let t2378 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.repeat_tac(@tactics.gen_tac),
                                        t2350,
                                      ),
                                      t2351,
                                    ),
                                    t2352,
                                  ),
                                  t2353,
                                ),
                                t2359,
                              ),
                              t2366,
                            ),
                            t2367,
                          ),
                          t2368,
                        ),
                        t2369,
                      ),
                      t2370,
                    ),
                    t2371,
                  ),
                  t2372,
                ),
                t2373,
              ),
              t2374,
            ),
            @tactics.ap_term_tac,
          ),
          t2375,
        ),
        t2376,
      ),
      t2377,
    ),
    @tactics.all_tac,
  ])
  let t2430 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.thenl(
                  @tactics.subgoal_then(
                    @term_syntax.parse_term("∀ a : Real, ∀ b : Real, FINITE({(x : Real) | a < x && x < b}) == (b <= a)"),
                    (x2347 : @kernel.Thm) => @tactics.assume_tac(x2347),
                  ),
                  t2378,
                ),
                t2379,
              ),
              t2380,
            ),
            t2381,
          ),
          t2426,
        ),
        t2427,
      ),
      t2428,
    ),
    t2429,
  )
  thm_store.set("FINITE_REAL_INTERVAL",
    @tactics.prove(
      @term_syntax.parse_term("(∀ a : Real, !FINITE({(x : Real) | a < x})) && (∀ a : Real, !FINITE({(x : Real) | a <= x})) && (∀ b : Real, !FINITE({(x : Real) | x < b})) && (∀ b : Real, !FINITE({(x : Real) | x <= b})) && (∀ a : Real, ∀ b : Real, FINITE({(x : Real) | a < x && x < b}) == (b <= a)) && (∀ a : Real, ∀ b : Real, FINITE({(x : Real) | a <= x && x < b}) == (b <= a)) && (∀ a : Real, ∀ b : Real, FINITE({(x : Real) | a < x && x <= b}) == (b <= a)) && (∀ a : Real, ∀ b : Real, FINITE({(x : Real) | a <= x && x <= b}) == (b <= a))"),
      t2430,
    ),
  )
}

///|
/// real_INFINITE
fn step_500() -> Unit raise {
  let t2440 = @simp.rewrite_tac(
    @list.List([thm_store.get("FINITE_REAL_INTERVAL"), thm_store.get("SUBSET_UNIV")]),
  )
  let t2437 = @drule.match_mp(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("FINITE_SUBSET")),
  )
  let t2434 = @term_syntax.parse_term("{(x : Real) | real_of_num(0) <= x}")
  let t2439 = @tactics.disch_then(fn(
    x2438 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (fn(
      x2436 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x2435 : @kernel.Thm) => @bool.spec(t2434, x2435))(x2436))
    })(t2437(x2438))
  })
  let t2441 = @tactics.then_tac(
    @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("INFINITE")])), t2439),
    t2440,
  )
  thm_store.set("real_INFINITE",
    @tactics.prove(@term_syntax.parse_term("(INFINITE : ((Real) -> Bool) -> Bool)((UNIV : (Real) -> Bool))"), t2441),
  )
}

///|
/// HAS_SIZE_INDEX
fn step_501() -> Unit raise {
  let t2481 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_REFL"), thm_store.get("IN_DELETE")]))
  let t2480 = @simp.asm_simp_tac(@list.List([]))
  let t2479 = @class.asm_cases_tac(@term_syntax.parse_term("(a : A) == (x : A)"))
  let t2478 = @tactics.conv_tac(@equal.once_depth_conv(@class.cond_elim_conv))
  let t2477 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_DELETE")]))
  let t2473 = @term_syntax.parse_term("(x : A)")
  let t2476 = @tactics.first_x_assum(fn(
    x2475 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2474 : @kernel.Thm) => @bool.spec(t2473, x2474))(x2475))
  })
  let t2469 = @simp.asm_rewrite_tac(@list.List([]))
  let t2468 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t2466 = @meson.asm_meson_tac(@list.List([thm_store.get("IN_DELETE")]))
  let t2467 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([]))),
        @class.cond_cases_tac,
      ),
      t2466,
    ),
    @tactics.all_tac,
  ])
  let t2465 = @tactics.exists_tac(
    @term_syntax.parse_term("(m : Num) => if m < (n : Num) { (f : (Num) -> A)(m) } else { (a : A) }"),
  )
  let t2464 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(f : (Num) -> A)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t2463 = @simp.asm_rewrite_tac(@list.List([]))
  let t2459 = @term_syntax.parse_term("DELETE((s : (A) -> Bool), (a : A))")
  let t2462 = @tactics.first_x_assum(fn(
    x2461 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2460 : @kernel.Thm) => @bool.spec(t2459, x2460))(x2461))
  })
  let t2455 = @simp.asm_rewrite_tac(@list.List([]))
  let t2451 = @term_syntax.parse_term("(a : A)")
  let t2446 = @term_syntax.parse_term("(a : A)")
  let t2454 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x2447 : @kernel.Thm) => @tactics.x_choose_tac(t2446, x2447),
      fn(
        x2453 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.mp_tac)(((x2452 : @kernel.Thm) => @bool.spec(t2451, x2452))(x2453))
      },
    ),
  )
  let t2445 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM")]))
  let t2444 = @simp.rewrite_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("NOT_IN_EMPTY")]))
  let t2443 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t2442 = @simp.simp_tac(
    @list.List([thm_store.get("HAS_SIZE_0"), thm_store.get("HAS_SIZE_SUC"), @arith.thm("LT"), thm_store.get("NOT_IN_EMPTY")]),
  )
  let t2482 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.thenl(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.then_tac(
                                            @tactics.then_tac(
                                              @tactics.then_tac(
                                                @simp.once_rewrite_tac(
                                                  @list.List([
                                                    @theorems.thm("SWAP_FORALL_THM"),
                                                  ]),
                                                ),
                                                @nums.induct_tac,
                                              ),
                                              t2442,
                                            ),
                                            t2443,
                                          ),
                                          t2444,
                                        ),
                                        t2445,
                                      ),
                                      t2454,
                                    ),
                                    t2455,
                                  ),
                                  @tactics.disch_tac,
                                ),
                                t2462,
                              ),
                              t2463,
                            ),
                            t2464,
                          ),
                          t2465,
                        ),
                        @tactics.conj_tac,
                      ),
                      t2467,
                    ),
                    t2468,
                  ),
                  @tactics.disch_tac,
                ),
                t2469,
              ),
              t2476,
            ),
            t2477,
          ),
          t2478,
        ),
        t2479,
      ),
      t2480,
    ),
    t2481,
  )
  thm_store.set("HAS_SIZE_INDEX",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ n : Num, HAS_SIZE(s, n) → (∃ f : (Num) -> A, (∀ m : Num, m < n → IN(f(m), s)) && (∀ x : A, IN(x, s) → existsunique((m : Num) => m < n && f(m) == x)))"),
      t2482,
    ),
  )
}

///|
/// INFINITE_ENUMERATE
fn step_502() -> Unit raise {
  let t2534 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_0")]))
  let t2532 = @equal.gsym(@arith.thm("NOT_LT"))
  let t2533 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@arith.thm("LE_ANTISYM")), t2532]),
  )
  let t2535 = @tactics.then_tac(
    @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t2533),
    t2534,
  )
  let t2531 = @meson.asm_meson_tac(
    @list.List([
      @arith.thm("NOT_LE"),
      @int.arith_rule(@term_syntax.parse_term("((r : Num) < (p : Num)) == (r + 1 <= p)")),
    ]),
  )
  let t2529 = @equal.gsym(@arith.thm("NOT_LT"))
  let t2530 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@arith.thm("LE_ANTISYM")), t2529]),
  )
  let t2527 = @tactics.exists_tac(@term_syntax.parse_term("SUC((q : Num))"))
  let t2528 = @list.List([@meson.asm_meson_tac(@list.List([])), t2527])
  let t2525 = @tactics.choose_then((x2522 : @kernel.Thm) => @tactics.subst_all_tac(x2522))
  let t2526 = @tactics.subgoal_then(
    @term_syntax.parse_term("∃ q : Num, (p : Num) == (r : (Num) -> Num)(q)"),
    t2525,
  )
  let t2521 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(p : Num)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t2520 = @list.List([
    @meson.meson_tac(@list.List([@arith.thm("LT_IMP_LE")])),
    @tactics.all_tac,
  ])
  let t2519 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("(p : Bool) && ((q : Bool) → (r : Bool)) → p == q → r")),
  )
  let t2518 = @simp.asm_rewrite_tac(@list.List([]))
  let t2536 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.mp_tac(
                        @bool.spec(
                          @term_syntax.parse_term("(m : Num) => m < (n : Num) && IN(m, (s : (Num) -> Bool))"),
                          @arith.thm("num_MAX"),
                        ),
                      ),
                      t2518,
                    ),
                    t2519,
                  ),
                  @tactics.conj_tac,
                ),
                t2520,
              ),
              t2521,
            ),
            t2526,
          ),
          t2528,
        ),
        t2530,
      ),
      t2531,
    ),
    t2535,
  ])
  let t2517 = @class.asm_cases_tac(
    @term_syntax.parse_term("∃ m : Num, m < (n : Num) && IN(m, (s : (Num) -> Bool))"),
  )
  let t2516 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2515 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2514 = @tactics.match_mp_tac(@arith.thm("num_WF"))
  let t2513 = @list.List([
    @tactics.then_tac(@nums.induct_tac, @meson.asm_meson_tac(@list.List([]))),
    @tactics.all_tac,
  ])
  let t2512 = @simp.rewrite_tac(@list.List([thm_store.get("IN_IMAGE"), thm_store.get("IN_UNIV")]))
  let t2511 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("SUBSET_ANTISYM_EQ")), thm_store.get("FORALL_IN_IMAGE"), thm_store.get("SUBSET")]),
  )
  let t2509 = @meson.asm_meson_tac(
    @list.List([
      @int.arith_rule(@term_syntax.parse_term("(m : Num) <= (n : Num) && n + 1 <= (p : Num) → m < p")),
      @arith.thm("LE_LT"),
    ]),
  )
  let t2508 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LT")]))
  let t2510 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.gen_tac, @nums.induct_tac),
        t2508,
      ),
      t2509,
    ),
    @tactics.disch_tac,
  ])
  let t2507 = @tactics.match_mp_tac(
    @class.taut(@term_syntax.parse_term("(p : Bool) && (p → (q : Bool)) → p && q")),
  )
  let t2506 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : (Num) -> Num)"))
  let t2505 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2502 = @term_syntax.parse_term("(f : (Num) -> Num)(0) == (next : (Num) -> Num)(0) && (∀ n : Num, f(SUC(n)) == next(f(n) + 1))")
  let t2503 = @recursion.prove_recursive_functions_exist(@nums.thm("num_RECURSION"))
  let t2504 = (@tactics.mp_tac)(t2503(t2502))
  let t2498 = @tactics.x_gen_tac(@term_syntax.parse_term("(next : (Num) -> Num)"))
  let t2497 = @simp.rewrite_tac(
    @list.List([
      @class.taut(@term_syntax.parse_term("((p : Bool) → !((q : Bool) && (r : Bool))) == (q && p → !r)")),
    ]),
  )
  let t2496 = @simp.rewrite_tac(
    @list.List([
      @class.thm("SKOLEM_THM"),
      @theorems.thm("LEFT_IMP_EXISTS_THM"),
      @theorems.thm("FORALL_AND_THM"),
    ]),
  )
  let t2494 = @simp.gen_rewrite_tac(
    fn(
      x2493 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x2487 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2488 = @equal.land_conv(x2487)
        fn(x2489 : @kernel.Term) -> @kernel.Thm raise { s2488(x2489) }
      })(
        (fn(
          x2490 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2491 = @equal.binder_conv(x2490)
          fn(x2492 : @kernel.Term) -> @kernel.Thm raise { s2491(x2492) }
        })(x2493),
      )
    },
    @list.List([@arith.thm("num_WOP")]),
  )
  let t2495 = @list.List([
    @meson.asm_meson_tac(
      @list.List([thm_store.get("INFINITE"), thm_store.get("num_FINITE"), @arith.thm("LT_IMP_LE"), @arith.thm("NOT_LE")]),
    ),
    t2494,
  ])
  let t2486 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ n : Num, ∃ x : Num, n <= x && IN(x, (s : (Num) -> Bool))"),
    (x2483 : @kernel.Thm) => @tactics.mp_tac(x2483),
  )
  let t2537 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.thenl(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.then_tac(
                                          @tactics.thenl(
                                            @tactics.then_tac(
                                              @tactics.repeat_tac(
                                                @tactics.strip_tac,
                                              ),
                                              t2486,
                                            ),
                                            t2495,
                                          ),
                                          t2496,
                                        ),
                                        t2497,
                                      ),
                                      t2498,
                                    ),
                                    @tactics.strip_tac,
                                  ),
                                  t2504,
                                ),
                                t2505,
                              ),
                              t2506,
                            ),
                            @tactics.strip_tac,
                          ),
                          t2507,
                        ),
                        @tactics.conj_tac,
                      ),
                      t2510,
                    ),
                    t2511,
                  ),
                  t2512,
                ),
                @tactics.conj_tac,
              ),
              t2513,
            ),
            t2514,
          ),
          t2515,
        ),
        t2516,
      ),
      t2517,
    ),
    t2536,
  )
  thm_store.set("INFINITE_ENUMERATE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, INFINITE(s) → (∃ r : (Num) -> Num, (∀ m : Num, ∀ n : Num, m < n → r(m) < r(n)) && IMAGE(r, UNIV) == s)"),
      t2537,
    ),
  )
}

///|
/// INFINITE_ENUMERATE_EQ
fn step_503() -> Unit raise {
  let t2545 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_REFL")]))
  let t2544 = @tactics.match_mp_tac(@arith.thm("WLOG_LT"))
  let t2543 = @simp.rewrite_tac(@list.List([thm_store.get("num_INFINITE"), thm_store.get("IN_UNIV")]))
  let t2542 = @tactics.match_mp_tac(thm_store.get("INFINITE_IMAGE"))
  let t2541 = @simp.asm_rewrite_tac(@list.List([]))
  let t2540 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(r : (Num) -> Num)"))(fn(
      x2539 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      @tactics.strip_assume_tac(@equal.gsym(x2539))
    }),
  )
  let t2538 = @simp.rewrite_tac(@list.List([thm_store.get("INFINITE_ENUMERATE")]))
  let t2546 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
                t2538,
              ),
              t2540,
            ),
            t2541,
          ),
          t2542,
        ),
        t2543,
      ),
      t2544,
    ),
    t2545,
  )
  thm_store.set("INFINITE_ENUMERATE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Num) -> Bool, INFINITE(s) == (∃ r : (Num) -> Num, (∀ m : Num, ∀ n : Num, m < n → r(m) < r(n)) && IMAGE(r, UNIV) == s)"),
      t2546,
    ),
  )
}

///|
/// INFINITE_ENUMERATE_SUBSET
fn step_504() -> Unit raise {
  let t2577 = @meson.asm_meson_tac(
    @list.List([thm_store.get("INFINITE_IMAGE_INJ"), thm_store.get("num_INFINITE")]),
  )
  let t2576 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE")]))
  let t2575 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (Num) -> A), UNIV)"))
  let t2578 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("INFINITE_SUPERSET")), t2575),
      t2576,
    ),
    t2577,
  )
  let t2572 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2571 = @tactics.match_mp_tac(@arith.thm("WLOG_LT"))
  let t2570 = @simp.asm_rewrite_tac(@list.List([]))
  let t2573 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")),
            @tactics.gen_tac,
          ),
          @tactics.strip_tac,
        ),
        t2570,
      ),
      t2571,
    ),
    t2572,
  )
  let t2569 = set_tac(@list.List([]))
  let t2566 = @drule.match_mp(thm_store.get("INFINITE_NONEMPTY"))
  let t2568 = @tactics.disch_then(fn(
    x2567 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2566(x2567))
  })
  let t2562 = @simp.simp_tac(@list.List([thm_store.get("FINITE_IMAGE"), thm_store.get("FINITE_NUMSEG_LT")]))
  let t2559 = @drule.match_mp(
    @simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(
      thm_store.get("INFINITE_DIFF_FINITE"),
    ),
  )
  let t2556 = @term_syntax.parse_term("IMAGE((f : (Num) -> A), {(m : Num) | m < (n : Num)})")
  let t2561 = @tactics.first_assum(fn(
    x2560 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (fn(
      x2558 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x2557 : @kernel.Thm) => @bool.spec(t2556, x2557))(x2558))
    })(t2559(x2560))
  })
  let t2551 = @term_syntax.parse_term("(n : Num)")
  let t2552 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(f : (Num) -> A)"), t2551]),
  )
  let t2550 = @simp.simp_tac(@list.List([]))
  let t2574 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.match_mp_tac(
                    @drule.match_mp(@wf.thm("WF_REC_EXISTS"))(@wf.thm("WF_num")),
                  ),
                  t2550,
                ),
                t2552,
              ),
              @tactics.strip_tac,
            ),
            t2561,
          ),
          t2562,
        ),
        t2568,
      ),
      t2569,
    ),
    t2573,
  ])
  let t2579 = @list.List([
    @tactics.thenl(
      @tactics.subgoal_then(
        @term_syntax.parse_term("∃ f : (Num) -> A, ∀ n : Num, IN(f(n), (s : (A) -> Bool)) && (∀ m : Num, m < n → !(f(m) == f(n)))"),
        (x2547 : @kernel.Thm) => @tactics.mp_tac(x2547),
      ),
      t2574,
    ),
    t2578,
  ])
  let t2580 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
      @tactics.strip_tac,
    ),
    t2579,
  )
  thm_store.set("INFINITE_ENUMERATE_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, INFINITE(s) == (∃ f : (Num) -> A, (∀ x : Num, IN(f(x), s)) && (∀ x : Num, ∀ y : Num, f(x) == f(y) → x == y))"),
      t2580,
    ),
  )
}

///|
/// set_of_list
fn step_505() -> Unit raise {
  let t2581 = @term_syntax.parse_term("(set_of_list : (List[A], A) -> Bool)(NIL) == {} && set_of_list(CONS((h : A), (t : List[A]))) == INSERT(h, set_of_list(t))")
  thm_store.set("set_of_list",
    @recursion.new_recursive_definition(@ind_types.thm("list_RECURSION"))(t2581),
  )
}

///|
/// list_of_set
fn step_506() -> Unit raise {
  thm_store.set("list_of_set",
    @pair.new_definition(
      @term_syntax.parse_term("(list_of_set : ((A) -> Bool) -> List[A])((s : (A) -> Bool)) == select((l : List[A]) => set_of_list(l) == s && LENGTH(l) == CARD(s))"),
    ),
  )
}

///|
/// LIST_OF_SET_PROPERTIES
fn step_507() -> Unit raise {
  let t2591 = @simp.asm_rewrite_tac(@list.List([]))
  let t2590 = @tactics.first_assum(fn(
    x2588 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    let th = x2588
    @simp.rewrite_tac(
      @list.List([@drule.match_mp(@bool.conjunct2(thm_store.get("CARD_CLAUSES")))(th)]),
    )
  })
  let t2587 = @simp.asm_rewrite_tac(@list.List([thm_store.get("set_of_list")]))
  let t2586 = @simp.asm_rewrite_tac(@list.List([@lists.thm("LENGTH")]))
  let t2592 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.exists_tac(@term_syntax.parse_term("CONS((x : A), (l : List[A]))")),
          t2586,
        ),
        t2587,
      ),
      t2590,
    ),
    t2591,
  )
  let t2585 = @simp.rewrite_tac(
    @list.List([thm_store.get("CARD_CLAUSES"), @lists.thm("LENGTH"), thm_store.get("set_of_list")]),
  )
  let t2593 = @list.List([
    @tactics.then_tac(
      @tactics.exists_tac(@term_syntax.parse_term("(NIL : List[A])")),
      t2585,
    ),
    t2592,
  ])
  let t2584 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2583 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t2582 = @tactics.conv_tac(
    @equal.binder_conv(@equal.rand_conv(@class.select_conv)),
  )
  let t2594 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("list_of_set")])), t2582),
        t2583,
      ),
      t2584,
    ),
    t2593,
  )
  thm_store.set("LIST_OF_SET_PROPERTIES",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → set_of_list(list_of_set(s)) == s && LENGTH(list_of_set(s)) == CARD(s)"),
      t2594,
    ),
  )
}

///|
/// SET_OF_LIST_OF_SET
fn step_508() -> Unit raise {
  let t2595 = @meson.meson_tac(@list.List([thm_store.get("LIST_OF_SET_PROPERTIES")]))
  thm_store.set("SET_OF_LIST_OF_SET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → set_of_list(list_of_set(s)) == s"),
      t2595,
    ),
  )
}

///|
/// LENGTH_LIST_OF_SET
fn step_509() -> Unit raise {
  let t2596 = @meson.meson_tac(@list.List([thm_store.get("LIST_OF_SET_PROPERTIES")]))
  thm_store.set("LENGTH_LIST_OF_SET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → LENGTH(list_of_set(s)) == CARD(s)"),
      t2596,
    ),
  )
}

///|
/// MEM_LIST_OF_SET
fn step_510() -> Unit raise {
  let t2616 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IN_INSERT")]))
  let t2615 = @simp.rewrite_tac(
    @list.List([@lists.thm("MEM"), thm_store.get("set_of_list"), thm_store.get("NOT_IN_EMPTY")]),
  )
  let t2613 = @term_syntax.parse_term("(l : List[A])")
  let t2614 = @tactics.spec_tac(
    @term_syntax.parse_term("list_of_set((s : (A) -> Bool))"),
    t2613,
  )
  let t2612 = @tactics.disch_then(fn(
    x2602 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    let th = x2602
    @simp.gen_rewrite_tac(
      fn(
        x2611 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(
          x2604 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2605 = @equal.binder_conv(x2604)
          fn(x2606 : @kernel.Term) -> @kernel.Thm raise { s2605(x2606) }
        })(
          ((x2610 : (@kernel.Term) -> @kernel.Thm raise) => {
            @lib.funpow(
              2,
              fn(
                x2607 : (@kernel.Term) -> @kernel.Thm raise,
              ) -> ((@kernel.Term) -> @kernel.Thm raise) {
                let s2608 = @equal.rand_conv(x2607)
                fn(x2609 : @kernel.Term) -> @kernel.Thm raise { s2608(x2609) }
              },
              x2610,
            )
          })(x2611),
        )
      },
      @list.List([@equal.gsym(th)]),
    )
  })
  let t2600 = @drule.match_mp(thm_store.get("SET_OF_LIST_OF_SET"))
  let t2617 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.gen_tac,
              @tactics.disch_then(fn(
                x2601 : @kernel.Thm,
              ) -> @tactics.Tactic raise {
                (@tactics.mp_tac)(t2600(x2601))
              }),
            ),
            t2612,
          ),
          t2614,
        ),
        @lists.list_induct_tac,
      ),
      t2615,
    ),
    t2616,
  )
  thm_store.set("MEM_LIST_OF_SET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → (∀ x : A, MEM(x, list_of_set(s)) == IN(x, s))"),
      t2617,
    ),
  )
}

///|
/// FINITE_SET_OF_LIST
fn step_511() -> Unit raise {
  let t2618 = @tactics.then_tac(
    @lists.list_induct_tac,
    @simp.asm_simp_tac(@list.List([thm_store.get("set_of_list"), thm_store.get("FINITE_RULES")])),
  )
  thm_store.set("FINITE_SET_OF_LIST",
    @tactics.prove(
      @term_syntax.parse_term("∀ l : List[A], FINITE(set_of_list(l))"),
      t2618,
    ),
  )
}

///|
/// IN_SET_OF_LIST
fn step_512() -> Unit raise {
  let t2620 = @meson.asm_meson_tac(@list.List([]))
  let t2619 = @simp.rewrite_tac(
    @list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY"), @lists.thm("MEM"), thm_store.get("set_of_list")]),
  )
  let t2621 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac),
      t2619,
    ),
    t2620,
  )
  thm_store.set("IN_SET_OF_LIST",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : A, ∀ l : List[A], IN(x, set_of_list(l)) == MEM(x, l)"),
      t2621,
    ),
  )
}

///|
/// SET_OF_LIST_APPEND
fn step_513() -> Unit raise {
  let t2622 = @simp.rewrite_tac(
    @list.List([thm_store.get("EXTENSION"), thm_store.get("IN_SET_OF_LIST"), thm_store.get("IN_UNION"), @lists.thm("MEM_APPEND")]),
  )
  thm_store.set("SET_OF_LIST_APPEND",
    @tactics.prove(
      @term_syntax.parse_term("∀ l1 : List[A], ∀ l2 : List[A], set_of_list(APPEND(l1, l2)) == UNION(set_of_list(l1), set_of_list(l2))"),
      t2622,
    ),
  )
}

///|
/// SET_OF_LIST_MAP
fn step_514() -> Unit raise {
  let t2623 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("set_of_list"), @lists.thm("MAP"), thm_store.get("IMAGE_CLAUSES")]),
  )
  let t2624 = @tactics.then_tac(
    @tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac),
    t2623,
  )
  thm_store.set("SET_OF_LIST_MAP",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ l : List[A], set_of_list(MAP(f, l)) == IMAGE(f, set_of_list(l))"),
      t2624,
    ),
  )
}

///|
/// SET_OF_LIST_EQ_EMPTY
fn step_515() -> Unit raise {
  let t2625 = @tactics.then_tac(
    @lists.list_induct_tac,
    @simp.rewrite_tac(
      @list.List([thm_store.get("set_of_list"), @lists.thm("NOT_CONS_NIL"), thm_store.get("NOT_INSERT_EMPTY")]),
    ),
  )
  thm_store.set("SET_OF_LIST_EQ_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ l : List[A], (set_of_list(l) == {}) == (l == NIL)"),
      t2625,
    ),
  )
}

///|
/// LIST_OF_SET_EMPTY
fn step_516() -> Unit raise {
  let t2626 = @simp.simp_tac(
    @list.List([thm_store.get("LENGTH_LIST_OF_SET"), thm_store.get("FINITE_EMPTY"), thm_store.get("CARD_CLAUSES")]),
  )
  let t2627 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([@equal.gsym(@lists.thm("LENGTH_EQ_NIL"))])),
    t2626,
  )
  thm_store.set("LIST_OF_SET_EMPTY",
    @tactics.prove(@term_syntax.parse_term("(list_of_set : ((A) -> Bool) -> List[A])(({} : (A) -> Bool)) == (NIL : List[A])"), t2627),
  )
}

///|
/// LIST_OF_SET_SING
fn step_517() -> Unit raise {
  let t2635 = set_tac(@list.List([]))
  let t2634 = @simp.simp_tac(
    @list.List([
      @lists.thm("LENGTH"),
      thm_store.get("set_of_list"),
      @lists.thm("CONS_11"),
      @nums.thm("SUC_INJ"),
      @lists.thm("NOT_CONS_NIL"),
      @nums.thm("NOT_SUC"),
    ]),
  )
  let t2633 = @tactics.disch_then(fn(
    _ : @kernel.Thm,
  ) -> @tactics.Tactic {
    @tactics.all_tac
  })
  let t2631 = @simp.simp_tac(
    @list.List([
      @lists.thm("LENGTH"),
      thm_store.get("CARD_CLAUSES"),
      thm_store.get("FINITE_EMPTY"),
      thm_store.get("NOT_IN_EMPTY"),
      @nums.thm("NOT_SUC"),
    ]),
  )
  let t2630 = @simp.rewrite_tac(@list.List([@lists.thm("NOT_CONS_NIL")]))
  let t2629 = @tactics.match_mp_tac(@ind_types.thm("list_INDUCT"))
  let t2628 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t2636 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.gen_tac,
                      @simp.rewrite_tac(@list.List([thm_store.get("list_of_set")])),
                    ),
                    t2628,
                  ),
                  t2629,
                ),
                t2630,
              ),
              t2631,
            ),
            @tactics.gen_tac,
          ),
          @lists.list_induct_tac,
        ),
        t2633,
      ),
      t2634,
    ),
    t2635,
  )
  thm_store.set("LIST_OF_SET_SING",
    @tactics.prove(@term_syntax.parse_term("∀ a : A, list_of_set({a}) == [a]"), t2636),
  )
}

///|
/// dest_setenum
fn step_518() -> Unit {
  let fn_ : (@kernel.Term) -> (@list.List[@kernel.Term], @kernel.Term) raise = (
    x2638 : @kernel.Term,
  ) => {
    @lib.splitlist(
      (x2637 : @kernel.Term) => @basics.dest_binary("INSERT", x2637),
      x2638,
    )
  }
  dest_setenum_c.set(fn(
    x2639 : @kernel.Term,
  ) -> @list.List[@kernel.Term] raise {
    let tm = x2639
    let (l, n) = fn_(tm)
    if @kernel.is_const(n) && @kernel.dest_const(n).0 == "EMPTY" {
      l
    } else {
      raise Failure("dest_setenum: not a finite set enumeration")
    }
  })
}

///|
let dest_setenum_c : @lib.Cell[(@kernel.Term) -> @list.List[@kernel.Term] raise] = @lib.Cell::new(
  "dest_setenum",
)

///|
/// `dest_setenum`
pub fn dest_setenum(x : @kernel.Term) -> @list.List[@kernel.Term] raise {
  dest_setenum_c.get()(x)
}

///|
/// `is_setenum`
pub fn is_setenum(tm : @kernel.Term) -> Bool raise {
  @lib.can(dest_setenum, tm)
}

///|
/// mk_setenum
fn step_520() -> Unit raise {
  let insert_atm = @term_syntax.parse_term("(INSERT : (A, (A) -> Bool, A) -> Bool)")
  let nil_atm = @term_syntax.parse_term("({} : (A) -> Bool)")
  mk_setenum_c.set(fn(
    x2641 : (@list.List[@kernel.Term], @kernel.HolType),
  ) -> @kernel.Term raise {
    let (l, ty) = x2641
    let insert_tm = @kernel.inst(@list.List([(ty, @kernel.aty)]), insert_atm)
    let nil_tm = @kernel.inst(@list.List([(ty, @kernel.aty)]), nil_atm)
    @lib.itlist(
      (x2642 : @kernel.Term, x2643 : @kernel.Term) => {
        @basics.mk_binop(insert_tm, x2642, x2643)
      },
      l,
      nil_tm,
    )
  })
}

///|
let mk_setenum_c : @lib.Cell[
  ((@list.List[@kernel.Term], @kernel.HolType)) -> @kernel.Term raise,
] = @lib.Cell::new("mk_setenum")

///|
/// `mk_setenum`
pub fn mk_setenum(
  x : (@list.List[@kernel.Term], @kernel.HolType),
) -> @kernel.Term raise {
  mk_setenum_c.get()(x)
}

///|
/// `mk_fset`
pub fn mk_fset(x2644 : @list.List[@kernel.Term]) -> @kernel.Term raise {
  let l = x2644
  mk_setenum((l, @kernel.type_of(@lib.hd(l))))
}

///|
/// pairwise
fn step_521() -> Unit raise {
  thm_store.set("pairwise",
    @pair.new_definition(
      @term_syntax.parse_term("(pairwise : ((A, A) -> Bool, (A) -> Bool) -> Bool)((r : (A, A) -> Bool), (s : (A) -> Bool)) == (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && !(x == y) → r(x, y))"),
    ),
  )
}

///|
/// PAIRWISE_EMPTY
fn step_522() -> Unit raise {
  let t2645 = @meson.meson_tac(@list.List([]))
  let t2646 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise"), thm_store.get("NOT_IN_EMPTY")])),
    t2645,
  )
  thm_store.set("PAIRWISE_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ r : (A, A) -> Bool, pairwise(r, {}) == true"),
      t2646,
    ),
  )
}

///|
/// PAIRWISE_SING
fn step_523() -> Unit raise {
  let t2647 = @meson.meson_tac(@list.List([]))
  let t2648 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise"), thm_store.get("IN_SING")])),
    t2647,
  )
  thm_store.set("PAIRWISE_SING",
    @tactics.prove(@term_syntax.parse_term("∀ r : (A, A) -> Bool, ∀ x : A, pairwise(r, {x}) == true"), t2648),
  )
}

///|
/// PAIRWISE_IMP
fn step_524() -> Unit raise {
  let t2649 = set_tac(@list.List([]))
  let t2650 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise")])),
    t2649,
  )
  thm_store.set("PAIRWISE_IMP",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (A, A) -> Bool, ∀ Q : (A, A) -> Bool, ∀ s : (A) -> Bool, pairwise(P, s) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && P(x, y) && !(x == y) → Q(x, y)) → pairwise(Q, s)"),
      t2650,
    ),
  )
}

///|
/// PAIRWISE_MONO
fn step_525() -> Unit raise {
  let t2651 = set_tac(@list.List([]))
  let t2652 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise")])),
    t2651,
  )
  thm_store.set("PAIRWISE_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ r : (A, A) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, pairwise(r, s) && SUBSET(t, s) → pairwise(r, t)"),
      t2652,
    ),
  )
}

///|
/// PAIRWISE_AND
fn step_526() -> Unit raise {
  let t2653 = set_tac(@list.List([]))
  let t2654 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise")])),
    t2653,
  )
  thm_store.set("PAIRWISE_AND",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ R' : (A, A) -> Bool, ∀ s : (A) -> Bool, (pairwise(R, s) && pairwise(R', s)) == pairwise((x : A) => (y : A) => R(x, y) && R'(x, y), s)"),
      t2654,
    ),
  )
}

///|
/// PAIRWISE_INSERT
fn step_527() -> Unit raise {
  let t2655 = @meson.meson_tac(@list.List([]))
  let t2656 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise"), thm_store.get("IN_INSERT")])),
    t2655,
  )
  thm_store.set("PAIRWISE_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ r : (A, A) -> Bool, ∀ x : A, ∀ s : (A) -> Bool, pairwise(r, INSERT(x, s)) == ((∀ y : A, IN(y, s) && !(y == x) → r(x, y) && r(y, x)) && pairwise(r, s))"),
      t2656,
    ),
  )
}

///|
/// PAIRWISE_INSERT_SYMMETRIC
fn step_528() -> Unit raise {
  let t2657 = @meson.meson_tac(@list.List([]))
  let t2658 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("PAIRWISE_INSERT")])),
    t2657,
  )
  thm_store.set("PAIRWISE_INSERT_SYMMETRIC",
    @tactics.prove(
      @term_syntax.parse_term("∀ r : (A, A) -> Bool, ∀ x : A, ∀ s : (A) -> Bool, (∀ y : A, IN(y, s) → r(x, y) == r(y, x)) → pairwise(r, INSERT(x, s)) == ((∀ y : A, IN(y, s) && !(y == x) → r(x, y)) && pairwise(r, s))"),
      t2658,
    ),
  )
}

///|
/// PAIRWISE_IMAGE
fn step_529() -> Unit raise {
  let t2659 = @meson.meson_tac(@list.List([]))
  let t2660 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise"), thm_store.get("IN_IMAGE")])),
    t2659,
  )
  thm_store.set("PAIRWISE_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ r : (B, B) -> Bool, ∀ f : (A) -> B, pairwise(r, IMAGE(f, (s : (A) -> Bool))) == pairwise((x : A) => (y : A) => !(f(x) == f(y)) → r(f(x), f(y)), s)"),
      t2660,
    ),
  )
}

///|
/// PAIRWISE_UNION
fn step_530() -> Unit raise {
  let t2661 = set_tac(@list.List([]))
  let t2662 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise")])),
    t2661,
  )
  thm_store.set("PAIRWISE_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, pairwise(R, UNION(s, t)) == (pairwise(R, s) && pairwise(R, t) && (∀ x : A, ∀ y : A, IN(x, DIFF(s, t)) && IN(y, DIFF(t, s)) → R(x, y) && R(y, x)))"),
      t2662,
    ),
  )
}

///|
/// PAIRWISE_CHAIN_UNIONS
fn step_531() -> Unit raise {
  let t2663 = set_tac(@list.List([]))
  let t2664 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("pairwise")])),
    t2663,
  )
  thm_store.set("PAIRWISE_CHAIN_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ c : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, IN(s, c) → pairwise(R, s)) && (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, IN(s, c) && IN(t, c) → SUBSET(s, t) || SUBSET(t, s)) → pairwise(R, UNIONS(c))"),
      t2664,
    ),
  )
}

///|
/// DIFF_UNIONS_PAIRWISE_DISJOINT
fn step_532() -> Unit raise {
  let t2678 = @meson.asm_meson_tac(@list.List([]))
  let t2677 = @tactics.repeat_tac(
    @tactics.thenl(
      @tactics.conj_tac,
      @list.List([@tactics.asm_tac(set_tac)(@list.List([])), @tactics.all_tac]),
    ),
  )
  let t2676 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t2675 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2674 = @simp.rewrite_tac(@list.List([thm_store.get("DISJOINT"), thm_store.get("IN_DIFF")]))
  let t2671 = @simp.gen_rewrite_rule(
    fn(
      x2670 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x2670
    },
    @list.List([thm_store.get("pairwise")]),
  )
  let t2673 = @tactics.first_x_assum(fn(
    x2672 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t2671(x2672))
  })
  let t2679 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.rewrite_tac(
                @list.List([
                  thm_store.get("DISJOINT"),
                  thm_store.get("INTER_UNIONS"),
                  thm_store.get("EMPTY_UNIONS"),
                  thm_store.get("FORALL_IN_GSPEC"),
                ]),
              ),
              t2673,
            ),
            t2674,
          ),
          t2675,
        ),
        t2676,
      ),
      t2677,
    ),
    t2678,
  )
  let t2666 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2680 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("UNIONS_UNION"))])),
        @tactics.ap_term_tac,
      ),
      t2666,
    ),
    t2679,
  ])
  let t2665 = @tactics.match_mp_tac(
    set_rule(
      @term_syntax.parse_term("UNION((t : (_) -> Bool), (u : (_) -> Bool)) == (s : (_) -> Bool) && DISJOINT(t, u) → DIFF(s, t) == u"),
    ),
  )
  let t2681 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2665),
      @tactics.conj_tac,
    ),
    t2680,
  )
  thm_store.set("DIFF_UNIONS_PAIRWISE_DISJOINT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ t : ((A) -> Bool) -> Bool, pairwise(DISJOINT, s) && SUBSET(t, s) → DIFF(UNIONS(s), UNIONS(t)) == UNIONS(DIFF(s, t))"),
      t2681,
    ),
  )
}

///|
/// INTER_UNIONS_PAIRWISE_DISJOINT
fn step_533() -> Unit raise {
  let t2704 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2705 = @list.List([@meson.asm_meson_tac(@list.List([])), t2704])
  let t2703 = @simp.asm_rewrite_tac(@list.List([]))
  let t2702 = @class.asm_cases_tac(@term_syntax.parse_term("(u : (A) -> Bool) == (v : (A) -> Bool)"))
  let t2697 = @term_syntax.parse_term("(v : (A) -> Bool)")
  let t2698 = @list.List([@term_syntax.parse_term("(u : (A) -> Bool)"), t2697])
  let t2701 = @tactics.first_x_assum(fn(
    x2700 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x2699 : @kernel.Thm) => @bool.specl(t2698, x2699))(x2700))
  })
  let t2692 = @term_syntax.parse_term("(v : (A) -> Bool)")
  let t2693 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(u : (A) -> Bool)"), t2692]),
  )
  let t2690 = @meson.meson_tac(@list.List([]))
  let t2691 = @list.List([
    @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])),
    t2690,
  ])
  let t2689 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM")]))
  let t2688 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : A)"))
  let t2687 = @simp.rewrite_tac(
    @list.List([thm_store.get("pairwise"), thm_store.get("IN_UNIONS"), thm_store.get("IN_INTER"), thm_store.get("IN_ELIM_THM"), thm_store.get("IN_UNION")]),
  )
  let t2686 = @simp.gen_rewrite_tac(
    fn(
      x2683 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2684 = @equal.rand_conv(x2683)
      fn(x2685 : @kernel.Term) -> @kernel.Thm raise { s2684(x2685) }
    },
    @list.List([thm_store.get("EXTENSION")]),
  )
  let t2682 = @simp.rewrite_tac(
    @list.List([thm_store.get("INTER_UNIONS"), thm_store.get("SIMPLE_IMAGE"), thm_store.get("UNIONS_IMAGE")]),
  )
  let t2706 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.repeat_tac(@tactics.gen_tac),
                              t2682,
                            ),
                            t2686,
                          ),
                          t2687,
                        ),
                        @tactics.disch_tac,
                      ),
                      t2688,
                    ),
                    t2689,
                  ),
                  @tactics.eq_tac,
                ),
                t2691,
              ),
              t2693,
            ),
            @tactics.strip_tac,
          ),
          t2701,
        ),
        t2702,
      ),
      t2703,
    ),
    t2705,
  )
  thm_store.set("INTER_UNIONS_PAIRWISE_DISJOINT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : ((A) -> Bool) -> Bool, ∀ t : ((A) -> Bool) -> Bool, pairwise(DISJOINT, UNION(s, t)) → INTER(UNIONS(s), UNIONS(t)) == UNIONS(INTER(s, t))"),
      t2706,
    ),
  )
}

///|
/// PSUBSET_UNIONS_PAIRWISE_DISJOINT
fn step_534() -> Unit raise {
  let t2735 = @meson.meson_tac(@list.List([]))
  let t2734 = @simp.rewrite_tac(@list.List([thm_store.get("IN_DELETE"), thm_store.get("IN_DIFF")]))
  let t2731 = @simp.gen_rewrite_rule(
    fn(
      x2730 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x2730
    },
    @list.List([thm_store.get("PSUBSET_ALT")]),
  )
  let t2733 = @tactics.first_assum(fn(
    x2732 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (fn(
      x2729 : @kernel.Thm,
    ) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(@bool.conjunct2(x2729))
    })(t2731(x2732))
  })
  let t2725 = @simp.rewrite_tac(@list.List([thm_store.get("EMPTY_UNIONS")]))
  let t2723 = @tactics.disch_then((x2720 : @kernel.Thm) => @tactics.subst1_tac(x2720))
  let t2724 = @list.List([@tactics.asm_tac(set_tac)(@list.List([])), t2723])
  let t2713 = @drule.part_match(
    fn(x2712 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhand(@kernel.rand(x2712))
    },
    thm_store.get("DIFF_UNIONS_PAIRWISE_DISJOINT"),
  )
  let t2708 = @list.List([
    @tactics.asm_tac(set_tac)(@list.List([])),
    @tactics.all_tac,
  ])
  let t2707 = @tactics.match_mp_tac(
    set_rule(
      @term_syntax.parse_term("SUBSET((u : (_) -> Bool), (v : (_) -> Bool)) && !(DIFF(v, u) == {}) → PSUBSET(u, v)"),
    ),
  )
  let t2736 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.thenl(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.repeat_tac(@tactics.strip_tac),
                      t2707,
                    ),
                    @tactics.conj_tac,
                  ),
                  t2708,
                ),
                fn(
                  x2719 : @tactics.Goal,
                ) -> @tactics.Goalstate raise {
                  (fn(
                    x2718 : @tactics.Goal,
                  ) -> @tactics.Tactic raise {
                    (fn(
                      x2716 : @kernel.Term,
                    ) -> @tactics.Tactic raise {
                      (fn(
                        x2715 : @kernel.Term,
                      ) -> @tactics.Tactic raise {
                        (fn(
                          x2714 : @kernel.Term,
                        ) -> @tactics.Tactic raise {
                          (@tactics.mp_tac)(t2713(x2714))
                        })(@equal.lhand(x2715))
                      })(@kernel.rand(x2716))
                    })(
                      (fn(
                        x2717 : @tactics.Goal,
                      ) -> @kernel.Term {
                        x2717.1
                      })(x2718),
                    )
                  })(x2719)(x2719)
                },
              ),
              @tactics.ants_tac,
            ),
            t2724,
          ),
          t2725,
        ),
        t2733,
      ),
      t2734,
    ),
    t2735,
  )
  thm_store.set("PSUBSET_UNIONS_PAIRWISE_DISJOINT",
    @tactics.prove(
      @term_syntax.parse_term("∀ u : ((A) -> Bool) -> Bool, ∀ v : ((A) -> Bool) -> Bool, pairwise(DISJOINT, v) && PSUBSET(u, DELETE(v, {})) → PSUBSET(UNIONS(u), UNIONS(v))"),
      t2736,
    ),
  )
}

///|
/// sets.ml:4001
fn step_535() -> Unit {
  @printer.parse_as_infix("UNION_OF", (20L, "right"))
}

///|
/// sets.ml:4002
fn step_536() -> Unit {
  @printer.parse_as_infix("INTERSECTION_OF", (20L, "right"))
}

///|
/// UNION_OF
fn step_537() -> Unit raise {
  thm_store.set("UNION_OF",
    @pair.new_definition(
      @term_syntax.parse_term("(UNION_OF : ((((A) -> Bool) -> Bool) -> Bool, ((A) -> Bool) -> Bool, (A) -> Bool) -> Bool)((P : (((A) -> Bool) -> Bool) -> Bool), (Q : ((A) -> Bool) -> Bool)) == ((s : (A) -> Bool) => ∃ u : ((A) -> Bool) -> Bool, P(u) && (∀ c : (A) -> Bool, IN(c, u) → Q(c)) && UNIONS(u) == s)"),
    ),
  )
}

///|
/// INTERSECTION_OF
fn step_538() -> Unit raise {
  thm_store.set("INTERSECTION_OF",
    @pair.new_definition(
      @term_syntax.parse_term("(INTERSECTION_OF : ((((A) -> Bool) -> Bool) -> Bool, ((A) -> Bool) -> Bool, (A) -> Bool) -> Bool)((P : (((A) -> Bool) -> Bool) -> Bool), (Q : ((A) -> Bool) -> Bool)) == ((s : (A) -> Bool) => ∃ u : ((A) -> Bool) -> Bool, P(u) && (∀ c : (A) -> Bool, IN(c, u) → Q(c)) && INTERS(u) == s)"),
    ),
  )
}

///|
/// UNION_OF_INC
fn step_539() -> Unit raise {
  let t2739 = @simp.asm_simp_tac(@list.List([thm_store.get("UNIONS_1"), thm_store.get("IN_SING")]))
  let t2738 = @tactics.exists_tac(@term_syntax.parse_term("{(s : (A) -> Bool)}"))
  let t2737 = @simp.rewrite_tac(@list.List([thm_store.get("UNION_OF")]))
  let t2740 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2737),
      t2738,
    ),
    t2739,
  )
  thm_store.set("UNION_OF_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (((A) -> Bool) -> Bool) -> Bool, ∀ Q : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, P({s}) && Q(s) → UNION_OF(P, Q, s)"),
      t2740,
    ),
  )
}

///|
/// INTERSECTION_OF_INC
fn step_540() -> Unit raise {
  let t2743 = @simp.asm_simp_tac(@list.List([thm_store.get("INTERS_1"), thm_store.get("IN_SING")]))
  let t2742 = @tactics.exists_tac(@term_syntax.parse_term("{(s : (A) -> Bool)}"))
  let t2741 = @simp.rewrite_tac(@list.List([thm_store.get("INTERSECTION_OF")]))
  let t2744 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2741),
      t2742,
    ),
    t2743,
  )
  thm_store.set("INTERSECTION_OF_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (((A) -> Bool) -> Bool) -> Bool, ∀ Q : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, P({s}) && Q(s) → INTERSECTION_OF(P, Q, s)"),
      t2744,
    ),
  )
}

///|
/// UNION_OF_MONO
fn step_541() -> Unit raise {
  let t2745 = @meson.meson_tac(@list.List([]))
  let t2746 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("UNION_OF")])),
    t2745,
  )
  thm_store.set("UNION_OF_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (((A) -> Bool) -> Bool) -> Bool, ∀ Q : ((A) -> Bool) -> Bool, ∀ Q' : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, UNION_OF(P, Q, s) && (∀ x : (A) -> Bool, Q(x) → Q'(x)) → UNION_OF(P, Q', s)"),
      t2746,
    ),
  )
}

///|
/// INTERSECTION_OF_MONO
fn step_542() -> Unit raise {
  let t2747 = @meson.meson_tac(@list.List([]))
  let t2748 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INTERSECTION_OF")])),
    t2747,
  )
  thm_store.set("INTERSECTION_OF_MONO",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (((A) -> Bool) -> Bool) -> Bool, ∀ Q : ((A) -> Bool) -> Bool, ∀ Q' : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, INTERSECTION_OF(P, Q, s) && (∀ x : (A) -> Bool, Q(x) → Q'(x)) → INTERSECTION_OF(P, Q', s)"),
      t2748,
    ),
  )
}

///|
/// FORALL_UNION_OF
fn step_543() -> Unit raise {
  let t2749 = @meson.meson_tac(@list.List([]))
  let t2750 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("UNION_OF")])),
    t2749,
  )
  thm_store.set("FORALL_UNION_OF",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, UNION_OF((P : (((A) -> Bool) -> Bool) -> Bool), (Q : ((A) -> Bool) -> Bool), s) → (R : ((A) -> Bool) -> Bool)(s)) == (∀ t : ((A) -> Bool) -> Bool, P(t) && (∀ c : (A) -> Bool, IN(c, t) → Q(c)) → R(UNIONS(t)))"),
      t2750,
    ),
  )
}

///|
/// FORALL_INTERSECTION_OF
fn step_544() -> Unit raise {
  let t2751 = @meson.meson_tac(@list.List([]))
  let t2752 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("INTERSECTION_OF")])),
    t2751,
  )
  thm_store.set("FORALL_INTERSECTION_OF",
    @tactics.prove(
      @term_syntax.parse_term("(∀ s : (A) -> Bool, INTERSECTION_OF((P : (((A) -> Bool) -> Bool) -> Bool), (Q : ((A) -> Bool) -> Bool), s) → (R : ((A) -> Bool) -> Bool)(s)) == (∀ t : ((A) -> Bool) -> Bool, P(t) && (∀ c : (A) -> Bool, IN(c, t) → Q(c)) → R(INTERS(t)))"),
      t2752,
    ),
  )
}

///|
/// UNION_OF_EMPTY
fn step_545() -> Unit raise {
  let t2755 = @simp.asm_rewrite_tac(@list.List([thm_store.get("UNIONS_0"), thm_store.get("NOT_IN_EMPTY")]))
  let t2754 = @tactics.exists_tac(@term_syntax.parse_term("({} : ((A) -> Bool) -> Bool)"))
  let t2753 = @simp.rewrite_tac(@list.List([thm_store.get("UNION_OF")]))
  let t2756 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2753),
      t2754,
    ),
    t2755,
  )
  thm_store.set("UNION_OF_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (((A) -> Bool) -> Bool) -> Bool, ∀ Q : ((A) -> Bool) -> Bool, P({}) → UNION_OF(P, Q, {})"),
      t2756,
    ),
  )
}

///|
/// INTERSECTION_OF_EMPTY
fn step_546() -> Unit raise {
  let t2759 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INTERS_0"), thm_store.get("NOT_IN_EMPTY")]))
  let t2758 = @tactics.exists_tac(@term_syntax.parse_term("({} : ((A) -> Bool) -> Bool)"))
  let t2757 = @simp.rewrite_tac(@list.List([thm_store.get("INTERSECTION_OF")]))
  let t2760 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2757),
      t2758,
    ),
    t2759,
  )
  thm_store.set("INTERSECTION_OF_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : (((A) -> Bool) -> Bool) -> Bool, ∀ Q : ((A) -> Bool) -> Bool, P({}) → INTERSECTION_OF(P, Q, UNIV)"),
      t2760,
    ),
  )
}

///|
/// ARBITRARY
fn step_547() -> Unit raise {
  thm_store.set("ARBITRARY",
    @pair.new_definition(
      @term_syntax.parse_term("(ARBITRARY : (((A) -> Bool) -> Bool) -> Bool)((s : ((A) -> Bool) -> Bool)) == true"),
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_ALT
fn step_548() -> Unit raise {
  let t2766 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2765 = @tactics.exists_tac(
    @term_syntax.parse_term("{(u : (A) -> Bool) | IN(u, (B : ((A) -> Bool) -> Bool)) && SUBSET(u, (s : (A) -> Bool))}"),
  )
  let t2764 = @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY"), thm_store.get("UNION_OF")]))
  let t2763 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t2762 = @list.List([set_tac(@list.List([])), @tactics.all_tac])
  let t2761 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_UNION_OF"), thm_store.get("ARBITRARY")]))
  let t2767 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.gen_tac,
                    @simp.rewrite_tac(
                      @list.List([
                        @theorems.thm("FORALL_AND_THM"),
                        @class.taut(
                          @term_syntax.parse_term("((p : Bool) == (q : Bool)) == ((p → q) && (q → p))"),
                        ),
                      ]),
                    ),
                  ),
                  t2761,
                ),
                @tactics.conj_tac,
              ),
              t2762,
            ),
            t2763,
          ),
          @tactics.disch_tac,
        ),
        t2764,
      ),
      t2765,
    ),
    t2766,
  )
  thm_store.set("ARBITRARY_UNION_OF_ALT",
    @tactics.prove(
      @term_syntax.parse_term("∀ B : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, UNION_OF(ARBITRARY, B, s) == (∀ x : A, IN(x, s) → (∃ u : (A) -> Bool, IN(u, B) && IN(x, u) && SUBSET(u, s)))"),
      t2767,
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_EMPTY
fn step_549() -> Unit raise {
  let t2768 = @simp.simp_tac(@list.List([thm_store.get("UNION_OF_EMPTY"), thm_store.get("ARBITRARY")]))
  thm_store.set("ARBITRARY_UNION_OF_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, UNION_OF(ARBITRARY, P, {})"),
      t2768,
    ),
  )
}

///|
/// ARBITRARY_INTERSECTION_OF_EMPTY
fn step_550() -> Unit raise {
  let t2769 = @simp.simp_tac(@list.List([thm_store.get("INTERSECTION_OF_EMPTY"), thm_store.get("ARBITRARY")]))
  thm_store.set("ARBITRARY_INTERSECTION_OF_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, INTERSECTION_OF(ARBITRARY, P, UNIV)"),
      t2769,
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_INC
fn step_551() -> Unit raise {
  let t2770 = @simp.simp_tac(@list.List([thm_store.get("UNION_OF_INC"), thm_store.get("ARBITRARY")]))
  thm_store.set("ARBITRARY_UNION_OF_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, P(s) → UNION_OF(ARBITRARY, P, s)"),
      t2770,
    ),
  )
}

///|
/// ARBITRARY_INTERSECTION_OF_INC
fn step_552() -> Unit raise {
  let t2771 = @simp.simp_tac(@list.List([thm_store.get("INTERSECTION_OF_INC"), thm_store.get("ARBITRARY")]))
  thm_store.set("ARBITRARY_INTERSECTION_OF_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, P(s) → INTERSECTION_OF(ARBITRARY, P, s)"),
      t2771,
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_COMPLEMENT
fn step_553() -> Unit raise {
  let t2778 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IMAGE_ID"), thm_store.get("COMPL_COMPL")]))
  let t2777 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("{(f : (_) -> _)((y : _)) | IN(y, IMAGE((g : (_) -> _), (s : (_) -> Bool)))} == IMAGE((x : _) => f(g(x)), s)"),
      ),
    ]),
  )
  let t2776 = @simp.once_rewrite_tac(
    @list.List([thm_store.get("UNIONS_INTERS"), thm_store.get("INTERS_UNIONS")]),
  )
  let t2775 = @simp.asm_simp_tac(
    @list.List([thm_store.get("ARBITRARY"), thm_store.get("FORALL_IN_IMAGE"), thm_store.get("COMPL_COMPL")]),
  )
  let t2774 = @tactics.exists_tac(
    @term_syntax.parse_term("IMAGE((c : (A) -> Bool) => DIFF(UNIV, c), (u : ((A) -> Bool) -> Bool))"),
  )
  let t2773 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(u : ((A) -> Bool) -> Bool)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t2772 = @simp.rewrite_tac(@list.List([thm_store.get("UNION_OF"), thm_store.get("INTERSECTION_OF")]))
  let t2779 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2772),
                @tactics.eq_tac,
              ),
              t2773,
            ),
            t2774,
          ),
          t2775,
        ),
        t2776,
      ),
      t2777,
    ),
    t2778,
  )
  thm_store.set("ARBITRARY_UNION_OF_COMPLEMENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, UNION_OF(ARBITRARY, P, s) == INTERSECTION_OF(ARBITRARY, (s : (A) -> Bool) => P(DIFF(UNIV, s)), DIFF(UNIV, s))"),
      t2779,
    ),
  )
}

///|
/// ARBITRARY_INTERSECTION_OF_COMPLEMENT
fn step_554() -> Unit raise {
  let t2780 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX"), thm_store.get("COMPL_COMPL")]))
  let t2781 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY_UNION_OF_COMPLEMENT")])),
    t2780,
  )
  thm_store.set("ARBITRARY_INTERSECTION_OF_COMPLEMENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, INTERSECTION_OF(ARBITRARY, P, s) == UNION_OF(ARBITRARY, (s : (A) -> Bool) => P(DIFF(UNIV, s)), DIFF(UNIV, s))"),
      t2781,
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_IDEMPOT
fn step_555() -> Unit raise {
  let t2817 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2816 = @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_IN_GSPEC")]))
  let t2814 = @simp.rewrite_tac(@list.List([thm_store.get("UNIONS_IMAGE")]))
  let t2815 = @list.List([@tactics.asm_tac(set_tac)(@list.List([])), t2814])
  let t2813 = @simp.rewrite_tac(
    @list.List([thm_store.get("FORALL_IN_IMAGE"), thm_store.get("FORALL_IN_GSPEC")]),
  )
  let t2812 = @simp.asm_simp_tac(@list.List([thm_store.get("ARBITRARY")]))
  let t2811 = @tactics.exists_tac(
    @term_syntax.parse_term("IMAGE(SND, {((s : (A) -> Bool), (t : (A) -> Bool)) | IN(s, (u : ((A) -> Bool) -> Bool)) && IN(t, (f : ((A) -> Bool, (A) -> Bool) -> Bool)(s))})"),
  )
  let t2810 = @tactics.x_gen_tac(
    @term_syntax.parse_term("(f : ((A) -> Bool, (A) -> Bool) -> Bool)"),
  )
  let t2809 = @simp.rewrite_tac(
    @list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t2808 = @simp.gen_rewrite_tac(
    fn(
      x2807 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x2801 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2802 = @equal.land_conv(x2801)
        fn(x2803 : @kernel.Term) -> @kernel.Thm raise { s2802(x2803) }
      })(
        (fn(
          x2804 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2805 = @equal.once_depth_conv(x2804)
          fn(x2806 : @kernel.Term) -> @kernel.Thm raise { s2805(x2806) }
        })(x2807),
      )
    },
    @list.List([@class.thm("RIGHT_IMP_EXISTS_THM")]),
  )
  let t2800 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x2793 : @kernel.Thm) => @tactics.mp_tac(x2793),
      fn(
        x2799 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.subst1_tac)(@equal.sym(x2799))
      },
    ),
  )
  let t2792 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x2786 : @kernel.Thm) => @tactics.assume_tac(x2786),
      (x2789 : @kernel.Thm) => @tactics.mp_tac(x2789),
    ),
  )
  let t2785 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : ((A) -> Bool) -> Bool)"))
  let t2784 = @simp.rewrite_tac(
    @list.List([thm_store.get("UNION_OF"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t2783 = @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY_UNION_OF_INC")]))
  let t2782 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t2818 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.gen_tac,
                                        @simp.rewrite_tac(
                                          @list.List([@class.thm("FUN_EQ_THM")]),
                                        ),
                                      ),
                                      t2782,
                                    ),
                                    @tactics.eq_tac,
                                  ),
                                  t2783,
                                ),
                                t2784,
                              ),
                              t2785,
                            ),
                            t2792,
                          ),
                          t2800,
                        ),
                        t2808,
                      ),
                      t2809,
                    ),
                    t2810,
                  ),
                  @tactics.disch_tac,
                ),
                t2811,
              ),
              t2812,
            ),
            t2813,
          ),
          @tactics.conj_tac,
        ),
        t2815,
      ),
      t2816,
    ),
    t2817,
  )
  thm_store.set("ARBITRARY_UNION_OF_IDEMPOT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, UNION_OF(ARBITRARY, UNION_OF(ARBITRARY, P)) == UNION_OF(ARBITRARY, P)"),
      t2818,
    ),
  )
}

///|
/// ARBITRARY_INTERSECTION_OF_IDEMPOT
fn step_556() -> Unit raise {
  let t2819 = @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY_UNION_OF_IDEMPOT")]))
  let t2820 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("COMPL_COMPL"),
        @class.thm("ETA_AX"),
        @simp.rewrite_rule(
          @list.List([@equal.gsym(@class.thm("FUN_EQ_THM")), @class.thm("ETA_AX")]),
        )(thm_store.get("ARBITRARY_INTERSECTION_OF_COMPLEMENT")),
      ]),
    ),
    t2819,
  )
  thm_store.set("ARBITRARY_INTERSECTION_OF_IDEMPOT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, INTERSECTION_OF(ARBITRARY, INTERSECTION_OF(ARBITRARY, P)) == INTERSECTION_OF(ARBITRARY, P)"),
      t2820,
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_UNIONS
fn step_557() -> Unit raise {
  let t2825 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ARBITRARY")]))
  let t2824 = @tactics.exists_tac(@term_syntax.parse_term("(u : ((A) -> Bool) -> Bool)"))
  let t2823 = @simp.rewrite_tac(@list.List([]))
  let t2822 = @simp.once_rewrite_tac(@list.List([thm_store.get("UNION_OF")]))
  let t2821 = @simp.once_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("ARBITRARY_UNION_OF_IDEMPOT"))]),
  )
  let t2826 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2821),
          t2822,
        ),
        t2823,
      ),
      t2824,
    ),
    t2825,
  )
  thm_store.set("ARBITRARY_UNION_OF_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ u : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, IN(s, u) → UNION_OF(ARBITRARY, P, s)) → UNION_OF(ARBITRARY, P, UNIONS(u))"),
      t2826,
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_UNION
fn step_558() -> Unit raise {
  let t2830 = @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY"), thm_store.get("NOT_IN_EMPTY")]))
  let t2829 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("ARBITRARY"), thm_store.get("FORALL_IN_INSERT")]),
  )
  let t2828 = @tactics.match_mp_tac(thm_store.get("ARBITRARY_UNION_OF_UNIONS"))
  let t2827 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("UNIONS_2"))]))
  let t2831 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2827),
        t2828,
      ),
      t2829,
    ),
    t2830,
  )
  thm_store.set("ARBITRARY_UNION_OF_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION_OF(ARBITRARY, P, s) && UNION_OF(ARBITRARY, P, t) → UNION_OF(ARBITRARY, P, UNION(s, t))"),
      t2831,
    ),
  )
}

///|
/// ARBITRARY_INTERSECTION_OF_INTERS
fn step_559() -> Unit raise {
  let t2836 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ARBITRARY")]))
  let t2835 = @tactics.exists_tac(@term_syntax.parse_term("(u : ((A) -> Bool) -> Bool)"))
  let t2834 = @simp.rewrite_tac(@list.List([]))
  let t2833 = @simp.once_rewrite_tac(@list.List([thm_store.get("INTERSECTION_OF")]))
  let t2832 = @simp.once_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("ARBITRARY_INTERSECTION_OF_IDEMPOT"))]),
  )
  let t2837 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2832),
          t2833,
        ),
        t2834,
      ),
      t2835,
    ),
    t2836,
  )
  thm_store.set("ARBITRARY_INTERSECTION_OF_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ u : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, IN(s, u) → INTERSECTION_OF(ARBITRARY, P, s)) → INTERSECTION_OF(ARBITRARY, P, INTERS(u))"),
      t2837,
    ),
  )
}

///|
/// ARBITRARY_INTERSECTION_OF_INTER
fn step_560() -> Unit raise {
  let t2841 = @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY"), thm_store.get("NOT_IN_EMPTY")]))
  let t2840 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("ARBITRARY"), thm_store.get("FORALL_IN_INSERT")]),
  )
  let t2839 = @tactics.match_mp_tac(thm_store.get("ARBITRARY_INTERSECTION_OF_INTERS"))
  let t2838 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INTERS_2"))]))
  let t2842 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2838),
        t2839,
      ),
      t2840,
    ),
    t2841,
  )
  thm_store.set("ARBITRARY_INTERSECTION_OF_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTERSECTION_OF(ARBITRARY, P, s) && INTERSECTION_OF(ARBITRARY, P, t) → INTERSECTION_OF(ARBITRARY, P, INTER(s, t))"),
      t2842,
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_INTER_EQ
fn step_561() -> Unit raise {
  let t2858 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2857 = @simp.asm_simp_tac(
    @list.List([thm_store.get("SIMPLE_IMAGE"), thm_store.get("ARBITRARY"), thm_store.get("FORALL_IN_IMAGE")]),
  )
  let t2859 = @tactics.replicate_tac(
    2,
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.match_mp_tac(thm_store.get("ARBITRARY_UNION_OF_UNIONS")),
        t2857,
      ),
      t2858,
    ),
  )
  let t2856 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INTER_UNIONS")]))
  let t2855 = @tactics.disch_then(fn(
    x2854 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x2854))
  })
  let t2853 = @simp.rewrite_tac(@list.List([]))
  let t2852 = @simp.gen_rewrite_tac(
    fn(
      x2851 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x2845 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2846 = @equal.land_conv(x2845)
        fn(x2847 : @kernel.Term) -> @kernel.Thm raise { s2846(x2847) }
      })(
        (fn(
          x2848 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2849 = @equal.once_depth_conv(x2848)
          fn(x2850 : @kernel.Term) -> @kernel.Thm raise { s2849(x2850) }
        })(x2851),
      )
    },
    @list.List([thm_store.get("UNION_OF")]),
  )
  let t2844 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2843 = @list.List([
    @meson.meson_tac(@list.List([thm_store.get("ARBITRARY_UNION_OF_INC")])),
    @tactics.disch_tac,
  ])
  let t2860 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
                t2843,
              ),
              t2844,
            ),
            t2852,
          ),
          t2853,
        ),
        t2855,
      ),
      t2856,
    ),
    t2859,
  )
  thm_store.set("ARBITRARY_UNION_OF_INTER_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION_OF(ARBITRARY, P, s) && UNION_OF(ARBITRARY, P, t) → UNION_OF(ARBITRARY, P, INTER(s, t))) == (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, P(s) && P(t) → UNION_OF(ARBITRARY, P, INTER(s, t)))"),
      t2860,
    ),
  )
}

///|
/// ARBITRARY_UNION_OF_INTER
fn step_562() -> Unit raise {
  let t2861 = @meson.meson_tac(@list.List([thm_store.get("ARBITRARY_UNION_OF_INC")]))
  let t2862 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY_UNION_OF_INTER_EQ")])),
    t2861,
  )
  thm_store.set("ARBITRARY_UNION_OF_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, P(s) && P(t) → P(INTER(s, t))) → (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION_OF(ARBITRARY, P, s) && UNION_OF(ARBITRARY, P, t) → UNION_OF(ARBITRARY, P, INTER(s, t)))"),
      t2862,
    ),
  )
}

///|
/// ARBITRARY_INTERSECTION_OF_UNION_EQ
fn step_563() -> Unit raise {
  let t2868 = @simp.rewrite_tac(@list.List([thm_store.get("COMPL_COMPL")]))
  let t2867 = @simp.rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([thm_store.get("COMPL_COMPL")]),
        @term_syntax.parse_term("(∀ s : (_) -> Bool, (P : ((_) -> Bool) -> Bool)(DIFF(UNIV, s))) == (∀ s : (_) -> Bool, P(s))"),
      ),
    ]),
  )
  let t2866 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("INTER((s : (_) -> Bool), (t : (_) -> Bool)) == DIFF(UNIV, UNION(DIFF(UNIV, s), DIFF(UNIV, t)))"),
      ),
    ]),
  )
  let t2865 = @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY_UNION_OF_INTER_EQ")]))
  let t2864 = @simp.rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([thm_store.get("COMPL_COMPL")]),
        @term_syntax.parse_term("(∀ s : (_) -> Bool, (P : ((_) -> Bool) -> Bool)(DIFF(UNIV, s))) == (∀ s : (_) -> Bool, P(s))"),
      ),
    ]),
  )
  let t2863 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("DIFF(UNIV, UNION((s : (_) -> Bool), (t : (_) -> Bool))) == INTER(DIFF(UNIV, s), DIFF(UNIV, t))"),
      ),
    ]),
  )
  let t2869 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.once_rewrite_tac(
                @list.List([thm_store.get("ARBITRARY_INTERSECTION_OF_COMPLEMENT")]),
              ),
              t2863,
            ),
            t2864,
          ),
          t2865,
        ),
        t2866,
      ),
      t2867,
    ),
    t2868,
  )
  thm_store.set("ARBITRARY_INTERSECTION_OF_UNION_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTERSECTION_OF(ARBITRARY, P, s) && INTERSECTION_OF(ARBITRARY, P, t) → INTERSECTION_OF(ARBITRARY, P, UNION(s, t))) == (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, P(s) && P(t) → INTERSECTION_OF(ARBITRARY, P, UNION(s, t)))"),
      t2869,
    ),
  )
}

///|
/// ARBITRARY_INTERSECTION_OF_UNION
fn step_564() -> Unit raise {
  let t2870 = @meson.meson_tac(@list.List([thm_store.get("ARBITRARY_INTERSECTION_OF_INC")]))
  let t2871 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("ARBITRARY_INTERSECTION_OF_UNION_EQ")])),
    t2870,
  )
  thm_store.set("ARBITRARY_INTERSECTION_OF_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, P(s) && P(t) → P(UNION(s, t))) → (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTERSECTION_OF(ARBITRARY, P, s) && INTERSECTION_OF(ARBITRARY, P, t) → INTERSECTION_OF(ARBITRARY, P, UNION(s, t)))"),
      t2871,
    ),
  )
}

///|
/// FINITE_UNION_OF_EMPTY
fn step_565() -> Unit raise {
  let t2872 = @simp.simp_tac(@list.List([thm_store.get("UNION_OF_EMPTY"), thm_store.get("FINITE_EMPTY")]))
  thm_store.set("FINITE_UNION_OF_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, UNION_OF(FINITE, P, {})"),
      t2872,
    ),
  )
}

///|
/// FINITE_INTERSECTION_OF_EMPTY
fn step_566() -> Unit raise {
  let t2873 = @simp.simp_tac(
    @list.List([thm_store.get("INTERSECTION_OF_EMPTY"), thm_store.get("FINITE_EMPTY")]),
  )
  thm_store.set("FINITE_INTERSECTION_OF_EMPTY",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, INTERSECTION_OF(FINITE, P, UNIV)"),
      t2873,
    ),
  )
}

///|
/// FINITE_UNION_OF_INC
fn step_567() -> Unit raise {
  let t2874 = @simp.simp_tac(@list.List([thm_store.get("UNION_OF_INC"), thm_store.get("FINITE_SING")]))
  thm_store.set("FINITE_UNION_OF_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, P(s) → UNION_OF(FINITE, P, s)"),
      t2874,
    ),
  )
}

///|
/// FINITE_INTERSECTION_OF_INC
fn step_568() -> Unit raise {
  let t2875 = @simp.simp_tac(@list.List([thm_store.get("INTERSECTION_OF_INC"), thm_store.get("FINITE_SING")]))
  thm_store.set("FINITE_INTERSECTION_OF_INC",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, P(s) → INTERSECTION_OF(FINITE, P, s)"),
      t2875,
    ),
  )
}

///|
/// FINITE_UNION_OF_COMPLEMENT
fn step_569() -> Unit raise {
  let t2882 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IMAGE_ID"), thm_store.get("COMPL_COMPL")]))
  let t2881 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("{(f : (_) -> _)((y : _)) | IN(y, IMAGE((g : (_) -> _), (s : (_) -> Bool)))} == IMAGE((x : _) => f(g(x)), s)"),
      ),
    ]),
  )
  let t2880 = @simp.once_rewrite_tac(
    @list.List([thm_store.get("UNIONS_INTERS"), thm_store.get("INTERS_UNIONS")]),
  )
  let t2879 = @simp.asm_simp_tac(
    @list.List([thm_store.get("FINITE_IMAGE"), thm_store.get("FORALL_IN_IMAGE"), thm_store.get("COMPL_COMPL")]),
  )
  let t2878 = @tactics.exists_tac(
    @term_syntax.parse_term("IMAGE((c : (A) -> Bool) => DIFF(UNIV, c), (u : ((A) -> Bool) -> Bool))"),
  )
  let t2877 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(u : ((A) -> Bool) -> Bool)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t2876 = @simp.rewrite_tac(@list.List([thm_store.get("UNION_OF"), thm_store.get("INTERSECTION_OF")]))
  let t2883 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2876),
                @tactics.eq_tac,
              ),
              t2877,
            ),
            t2878,
          ),
          t2879,
        ),
        t2880,
      ),
      t2881,
    ),
    t2882,
  )
  thm_store.set("FINITE_UNION_OF_COMPLEMENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, UNION_OF(FINITE, P, s) == INTERSECTION_OF(FINITE, (s : (A) -> Bool) => P(DIFF(UNIV, s)), DIFF(UNIV, s))"),
      t2883,
    ),
  )
}

///|
/// FINITE_INTERSECTION_OF_COMPLEMENT
fn step_570() -> Unit raise {
  let t2884 = @simp.rewrite_tac(@list.List([@class.thm("ETA_AX"), thm_store.get("COMPL_COMPL")]))
  let t2885 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("FINITE_UNION_OF_COMPLEMENT")])),
    t2884,
  )
  thm_store.set("FINITE_INTERSECTION_OF_COMPLEMENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, INTERSECTION_OF(FINITE, P, s) == UNION_OF(FINITE, (s : (A) -> Bool) => P(DIFF(UNIV, s)), DIFF(UNIV, s))"),
      t2885,
    ),
  )
}

///|
/// FINITE_UNION_OF_IDEMPOT
fn step_571() -> Unit raise {
  let t2921 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t2920 = @simp.rewrite_tac(@list.List([thm_store.get("EXISTS_IN_GSPEC")]))
  let t2918 = @simp.rewrite_tac(@list.List([thm_store.get("UNIONS_IMAGE")]))
  let t2919 = @list.List([@tactics.asm_tac(set_tac)(@list.List([])), t2918])
  let t2917 = @simp.rewrite_tac(
    @list.List([thm_store.get("FORALL_IN_IMAGE"), thm_store.get("FORALL_IN_GSPEC")]),
  )
  let t2916 = @simp.asm_simp_tac(
    @list.List([thm_store.get("FINITE_IMAGE"), thm_store.get("FINITE_PRODUCT_DEPENDENT")]),
  )
  let t2915 = @tactics.exists_tac(
    @term_syntax.parse_term("IMAGE(SND, {((s : (A) -> Bool), (t : (A) -> Bool)) | IN(s, (u : ((A) -> Bool) -> Bool)) && IN(t, (f : ((A) -> Bool, (A) -> Bool) -> Bool)(s))})"),
  )
  let t2914 = @tactics.x_gen_tac(
    @term_syntax.parse_term("(f : ((A) -> Bool, (A) -> Bool) -> Bool)"),
  )
  let t2913 = @simp.rewrite_tac(
    @list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t2912 = @simp.gen_rewrite_tac(
    fn(
      x2911 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x2905 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2906 = @equal.land_conv(x2905)
        fn(x2907 : @kernel.Term) -> @kernel.Thm raise { s2906(x2907) }
      })(
        (fn(
          x2908 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2909 = @equal.once_depth_conv(x2908)
          fn(x2910 : @kernel.Term) -> @kernel.Thm raise { s2909(x2910) }
        })(x2911),
      )
    },
    @list.List([@class.thm("RIGHT_IMP_EXISTS_THM")]),
  )
  let t2904 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x2897 : @kernel.Thm) => @tactics.mp_tac(x2897),
      fn(
        x2903 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.subst1_tac)(@equal.sym(x2903))
      },
    ),
  )
  let t2896 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x2890 : @kernel.Thm) => @tactics.assume_tac(x2890),
      (x2893 : @kernel.Thm) => @tactics.mp_tac(x2893),
    ),
  )
  let t2889 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : ((A) -> Bool) -> Bool)"))
  let t2888 = @simp.rewrite_tac(
    @list.List([thm_store.get("UNION_OF"), @theorems.thm("LEFT_IMP_EXISTS_THM")]),
  )
  let t2887 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_UNION_OF_INC")]))
  let t2886 = @tactics.x_gen_tac(@term_syntax.parse_term("(s : (A) -> Bool)"))
  let t2922 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @tactics.gen_tac,
                                        @simp.rewrite_tac(
                                          @list.List([@class.thm("FUN_EQ_THM")]),
                                        ),
                                      ),
                                      t2886,
                                    ),
                                    @tactics.eq_tac,
                                  ),
                                  t2887,
                                ),
                                t2888,
                              ),
                              t2889,
                            ),
                            t2896,
                          ),
                          t2904,
                        ),
                        t2912,
                      ),
                      t2913,
                    ),
                    t2914,
                  ),
                  @tactics.disch_tac,
                ),
                t2915,
              ),
              t2916,
            ),
            t2917,
          ),
          @tactics.conj_tac,
        ),
        t2919,
      ),
      t2920,
    ),
    t2921,
  )
  thm_store.set("FINITE_UNION_OF_IDEMPOT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, UNION_OF(FINITE, UNION_OF(FINITE, P)) == UNION_OF(FINITE, P)"),
      t2922,
    ),
  )
}

///|
/// FINITE_INTERSECTION_OF_IDEMPOT
fn step_572() -> Unit raise {
  let t2923 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_UNION_OF_IDEMPOT")]))
  let t2924 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("COMPL_COMPL"),
        @class.thm("ETA_AX"),
        @simp.rewrite_rule(
          @list.List([@equal.gsym(@class.thm("FUN_EQ_THM")), @class.thm("ETA_AX")]),
        )(thm_store.get("FINITE_INTERSECTION_OF_COMPLEMENT")),
      ]),
    ),
    t2923,
  )
  thm_store.set("FINITE_INTERSECTION_OF_IDEMPOT",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, INTERSECTION_OF(FINITE, INTERSECTION_OF(FINITE, P)) == INTERSECTION_OF(FINITE, P)"),
      t2924,
    ),
  )
}

///|
/// FINITE_UNION_OF_UNIONS
fn step_573() -> Unit raise {
  let t2929 = @simp.asm_rewrite_tac(@list.List([]))
  let t2928 = @tactics.exists_tac(@term_syntax.parse_term("(u : ((A) -> Bool) -> Bool)"))
  let t2927 = @simp.rewrite_tac(@list.List([]))
  let t2926 = @simp.once_rewrite_tac(@list.List([thm_store.get("UNION_OF")]))
  let t2925 = @simp.once_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("FINITE_UNION_OF_IDEMPOT"))]),
  )
  let t2930 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2925),
          t2926,
        ),
        t2927,
      ),
      t2928,
    ),
    t2929,
  )
  thm_store.set("FINITE_UNION_OF_UNIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ u : ((A) -> Bool) -> Bool, FINITE(u) && (∀ s : (A) -> Bool, IN(s, u) → UNION_OF(FINITE, P, s)) → UNION_OF(FINITE, P, UNIONS(u))"),
      t2930,
    ),
  )
}

///|
/// FINITE_UNION_OF_UNION
fn step_574() -> Unit raise {
  let t2934 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_EMPTY"), thm_store.get("NOT_IN_EMPTY")]))
  let t2933 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("FINITE_INSERT"), thm_store.get("FORALL_IN_INSERT")]),
  )
  let t2932 = @tactics.match_mp_tac(thm_store.get("FINITE_UNION_OF_UNIONS"))
  let t2931 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("UNIONS_2"))]))
  let t2935 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2931),
        t2932,
      ),
      t2933,
    ),
    t2934,
  )
  thm_store.set("FINITE_UNION_OF_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION_OF(FINITE, P, s) && UNION_OF(FINITE, P, t) → UNION_OF(FINITE, P, UNION(s, t))"),
      t2935,
    ),
  )
}

///|
/// FINITE_INTERSECTION_OF_INTERS
fn step_575() -> Unit raise {
  let t2940 = @simp.asm_rewrite_tac(@list.List([]))
  let t2939 = @tactics.exists_tac(@term_syntax.parse_term("(u : ((A) -> Bool) -> Bool)"))
  let t2938 = @simp.rewrite_tac(@list.List([]))
  let t2937 = @simp.once_rewrite_tac(@list.List([thm_store.get("INTERSECTION_OF")]))
  let t2936 = @simp.once_rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("FINITE_INTERSECTION_OF_IDEMPOT"))]),
  )
  let t2941 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2936),
          t2937,
        ),
        t2938,
      ),
      t2939,
    ),
    t2940,
  )
  thm_store.set("FINITE_INTERSECTION_OF_INTERS",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ u : ((A) -> Bool) -> Bool, FINITE(u) && (∀ s : (A) -> Bool, IN(s, u) → INTERSECTION_OF(FINITE, P, s)) → INTERSECTION_OF(FINITE, P, INTERS(u))"),
      t2941,
    ),
  )
}

///|
/// FINITE_INTERSECTION_OF_INTER
fn step_576() -> Unit raise {
  let t2945 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_EMPTY"), thm_store.get("NOT_IN_EMPTY")]))
  let t2944 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("FINITE_INSERT"), thm_store.get("FORALL_IN_INSERT")]),
  )
  let t2943 = @tactics.match_mp_tac(thm_store.get("FINITE_INTERSECTION_OF_INTERS"))
  let t2942 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INTERS_2"))]))
  let t2946 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2942),
        t2943,
      ),
      t2944,
    ),
    t2945,
  )
  thm_store.set("FINITE_INTERSECTION_OF_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, ∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTERSECTION_OF(FINITE, P, s) && INTERSECTION_OF(FINITE, P, t) → INTERSECTION_OF(FINITE, P, INTER(s, t))"),
      t2946,
    ),
  )
}

///|
/// FINITE_UNION_OF_INTER_EQ
fn step_577() -> Unit raise {
  let t2962 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2961 = @simp.asm_simp_tac(
    @list.List([thm_store.get("SIMPLE_IMAGE"), thm_store.get("FINITE_IMAGE"), thm_store.get("FORALL_IN_IMAGE")]),
  )
  let t2963 = @tactics.replicate_tac(
    2,
    @tactics.then_tac(
      @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("FINITE_UNION_OF_UNIONS")), t2961),
      t2962,
    ),
  )
  let t2960 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INTER_UNIONS")]))
  let t2959 = @tactics.disch_then(fn(
    x2958 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.strip_assume_tac(@equal.gsym(x2958))
  })
  let t2957 = @simp.rewrite_tac(@list.List([]))
  let t2956 = @simp.gen_rewrite_tac(
    fn(
      x2955 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(
        x2949 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2950 = @equal.land_conv(x2949)
        fn(x2951 : @kernel.Term) -> @kernel.Thm raise { s2950(x2951) }
      })(
        (fn(
          x2952 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2953 = @equal.once_depth_conv(x2952)
          fn(x2954 : @kernel.Term) -> @kernel.Thm raise { s2953(x2954) }
        })(x2955),
      )
    },
    @list.List([thm_store.get("UNION_OF")]),
  )
  let t2948 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2947 = @list.List([
    @meson.meson_tac(@list.List([thm_store.get("FINITE_UNION_OF_INC")])),
    @tactics.disch_tac,
  ])
  let t2964 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.thenl(
                @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac),
                t2947,
              ),
              t2948,
            ),
            t2956,
          ),
          t2957,
        ),
        t2959,
      ),
      t2960,
    ),
    t2963,
  )
  thm_store.set("FINITE_UNION_OF_INTER_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION_OF(FINITE, P, s) && UNION_OF(FINITE, P, t) → UNION_OF(FINITE, P, INTER(s, t))) == (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, P(s) && P(t) → UNION_OF(FINITE, P, INTER(s, t)))"),
      t2964,
    ),
  )
}

///|
/// FINITE_UNION_OF_INTER
fn step_578() -> Unit raise {
  let t2965 = @meson.meson_tac(@list.List([thm_store.get("FINITE_UNION_OF_INC")]))
  let t2966 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("FINITE_UNION_OF_INTER_EQ")])),
    t2965,
  )
  thm_store.set("FINITE_UNION_OF_INTER",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, P(s) && P(t) → P(INTER(s, t))) → (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, UNION_OF(FINITE, P, s) && UNION_OF(FINITE, P, t) → UNION_OF(FINITE, P, INTER(s, t)))"),
      t2966,
    ),
  )
}

///|
/// FINITE_INTERSECTION_OF_UNION_EQ
fn step_579() -> Unit raise {
  let t2972 = @simp.rewrite_tac(@list.List([thm_store.get("COMPL_COMPL")]))
  let t2971 = @simp.rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([thm_store.get("COMPL_COMPL")]),
        @term_syntax.parse_term("(∀ s : (_) -> Bool, (P : ((_) -> Bool) -> Bool)(DIFF(UNIV, s))) == (∀ s : (_) -> Bool, P(s))"),
      ),
    ]),
  )
  let t2970 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("INTER((s : (_) -> Bool), (t : (_) -> Bool)) == DIFF(UNIV, UNION(DIFF(UNIV, s), DIFF(UNIV, t)))"),
      ),
    ]),
  )
  let t2969 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_UNION_OF_INTER_EQ")]))
  let t2968 = @simp.rewrite_tac(
    @list.List([
      @meson.meson(
        @list.List([thm_store.get("COMPL_COMPL")]),
        @term_syntax.parse_term("(∀ s : (_) -> Bool, (P : ((_) -> Bool) -> Bool)(DIFF(UNIV, s))) == (∀ s : (_) -> Bool, P(s))"),
      ),
    ]),
  )
  let t2967 = @simp.rewrite_tac(
    @list.List([
      set_rule(
        @term_syntax.parse_term("DIFF(UNIV, UNION((s : (_) -> Bool), (t : (_) -> Bool))) == INTER(DIFF(UNIV, s), DIFF(UNIV, t))"),
      ),
    ]),
  )
  let t2973 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @simp.once_rewrite_tac(
                @list.List([thm_store.get("FINITE_INTERSECTION_OF_COMPLEMENT")]),
              ),
              t2967,
            ),
            t2968,
          ),
          t2969,
        ),
        t2970,
      ),
      t2971,
    ),
    t2972,
  )
  thm_store.set("FINITE_INTERSECTION_OF_UNION_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTERSECTION_OF(FINITE, P, s) && INTERSECTION_OF(FINITE, P, t) → INTERSECTION_OF(FINITE, P, UNION(s, t))) == (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, P(s) && P(t) → INTERSECTION_OF(FINITE, P, UNION(s, t)))"),
      t2973,
    ),
  )
}

///|
/// FINITE_INTERSECTION_OF_UNION
fn step_580() -> Unit raise {
  let t2974 = @meson.meson_tac(@list.List([thm_store.get("FINITE_INTERSECTION_OF_INC")]))
  let t2975 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("FINITE_INTERSECTION_OF_UNION_EQ")])),
    t2974,
  )
  thm_store.set("FINITE_INTERSECTION_OF_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ P : ((A) -> Bool) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, P(s) && P(t) → P(UNION(s, t))) → (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, INTERSECTION_OF(FINITE, P, s) && INTERSECTION_OF(FINITE, P, t) → INTERSECTION_OF(FINITE, P, UNION(s, t)))"),
      t2975,
    ),
  )
}

///|
/// CARD_SET_OF_LIST_LE
fn step_581() -> Unit raise {
  let t2976 = @tactics.then_tac(
    @tactics.then_tac(
      @lists.list_induct_tac,
      @simp.simp_tac(
        @list.List([
          @lists.thm("LENGTH"),
          thm_store.get("set_of_list"),
          thm_store.get("CARD_CLAUSES"),
          thm_store.get("FINITE_SET_OF_LIST"),
        ]),
      ),
    ),
    @int.asm_arith_tac,
  )
  thm_store.set("CARD_SET_OF_LIST_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ l : List[A], CARD(set_of_list(l)) <= LENGTH(l)"),
      t2976,
    ),
  )
}

///|
/// HAS_SIZE_SET_OF_LIST
fn step_582() -> Unit raise {
  let t2979 = @meson.asm_meson_tac(
    @list.List([
      thm_store.get("CARD_SET_OF_LIST_LE"),
      @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)")),
    ]),
  )
  let t2978 = @simp.asm_rewrite_tac(@list.List([@nums.thm("SUC_INJ")]))
  let t2977 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("CARD_CLAUSES"),
      @lists.thm("LENGTH"),
      thm_store.get("set_of_list"),
      @lists.thm("PAIRWISE"),
      @lists.thm("ALL"),
      thm_store.get("FINITE_SET_OF_LIST"),
      @equal.gsym(@lists.thm("ALL_MEM")),
      thm_store.get("IN_SET_OF_LIST"),
    ]),
  )
  let t2980 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([thm_store.get("HAS_SIZE"), thm_store.get("FINITE_SET_OF_LIST")])),
            @lists.list_induct_tac,
          ),
          t2977,
        ),
        @class.cond_cases_tac,
      ),
      t2978,
    ),
    t2979,
  )
  thm_store.set("HAS_SIZE_SET_OF_LIST",
    @tactics.prove(
      @term_syntax.parse_term("∀ l : List[A], HAS_SIZE(set_of_list(l), LENGTH(l)) == PAIRWISE((x : A) => (y : A) => !(x == y), l)"),
      t2980,
    ),
  )
}

///|
/// SURJECTIVE_IFF_INJECTIVE_GEN
fn step_583() -> Unit raise {
  let t3002 = @meson.asm_meson_tac(
    @list.List([thm_store.get("CARD_SUBSET_EQ"), thm_store.get("CARD_IMAGE_INJ")]),
  )
  let t3001 = @list.List([
    @tactics.all_tac,
    @meson.asm_meson_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE")])),
  ])
  let t3003 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.subgoal_then(@term_syntax.parse_term("IMAGE((f : (A) -> B), (s : (A) -> Bool)) == (t : (B) -> Bool)"), (x2998 : @kernel.Thm) => @tactics.mp_tac(x2998)),
      t3001,
    ),
    t3002,
  )
  let t2995 = @meson.asm_meson_tac(
    @list.List([thm_store.get("CARD_EQ_0"), thm_store.get("MEMBER_NOT_EMPTY")]),
  )
  let t2994 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("CARD_DELETE"),
      @int.arith_rule(@term_syntax.parse_term("((x : Num) - 1 < x) == !(x == 0)")),
    ]),
  )
  let t2993 = @simp.asm_simp_tac(@list.List([thm_store.get("CARD_IMAGE_LE"), thm_store.get("FINITE_DELETE")]))
  let t2992 = @tactics.exists_tac(@term_syntax.parse_term("CARD(DELETE((s : (A) -> Bool), (y : A)))"))
  let t2991 = @tactics.match_mp_tac(@arith.thm("LET_TRANS"))
  let t2996 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @simp.rewrite_tac(@list.List([@arith.thm("NOT_LE")])),
            t2991,
          ),
          t2992,
        ),
        t2993,
      ),
      t2994,
    ),
    t2995,
  )
  let t2990 = @meson.asm_meson_tac(@list.List([]))
  let t2989 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_IMAGE"), thm_store.get("IN_DELETE")]))
  let t2988 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_IMAGE"), thm_store.get("FINITE_DELETE")]))
  let t2987 = @tactics.match_mp_tac(thm_store.get("CARD_SUBSET"))
  let t2997 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t2987),
          t2988,
        ),
        t2989,
      ),
      t2990,
    ),
    t2996,
  ])
  let t2986 = @tactics.subgoal_then(
    @term_syntax.parse_term("CARD((s : (A) -> Bool)) <= CARD(IMAGE((f : (A) -> B), DELETE(s, (y : A))))"),
    (x2983 : @kernel.Thm) => @tactics.mp_tac(x2983),
  )
  let t2982 = @simp.asm_rewrite_tac(@list.List([]))
  let t3004 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (y : A)")),
          t2982,
        ),
        t2986,
      ),
      t2997,
    ),
    t3003,
  ])
  let t2981 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3005 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.strip_tac),
        @tactics.eq_tac,
      ),
      t2981,
    ),
    t3004,
  )
  thm_store.set("SURJECTIVE_IFF_INJECTIVE_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ f : (A) -> B, FINITE(s) && FINITE(t) && CARD(s) == CARD(t) && SUBSET(IMAGE(f, s), t) → (∀ y : B, IN(y, t) → (∃ x : A, IN(x, s) && f(x) == y)) == (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)"),
      t3005,
    ),
  )
}

///|
/// SURJECTIVE_IFF_INJECTIVE
fn step_584() -> Unit raise {
  let t3006 = @simp.simp_tac(@list.List([thm_store.get("SURJECTIVE_IFF_INJECTIVE_GEN")]))
  thm_store.set("SURJECTIVE_IFF_INJECTIVE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> A, FINITE(s) && SUBSET(IMAGE(f, s), s) → (∀ y : A, IN(y, s) → (∃ x : A, IN(x, s) && f(x) == y)) == (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)"),
      t3006,
    ),
  )
}

///|
/// IMAGE_IMP_INJECTIVE_GEN
fn step_585() -> Unit raise {
  let t3016 = @meson.asm_meson_tac(@list.List([thm_store.get("EXTENSION"), thm_store.get("IN_IMAGE")]))
  let t3015 = @simp.asm_simp_tac(@list.List([thm_store.get("SUBSET_REFL"), thm_store.get("FINITE_IMAGE")]))
  let t3012 = @term_syntax.parse_term("(f : (A) -> B)")
  let t3013 = @term_syntax.parse_term("(t : (B) -> Bool)")
  let t3014 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([@term_syntax.parse_term("(s : (A) -> Bool)"), t3013, t3012]),
      thm_store.get("SURJECTIVE_IFF_INJECTIVE_GEN"),
    ),
  )
  let t3011 = @tactics.disch_then(fn(
    x3010 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.assume_tac)(@equal.gsym(x3010))
  })
  let t3017 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3011),
        t3014,
      ),
      t3015,
    ),
    t3016,
  )
  thm_store.set("IMAGE_IMP_INJECTIVE_GEN",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ f : (A) -> B, FINITE(s) && CARD(s) == CARD(t) && IMAGE(f, s) == t → (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)"),
      t3017,
    ),
  )
}

///|
/// IMAGE_IMP_INJECTIVE
fn step_586() -> Unit raise {
  let t3018 = @meson.meson_tac(@list.List([thm_store.get("IMAGE_IMP_INJECTIVE_GEN")]))
  thm_store.set("IMAGE_IMP_INJECTIVE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ f : (A) -> A, FINITE(s) && IMAGE(f, s) == s → (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)"),
      t3018,
    ),
  )
}

///|
/// HAS_SIZE_IMAGE_INJ_RESTRICT
fn step_587() -> Unit raise {
  let t3028 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3027 = @simp.asm_rewrite_tac(@list.List([]))
  let t3029 = @tactics.then_tac(
    @tactics.then_tac(@tactics.match_mp_tac(thm_store.get("HAS_SIZE_IMAGE_INJ")), t3027),
    t3028,
  )
  let t3026 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3025 = @simp.asm_rewrite_tac(@list.List([]))
  let t3023 = @term_syntax.parse_term("(f : (A) -> B)")
  let t3024 = @term_syntax.parse_term("(t : (B) -> Bool)")
  let t3030 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.mp_tac(
          @bool.ispecl(
            @list.List([@term_syntax.parse_term("(s : (A) -> Bool)"), t3024, t3023]),
            thm_store.get("SURJECTIVE_IFF_INJECTIVE_GEN"),
          ),
        ),
        t3025,
      ),
      t3026,
    ),
    t3029,
  ])
  let t3022 = @tactics.subgoal_then(
    @term_syntax.parse_term("{(x : B) | IN(x, (t : (B) -> Bool)) && (P : (B) -> Bool)(x)} == IMAGE((f : (A) -> B), {(x : A) | IN(x, (s : (A) -> Bool)) && P(f(x))})"),
    (x3019 : @kernel.Thm) => @tactics.subst1_tac(x3019),
  )
  let t3031 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3022),
    t3030,
  )
  thm_store.set("HAS_SIZE_IMAGE_INJ_RESTRICT",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ P : (B) -> Bool, ∀ n : Num, FINITE(s) && FINITE(t) && CARD(s) == CARD(t) && SUBSET(IMAGE(f, s), t) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y) && HAS_SIZE({(x : A) | IN(x, s) && P(f(x))}, n) → HAS_SIZE({(x : B) | IN(x, t) && P(x)}, n)"),
      t3031,
    ),
  )
}

///|
/// CARD_LE_INJ
fn step_588() -> Unit raise {
  let t3057 = @meson.asm_meson_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_IMAGE")]))
  let t3056 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT"), thm_store.get("SUBSET"), thm_store.get("IN_IMAGE")]))
  let t3055 = @tactics.exists_tac(
    @term_syntax.parse_term("(z : A) => if z == (x : A) { (y : B) } else { (f : (A) -> B)(z) }"),
  )
  let t3054 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(f : (A) -> B)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t3053 = @simp.asm_rewrite_tac(@list.List([]))
  let t3049 = @term_syntax.parse_term("(t : (B) -> Bool)")
  let t3052 = @tactics.first_x_assum(fn(
    x3051 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3050 : @kernel.Thm) => @bool.spec(t3049, x3050))(x3051))
  })
  let t3045 = @simp.rewrite_tac(@list.List([@arith.thm("LE_SUC")]))
  let t3044 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      fn(
        _ : @kernel.Thm,
      ) -> @tactics.Tactic {
        @tactics.all_tac
      },
      @tactics.strip_assume_tac,
    ),
  )
  let t3042 = @simp.simp_tac(@list.List([thm_store.get("CARD_CLAUSES")]))
  let t3040 = @term_syntax.parse_term("(t : (B) -> Bool)")
  let t3041 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(y : B)"), t3040]),
  )
  let t3039 = @simp.rewrite_tac(
    @list.List([thm_store.get("CARD_CLAUSES"), @arith.thm("LE"), @nums.thm("NOT_SUC")]),
  )
  let t3038 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t3036 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t3037 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(x : A)"), t3036]),
  )
  let t3035 = @simp.simp_tac(@list.List([thm_store.get("CARD_CLAUSES")]))
  let t3034 = @simp.rewrite_tac(
    @list.List([thm_store.get("IMAGE_CLAUSES"), thm_store.get("EMPTY_SUBSET"), thm_store.get("NOT_IN_EMPTY")]),
  )
  let t3033 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t3032 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t3058 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.then_tac(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.then_tac(
                                      @tactics.then_tac(
                                        @simp.rewrite_tac(
                                          @list.List([@theorems.thm("IMP_CONJ")]),
                                        ),
                                        t3032,
                                      ),
                                      t3033,
                                    ),
                                    t3034,
                                  ),
                                  t3035,
                                ),
                                t3037,
                              ),
                              @tactics.strip_tac,
                            ),
                            t3038,
                          ),
                          t3039,
                        ),
                        t3041,
                      ),
                      t3042,
                    ),
                    t3044,
                  ),
                  t3045,
                ),
                @tactics.strip_tac,
              ),
              t3052,
            ),
            t3053,
          ),
          t3054,
        ),
        t3055,
      ),
      t3056,
    ),
    t3057,
  )
  thm_store.set("CARD_LE_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) && CARD(s) <= CARD(t) → (∃ f : (A) -> B, SUBSET(IMAGE(f, s), t) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y))"),
      t3058,
    ),
  )
}

///|
/// FORALL_IN_CLAUSES
fn step_589() -> Unit raise {
  let t3059 = @meson.meson_tac(@list.List([]))
  let t3060 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY")])),
    t3059,
  )
  thm_store.set("FORALL_IN_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : (A) -> Bool, (∀ x : A, IN(x, {}) → P(x)) == true) && (∀ P : (A) -> Bool, ∀ a : A, ∀ s : (A) -> Bool, (∀ x : A, IN(x, INSERT(a, s)) → P(x)) == (P(a) && (∀ x : A, IN(x, s) → P(x))))"),
      t3060,
    ),
  )
}

///|
/// EXISTS_IN_CLAUSES
fn step_590() -> Unit raise {
  let t3061 = @meson.meson_tac(@list.List([]))
  let t3062 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY")])),
    t3061,
  )
  thm_store.set("EXISTS_IN_CLAUSES",
    @tactics.prove(
      @term_syntax.parse_term("(∀ P : (A) -> Bool, (∃ x : A, IN(x, {}) && P(x)) == false) && (∀ P : (A) -> Bool, ∀ a : A, ∀ s : (A) -> Bool, (∃ x : A, IN(x, INSERT(a, s)) && P(x)) == (P(a) || (∃ x : A, IN(x, s) && P(x))))"),
      t3062,
    ),
  )
}

///|
/// INJECTIVE_ON_IMAGE
fn step_591() -> Unit raise {
  let t3075 = set_tac(@list.List([]))
  let t3074 = @simp.asm_rewrite_tac(
    @list.List([thm_store.get("SING_SUBSET"), thm_store.get("IMAGE_CLAUSES")]),
  )
  let t3069 = @term_syntax.parse_term("{(y : A)}")
  let t3070 = @list.List([@term_syntax.parse_term("{(x : A)}"), t3069])
  let t3073 = @tactics.first_x_assum(fn(
    x3072 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3071 : @kernel.Thm) => @bool.specl(t3070, x3071))(x3072))
  })
  let t3064 = @term_syntax.parse_term("(y : A)")
  let t3065 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(x : A)"), t3064]),
  )
  let t3063 = @list.List([@tactics.disch_tac, set_tac(@list.List([]))])
  let t3076 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.eq_tac,
              ),
              t3063,
            ),
            t3065,
          ),
          @tactics.strip_tac,
        ),
        t3073,
      ),
      t3074,
    ),
    t3075,
  )
  thm_store.set("INJECTIVE_ON_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ u : (A) -> Bool, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, SUBSET(s, u) && SUBSET(t, u) && IMAGE(f, s) == IMAGE(f, t) → s == t) == (∀ x : A, ∀ y : A, IN(x, u) && IN(y, u) && f(x) == f(y) → x == y)"),
      t3076,
    ),
  )
}

///|
/// INJECTIVE_IMAGE
fn step_592() -> Unit raise {
  let t3078 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIV"), thm_store.get("SUBSET_UNIV")]))
  let t3077 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t3079 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.mp_tac(
        @bool.ispecl(
          @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t3077]),
          thm_store.get("INJECTIVE_ON_IMAGE"),
        ),
      ),
    ),
    t3078,
  )
  thm_store.set("INJECTIVE_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ s : (A) -> Bool, ∀ t : (A) -> Bool, IMAGE(f, s) == IMAGE(f, t) → s == t) == (∀ x : A, ∀ y : A, f(x) == f(y) → x == y)"),
      t3079,
    ),
  )
}

///|
/// SURJECTIVE_ON_IMAGE
fn step_593() -> Unit raise {
  let t3089 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3088 = @tactics.exists_tac(
    @term_syntax.parse_term("{(x : A) | IN(x, (u : (A) -> Bool)) && IN((f : (A) -> B)(x), (t : (B) -> Bool))}"),
  )
  let t3090 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.disch_tac,
          @tactics.x_gen_tac(@term_syntax.parse_term("(t : (B) -> Bool)")),
        ),
        @tactics.disch_tac,
      ),
      t3088,
    ),
    t3089,
  )
  let t3087 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3083 = @term_syntax.parse_term("{(y : B)}")
  let t3086 = @tactics.first_x_assum(fn(
    x3085 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3084 : @kernel.Thm) => @bool.spec(t3083, x3084))(x3085))
  })
  let t3091 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.disch_tac,
            @tactics.x_gen_tac(@term_syntax.parse_term("(y : B)")),
          ),
          @tactics.disch_tac,
        ),
        t3086,
      ),
      t3087,
    ),
    t3090,
  ])
  let t3092 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac),
    t3091,
  )
  thm_store.set("SURJECTIVE_ON_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ u : (A) -> Bool, ∀ v : (B) -> Bool, (∀ t : (B) -> Bool, SUBSET(t, v) → (∃ s : (A) -> Bool, SUBSET(s, u) && IMAGE(f, s) == t)) == (∀ y : B, IN(y, v) → (∃ x : A, IN(x, u) && f(x) == y))"),
      t3092,
    ),
  )
}

///|
/// SURJECTIVE_IMAGE
fn step_594() -> Unit raise {
  let t3095 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIV"), thm_store.get("SUBSET_UNIV")]))
  let t3093 = @term_syntax.parse_term("(UNIV : (B) -> Bool)")
  let t3094 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t3096 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.mp_tac(
        @bool.ispecl(
          @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t3094, t3093]),
          thm_store.get("SURJECTIVE_ON_IMAGE"),
        ),
      ),
    ),
    t3095,
  )
  thm_store.set("SURJECTIVE_IMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ t : (B) -> Bool, ∃ s : (A) -> Bool, IMAGE(f, s) == t) == (∀ y : B, ∃ x : A, f(x) == y)"),
      t3096,
    ),
  )
}

///|
/// INJECTIVE_ON_PREIMAGE
fn step_595() -> Unit raise {
  let t3108 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3103 = @term_syntax.parse_term("({} : (B) -> Bool)")
  let t3104 = @list.List([@term_syntax.parse_term("{(y : B)}"), t3103])
  let t3107 = @tactics.first_x_assum(fn(
    x3106 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3105 : @kernel.Thm) => @bool.specl(t3104, x3105))(x3106))
  })
  let t3099 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : B)"))
  let t3098 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSET")]))
  let t3097 = @list.List([
    @tactics.all_tac,
    @tactics.asm_tac(set_tac)(@list.List([])),
  ])
  let t3109 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.eq_tac,
              ),
              @tactics.disch_tac,
            ),
            t3097,
          ),
          t3098,
        ),
        t3099,
      ),
      t3107,
    ),
    t3108,
  )
  thm_store.set("INJECTIVE_ON_PREIMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ u : (B) -> Bool, (∀ t : (B) -> Bool, ∀ t' : (B) -> Bool, SUBSET(t, u) && SUBSET(t', u) && {(x : A) | IN(x, s) && IN(f(x), t)} == {(x : A) | IN(x, s) && IN(f(x), t')} → t == t') == SUBSET(u, IMAGE(f, s))"),
      t3109,
    ),
  )
}

///|
/// SURJECTIVE_ON_PREIMAGE
fn step_596() -> Unit raise {
  let t3130 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3129 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((f : (A) -> B), (k : (A) -> Bool))"))
  let t3131 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.x_gen_tac(@term_syntax.parse_term("(k : (A) -> Bool)")),
        @tactics.strip_tac,
      ),
      t3129,
    ),
    t3130,
  )
  let t3127 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3123 = @term_syntax.parse_term("{(x : A)}")
  let t3126 = @tactics.first_x_assum(fn(
    x3125 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3124 : @kernel.Thm) => @bool.spec(t3123, x3124))(x3125))
  })
  let t3119 = @term_syntax.parse_term("(y : A)")
  let t3128 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.map_every(
          @tactics.x_gen_tac,
          @list.List([@term_syntax.parse_term("(x : A)"), t3119]),
        ),
        @tactics.strip_tac,
      ),
      t3126,
    ),
    t3127,
  )
  let t3118 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3114 = @term_syntax.parse_term("{(x : A)}")
  let t3117 = @tactics.first_x_assum(fn(
    x3116 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3115 : @kernel.Thm) => @bool.spec(t3114, x3115))(x3116))
  })
  let t3110 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t3132 = @list.List([
    @tactics.thenl(
      @tactics.conj_tac,
      @list.List([
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @simp.rewrite_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE")])),
                t3110,
              ),
              @tactics.disch_tac,
            ),
            t3117,
          ),
          t3118,
        ),
        t3128,
      ]),
    ),
    t3131,
  ])
  let t3133 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.repeat_tac(@tactics.strip_tac),
        @tactics.eq_tac,
      ),
      @tactics.disch_tac,
    ),
    t3132,
  )
  thm_store.set("SURJECTIVE_ON_PREIMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, ∀ s : (A) -> Bool, ∀ u : (B) -> Bool, (∀ k : (A) -> Bool, SUBSET(k, s) → (∃ t : (B) -> Bool, SUBSET(t, u) && {(x : A) | IN(x, s) && IN(f(x), t)} == k)) == (SUBSET(IMAGE(f, s), u) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y))"),
      t3133,
    ),
  )
}

///|
/// INJECTIVE_PREIMAGE
fn step_597() -> Unit raise {
  let t3138 = set_tac(@list.List([]))
  let t3137 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIV"), thm_store.get("SUBSET_UNIV")]))
  let t3134 = @term_syntax.parse_term("(UNIV : (B) -> Bool)")
  let t3135 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t3136 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t3135, t3134]),
      thm_store.get("INJECTIVE_ON_PREIMAGE"),
    ),
  )
  let t3139 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3136),
      t3137,
    ),
    t3138,
  )
  thm_store.set("INJECTIVE_PREIMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ t : (B) -> Bool, ∀ t' : (B) -> Bool, {(x : A) | IN(f(x), t)} == {(x : A) | IN(f(x), t')} → t == t') == (IMAGE(f, UNIV) == UNIV)"),
      t3139,
    ),
  )
}

///|
/// SURJECTIVE_PREIMAGE
fn step_598() -> Unit raise {
  let t3144 = set_tac(@list.List([]))
  let t3143 = @simp.rewrite_tac(@list.List([thm_store.get("IN_UNIV"), thm_store.get("SUBSET_UNIV")]))
  let t3140 = @term_syntax.parse_term("(UNIV : (B) -> Bool)")
  let t3141 = @term_syntax.parse_term("(UNIV : (A) -> Bool)")
  let t3142 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t3141, t3140]),
      thm_store.get("SURJECTIVE_ON_PREIMAGE"),
    ),
  )
  let t3145 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3142),
      t3143,
    ),
    t3144,
  )
  thm_store.set("SURJECTIVE_PREIMAGE",
    @tactics.prove(
      @term_syntax.parse_term("∀ f : (A) -> B, (∀ k : (A) -> Bool, ∃ t : (B) -> Bool, {(x : A) | IN(f(x), t)} == k) == (∀ x : A, ∀ y : A, f(x) == f(y) → x == y)"),
      t3145,
    ),
  )
}

///|
/// CARD_EQ_BIJECTION
fn step_599() -> Unit raise {
  let t3153 = @meson.meson_tac(@list.List([thm_store.get("SUBSET"), thm_store.get("IN_IMAGE")]))
  let t3152 = @simp.asm_simp_tac(@list.List([thm_store.get("SURJECTIVE_IFF_INJECTIVE_GEN")]))
  let t3151 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3150 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t3149 = @tactics.disch_then(fn(
    x3147 : @kernel.Thm,
  ) -> @tactics.Tactic {
    let th = x3147
    @tactics.then_tac(@tactics.strip_tac, @tactics.mp_tac(th))
  })
  let t3146 = @tactics.repeat_tac(
    @tactics.then_tac(
      @tactics.match_mp_tac(@theorems.thm("MONO_FORALL")),
      @tactics.gen_tac,
    ),
  )
  let t3154 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.mp_tac(thm_store.get("CARD_LE_INJ")), t3146),
            t3149,
          ),
          t3150,
        ),
        t3151,
      ),
      t3152,
    ),
    t3153,
  )
  thm_store.set("CARD_EQ_BIJECTION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) && CARD(s) == CARD(t) → (∃ f : (A) -> B, (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ y : B, IN(y, t) → (∃ x : A, IN(x, s) && f(x) == y)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y))"),
      t3154,
    ),
  )
}

///|
/// CARD_EQ_BIJECTIONS
fn step_600() -> Unit raise {
  let t3165 = @meson.meson_tac(@list.List([]))
  let t3164 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3163 = @simp.rewrite_tac(
    @list.List([
      @theorems.thm("LEFT_AND_EXISTS_THM"),
      @theorems.thm("RIGHT_AND_EXISTS_THM"),
    ]),
  )
  let t3162 = @simp.rewrite_tac(@list.List([thm_store.get("SURJECTIVE_ON_RIGHT_INVERSE")]))
  let t3161 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3158 = @drule.match_mp(thm_store.get("CARD_EQ_BIJECTION"))
  let t3160 = @tactics.disch_then(fn(
    x3159 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3158(x3159))
  })
  let t3166 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3160),
              t3161,
            ),
            t3162,
          ),
          @tactics.gen_tac,
        ),
        t3163,
      ),
      t3164,
    ),
    t3165,
  )
  thm_store.set("CARD_EQ_BIJECTIONS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) && CARD(s) == CARD(t) → (∃ f : (A) -> B, ∃ g : (B) -> A, (∀ x : A, IN(x, s) → IN(f(x), t) && g(f(x)) == x) && (∀ y : B, IN(y, t) → IN(g(y), s) && f(g(y)) == y))"),
      t3166,
    ),
  )
}

///|
/// CARD_EQ_BIJECTIONS_SPECIAL
fn step_601() -> Unit raise {
  let t3174 = @meson.asm_meson_tac(@list.List([]))
  let t3173 = @tactics.exists_tac(
    @term_syntax.parse_term("(y : B) => if y == (b : B) { (a : A) } else { (g : (B) -> A)(y) }"),
  )
  let t3172 = @tactics.exists_tac(
    @term_syntax.parse_term("(x : A) => if x == (a : A) { (b : B) } else { (f : (A) -> B)(x) }"),
  )
  let t3170 = @term_syntax.parse_term("(g : (B) -> A)")
  let t3171 = @tactics.map_every(
    @tactics.x_gen_tac,
    @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t3170]),
  )
  let t3169 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("FINITE_DELETE"),
      thm_store.get("CARD_DELETE"),
      thm_store.get("IN_DELETE"),
      @theorems.thm("LEFT_IMP_EXISTS_THM"),
    ]),
  )
  let t3167 = @term_syntax.parse_term("DELETE((t : (B) -> Bool), (b : B))")
  let t3168 = @tactics.mp_tac(
    @bool.ispecl(
      @list.List([@term_syntax.parse_term("DELETE((s : (A) -> Bool), (a : A))"), t3167]),
      thm_store.get("CARD_EQ_BIJECTIONS"),
    ),
  )
  let t3175 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3168),
              t3169,
            ),
            t3171,
          ),
          @tactics.strip_tac,
        ),
        t3172,
      ),
      t3173,
    ),
    t3174,
  )
  thm_store.set("CARD_EQ_BIJECTIONS_SPECIAL",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ a : A, ∀ b : B, FINITE(s) && FINITE(t) && CARD(s) == CARD(t) && IN(a, s) && IN(b, t) → (∃ f : (A) -> B, ∃ g : (B) -> A, f(a) == b && g(b) == a && (∀ x : A, IN(x, s) → IN(f(x), t) && g(f(x)) == x) && (∀ y : B, IN(y, t) → IN(g(y), s) && f(g(y)) == y))"),
      t3175,
    ),
  )
}

///|
/// BIJECTIONS_HAS_SIZE
fn step_602() -> Unit raise {
  let t3180 = @meson.asm_meson_tac(@list.List([]))
  let t3181 = @tactics.then_tac(
    @tactics.match_mp_tac(thm_store.get("HAS_SIZE_IMAGE_INJ")),
    t3180,
  )
  let t3182 = @list.List([@tactics.asm_tac(set_tac)(@list.List([])), t3181])
  let t3179 = @tactics.subgoal_then(
    @term_syntax.parse_term("(t : (B) -> Bool) == IMAGE((f : (A) -> B), (s : (A) -> Bool))"),
    (x3176 : @kernel.Thm) => @tactics.subst_all_tac(x3176),
  )
  let t3183 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3179),
    t3182,
  )
  thm_store.set("BIJECTIONS_HAS_SIZE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ f : (A) -> B, ∀ g : (B) -> A, (∀ x : A, IN(x, s) → IN(f(x), t) && g(f(x)) == x) && (∀ y : B, IN(y, t) → IN(g(y), s) && f(g(y)) == y) && HAS_SIZE(s, (n : Num)) → HAS_SIZE(t, n)"),
      t3183,
    ),
  )
}

///|
/// BIJECTIONS_HAS_SIZE_EQ
fn step_603() -> Unit raise {
  let t3195 = @meson.asm_meson_tac(@list.List([]))
  let t3192 = @term_syntax.parse_term("(f : (A) -> B)")
  let t3193 = @tactics.map_every(
    @tactics.exists_tac,
    @list.List([@term_syntax.parse_term("(g : (B) -> A)"), t3192]),
  )
  let t3188 = @term_syntax.parse_term("(g : (B) -> A)")
  let t3194 = @list.List([
    @tactics.map_every(
      @tactics.exists_tac,
      @list.List([@term_syntax.parse_term("(f : (A) -> B)"), t3188]),
    ),
    t3193,
  ])
  let t3184 = @tactics.match_mp_tac(
    @simp.once_rewrite_rule(
      @list.List([
        @class.taut(
          @term_syntax.parse_term("((a : Bool) && (b : Bool) && (c : Bool) → (d : Bool)) == (a && b → c → d)"),
        ),
      ]),
    )(thm_store.get("BIJECTIONS_HAS_SIZE")),
  )
  let t3196 = @tactics.then_tac(
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.repeat_tac(@tactics.strip_tac),
          @tactics.eq_tac,
        ),
        t3184,
      ),
      t3194,
    ),
    t3195,
  )
  thm_store.set("BIJECTIONS_HAS_SIZE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ f : (A) -> B, ∀ g : (B) -> A, (∀ x : A, IN(x, s) → IN(f(x), t) && g(f(x)) == x) && (∀ y : B, IN(y, t) → IN(g(y), s) && f(g(y)) == y) → (∀ n : Num, HAS_SIZE(s, n) == HAS_SIZE(t, n))"),
      t3196,
    ),
  )
}

///|
/// BIJECTIONS_CARD_EQ
fn step_604() -> Unit raise {
  let t3206 = @meson.meson_tac(@list.List([thm_store.get("HAS_SIZE")]))
  let t3203 = @drule.match_mp(thm_store.get("BIJECTIONS_HAS_SIZE_EQ"))
  let t3205 = @tactics.disch_then(
    @tactics.conjuncts_then2(
      (x3197 : @kernel.Thm) => @tactics.mp_tac(x3197),
      fn(
        x3204 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.mp_tac)(t3203(x3204))
      },
    ),
  )
  let t3207 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3205),
    t3206,
  )
  thm_store.set("BIJECTIONS_CARD_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ f : (A) -> B, ∀ g : (B) -> A, (FINITE(s) || FINITE(t)) && (∀ x : A, IN(x, s) → IN(f(x), t) && g(f(x)) == x) && (∀ y : B, IN(y, t) → IN(g(y), s) && f(g(y)) == y) → CARD(s) == CARD(t)"),
      t3207,
    ),
  )
}

///|
/// WF_FINITE
fn step_605() -> Unit raise {
  let t3232 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_0")]))
  let t3231 = @simp.rewrite_tac(@list.List([thm_store.get("IN_ELIM_THM")]))
  let t3230 = @simp.rewrite_tac(
    @list.List([thm_store.get("SUBSET"), thm_store.get("FORALL_IN_IMAGE"), thm_store.get("IN_UNIV"), thm_store.get("IN_INSERT")]),
  )
  let t3229 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FINITE_INSERT")]))
  let t3228 = @tactics.exists_tac(
    @term_syntax.parse_term("INSERT((s : (Num) -> A)(0), {(y : A) | (op_lt_lt : (A, A) -> Bool)(y, s(0))})"),
  )
  let t3227 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t3226 = @simp.rewrite_tac(@list.List([thm_store.get("INFINITE")]))
  let t3225 = @simp.rewrite_tac(@list.List([thm_store.get("num_INFINITE")]))
  let t3221 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t3224 = @tactics.disch_then(fn(
    x3223 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3222 : @kernel.Thm) => @bool.spec(t3221, x3222))(x3223))
  })
  let t3217 = @list.List([
    @meson.asm_meson_tac(@list.List([@arith.thm("LT_CASES")])),
    @tactics.all_tac,
  ])
  let t3216 = @tactics.mp_tac(
    @bool.ispec(@term_syntax.parse_term("(s : (Num) -> A)"), thm_store.get("INFINITE_IMAGE_INJ")),
  )
  let t3214 = @meson.asm_meson_tac(@list.List([]))
  let t3215 = @list.List([
    @tactics.then_tac(
      @tactics.match_mp_tac(@arith.thm("TRANSITIVE_STEPWISE_LT")),
      t3214,
    ),
    @tactics.all_tac,
  ])
  let t3213 = @tactics.subgoal_then(
    @term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → (op_lt_lt : (A, A) -> Bool)((s : (Num) -> A)(n), s(m))"),
    (x3210 : @kernel.Thm) => @tactics.assume_tac(x3210),
  )
  let t3209 = @tactics.disch_then(
    @tactics.x_choose_then(@term_syntax.parse_term("(s : (Num) -> A)"))(
      @tactics.strip_assume_tac,
    ),
  )
  let t3208 = @simp.rewrite_tac(@list.List([@wf.thm("WF_DCHAIN")]))
  let t3233 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.thenl(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @tactics.thenl(
                              @tactics.then_tac(
                                @tactics.then_tac(
                                  @tactics.then_tac(
                                    @tactics.repeat_tac(@tactics.strip_tac),
                                    t3208,
                                  ),
                                  t3209,
                                ),
                                t3213,
                              ),
                              t3215,
                            ),
                            t3216,
                          ),
                          @tactics.ants_tac,
                        ),
                        t3217,
                      ),
                      t3224,
                    ),
                    t3225,
                  ),
                  t3226,
                ),
                t3227,
              ),
              t3228,
            ),
            t3229,
          ),
          t3230,
        ),
        @nums.induct_tac,
      ),
      t3231,
    ),
    t3232,
  )
  thm_store.set("WF_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ `<<` : (A, A) -> Bool, (∀ x : A, !`<<`(x, x)) && (∀ x : A, ∀ y : A, ∀ z : A, `<<`(x, y) && `<<`(y, z) → `<<`(x, z)) && (∀ x : A, FINITE({(y : A) | `<<`(y, x)})) → WF(`<<`)"),
      t3233,
    ),
  )
}

///|
/// WF_PSUBSET
fn step_606() -> Unit raise {
  let t3241 = set_tac(@list.List([]))
  let t3240 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_POWERSET")]))
  let t3239 = @tactics.exists_tac(
    @term_syntax.parse_term("{(t : (A) -> Bool) | SUBSET(t, (s : (A) -> Bool))}"),
  )
  let t3238 = @tactics.match_mp_tac(thm_store.get("FINITE_SUBSET"))
  let t3236 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))
  let t3237 = @list.List([set_tac(@list.List([])), t3236])
  let t3235 = @simp.simp_tac(@list.List([@theorems.thm("CONJ_ASSOC")]))
  let t3234 = @tactics.match_mp_tac(thm_store.get("WF_FINITE"))
  let t3242 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.thenl(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.repeat_tac(@tactics.strip_tac),
                  t3234,
                ),
                t3235,
              ),
              @tactics.conj_tac,
            ),
            t3237,
          ),
          t3238,
        ),
        t3239,
      ),
      t3240,
    ),
    t3241,
  )
  thm_store.set("WF_PSUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, FINITE(s) → WF((t1 : (A) -> Bool) => (t2 : (A) -> Bool) => PSUBSET(t1, t2) && SUBSET(t2, s))"),
      t3242,
    ),
  )
}

///|
/// le_c
fn step_607() -> Unit raise {
  thm_store.set("le_c",
    @pair.new_definition(
      @term_syntax.parse_term("(op_lt_eq_us_c : ((A) -> Bool, (B) -> Bool) -> Bool)((s : (A) -> Bool), (t : (B) -> Bool)) == (∃ f : (A) -> B, (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y))"),
    ),
  )
}

///|
/// lt_c
fn step_608() -> Unit raise {
  thm_store.set("lt_c",
    @pair.new_definition(
      @term_syntax.parse_term("(op_lt_us_c : ((A) -> Bool, (B) -> Bool) -> Bool)((s : (A) -> Bool), (t : (B) -> Bool)) == (op_lt_eq_us_c(s, t) && !op_lt_eq_us_c(t, s))"),
    ),
  )
}

///|
/// eq_c
fn step_609() -> Unit raise {
  thm_store.set("eq_c",
    @pair.new_definition(
      @term_syntax.parse_term("(op_eq_us_c : ((A) -> Bool, (B) -> Bool) -> Bool)((s : (A) -> Bool), (t : (B) -> Bool)) == (∃ f : (A) -> B, (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ y : B, IN(y, t) → existsunique((x : A) => IN(x, s) && f(x) == y)))"),
    ),
  )
}

///|
/// ge_c
fn step_610() -> Unit raise {
  thm_store.set("ge_c",
    @pair.new_definition(
      @term_syntax.parse_term("(op_gt_eq_us_c : ((A) -> Bool, (B) -> Bool) -> Bool)((s : (A) -> Bool), (t : (B) -> Bool)) == op_lt_eq_us_c(t, s)"),
    ),
  )
}

///|
/// gt_c
fn step_611() -> Unit raise {
  thm_store.set("gt_c",
    @pair.new_definition(
      @term_syntax.parse_term("(op_gt_us_c : ((A) -> Bool, (B) -> Bool) -> Bool)((s : (A) -> Bool), (t : (B) -> Bool)) == op_lt_us_c(t, s)"),
    ),
  )
}

///|
/// LE_C
fn step_612() -> Unit raise {
  let t3243 = @meson.meson_tac(@list.List([]))
  let t3244 = @tactics.then_tac(
    @simp.rewrite_tac(
      @list.List([
        thm_store.get("le_c"),
        thm_store.get("INJECTIVE_ON_LEFT_INVERSE"),
        thm_store.get("SURJECTIVE_ON_RIGHT_INVERSE"),
        @class.thm("RIGHT_IMP_EXISTS_THM"),
        @class.thm("SKOLEM_THM"),
        @theorems.thm("RIGHT_AND_EXISTS_THM"),
      ]),
    ),
    t3243,
  )
  thm_store.set("LE_C",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (B) -> Bool, ∀ t : (A) -> Bool, op_lt_eq_us_c(s, t) == (∃ g : (A) -> B, ∀ x : B, IN(x, s) → (∃ y : A, IN(y, t) && g(y) == x))"),
      t3244,
    ),
  )
}

///|
/// GE_C
fn step_613() -> Unit raise {
  let t3245 = @meson.meson_tac(@list.List([]))
  let t3246 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("ge_c"), thm_store.get("LE_C")])),
    t3245,
  )
  thm_store.set("GE_C",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, op_gt_eq_us_c(s, t) == (∃ f : (A) -> B, ∀ y : B, IN(y, t) → (∃ x : A, IN(x, s) && y == f(x)))"),
      t3246,
    ),
  )
}

///|
/// COUNTABLE
fn step_614() -> Unit raise {
  thm_store.set("COUNTABLE",
    @pair.new_definition(
      @term_syntax.parse_term("(COUNTABLE : ((A) -> Bool) -> Bool)((t : (A) -> Bool)) == (op_gt_eq_us_c : ((Num) -> Bool, (A) -> Bool) -> Bool)((UNIV : (Num) -> Bool), t)"),
    ),
  )
}

///|
/// sup
fn step_615() -> Unit raise {
  thm_store.set("sup",
    @pair.new_definition(
      @term_syntax.parse_term("(sup : ((Real) -> Bool) -> Real)((s : (Real) -> Bool)) == select((a : Real) => (∀ x : Real, IN(x, s) → x <= a) && (∀ b : Real, (∀ x : Real, IN(x, s) → x <= b) → a <= b))"),
    ),
  )
}

///|
/// SUP_EQ
fn step_616() -> Unit raise {
  let t3247 = @simp.simp_tac(@list.List([thm_store.get("sup")]))
  thm_store.set("SUP_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, (∀ b : Real, (∀ x : Real, IN(x, s) → x <= b) == (∀ x : Real, IN(x, t) → x <= b)) → sup(s) == sup(t)"),
      t3247,
    ),
  )
}

///|
/// SUP
fn step_617() -> Unit raise {
  let t3251 = @meson.asm_meson_tac(@list.List([thm_store.get("MEMBER_NOT_EMPTY")]))
  let t3250 = @tactics.match_mp_tac(@realax.thm("REAL_COMPLETE"))
  let t3249 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3248 = @tactics.conv_tac(@equal.once_depth_conv(@class.select_conv))
  let t3252 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("sup")])), t3248),
        t3249,
      ),
      t3250,
    ),
    t3251,
  )
  thm_store.set("SUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, !(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → x <= b) → (∀ x : Real, IN(x, s) → x <= sup(s)) && (∀ b : Real, (∀ x : Real, IN(x, s) → x <= b) → sup(s) <= b)"),
      t3252,
    ),
  )
}

///|
/// SUP_FINITE_LEMMA
fn step_618() -> Unit raise {
  let t3256 = @meson.meson_tac(
    @list.List([@realax.thm("REAL_LE_TOTAL"), @realax.thm("REAL_LE_TRANS")]),
  )
  let t3255 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("MEMBER_NOT_EMPTY"))]))
  let t3254 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_INSERT_EMPTY"), thm_store.get("IN_INSERT")]))
  let t3253 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t3257 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
          t3253,
        ),
        t3254,
      ),
      t3255,
    ),
    t3256,
  )
  thm_store.set("SUP_FINITE_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, FINITE(s) && !(s == {}) → (∃ b : Real, IN(b, s) && (∀ x : Real, IN(x, s) → x <= b))"),
      t3257,
    ),
  )
}

///|
/// SUP_FINITE
fn step_619() -> Unit raise {
  let t3264 = @meson.asm_meson_tac(
    @list.List([@realax.thm("REAL_LE_ANTISYM"), @realax.thm("REAL_LE_TOTAL"), thm_store.get("SUP")]),
  )
  let t3261 = @drule.match_mp(thm_store.get("SUP_FINITE_LEMMA"))
  let t3263 = @tactics.first_assum(fn(
    x3262 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3261(x3262))
  })
  let t3265 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac),
      t3263,
    ),
    t3264,
  )
  thm_store.set("SUP_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, FINITE(s) && !(s == {}) → IN(sup(s), s) && (∀ x : Real, IN(x, s) → x <= sup(s))"),
      t3265,
    ),
  )
}

///|
/// REAL_LE_SUP_FINITE
fn step_620() -> Unit raise {
  let t3266 = @meson.meson_tac(
    @list.List([thm_store.get("SUP_FINITE"), @realax.thm("REAL_LE_TRANS")]),
  )
  thm_store.set("REAL_LE_SUP_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, FINITE(s) && !(s == {}) → (a <= sup(s)) == (∃ x : Real, IN(x, s) && a <= x)"),
      t3266,
    ),
  )
}

///|
/// REAL_SUP_LE_FINITE
fn step_621() -> Unit raise {
  let t3267 = @meson.meson_tac(
    @list.List([thm_store.get("SUP_FINITE"), @realax.thm("REAL_LE_TRANS")]),
  )
  thm_store.set("REAL_SUP_LE_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, FINITE(s) && !(s == {}) → (sup(s) <= a) == (∀ x : Real, IN(x, s) → x <= a)"),
      t3267,
    ),
  )
}

///|
/// REAL_LT_SUP_FINITE
fn step_622() -> Unit raise {
  let t3268 = @meson.meson_tac(
    @list.List([thm_store.get("SUP_FINITE"), @realarith.thm("REAL_LTE_TRANS")]),
  )
  thm_store.set("REAL_LT_SUP_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, FINITE(s) && !(s == {}) → (a < sup(s)) == (∃ x : Real, IN(x, s) && a < x)"),
      t3268,
    ),
  )
}

///|
/// REAL_SUP_LT_FINITE
fn step_623() -> Unit raise {
  let t3269 = @meson.meson_tac(
    @list.List([thm_store.get("SUP_FINITE"), @realarith.thm("REAL_LET_TRANS")]),
  )
  thm_store.set("REAL_SUP_LT_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, FINITE(s) && !(s == {}) → (sup(s) < a) == (∀ x : Real, IN(x, s) → x < a)"),
      t3269,
    ),
  )
}

///|
/// REAL_SUP_UNIQUE
fn step_624() -> Unit raise {
  let t3272 = @meson.asm_meson_tac(
    @list.List([@real.thm("REAL_NOT_LE"), @realax.thm("REAL_LE_ANTISYM")]),
  )
  let t3271 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t3270 = @simp.rewrite_tac(@list.List([thm_store.get("sup")]))
  let t3273 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3270),
      t3271,
    ),
    t3272,
  )
  thm_store.set("REAL_SUP_UNIQUE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ b : Real, (∀ x : Real, IN(x, s) → x <= b) && (∀ b' : Real, b' < b → (∃ x : Real, IN(x, s) && b' < x)) → sup(s) == b"),
      t3273,
    ),
  )
}

///|
/// REAL_SUP_LE
fn step_625() -> Unit raise {
  let t3274 = @meson.meson_tac(@list.List([thm_store.get("SUP")]))
  thm_store.set("REAL_SUP_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ b : Real, !((s : (Real) -> Bool) == {}) && (∀ x : Real, IN(x, s) → x <= b) → sup(s) <= b"),
      t3274,
    ),
  )
}

///|
/// REAL_SUP_LE_SUBSET
fn step_626() -> Unit raise {
  let t3277 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3276 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("(t : (Real) -> Bool)"), thm_store.get("SUP")),
  )
  let t3275 = @tactics.match_mp_tac(thm_store.get("REAL_SUP_LE"))
  let t3278 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3275),
      t3276,
    ),
    t3277,
  )
  thm_store.set("REAL_SUP_LE_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, !(s == {}) && SUBSET(s, t) && (∃ b : Real, ∀ x : Real, IN(x, t) → x <= b) → sup(s) <= sup(t)"),
      t3278,
    ),
  )
}

///|
/// REAL_SUP_BOUNDS
fn step_627() -> Unit raise {
  let t3288 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_TRANS")]))
  let t3285 = @simp.gen_rewrite_rule(
    fn(
      x3284 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x3284
    },
    @list.List([@equal.gsym(thm_store.get("MEMBER_NOT_EMPTY"))]),
  )
  let t3287 = @tactics.first_x_assum(fn(
    x3286 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3285(x3286))
  })
  let t3280 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t3279 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("(s : (Real) -> Bool)"), thm_store.get("SUP")),
  )
  let t3289 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.gen_tac),
              @tactics.strip_tac,
            ),
            t3279,
          ),
          @tactics.ants_tac,
        ),
        t3280,
      ),
      t3287,
    ),
    t3288,
  )
  thm_store.set("REAL_SUP_BOUNDS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, ∀ b : Real, !(s == {}) && (∀ x : Real, IN(x, s) → a <= x && x <= b) → a <= sup(s) && sup(s) <= b"),
      t3289,
    ),
  )
}

///|
/// REAL_ABS_SUP_LE
fn step_628() -> Unit raise {
  let t3290 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@real.thm("REAL_BOUNDS_LE")), thm_store.get("REAL_SUP_BOUNDS")]),
  )
  thm_store.set("REAL_ABS_SUP_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, !(s == {}) && (∀ x : Real, IN(x, s) → abs(x) <= a) → abs(sup(s)) <= a"),
      t3290,
    ),
  )
}

///|
/// REAL_SUP_ASCLOSE
fn step_629() -> Unit raise {
  let t3291 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_SUP_BOUNDS")]))
  let t3292 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        @calc_rat.real_arith(
          @term_syntax.parse_term("(abs((x : Real) - (l : Real)) <= (e : Real)) == (l - e <= x && x <= l + e)"),
        ),
      ]),
    ),
    t3291,
  )
  thm_store.set("REAL_SUP_ASCLOSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ l : Real, ∀ e : Real, !(s == {}) && (∀ x : Real, IN(x, s) → abs(x - l) <= e) → abs(sup(s) - l) <= e"),
      t3292,
    ),
  )
}

///|
/// SUP_UNIQUE_FINITE
fn step_630() -> Unit raise {
  let t3293 = @meson.meson_tac(
    @list.List([
      @realax.thm("REAL_LE_REFL"),
      @realax.thm("REAL_LE_TRANS"),
      @realax.thm("REAL_LE_ANTISYM"),
    ]),
  )
  let t3294 = @tactics.then_tac(
    @simp.asm_simp_tac(
      @list.List([
        @equal.gsym(@realax.thm("REAL_LE_ANTISYM")),
        thm_store.get("REAL_LE_SUP_FINITE"),
        thm_store.get("REAL_SUP_LE_FINITE"),
        thm_store.get("NOT_INSERT_EMPTY"),
        thm_store.get("FINITE_INSERT"),
        thm_store.get("FINITE_EMPTY"),
      ]),
    ),
    t3293,
  )
  thm_store.set("SUP_UNIQUE_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, FINITE(s) && !(s == {}) → (sup(s) == (a : Real)) == (IN(a, s) && (∀ y : Real, IN(y, s) → y <= a))"),
      t3294,
    ),
  )
}

///|
/// SUP_INSERT_FINITE
fn step_631() -> Unit raise {
  let t3299 = @meson.asm_meson_tac(
    @list.List([thm_store.get("SUP_FINITE"), @realax.thm("REAL_LE_TOTAL"), @realax.thm("REAL_LE_TRANS")]),
  )
  let t3298 = @simp.asm_simp_tac(
    @list.List([thm_store.get("SUP_FINITE"), thm_store.get("IN_INSERT"), @realax.thm("REAL_LE_REFL")]),
  )
  let t3297 = @simp.rewrite_tac(@list.List([@realax.thm("real_max")]))
  let t3296 = @simp.rewrite_tac(@list.List([thm_store.get("IN_SING"), @realax.thm("REAL_LE_REFL")]))
  let t3295 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("SUP_UNIQUE_FINITE"),
      thm_store.get("FINITE_INSERT"),
      thm_store.get("FINITE_EMPTY"),
      thm_store.get("NOT_INSERT_EMPTY"),
      thm_store.get("FORALL_IN_INSERT"),
      thm_store.get("NOT_IN_EMPTY"),
    ]),
  )
  let t3300 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.strip_tac),
                @class.cond_cases_tac,
              ),
              t3295,
            ),
            t3296,
          ),
          t3297,
        ),
        @class.cond_cases_tac,
      ),
      t3298,
    ),
    t3299,
  )
  thm_store.set("SUP_INSERT_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ s : (Real) -> Bool, FINITE(s) → sup(INSERT(x, s)) == (if s == {} { x } else { max(x, sup(s)) })"),
      t3300,
    ),
  )
}

///|
/// SUP_SING
fn step_632() -> Unit raise {
  let t3301 = @simp.simp_tac(@list.List([thm_store.get("SUP_INSERT_FINITE"), thm_store.get("FINITE_EMPTY")]))
  thm_store.set("SUP_SING", @tactics.prove(@term_syntax.parse_term("∀ a : Real, sup({a}) == a"), t3301))
}

///|
/// SUP_INSERT_INSERT
fn step_633() -> Unit raise {
  let t3306 = @simp.asm_rewrite_tac(@list.List([]))
  let t3305 = @class.asm_cases_tac(
    @term_syntax.parse_term("∀ x : Real, IN(x, (s : (Real) -> Bool)) → x <= (c : Real)"),
  )
  let t3304 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_IN_INSERT")]))
  let t3303 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t3302 = @tactics.match_mp_tac(thm_store.get("SUP_EQ"))
  let t3307 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3302),
            t3303,
          ),
          t3304,
        ),
        t3305,
      ),
      t3306,
    ),
    @calc_rat.real_arith_tac,
  )
  thm_store.set("SUP_INSERT_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ s : (Real) -> Bool, sup(INSERT(b, INSERT(a, s))) == sup(INSERT(max(a, b), s))"),
      t3307,
    ),
  )
}

///|
/// REAL_LE_SUP
fn step_634() -> Unit raise {
  let t3308 = @meson.meson_tac(
    @list.List([thm_store.get("SUP"), thm_store.get("MEMBER_NOT_EMPTY"), @realax.thm("REAL_LE_TRANS")]),
  )
  thm_store.set("REAL_LE_SUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, ∀ b : Real, ∀ y : Real, IN(y, s) && a <= y && (∀ x : Real, IN(x, s) → x <= b) → a <= sup(s)"),
      t3308,
    ),
  )
}

///|
/// REAL_SUP_LE_EQ
fn step_635() -> Unit raise {
  let t3309 = @meson.meson_tac(@list.List([thm_store.get("SUP"), @realax.thm("REAL_LE_TRANS")]))
  thm_store.set("REAL_SUP_LE_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ y : Real, !(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → x <= b) → (sup(s) <= y) == (∀ x : Real, IN(x, s) → x <= y)"),
      t3309,
    ),
  )
}

///|
/// SUP_UNIQUE
fn step_636() -> Unit raise {
  let t3315 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3314 = @tactics.match_mp_tac(thm_store.get("SUP_EQ"))
  let t3313 = @simp.gen_rewrite_tac(
    fn(
      x3310 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3311 = @equal.rand_conv(x3310)
      fn(x3312 : @kernel.Term) -> @kernel.Thm raise { s3311(x3312) }
    },
    @list.List([@equal.gsym(thm_store.get("SUP_SING"))]),
  )
  let t3316 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3313),
      t3314,
    ),
    t3315,
  )
  thm_store.set("SUP_UNIQUE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ b : Real, (∀ c : Real, (∀ x : Real, IN(x, s) → x <= c) == (b <= c)) → sup(s) == b"),
      t3316,
    ),
  )
}

///|
/// SUP_UNION
fn step_637() -> Unit raise {
  let t3319 = @meson.asm_meson_tac(
    @list.List([thm_store.get("SUP"), @realax.thm("REAL_LE_TRANS")]),
  )
  let t3318 = @simp.rewrite_tac(
    @list.List([thm_store.get("FORALL_IN_UNION"), @real.thm("REAL_MAX_LE")]),
  )
  let t3317 = @tactics.match_mp_tac(thm_store.get("SUP_UNIQUE"))
  let t3320 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3317),
      t3318,
    ),
    t3319,
  )
  thm_store.set("SUP_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, !(s == {}) && !(t == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → x <= b) && (∃ c : Real, ∀ x : Real, IN(x, t) → x <= c) → sup(UNION(s, t)) == max(sup(s), sup(t))"),
      t3320,
    ),
  )
}

///|
/// ELEMENT_LE_SUP
fn step_638() -> Unit raise {
  let t3321 = @meson.meson_tac(
    @list.List([thm_store.get("REAL_LE_SUP"), @realax.thm("REAL_LE_REFL")]),
  )
  thm_store.set("ELEMENT_LE_SUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, (∃ b : Real, ∀ x : Real, IN(x, s) → x <= b) && IN(a, s) → a <= sup(s)"),
      t3321,
    ),
  )
}

///|
/// SUP_APPROACH
fn step_639() -> Unit raise {
  let t3344 = @meson.asm_meson_tac(@list.List([]))
  let t3343 = @tactics.remove_then("sup", @tactics.match_mp_tac)
  let t3342 = @theorems.intro_tac("_ sup")
  let t3337 = @drule.match_mp(thm_store.get("SUP"))
  let t3341 = @tactics.hyp_tac(
    fn(
      x3340 : @list.List[@kernel.Thm],
    ) -> @tactics.Tactic raise {
      (fn(
        x3338 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.mp_tac)(t3337(x3338))
      })(
        ((x3339 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x3339))(
          x3340,
        ),
      )
    },
    "npty bound",
  )(@list.List([]))
  let t3333 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT")]))
  let t3332 = @tactics.remove_then("lt", (x3329 : @kernel.Thm) => @tactics.mp_tac(x3329))
  let t3326 = @simp.rewrite_rule(
    @list.List([
      @class.thm("NOT_EXISTS_THM"),
      @class.thm("DE_MORGAN_THM"),
      @realarith.thm("REAL_NOT_LT"),
    ]),
  )
  let t3328 = @class.refute_then(fn(
    x3327 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    ((x3323 : @kernel.Thm) => @tactics.label_tac("hp", x3323))(t3326(x3327))
  })
  let t3345 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @theorems.intro_tac("forall s c; npty bound lt"),
                t3328,
              ),
              t3332,
            ),
            t3333,
          ),
          t3341,
        ),
        t3342,
      ),
      t3343,
    ),
    t3344,
  )
  thm_store.set("SUP_APPROACH",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ c : Real, !(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → x <= b) && c < sup(s) → (∃ x : Real, IN(x, s) && c < x)"),
      t3345,
    ),
  )
}

///|
/// REAL_MAX_SUP
fn step_640() -> Unit raise {
  let t3347 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_TOTAL")]))
  let t3346 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY")]))
  let t3348 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.simp_tac(
        @list.List([
          @equal.gsym(@realax.thm("REAL_LE_ANTISYM")),
          thm_store.get("REAL_SUP_LE_FINITE"),
          thm_store.get("REAL_LE_SUP_FINITE"),
          thm_store.get("FINITE_RULES"),
          thm_store.get("NOT_INSERT_EMPTY"),
          @real.thm("REAL_MAX_LE"),
          @real.thm("REAL_LE_MAX"),
        ]),
      ),
      t3346,
    ),
    t3347,
  )
  thm_store.set("REAL_MAX_SUP",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, max(x, y) == sup({x, y})"), t3348),
  )
}

///|
/// inf
fn step_641() -> Unit raise {
  thm_store.set("inf",
    @pair.new_definition(
      @term_syntax.parse_term("(inf : ((Real) -> Bool) -> Real)((s : (Real) -> Bool)) == select((a : Real) => (∀ x : Real, IN(x, s) → a <= x) && (∀ b : Real, (∀ x : Real, IN(x, s) → b <= x) → b <= a))"),
    ),
  )
}

///|
/// INF_EQ
fn step_642() -> Unit raise {
  let t3349 = @simp.simp_tac(@list.List([thm_store.get("inf")]))
  thm_store.set("INF_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, (∀ a : Real, (∀ x : Real, IN(x, s) → a <= x) == (∀ x : Real, IN(x, t) → a <= x)) → inf(s) == inf(t)"),
      t3349,
    ),
  )
}

///|
/// INF
fn step_643() -> Unit raise {
  let t3358 = @meson.asm_meson_tac(
    @list.List([
      @calc_int.thm("REAL_NEG_NEG"),
      thm_store.get("MEMBER_NOT_EMPTY"),
      @calc_int.thm("REAL_LE_NEG2"),
    ]),
  )
  let t3357 = @simp.rewrite_tac(
    @list.List([@equal.gsym(thm_store.get("MEMBER_NOT_EMPTY")), thm_store.get("IN_IMAGE")]),
  )
  let t3356 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == sup(IMAGE(op_minus_minus, (s : (Real) -> Bool)))"))
  let t3355 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_NEG_NEG")]))
  let t3354 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("IMAGE(op_minus_minus, (s : (Real) -> Bool))"), thm_store.get("SUP")),
  )
  let t3353 = @tactics.exists_tac(@term_syntax.parse_term("-sup(IMAGE(op_minus_minus, (s : (Real) -> Bool)))"))
  let t3352 = @simp.once_rewrite_tac(
    @list.List([@equal.gsym(@calc_int.thm("REAL_LE_NEG2"))]),
  )
  let t3351 = @tactics.conv_tac(@equal.once_depth_conv(@class.select_conv))
  let t3350 = @simp.rewrite_tac(@list.List([thm_store.get("inf")]))
  let t3359 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac),
                    t3350,
                  ),
                  t3351,
                ),
                t3352,
              ),
              t3353,
            ),
            t3354,
          ),
          t3355,
        ),
        t3356,
      ),
      t3357,
    ),
    t3358,
  )
  thm_store.set("INF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, !(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → b <= x) → (∀ x : Real, IN(x, s) → inf(s) <= x) && (∀ b : Real, (∀ x : Real, IN(x, s) → b <= x) → b <= inf(s))"),
      t3359,
    ),
  )
}

///|
/// INF_FINITE_LEMMA
fn step_644() -> Unit raise {
  let t3363 = @meson.meson_tac(
    @list.List([@realax.thm("REAL_LE_TOTAL"), @realax.thm("REAL_LE_TRANS")]),
  )
  let t3362 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("MEMBER_NOT_EMPTY"))]))
  let t3361 = @simp.rewrite_tac(@list.List([thm_store.get("NOT_INSERT_EMPTY"), thm_store.get("IN_INSERT")]))
  let t3360 = @tactics.match_mp_tac(thm_store.get("FINITE_INDUCT_STRONG"))
  let t3364 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])),
          t3360,
        ),
        t3361,
      ),
      t3362,
    ),
    t3363,
  )
  thm_store.set("INF_FINITE_LEMMA",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, FINITE(s) && !(s == {}) → (∃ b : Real, IN(b, s) && (∀ x : Real, IN(x, s) → b <= x))"),
      t3364,
    ),
  )
}

///|
/// INF_FINITE
fn step_645() -> Unit raise {
  let t3371 = @meson.asm_meson_tac(
    @list.List([@realax.thm("REAL_LE_ANTISYM"), @realax.thm("REAL_LE_TOTAL"), thm_store.get("INF")]),
  )
  let t3368 = @drule.match_mp(thm_store.get("INF_FINITE_LEMMA"))
  let t3370 = @tactics.first_assum(fn(
    x3369 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3368(x3369))
  })
  let t3372 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac),
      t3370,
    ),
    t3371,
  )
  thm_store.set("INF_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, FINITE(s) && !(s == {}) → IN(inf(s), s) && (∀ x : Real, IN(x, s) → inf(s) <= x)"),
      t3372,
    ),
  )
}

///|
/// REAL_LE_INF_FINITE
fn step_646() -> Unit raise {
  let t3373 = @meson.meson_tac(
    @list.List([thm_store.get("INF_FINITE"), @realax.thm("REAL_LE_TRANS")]),
  )
  thm_store.set("REAL_LE_INF_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, FINITE(s) && !(s == {}) → (a <= inf(s)) == (∀ x : Real, IN(x, s) → a <= x)"),
      t3373,
    ),
  )
}

///|
/// REAL_INF_LE_FINITE
fn step_647() -> Unit raise {
  let t3374 = @meson.meson_tac(
    @list.List([thm_store.get("INF_FINITE"), @realax.thm("REAL_LE_TRANS")]),
  )
  thm_store.set("REAL_INF_LE_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, FINITE(s) && !(s == {}) → (inf(s) <= a) == (∃ x : Real, IN(x, s) && x <= a)"),
      t3374,
    ),
  )
}

///|
/// REAL_LT_INF_FINITE
fn step_648() -> Unit raise {
  let t3375 = @meson.meson_tac(
    @list.List([thm_store.get("INF_FINITE"), @realarith.thm("REAL_LTE_TRANS")]),
  )
  thm_store.set("REAL_LT_INF_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, FINITE(s) && !(s == {}) → (a < inf(s)) == (∀ x : Real, IN(x, s) → a < x)"),
      t3375,
    ),
  )
}

///|
/// REAL_INF_LT_FINITE
fn step_649() -> Unit raise {
  let t3376 = @meson.meson_tac(
    @list.List([thm_store.get("INF_FINITE"), @realarith.thm("REAL_LET_TRANS")]),
  )
  thm_store.set("REAL_INF_LT_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, FINITE(s) && !(s == {}) → (inf(s) < a) == (∃ x : Real, IN(x, s) && x < a)"),
      t3376,
    ),
  )
}

///|
/// REAL_INF_UNIQUE
fn step_650() -> Unit raise {
  let t3379 = @meson.asm_meson_tac(
    @list.List([@real.thm("REAL_NOT_LE"), @realax.thm("REAL_LE_ANTISYM")]),
  )
  let t3378 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t3377 = @simp.rewrite_tac(@list.List([thm_store.get("inf")]))
  let t3380 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3377),
      t3378,
    ),
    t3379,
  )
  thm_store.set("REAL_INF_UNIQUE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ b : Real, (∀ x : Real, IN(x, s) → b <= x) && (∀ b' : Real, b < b' → (∃ x : Real, IN(x, s) && x < b')) → inf(s) == b"),
      t3380,
    ),
  )
}

///|
/// REAL_LE_INF
fn step_651() -> Unit raise {
  let t3381 = @meson.meson_tac(@list.List([thm_store.get("INF")]))
  thm_store.set("REAL_LE_INF",
    @tactics.prove(
      @term_syntax.parse_term("∀ b : Real, !((s : (Real) -> Bool) == {}) && (∀ x : Real, IN(x, s) → b <= x) → b <= inf(s)"),
      t3381,
    ),
  )
}

///|
/// REAL_LE_INF_SUBSET
fn step_652() -> Unit raise {
  let t3384 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3383 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("(s : (Real) -> Bool)"), thm_store.get("INF")),
  )
  let t3382 = @tactics.match_mp_tac(thm_store.get("REAL_LE_INF"))
  let t3385 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3382),
      t3383,
    ),
    t3384,
  )
  thm_store.set("REAL_LE_INF_SUBSET",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, !(t == {}) && SUBSET(t, s) && (∃ b : Real, ∀ x : Real, IN(x, s) → b <= x) → inf(s) <= inf(t)"),
      t3385,
    ),
  )
}

///|
/// REAL_INF_BOUNDS
fn step_653() -> Unit raise {
  let t3395 = @meson.asm_meson_tac(@list.List([@realax.thm("REAL_LE_TRANS")]))
  let t3392 = @simp.gen_rewrite_rule(
    fn(
      x3391 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      x3391
    },
    @list.List([@equal.gsym(thm_store.get("MEMBER_NOT_EMPTY"))]),
  )
  let t3394 = @tactics.first_x_assum(fn(
    x3393 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t3392(x3393))
  })
  let t3387 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t3386 = @tactics.mp_tac(
    @bool.spec(@term_syntax.parse_term("(s : (Real) -> Bool)"), thm_store.get("INF")),
  )
  let t3396 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.thenl(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.repeat_tac(@tactics.gen_tac),
              @tactics.strip_tac,
            ),
            t3386,
          ),
          @tactics.ants_tac,
        ),
        t3387,
      ),
      t3394,
    ),
    t3395,
  )
  thm_store.set("REAL_INF_BOUNDS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, ∀ b : Real, !(s == {}) && (∀ x : Real, IN(x, s) → a <= x && x <= b) → a <= inf(s) && inf(s) <= b"),
      t3396,
    ),
  )
}

///|
/// REAL_ABS_INF_LE
fn step_654() -> Unit raise {
  let t3397 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@real.thm("REAL_BOUNDS_LE")), thm_store.get("REAL_INF_BOUNDS")]),
  )
  thm_store.set("REAL_ABS_INF_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, !(s == {}) && (∀ x : Real, IN(x, s) → abs(x) <= a) → abs(inf(s)) <= a"),
      t3397,
    ),
  )
}

///|
/// REAL_INF_ASCLOSE
fn step_655() -> Unit raise {
  let t3398 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_INF_BOUNDS")]))
  let t3399 = @tactics.then_tac(
    @simp.simp_tac(
      @list.List([
        @calc_rat.real_arith(
          @term_syntax.parse_term("(abs((x : Real) - (l : Real)) <= (e : Real)) == (l - e <= x && x <= l + e)"),
        ),
      ]),
    ),
    t3398,
  )
  thm_store.set("REAL_INF_ASCLOSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ l : Real, ∀ e : Real, !(s == {}) && (∀ x : Real, IN(x, s) → abs(x - l) <= e) → abs(inf(s) - l) <= e"),
      t3399,
    ),
  )
}

///|
/// INF_UNIQUE_FINITE
fn step_656() -> Unit raise {
  let t3400 = @meson.meson_tac(
    @list.List([
      @realax.thm("REAL_LE_REFL"),
      @realax.thm("REAL_LE_TRANS"),
      @realax.thm("REAL_LE_ANTISYM"),
    ]),
  )
  let t3401 = @tactics.then_tac(
    @simp.asm_simp_tac(
      @list.List([
        @equal.gsym(@realax.thm("REAL_LE_ANTISYM")),
        thm_store.get("REAL_LE_INF_FINITE"),
        thm_store.get("REAL_INF_LE_FINITE"),
        thm_store.get("NOT_INSERT_EMPTY"),
        thm_store.get("FINITE_INSERT"),
        thm_store.get("FINITE_EMPTY"),
      ]),
    ),
    t3400,
  )
  thm_store.set("INF_UNIQUE_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, FINITE(s) && !(s == {}) → (inf(s) == (a : Real)) == (IN(a, s) && (∀ y : Real, IN(y, s) → a <= y))"),
      t3401,
    ),
  )
}

///|
/// INF_INSERT_FINITE
fn step_657() -> Unit raise {
  let t3406 = @meson.asm_meson_tac(
    @list.List([thm_store.get("INF_FINITE"), @realax.thm("REAL_LE_TOTAL"), @realax.thm("REAL_LE_TRANS")]),
  )
  let t3405 = @simp.asm_simp_tac(
    @list.List([thm_store.get("INF_FINITE"), thm_store.get("IN_INSERT"), @realax.thm("REAL_LE_REFL")]),
  )
  let t3404 = @simp.rewrite_tac(@list.List([@realax.thm("real_min")]))
  let t3403 = @simp.rewrite_tac(@list.List([thm_store.get("IN_SING"), @realax.thm("REAL_LE_REFL")]))
  let t3402 = @simp.asm_simp_tac(
    @list.List([
      thm_store.get("INF_UNIQUE_FINITE"),
      thm_store.get("FINITE_INSERT"),
      thm_store.get("FINITE_EMPTY"),
      thm_store.get("NOT_INSERT_EMPTY"),
      thm_store.get("FORALL_IN_INSERT"),
      thm_store.get("NOT_IN_EMPTY"),
    ]),
  )
  let t3407 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.strip_tac),
                @class.cond_cases_tac,
              ),
              t3402,
            ),
            t3403,
          ),
          t3404,
        ),
        @class.cond_cases_tac,
      ),
      t3405,
    ),
    t3406,
  )
  thm_store.set("INF_INSERT_FINITE",
    @tactics.prove(
      @term_syntax.parse_term("∀ x : Real, ∀ s : (Real) -> Bool, FINITE(s) → inf(INSERT(x, s)) == (if s == {} { x } else { min(x, inf(s)) })"),
      t3407,
    ),
  )
}

///|
/// INF_SING
fn step_658() -> Unit raise {
  let t3408 = @simp.simp_tac(@list.List([thm_store.get("INF_INSERT_FINITE"), thm_store.get("FINITE_EMPTY")]))
  thm_store.set("INF_SING", @tactics.prove(@term_syntax.parse_term("∀ a : Real, inf({a}) == a"), t3408))
}

///|
/// INF_INSERT_INSERT
fn step_659() -> Unit raise {
  let t3413 = @simp.asm_rewrite_tac(@list.List([]))
  let t3412 = @class.asm_cases_tac(
    @term_syntax.parse_term("∀ x : Real, IN(x, (s : (Real) -> Bool)) → (c : Real) <= x"),
  )
  let t3411 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_IN_INSERT")]))
  let t3410 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t3409 = @tactics.match_mp_tac(thm_store.get("INF_EQ"))
  let t3414 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3409),
            t3410,
          ),
          t3411,
        ),
        t3412,
      ),
      t3413,
    ),
    @calc_rat.real_arith_tac,
  )
  thm_store.set("INF_INSERT_INSERT",
    @tactics.prove(
      @term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ s : (Real) -> Bool, inf(INSERT(b, INSERT(a, s))) == inf(INSERT(min(a, b), s))"),
      t3414,
    ),
  )
}

///|
/// REAL_SUP_EQ_INF
fn step_660() -> Unit raise {
  let t3418 = @tactics.then_tac(
    @tactics.strip_tac,
    @simp.asm_simp_tac(
      @list.List([thm_store.get("SUP_INSERT_FINITE"), thm_store.get("INF_INSERT_FINITE"), thm_store.get("FINITE_EMPTY")]),
    ),
  )
  let t3417 = @meson.asm_meson_tac(
    @list.List([thm_store.get("SUP"), @real.thm("REAL_ABS_BOUNDS"), thm_store.get("INF")]),
  )
  let t3416 = @simp.asm_rewrite_tac(
    @list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM"))]),
  )
  let t3415 = @tactics.match_mp_tac(
    set_rule(
      @term_syntax.parse_term("!((s : (_) -> Bool) == {}) && (∀ x : _, IN(x, s) → x == (a : _)) → s == {a}"),
    ),
  )
  let t3419 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.disch_tac,
            @tactics.exists_tac(@term_syntax.parse_term("sup((s : (Real) -> Bool))")),
          ),
          t3415,
        ),
        t3416,
      ),
      t3417,
    ),
    t3418,
  ])
  let t3420 = @tactics.thenl(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac),
    t3419,
  )
  thm_store.set("REAL_SUP_EQ_INF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, !(s == {}) && (∃ B : Real, ∀ x : Real, IN(x, s) → abs(x) <= B) → (sup(s) == inf(s)) == (∃ a : Real, s == {a})"),
      t3420,
    ),
  )
}

///|
/// REAL_INF_LE
fn step_661() -> Unit raise {
  let t3421 = @meson.meson_tac(
    @list.List([thm_store.get("INF"), thm_store.get("MEMBER_NOT_EMPTY"), @realax.thm("REAL_LE_TRANS")]),
  )
  thm_store.set("REAL_INF_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, ∀ b : Real, ∀ y : Real, IN(y, s) && y <= b && (∀ x : Real, IN(x, s) → a <= x) → inf(s) <= b"),
      t3421,
    ),
  )
}

///|
/// REAL_LE_INF_EQ
fn step_662() -> Unit raise {
  let t3422 = @meson.meson_tac(@list.List([thm_store.get("INF"), @realax.thm("REAL_LE_TRANS")]))
  thm_store.set("REAL_LE_INF_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ y : Real, !(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → b <= x) → (y <= inf(s)) == (∀ x : Real, IN(x, s) → y <= x)"),
      t3422,
    ),
  )
}

///|
/// INF_UNIQUE
fn step_663() -> Unit raise {
  let t3428 = @tactics.asm_tac(set_tac)(@list.List([]))
  let t3427 = @tactics.match_mp_tac(thm_store.get("INF_EQ"))
  let t3426 = @simp.gen_rewrite_tac(
    fn(
      x3423 : (@kernel.Term) -> @kernel.Thm raise,
    ) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3424 = @equal.rand_conv(x3423)
      fn(x3425 : @kernel.Term) -> @kernel.Thm raise { s3424(x3425) }
    },
    @list.List([@equal.gsym(thm_store.get("INF_SING"))]),
  )
  let t3429 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3426),
      t3427,
    ),
    t3428,
  )
  thm_store.set("INF_UNIQUE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ b : Real, (∀ c : Real, (∀ x : Real, IN(x, s) → c <= x) == (c <= b)) → inf(s) == b"),
      t3429,
    ),
  )
}

///|
/// INF_UNION
fn step_664() -> Unit raise {
  let t3432 = @meson.asm_meson_tac(
    @list.List([thm_store.get("INF"), @realax.thm("REAL_LE_TRANS")]),
  )
  let t3431 = @simp.rewrite_tac(
    @list.List([thm_store.get("FORALL_IN_UNION"), @real.thm("REAL_LE_MIN")]),
  )
  let t3430 = @tactics.match_mp_tac(thm_store.get("INF_UNIQUE"))
  let t3433 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3430),
      t3431,
    ),
    t3432,
  )
  thm_store.set("INF_UNION",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, !(s == {}) && !(t == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → b <= x) && (∃ c : Real, ∀ x : Real, IN(x, t) → c <= x) → inf(UNION(s, t)) == min(inf(s), inf(t))"),
      t3433,
    ),
  )
}

///|
/// INF_LE_ELEMENT
fn step_665() -> Unit raise {
  let t3434 = @meson.meson_tac(
    @list.List([thm_store.get("REAL_INF_LE"), @realax.thm("REAL_LE_REFL")]),
  )
  thm_store.set("INF_LE_ELEMENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ a : Real, (∃ b : Real, ∀ x : Real, IN(x, s) → b <= x) && IN(a, s) → inf(s) <= a"),
      t3434,
    ),
  )
}

///|
/// INF_APPROACH
fn step_666() -> Unit raise {
  let t3457 = @meson.asm_meson_tac(@list.List([]))
  let t3456 = @tactics.remove_then("inf", @tactics.match_mp_tac)
  let t3455 = @theorems.intro_tac("_ inf")
  let t3450 = @drule.match_mp(thm_store.get("INF"))
  let t3454 = @tactics.hyp_tac(
    fn(
      x3453 : @list.List[@kernel.Thm],
    ) -> @tactics.Tactic raise {
      (fn(
        x3451 : @kernel.Thm,
      ) -> @tactics.Tactic raise {
        (@tactics.mp_tac)(t3450(x3451))
      })(
        ((x3452 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x3452))(
          x3453,
        ),
      )
    },
    "npty bound",
  )(@list.List([]))
  let t3446 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NOT_LT")]))
  let t3445 = @tactics.remove_then("lt", (x3442 : @kernel.Thm) => @tactics.mp_tac(x3442))
  let t3439 = @simp.rewrite_rule(
    @list.List([
      @class.thm("NOT_EXISTS_THM"),
      @class.thm("DE_MORGAN_THM"),
      @realarith.thm("REAL_NOT_LT"),
    ]),
  )
  let t3441 = @class.refute_then(fn(
    x3440 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    ((x3436 : @kernel.Thm) => @tactics.label_tac("hp", x3436))(t3439(x3440))
  })
  let t3458 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @theorems.intro_tac("forall s c; npty bound lt"),
                t3441,
              ),
              t3445,
            ),
            t3446,
          ),
          t3454,
        ),
        t3455,
      ),
      t3456,
    ),
    t3457,
  )
  thm_store.set("INF_APPROACH",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ c : Real, !(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → b <= x) && inf(s) < c → (∃ x : Real, IN(x, s) && x < c)"),
      t3458,
    ),
  )
}

///|
/// REAL_MIN_INF
fn step_667() -> Unit raise {
  let t3460 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_TOTAL")]))
  let t3459 = @simp.rewrite_tac(@list.List([thm_store.get("IN_INSERT"), thm_store.get("NOT_IN_EMPTY")]))
  let t3461 = @tactics.then_tac(
    @tactics.then_tac(
      @simp.simp_tac(
        @list.List([
          @equal.gsym(@realax.thm("REAL_LE_ANTISYM")),
          thm_store.get("REAL_INF_LE_FINITE"),
          thm_store.get("REAL_LE_INF_FINITE"),
          thm_store.get("FINITE_RULES"),
          thm_store.get("NOT_INSERT_EMPTY"),
          @real.thm("REAL_MIN_LE"),
          @real.thm("REAL_LE_MIN"),
        ]),
      ),
      t3459,
    ),
    t3460,
  )
  thm_store.set("REAL_MIN_INF",
    @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, min(x, y) == inf({x, y})"), t3461),
  )
}

///|
/// sets.ml:5030
fn step_668() -> Unit {
  @printer.parse_as_infix("has_inf", (12L, "right"))
}

///|
/// sets.ml:5031
fn step_669() -> Unit {
  @printer.parse_as_infix("has_sup", (12L, "right"))
}

///|
/// has_inf
fn step_670() -> Unit raise {
  thm_store.set("has_inf",
    @pair.new_definition(
      @term_syntax.parse_term("(has_inf : ((Real) -> Bool, Real) -> Bool)((s : (Real) -> Bool), (b : Real)) == (∀ c : Real, (∀ x : Real, IN(x, s) → c <= x) == (c <= b))"),
    ),
  )
}

///|
/// has_sup
fn step_671() -> Unit raise {
  thm_store.set("has_sup",
    @pair.new_definition(
      @term_syntax.parse_term("(has_sup : ((Real) -> Bool, Real) -> Bool)((s : (Real) -> Bool), (b : Real)) == (∀ c : Real, (∀ x : Real, IN(x, s) → x <= c) == (b <= c))"),
    ),
  )
}

///|
/// HAS_INF_LBOUND
fn step_672() -> Unit raise {
  let t3463 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t3462 = @simp.rewrite_tac(@list.List([thm_store.get("has_inf")]))
  let t3464 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3462),
    t3463,
  )
  thm_store.set("HAS_INF_LBOUND",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ b : Real, ∀ x : Real, has_inf(s, b) && IN(x, s) → b <= x"),
      t3464,
    ),
  )
}

///|
/// HAS_SUP_UBOUND
fn step_673() -> Unit raise {
  let t3466 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t3465 = @simp.rewrite_tac(@list.List([thm_store.get("has_sup")]))
  let t3467 = @tactics.then_tac(
    @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3465),
    t3466,
  )
  thm_store.set("HAS_SUP_UBOUND",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ b : Real, ∀ x : Real, has_sup(s, b) && IN(x, s) → x <= b"),
      t3467,
    ),
  )
}

///|
/// HAS_INF_INF
fn step_674() -> Unit raise {
  let t3492 = @simp.asm_simp_tac(@list.List([]))
  let t3490 = @term_syntax.parse_term("(l : Real)")
  let t3491 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t3490)
  let t3489 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3488 = @simp.asm_rewrite_tac(@list.List([]))
  let t3487 = @tactics.pop_assum((x3484 : @kernel.Thm) => @tactics.subst_all_tac(x3484))
  let t3482 = @meson.asm_meson_tac(@list.List([]))
  let t3483 = @list.List([
    @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3482),
    @tactics.all_tac,
  ])
  let t3493 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.thenl(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.gen_tac,
                      @tactics.mp_tac(
                        @bool.spec(@term_syntax.parse_term("(s : (Real) -> Bool)"), thm_store.get("INF")),
                      ),
                    ),
                    @tactics.ants_tac,
                  ),
                  t3483,
                ),
                t3487,
              ),
              @tactics.strip_tac,
            ),
            @tactics.eq_tac,
          ),
          t3488,
        ),
        t3489,
      ),
      t3491,
    ),
    t3492,
  )
  let t3481 = @simp.asm_rewrite_tac(@list.List([]))
  let t3480 = @tactics.match_mp_tac(thm_store.get("INF_UNIQUE"))
  let t3478 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t3479 = @list.List([
    @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3478),
    @tactics.all_tac,
  ])
  let t3477 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real) + real_of_num(1)"))
  let t3476 = @simp.rewrite_tac(
    @list.List([thm_store.get("NOT_IN_EMPTY"), @class.thm("NOT_FORALL_THM")]),
  )
  let t3475 = @tactics.pop_assum((x3472 : @kernel.Thm) => @tactics.mp_tac(x3472))
  let t3494 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.conj_tac,
              @list.List([
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @class.refute_then((x3469 : @kernel.Thm) => @tactics.subst_all_tac(x3469)),
                        t3475,
                      ),
                      t3476,
                    ),
                    t3477,
                  ),
                  @calc_rat.real_arith_tac,
                ),
                @tactics.all_tac,
              ]),
            ),
            @tactics.conj_tac,
          ),
          t3479,
        ),
        t3480,
      ),
      t3481,
    ),
    t3493,
  ])
  let t3468 = @simp.rewrite_tac(@list.List([thm_store.get("has_inf")]))
  let t3495 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
          t3468,
        ),
        @tactics.eq_tac,
      ),
      @tactics.strip_tac,
    ),
    t3494,
  )
  thm_store.set("HAS_INF_INF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ l : Real, has_inf(s, l) == (!(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → b <= x) && inf(s) == l)"),
      t3495,
    ),
  )
}

///|
/// HAS_SUP_SUP
fn step_675() -> Unit raise {
  let t3520 = @simp.asm_simp_tac(@list.List([]))
  let t3518 = @term_syntax.parse_term("(l : Real)")
  let t3519 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t3518)
  let t3517 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3516 = @simp.asm_rewrite_tac(@list.List([]))
  let t3515 = @tactics.pop_assum((x3512 : @kernel.Thm) => @tactics.subst_all_tac(x3512))
  let t3510 = @meson.asm_meson_tac(@list.List([]))
  let t3511 = @list.List([
    @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3510),
    @tactics.all_tac,
  ])
  let t3521 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.thenl(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.gen_tac,
                      @tactics.mp_tac(
                        @bool.spec(@term_syntax.parse_term("(s : (Real) -> Bool)"), thm_store.get("SUP")),
                      ),
                    ),
                    @tactics.ants_tac,
                  ),
                  t3511,
                ),
                t3515,
              ),
              @tactics.strip_tac,
            ),
            @tactics.eq_tac,
          ),
          t3516,
        ),
        t3517,
      ),
      t3519,
    ),
    t3520,
  )
  let t3509 = @simp.asm_rewrite_tac(@list.List([]))
  let t3508 = @tactics.match_mp_tac(thm_store.get("SUP_UNIQUE"))
  let t3506 = @meson.meson_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t3507 = @list.List([
    @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t3506),
    @tactics.all_tac,
  ])
  let t3505 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real) - real_of_num(1)"))
  let t3504 = @simp.rewrite_tac(
    @list.List([thm_store.get("NOT_IN_EMPTY"), @class.thm("NOT_FORALL_THM")]),
  )
  let t3503 = @tactics.pop_assum((x3500 : @kernel.Thm) => @tactics.mp_tac(x3500))
  let t3522 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.conj_tac,
              @list.List([
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @class.refute_then((x3497 : @kernel.Thm) => @tactics.subst_all_tac(x3497)),
                        t3503,
                      ),
                      t3504,
                    ),
                    t3505,
                  ),
                  @calc_rat.real_arith_tac,
                ),
                @tactics.all_tac,
              ]),
            ),
            @tactics.conj_tac,
          ),
          t3507,
        ),
        t3508,
      ),
      t3509,
    ),
    t3521,
  ])
  let t3496 = @simp.rewrite_tac(@list.List([thm_store.get("has_sup")]))
  let t3523 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac),
          t3496,
        ),
        @tactics.eq_tac,
      ),
      @tactics.strip_tac,
    ),
    t3522,
  )
  thm_store.set("HAS_SUP_SUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ l : Real, has_sup(s, l) == (!(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → x <= b) && sup(s) == l)"),
      t3523,
    ),
  )
}

///|
/// INF_EXISTS
fn step_676() -> Unit raise {
  let t3524 = @meson.meson_tac(@list.List([thm_store.get("HAS_INF_INF")]))
  thm_store.set("INF_EXISTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, (∃ l : Real, has_inf(s, l)) == (!(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → b <= x))"),
      t3524,
    ),
  )
}

///|
/// SUP_EXISTS
fn step_677() -> Unit raise {
  let t3525 = @meson.meson_tac(@list.List([thm_store.get("HAS_SUP_SUP")]))
  thm_store.set("SUP_EXISTS",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, (∃ l : Real, has_sup(s, l)) == (!(s == {}) && (∃ b : Real, ∀ x : Real, IN(x, s) → x <= b))"),
      t3525,
    ),
  )
}

///|
/// HAS_INF_APPROACH
fn step_678() -> Unit raise {
  let t3526 = @meson.meson_tac(@list.List([thm_store.get("INF_APPROACH")]))
  let t3527 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("HAS_INF_INF")])),
    t3526,
  )
  thm_store.set("HAS_INF_APPROACH",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ l : Real, ∀ c : Real, has_inf(s, l) && l < c → (∃ x : Real, IN(x, s) && x < c)"),
      t3527,
    ),
  )
}

///|
/// HAS_SUP_APPROACH
fn step_679() -> Unit raise {
  let t3528 = @meson.meson_tac(@list.List([thm_store.get("SUP_APPROACH")]))
  let t3529 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([thm_store.get("HAS_SUP_SUP")])),
    t3528,
  )
  thm_store.set("HAS_SUP_APPROACH",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ l : Real, ∀ c : Real, has_sup(s, l) && c < l → (∃ x : Real, IN(x, s) && c < x)"),
      t3529,
    ),
  )
}

///|
/// HAS_INF
fn step_680() -> Unit raise {
  let t3554 = @simp.asm_simp_tac(@list.List([]))
  let t3552 = @term_syntax.parse_term("(l : Real)")
  let t3553 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t3552)
  let t3555 = @tactics.then_tac(
    @tactics.then_tac(@theorems.intro_tac("hp; forall x; x"), t3553),
    t3554,
  )
  let t3551 = @tactics.use_then("x0", fn(
    x3550 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    ((x3547 : (@kernel.Thm) -> @kernel.Thm raise) => {
      @theorems.hyp_tac("hp", x3547)
    })(
      (fn(x3548 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
        fn(x3549 : @kernel.Thm) -> @kernel.Thm raise {
          @drule.match_mp(x3549)(x3548)
        }
      })(x3550),
    )
  })
  let t3546 = @list.List([
    @calc_rat.asm_real_arith_tac,
    @theorems.intro_tac("@x0. x0 +"),
  ])
  let t3542 = @term_syntax.parse_term("((l : Real) + (c : Real)) / real_of_num(2)")
  let t3545 = @tactics.remove_then("approach", fn(
    x3544 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3543 : @kernel.Thm) => @bool.spec(t3542, x3543))(x3544))
  })
  let t3538 = @theorems.intro_tac("lc")
  let t3537 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]),
  )
  let t3556 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@theorems.intro_tac("hp"), t3537),
                t3538,
              ),
              t3545,
            ),
            @tactics.ants_tac,
          ),
          t3546,
        ),
        t3551,
      ),
      @calc_rat.asm_real_arith_tac,
    ),
    t3555,
  ])
  let t3536 = @simp.asm_rewrite_tac(@list.List([thm_store.get("has_inf")]))
  let t3535 = @theorems.intro_tac("ne bound approach")
  let t3532 = @meson.asm_meson_tac(@list.List([thm_store.get("HAS_INF_APPROACH")]))
  let t3533 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("HAS_INF_LBOUND")])),
    t3532,
  ])
  let t3530 = @simp.asm_rewrite_tac(@list.List([]))
  let t3531 = @list.List([
    @tactics.then_tac(
      @theorems.hyp_tac("hp", @simp.rewrite_rule(@list.List([thm_store.get("HAS_INF_INF")]))),
      t3530,
    ),
    @tactics.all_tac,
  ])
  let t3534 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(@theorems.intro_tac("hp"), @tactics.conj_tac),
          t3531,
        ),
        @tactics.conj_tac,
      ),
      t3533,
    ),
    @tactics.all_tac,
  ])
  let t3557 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.eq_tac,
              ),
              t3534,
            ),
            t3535,
          ),
          t3536,
        ),
        @tactics.gen_tac,
      ),
      @tactics.eq_tac,
    ),
    t3556,
  )
  thm_store.set("HAS_INF",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ l : Real, has_inf(s, l) == (!(s == {}) && (∀ x : Real, IN(x, s) → l <= x) && (∀ c : Real, l < c → (∃ x : Real, IN(x, s) && x < c)))"),
      t3557,
    ),
  )
}

///|
/// HAS_SUP
fn step_681() -> Unit raise {
  let t3582 = @simp.asm_simp_tac(@list.List([]))
  let t3580 = @term_syntax.parse_term("(l : Real)")
  let t3581 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t3580)
  let t3583 = @tactics.then_tac(
    @tactics.then_tac(@theorems.intro_tac("hp; forall x; x"), t3581),
    t3582,
  )
  let t3579 = @tactics.use_then("x0", fn(
    x3578 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    ((x3575 : (@kernel.Thm) -> @kernel.Thm raise) => {
      @theorems.hyp_tac("hp", x3575)
    })(
      (fn(x3576 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
        fn(x3577 : @kernel.Thm) -> @kernel.Thm raise {
          @drule.match_mp(x3577)(x3576)
        }
      })(x3578),
    )
  })
  let t3574 = @list.List([
    @calc_rat.asm_real_arith_tac,
    @theorems.intro_tac("@x0. x0 +"),
  ])
  let t3570 = @term_syntax.parse_term("((l : Real) + (c : Real)) / real_of_num(2)")
  let t3573 = @tactics.remove_then("approach", fn(
    x3572 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x3571 : @kernel.Thm) => @bool.spec(t3570, x3571))(x3572))
  })
  let t3566 = @theorems.intro_tac("lc")
  let t3565 = @simp.rewrite_tac(
    @list.List([@equal.gsym(@realarith.thm("REAL_NOT_LT"))]),
  )
  let t3584 = @list.List([
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(@theorems.intro_tac("hp"), t3565),
                t3566,
              ),
              t3573,
            ),
            @tactics.ants_tac,
          ),
          t3574,
        ),
        t3579,
      ),
      @calc_rat.asm_real_arith_tac,
    ),
    t3583,
  ])
  let t3564 = @simp.asm_rewrite_tac(@list.List([thm_store.get("has_sup")]))
  let t3563 = @theorems.intro_tac("ne bound approach")
  let t3560 = @meson.asm_meson_tac(@list.List([thm_store.get("HAS_SUP_APPROACH")]))
  let t3561 = @list.List([
    @meson.asm_meson_tac(@list.List([thm_store.get("HAS_SUP_UBOUND")])),
    t3560,
  ])
  let t3558 = @simp.asm_rewrite_tac(@list.List([]))
  let t3559 = @list.List([
    @tactics.then_tac(
      @theorems.hyp_tac("hp", @simp.rewrite_rule(@list.List([thm_store.get("HAS_SUP_SUP")]))),
      t3558,
    ),
    @tactics.all_tac,
  ])
  let t3562 = @list.List([
    @tactics.thenl(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(@theorems.intro_tac("hp"), @tactics.conj_tac),
          t3559,
        ),
        @tactics.conj_tac,
      ),
      t3561,
    ),
    @tactics.all_tac,
  ])
  let t3585 = @tactics.thenl(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.thenl(
              @tactics.then_tac(
                @tactics.repeat_tac(@tactics.gen_tac),
                @tactics.eq_tac,
              ),
              t3562,
            ),
            t3563,
          ),
          t3564,
        ),
        @tactics.gen_tac,
      ),
      @tactics.eq_tac,
    ),
    t3584,
  )
  thm_store.set("HAS_SUP",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ l : Real, has_sup(s, l) == (!(s == {}) && (∀ x : Real, IN(x, s) → x <= l) && (∀ c : Real, c < l → (∃ x : Real, IN(x, s) && c < x)))"),
      t3585,
    ),
  )
}

///|
/// HAS_INF_LE
fn step_682() -> Unit raise {
  let t3607 = @simp.asm_rewrite_tac(@list.List([]))
  let t3604 = @term_syntax.parse_term("(y : Real)")
  let t3606 = @theorems.hyp_tac("l1: +", (x3605 : @kernel.Thm) => {
    @bool.spec(t3604, x3605)
  })
  let t3603 = @list.List([
    @tactics.hyp_tac(@meson.meson_tac, "le x")(@list.List([])),
    @tactics.all_tac,
  ])
  let t3602 = @theorems.claim_tac(
    "@y. y yx",
    @term_syntax.parse_term("∃ y : Real, IN(y, (s : (Real) -> Bool)) && y <= (x : Real)"),
  )
  let t3601 = @theorems.intro_tac("forall x; x xc")
  let t3600 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t3597 = @term_syntax.parse_term("(c : Real)")
  let t3599 = @theorems.hyp_tac("m2: +", (x3598 : @kernel.Thm) => {
    @bool.spec(t3597, x3598)
  })
  let t3596 = @list.List([
    @tactics.then_tac(
      @tactics.exists_tac(@term_syntax.parse_term("((l : Real) + (m : Real)) / real_of_num(2)")),
      @calc_rat.asm_real_arith_tac,
    ),
    @tactics.all_tac,
  ])
  let t3595 = @theorems.claim_tac(
    "@c. c1 c2",
    @term_syntax.parse_term("∃ c : Real, (m : Real) < c && c < (l : Real)"),
  )
  let t3592 = @simp.rewrite_rule(@list.List([@real.thm("REAL_NOT_LE")]))
  let t3594 = @class.refute_then(fn(
    x3593 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    ((x3589 : @kernel.Thm) => @tactics.label_tac("lt", x3589))(t3592(x3593))
  })
  let t3587 = @theorems.hyp_tac(
    "m: t m1 m2",
    @simp.rewrite_rule(@list.List([thm_store.get("HAS_INF")])),
  )
  let t3586 = @theorems.hyp_tac(
    "l: s l1 l2",
    @simp.rewrite_rule(@list.List([thm_store.get("HAS_INF")])),
  )
  let t3608 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.thenl(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @theorems.intro_tac("forall s t l m; l m le"),
                            t3586,
                          ),
                          t3587,
                        ),
                        t3594,
                      ),
                      t3595,
                    ),
                    t3596,
                  ),
                  t3599,
                ),
                t3600,
              ),
              t3601,
            ),
            t3602,
          ),
          t3603,
        ),
        t3606,
      ),
      t3607,
    ),
    @calc_rat.asm_real_arith_tac,
  )
  thm_store.set("HAS_INF_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, ∀ l : Real, ∀ m : Real, has_inf(s, l) && has_inf(t, m) && (∀ y : Real, IN(y, t) → (∃ x : Real, IN(x, s) && x <= y)) → l <= m"),
      t3608,
    ),
  )
}

///|
/// HAS_SUP_LE
fn step_683() -> Unit raise {
  let t3630 = @simp.asm_rewrite_tac(@list.List([]))
  let t3627 = @term_syntax.parse_term("(y : Real)")
  let t3629 = @theorems.hyp_tac("l1: +", (x3628 : @kernel.Thm) => {
    @bool.spec(t3627, x3628)
  })
  let t3626 = @list.List([
    @tactics.hyp_tac(@meson.meson_tac, "le x")(@list.List([])),
    @tactics.all_tac,
  ])
  let t3625 = @theorems.claim_tac(
    "@y. y yx",
    @term_syntax.parse_term("∃ y : Real, IN(y, (s : (Real) -> Bool)) && (x : Real) <= y"),
  )
  let t3624 = @theorems.intro_tac("forall x; x xc")
  let t3623 = @simp.asm_rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t3620 = @term_syntax.parse_term("(c : Real)")
  let t3622 = @theorems.hyp_tac("m2: +", (x3621 : @kernel.Thm) => {
    @bool.spec(t3620, x3621)
  })
  let t3619 = @list.List([
    @tactics.then_tac(
      @tactics.exists_tac(@term_syntax.parse_term("((l : Real) + (m : Real)) / real_of_num(2)")),
      @calc_rat.asm_real_arith_tac,
    ),
    @tactics.all_tac,
  ])
  let t3618 = @theorems.claim_tac(
    "@c. c1 c2",
    @term_syntax.parse_term("∃ c : Real, (l : Real) < c && c < (m : Real)"),
  )
  let t3615 = @simp.rewrite_rule(@list.List([@real.thm("REAL_NOT_LE")]))
  let t3617 = @class.refute_then(fn(
    x3616 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    ((x3612 : @kernel.Thm) => @tactics.label_tac("lt", x3612))(t3615(x3616))
  })
  let t3610 = @theorems.hyp_tac(
    "m: t m1 m2",
    @simp.rewrite_rule(@list.List([thm_store.get("HAS_SUP")])),
  )
  let t3609 = @theorems.hyp_tac(
    "l: s l1 l2",
    @simp.rewrite_rule(@list.List([thm_store.get("HAS_SUP")])),
  )
  let t3631 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.thenl(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.thenl(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @tactics.then_tac(
                          @tactics.then_tac(
                            @theorems.intro_tac("forall s t l m; l m le"),
                            t3609,
                          ),
                          t3610,
                        ),
                        t3617,
                      ),
                      t3618,
                    ),
                    t3619,
                  ),
                  t3622,
                ),
                t3623,
              ),
              t3624,
            ),
            t3625,
          ),
          t3626,
        ),
        t3629,
      ),
      t3630,
    ),
    @calc_rat.asm_real_arith_tac,
  )
  thm_store.set("HAS_SUP_LE",
    @tactics.prove(
      @term_syntax.parse_term("∀ s : (Real) -> Bool, ∀ t : (Real) -> Bool, ∀ l : Real, ∀ m : Real, has_sup(s, l) && has_sup(t, m) && (∀ y : Real, IN(y, t) → (∃ x : Real, IN(x, s) && y <= x)) → m <= l"),
      t3631,
    ),
  )
}

///|
/// new_inductive_set
fn step_684() -> Unit raise {
  let const_of_var : (@kernel.Term) -> @kernel.Term raise = fn(
    x3632 : @kernel.Term,
  ) -> @kernel.Term raise {
    let v = x3632
    let t3633 = @kernel.type_of(v)
    @basics.mk_mconst(@printer.name_of(v), t3633)
  }
  fn f(
    x3634 : Int64,
    x3635 : @kernel.Term,
    x3636 : @list.List[@kernel.HolType],
  ) -> @kernel.Term raise {
    let _ as n = x3634
    let _ as tm = x3635
    match x3636 {
      Empty => tm
      More(ty, tail=tys) => {
        let t3637 = @kernel.mk_var("x" + Int64::to_string(n), ty)
        let v_1 = @kernel.variant(@basics.variables(tm), t3637)
        let t3638 = @kernel.mk_comb(tm, v_1)
        f((n + 1L), t3638, tys)
      }
    }
  }
  let comb_all : (@kernel.Term) -> @kernel.Term raise = fn(
    x3639 : @kernel.Term,
  ) -> @kernel.Term raise {
    let tm_1 = x3639
    let tys_1 = @lib.splitlist(@basics.dest_fun_ty, @kernel.type_of(tm_1)).0
    f(0L, tm_1, tys_1)
  }
  let t3640 = @simp.rewr_conv(@equal.gsym(thm_store.get("IN")))
  let mk_eqin : (@kernel.Term) -> @kernel.Thm raise = fn(
    x3641 : @kernel.Term,
  ) -> @kernel.Thm raise {
    t3640(comb_all(x3641))
  }
  let remove_in_conv : (@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise = fn(
    x3647 : @kernel.Term,
  ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let ptm = x3647
    let rconv : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(
      @equal.sym(mk_eqin(ptm)),
    )
    fn(x3649 : @kernel.Term) -> @kernel.Thm raise {
      let tm_2 = x3649
      let htm = @basics.strip_comb(@basics.dest_binary("IN", tm_2).1).0
      if htm == ptm {
        rconv(tm_2)
      } else {
        @lib.failure()
      }
    }
  }
  let remove_in_transf : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Term raise) raise = fn(
    x3656 : @list.List[@kernel.Term],
  ) -> ((@kernel.Term) -> @kernel.Term raise) raise {
    (fn(
      x3654 : @list.List[(@kernel.Term) -> @kernel.Thm raise],
    ) -> ((@kernel.Term) -> @kernel.Term raise) raise {
      (fn(
        x3653 : (@kernel.Term) -> @kernel.Thm raise,
      ) -> ((@kernel.Term) -> @kernel.Term raise) {
        transf_l(
          (fn(
            x3650 : (@kernel.Term) -> @kernel.Thm raise,
          ) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s3651 = @equal.once_depth_conv(x3650)
            fn(x3652 : @kernel.Term) -> @kernel.Thm raise { s3651(x3652) }
          })(x3653),
        )
      })(@equal.first_conv(x3654))
    })(
      ((x3655 : @list.List[@kernel.Term]) => x3655.map(remove_in_conv))(
        x3656,
      ),
    )
  }
  let rule_head : (@kernel.Term) -> @kernel.Term raise = fn(
    x3657 : @kernel.Term,
  ) -> @kernel.Term raise {
    let tm_3 = x3657
    let tm_4 = @basics.strip_forall(tm_3).1
    let t3658 = @term_syntax.parse_term("op_eq_eq_gt")
    let tm_5 = @lib.splitlist(
        (x3659 : @kernel.Term) => @basics.dest_binop(t3658, x3659),
        tm_4,
      ).1
    let tm_6 = @basics.dest_binary("IN", tm_5).1
    @basics.strip_comb(tm_6).0
  }
  let t3663 = @term_syntax.parse_term("op_slash_bslash")
  let find_pvars : (@kernel.Term) -> @list.List[@kernel.Term] raise = fn(
    x3666 : @kernel.Term,
  ) -> @list.List[@kernel.Term] raise {
    (fn(x3662 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise {
      (fn(x3660 : @list.List[@kernel.Term]) -> @list.List[@kernel.Term] {
        @lib.setify(x3660)
      })(
        ((x3661 : @list.List[@kernel.Term]) => x3661.map(rule_head))(
          x3662,
        ),
      )
    })(
      (fn(x3665 : @kernel.Term) -> @list.List[@kernel.Term] {
        ((x3664 : @kernel.Term) => @basics.binops(t3663, x3664))(x3665)
      })(x3666),
    )
  }
  new_inductive_set_c.set(fn(
    x3667 : @kernel.Term,
  ) -> (@kernel.Thm, @kernel.Thm, @kernel.Thm) raise {
    let tm_7 = x3667
    let pvars = find_pvars(tm_7)
    let dtm = remove_in_transf(pvars)(tm_7)
    let (th_rules, th_induct, th_cases) = @ind_defs.new_inductive_definition(
      dtm,
    )
    let insert_in_rule : (@kernel.Thm) -> @kernel.Thm raise = @simp.rewrite_rule(
      pvars.map(fn(x3668 : @kernel.Term) -> @kernel.Thm raise {
          mk_eqin(const_of_var(x3668))
        }),
    )
    let t3669 = insert_in_rule(th_cases)
    let t3670 = insert_in_rule(th_induct)
    (insert_in_rule(th_rules), t3670, t3669)
  })
}

///|
let new_inductive_set_c : @lib.Cell[
  (@kernel.Term) -> (@kernel.Thm, @kernel.Thm, @kernel.Thm) raise,
] = @lib.Cell::new("new_inductive_set")

///|
/// `new_inductive_set`
pub fn new_inductive_set(
  x : @kernel.Term,
) -> (@kernel.Thm, @kernel.Thm, @kernel.Thm) raise {
  new_inductive_set_c.get()(x)
}

///|
fn[TA] transf_l(
  x3642 : (TA) -> @kernel.Thm raise,
) -> ((TA) -> @kernel.Term raise) {
  let conv = x3642
  fn(x3646 : TA) -> @kernel.Term raise {
    (fn(x3645 : @kernel.Thm) -> @kernel.Term raise {
      @equal.rhs(
        (fn(x3644 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x3644) })(
          x3645,
        ),
      )
    })(conv(x3646))
  }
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
  step_314()
  step_315()
  step_316()
  step_317()
  step_318()
  step_319()
  step_320()
  step_321()
  step_322()
  step_323()
  step_324()
  step_325()
  step_326()
  step_327()
  step_328()
  step_329()
  step_330()
  step_331()
  step_332()
  step_333()
  step_334()
  step_335()
  step_336()
  step_337()
  step_338()
  step_339()
  step_340()
  step_341()
  step_342()
  step_343()
  step_344()
  step_345()
  step_346()
  step_347()
  step_348()
  step_349()
  step_350()
  step_351()
  step_352()
  step_353()
  step_354()
  step_355()
  step_356()
  step_357()
  step_358()
  step_359()
  step_360()
  step_361()
  step_362()
  step_363()
  step_364()
  step_365()
  step_366()
  step_367()
  step_368()
  step_369()
  step_370()
  step_371()
  step_372()
  step_373()
  step_374()
  step_375()
  step_376()
  step_377()
  step_378()
  step_379()
  step_380()
  step_381()
  step_382()
  step_383()
  step_384()
  step_385()
  step_386()
  step_387()
  step_388()
  step_389()
  step_390()
  step_391()
  step_392()
  step_393()
  step_394()
  step_395()
  step_396()
  step_397()
  step_398()
  step_399()
  step_400()
  step_401()
  step_402()
  step_403()
  step_404()
  step_405()
  step_406()
  step_407()
  step_408()
  step_409()
  step_410()
  step_411()
  step_412()
  step_413()
  step_414()
  step_415()
  step_416()
  step_417()
  step_418()
  step_419()
  step_420()
  step_421()
  step_422()
  step_423()
  step_424()
  step_425()
  step_426()
  step_427()
  step_428()
  step_429()
  step_430()
  step_431()
  step_432()
  step_433()
  step_434()
  step_435()
  step_436()
  step_437()
  step_438()
  step_439()
  step_440()
  step_441()
  step_442()
  step_443()
  step_444()
  step_445()
  step_446()
  step_447()
  step_448()
  step_449()
  step_450()
  step_451()
  step_452()
  step_453()
  step_454()
  step_455()
  step_456()
  step_457()
  step_458()
  step_459()
  step_460()
  step_461()
  step_462()
  step_463()
  step_464()
  step_465()
  step_466()
  step_467()
  step_468()
  step_469()
  step_470()
  step_471()
  step_472()
  step_473()
  step_474()
  step_475()
  step_476()
  step_477()
  step_478()
  step_479()
  step_480()
  step_481()
  step_482()
  step_483()
  step_484()
  step_485()
  step_486()
  step_487()
  step_488()
  step_489()
  step_490()
  step_491()
  step_492()
  step_493()
  step_494()
  step_495()
  step_496()
  step_497()
  step_498()
  step_499()
  step_500()
  step_501()
  step_502()
  step_503()
  step_504()
  step_505()
  step_506()
  step_507()
  step_508()
  step_509()
  step_510()
  step_511()
  step_512()
  step_513()
  step_514()
  step_515()
  step_516()
  step_517()
  step_518()
  step_520()
  step_521()
  step_522()
  step_523()
  step_524()
  step_525()
  step_526()
  step_527()
  step_528()
  step_529()
  step_530()
  step_531()
  step_532()
  step_533()
  step_534()
  step_535()
  step_536()
  step_537()
  step_538()
  step_539()
  step_540()
  step_541()
  step_542()
  step_543()
  step_544()
  step_545()
  step_546()
  step_547()
  step_548()
  step_549()
  step_550()
  step_551()
  step_552()
  step_553()
  step_554()
  step_555()
  step_556()
  step_557()
  step_558()
  step_559()
  step_560()
  step_561()
  step_562()
  step_563()
  step_564()
  step_565()
  step_566()
  step_567()
  step_568()
  step_569()
  step_570()
  step_571()
  step_572()
  step_573()
  step_574()
  step_575()
  step_576()
  step_577()
  step_578()
  step_579()
  step_580()
  step_581()
  step_582()
  step_583()
  step_584()
  step_585()
  step_586()
  step_587()
  step_588()
  step_589()
  step_590()
  step_591()
  step_592()
  step_593()
  step_594()
  step_595()
  step_596()
  step_597()
  step_598()
  step_599()
  step_600()
  step_601()
  step_602()
  step_603()
  step_604()
  step_605()
  step_606()
  step_607()
  step_608()
  step_609()
  step_610()
  step_611()
  step_612()
  step_613()
  step_614()
  step_615()
  step_616()
  step_617()
  step_618()
  step_619()
  step_620()
  step_621()
  step_622()
  step_623()
  step_624()
  step_625()
  step_626()
  step_627()
  step_628()
  step_629()
  step_630()
  step_631()
  step_632()
  step_633()
  step_634()
  step_635()
  step_636()
  step_637()
  step_638()
  step_639()
  step_640()
  step_641()
  step_642()
  step_643()
  step_644()
  step_645()
  step_646()
  step_647()
  step_648()
  step_649()
  step_650()
  step_651()
  step_652()
  step_653()
  step_654()
  step_655()
  step_656()
  step_657()
  step_658()
  step_659()
  step_660()
  step_661()
  step_662()
  step_663()
  step_664()
  step_665()
  step_666()
  step_667()
  step_668()
  step_669()
  step_670()
  step_671()
  step_672()
  step_673()
  step_674()
  step_675()
  step_676()
  step_677()
  step_678()
  step_679()
  step_680()
  step_681()
  step_682()
  step_683()
  step_684()
}

// Translated from upstream Library/components.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Library/components")

///|
/// component_read_write_thms
fn step_1() -> Unit {
  component_read_write_thms_c.set(Ref::{ val: @list.List([]), })
}

///|
let component_read_write_thms_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new(
  "component_read_write_thms",
)

///|
/// `component_read_write_thms`
pub fn component_read_write_thms() -> Ref[@list.List[@kernel.Thm]] {
  component_read_write_thms_c.get()
}

///|
/// `add_component_read_write_thms`
pub fn add_component_read_write_thms(
  x1 : @list.List[@kernel.Thm],
) -> Unit {
  let l = x1
  component_read_write_thms().val = @lib.union(
    l,
    component_read_write_thms().val,
  )
  ()
}

///|
/// component_alias_thms
fn step_2() -> Unit {
  component_alias_thms_c.set(Ref::{ val: @list.List([]), })
}

///|
let component_alias_thms_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new(
  "component_alias_thms",
)

///|
/// `component_alias_thms`
pub fn component_alias_thms() -> Ref[@list.List[@kernel.Thm]] {
  component_alias_thms_c.get()
}

///|
/// valid_component_thms
fn step_3() -> Unit {
  valid_component_thms_c.set(Ref::{ val: @list.List([]), })
}

///|
let valid_component_thms_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new(
  "valid_component_thms",
)

///|
/// `valid_component_thms`
pub fn valid_component_thms() -> Ref[@list.List[@kernel.Thm]] {
  valid_component_thms_c.get()
}

///|
/// `add_valid_component_thms`
pub fn add_valid_component_thms(x2 : @list.List[@kernel.Thm]) -> Unit {
  let l = x2
  valid_component_thms().val = @lib.union(l, valid_component_thms().val)
  ()
}

///|
/// strongly_valid_component_thms
fn step_4() -> Unit {
  strongly_valid_component_thms_c.set(Ref::{ val: @list.List([]), })
}

///|
let strongly_valid_component_thms_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new(
  "strongly_valid_component_thms",
)

///|
/// `strongly_valid_component_thms`
pub fn strongly_valid_component_thms() -> Ref[@list.List[@kernel.Thm]] {
  strongly_valid_component_thms_c.get()
}

///|
/// `add_strongly_valid_component_thms`
pub fn add_strongly_valid_component_thms(
  x3 : @list.List[@kernel.Thm],
) -> Unit {
  let l = x3
  strongly_valid_component_thms().val = @lib.union(
    l,
    strongly_valid_component_thms().val,
  )
  ()
}

///|
/// weakly_valid_component_thms
fn step_5() -> Unit {
  weakly_valid_component_thms_c.set(Ref::{ val: @list.List([]), })
}

///|
let weakly_valid_component_thms_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new(
  "weakly_valid_component_thms",
)

///|
/// `weakly_valid_component_thms`
pub fn weakly_valid_component_thms() -> Ref[@list.List[@kernel.Thm]] {
  weakly_valid_component_thms_c.get()
}

///|
/// `add_weakly_valid_component_thms`
pub fn add_weakly_valid_component_thms(
  x4 : @list.List[@kernel.Thm],
) -> Unit {
  let l = x4
  weakly_valid_component_thms().val = @lib.union(
    l,
    weakly_valid_component_thms().val,
  )
  ()
}

///|
/// extensionally_valid_component_thms
fn step_6() -> Unit {
  extensionally_valid_component_thms_c.set(Ref::{ val: @list.List([]), })
}

///|
let extensionally_valid_component_thms_c : @lib.Cell[
  Ref[@list.List[@kernel.Thm]],
] = @lib.Cell::new("extensionally_valid_component_thms")

///|
/// `extensionally_valid_component_thms`
pub fn extensionally_valid_component_thms() -> Ref[@list.List[@kernel.Thm]] {
  extensionally_valid_component_thms_c.get()
}

///|
/// `add_extensionally_valid_component_thms`
pub fn add_extensionally_valid_component_thms(
  x5 : @list.List[@kernel.Thm],
) -> Unit {
  let l = x5
  extensionally_valid_component_thms().val = @lib.union(
    l,
    extensionally_valid_component_thms().val,
  )
  ()
}

///|
/// component_orthogonality_thms
fn step_7() -> Unit {
  component_orthogonality_thms_c.set(Ref::{ val: @list.List([]), })
}

///|
let component_orthogonality_thms_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new(
  "component_orthogonality_thms",
)

///|
/// `component_orthogonality_thms`
pub fn component_orthogonality_thms() -> Ref[@list.List[@kernel.Thm]] {
  component_orthogonality_thms_c.get()
}

///|
/// `add_component_orthogonality_thms`
pub fn add_component_orthogonality_thms(
  x6 : @list.List[@kernel.Thm],
) -> Unit {
  let l = x6
  component_orthogonality_thms().val = @lib.union(
    l,
    component_orthogonality_thms().val,
  )
  ()
}

///|
/// component_tybij
fn step_8() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([]))
  let th = @tactics.prove(@term_syntax.parse_term("∃ rw : ((S) -> V, (V, S) -> S), true"), t7)
  let t8 = @class.new_type_definition(
    "component",
    ("component", "dest_component"),
    th,
  )
  thm_store.set("component_tybij", @simp.rewrite_rule(@list.List([]))(t8))
}

///|
/// `component_tybij`
pub fn component_tybij() -> @kernel.Thm {
  thm_store.get("component_tybij")
}

///|
/// COMPONENT_INJ
fn step_9() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([component_tybij()]))
  thm_store.set("COMPONENT_INJ",
    @tactics.prove(
      @term_syntax.parse_term("∀ rw : ((_) -> _, (_, _) -> _), ∀ rw' : ((_) -> _, (_, _) -> _), (component(rw) == component(rw')) == (rw == rw')"),
      t9,
    ),
  )
}

///|
/// `COMPONENT_INJ`
pub fn component_inj() -> @kernel.Thm {
  thm_store.get("COMPONENT_INJ")
}

///|
/// FORALL_COMPONENT
fn step_10() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([component_tybij(), @pair.pair()]))
  thm_store.set("FORALL_COMPONENT",
    @tactics.prove(
      @term_syntax.parse_term("(∀ c : Component[S, V], (P : (Component[S, V]) -> Bool)(c)) == (∀ r : (S) -> V, ∀ w : (V, S) -> S, P(component((r, w))))"),
      t10,
    ),
  )
}

///|
/// `FORALL_COMPONENT`
pub fn forall_component() -> @kernel.Thm {
  thm_store.get("FORALL_COMPONENT")
}

///|
/// EXISTS_COMPONENT
fn step_11() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([component_tybij(), @pair.pair()]))
  thm_store.set("EXISTS_COMPONENT",
    @tactics.prove(
      @term_syntax.parse_term("(∃ c : Component[S, V], (P : (Component[S, V]) -> Bool)(c)) == (∃ r : (S) -> V, ∃ w : (V, S) -> S, P(component((r, w))))"),
      t11,
    ),
  )
}

///|
/// `EXISTS_COMPONENT`
pub fn exists_component() -> @kernel.Thm {
  thm_store.get("EXISTS_COMPONENT")
}

///|
/// read_def
fn step_12() -> Unit raise {
  thm_store.set("read_def",
    @pair.new_definition(
      @term_syntax.parse_term("(read : (Component[S, V], S) -> V)((c : Component[S, V])) == FST(dest_component(c))"),
    ),
  )
}

///|
/// `read_def`
pub fn read_def() -> @kernel.Thm {
  thm_store.get("read_def")
}

///|
/// write_def
fn step_13() -> Unit raise {
  thm_store.set("write_def",
    @pair.new_definition(
      @term_syntax.parse_term("(write : (Component[S, V], V, S) -> S)((c : Component[S, V])) == SND(dest_component(c))"),
    ),
  )
}

///|
/// `write_def`
pub fn write_def() -> @kernel.Thm {
  thm_store.get("write_def")
}

///|
/// read
fn step_14() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([read_def(), component_tybij()]))
  thm_store.set("read",
    @tactics.prove(
      @term_syntax.parse_term("∀ r : (S) -> V, ∀ w : (V, S) -> S, read(component((r, w))) == r"),
      t12,
    ),
  )
}

///|
/// `read`
pub fn read() -> @kernel.Thm {
  thm_store.get("read")
}

///|
/// write
fn step_15() -> Unit raise {
  let t13 = @simp.rewrite_tac(@list.List([write_def(), component_tybij()]))
  thm_store.set("write",
    @tactics.prove(
      @term_syntax.parse_term("∀ r : (S) -> V, ∀ w : (V, S) -> S, write(component((r, w))) == w"),
      t13,
    ),
  )
}

///|
/// `write`
pub fn write() -> @kernel.Thm {
  thm_store.get("write")
}

///|
/// COMPONENT_EQ
fn step_16() -> Unit raise {
  let t14 = @simp.rewrite_tac(
    @list.List([
      component_inj(),
      forall_component(),
      read(),
      write(),
      @pair.pair_eq(),
    ]),
  )
  thm_store.set("COMPONENT_EQ",
    @tactics.prove(
      @term_syntax.parse_term("∀ c1 : Component[_, _], ∀ c2 : Component[_, _], (c1 == c2) == (read(c1) == read(c2) && write(c1) == write(c2))"),
      t14,
    ),
  )
}

///|
/// `COMPONENT_EQ`
pub fn component_eq() -> @kernel.Thm {
  thm_store.get("COMPONENT_EQ")
}

///|
/// entirety
fn step_17() -> Unit raise {
  thm_store.set("entirety",
    @pair.new_definition(
      @term_syntax.parse_term("(entirety : Component[S, S]) == component(((s : S) => s, (x : S) => (s : S) => x))"),
    ),
  )
}

///|
/// `entirety`
pub fn entirety() -> @kernel.Thm {
  thm_store.get("entirety")
}

///|
/// READ_ENTIRETY
fn step_18() -> Unit raise {
  let t15 = @simp.rewrite_tac(
    @list.List([read(), entirety(), @trivia.i_thm(), @class.fun_eq_thm()]),
  )
  thm_store.set("READ_ENTIRETY",
    @tactics.prove(
      @term_syntax.parse_term("(read : (Component[_, _], _) -> _)((entirety : Component[_, _])) == (I : (_) -> _) && (∀ s : _, read(entirety, s) == s)"),
      t15,
    ),
  )
}

///|
/// `READ_ENTIRETY`
pub fn read_entirety() -> @kernel.Thm {
  thm_store.get("READ_ENTIRETY")
}

///|
/// WRITE_ENTIRETY
fn step_19() -> Unit raise {
  let t16 = @simp.rewrite_tac(
    @list.List([write(), entirety(), @trivia.i_thm(), @class.fun_eq_thm()]),
  )
  thm_store.set("WRITE_ENTIRETY",
    @tactics.prove(
      @term_syntax.parse_term("(∀ y : _, write(entirety, y) == ((s : _) => y)) && (∀ s : _, ∀ y : _, write(entirety, y, s) == y)"),
      t16,
    ),
  )
}

///|
/// `WRITE_ENTIRETY`
pub fn write_entirety() -> @kernel.Thm {
  thm_store.get("WRITE_ENTIRETY")
}

///|
/// READ_WRITE_ENTIRETY
fn step_20() -> Unit raise {
  let t17 = @simp.rewrite_tac(
    @list.List([write_entirety(), read_entirety(), @trivia.i_def()]),
  )
  thm_store.set("READ_WRITE_ENTIRETY",
    @tactics.prove(
      @term_syntax.parse_term("∀ y : _, ∀ s : _, read(entirety, write(entirety, y, s)) == y"),
      t17,
    ),
  )
}

///|
/// `READ_WRITE_ENTIRETY`
pub fn read_write_entirety() -> @kernel.Thm {
  thm_store.get("READ_WRITE_ENTIRETY")
}

///|
/// Library/components.ml:112
fn step_21() -> Unit {
  add_component_read_write_thms(@list.List([read_write_entirety()]))
}

///|
/// Library/components.ml:118
fn step_22() -> Unit {
  @printer.parse_as_infix(":>", (28L, "right"))
}

///|
/// component_compose
fn step_23() -> Unit raise {
  thm_store.set("component_compose",
    @pair.new_definition(
      @term_syntax.parse_term("(op_colon_gt : (Component[S, T], Component[T, U]) -> Component[S, U])((c1 : Component[S, T]), (c2 : Component[T, U])) == component((o(read(c2), read(c1)), (v : U) => (s : S) => write(c1, write(c2, v, read(c1, s)), s)))"),
    ),
  )
}

///|
/// `component_compose`
pub fn component_compose() -> @kernel.Thm {
  thm_store.get("component_compose")
}

///|
/// COMPONENT_COMPOSE_ASSOC
fn step_24() -> Unit raise {
  let t18 = @simp.rewrite_tac(
    @list.List([
      forall_component(),
      component_compose(),
      read(),
      write(),
      @trivia.o_def(),
    ]),
  )
  thm_store.set("COMPONENT_COMPOSE_ASSOC",
    @tactics.prove(
      @term_syntax.parse_term("∀ sc1 : Component[_, _], ∀ sc2 : Component[_, _], ∀ sc3 : Component[_, _], op_colon_gt(sc1, op_colon_gt(sc2, sc3)) == op_colon_gt(op_colon_gt(sc1, sc2), sc3)"),
      t18,
    ),
  )
}

///|
/// `COMPONENT_COMPOSE_ASSOC`
pub fn component_compose_assoc() -> @kernel.Thm {
  thm_store.get("COMPONENT_COMPOSE_ASSOC")
}

///|
/// READ_COMPONENT_COMPOSE
fn step_25() -> Unit raise {
  let t19 = @simp.rewrite_tac(
    @list.List([
      forall_component(),
      read(),
      component_compose(),
      read(),
      write(),
      @trivia.o_def(),
    ]),
  )
  thm_store.set("READ_COMPONENT_COMPOSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ sc1 : Component[_, _], ∀ sc2 : Component[_, _], ∀ s : _, read(op_colon_gt(sc1, sc2), s) == read(sc2, read(sc1, s))"),
      t19,
    ),
  )
}

///|
/// `READ_COMPONENT_COMPOSE`
pub fn read_component_compose() -> @kernel.Thm {
  thm_store.get("READ_COMPONENT_COMPOSE")
}

///|
/// WRITE_COMPONENT_COMPOSE
fn step_26() -> Unit raise {
  let t20 = @simp.rewrite_tac(
    @list.List([forall_component(), read(), write(), component_compose()]),
  )
  thm_store.set("WRITE_COMPONENT_COMPOSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ sc1 : Component[_, _], ∀ sc2 : Component[_, _], ∀ s : _, ∀ x : _, write(op_colon_gt(sc1, sc2), x, s) == write(sc1, write(sc2, x, read(sc1, s)), s)"),
      t20,
    ),
  )
}

///|
/// `WRITE_COMPONENT_COMPOSE`
pub fn write_component_compose() -> @kernel.Thm {
  thm_store.get("WRITE_COMPONENT_COMPOSE")
}

///|
/// COMPOSE_ENTIRETY
fn step_27() -> Unit raise {
  let t21 = @simp.rewrite_tac(
    @list.List([
      forall_component(),
      component_compose(),
      entirety(),
      @class.fun_eq_thm(),
      read(),
      write(),
      component_eq(),
      @trivia.o_def(),
    ]),
  )
  thm_store.set("COMPOSE_ENTIRETY",
    @tactics.prove(
      @term_syntax.parse_term("(∀ c : Component[_, _], op_colon_gt(c, entirety) == c) && (∀ c : Component[_, _], op_colon_gt(entirety, c) == c)"),
      t21,
    ),
  )
}

///|
/// `COMPOSE_ENTIRETY`
pub fn compose_entirety() -> @kernel.Thm {
  thm_store.get("COMPOSE_ENTIRETY")
}

///|
/// READ_WRITE_COMPONENT_COMPOSE
fn step_28() -> Unit raise {
  let t22 = @simp.simp_tac(
    @list.List([read_component_compose(), write_component_compose()]),
  )
  thm_store.set("READ_WRITE_COMPONENT_COMPOSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ sc1 : Component[_, _], ∀ sc2 : Component[_, _], (∀ y : _, ∀ s : _, read(sc1, write(sc1, y, s)) == y) && (∀ y : _, ∀ s : _, read(sc2, write(sc2, y, s)) == y) → (∀ y : _, ∀ s : _, read(op_colon_gt(sc1, sc2), write(op_colon_gt(sc1, sc2), y, s)) == y)"),
      t22,
    ),
  )
}

///|
/// `READ_WRITE_COMPONENT_COMPOSE`
pub fn read_write_component_compose() -> @kernel.Thm {
  thm_store.get("READ_WRITE_COMPONENT_COMPOSE")
}

///|
/// read_over_write
fn step_29() -> Unit raise {
  thm_store.set("read_over_write",
    @pair.new_definition(
      @term_syntax.parse_term("(read_over_write : (Component[S, A]) -> Bool)((c : Component[S, A])) == (∀ y : A, ∀ s : S, read(c, write(c, y, s)) == y)"),
    ),
  )
}

///|
/// `read_over_write`
pub fn read_over_write() -> @kernel.Thm {
  thm_store.get("read_over_write")
}

///|
/// write_over_write
fn step_30() -> Unit raise {
  thm_store.set("write_over_write",
    @pair.new_definition(
      @term_syntax.parse_term("(write_over_write : (Component[S, A]) -> Bool)((c : Component[S, A])) == (∀ y : A, ∀ z : A, ∀ s : S, write(c, z, write(c, y, s)) == write(c, z, s))"),
    ),
  )
}

///|
/// `write_over_write`
pub fn write_over_write() -> @kernel.Thm {
  thm_store.get("write_over_write")
}

///|
/// write_over_read
fn step_31() -> Unit raise {
  thm_store.set("write_over_read",
    @pair.new_definition(
      @term_syntax.parse_term("(write_over_read : (Component[S, A]) -> Bool)((c : Component[S, A])) == (∀ s : S, write(c, read(c, s), s) == s)"),
    ),
  )
}

///|
/// `write_over_read`
pub fn write_over_read() -> @kernel.Thm {
  thm_store.get("write_over_read")
}

///|
/// weak_read_over_write
fn step_32() -> Unit raise {
  thm_store.set("weak_read_over_write",
    @pair.new_definition(
      @term_syntax.parse_term("(weak_read_over_write : (Component[S, A]) -> Bool)((c : Component[S, A])) == (∃ f : (A) -> A, ∀ y : A, ∀ s : S, read(c, write(c, y, s)) == f(y))"),
    ),
  )
}

///|
/// `weak_read_over_write`
pub fn weak_read_over_write() -> @kernel.Thm {
  thm_store.get("weak_read_over_write")
}

///|
/// valid_component
fn step_33() -> Unit raise {
  thm_store.set("valid_component",
    @define.define_(
      @term_syntax.parse_term("(valid_component : (Component[_, _]) -> Bool)((c : Component[_, _])) == ((∀ y : _, ∀ s : _, read(c, write(c, y, s)) == y) && (∀ y : _, ∀ z : _, ∀ s : _, write(c, z, write(c, y, s)) == write(c, z, s)))"),
    ),
  )
}

///|
/// `valid_component`
pub fn valid_component() -> @kernel.Thm {
  thm_store.get("valid_component")
}

///|
/// VALID_COMPONENT_COMPOSE
fn step_34() -> Unit raise {
  let t24 = @simp.asm_rewrite_tac(
    @list.List([write_component_compose(), read_component_compose()]),
  )
  let t23 = @simp.rewrite_tac(@list.List([valid_component()]))
  let t25 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t23),
      @tactics.strip_tac,
    ),
    t24,
  )
  thm_store.set("VALID_COMPONENT_COMPOSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ c1 : Component[_, _], ∀ c2 : Component[_, _], valid_component(c1) && valid_component(c2) → valid_component(op_colon_gt(c1, c2))"),
      t25,
    ),
  )
}

///|
/// `VALID_COMPONENT_COMPOSE`
pub fn valid_component_compose() -> @kernel.Thm {
  thm_store.get("VALID_COMPONENT_COMPOSE")
}

///|
/// VALID_COMPONENT_ENTIRETY
fn step_35() -> Unit raise {
  let t26 = @simp.rewrite_tac(
    @list.List([
      valid_component(),
      write_entirety(),
      read_entirety(),
      @trivia.i_def(),
    ]),
  )
  thm_store.set("VALID_COMPONENT_ENTIRETY",
    @tactics.prove(@term_syntax.parse_term("(valid_component : (Component[_, _]) -> Bool)((entirety : Component[_, _]))"), t26),
  )
}

///|
/// `VALID_COMPONENT_ENTIRETY`
pub fn valid_component_entirety() -> @kernel.Thm {
  thm_store.get("VALID_COMPONENT_ENTIRETY")
}

///|
/// Library/components.ml:189
fn step_36() -> Unit {
  add_valid_component_thms(@list.List([valid_component_entirety()]))
}

///|
/// weakly_valid_component
fn step_37() -> Unit raise {
  thm_store.set("weakly_valid_component",
    @define.define_(
      @term_syntax.parse_term("(weakly_valid_component : (Component[_, _]) -> Bool)((c : Component[_, _])) == ((∃ f : (_) -> _, ∀ y : _, ∀ s : _, read(c, write(c, y, s)) == f(y)) && (∀ y : _, ∀ z : _, ∀ s : _, write(c, z, write(c, y, s)) == write(c, z, s)))"),
    ),
  )
}

///|
/// `weakly_valid_component`
pub fn weakly_valid_component() -> @kernel.Thm {
  thm_store.get("weakly_valid_component")
}

///|
/// VALID_IMP_WEAKLY_VALID_COMPONENT
fn step_38() -> Unit raise {
  let t30 = @simp.asm_rewrite_tac(@list.List([]))
  let t29 = @tactics.exists_tac(@term_syntax.parse_term("(x : V) => x"))
  let t28 = @simp.asm_rewrite_tac(@list.List([]))
  let t27 = @tactics.repeat_tac(@tactics.strip_tac)
  let t31 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(
            @list.List([valid_component(), weakly_valid_component()]),
          ),
          t27,
        ),
        t28,
      ),
      t29,
    ),
    t30,
  )
  thm_store.set("VALID_IMP_WEAKLY_VALID_COMPONENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Component[S, V], valid_component(c) → weakly_valid_component(c)"),
      t31,
    ),
  )
}

///|
/// `VALID_IMP_WEAKLY_VALID_COMPONENT`
pub fn valid_imp_weakly_valid_component() -> @kernel.Thm {
  thm_store.get("VALID_IMP_WEAKLY_VALID_COMPONENT")
}

///|
/// WEAKLY_VALID_COMPONENT_ENTIRETY
fn step_39() -> Unit raise {
  let t32 = @simp.simp_tac(
    @list.List([valid_imp_weakly_valid_component(), valid_component_entirety()]),
  )
  thm_store.set("WEAKLY_VALID_COMPONENT_ENTIRETY",
    @tactics.prove(@term_syntax.parse_term("(weakly_valid_component : (Component[_, _]) -> Bool)((entirety : Component[_, _]))"), t32),
  )
}

///|
/// `WEAKLY_VALID_COMPONENT_ENTIRETY`
pub fn weakly_valid_component_entirety() -> @kernel.Thm {
  thm_store.get("WEAKLY_VALID_COMPONENT_ENTIRETY")
}

///|
/// Library/components.ml:210
fn step_40() -> Unit {
  add_weakly_valid_component_thms(
    @list.List([weakly_valid_component_entirety()]),
  )
}

///|
/// strongly_valid_component
fn step_41() -> Unit raise {
  thm_store.set("strongly_valid_component",
    @define.define_(
      @term_syntax.parse_term("(strongly_valid_component : (Component[_, _]) -> Bool)((c : Component[_, _])) == ((∀ y : _, ∀ s : _, read(c, write(c, y, s)) == y) && (∀ s : _, write(c, read(c, s), s) == s) && (∀ y : _, ∀ z : _, ∀ s : _, write(c, z, write(c, y, s)) == write(c, z, s)))"),
    ),
  )
}

///|
/// `strongly_valid_component`
pub fn strongly_valid_component() -> @kernel.Thm {
  thm_store.get("strongly_valid_component")
}

///|
/// STRONGLY_VALID_IMP_VALID_COMPONENT
fn step_42() -> Unit raise {
  let t33 = @simp.simp_tac(
    @list.List([valid_component(), strongly_valid_component()]),
  )
  thm_store.set("STRONGLY_VALID_IMP_VALID_COMPONENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Component[S, V], strongly_valid_component(c) → valid_component(c)"),
      t33,
    ),
  )
}

///|
/// `STRONGLY_VALID_IMP_VALID_COMPONENT`
pub fn strongly_valid_imp_valid_component() -> @kernel.Thm {
  thm_store.get("STRONGLY_VALID_IMP_VALID_COMPONENT")
}

///|
/// STRONGLY_VALID_COMPONENT_COMPOSE
fn step_43() -> Unit raise {
  let t35 = @simp.asm_rewrite_tac(
    @list.List([write_component_compose(), read_component_compose()]),
  )
  let t34 = @simp.rewrite_tac(@list.List([strongly_valid_component()]))
  let t36 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t34),
      @tactics.strip_tac,
    ),
    t35,
  )
  thm_store.set("STRONGLY_VALID_COMPONENT_COMPOSE",
    @tactics.prove(
      @term_syntax.parse_term("∀ c1 : Component[_, _], ∀ c2 : Component[_, _], strongly_valid_component(c1) && strongly_valid_component(c2) → strongly_valid_component(op_colon_gt(c1, c2))"),
      t36,
    ),
  )
}

///|
/// `STRONGLY_VALID_COMPONENT_COMPOSE`
pub fn strongly_valid_component_compose() -> @kernel.Thm {
  thm_store.get("STRONGLY_VALID_COMPONENT_COMPOSE")
}

///|
/// STRONGLY_VALID_COMPONENT_ENTIRETY
fn step_44() -> Unit raise {
  let t37 = @simp.rewrite_tac(
    @list.List([strongly_valid_component(), read_entirety(), write_entirety()]),
  )
  thm_store.set("STRONGLY_VALID_COMPONENT_ENTIRETY",
    @tactics.prove(@term_syntax.parse_term("(strongly_valid_component : (Component[_, _]) -> Bool)((entirety : Component[_, _]))"), t37),
  )
}

///|
/// `STRONGLY_VALID_COMPONENT_ENTIRETY`
pub fn strongly_valid_component_entirety() -> @kernel.Thm {
  thm_store.get("STRONGLY_VALID_COMPONENT_ENTIRETY")
}

///|
/// Library/components.ml:236
fn step_45() -> Unit {
  add_strongly_valid_component_thms(
    @list.List([strongly_valid_component_entirety()]),
  )
}

///|
/// extensionally_valid_component
fn step_46() -> Unit raise {
  thm_store.set("extensionally_valid_component",
    @define.define_(
      @term_syntax.parse_term("(extensionally_valid_component : (Component[S, A]) -> Bool)((c : Component[S, A])) == ((∃ f : (A) -> A, ∀ y : A, ∀ s : S, read(c, write(c, y, s)) == f(y)) && (∀ s : S, write(c, read(c, s), s) == s) && (∀ y : A, ∀ z : A, ∀ s : S, write(c, z, write(c, y, s)) == write(c, z, s)))"),
    ),
  )
}

///|
/// `extensionally_valid_component`
pub fn extensionally_valid_component() -> @kernel.Thm {
  thm_store.get("extensionally_valid_component")
}

///|
/// STRONGLY_VALID_IMP_EXTENSIONALLY_VALID_COMPONENT
fn step_47() -> Unit raise {
  let t41 = @simp.asm_rewrite_tac(@list.List([]))
  let t40 = @tactics.exists_tac(@term_syntax.parse_term("(x : V) => x"))
  let t39 = @simp.asm_rewrite_tac(@list.List([]))
  let t38 = @tactics.repeat_tac(@tactics.strip_tac)
  let t42 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @simp.rewrite_tac(
            @list.List([
              extensionally_valid_component(),
              strongly_valid_component(),
            ]),
          ),
          t38,
        ),
        t39,
      ),
      t40,
    ),
    t41,
  )
  thm_store.set("STRONGLY_VALID_IMP_EXTENSIONALLY_VALID_COMPONENT",
    @tactics.prove(
      @term_syntax.parse_term("∀ c : Component[S, V], strongly_valid_component(c) → extensionally_valid_component(c)"),
      t42,
    ),
  )
}

///|
/// `STRONGLY_VALID_IMP_EXTENSIONALLY_VALID_COMPONENT`
pub fn strongly_valid_imp_extensionally_valid_component() -> @kernel.Thm {
  thm_store.get("STRONGLY_VALID_IMP_EXTENSIONALLY_VALID_COMPONENT")
}

///|
/// EXTENSIONALLY_VALID_COMPONENT_ENTIRETY
fn step_48() -> Unit raise {
  let t43 = @simp.simp_tac(
    @list.List([
      strongly_valid_component_entirety(),
      strongly_valid_imp_extensionally_valid_component(),
    ]),
  )
  thm_store.set("EXTENSIONALLY_VALID_COMPONENT_ENTIRETY",
    @tactics.prove(
      @term_syntax.parse_term("(extensionally_valid_component : (Component[_, _]) -> Bool)((entirety : Component[_, _]))"),
      t43,
    ),
  )
}

///|
/// `EXTENSIONALLY_VALID_COMPONENT_ENTIRETY`
pub fn extensionally_valid_component_entirety() -> @kernel.Thm {
  thm_store.get("EXTENSIONALLY_VALID_COMPONENT_ENTIRETY")
}

///|
/// Library/components.ml:260
fn step_49() -> Unit {
  add_extensionally_valid_component_thms(
    @list.List([extensionally_valid_component_entirety()]),
  )
}

///|
/// orthogonal_components
fn step_50() -> Unit raise {
  thm_store.set("orthogonal_components",
    @define.define_(
      @term_syntax.parse_term("(orthogonal_components : (Component[_, _], Component[_, _]) -> Bool)((sc1 : Component[_, _]), (sc2 : Component[_, _])) == ((∀ y : _, ∀ z : _, ∀ s : _, write(sc1, y, write(sc2, z, s)) == write(sc2, z, write(sc1, y, s))) && (∀ y : _, ∀ s : _, read(sc2, write(sc1, y, s)) == read(sc2, s)) && (∀ z : _, ∀ s : _, read(sc1, write(sc2, z, s)) == read(sc1, s)))"),
    ),
  )
}

///|
/// `orthogonal_components`
pub fn orthogonal_components() -> @kernel.Thm {
  thm_store.get("orthogonal_components")
}

///|
/// ORTHOGONAL_COMPONENTS_SYM
fn step_51() -> Unit raise {
  let t44 = @meson.meson_tac(@list.List([]))
  let t45 = @tactics.then_tac(
    @simp.rewrite_tac(@list.List([orthogonal_components()])),
    t44,
  )
  thm_store.set("ORTHOGONAL_COMPONENTS_SYM",
    @tactics.prove(
      @term_syntax.parse_term("∀ sc1 : Component[_, _], ∀ sc2 : Component[_, _], orthogonal_components(sc1, sc2) == orthogonal_components(sc2, sc1)"),
      t45,
    ),
  )
}

///|
/// `ORTHOGONAL_COMPONENTS_SYM`
pub fn orthogonal_components_sym() -> @kernel.Thm {
  thm_store.get("ORTHOGONAL_COMPONENTS_SYM")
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
}

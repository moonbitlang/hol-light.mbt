// ===========================================================================
// `#hol.spec`, `#hol.rename`, Selection Modes, Visibility & Manifest Tests
// ===========================================================================

///|
test "#hol.spec selects annotated roots, pulls transitive deps, and applies renames" {
  let src =
    #|#hol.spec(name="phase")
    #|pub(all) enum Phase {
    #|  #hol.rename("Header")
    #|  Header
    #|  #hol.rename("Body")
    #|  Body(Bool)
    #|}
    #|
    #|#hol.spec(name="pair_rec", ctor="MkPair")
    #|struct Pair {
    #|  #hol.rename("pair_fst")
    #|  fst : Int32
    #|  #hol.rename("pair_snd")
    #|  snd : Int32
    #|}
    #|
    #|fn helper(x : Int32) -> Int32 { x + 1 }
    #|
    #|fn unused_unannotated(x : Int32) -> Int32 { x / 0 }
    #|
    #|#hol.spec(name="main_fn")
    #|fn entry(p : Pair) -> Int32 {
    #|  helper(p.fst) + p.snd
    #|}
  let m = lift_inputs([("spec.mbt", src)], "p_", SpecRoots, Map([])) catch {
    LiftError(msg) => fail(msg)
  }
  let code = emit_moonbit(m, false, is_private=true) catch {
    LiftError(msg) => fail(msg)
  }
  // Private emission omits `pub` on `LiftedTheory` and `load_lifted`
  assert_true(code.contains("struct LiftedTheory {"))
  assert_true(!code.contains("pub struct LiftedTheory {"))
  assert_true(code.contains("fn load_lifted() -> LiftedTheory raise {"))
  assert_true(!code.contains("pub fn load_lifted()"))
  // Explicit `#hol.spec(name=...)` / `#hol.spec(ctor=...)` / `#hol.rename(...)` names
  assert_true(code.contains("mk_vartype(\"phase\")"))
  assert_true(code.contains("(\"Header\","))
  assert_true(code.contains("(\"Body\","))
  assert_true(code.contains("mk_vartype(\"pair_rec\")"))
  assert_true(code.contains("(\"MkPair\","))
  assert_true(code.contains("defs[\"pair_fst\"]"))
  assert_true(code.contains("defs[\"pair_snd\"]"))
  // Transitive dependency `helper` lifted with prefix; `unused_unannotated` skipped
  assert_true(code.contains("defs[\"p_helper\"]"))
  assert_true(code.contains("defs[\"main_fn\"]"))
  assert_true(!code.contains("unused_unannotated"))

  // CertiMoon direct per-decl emission uses `datatype_term`, `def_term`, `prim_term`, and `thm("<adt>_recursion")`
  let cm = emit_moonbit(m, true, is_private=true) catch {
    LiftError(msg) => fail(msg)
  }
  assert_true(
    cm.contains("fn lift_phase(doc~ : String = \"\", loc~ : SourceLoc)"),
  )
  assert_true(cm.contains("datatype_term(\"phase\","))
  assert_true(
    cm.contains("fn lift_pair_rec(doc~ : String = \"\", loc~ : SourceLoc)"),
  )
  assert_true(cm.contains("let rth = thm(\"pair_rec_recursion\")"))
  assert_true(cm.contains("prim_term(\"pair_fst\", rth, eqn, doc~, loc~)"))
  assert_true(
    cm.contains("fn lift_main_fn(doc~ : String = \"\", loc~ : SourceLoc)"),
  )
  assert_true(cm.contains("def_term(\"main_fn\", eq, doc~, loc~)"))
}

///|
test "sibling #hol.spec is not a root unless supplied, but its rename applies when depended upon" {
  let primary =
    #|#hol.spec
    #|fn top(x : Int32) -> Int32 { sib_helper(x) }
  let sibling =
    #|#hol.spec(name="custom_helper")
    #|fn sib_helper(x : Int32) -> Int32 { x + 2 }
    #|
    #|#hol.spec
    #|fn sib_unrelated(x : Int32) -> Int32 { x + 3 }
  let m = lift_inputs([("a.mbt", primary)], "l_", SpecRoots, Map([]), sibling_inputs=[
    ("b.mbt", sibling),
  ]) catch {
    LiftError(msg) => fail(msg)
  }
  let code = emit_moonbit(m, false) catch { LiftError(msg) => fail(msg) }
  assert_true(code.contains("defs[\"custom_helper\"]"))
  assert_true(code.contains("defs[\"l_top\"]"))
  assert_true(!code.contains("sib_unrelated"))
}

///|
test "attribute validation rejects zero roots, malformed #hol.*, misplaced attrs, and CLI conflicts" {
  fn expect_err(
    src : String,
    selection : SelectionMode,
    renames : Map[String, String],
    siblings : Array[(String, String)],
    needle : String,
  ) -> Unit raise {
    let err = try {
      let m = lift_inputs(
        [("t.mbt", src)],
        "l_",
        selection,
        renames,
        sibling_inputs=siblings,
      )
      ignore(emit_moonbit(m, false))
      None
    } catch {
      LiftError(msg) => Some(msg)
    }
    match err {
      Some(msg) =>
        if !msg.contains(needle) {
          fail("expected `\{needle}`, got: \{msg}")
        }
      None => fail("expected LiftError containing `\{needle}`, but succeeded")
    }
  }
  // Zero `#hol.spec` roots in default mode fails loudly
  expect_err(
    "fn f(x : Int32) -> Int32 { x }",
    SpecRoots,
    Map([]),
    [],
    "no declarations marked with `#hol.spec`",
  )
  // Unparseable `#hol.*` attribute fails loudly (serde raw-prefix fallback)
  expect_err(
    "#hol.spec(123)\nfn f(x : Int32) -> Int32 { x }",
    All,
    Map([]),
    [],
    "cannot parse attribute",
  )
  // Unknown `#hol.*` attribute
  expect_err(
    "#hol.bogus\nfn f(x : Int32) -> Int32 { x }",
    All,
    Map([]),
    [],
    "unknown attribute `#hol.bogus`",
  )
  // `#hol.spec(ctor=...)` on non-struct
  expect_err(
    "#hol.spec(ctor=\"Mk\")\nenum E { A }",
    SpecRoots,
    Map([]),
    [],
    "only valid on struct",
  )
  // Duplicate `#hol.spec`
  expect_err(
    "#hol.spec\n#hol.spec\nfn f(x : Int32) -> Int32 { x }",
    SpecRoots,
    Map([]),
    [],
    "duplicate `#hol.spec`",
  )
  // `#hol.rename` on top-level decl
  expect_err(
    "#hol.rename(\"g\")\nfn f(x : Int32) -> Int32 { x }",
    All,
    Map([]),
    [],
    "`#hol.rename` is only valid on enum constructors and struct fields",
  )
  // `#hol.spec` on enum constructor
  expect_err(
    "#hol.spec\nenum E { #hol.spec\n A }",
    SpecRoots,
    Map([]),
    [],
    "`#hol.spec` is not valid on `E::A`",
  )
  // `#hol.spec` on method (must be caught BEFORE filtering methods out!)
  expect_err(
    "#hol.spec\nfn Int32::foo(self : Int32) -> Int32 { self }",
    All,
    Map([]),
    [],
    "not supported on method",
  )
  // `#hol.spec` on trait impl
  expect_err(
    "#hol.spec\nstruct S { a : Int32 }\n#hol.spec\nimpl Eq for S with equal(_a, _b) { true }",
    SpecRoots,
    Map([]),
    [],
    "not supported on trait `impl`",
  )
  // Malformed `#hol.*` in unselected sibling file is caught package-wide!
  expect_err(
    "#hol.spec\nfn ok(x : Int32) -> Int32 { x }",
    SpecRoots,
    Map([]),
    [("sib.mbt", "#hol.unknown\nfn sib(x : Int32) -> Int32 { x }")],
    "unknown attribute `#hol.unknown`",
  )
  // Conflict between `#hol.spec(name=...)` and CLI `--rename`
  expect_err(
    "#hol.spec(name=\"attr_f\")\nfn f(x : Int32) -> Int32 { x }",
    SpecRoots,
    Map([("f", "cli_f")]),
    [],
    "conflicting rename",
  )
  // Conflict between `#hol.rename` on ctor and unqualified CLI `--rename`
  expect_err(
    "#hol.spec\nenum E { #hol.rename(\"AttrA\")\n A }",
    SpecRoots,
    Map([("A", "CliA")]),
    [],
    "conflicting rename",
  )
  // Invalid HOL name in attribute
  expect_err(
    "#hol.spec(name=\"bad name\")\nfn f(x : Int32) -> Int32 { x }",
    SpecRoots,
    Map([]),
    [],
    "invalid HOL name",
  )
  // HOL prime name allowed in standalone mode, rejected as MoonBit fn ident in certimoon mode!
  let prime_m = lift_inputs(
    [("p.mbt", "#hol.spec(name=\"f'\")\nfn f(x : Int32) -> Int32 { x }")],
    "",
    SpecRoots,
    Map([]),
  ) catch {
    LiftError(msg) => fail(msg)
  }
  assert_true(
    (emit_moonbit(prime_m, false) catch { LiftError(msg) => fail(msg) }).contains(
      "defs[\"f'\"]",
    ),
  )
  let cm_prime_err = try {
    ignore(emit_moonbit(prime_m, true))
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(
    cm_prime_err is Some(msg) &&
    msg.contains("invalid emitted MoonBit identifier"),
  )
}

///|
test "manifest parsing includes wbtest imports only when include_wbtest is true" {
  let mpkg =
    #|import {
    #|  "moonbitlang/core/list",
    #|}
    #|import {
    #|  "moonbitlang/hol_light/hol_model",
    #|} for "wbtest"
    #|import {
    #|  "evil/pkg" @hol_model,
    #|} for "test"
  let prod = parse_and_validate_moon_pkg(mpkg, "moon.pkg") catch {
    LiftError(msg) => fail(msg)
  }
  assert_eq(prod.get("list"), Some("moonbitlang/core/list"))
  assert_eq(prod.get("hol_model"), None)

  let wb = parse_and_validate_moon_pkg(mpkg, "moon.pkg", include_wbtest=true) catch {
    LiftError(msg) => fail(msg)
  }
  assert_eq(wb.get("list"), Some("moonbitlang/core/list"))
  assert_eq(wb.get("hol_model"), Some("moonbitlang/hol_light/hol_model"))
}

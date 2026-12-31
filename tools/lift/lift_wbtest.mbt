// ===========================================================================
// Comprehensive Adversarial & Feature Self-Tests
// ===========================================================================

///|
test "catalog reports MoonBit parse errors with one-based locations and a bounded count" {
  let src =
    #|fn valid() -> Bool { true }
    #|enum bad { A }
    #|enum worse { B }
    #|enum third { C }
    #|enum fourth { D }
    #|enum fifth { E }
    #|enum last { F }
  try collect_catalog([("broken.mbt", src)], []) catch {
    LiftError(msg) => {
      assert_true(
        msg.contains(
          "broken.mbt:2:6: MoonBit parse error: Unexpected lowercase identifier bad",
        ),
      )
      assert_true(
        msg.contains(
          "broken.mbt:3:6: MoonBit parse error: Unexpected lowercase identifier worse",
        ),
      )
      assert_true(msg.contains("expected uppercase identifier"))
      assert_false(msg.contains("broken.mbt:7:"))
      assert_true(msg.has_suffix("... and 1 more"))
    }
  } noraise {
    _ => fail("expected a parse error")
  }
}

///|
test "P0-1 & P0-2: unsigned literals, negative folded literals, octal/hex/byte decoding, and shifts" {
  let src =
    #|pub const DIGIT_ZERO : Byte = b'0'
    #|pub const LETTER_A : Byte = b'a'
    #|pub const NEG_ONE : Int32 = -1
    #|pub const NEG_HEX : Int32 = -0x2a
    #|pub const OCT_VAL : Int32 = 0o10
    #|pub fn ucmp() -> Bool {
    #|  0xFFFF_FFFFU < 1U
    #|}
    #|pub fn uinc(x : UInt) -> UInt {
    #|  x + 1U
    #|}
    #|pub fn ushr64(x : UInt64, s : Int32) -> UInt64 {
    #|  x >> s
    #|}
    #|pub fn nothing() -> Int32? {
    #|  None
    #|}
  let m = lift_inputs([("p0.mbt", src)], "l_", All, Map([])) catch {
    LiftError(msg) => fail(msg)
  }
  let code = emit_moonbit(m, false) catch { LiftError(msg) => fail(msg) }
  // Byte literals decoded to ASCII decimal, not character text
  assert_true(code.contains("lift_word_lit(8, \"48\")"))
  assert_true(code.contains("lift_word_lit(8, \"97\")"))
  // Negative folded Int32 literals normalized to unsigned 2^32 complement
  assert_true(code.contains("lift_word_lit(32, \"4294967295\")"))
  assert_true(code.contains("lift_word_lit(32, \"4294967254\")"))
  // Octal 0o10 == 8
  assert_true(code.contains("lift_word_lit(32, \"8\")"))
  // Unsigned comparison MUST use word_ult, NEVER word_ilt!
  assert_true(code.contains("word_ult"))
  assert_true(!code.contains("word_ilt"))
  // 64-bit unsigned shift widens Int32 shift count via word_zx + word_jushr
  assert_true(code.contains("word_zx"))
  assert_true(code.contains("word_jushr"))
  // Nullary polymorphic constructor `None` carries exact Option[Word[32]] type
  assert_true(code.contains("mk_mconst(\"NONE\", @kernel.mk_type(\"option\""))
}

///|
test "P0-3 & P1-1: lexical scope shadowing, higher-order apply, scrutinee reconstruction, and Nat/List Adler" {
  let src =
    #|pub fn f(x : Int32) -> Int32 {
    #|  x + 1
    #|}
    #|pub fn apply_local(f : (Int32) -> Int32, x : Int32) -> Int32 {
    #|  f(x)
    #|}
    #|pub(all) enum E {
    #|  A
    #|  B(E)
    #|}
    #|pub fn identity_e(e : E) -> E {
    #|  match e {
    #|    A => e
    #|    B(t) => e
    #|  }
    #|}
    #|pub fn adler_chunk(xs : @list.List[Byte], a : @hol_model.Nat, b : @hol_model.Nat) -> (@hol_model.Nat, @hol_model.Nat) {
    #|  match xs {
    #|    Empty => (a, b)
    #|    More(x, tail=rest) => {
    #|      let a1 = (a + @hol_model.byte_val(x)) % @hol_model.nat(65521)
    #|      let b1 = (b + a1) % @hol_model.nat(65521)
    #|      adler_chunk(rest, a1, b1)
    #|    }
    #|  }
    #|}
  let std_imports : Map[String, Map[String, String]] = Map([
    (
      "scope.mbt",
      Map([
        ("list", "moonbitlang/core/list"),
        ("hol_model", "moonbitlang/hol_light/hol_model"),
      ]),
    ),
  ])
  let m = lift_inputs(
    [("scope.mbt", src)],
    "l_",
    All,
    Map([]),
    file_imports=std_imports,
  ) catch {
    LiftError(msg) => fail(msg)
  }
  let code = emit_moonbit(m, false) catch { LiftError(msg) => fail(msg) }
  assert_true(code.contains("@ind_types.define_type_spec("))
  assert_false(code.contains("@ind_types.define_type_raw("))
  // `apply_local` must apply local var `f`, NOT global `l_f`
  assert_true(
    code.contains(
      "@basics.list_mk_comb(@kernel.mk_var(\"f\", @basics.mk_fun_ty(lift_word_ty(32), lift_word_ty(32)))",
    ),
  )
  // `identity_e` must reconstruct `l_e_A` and `l_e_B(t)`, NOT free var `e`
  assert_true(!code.contains("@kernel.mk_var(\"e\""))
  // `adler_chunk` uses `list_RECURSION`, `MOD`, `val`, and changing accumulators
  assert_true(code.contains("@ind_types.thm(\"list_RECURSION\")"))
  assert_true(code.contains("\"MOD\""))
  assert_true(code.contains("\"val\""))
  // CertiMoon mode with `--select adler_chunk` emits a standalone `lift_l_adler_chunk` function
  let cm_m = lift_inputs(
    [("scope.mbt", src)],
    "l_",
    Named(["adler_chunk"]),
    Map([]),
    file_imports=std_imports,
  ) catch {
    LiftError(msg) => fail(msg)
  }
  let cm_code = emit_moonbit(cm_m, true, is_private=true) catch {
    LiftError(msg) => fail(msg)
  }
  assert_true(cm_code.contains("#callsite(autofill(loc))"))
  assert_true(
    cm_code.contains(
      "fn lift_l_adler_chunk(doc~ : String = \"\", loc~ : SourceLoc) -> Unit raise {",
    ),
  )
  assert_true(
    cm_code.contains("prim_term(\"l_adler_chunk\", rth, eqns, doc~, loc~)"),
  )
}

///|
test "Round-2 & Round-3 fixes: byte shifts, user list_reverse, head reservation, topo order, --select ctor deps, moon.pkg parsing" {
  // Fix #1: Byte shift promotes via word_zx to 32-bit, shifts, then truncates to 8-bit
  let b_src =
    #|pub fn byte_shr8() -> Byte { b'\xFF' >> 8 }
    #|pub fn byte_shl4(b : Byte) -> Byte { b << 4 }
  let bm = lift_inputs([("byte.mbt", b_src)], "l_", All, Map([])) catch {
    LiftError(msg) => fail(msg)
  }
  let bcode = emit_moonbit(bm, false) catch { LiftError(msg) => fail(msg) }
  assert_true(bcode.contains("word_zx"))
  assert_true(bcode.contains("word_jushr"))
  assert_true(bcode.contains("word_jshl"))
  assert_true(bcode.contains("lift_word_ty(32)"))

  // Fix #3: Unqualified user `fn list_reverse` is NOT overridden with HOL `REVERSE`, and `--select f` pulls it in!
  let lr_src =
    #|pub fn list_reverse(xs : @list.List[Int32]) -> @list.List[Int32] { xs }
    #|pub fn f(xs : @list.List[Int32]) -> @list.List[Int32] { list_reverse(xs) }
  let lr_imp : Map[String, Map[String, String]] = Map([
    ("lr.mbt", Map([("list", "moonbitlang/core/list")])),
  ])
  let lrm = lift_inputs(
    [("lr.mbt", lr_src)],
    "l_",
    Named(["f"]),
    Map([]),
    file_imports=lr_imp,
  ) catch {
    LiftError(msg) => fail(msg)
  }
  let lrcode = emit_moonbit(lrm, false) catch { LiftError(msg) => fail(msg) }
  assert_true(!lrcode.contains("\"REVERSE\""))
  assert_true(lrcode.contains("\"l_list_reverse\""))
  assert_true(lrcode.contains("\"l_f\""))

  // Fix #5: Local binder with the same name as HOL recursive head `l_f` is renamed, never capturing `fvar`!
  let cap_src =
    #|pub(all) enum E { A; B(E) }
    #|pub fn f(e : E) -> Int32 {
    #|  match e {
    #|    A => 0
    #|    B(t) => {
    #|      let l_f = (x : E) => 7
    #|      f(t) + l_f(t)
    #|    }
    #|  }
    #|}
  let capm = lift_inputs([("cap.mbt", cap_src)], "l_", All, Map([])) catch {
    LiftError(msg) => fail(msg)
  }
  let capcode = emit_moonbit(capm, false) catch { LiftError(msg) => fail(msg) }
  assert_true(capcode.contains("let fvar = @kernel.mk_var(\"l_f\""))
  assert_true(capcode.contains("@kernel.mk_var(\"l_f_1\""))

  // Fix #8: Unified topological order across functions and constants (`inc` emitted BEFORE `answer`)!
  let ord_src =
    #|pub fn inc(x : Int32) -> Int32 { x + 1 }
    #|pub let answer : Int32 = inc(1)
  let ordm = lift_inputs([("ord.mbt", ord_src)], "l_", All, Map([])) catch {
    LiftError(msg) => fail(msg)
  }
  let ordcode = emit_moonbit(ordm, false) catch { LiftError(msg) => fail(msg) }
  let inc_pos = ordcode.find("defs[\"l_inc\"]")
  let ans_pos = ordcode.find("defs[\"l_answer\"]")
  assert_true(inc_pos is Some(i) && ans_pos is Some(a) && i < a)

  // R3 P1-4: `--select f` pulls in enum E when referenced via `E::A == E::B` or `A == B`!
  let sel_src =
    #|#derive(Eq)
    #|pub(all) enum E { A; B }
    #|pub fn f() -> Bool { E::A == E::B }
    #|pub fn g() -> Bool { A == B }
  let selm1 = lift_inputs([("sel.mbt", sel_src)], "l_", Named(["f"]), Map([])) catch {
    LiftError(msg) => fail(msg)
  }
  assert_true(
    (emit_moonbit(selm1, false) catch { LiftError(msg) => fail(msg) }).contains(
      "l_e_A",
    ),
  )
  let selm2 = lift_inputs([("sel.mbt", sel_src)], "l_", Named(["g"]), Map([])) catch {
    LiftError(msg) => fail(msg)
  }
  assert_true(
    (emit_moonbit(selm2, false) catch { LiftError(msg) => fail(msg) }).contains(
      "l_e_A",
    ),
  )

  // R3 & R6 P0-3: Official `moon_config` parser handles normal imports, skips `for "test"`,
  // and rejects whitespace-padded `targets  :` AND `#cfg(target="...")` conditional imports!
  let mpkg =
    #|import {
    #|  "moonbitlang/core/list",
    #|  "moonbitlang/hol_light/hol_model" @hol_model,
    #|}
    #|import {
    #|  "evil/pkg" @hol_model,
    #|} for "test"
  let parsed = parse_and_validate_moon_pkg(mpkg, "moon.pkg") catch {
    LiftError(msg) => fail(msg)
  }
  assert_eq(parsed.get("list"), Some("moonbitlang/core/list"))
  assert_eq(parsed.get("hol_model"), Some("moonbitlang/hol_light/hol_model"))

  // R4 P1-4 & R5 P1-3: Expected `Option` succeeds under `--select f` even with multiple/generic enums defining `Some`/`None`!
  let opt_shadow_src =
    #|pub(all) enum E1 { Some(Int32); None }
    #|pub(all) enum E2 { Some(Int32); None }
    #|pub(all) enum Gen[T] { Some(T); None }
    #|pub fn opt_some() -> Int32? { Some(1) }
    #|pub fn opt_none() -> Int32? { None }
  let osm = lift_inputs(
    [("os.mbt", opt_shadow_src)],
    "l_",
    Named(["opt_some", "opt_none"]),
    Map([]),
  ) catch {
    LiftError(msg) => fail(msg)
  }
  let oscode = emit_moonbit(osm, false) catch { LiftError(msg) => fail(msg) }
  assert_true(oscode.contains("\"SOME\""))
  assert_true(oscode.contains("\"NONE\""))
  assert_true(!oscode.contains("l_e1"))
  assert_true(!oscode.contains("l_gen"))
  assert_true(is_target_specific_mbt("foo.wasm.mbt"))
  assert_true(!is_target_specific_mbt("foo.mbt"))
  let spaced_targets_err = try {
    ignore(
      parse_and_validate_moon_pkg(
        "options(targets  : { \"extra.mbt\": [\"native\"] })", "moon.pkg",
      ),
    )
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(
    spaced_targets_err is Some(msg) && msg.contains("target-conditional"),
  )
  let cfg_imp_err = try {
    ignore(
      parse_and_validate_moon_pkg(
        "// 🚀\n#cfg(target=\"wasm\")\nimport { \"evil/pkg\" @hol_model }", "moon.pkg",
      ),
    )
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(cfg_imp_err is Some(msg) && msg.contains("conditional"))
  let quoted_targets_err = try {
    ignore(
      parse_and_validate_moon_pkg(
        "// 🚀\noptions(\"targets\": { \"extra.mbt\": [\"native\"] })", "moon.pkg",
      ),
    )
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(
    quoted_targets_err is Some(msg) && msg.contains("target-conditional"),
  )
}

///|
test "separate clauses reuse pattern names without capturing parameters" {
  let src =
    #|pub(all) enum Choice { Left(Bool, Bool); Right(Bool, Bool) }
    #|pub fn choose(x : Choice, flag : Bool) -> Bool {
    #|  match x {
    #|    Left(id, flag) => id && flag
    #|    Right(id, flag) => id || flag
    #|  }
    #|}
  let m = lift_inputs([("scope.mbt", src)], "", All, Map([])) catch {
    LiftError(msg) => fail(msg)
  }
  guard m.values[0] is FnDecl({ body: MatchOnParam(_, _, arms), .. }) else {
    fail("expected constructor clauses")
  }
  for arm in arms {
    assert_eq(arm.binders[0].1, "id")
    assert_eq(arm.binders[1].1, "flag_1")
  }
  assert_true(arms[0].binders[0].0 != arms[1].binders[0].0)
}

///|
test "public core/list construction preserves literal order and selected dependencies" {
  let src =
    #|pub fn head() -> Bool { true }
    #|pub fn bits(x : Bool) -> @list.List[Bool] {
    #|  @list.cons(x, @list.List([head(),false]))
    #|}
    #|pub fn empty() -> @list.List[Bool] { @list.List([]) }
  let m = lift_inputs(
    [("bits.mbt", src)],
    "",
    Named(["bits", "empty"]),
    Map([]),
    file_imports=Map([("bits.mbt", Map([("list", "moonbitlang/core/list")]))]),
  ) catch {
    LiftError(msg) => fail(msg)
  }
  assert_eq(m.values.length(), 3)
  guard m.values[1]
    is FnDecl(
      {
        body: Direct(
          CtorApp(
            "CONS",
            [
              Var(_, "x", Bool),
              CtorApp(
                "CONS",
                [
                  Apply(ConstRef("head", _), [], _),
                  CtorApp(
                    "CONS",
                    [BoolLit(false), CtorApp("NIL", [], List(Bool))],
                    _,
                  ),
                ],
                _,
              ),
            ],
            _,
          ),
        ),
        ..
      },
    ) else {
    fail("unexpected list expression")
  }
  assert_true(
    m.values[2] is FnDecl({ body: Direct(CtorApp("NIL", [], List(Bool))), .. }),
  )
}

///|
test "adversarial rejections: all P0/P1 hazards fail loudly" {
  let std_imp : Map[String, Map[String, String]] = Map([
    (
      "bad.mbt",
      Map([
        ("list", "moonbitlang/core/list"),
        ("hol_model", "moonbitlang/hol_light/hol_model"),
      ]),
    ),
  ])
  fn expect_err_with_imps(
    src : String,
    needle : String,
    fi : Map[String, Map[String, String]],
  ) -> Unit raise {
    let err = try {
      ignore(
        lift_inputs([("bad.mbt", src)], "l_", All, Map([]), file_imports=fi),
      )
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
  fn expect_err(src : String, needle : String) -> Unit raise {
    expect_err_with_imps(src, needle, std_imp)
  }
  expect_err("fn f() -> @list.List[Bool] { @list.List([1]) }", "type mismatch")
  expect_err(
    "fn f() -> @list.List[Bool] { @list.cons(true, false) }", "type mismatch",
  )
  expect_err(
    "fn f() -> @list.List[Bool] { @list.List([true, ..[]]) }", "array literal",
  )
  expect_err(
    "fn f() -> @list.List[Bool] { @list.cons(true) }", "head and a tail",
  )
  expect_err_with_imps(
    "fn f() -> Bool { @list.cons(true, false) }",
    "moonbitlang/core/list",
    Map([("bad.mbt", Map([("list", "other/list")]))]),
  )
  // R6 P0-1: `#alias(List)` and `#alias(BigInt)` on user enums are rejected instead of falling back to built-ins!
  expect_err(
    "#alias(List)\npub(all) enum E { More(Int32, E); Empty }\npub impl Eq for E with fn equal(_x, _y) { true }\npub fn f() -> Bool { List::More(1, List::Empty) == List::More(2, List::Empty) }",
    "`#alias`",
  )
  expect_err(
    "#alias(BigInt)\npub(all) enum E { A; B }\npub fn f(x : BigInt, y : BigInt) -> Bool { x == y }",
    "shadowed by",
  )
  // R6 P0-2: `using @other { type List }` with `List::More(...)` is rejected instead of falling back to built-in `CONS`!
  expect_err(
    "using @other { type List }\npub fn f() -> Bool { List::More(1, List::Empty) == List::More(2, List::Empty) }",
    "shadowed by",
  )
  // R5 P0-1: Local `enum List` with explicit `List::More` / `List::Empty` wins over built-in List and enforces `#derive(Eq)`!
  expect_err(
    "pub(all) enum List { More(Int32, List); Empty }\npub impl Eq for List with fn equal(_x, _y) { true }\npub fn f() -> Bool { List::More(1, List::Empty) == List::More(2, List::Empty) }",
    "#derive(Eq)",
  )
  // R4 P0-1: `--select f` collects type deps from let-pattern constraints (`type BigInt = Int`)!
  let sel_alias_err = try {
    ignore(
      lift_inputs(
        [
          (
            "alias.mbt", "type BigInt = Int32\npub fn f() -> Bool { let x : BigInt = 2147483647; x + 1 < 0 }",
          ),
        ],
        "l_",
        Named(["f"]),
        Map([]),
      ),
    )
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(sel_alias_err is Some(msg) && msg.contains("only `enum`"))
  // R4 P0-2: `using` aliasing a builtin type (`using @hol_model { type Nat as BigInt }`) is rejected!
  expect_err(
    "using @hol_model { type Nat as BigInt }\npub fn f(x : BigInt, y : BigInt) -> BigInt { x - y }",
    "`using`",
  )
  // R4 P0-3: Sibling file defining `enum E { Some(Int32); None }` prevents `Some(1) == Some(2)` from silently using built-in `Option`!
  let sib_err = try {
    ignore(
      lift_inputs(
        [("a.mbt", "pub fn f() -> Bool { Some(1) == Some(2) }")],
        "l_",
        All,
        Map([]),
        sibling_inputs=[
          (
            "b.mbt", "enum E { Some(Int32); None }\nimpl Eq for E with equal(_a, _b) { true }",
          ),
        ],
      ),
    )
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(sib_err is Some(msg) && msg.contains("owned by package enum"))
  // R3 P0-1: User enum with `Some`/`None` shadows built-in Option and enforces `#derive(Eq)`!
  expect_err(
    "enum E { Some(Int32); None }\nfn f() -> Bool { Some(1) == Some(2) }", "#derive(Eq)",
  )
  // R3 P0-2: User `enum BigInt` shadows built-in BigInt and enforces `#derive(Eq)`!
  expect_err(
    "enum BigInt { A; B }\nfn f(x : BigInt, y : BigInt) -> Bool { x == y }", "#derive(Eq)",
  )
  // R3 P1-3: Forged `@hol_model` alias pointing to another package is rejected!
  let evil_imp : Map[String, Map[String, String]] = Map([
    (
      "bad.mbt",
      Map([
        ("list", "moonbitlang/core/list"),
        ("hol_model", "evil/fake/hol_model"),
      ]),
    ),
  ])
  expect_err_with_imps(
    "fn f(xs : @list.List[Int32]) -> @list.List[Int32] { @hol_model.list_reverse(xs) }",
    "must resolve to", evil_imp,
  )
  // R3 P1-6: Bare integer literal in `@hol_model.Nat` context rejected!
  expect_err(
    "fn f() -> @hol_model.Nat { 999999999999999999999 }", "bare integer literal",
  )
  // P0-2: out-of-range Int32 literal
  expect_err("const BIG : Int32 = 3000000000", "out of range")
  // Fix #2: `@hol_model.nat(...)` rejects non-literal arithmetic expressions!
  expect_err(
    "fn f() -> @hol_model.Nat { @hol_model.nat(1 - 2 + 1) }", "only accepts a non-negative",
  )
  // Fix #4: qualified constant `@other.C` rejected instead of silently resolving to local `C`!
  expect_err(
    "const C : Int32 = 4\nfn f() -> Int32 { @other.C }", "unsupported qualified",
  )
  // Fix #6: struct without `#derive(Eq)` rejected for `==` (even without visible custom impl)
  expect_err(
    "struct S { a : Int32; b : Int32 }\nfn eq_s(x : S, y : S) -> Bool { x == y }",
    "#derive(Eq)",
  )
  // Fix #6: qualified `impl @builtin.Eq for S` rejected even when `#derive(Eq)` is present
  expect_err(
    "#derive(Eq)\nstruct S { a : Int32 }\nimpl @builtin.Eq for S with equal(self, other) { true }\nfn eq_s(x : S, y : S) -> Bool { x == y }",
    "#derive(Eq)",
  )
  // Fix #9: indirect recursion via `let again = f; again(x)` rejected!
  expect_err(
    "fn f(x : Int32) -> Int32 { let again = f; again(x) }", "indirect or first-class",
  )
  // P0-5: labeled constructor field rejected
  expect_err(
    "enum E { C(x~ : Int32, y~ : Int32) }", "labeled constructor field",
  )
  // P0-6: non-decreasing arg at designated index even when another arg has subterm
  expect_err(
    "enum E { A; B(E) }\nfn f(x : E, y : E) -> Bool { match x { A => true; B(t) => f(B(t), t) } }",
    "non-structural",
  )
  // P0-6: shadowed pattern binder cannot fool decrease check
  expect_err(
    "enum E { A; B(E) }\nfn f(x : E) -> Bool { match x { A => true; B(t) => { let t = B(t); f(t) } } }",
    "non-structural",
  )
  // P1-2: invalid type annotation Int vs UInt rejected
  expect_err("fn f(x : Int32) -> UInt { (x : UInt) }", "type mismatch")
  // P1-3: user-defined generic function rejected in v1
  expect_err("fn[T] id(x : T) -> T { x }", "generic user function")
  // P1-4: mutual recursion rejected cleanly
  expect_err(
    "fn even(x : Int32) -> Bool { odd(x) }\nfn odd(x : Int32) -> Bool { even(x) }",
    "cyclic/mutual",
  )
  // P1-4: HOL name collision rejected
  expect_err(
    "fn fooBar(x : Int32) -> Int32 { x }\nfn foo_bar(x : Int32) -> Int32 { x }",
    "collision",
  )
  // Partial division, mut, loops, raise, non-exhaustive match
  expect_err("fn f(x : Int32, y : Int32) -> Int32 { x / y }", "partial")
  expect_err("fn f(x : Int32) -> Int32 { let mut y = x; y }", "mutable")
  expect_err("fn f(x : Int32) -> Int32 { while x > 0 { () }; x }", "loop")
  expect_err("fn f(x : Int32) -> Int32 raise { x }", "fallible")
  expect_err(
    "enum E { A; B }\nfn f(e : E) -> Int32 { match e { A => 1 } }", "non-exhaustive",
  )
}

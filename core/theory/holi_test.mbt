///|
test "holi round-trip: types, terms, numerals, shadowing, polymorphism, and state" {
  // Set up minimal HOL logic + numeral + pair constants inside kernel
  let bool_ty = @kernel.bool_ty
  let aty = @kernel.aty
  let bty = @kernel.mk_vartype("B")
  let fun_ty = (a, b) => @kernel.mk_type("fun", @list.List([a, b]))
  @kernel.new_type("num", 0L)
  @kernel.new_type("prod", 2L)
  @kernel.new_type("list", 1L)
  @kernel.new_type("1", 0L)
  let num_ty = @kernel.mk_type("num", @list.List([]))
  let list_a = @kernel.mk_type("list", @list.List([aty]))
  let prod_ab = @kernel.mk_type("prod", @list.List([aty, bty]))
  @kernel.new_constant("forall", fun_ty(fun_ty(aty, bool_ty), bool_ty))
  @kernel.new_constant("?", fun_ty(fun_ty(aty, bool_ty), bool_ty))
  @kernel.new_constant("/\\", fun_ty(bool_ty, fun_ty(bool_ty, bool_ty)))
  @kernel.new_constant("\\/", fun_ty(bool_ty, fun_ty(bool_ty, bool_ty)))
  @kernel.new_constant("==>", fun_ty(bool_ty, fun_ty(bool_ty, bool_ty)))
  @kernel.new_constant("~", fun_ty(bool_ty, bool_ty))
  @kernel.new_constant(",", fun_ty(aty, fun_ty(bty, prod_ab)))
  @kernel.new_constant("NUMERAL", fun_ty(num_ty, num_ty))
  @kernel.new_constant("BIT0", fun_ty(num_ty, num_ty))
  @kernel.new_constant("BIT1", fun_ty(num_ty, num_ty))
  @kernel.new_constant("_0", num_ty)
  @kernel.new_constant("+", fun_ty(num_ty, fun_ty(num_ty, num_ty)))
  @kernel.new_constant("*", fun_ty(num_ty, fun_ty(num_ty, num_ty)))
  @kernel.new_constant("<", fun_ty(num_ty, fun_ty(num_ty, bool_ty)))
  @kernel.new_constant("NIL", list_a)
  @kernel.new_constant("I", fun_ty(aty, aty))
  @kernel.new_constant("<=_c", fun_ty(num_ty, fun_ty(num_ty, bool_ty)))

  // Build a synthetic theory on top of the base constants
  let s1 = @theory.store("Test/holi_src")
  s1.mark_proof_start()
  @kernel.new_type("unit'", 0L)
  let unit_p = @kernel.mk_type("unit'", @list.List([]))
  @kernel.new_constant("def", num_ty)

  let mk_eq = (a, b) => {
    let eq = @kernel.mk_const("=", @list.List([(@kernel.type_of(a), aty)]))
    @kernel.mk_comb(@kernel.mk_comb(eq, a), b)
  }
  let mk_num = (n : Int32) => {
    let c_num = @kernel.mk_const("NUMERAL", @list.List([]))
    let c_b0 = @kernel.mk_const("BIT0", @list.List([]))
    let c_b1 = @kernel.mk_const("BIT1", @list.List([]))
    let zero = @kernel.mk_const("_0", @list.List([]))
    let bits : Array[Int32] = []
    for x = n; x > 0; x = x >> 1 {
      bits.push(x & 1)
    }
    for i in (bits.length() - 1)>=..0; acc = zero {
      continue @kernel.mk_comb(if bits[i] == 1 { c_b1 } else { c_b0 }, acc)
    } nobreak {
      @kernel.mk_comb(c_num, acc)
    }
  }

  // 1. Numeral + arithmetic + quantifier + invented tyvar '?99999
  let tv99 = @kernel.mk_vartype("?99999")
  let f_var = @kernel.mk_var("f", fun_ty(tv99, tv99))
  let x_var = @kernel.mk_var("x", tv99)
  let i_inst = @kernel.mk_const("I", @list.List([(fun_ty(tv99, tv99), aty)]))
  // `I f x = f x` exercises polymorphic `I` applied to 2 args
  let th_poly = @kernel.refl(
    @kernel.mk_comb(@kernel.mk_comb(i_inst, f_var), x_var),
  )
  s1.set("POLY_I", th_poly)

  // 2. Canonical numerals (0, 42) vs non-canonical NUMERAL (BIT0 _0)
  let non_canon = @kernel.mk_comb(
    @kernel.mk_const("NUMERAL", @list.List([])),
    @kernel.mk_comb(
      @kernel.mk_const("BIT0", @list.List([])),
      @kernel.mk_const("_0", @list.List([])),
    ),
  )
  let th_non_canon = @kernel.refl(non_canon)
  s1.set("NON_CANON", th_non_canon)

  let th_num42 = @kernel.refl(mk_num(42))
  s1.set("NUM42", th_num42)

  // 3. Shadowing: binder `def : num` shadows constant `def`, and binder `x : bool`
  //    shadows free `x : num` of different type!
  let def_c = @kernel.mk_const("def", @list.List([]))
  let def_v = @kernel.mk_var("def", num_ty)
  let x_bool = @kernel.mk_var("x", bool_ty)
  let x_num = @kernel.mk_var("x", num_ty)
  let shadow_tm = @kernel.mk_abs(
    def_v,
    @kernel.mk_abs(
      x_bool,
      mk_eq(
        def_c,
        @kernel.mk_comb(
          @kernel.mk_comb(@kernel.mk_const("+", @list.List([])), def_v),
          x_num,
        ),
      ),
    ),
  )
  let th_shadow = @kernel.refl(shadow_tm)
  s1.set("SHADOW", th_shadow)

  // 4. Nullary polymorphic constant `NIL[unit']`, symbolic `<=_c`, and nested pairs
  let nil_u = @kernel.mk_const("NIL", @list.List([(unit_p, aty)]))
  let th_nil = @kernel.refl(nil_u)
  s1.set("NIL_UNIT", th_nil)

  let mk_pair = (a, b) => {
    let pc = @kernel.mk_const(
      ",",
      @list.List([(@kernel.type_of(a), aty), (@kernel.type_of(b), bty)]),
    )
    @kernel.mk_comb(@kernel.mk_comb(pc, a), b)
  }
  let nested_pair = mk_pair(mk_pair(mk_num(1), mk_num(2)), mk_num(3))
  let th_pair = @kernel.refl(nested_pair)
  s1.set("NESTED_PAIR", th_pair)

  // 5. Theorem with hypotheses + GEN%PVAR%777
  let p_var = @kernel.mk_var("p", bool_ty)
  let pv777 = @kernel.mk_var("GEN%PVAR%777", num_ty)
  let pv_abs = @kernel.mk_abs(pv777, mk_eq(pv777, mk_num(0)))
  let th_hyp = @kernel.assume_rule(
    @kernel.mk_comb(
      @kernel.mk_comb(@kernel.mk_const("/\\", @list.List([])), p_var),
      @kernel.mk_comb(
        @kernel.mk_const("forall", @list.List([(num_ty, aty)])),
        pv_abs,
      ),
    ),
  )
  s1.set("WITH_HYP", th_hyp)

  // 6. Theorem list (mix of named ref and inline theorem) + derived state
  let inline_th = @kernel.refl(mk_num(0))
  s1.set_list("MY_LIST", @list.List([th_num42, inline_th]))
  @theory.the_definitions.val = @theory.the_definitions.val.prepend(th_num42)
  @theory.distinctness_store.val = @theory.distinctness_store.val.prepend(
    ("unit'", th_nil),
  )

  let exported = s1.export_interface()
  // Verify readable formatting details
  assert_true(exported.contains("42"))
  assert_true(exported.contains("NUMERAL (BIT0 _0)"))
  assert_true(exported.contains("NIL[unit']"))
  assert_true(exported.contains("((1, 2), 3)"))
  assert_true(exported.contains("'?1"))
  assert_true(!exported.contains("'?99999"))
  assert_true(exported.contains("GEN%PVAR%1"))
  assert_true(!exported.contains("GEN%PVAR%777"))
  assert_true(exported.contains("state pair_def NUM42"))
  assert_true(exported.contains("state distinct \"unit'\" NIL_UNIT"))

  // Now test importing a fresh theory with new declarations + all theorem forms
  let import_src =
    #|theory "Test/holi_dst"
    #|
    #|type fresh_ty/1
    #|
    #|const fresh_c : fresh_ty(num) -> bool
    #|
    #|def fresh_c = (λ x : fresh_ty(num), x = x)
    #|
    #|thm T_NUM = |- 123456789012345678901234567890 = 123456789012345678901234567890
    #|thm T_ARITH = |- ∀ n m : num, n + m * 2 < m * 2 + n <=> n < n
    #|thm T_SHADOW = [x : num] |- (λ `def` : num, λ x : bool, #`def` = `def` + var(x : num)) = (λ `def` : num, λ x : bool, #`def` = `def` + var(x : num))
    #|thm T_NIL = |- NIL[fresh_ty(`1`)] = NIL[fresh_ty(`1`)]
    #|thm T_SYM = |- `<=_c` 0 1 <=> `<=_c` 0 1
    #|thm T_PAIR = |- ((1, 2), 3) = ((1, 2), 3)
    #|thm T_HYP = [p : bool] p, ∀ `GEN%PVAR%1` : num, `GEN%PVAR%1` = 0 |- p ∧ (∀ `GEN%PVAR%2` : num, `GEN%PVAR%2` = 0)
    #|
    #|thm_list L = [T_NUM, (|- 0 = 0)]
    #|
    #|state pair_def T_NUM
    #|state distinct "fresh_ty" T_NIL
  let s2 = @theory.store("Test/holi_dst")
  s2.mark_proof_start()
  @theory.register_interface("Test/holi_dst", import_src)
  @theory.fast_load.val = false
  assert_false(s2.try_fast_load(() => ()))
  @theory.fast_load.val = true
  let hit = s2.try_fast_load(() => ())
  assert_eq(hit, true)
  assert_true(@kernel.trusted_theories().any(n => n == "Test/holi_dst"))
  assert_eq(s2.get_list("L").length(), 2)
  assert_eq(@kernel.hyp(s2.get("T_HYP")).length(), 2)

  // Re-exporting the imported theory must match byte for byte!
  let s2_reexported = s2.export_interface()
  assert_eq(s2_reexported, import_src)

  // Malformed interface must fail atomically without mutating kernel state
  let types_before = @kernel.types().length()
  let consts_before = @kernel.constants().length()
  let trusted_before = @kernel.trusted_theories().length()
  let bad_src =
    #|theory "Test/holi_bad"
    #|
    #|type bad_ty/0
    #|const bad_c : bad_ty
    #|thm BAD = |- bad_c
  let s3 = @theory.store("Test/holi_bad")
  @theory.register_interface("Test/holi_bad", bad_src)
  let failed = try {
    ignore(s3.try_fast_load(() => ()))
    false
  } catch {
    _ => true
  }
  assert_eq(failed, true)
  assert_eq(@kernel.types().length(), types_before)
  assert_eq(@kernel.constants().length(), consts_before)
  assert_eq(@kernel.trusted_theories().length(), trusted_before)

  // Benign redefinition (same type/const/def up to type-variable renaming)
  let defs_before = @kernel.definitions().length()
  let benign_a =
    #|theory "Test/holi_benign_a"
    #|
    #|const dup_id : 'A -> 'A
    #|
    #|def dup_id['A] = (λ x : 'A, x)
    #|
    #|thm DUP_A = |- ∀ x : 'A, dup_id x = x
  let benign_b =
    #|theory "Test/holi_benign_b"
    #|
    #|const dup_id : '?1 -> '?1
    #|
    #|def dup_id['?1] = (λ y : '?1, y)
    #|
    #|thm DUP_B = |- ∀ y : '?1, dup_id y = y
  let sa = @theory.store("Test/holi_benign_a")
  @theory.register_interface("Test/holi_benign_a", benign_a)
  assert_eq(sa.try_fast_load(() => ()), true)
  assert_eq(@kernel.definitions().length(), defs_before + 1)

  let sb = @theory.store("Test/holi_benign_b")
  @theory.register_interface("Test/holi_benign_b", benign_b)
  assert_eq(sb.try_fast_load(() => ()), true)
  // Benign redefinition reuses the existing definition without duplicating it.
  assert_eq(@kernel.definitions().length(), defs_before + 1)

  // Conflicting redefinition of an already-declared constant must fail atomically
  let conflict_src =
    #|theory "Test/holi_conflict"
    #|
    #|const dup_id : '?1 -> '?1
    #|
    #|def dup_id['?1] = (λ y : '?1, dup_id y)
  let sc = @theory.store("Test/holi_conflict")
  @theory.register_interface("Test/holi_conflict", conflict_src)
  let conflict_failed = try {
    ignore(sc.try_fast_load(() => ()))
    false
  } catch {
    _ => true
  }
  assert_eq(conflict_failed, true)
  assert_eq(@kernel.definitions().length(), defs_before + 1)

  // Shadowed same-name binders at different types: alpha-equivalent must match,
  // while distinct-binder definitions must be rejected.
  let shadow_a =
    #|theory "Test/holi_shadow_a"
    #|
    #|const shadow_k : 'A -> 'B -> 'A
    #|const shadow_pick : 'A -> 'A -> 'B -> 'A
    #|
    #|def shadow_k['A, 'B] = (λ x : 'A, λ x : 'B, var(x : 'A))
    #|def shadow_pick['A, 'B] = (λ x : 'A, λ z : 'A, λ x : 'B, var(x : 'A))
  let shadow_b =
    #|theory "Test/holi_shadow_b"
    #|
    #|const shadow_k : '?1 -> '?2 -> '?1
    #|
    #|def shadow_k['?1, '?2] = (λ y : '?1, λ z : '?2, y)
  let shadow_bad =
    #|theory "Test/holi_shadow_bad"
    #|
    #|const shadow_pick : '?1 -> '?1 -> '?2 -> '?1
    #|
    #|def shadow_pick['?1, '?2] = (λ y : '?1, λ x : '?1, λ x : '?2, var(x : '?1))
  let ssa = @theory.store("Test/holi_shadow_a")
  @theory.register_interface("Test/holi_shadow_a", shadow_a)
  assert_eq(ssa.try_fast_load(() => ()), true)
  assert_eq(@kernel.definitions().length(), defs_before + 3)

  let ssb = @theory.store("Test/holi_shadow_b")
  @theory.register_interface("Test/holi_shadow_b", shadow_b)
  assert_eq(ssb.try_fast_load(() => ()), true)
  assert_eq(@kernel.definitions().length(), defs_before + 3)

  let ssbad = @theory.store("Test/holi_shadow_bad")
  @theory.register_interface("Test/holi_shadow_bad", shadow_bad)
  let shadow_bad_failed = try {
    ignore(ssbad.try_fast_load(() => ()))
    false
  } catch {
    _ => true
  }
  assert_eq(shadow_bad_failed, true)
  assert_eq(@kernel.definitions().length(), defs_before + 3)
}

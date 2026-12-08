///|
test "with_trusted_import validates, rolls back on error, and prevents escape" {
  let escaped : Ref[TrustedImporter?] = Ref::{ val: None, }
  let types_before = types().length()
  let consts_before = constants().length()
  let defs_before = definitions().length()
  let axioms_before = axioms().length()

  // 1. Failing import must roll back types, constants, defs, axioms, and trusted_theories.
  let failed = try {
    with_trusted_import("bad_theory", imp => {
      new_type("_tmp_ty", 0L)
      let ty = mk_type("_tmp_ty", @list.List([]))
      new_constant("_tmp_c", ty)
      let c = mk_const("_tmp_c", @list.List([]))
      // Non-boolean conclusion must fail and roll back everything above.
      ignore(imp.mk_thm([], c))
    })
    false
  } catch {
    _ => true
  }
  @test.assert_eq(failed, true)
  @test.assert_eq(types().length(), types_before)
  @test.assert_eq(constants().length(), consts_before)
  @test.assert_eq(definitions().length(), defs_before)
  @test.assert_eq(axioms().length(), axioms_before)
  @test.assert_eq(trusted_theories().is_empty(), true)

  // 2. Successful import adds declarations, definitions, axioms, theorems, and logs theory name.
  let (th_refl, th_hyp) = with_trusted_import("good_theory", imp => {
    escaped.val = Some(imp)
    new_type("_good_ty", 0L)
    let ty = mk_type("_good_ty", @list.List([]))
    new_constant("_good_c", ty)
    let c = mk_const("_good_c", @list.List([]))
    let eq_c = mk_const("=", @list.List([(ty, aty)]))
    let eq_cc = mk_comb(mk_comb(eq_c, c), c)
    imp.add_definition(eq_cc)
    let p = mk_var("p", bool_ty)
    let th1 = imp.mk_thm([], eq_cc)
    let th2 = imp.mk_thm([p, p], p)
    (th1, th2)
  })
  @test.assert_eq(trusted_theories(), @list.singleton("good_theory"))
  @test.assert_eq(types().length(), types_before + 1)
  @test.assert_eq(constants().length(), consts_before + 1)
  @test.assert_eq(definitions().length(), defs_before + 1)
  @test.assert_eq(hyp(th_refl).is_empty(), true)
  @test.assert_eq(hyp(th_hyp).length(), 1)

  // 3. Escaped TrustedImporter cannot be used after with_trusted_import exits.
  let escape_failed = try {
    match escaped.val {
      Some(imp) => {
        let p = mk_var("p", bool_ty)
        ignore(imp.mk_thm([], p))
        false
      }
      None => false
    }
  } catch {
    _ => true
  }
  @test.assert_eq(escape_failed, true)
}

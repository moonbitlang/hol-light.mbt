///|
test "export_theory and import_theory round-trip and validation" {
  // Export a small synthetic theory delta with a new type, constant, definition,
  // and theorem, then verify round-trip decoding and error rejection.
  let mark = @kernel.mark_theory()
  @kernel.new_type("_art_ty", 0L)
  let art_ty = @kernel.mk_type("_art_ty", @list.List([]))
  let fun_art = @kernel.mk_type("fun", @list.List([art_ty, art_ty]))
  @kernel.new_constant("_art_c", art_ty)
  let c = @kernel.mk_const("_art_c", @list.List([]))
  let id_tm = @kernel.mk_abs(@kernel.mk_var("x", art_ty), @kernel.mk_var("x", art_ty))
  let eq_c = @kernel.mk_const("=", @list.List([(fun_art, @kernel.aty)]))
  let def_tm = @kernel.mk_comb(
    @kernel.mk_comb(eq_c, @kernel.mk_var("_art_id", fun_art)),
    id_tm,
  )
  let dth = @kernel.new_basic_definition(def_tm)
  let th_refl = @kernel.refl(c)
  let p = @kernel.mk_var("p", @kernel.bool_ty)
  let th_hyp = @kernel.assume_rule(p)

  let bytes = @kernel.export_theory(
    "test_art",
    mark,
    [("DTH", dth), ("REFL_C", th_refl), ("HYP_P", th_hyp)],
  )
  // Header check
  @test.assert_eq(bytes[0], b'H')
  @test.assert_eq(bytes[1], b'L')
  @test.assert_eq(bytes[2], b'T')
  @test.assert_eq(bytes[3], b'H')
  // Duplicate type declaration must fail atomically without modifying trusted_theories
  let dup_failed = try {
    ignore(@kernel.import_theory(bytes))
    false
  } catch {
    _ => true
  }
  @test.assert_eq(dup_failed, true)
  @test.assert_eq(@kernel.trusted_theories().is_empty(), true)

  // Now export a theorem-only artifact (no new decls) and import it
  let mark2 = @kernel.mark_theory()
  let bytes2 = @kernel.export_theory(
    "test_art_thms",
    mark2,
    [("REFL_C", th_refl), ("HYP_P", th_hyp)],
  )
  let imported = @kernel.import_theory(bytes2)
  @test.assert_eq(imported.get("REFL_C"), Some(th_refl))
  @test.assert_eq(imported.get("HYP_P"), Some(th_hyp))
  @test.assert_eq(@kernel.trusted_theories(), @list.singleton("test_art_thms"))

  // Corrupted magic / truncated bytes must fail cleanly
  let bad_failed = try {
    ignore(@kernel.import_theory(b"NOPE"))
    false
  } catch {
    _ => true
  }
  @test.assert_eq(bad_failed, true)
  @test.assert_eq(@kernel.trusted_theories(), @list.singleton("test_art_thms"))
}

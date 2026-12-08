// Kernel-safety and interface-verification test for Library/pocklington.

///|
test "Library/pocklington verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/pocklington")
  @pocklington.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/pocklington"),
    @pocklington.theory_interface,
  )
  // Functional checks for `prime_test`
  let tm = s => @term_syntax.parse_term(s)
  for
    pair in [
      ("97", "prime(97) == true"),
      ("65537", "prime(65537) == true"),
      ("91", "prime(91) == false"),
      ("1000003", "prime(1000003) == true"),
    ] {
    let th = @pocklington.prime_test(tm(pair.0))
    assert_true(@kernel.hyp(th).is_empty())
    assert_eq(@kernel.concl(th), tm(pair.1))
  }
}

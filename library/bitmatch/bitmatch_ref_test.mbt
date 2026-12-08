// Kernel-safety and interface-verification test for Library/bitmatch.

///|
test "Library/bitmatch verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/bitmatch")
  @bitmatch.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/bitmatch"),
    @bitmatch.theory_interface,
  )
  // Functional checks for word numerals beyond 2^31
  let tm = @term_syntax.parse_term
  let th1 = @bitmatch.bitmatch_conv(
    @bitmatch.mk_bitmatch(tm("(word : (Num) -> Word[32])(2147483648)"), [
      (
        @bitmatch.mk_bitpat([tm("(a : Word[Unit])"), tm("(b : Word[31])")]),
        tm("(b : Word[31])"),
      ),
    ]),
  )
  assert_true(@kernel.hyp(th1).is_empty())
  assert_eq(@equal.rhs(@kernel.concl(th1)), tm("(word : (Num) -> Word[31])(0)"))
  let th2 = @bitmatch.bitmatch_conv(
    @bitmatch.mk_bitmatch(tm("(word : (Num) -> Word[32])(4294967295)"), [
      (
        @bitmatch.mk_bitpat([tm("(a : Word[16])"), tm("(b : Word[16])")]),
        tm("(a : Word[16])"),
      ),
    ]),
  )
  assert_true(@kernel.hyp(th2).is_empty())
  assert_eq(
    @equal.rhs(@kernel.concl(th2)),
    tm("(word : (Num) -> Word[16])(65535)"),
  )
  check_bitmatch_terms()
}

// Checked-in human-readable theory interface for Library/word_automata.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/word_automata`.

///|
pub let theory_interface : String =
  #|theory "Library/word_automata"
  #|
  #|const word_shladd : word('N) -> bool -> word('N)
  #|
  #|def word_shladd['N] = `@` (λ word_shladd : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> word('N) -> bool -> word('N), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ x : word('N), ∀ b : bool, word_shladd _v1 x b = word_or (word_shl x 1) (word['N] (bitval b))) (119, 111, 114, 100, 95, 115, 104, 108, 97, 100, 100)
  #|
  #|thm OVERAPPROXIMATE_REACHABLE = |- ∀ init : 'S -> bool, ∀ step : 'S -> 'S -> bool, ∀ final_ invariant : 'S -> bool, (∀ s : 'S, init s ==> invariant s) ∧ (∀ s s' : 'S, invariant s ∧ step s s' ==> invariant s') ∧ (∀ s : 'S, invariant s ==> final_ s) ==> (∀ s s' : 'S, init s ∧ RTC step s s' ==> final_ s')
  #|thm word_shladd = [x : word('N), b : bool] |- word_shladd x b = word_or (word_shl x 1) (word['N] (bitval b))
  #|thm WORD_SHLADD = |- ∀ x : word('N), ∀ b : bool, word_shladd x b = word_add (word_shl x 1) (word['N] (bitval b))
  #|thm BIT_WORD_SHLADD = |- (∀ x : word('N), ∀ b : bool, bit 0 (word_shladd x b) <=> b) ∧ (∀ x : word('N), ∀ b : bool, ∀ i : num, bit (i + 1) (word_shladd x b) <=> i + 1 < dimindex UNIV['N] ∧ bit i x)
  #|thm WORD_SHLADD_0 = |- ∀ x : word('N), word_shladd x F = word_shl x 1
  #|thm WORD_NUMERAL_SHLADD = [n : num] |- word['N] (NUMERAL (BIT0 n)) = word_shladd (word['N] (NUMERAL n)) F ∧ word['N] (NUMERAL (BIT1 n)) = word_shladd (word['N] (NUMERAL n)) T
  #|thm WORD_USHR_SHLADD = |- ∀ x y : word('N), word_ushr x 1 = y <=> word_and word_INT_MIN['N] y = word['N] 0 ∧ word_shladd y (bit 0 x) = x
  #|thm WORD_ISHR_SHLADD = |- ∀ x y : word('N), word_ishr x 1 = y <=> word_and word_INT_MIN['N] y = word_and word_INT_MIN['N] x ∧ word_shladd y (bit 0 x) = x
  #|thm DEFINE_WORD_INT_MIN = |- ¬(word_INT_MIN['N] = word['N] 0) ∧ word_shladd word_INT_MIN['N] F = word['N] 0
  #|thm VAL_LT_ELIM_THM = |- ∀ x y : word('N), val x < val y <=> ¬(word_and word_INT_MIN['N] (word_or (word_and (word_not x) y) (word_and (word_or (word_not x) y) (word_sub x y))) = word['N] 0)
  #|thm IVAL_LT_ELIM_THM = |- ∀ x y : word('N), int_lt (ival x) (ival y) <=> ¬(word_and word_INT_MIN['N] (word_or (word_and x (word_not y)) (word_and (word_not (word_xor x y)) (word_sub x y))) = word['N] 0)
  #|thm IVAL_LT_0_ELIM_THM = |- ∀ x : word('N), int_lt (ival x) (int_of_num 0) <=> ¬(word_and word_INT_MIN['N] x = word['N] 0)
  #|thm CONJ_WORD_EQ_0 = |- ∀ x y : word('N), x = word['N] 0 ∧ y = word['N] 0 <=> word_or x y = word['N] 0
  #|thm DISJ_WORD_EQ_0 = |- ∀ x y : word('N), x = word['N] 0 ∨ y = word['N] 0 <=> word_and (word_or x (word_neg x)) (word_or y (word_neg y)) = word['N] 0
  #|thm LSB_CARRYING = |- (∀ x z : word('N), word_neg x = z ==> (bit 0 z <=> bit 0 x)) ∧ (∀ x y z : word('N), word_add x y = z ==> (bit 0 z <=> ¬(bit 0 x <=> bit 0 y))) ∧ (∀ x y z : word('N), word_sub x y = z ==> (bit 0 z <=> ¬(bit 0 x <=> bit 0 y))) ∧ (∀ x z : word('N), ∀ b : bool, word_shladd x b = z ==> (bit 0 z <=> b)) ∧ (∀ a b : word('N), a = b ==> (bit 0 a <=> bit 0 b))
  #|thm XSB_CARRYING = |- (∀ x z : word('N), word_neg x = z ==> (∀ i : num, i + 1 < dimindex UNIV['N] ==> (bit (i + 1) z <=> bit (i + 1) x <=> ¬bit i x ∧ ¬bit i z))) ∧ (∀ x y z : word('N), word_add x y = z ==> (∀ i : num, i + 1 < dimindex UNIV['N] ==> (bit (i + 1) z <=> (bit (i + 1) x <=> bit (i + 1) y) <=> bit i x ∧ bit i y ∨ (bit i x ∨ bit i y) ∧ ¬bit i z))) ∧ (∀ x y z : word('N), word_sub x y = z ==> (∀ i : num, i + 1 < dimindex UNIV['N] ==> (bit (i + 1) z <=> (bit (i + 1) x <=> bit (i + 1) y) <=> ¬bit i x ∧ bit i y ∨ (¬bit i x ∨ bit i y) ∧ bit i z))) ∧ (∀ x z : word('N), ∀ b : bool, word_shladd x b = z ==> (∀ i : num, i + 1 < dimindex UNIV['N] ==> (bit (i + 1) z <=> bit i x))) ∧ (∀ a b : word('N), a = b ==> (∀ i : num, i + 1 < dimindex UNIV['N] ==> (bit (i + 1) a <=> bit (i + 1) b)))
  #|thm WORD_MUL_SHLADD = |- ∀ x y : word('N), word_mul (word_shladd x T) y = word_add (word_shladd (word_mul x y) F) y ∧ word_mul y (word_shladd x T) = word_add (word_shladd (word_mul y x) F) y ∧ word_mul (word_shladd x F) y = word_shladd (word_mul x y) F ∧ word_mul y (word_shladd x F) = word_shladd (word_mul y x) F
  #|
  #|state pair_def (|- word_shladd['N] = `@` (λ word_shladd : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> word('N) -> bool -> word('N), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ x : word('N), ∀ b : bool, word_shladd _v1 x b = word_or (word_shl x 1) (word['N] (bitval b))) (119, 111, 114, 100, 95, 115, 104, 108, 97, 100, 100))
  #|state pair_def word_shladd
  #|state spec ["word_shladd"] (|- ∃ word_shladd : word('N) -> bool -> word('N), ∀ x : word('N), ∀ b : bool, word_shladd x b = word_or (word_shl x 1) (word['N] (bitval b))) => (|- ∀ x : word('N), ∀ b : bool, word_shladd x b = word_or (word_shl x 1) (word['N] (bitval b)))

///|
fn init {
  @theory.register_interface("Library/word_automata", theory_interface)
}

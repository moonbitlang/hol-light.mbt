// Checked-in human-readable theory interface for Library/bitmatch.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/bitmatch`.

///|
pub let theory_interface : String =
  #|theory "Library/bitmatch"
  #|
  #|type bitpat/0
  #|
  #|const _BITMATCH : word('N) -> (num -> '?1 -> bool) -> '?1
  #|const _ELSEPATTERN : 'B -> 'A -> 'B -> bool
  #|const mk_bitpat : prod(num, num -> bool) -> bitpat
  #|const dest_bitpat : bitpat -> prod(num, num -> bool)
  #|const pat_size : bitpat -> num
  #|const pat_set : bitpat -> num -> bool
  #|const NILPAT : bitpat
  #|const CONSPAT : bitpat -> word('N) -> bitpat
  #|const word1 : bool -> word(`1`)
  #|const pat_extract : bitpat -> num -> bool -> bool
  #|const bitpat_inverts : bitpat -> (num -> 'A) -> 'A -> bool
  #|const bitpat_down : ('N -> bool) -> (num -> 'A) -> num -> 'A
  #|
  #|def _BITMATCH['N, '?1] = (λ _v1 : word('N), λ _v2 : num -> '?1 -> bool, _MATCH (val _v1) _v2)
  #|def _ELSEPATTERN['B, 'A] = (λ _v1 : 'B, λ _v2 : 'A, λ x : 'B, _v1 = x)
  #|def pat_size = (λ _v1 : bitpat, FST (dest_bitpat _v1))
  #|def pat_set = (λ _v1 : bitpat, SND (dest_bitpat _v1))
  #|def NILPAT = mk_bitpat (0, λ s : num, s = 0)
  #|def CONSPAT['N] = (λ _v1 : bitpat, λ _v2 : word('N), LET (λ n : num, LET_END (mk_bitpat (n + pat_size _v1, λ s : num, ∃ t : num, pat_set _v1 t ∧ s = val _v2 + EXP 2 n * t))) (dimindex UNIV['N]))
  #|def word1 = (λ _v1 : bool, word[`1`] (bitval _v1))
  #|def pat_extract = (λ _v1 : bitpat, λ _v2 : num, λ _v3 : bool, ∀ n : num, pat_set _v1 n ==> (numbit _v2 n <=> _v3))
  #|def bitpat_inverts['A] = (λ _v1 : bitpat, λ _v2 : num -> 'A, λ _v3 : 'A, ∀ y : num, pat_set _v1 y ==> _v2 y = _v3)
  #|def bitpat_down['N, 'A] = (λ _v1 : 'N -> bool, λ _v2 : num -> 'A, λ _v3 : num, _v2 (DIV _v3 (EXP 2 (dimindex _v1))))
  #|
  #|thm _BITMATCH = |- ∀ s : word('N), ∀ c : num -> '?1 -> bool, _BITMATCH s c = _MATCH (val s) c
  #|thm _ELSEPATTERN = |- ∀ a : 'A, ∀ e : 'B, _ELSEPATTERN e a = (λ x : 'B, e = x)
  #|thm bitpat = |- (∀ a : bitpat, mk_bitpat (dest_bitpat a) = a) ∧ (∀ r : prod(num, num -> bool), (∀ a : num, SND r a ==> a < EXP 2 (FST r)) <=> dest_bitpat (mk_bitpat r) = r)
  #|thm pat_size = |- ∀ p : bitpat, pat_size p = FST (dest_bitpat p)
  #|thm pat_set = |- ∀ p : bitpat, pat_set p = SND (dest_bitpat p)
  #|thm pat_set_lt = |- ∀ p : bitpat, ∀ s : num, pat_set p s ==> s < EXP 2 (pat_size p)
  #|thm pat_thm = [n : num, p : bitpat, f : num -> bool] |- p = mk_bitpat (n, f) ∧ (∀ a : num, f a ==> a < EXP 2 n) ==> pat_size p = n ∧ (∀ s : num, pat_set p s <=> f s)
  #|thm NILPAT = |- NILPAT = mk_bitpat (0, λ s : num, s = 0)
  #|thm NILPAT_pat_size = |- pat_size NILPAT = 0
  #|thm NILPAT_pat_set = |- ∀ s : num, pat_set NILPAT s <=> s = 0
  #|thm CONSPAT = |- ∀ p : bitpat, ∀ a : word('N), CONSPAT p a = LET (λ n : num, LET_END (mk_bitpat (n + pat_size p, λ s : num, ∃ t : num, pat_set p t ∧ s = val a + EXP 2 n * t))) (dimindex UNIV['N])
  #|thm CONSPAT_pat_size = [a : word('N), p : bitpat] |- pat_size (CONSPAT p a) = dimindex UNIV['N] + pat_size p
  #|thm CONSPAT_pat_set = [p : bitpat, a : word('N)] |- ∀ s : num, pat_set (CONSPAT p a) s <=> (∃ t : num, pat_set p t ∧ s = val a + EXP 2 (dimindex UNIV['N]) * t)
  #|thm word1 = |- ∀ p : bool, word1 p = word[`1`] (bitval p)
  #|thm BIT0_WORD1 = [b : bool] |- bit 0 (word1 b) <=> b
  #|thm VAL_WORD1 = [b : bool] |- val (word1 b) = bitval b
  #|thm WORD1_ODD = [n : num] |- word1 (ODD n) = word[`1`] n
  #|thm MATCH_SEQPATTERN = [c : 'A -> 'B -> bool, e : 'A, cs : 'A -> 'B -> bool] |- _MATCH e (_SEQPATTERN c cs) = COND (∃ y : 'B, c e y) (_MATCH e c) (_MATCH e cs)
  #|thm BITMATCH_SEQPATTERN = [c : num -> 'B -> bool, e : word('N), cs : num -> 'B -> bool] |- _BITMATCH e (_SEQPATTERN c cs) = COND (∃ y : 'B, c (val e) y) (_BITMATCH e c) (_BITMATCH e cs)
  #|thm BITMATCH_SEQPATTERN2 = [c : num -> 'B -> bool, e : word('N), cs : num -> 'B -> bool] |- _BITMATCH e (_SEQPATTERN c cs) = COND (∃ y : 'B, c (val e) y) (_BITMATCH e (_SEQPATTERN c (_ELSEPATTERN['B, num] ARB['B]))) (_BITMATCH e cs)
  #|thm MATCH_ELSEPATTERN = [e : 'B, a : 'A] |- _MATCH e (_ELSEPATTERN['A, 'B] a) = a
  #|thm BITMATCH_ELSEPATTERN = [e : word('N), a : 'A] |- _BITMATCH e (_ELSEPATTERN['A, num] a) = a
  #|thm pat_extract = |- ∀ p : bitpat, ∀ i : num, ∀ b : bool, pat_extract p i b <=> (∀ n : num, pat_set p n ==> (numbit i n <=> b))
  #|thm MATCH_EQ = [e : 'A, r : 'A -> 'B -> bool, x : 'B] |- r e = (λ y : 'B, x = y) ==> _MATCH e r = x
  #|thm bitpat_inverts = |- ∀ p : bitpat, ∀ f : num -> 'A, ∀ x : 'A, bitpat_inverts p f x <=> (∀ y : num, pat_set p y ==> f y = x)
  #|thm bitpat_down = |- ∀ f : num -> 'A, ∀ n : num, bitpat_down UNIV['N] f n = f (DIV n (EXP 2 (dimindex UNIV['N])))
  #|thm CONSPAT_down_inverts = [p : bitpat, a : word('N), f : num -> 'A, x : 'A] |- bitpat_inverts p f x ==> bitpat_inverts (CONSPAT p a) (bitpat_down UNIV['N] f) x
  #|thm CONSPAT_word_inverts = [p : bitpat, a : word('N)] |- bitpat_inverts (CONSPAT p a) word['N] a
  #|thm bitpat_inverts_comp = [p : bitpat, f : num -> 'A, g : 'A -> 'B, x : 'A] |- bitpat_inverts p f x ==> bitpat_inverts p (o g f) (g x)
  #|thm CONSPAT_word1_inverts = [p : bitpat, b : bool] |- bitpat_inverts (CONSPAT p (word1 b)) (o (bit[`1`] 0) word[`1`]) b
  #|
  #|state pair_def _BITMATCH
  #|state pair_def _ELSEPATTERN
  #|state pair_def pat_size
  #|state pair_def pat_set
  #|state pair_def NILPAT
  #|state pair_def CONSPAT
  #|state pair_def word1
  #|state pair_def pat_extract
  #|state pair_def bitpat_inverts
  #|state pair_def bitpat_down
  #|state tydef ("bitpat", "mk_bitpat", "dest_bitpat") (|- ∃ x : prod(num, num -> bool), ∀ a : num, SND x a ==> a < EXP 2 (FST x)) bitpat

///|
fn init {
  @theory.register_interface("Library/bitmatch", theory_interface)
}

// Checked-in human-readable theory interface for Library/words.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/words`.

///|
pub let theory_interface : String =
  #|theory "Library/words"
  #|
  #|type word/1
  #|
  #|const bitval : bool -> num
  #|const mk_word : cart(bool, 'N) -> word('N)
  #|const bitvector : word('N) -> cart(bool, 'N)
  #|const bit : num -> word('N) -> bool
  #|const bits_of_word : word('N) -> num -> bool
  #|const word_of_bits : (num -> bool) -> word('N)
  #|const val : word('N) -> num
  #|const word : num -> word('N)
  #|const ival : word('N) -> int
  #|const iword : int -> word('N)
  #|const word_sgn : word('N) -> int
  #|const numbit : num -> num -> bool
  #|const bits_of_num : num -> num -> bool
  #|const num_shift_add : num -> num -> num -> num
  #|const word_UINT_MAX : word('N)
  #|const word_INT_MIN : word('N)
  #|const word_INT_MAX : word('N)
  #|const word_saturate : num -> word('N)
  #|const iword_saturate : int -> word('N)
  #|const word_popcount : word('N) -> num
  #|const word_evenparity : word('N) -> bool
  #|const word_oddparity : word('N) -> bool
  #|const modular : (num -> num -> num) -> word('N) -> word('N) -> word('N)
  #|const imodular : (int -> int -> int) -> word('N) -> word('N) -> word('N)
  #|const relational2 : (num -> num -> bool) -> word('N) -> word('N) -> bool
  #|const irelational2 : (int -> int -> bool) -> word('N) -> word('N) -> bool
  #|const bitwise1 : (bool -> bool) -> word('N) -> word('N)
  #|const bitwise2 : (bool -> bool -> bool) -> word('N) -> word('N) -> word('N)
  #|const word_not : word('?1) -> word('?1)
  #|const word_and : word('?1) -> word('?1) -> word('?1)
  #|const word_or : word('?1) -> word('?1) -> word('?1)
  #|const word_xor : word('?1) -> word('?1) -> word('?1)
  #|const word_add : word('?1) -> word('?1) -> word('?1)
  #|const word_sub : word('N) -> word('N) -> word('N)
  #|const word_neg : word('N) -> word('N)
  #|const word_mul : word('?1) -> word('?1) -> word('?1)
  #|const word_udiv : word('?1) -> word('?1) -> word('?1)
  #|const word_umod : word('?1) -> word('?1) -> word('?1)
  #|const word_umax : word('?1) -> word('?1) -> word('?1)
  #|const word_imax : word('?1) -> word('?1) -> word('?1)
  #|const word_umin : word('?1) -> word('?1) -> word('?1)
  #|const word_imin : word('?1) -> word('?1) -> word('?1)
  #|const word_shl : word('N) -> num -> word('N)
  #|const word_ushr : word('N) -> num -> word('N)
  #|const word_ishr : word('N) -> num -> word('N)
  #|const word_ror : word('N) -> num -> word('N)
  #|const word_rol : word('N) -> num -> word('N)
  #|const word_ule : word('?1) -> word('?1) -> bool
  #|const word_uge : word('?1) -> word('?1) -> bool
  #|const word_ult : word('?1) -> word('?1) -> bool
  #|const word_ugt : word('?1) -> word('?1) -> bool
  #|const word_ile : word('?1) -> word('?1) -> bool
  #|const word_ige : word('?1) -> word('?1) -> bool
  #|const word_ilt : word('?1) -> word('?1) -> bool
  #|const word_igt : word('?1) -> word('?1) -> bool
  #|const word_zx : word('M) -> word('N)
  #|const word_sx : word('M) -> word('N)
  #|const word_sxfrom : num -> word('N) -> word('N)
  #|const word_cand : word('N) -> word('N) -> word('N)
  #|const word_cor : word('N) -> word('N) -> word('N)
  #|const word_join : word('M) -> word('N) -> word('P)
  #|const word_subword : word('M) -> prod(num, num) -> word('N)
  #|const word_insert : word('N) -> prod(num, num) -> word('M) -> word('P)
  #|const word_duplicate : word('M) -> word('N)
  #|const word_ctz : word('N) -> num
  #|const word_clz : word('N) -> num
  #|const word_reversefields : num -> word('N) -> word('N)
  #|const word_bytereverse : word(tybit0(tybit0(tybit0('N)))) -> word(tybit0(tybit0(tybit0('N))))
  #|const word_pmul : word('M) -> word('N) -> word('P)
  #|const aligned : num -> word('N) -> bool
  #|const word_jshl : word('N) -> word('N) -> word('N)
  #|const word_jshr : word('N) -> word('N) -> word('N)
  #|const word_jushr : word('N) -> word('N) -> word('N)
  #|const word_jdiv : word('N) -> word('N) -> word('N)
  #|const word_jrem : word('N) -> word('N) -> word('N)
  #|const word_jror : word('N) -> word('N) -> word('N)
  #|const word_jrol : word('N) -> word('N) -> word('N)
  #|const usimd2 : (word('N) -> word('M)) -> word(tybit0('N)) -> word(tybit0('M))
  #|const simd2 : (word('N) -> word('N) -> word('N)) -> word(tybit0('N)) -> word(tybit0('N)) -> word(tybit0('N))
  #|const usimd4 : (word('N) -> word('M)) -> word(tybit0(tybit0('N))) -> word(tybit0(tybit0('M)))
  #|const simd4 : (word('N) -> word('N) -> word('N)) -> word(tybit0(tybit0('N))) -> word(tybit0(tybit0('N))) -> word(tybit0(tybit0('N)))
  #|const usimd8 : (word('N) -> word('M)) -> word(tybit0(tybit0(tybit0('N)))) -> word(tybit0(tybit0(tybit0('M))))
  #|const simd8 : (word('N) -> word('N) -> word('N)) -> word(tybit0(tybit0(tybit0('N)))) -> word(tybit0(tybit0(tybit0('N)))) -> word(tybit0(tybit0(tybit0('N))))
  #|const usimd16 : (word('N) -> word('M)) -> word(tybit0(tybit0(tybit0(tybit0('N))))) -> word(tybit0(tybit0(tybit0(tybit0('M)))))
  #|const simd16 : (word('N) -> word('N) -> word('N)) -> word(tybit0(tybit0(tybit0(tybit0('N))))) -> word(tybit0(tybit0(tybit0(tybit0('N))))) -> word(tybit0(tybit0(tybit0(tybit0('N)))))
  #|
  #|def bitval = (λ _v1 : bool, COND _v1 1 0)
  #|def bit['N] = (λ _v1 : num, λ _v2 : word('N), COND (_v1 < dimindex UNIV['N]) (`$` (bitvector _v2) (_v1 + 1)) F)
  #|def bits_of_word['N] = (λ _v1 : word('N), GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit i _v1) i))
  #|def word_of_bits['N] = (λ _v1 : num -> bool, mk_word (lambda[bool, 'N] (λ i : num, IN (i - 1) _v1)))
  #|def val['N] = (λ _v1 : word('N), nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) (λ i : num, EXP 2 i * bitval (bit i _v1)))
  #|def word['N] = (λ _v1 : num, mk_word (lambda[bool, 'N] (λ i : num, ODD (DIV _v1 (EXP 2 (i - 1))))))
  #|def ival['N] = (λ _v1 : word('N), COND (val _v1 < EXP 2 (dimindex UNIV['N] - 1)) (int_of_num (val _v1)) (int_sub (int_of_num (val _v1)) (int_pow (int_of_num 2) (dimindex UNIV['N]))))
  #|def iword['N] = (λ _v1 : int, word['N] (num_of_int (rem _v1 (int_pow (int_of_num 2) (dimindex UNIV['N])))))
  #|def word_sgn['N] = (λ _v1 : word('N), int_sgn (ival _v1))
  #|def numbit = (λ _v1 _v2 : num, ODD (DIV _v2 (EXP 2 _v1)))
  #|def bits_of_num = (λ _v1 : num, GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (numbit i _v1) i))
  #|def num_shift_add = (λ _v1 _v2 _v3 : num, MOD _v1 (EXP 2 _v3) + _v2 * EXP 2 _v3)
  #|def word_UINT_MAX['N] = word['N] (EXP 2 (dimindex UNIV['N]) - 1)
  #|def word_INT_MIN['N] = iword['N] (int_neg (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)))
  #|def word_INT_MAX['N] = iword['N] (int_sub (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)) (int_of_num 1))
  #|def word_saturate['N] = (λ _v1 : num, COND (_v1 > val word_UINT_MAX['N]) word_UINT_MAX['N] (word['N] _v1))
  #|def iword_saturate['N] = (λ _v1 : int, COND (int_lt _v1 (ival word_INT_MIN['N])) word_INT_MIN['N] (COND (int_gt _v1 (ival word_INT_MAX['N])) word_INT_MAX['N] (iword['N] _v1)))
  #|def word_popcount['N] = (λ _v1 : word('N), CARD (bits_of_word _v1))
  #|def word_evenparity['N] = (λ _v1 : word('N), EVEN (word_popcount _v1))
  #|def word_oddparity['N] = (λ _v1 : word('N), ODD (word_popcount _v1))
  #|def modular['N] = (λ _v1 : num -> num -> num, λ _v2 _v3 : word('N), word['N] (_v1 (val _v2) (val _v3)))
  #|def imodular['N] = (λ _v1 : int -> int -> int, λ _v2 _v3 : word('N), iword['N] (_v1 (ival _v2) (ival _v3)))
  #|def relational2['N] = (λ _v1 : num -> num -> bool, λ _v2 _v3 : word('N), _v1 (val _v2) (val _v3))
  #|def irelational2['N] = (λ _v1 : int -> int -> bool, λ _v2 _v3 : word('N), _v1 (ival _v2) (ival _v3))
  #|def bitwise1['N] = (λ _v1 : bool -> bool, λ _v2 : word('N), mk_word (lambda[bool, 'N] (λ i : num, _v1 (`$` (bitvector _v2) i))))
  #|def bitwise2['N] = (λ _v1 : bool -> bool -> bool, λ _v2 _v3 : word('N), mk_word (lambda[bool, 'N] (λ i : num, _v1 (`$` (bitvector _v2) i) (`$` (bitvector _v3) i))))
  #|def word_not['?1] = bitwise1['?1] `~`
  #|def word_and['?1] = bitwise2['?1] `/\\`
  #|def word_or['?1] = bitwise2['?1] `\\/`
  #|def word_xor['?1] = bitwise2['?1] (λ x y : bool, ¬(x <=> y))
  #|def word_add['?1] = modular['?1] `+`
  #|def word_sub['N] = modular['N] (λ x y : num, x + (EXP 2 (dimindex UNIV['N]) - y))
  #|def word_neg['N] = (λ _v1 : word('N), word_sub (word['N] 0) _v1)
  #|def word_mul['?1] = modular['?1] `*`
  #|def word_udiv['?1] = modular['?1] DIV
  #|def word_umod['?1] = modular['?1] MOD
  #|def word_umax['?1] = modular['?1] MAX
  #|def word_imax['?1] = imodular['?1] int_max
  #|def word_umin['?1] = modular['?1] MIN
  #|def word_imin['?1] = imodular['?1] int_min
  #|def word_shl['N] = (λ _v1 : word('N), λ _v2 : num, word['N] (val _v1 * EXP 2 _v2))
  #|def word_ushr['N] = (λ _v1 : word('N), λ _v2 : num, word['N] (DIV (val _v1) (EXP 2 _v2)))
  #|def word_ishr['N] = (λ _v1 : word('N), λ _v2 : num, iword['N] (div (ival _v1) (int_pow (int_of_num 2) _v2)))
  #|def word_ror['N] = (λ _v1 : word('N), λ _v2 : num, word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit (MOD (i + _v2) (dimindex UNIV['N])) _v1) i)))
  #|def word_rol['N] = (λ _v1 : word('N), λ _v2 : num, word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit (num_of_int (rem (int_sub (int_of_num i) (int_of_num _v2)) (int_of_num (dimindex UNIV['N])))) _v1) i)))
  #|def word_ule['?1] = relational2['?1] `<=`
  #|def word_uge['?1] = relational2['?1] `>=`
  #|def word_ult['?1] = relational2['?1] `<`
  #|def word_ugt['?1] = relational2['?1] `>`
  #|def word_ile['?1] = irelational2['?1] int_le
  #|def word_ige['?1] = irelational2['?1] int_ge
  #|def word_ilt['?1] = irelational2['?1] int_lt
  #|def word_igt['?1] = irelational2['?1] int_gt
  #|def word_zx['M, 'N] = (λ _v1 : word('M), word['N] (val _v1))
  #|def word_sx['M, 'N] = (λ _v1 : word('M), iword['N] (ival _v1))
  #|def word_sxfrom['N] = `@` (λ word_sxfrom : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> num -> word('N) -> word('N), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ n : num, ∀ x : word('N), word_sxfrom _v1 n x = word_ishr (word_shl x (dimindex UNIV['N] - 1 - n)) (dimindex UNIV['N] - 1 - n)) (119, 111, 114, 100, 95, 115, 120, 102, 114, 111, 109)
  #|def word_cand['N] = (λ _v1 _v2 : word('N), COND (¬(_v1 = word['N] 0) ∧ ¬(_v2 = word['N] 0)) (word['N] 1) (word['N] 0))
  #|def word_cor['N] = (λ _v1 _v2 : word('N), COND (¬(_v1 = word['N] 0) ∨ ¬(_v2 = word['N] 0)) (word['N] 1) (word['N] 0))
  #|def word_join['M, 'N, 'P] = (λ _v1 : word('M), λ _v2 : word('N), word['P] (EXP 2 (dimindex UNIV['N]) * val _v1 + val _v2))
  #|def word_subword['M, 'N] = (λ _v1 : word('M), λ _v2 : prod(num, num), word['N] (MOD (DIV (val _v1) (EXP 2 (FST _v2))) (EXP 2 (SND _v2))))
  #|def word_insert['N, 'M, 'P] = (λ _v1 : word('N), λ _v2 : prod(num, num), λ _v3 : word('M), word['P] (EXP 2 (FST _v2 + SND _v2) * DIV (val _v1) (EXP 2 (FST _v2 + SND _v2)) + (EXP 2 (FST _v2) * MOD (val _v3) (EXP 2 (SND _v2)) + MOD (val _v1) (EXP 2 (FST _v2)))))
  #|def word_duplicate['M, 'N] = (λ _v1 : word('M), word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit (MOD i (dimindex UNIV['M])) _v1) i)))
  #|def word_ctz['N] = (λ _v1 : word('N), COND (_v1 = word['N] 0) (dimindex UNIV['N]) (minimal (λ i : num, bit i _v1)))
  #|def word_clz['N] = (λ _v1 : word('N), dimindex UNIV['N] - minimal (λ m : num, ∀ i : num, m <= i ==> ¬bit i _v1))
  #|def word_reversefields['N] = (λ _v1 : num, λ _v2 : word('N), word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N] ∧ bit (COND (i < _v1 * DIV (dimindex UNIV['N]) _v1) (_v1 * (DIV (dimindex UNIV['N]) _v1 - 1 - DIV i _v1) + MOD i _v1) i) _v2) i)))
  #|def word_bytereverse['N] = (λ _v1 : word(tybit0(tybit0(tybit0('N)))), word_of_bits[tybit0(tybit0(tybit0('N)))] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < 8 * dimindex UNIV['N] ∧ bit (8 * (dimindex UNIV['N] - 1 - DIV i 8) + MOD i 8) _v1) i)))
  #|def word_pmul['M, 'N, 'P] = `@` (λ word_pmul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> word('M) -> word('N) -> word('P), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ x : word('M), ∀ y : word('N), word_pmul _v1 x y = word_of_bits['P] (GSPEC (λ `GEN%PVAR%1` : num, ∃ k : num, SETSPEC `GEN%PVAR%1` (ODD (CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (i <= k ∧ bit i x ∧ bit (k - i) y) i)))) k))) (119, 111, 114, 100, 95, 112, 109, 117, 108)
  #|def aligned['N] = (λ _v1 : num, λ _v2 : word('N), num_divides _v1 (EXP 2 (dimindex UNIV['N])) ∧ num_divides _v1 (val _v2))
  #|def word_jshl['N] = (λ _v1 _v2 : word('N), word_shl _v1 (MOD (val _v2) (dimindex UNIV['N])))
  #|def word_jshr['N] = (λ _v1 _v2 : word('N), word_ishr _v1 (MOD (val _v2) (dimindex UNIV['N])))
  #|def word_jushr['N] = (λ _v1 _v2 : word('N), word_ushr _v1 (MOD (val _v2) (dimindex UNIV['N])))
  #|def word_jdiv['N] = imodular['N] (λ a b : int, int_mul (int_sgn a) (int_mul (int_sgn b) (div (int_abs a) (int_abs b))))
  #|def word_jrem['N] = (λ _v1 _v2 : word('N), word_sub _v1 (word_mul (word_jdiv _v1 _v2) _v2))
  #|def word_jror['N] = (λ _v1 _v2 : word('N), word_ror _v1 (val _v2))
  #|def word_jrol['N] = (λ _v1 _v2 : word('N), word_rol _v1 (val _v2))
  #|def usimd2['N, 'M] = (λ _v1 : word('N) -> word('M), λ _v2 : word(tybit0('N)), word_join['M, 'M, tybit0('M)] (_v1 (word_subword[tybit0('N), 'N] _v2 (dimindex UNIV['N], dimindex UNIV['N]))) (_v1 (word_subword[tybit0('N), 'N] _v2 (0, dimindex UNIV['N]))))
  #|def simd2['N] = (λ _v1 : word('N) -> word('N) -> word('N), λ _v2 _v3 : word(tybit0('N)), word_join['N, 'N, tybit0('N)] (_v1 (word_subword[tybit0('N), 'N] _v2 (dimindex UNIV['N], dimindex UNIV['N])) (word_subword[tybit0('N), 'N] _v3 (dimindex UNIV['N], dimindex UNIV['N]))) (_v1 (word_subword[tybit0('N), 'N] _v2 (0, dimindex UNIV['N])) (word_subword[tybit0('N), 'N] _v3 (0, dimindex UNIV['N]))))
  #|def usimd4['N, 'M] = (λ _v1 : word('N) -> word('M), usimd2 (usimd2 _v1))
  #|def simd4['N] = (λ _v1 : word('N) -> word('N) -> word('N), simd2 (simd2 _v1))
  #|def usimd8['N, 'M] = (λ _v1 : word('N) -> word('M), usimd2 (usimd4 _v1))
  #|def simd8['N] = (λ _v1 : word('N) -> word('N) -> word('N), simd2 (simd4 _v1))
  #|def usimd16['N, 'M] = (λ _v1 : word('N) -> word('M), usimd2 (usimd8 _v1))
  #|def simd16['N] = (λ _v1 : word('N) -> word('N) -> word('N), simd2 (simd8 _v1))
  #|
  #|thm HAS_SIZE_8 = |- HAS_SIZE UNIV[tybit0(tybit0(tybit0(`1`)))] 8
  #|thm HAS_SIZE_16 = |- HAS_SIZE UNIV[tybit0(tybit0(tybit0(tybit0(`1`))))] 16
  #|thm HAS_SIZE_32 = |- HAS_SIZE UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(`1`)))))] 32
  #|thm HAS_SIZE_64 = |- HAS_SIZE UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(`1`))))))] 64
  #|thm HAS_SIZE_128 = |- HAS_SIZE UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(`1`)))))))] 128
  #|thm HAS_SIZE_256 = |- HAS_SIZE UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(`1`))))))))] 256
  #|thm HAS_SIZE_512 = |- HAS_SIZE UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(`1`)))))))))] 512
  #|thm DIMINDEX_8 = |- dimindex UNIV[tybit0(tybit0(tybit0(`1`)))] = 8
  #|thm DIMINDEX_16 = |- dimindex UNIV[tybit0(tybit0(tybit0(tybit0(`1`))))] = 16
  #|thm DIMINDEX_32 = |- dimindex UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(`1`)))))] = 32
  #|thm DIMINDEX_64 = |- dimindex UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(`1`))))))] = 64
  #|thm DIMINDEX_128 = |- dimindex UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(`1`)))))))] = 128
  #|thm DIMINDEX_256 = |- dimindex UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(`1`))))))))] = 256
  #|thm DIMINDEX_512 = |- dimindex UNIV[tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(tybit0(`1`)))))))))] = 512
  #|thm DIGITSUM_WORKS_GEN = |- ∀ B n k : num, nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) (λ i : num, EXP B i * MOD (DIV n (EXP B i)) B) = MOD n (EXP B k)
  #|thm DIGITSUM_WORKS = |- ∀ B n k : num, n < EXP B k ==> nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) (λ i : num, EXP B i * MOD (DIV n (EXP B i)) B) = n
  #|thm DIGITSUM_BOUND = |- ∀ B : num, ∀ b : num -> num, ∀ k : num, (∀ i : num, i < k ==> b i < B) ==> nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) (λ i : num, EXP B i * b i) < EXP B k
  #|thm DIGITSUM_SPLIT = |- ∀ B : num, ∀ b : num -> num, ∀ s : num -> bool, ∀ n : num, FINITE s ==> EXP B n * nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ n <= i) i)) (λ i : num, EXP B (i - n) * b i) + nsum (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i s ∧ i < n) i)) (λ i : num, EXP B i * b i) = nsum s (λ i : num, EXP B i * b i)
  #|thm DIGITSUM_DIV = |- ∀ B : num, ∀ b : num -> num, ∀ s : num -> bool, ∀ n : num, FINITE s ∧ (∀ i : num, IN i s ==> b i < B) ==> DIV (nsum s (λ i : num, EXP B i * b i)) (EXP B n) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ n <= i) i)) (λ i : num, EXP B (i - n) * b i)
  #|thm DIGITSUM_MOD = |- ∀ B : num, ∀ b : num -> num, ∀ s : num -> bool, ∀ n : num, FINITE s ∧ (∀ i : num, IN i s ==> b i < B) ==> MOD (nsum s (λ i : num, EXP B i * b i)) (EXP B n) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ i < n) i)) (λ i : num, EXP B i * b i)
  #|thm DIGITSUM_MOD_NUMSEG = |- ∀ B : num, ∀ b : num -> num, ∀ m n : num, (∀ i : num, i < m ==> b i < B) ==> MOD (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < m) i)) (λ i : num, EXP B i * b i)) (EXP B n) = nsum (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (i < MIN m n) i)) (λ i : num, EXP B i * b i)
  #|thm DIGITSUM_DIV_NUMSEG = |- ∀ B : num, ∀ b : num -> num, ∀ m n : num, (∀ i : num, i < m ==> b i < B) ==> DIV (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < m) i)) (λ i : num, EXP B i * b i)) (EXP B n) = nsum (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (i < m - n) i)) (λ i : num, EXP B i * b (i + n))
  #|thm DIGITSUM_DIV_MOD = |- ∀ B : num, ∀ b : num -> num, ∀ s : num -> bool, ∀ n : num, FINITE s ∧ (∀ i : num, IN i s ==> b i < B) ==> MOD (DIV (nsum s (λ i : num, EXP B i * b i)) (EXP B n)) B = COND (IN n s) (b n) 0
  #|thm DIGITSUM_UNIQUE = |- ∀ B : num, ∀ b c : num -> num, ∀ s : num -> bool, FINITE s ∧ (∀ i : num, IN i s ==> b i < B) ∧ (∀ i : num, IN i s ==> c i < B) ==> (nsum s (λ i : num, EXP B i * b i) = nsum s (λ i : num, EXP B i * c i) <=> (∀ i : num, IN i s ==> b i = c i))
  #|thm bitval = |- ∀ b : bool, bitval b = COND b 1 0
  #|thm BITVAL_CLAUSES = |- bitval F = 0 ∧ bitval T = 1
  #|thm BITVAL_BOUND = |- ∀ b : bool, bitval b <= 1
  #|thm BITVAL_BOUND_ALT = |- ∀ b : bool, bitval b < 2
  #|thm ODD_BITVAL = |- ∀ b : bool, ODD (bitval b) <=> b
  #|thm EVEN_BITVAL = |- ∀ b : bool, EVEN (bitval b) <=> ¬b
  #|thm NUM_AS_BITVAL = |- ∀ n : num, n <= 1 <=> (∃ b : bool, n = bitval b)
  #|thm NUM_AS_BITVAL_ALT = |- ∀ n : num, n < 2 <=> (∃ b : bool, n = bitval b)
  #|thm BITVAL_EQ_0 = |- ∀ b : bool, bitval b = 0 <=> ¬b
  #|thm BITVAL_EQ_1 = |- ∀ b : bool, bitval b = 1 <=> b
  #|thm BITVAL_POS = |- ∀ b : bool, 0 < bitval b <=> b
  #|thm BITVAL_NOT = |- ∀ b : bool, bitval (¬b) = 1 - bitval b
  #|thm BITVAL_AND = |- ∀ b c : bool, bitval (b ∧ c) = bitval b * bitval c
  #|thm BITVAL_OR = |- ∀ b c : bool, bitval (b ∨ c) = bitval b + bitval c - bitval b * bitval c
  #|thm BITVAL_IFF = |- ∀ b c : bool, bitval (b <=> c) = 1 + 2 * (bitval b * bitval c) - (bitval b + bitval c)
  #|thm BITVAL_XOR = |- ∀ b c : bool, bitval (¬(b <=> c)) = bitval b + bitval c - 2 * (bitval b * bitval c)
  #|thm BITVAL_EXP = |- ∀ b : bool, ∀ k : num, EXP (bitval b) k = COND (k = 0) 1 (bitval b)
  #|thm INT_BITVAL_NOT = |- ∀ b : bool, int_of_num (bitval (¬b)) = int_sub (int_of_num 1) (int_of_num (bitval b))
  #|thm INT_BITVAL_AND = |- ∀ b c : bool, int_of_num (bitval (b ∧ c)) = int_mul (int_of_num (bitval b)) (int_of_num (bitval c))
  #|thm INT_BITVAL_OR = |- ∀ b c : bool, int_of_num (bitval (b ∨ c)) = int_sub (int_add (int_of_num (bitval b)) (int_of_num (bitval c))) (int_mul (int_of_num (bitval b)) (int_of_num (bitval c)))
  #|thm INT_BITVAL_IMP = |- ∀ b c : bool, int_of_num (bitval (b ==> c)) = int_sub (int_add (int_sub (int_of_num 1) (int_of_num (bitval b))) (int_of_num (bitval c))) (int_mul (int_sub (int_of_num 1) (int_of_num (bitval b))) (int_of_num (bitval c)))
  #|thm INT_BITVAL_IFF = |- ∀ b c : bool, int_of_num (bitval (b <=> c)) = int_sub (int_of_num 1) (int_sub (int_add (int_of_num (bitval b)) (int_of_num (bitval c))) (int_mul (int_of_num 2) (int_mul (int_of_num (bitval b)) (int_of_num (bitval c)))))
  #|thm INT_BITVAL_POW = |- ∀ b : bool, ∀ k : num, int_pow (int_of_num (bitval b)) k = COND (k = 0) (int_of_num 1) (int_of_num (bitval b))
  #|thm REAL_BITVAL_NOT = |- ∀ b : bool, real_of_num (bitval (¬b)) = real_sub (real_of_num 1) (real_of_num (bitval b))
  #|thm BITVAL_ODD = |- ∀ n : num, bitval (ODD n) = MOD n 2
  #|thm LE_BITVAL = |- ∀ b c : bool, bitval b <= bitval c <=> b ==> c
  #|thm INT_LE_BITVAL = |- ∀ b c : bool, int_le (int_of_num (bitval b)) (int_of_num (bitval c)) <=> b ==> c
  #|thm REAL_LE_BITVAL = |- ∀ b c : bool, real_le (real_of_num (bitval b)) (real_of_num (bitval c)) <=> b ==> c
  #|thm EQ_BITVAL = |- ∀ b c : bool, bitval b = bitval c <=> b <=> c
  #|thm INT_EQ_BITVAL = |- ∀ b c : bool, int_of_num (bitval b) = int_of_num (bitval c) <=> b <=> c
  #|thm REAL_EQ_BITVAL = |- ∀ b c : bool, real_of_num (bitval b) = real_of_num (bitval c) <=> b <=> c
  #|thm ODD_MOD_POW2 = |- ∀ n k : num, ODD (MOD n (EXP 2 k)) <=> ¬(k = 0) ∧ ODD n
  #|thm BINARY_DIGITSUM_BOUND = |- ∀ b : num -> bool, ∀ k : num, nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) (λ i : num, EXP 2 i * bitval (b i)) < EXP 2 k
  #|thm BINARY_DIGITSUM_SPLIT = |- ∀ b s : num -> bool, ∀ n : num, FINITE s ==> EXP 2 n * nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ n <= i) i)) (λ i : num, EXP 2 (i - n) * bitval (b i)) + nsum (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i s ∧ i < n) i)) (λ i : num, EXP 2 i * bitval (b i)) = nsum s (λ i : num, EXP 2 i * bitval (b i))
  #|thm BINARY_DIGITSUM_DIV = |- ∀ b s : num -> bool, ∀ n : num, FINITE s ==> DIV (nsum s (λ i : num, EXP 2 i * bitval (b i))) (EXP 2 n) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ n <= i) i)) (λ i : num, EXP 2 (i - n) * bitval (b i))
  #|thm BINARY_DIGITSUM_MOD = |- ∀ b s : num -> bool, ∀ n : num, FINITE s ==> MOD (nsum s (λ i : num, EXP 2 i * bitval (b i))) (EXP 2 n) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ i < n) i)) (λ i : num, EXP 2 i * bitval (b i))
  #|thm word_tybij = |- (∀ a : word('N), mk_word (bitvector a) = a) ∧ (∀ r : cart(bool, 'N), bitvector (mk_word r) = r)
  #|thm WORD_EQ_BITVECTOR = |- ∀ v w : word('N), v = w <=> bitvector v = bitvector w
  #|thm bit = |- ∀ w : word('N), ∀ i : num, bit i w <=> COND (i < dimindex UNIV['N]) (`$` (bitvector w) (i + 1)) F
  #|thm WORD_EQ_BITS_ALT = |- ∀ v w : word('N), v = w <=> (∀ i : num, i < dimindex UNIV['N] ==> (bit i v <=> bit i w))
  #|thm WORD_EQ_BITS = |- ∀ v w : word('N), v = w <=> (∀ i : num, bit i v <=> bit i w)
  #|thm BIT_TRIVIAL = |- ∀ w : word('N), ∀ i : num, dimindex UNIV['N] <= i ==> (bit i w <=> F)
  #|thm BIT_GUARD = |- ∀ x : word('N), ∀ i : num, bit i x <=> i < dimindex UNIV['N] ∧ bit i x
  #|thm bits_of_word = |- ∀ w : word('N), bits_of_word w = GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit i w) i)
  #|thm word_of_bits = |- ∀ s : num -> bool, word_of_bits['N] s = mk_word (lambda[bool, 'N] (λ i : num, IN (i - 1) s))
  #|thm IN_BITS_OF_WORD = |- ∀ w : word('N), ∀ i : num, IN i (bits_of_word w) <=> bit i w
  #|thm BIT_WORD_OF_BITS = |- ∀ s : num -> bool, ∀ i : num, bit i (word_of_bits['N] s) <=> i < dimindex UNIV['N] ∧ IN i s
  #|thm WORD_OF_BITS_EQ = |- ∀ s t : num -> bool, word_of_bits['N] s = word_of_bits['N] t <=> (∀ i : num, i < dimindex UNIV['N] ==> (IN i s <=> IN i t))
  #|thm WORD_OF_BITS_OF_WORD = |- ∀ w : word('N), word_of_bits['N] (bits_of_word w) = w
  #|thm BITS_OF_WORD_OF_BITS = |- ∀ s : num -> bool, bits_of_word (word_of_bits['N] s) = INTER s (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i))
  #|thm BITS_OF_WORD_EQ = |- ∀ v w : word('N), bits_of_word v = bits_of_word w <=> v = w
  #|thm WORD_OF_BITS = |- ∀ w : word('N), w = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit i w) i))
  #|thm WORD_OF_BITS_ALT = |- ∀ w : word('N), w = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N] ∧ bit i w) i))
  #|thm FINITE_BITS_OF_WORD = |- ∀ w : word('N), FINITE (bits_of_word w)
  #|thm BITS_OF_WORD_SUBSET = |- ∀ x : word('M), ∀ y : word('N), SUBSET (bits_of_word x) (bits_of_word y) <=> (∀ i : num, bit i x ==> bit i y)
  #|thm BITS_OF_WORD_SUBSET_ALT = |- ∀ x : word('M), ∀ y : word('N), SUBSET (bits_of_word x) (bits_of_word y) <=> (∀ i : num, i < dimindex UNIV['M] ∧ bit i x ==> bit i y)
  #|thm BITS_OF_WORD_SUBSET_NUMSEG = |- ∀ x : word('N), SUBSET (bits_of_word x) (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i))
  #|thm val_def = |- ∀ w : word('N), val w = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) (λ i : num, EXP 2 i * bitval (bit i w))
  #|thm VAL = |- ∀ x : word('N), val x = nsum (`..` 0 (dimindex UNIV['N] - 1)) (λ i : num, EXP 2 i * bitval (bit i x))
  #|thm word = |- ∀ n : num, word['N] n = mk_word (lambda[bool, 'N] (λ i : num, ODD (DIV n (EXP 2 (i - 1)))))
  #|thm BIT_WORD = |- ∀ i n : num, bit i (word['N] n) <=> i < dimindex UNIV['N] ∧ ODD (DIV n (EXP 2 i))
  #|thm BIT_LSB_WORD = |- ∀ n : num, bit 0 (word['?1] n) <=> ODD n
  #|thm BIT_WORD_0 = |- ∀ i : num, bit i (word['N] 0) <=> F
  #|thm BITS_OF_WORD_0 = |- bits_of_word (word['N] 0) = EMPTY[num]
  #|thm BITS_OF_WORD_EQ_EMPTY = |- ∀ w : word('N), bits_of_word w = EMPTY[num] <=> w = word['N] 0
  #|thm WORD_OF_BITS_EMPTY = |- word_of_bits['N] EMPTY[num] = word['N] 0
  #|thm BITVAL_BIT_WORD = |- ∀ i n : num, bitval (bit i (word['N] n)) = COND (i < dimindex UNIV['N]) (MOD (DIV n (EXP 2 i)) 2) 0
  #|thm WORD_VAL = |- ∀ w : word('N), word['N] (val w) = w
  #|thm VAL_WORD = |- ∀ n : num, val (word['N] n) = MOD n (EXP 2 (dimindex UNIV['N]))
  #|thm MOD_VAL_WORD = |- ∀ n k : num, k <= dimindex UNIV['N] ==> MOD (val (word['N] n)) (EXP 2 k) = MOD n (EXP 2 k)
  #|thm DIVIDES_VAL_WORD = |- ∀ n x : num, n <= dimindex UNIV['N] ==> (num_divides (EXP 2 n) (val (word['N] x)) <=> num_divides (EXP 2 n) x)
  #|thm VAL_WORD_LE = |- ∀ n k : num, n <= k ==> val (word['N] n) <= k
  #|thm VAL_WORD_LT = |- ∀ n k : num, n < k ==> val (word['N] n) < k
  #|thm FORALL_WORD = |- ∀ P : word('N) -> bool, (∀ x : word('N), P x) <=> (∀ n : num, P (word['N] n))
  #|thm EXISTS_WORD = |- ∀ P : word('N) -> bool, (∃ x : word('N), P x) <=> (∃ n : num, P (word['N] n))
  #|thm VAL_WORD_0 = |- val (word['N] 0) = 0
  #|thm VAL_WORD_1 = |- val (word['N] 1) = 1
  #|thm WORD_BITVAL = |- ∀ b : bool, word['?1] (bitval b) = COND b (word['?1] 1) (word['?1] 0)
  #|thm VAL_WORD_BITVAL = |- ∀ b : bool, val (word['?1] (bitval b)) = bitval b
  #|thm VAL_WORD_EQ = |- ∀ n : num, n < EXP 2 (dimindex UNIV['N]) ==> val (word['N] n) = n
  #|thm VAL_EQ = |- ∀ v w : word('N), val v = val w <=> v = w
  #|thm VAL_EQ_0 = |- ∀ w : word('N), val w = 0 <=> w = word['N] 0
  #|thm VAL_EQ_1 = |- ∀ w : word('N), val w = 1 <=> w = word['N] 1
  #|thm VAL_EQ_BITVAL = |- ∀ w : word('N), ∀ b : bool, val w = bitval b <=> w = word['N] (bitval b)
  #|thm WORD_BITVAL_EQ_0 = |- ∀ b : bool, word['N] (bitval b) = word['N] 0 <=> ¬b
  #|thm WORD_BITVAL_EQ_1 = |- ∀ b : bool, word['N] (bitval b) = word['N] 1 <=> b
  #|thm WORD_NE_10 = |- ¬(word['N] 1 = word['N] 0)
  #|thm WORD_EQ = |- ∀ x y : num, word['N] x = word['N] y <=> `==` x y (num_mod (EXP 2 (dimindex UNIV['N])))
  #|thm WORD_EQ_IMP = |- ∀ m n : num, m < EXP 2 (dimindex UNIV['N]) ∧ n < EXP 2 (dimindex UNIV['N]) ==> (word['N] m = word['N] n <=> m = n)
  #|thm WORD_EQ_0 = |- ∀ m : num, m < EXP 2 (dimindex UNIV['N]) ==> (word['N] m = word['N] 0 <=> m = 0)
  #|thm VAL_BOUND = |- ∀ w : word('N), val w < EXP 2 (dimindex UNIV['N])
  #|thm INT_VAL_BOUND = |- ∀ w : word('N), int_lt (int_of_num (val w)) (int_pow (int_of_num 2) (dimindex UNIV['N]))
  #|thm VAL_MOD_REFL = |- ∀ x : word('N), MOD (val x) (EXP 2 (dimindex UNIV['N])) = val x
  #|thm VAL_WORD_EQ_EQ = |- ∀ n : num, val (word['N] n) = n <=> n < EXP 2 (dimindex UNIV['N])
  #|thm FORALL_VAL_GEN = |- ∀ P : num -> word('N) -> bool, (∀ x : word('N), P (val x) x) <=> (∀ n : num, n < EXP 2 (dimindex UNIV['N]) ==> P n (word['N] n))
  #|thm FORALL_VAL = |- ∀ P : num -> bool, (∀ x : word('N), P (val x)) <=> (∀ n : num, n < EXP 2 (dimindex UNIV['N]) ==> P n)
  #|thm VAL_CONG = |- ∀ v w : word('N), `==` (val v) (val w) (num_mod (EXP 2 (dimindex UNIV['N]))) <=> v = w
  #|thm WORD_MOD_SIZE = |- ∀ n : num, word['N] (MOD n (EXP 2 (dimindex UNIV['N]))) = word['N] n
  #|thm VAL_WORD_CONG = |- ∀ x : num, `==` (val (word['N] x)) x (num_mod (EXP 2 (dimindex UNIV['N])))
  #|thm VAL_WORD_GALOIS = |- ∀ w : word('N), ∀ n : num, val w = n <=> n < EXP 2 (dimindex UNIV['N]) ∧ w = word['N] n
  #|thm WORD_VAL_GALOIS = |- ∀ w : word('N), ∀ n : num, word['N] n = w <=> MOD n (EXP 2 (dimindex UNIV['N])) = val w
  #|thm DIVIDES_VAL_WORD_EQ = |- ∀ n x : num, num_divides (EXP 2 n) (val (word['N] x)) <=> COND (n < dimindex UNIV['N]) (num_divides (EXP 2 n) x) (word['N] x = word['N] 0)
  #|thm BIT_VAL = |- ∀ x : word('N), ∀ i : num, bit i x <=> ODD (DIV (val x) (EXP 2 i))
  #|thm BIT_VAL_MOD = |- ∀ x : word('N), ∀ k : num, bit k x <=> EXP 2 k <= MOD (val x) (EXP 2 (k + 1))
  #|thm BIT_LSB = |- ∀ x : word('N), bit 0 x <=> ODD (val x)
  #|thm TWICE_MSB = |- EXP 2 (dimindex UNIV['N]) = 2 * EXP 2 (dimindex UNIV['N] - 1) ∧ int_pow (int_of_num 2) (dimindex UNIV['N]) = int_mul (int_of_num 2) (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))
  #|thm MSB_VAL = |- ∀ w : word('N), bit (dimindex UNIV['N] - 1) w <=> EXP 2 (dimindex UNIV['N] - 1) <= val w
  #|thm MSB_INT_VAL = |- ∀ w : word('N), bit (dimindex UNIV['N] - 1) w <=> int_le (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)) (int_of_num (val w))
  #|thm BITVAL_MSB = |- ∀ x : word('N), bitval (bit (dimindex UNIV['N] - 1) x) = DIV (val x) (EXP 2 (dimindex UNIV['N] - 1))
  #|thm BLOCK_BITS_ZERO_ALT = |- ∀ x : word('N), ∀ m n : num, (∀ i : num, m <= i ∧ i < n ==> ¬bit i x) <=> DIV (MOD (val x) (EXP 2 n)) (EXP 2 m) = 0
  #|thm BLOCK_BITS_ZERO = |- ∀ x : word('N), ∀ m n : num, (∀ i : num, m <= i ∧ i < n ==> ¬bit i x) <=> MOD (val x) (EXP 2 n) < EXP 2 m
  #|thm LOWER_BITS_ZERO = |- ∀ x : word('N), ∀ n : num, (∀ i : num, i < n ==> ¬bit i x) <=> MOD (val x) (EXP 2 n) = 0
  #|thm UPPER_BITS_ZERO = |- ∀ x : word('N), ∀ n : num, (∀ i : num, n <= i ==> ¬bit i x) <=> val x < EXP 2 n
  #|thm UPPER_BITS_ZERO_ALT = |- ∀ x : word('N), ∀ n : num, (∀ i : num, n <= i ==> ¬bit i x) <=> DIV (val x) (EXP 2 n) = 0
  #|thm VAL_WORD_OF_BITS = |- ∀ s : num -> bool, val (word_of_bits['N] s) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N] ∧ IN i s) i)) (λ i : num, EXP 2 i)
  #|thm WORD_OF_BITS_AS_WORD = |- ∀ s : num -> bool, word_of_bits['N] s = word['N] (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N] ∧ IN i s) i)) (λ i : num, EXP 2 i))
  #|thm WORD_OF_BITS_AS_WORD_FINITE = |- ∀ s : num -> bool, FINITE s ==> word_of_bits['N] s = word['N] (nsum s (λ i : num, EXP 2 i))
  #|thm WORD_OF_BITS_SING_AS_WORD = |- ∀ i : num, word_of_bits['N] (INSERT i EMPTY[num]) = word['N] (EXP 2 i)
  #|thm VAL_WORD_OF_BITS_SING = |- ∀ i : num, val (word_of_bits['N] (INSERT i EMPTY[num])) = COND (i < dimindex UNIV['N]) (EXP 2 i) 0
  #|thm WORD_OF_BITS_MASK = |- ∀ n : num, word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < n) i)) = word['N] (EXP 2 n - 1)
  #|thm BIT_MASK_WORD = |- ∀ k i : num, bit i (word['N] (EXP 2 k - 1)) <=> i < dimindex UNIV['N] ∧ i < k
  #|thm BIT_WORD_POW2 = |- ∀ k i : num, bit i (word['N] (EXP 2 k)) <=> i = k ∧ k < dimindex UNIV['N]
  #|thm BIT_WORD_1 = |- ∀ i : num, bit i (word['N] 1) <=> i = 0
  #|thm BIT_WORD_BITVAL = |- ∀ b : bool, ∀ i : num, bit i (word['N] (bitval b)) <=> i = 0 ∧ b
  #|thm WORD_OF_BITS_SING_AS_WORD_1 = |- word_of_bits['N] (INSERT 0 EMPTY[num]) = word['N] 1
  #|thm BITS_OF_WORD_1 = |- bits_of_word (word['N] 1) = INSERT 0 EMPTY[num]
  #|thm BIT_WORD_OF_BITS_SING = |- ∀ k i : num, bit i (word_of_bits['N] (INSERT k EMPTY[num])) <=> k < dimindex UNIV['N] ∧ i = k
  #|thm VAL_MOD = |- ∀ x : word('N), ∀ k : num, MOD (val x) (EXP 2 k) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) (λ i : num, EXP 2 i * bitval (bit i x))
  #|thm VAL_MOD_2 = |- ∀ x : word('N), MOD (val x) 2 = bitval (bit 0 x)
  #|thm VAL_MOD_STEP = |- ∀ x : word('N), ∀ k : num, MOD (val x) (EXP 2 (k + 1)) = EXP 2 k * bitval (bit k x) + MOD (val x) (EXP 2 k)
  #|thm VAL_DIV = |- ∀ x : word('N), ∀ k : num, DIV (val x) (EXP 2 k) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (k <= i ∧ i < dimindex UNIV['N]) i)) (λ i : num, EXP 2 (i - k) * bitval (bit i x))
  #|thm VAL_DIV_ALT = |- ∀ x : word('N), ∀ k : num, DIV (val x) (EXP 2 k) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N] - k) i)) (λ i : num, EXP 2 i * bitval (bit (i + k) x))
  #|thm VAL_LE_BITS = |- ∀ x y : word('N), (∀ i : num, i < dimindex UNIV['N] ∧ bit i x ==> bit i y) ==> val x <= val y
  #|thm VAL_LE_SUBSET = |- ∀ x y : word('N), SUBSET (bits_of_word x) (bits_of_word y) ==> val x <= val y
  #|thm ival = |- ∀ w : word('N), ival w = COND (val w < EXP 2 (dimindex UNIV['N] - 1)) (int_of_num (val w)) (int_sub (int_of_num (val w)) (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm iword = |- ∀ x : int, iword['N] x = word['N] (num_of_int (rem x (int_pow (int_of_num 2) (dimindex UNIV['N]))))
  #|thm word_sgn = |- ∀ x : word('N), word_sgn x = int_sgn (ival x)
  #|thm INT_IVAL = |- ∀ w : word('N), ival w = COND (int_lt (int_of_num (val w)) (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))) (int_of_num (val w)) (int_sub (int_of_num (val w)) (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm WORD_IWORD = |- ∀ n : num, word['N] n = iword['N] (int_of_num n)
  #|thm IVAL_VAL = |- ∀ w : word('N), ival w = int_sub (int_of_num (val w)) (int_mul (int_pow (int_of_num 2) (dimindex UNIV['N])) (int_of_num (bitval (bit (dimindex UNIV['N] - 1) w))))
  #|thm VAL_IVAL = |- ∀ w : word('N), int_of_num (val w) = int_add (ival w) (int_mul (int_pow (int_of_num 2) (dimindex UNIV['N])) (int_of_num (bitval (bit (dimindex UNIV['N] - 1) w))))
  #|thm IVAL_EQ_VAL = |- ∀ x : word('N), val x < EXP 2 (dimindex UNIV['N] - 1) ==> ival x = int_of_num (val x)
  #|thm INT_VAL_IWORD = |- ∀ x : int, int_le (int_of_num 0) x ∧ int_lt x (int_pow (int_of_num 2) (dimindex UNIV['N])) ==> int_of_num (val (iword['N] x)) = x
  #|thm INT_VAL_IWORD_EQ = |- ∀ x : int, int_of_num (val (iword['N] x)) = x <=> int_le (int_of_num 0) x ∧ int_lt x (int_pow (int_of_num 2) (dimindex UNIV['N]))
  #|thm MSB_IVAL = |- ∀ w : word('N), bit (dimindex UNIV['N] - 1) w <=> int_lt (ival w) (int_of_num 0)
  #|thm IVAL_BOUND = |- ∀ w : word('N), int_le (int_neg (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))) (ival w) ∧ int_lt (ival w) (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))
  #|thm IVAL_WORD_0 = |- ival (word['?1] 0) = int_of_num 0
  #|thm IVAL_WORD_1 = |- ival (word['N] 1) = COND (dimindex UNIV['N] = 1) (int_neg (int_of_num 1)) (int_of_num 1)
  #|thm IVAL_VAL_CONG = |- ∀ w : word('N), `==` (ival w) (int_of_num (val w)) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm IVAL_CONG = |- ∀ v w : word('N), `==` (ival v) (ival w) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N]))) <=> v = w
  #|thm IVAL_EQ = |- ∀ v w : word('N), ival v = ival w <=> v = w
  #|thm IVAL_EQ_0 = |- ∀ w : word('N), ival w = int_of_num 0 <=> w = word['N] 0
  #|thm IVAL_EQ_1 = |- ∀ w : word('N), ival w = int_of_num 1 <=> 2 <= dimindex UNIV['N] ∧ w = word['N] 1
  #|thm IWORD_EQ = |- ∀ x y : int, iword['N] x = iword['N] y <=> `==` x y (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm IWORD_REM_SIZE = |- ∀ n : int, iword['N] (rem n (int_pow (int_of_num 2) (dimindex UNIV['N]))) = iword['N] n
  #|thm IVAL_IWORD_CONG = |- ∀ x : int, `==` (ival (iword['N] x)) x (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm VAL_IWORD_CONG = |- ∀ x : int, `==` (int_of_num (val (iword['N] x))) x (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm IVAL_WORD_CONG = |- ∀ n : num, `==` (ival (word['N] n)) (int_of_num n) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm IVAL_IWORD = |- ∀ n : int, int_le (int_neg (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))) n ∧ int_lt n (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)) ==> ival (iword['N] n) = n
  #|thm IWORD_IVAL = |- ∀ w : word('N), iword['N] (ival w) = w
  #|thm IVAL_IWORD_GALOIS = |- ∀ w : word('N), ∀ n : int, ival w = n <=> int_le (int_neg (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))) n ∧ int_lt n (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)) ∧ w = iword['N] n
  #|thm BIT_IVAL = |- ∀ x : word('N), ∀ i : num, bit i x <=> i < dimindex UNIV['N] ∧ ¬int_divides (int_of_num 2) (div (ival x) (int_pow (int_of_num 2) i))
  #|thm BIT_IWORD = |- ∀ i : num, ∀ x : int, bit i (iword['N] x) <=> i < dimindex UNIV['N] ∧ ¬int_divides (int_of_num 2) (div x (int_pow (int_of_num 2) i))
  #|thm INT_REM_IVAL = |- ∀ w : word('N), ∀ k : num, k <= dimindex UNIV['N] ==> rem (ival w) (int_pow (int_of_num 2) k) = int_of_num (MOD (val w) (EXP 2 k))
  #|thm VAL_IVAL_REM = |- ∀ x : word('N), int_of_num (val x) = rem (ival x) (int_pow (int_of_num 2) (dimindex UNIV['N]))
  #|thm INT_REM_IVAL_IWORD = |- ∀ x : int, ∀ k : num, k <= dimindex UNIV['N] ==> rem (ival (iword['N] x)) (int_pow (int_of_num 2) k) = rem x (int_pow (int_of_num 2) k)
  #|thm INT_DIVIDES_IVAL_IWORD = |- ∀ n : num, ∀ x : int, n <= dimindex UNIV['N] ==> (int_divides (int_pow (int_of_num 2) n) (ival (iword['N] x)) <=> int_divides (int_pow (int_of_num 2) n) x)
  #|thm FORALL_IVAL_GEN = |- ∀ P : int -> word('N) -> bool, (∀ x : word('N), P (ival x) x) <=> (∀ n : int, int_le (int_neg (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))) n ∧ int_lt n (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)) ==> P n (iword['N] n))
  #|thm FORALL_IVAL = |- ∀ P : int -> bool, (∀ x : word('N), P (ival x)) <=> (∀ n : int, int_le (int_neg (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))) n ∧ int_lt n (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)) ==> P n)
  #|thm FORALL_IWORD = |- ∀ P : word('N) -> bool, (∀ x : word('N), P x) <=> (∀ n : int, P (iword['N] n))
  #|thm EXISTS_IWORD = |- ∀ P : word('N) -> bool, (∃ x : word('N), P x) <=> (∃ n : int, P (iword['N] n))
  #|thm IVAL_REM_2 = |- ∀ x : word('N), rem (ival x) (int_of_num 2) = int_of_num (bitval (bit 0 x))
  #|thm BIT_LSB_IWORD = |- ∀ x : int, bit 0 (iword['N] x) <=> rem x (int_of_num 2) = int_of_num 1
  #|thm TWOS_COMPLEMENT_GEN = |- ∀ p k n : num, ∀ x : int, `==` (int_of_num n) x (int_mod (int_pow (int_of_num 2) (p + k))) ∧ n < EXP 2 (p + k) ∧ int_le (int_neg (int_pow (int_of_num 2) p)) x ∧ int_lt x (int_pow (int_of_num 2) p) ==> DIV n (EXP 2 p) = (EXP 2 k - 1) * bitval (int_lt x (int_of_num 0)) ∧ int_sub (int_of_num n) (int_mul (int_pow (int_of_num 2) (p + k)) (int_of_num (bitval (int_lt x (int_of_num 0))))) = x
  #|thm TWOS_COMPLEMENT = |- ∀ p n : num, ∀ x : int, `==` (int_of_num n) x (int_mod (int_pow (int_of_num 2) p)) ∧ ¬(p = 0) ∧ n < EXP 2 p ∧ int_le (int_neg (int_pow (int_of_num 2) (p - 1))) x ∧ int_lt x (int_pow (int_of_num 2) (p - 1)) ==> (EXP 2 (p - 1) <= n <=> int_lt x (int_of_num 0)) ∧ DIV n (EXP 2 (p - 1)) = bitval (int_lt x (int_of_num 0)) ∧ int_sub (int_of_num n) (int_mul (int_pow (int_of_num 2) p) (int_of_num (bitval (int_lt x (int_of_num 0))))) = x
  #|thm numbit = |- ∀ n i : num, numbit i n <=> ODD (DIV n (EXP 2 i))
  #|thm NUMBIT_VAL = [i : num, e : word('N)] |- numbit i (val e) <=> bit i e
  #|thm bits_of_num = |- ∀ n : num, bits_of_num n = GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (numbit i n) i)
  #|thm IN_BITS_OF_NUM = |- ∀ n i : num, IN i (bits_of_num n) <=> ODD (DIV n (EXP 2 i))
  #|thm BITS_OF_NUM_SUBSET_NUMSEG_LT = |- ∀ n : num, SUBSET (bits_of_num n) (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < n) i))
  #|thm FINITE_BITS_OF_NUM = |- ∀ n : num, FINITE (bits_of_num n)
  #|thm NSUM_BITS_OF_NUM = |- ∀ n : num, nsum (bits_of_num n) (λ i : num, EXP 2 i) = n
  #|thm BITS_OF_NUM_NSUM = |- ∀ s : num -> bool, FINITE s ==> bits_of_num (nsum s (λ i : num, EXP 2 i)) = s
  #|thm BITS_OF_NUM_EQ = |- ∀ m n : num, bits_of_num m = bits_of_num n <=> m = n
  #|thm BITS_OF_NUM_GALOIS = |- ∀ n : num, ∀ s : num -> bool, bits_of_num n = s <=> FINITE s ∧ nsum s (λ i : num, EXP 2 i) = n
  #|thm NSUM_BITS_DIV = |- ∀ s : num -> bool, ∀ k : num, FINITE s ==> DIV (nsum s (λ i : num, EXP 2 i)) (EXP 2 k) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ k <= i) i)) (λ i : num, EXP 2 (i - k))
  #|thm NSUM_BITS_MOD = |- ∀ s : num -> bool, ∀ k : num, FINITE s ==> MOD (nsum s (λ i : num, EXP 2 i)) (EXP 2 k) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ i < k) i)) (λ i : num, EXP 2 i)
  #|thm NSUM_BITS_EQ = |- ∀ s t : num -> bool, FINITE s ∧ FINITE t ==> (nsum s (λ i : num, EXP 2 i) = nsum t (λ i : num, EXP 2 i) <=> s = t)
  #|thm BITSUM_BOUND = |- ∀ s : num -> bool, ∀ k : num, FINITE s ==> (nsum s (λ i : num, EXP 2 i) < EXP 2 k <=> SUBSET s (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)))
  #|thm BITS_OF_NUM_SUBSET_NUMSEG_EQ = |- ∀ n k : num, SUBSET (bits_of_num n) (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) <=> n < EXP 2 k
  #|thm BITSUM_DIVIDES = |- ∀ s : num -> bool, ∀ k : num, FINITE s ==> (num_divides (EXP 2 k) (nsum s (λ i : num, EXP 2 i)) <=> DISJOINT (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) s)
  #|thm BITS_OF_NUM_DISJOINT_NUMSEG_EQ = |- ∀ n k : num, DISJOINT (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) (bits_of_num n) <=> num_divides (EXP 2 k) n
  #|thm BITS_OF_NUM_0 = |- bits_of_num 0 = EMPTY[num]
  #|thm BITS_OF_NUM_POW2 = |- ∀ k : num, bits_of_num (EXP 2 k) = INSERT k EMPTY[num]
  #|thm BITS_OF_NUM_1 = |- bits_of_num 1 = INSERT 0 EMPTY[num]
  #|thm BITS_OF_NUM_DIV = |- ∀ n k : num, bits_of_num (DIV n (EXP 2 k)) = GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN (k + i) (bits_of_num n)) i)
  #|thm BITS_OF_NUM_MOD = |- ∀ n k : num, bits_of_num (MOD n (EXP 2 k)) = GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i (bits_of_num n) ∧ i < k) i)
  #|thm BITS_OF_NUM_MUL_ALT = |- (∀ n k : num, bits_of_num (EXP 2 k * n) = GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (k <= i ∧ IN (i - k) (bits_of_num n)) i)) ∧ (∀ n k : num, bits_of_num (n * EXP 2 k) = GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (k <= i ∧ IN (i - k) (bits_of_num n)) i))
  #|thm BITS_OF_NUM_MUL = |- (∀ n k : num, bits_of_num (EXP 2 k * n) = IMAGE (λ i : num, k + i) (bits_of_num n)) ∧ (∀ n k : num, bits_of_num (n * EXP 2 k) = IMAGE (λ i : num, k + i) (bits_of_num n))
  #|thm BITS_OF_NUM_ADD = |- ∀ m n : num, DISJOINT (bits_of_num m) (bits_of_num n) ==> bits_of_num (m + n) = UNION (bits_of_num m) (bits_of_num n)
  #|thm DISJOINT_BITS_HILO = |- ∀ k h l : num, l < EXP 2 k ==> DISJOINT (bits_of_num (EXP 2 k * h)) (bits_of_num l)
  #|thm DISJOINT_BITS_CLAUSES = |- (∀ k h l : num, l < EXP 2 k ==> DISJOINT (bits_of_num (EXP 2 k * h)) (bits_of_num l)) ∧ (∀ k h l : num, l < EXP 2 k ==> DISJOINT (bits_of_num (h * EXP 2 k)) (bits_of_num l)) ∧ (∀ k h l : num, l < EXP 2 k ==> DISJOINT (bits_of_num l) (bits_of_num (EXP 2 k * h))) ∧ (∀ k h l : num, l < EXP 2 k ==> DISJOINT (bits_of_num l) (bits_of_num (h * EXP 2 k))) ∧ (∀ m n k : num, DISJOINT (bits_of_num m) (bits_of_num n) ==> DISJOINT (bits_of_num (EXP 2 k * m)) (bits_of_num (EXP 2 k * n))) ∧ (∀ m n k : num, DISJOINT (bits_of_num m) (bits_of_num n) ==> DISJOINT (bits_of_num (m * EXP 2 k)) (bits_of_num (n * EXP 2 k))) ∧ (∀ m n k : num, DISJOINT (bits_of_num m) (bits_of_num n) ==> DISJOINT (bits_of_num (DIV m (EXP 2 k))) (bits_of_num (DIV n (EXP 2 k)))) ∧ (∀ m n k : num, DISJOINT (bits_of_num m) (bits_of_num n) ==> DISJOINT (bits_of_num (MOD m (EXP 2 k))) (bits_of_num (MOD n (EXP 2 k))))
  #|thm DIV_MOD_DISJOINT_BITS = [k : num] |- (∀ m n : num, DISJOINT (bits_of_num m) (bits_of_num n) ==> DIV (m + n) (EXP 2 k) = DIV m (EXP 2 k) + DIV n (EXP 2 k)) ∧ (∀ m n : num, DISJOINT (bits_of_num m) (bits_of_num n) ==> MOD (m + n) (EXP 2 k) = MOD m (EXP 2 k) + MOD n (EXP 2 k))
  #|thm BITS_OF_WORD_WORD = |- ∀ n : num, bits_of_word (word['N] n) = INTER (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) (bits_of_num n)
  #|thm BITS_OF_NUM_VAL = |- ∀ x : word('N), bits_of_num (val x) = bits_of_word x
  #|thm num_shift_add = |- ∀ a b n : num, num_shift_add a b n = MOD a (EXP 2 n) + b * EXP 2 n
  #|thm num_shift_add_0 = [a : num, b : num] |- num_shift_add a b 0 = b
  #|thm EXP_2_MOD_LT = |- ∀ a n : num, MOD a (EXP 2 n) < EXP 2 n
  #|thm num_shift_add_SUC = [a : num, b : num, n : num] |- num_shift_add (BIT0 a) b (SUC n) = BIT0 (num_shift_add a b n) ∧ num_shift_add (BIT1 a) b (SUC n) = BIT1 (num_shift_add a b n)
  #|thm num_shift_add_lt = |- ∀ a b n i : num, b < EXP 2 i ==> num_shift_add a b n < EXP 2 (i + n)
  #|thm num_shift_add_mod = [a : num, b : num, i : num, n : num] |- num_shift_add a (MOD b (EXP 2 i)) n = MOD (num_shift_add a b n) (EXP 2 (i + n))
  #|thm word_UINT_MAX = |- word_UINT_MAX['N] = word['N] (EXP 2 (dimindex UNIV['N]) - 1)
  #|thm word_INT_MIN = |- word_INT_MIN['N] = iword['N] (int_neg (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)))
  #|thm word_INT_MAX = |- word_INT_MAX['N] = iword['N] (int_sub (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)) (int_of_num 1))
  #|thm WORD_INT_MIN = |- word_INT_MIN['N] = word['N] (EXP 2 (dimindex UNIV['N] - 1))
  #|thm WORD_INT_MAX = |- word_INT_MAX['N] = word['N] (EXP 2 (dimindex UNIV['N] - 1) - 1)
  #|thm VAL_WORD_UINT_MAX = |- val word_UINT_MAX['N] = EXP 2 (dimindex UNIV['N]) - 1
  #|thm IVAL_WORD_INT_MIN = |- ival word_INT_MIN['N] = int_neg (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))
  #|thm IVAL_WORD_INT_MAX = |- ival word_INT_MAX['N] = int_sub (int_pow (int_of_num 2) (dimindex UNIV['N] - 1)) (int_of_num 1)
  #|thm VAL_BOUND_ALT = |- ∀ w : word('N), val w <= val word_UINT_MAX['N]
  #|thm IVAL_BOUND_ALT = |- ∀ w : word('N), int_le (ival word_INT_MIN['N]) (ival w) ∧ int_le (ival w) (ival word_INT_MAX['N])
  #|thm VAL_WORD_INT_MIN = |- val word_INT_MIN['N] = EXP 2 (dimindex UNIV['N] - 1)
  #|thm INT_VAL_WORD_INT_MIN = |- int_of_num (val word_INT_MIN['N]) = int_pow (int_of_num 2) (dimindex UNIV['N] - 1)
  #|thm WORD_INT_MIN_ALT = |- word_INT_MIN['N] = word_of_bits['N] (INSERT (dimindex UNIV['N] - 1) EMPTY[num])
  #|thm BIT_WORD_INT_MIN = |- ∀ i : num, bit i word_INT_MIN['N] <=> i = dimindex UNIV['N] - 1
  #|thm word_saturate = |- ∀ n : num, word_saturate['N] n = COND (n > val word_UINT_MAX['N]) word_UINT_MAX['N] (word['N] n)
  #|thm iword_saturate = |- ∀ x : int, iword_saturate['N] x = COND (int_lt x (ival word_INT_MIN['N])) word_INT_MIN['N] (COND (int_gt x (ival word_INT_MAX['N])) word_INT_MAX['N] (iword['N] x))
  #|thm word_popcount = |- ∀ x : word('N), word_popcount x = CARD (bits_of_word x)
  #|thm HAS_SIZE_BITS_OF_WORD_POPCOUNT = |- ∀ x : word('N), HAS_SIZE (bits_of_word x) (word_popcount x)
  #|thm WORD_POPCOUNT_BOUND = |- ∀ x : word('N), word_popcount x <= dimindex UNIV['N]
  #|thm WORD_POPCOUNT_BOUND_SIZE = |- ∀ x : word('N), ∀ n : num, val x < EXP 2 n ==> word_popcount x <= n
  #|thm WORD_POPCOUNT_EQ_0 = |- ∀ x : word('N), word_popcount x = 0 <=> x = word['N] 0
  #|thm WORD_POPCOUNT_0 = |- word_popcount (word['?1] 0) = 0
  #|thm WORD_POPCOUNT_1 = |- word_popcount (word['?1] 1) = 1
  #|thm WORD_POPCOUNT_BITVAL = |- ∀ b : bool, word_popcount (word['N] (bitval b)) <= 1
  #|thm WORD_POPCOUNT_NSUM = |- ∀ x : word('N), word_popcount x = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) (λ i : num, bitval (bit i x))
  #|thm WORD_POPCOUNT_LE_BITS = |- ∀ x : word('M), ∀ y : word('N), (∀ i : num, i < dimindex UNIV['M] ∧ bit i x ==> bit i y) ==> word_popcount x <= word_popcount y
  #|thm WORD_POPCOUNT_WORD_OF_BITS_GEN = |- ∀ s : num -> bool, word_popcount (word_of_bits['N] s) = CARD (INTER (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) s)
  #|thm WORD_POPCOUNT_WORD_OF_BITS = |- ∀ s : num -> bool, SUBSET s (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) ==> word_popcount (word_of_bits['N] s) = CARD s
  #|thm word_evenparity = |- ∀ x : word('N), word_evenparity x <=> EVEN (word_popcount x)
  #|thm word_oddparity = |- ∀ x : word('N), word_oddparity x <=> ODD (word_popcount x)
  #|thm NOT_WORD_EVENPARITY = |- ∀ x : word('N), ¬word_evenparity x <=> word_oddparity x
  #|thm NOT_WORD_ODDPARITY = |- ∀ x : word('N), ¬word_oddparity x <=> word_evenparity x
  #|thm WORD_EVENPARITY_0 = |- word_evenparity (word['N] 0)
  #|thm WORD_ODDPARITY_0 = |- ¬word_oddparity (word['N] 0)
  #|thm WORD_EVENPARITY_1 = |- ¬word_evenparity (word['N] 1)
  #|thm WORD_ODDPARITY_1 = |- word_oddparity (word['N] 1)
  #|thm modular = |- ∀ op : num -> num -> num, ∀ x y : word('N), modular op x y = word['N] (op (val x) (val y))
  #|thm VAL_MODULAR = |- ∀ op : num -> num -> num, ∀ x y : word('N), val (modular op x y) = MOD (op (val x) (val y)) (EXP 2 (dimindex UNIV['N]))
  #|thm CONG_MODULAR = |- ∀ op : num -> num -> num, ∀ x y : word('N), `==` (val (modular op x y)) (op (val x) (val y)) (num_mod (EXP 2 (dimindex UNIV['N])))
  #|thm imodular = |- ∀ op : int -> int -> int, ∀ x y : word('N), imodular op x y = iword['N] (op (ival x) (ival y))
  #|thm CONG_IMODULAR = |- ∀ op : int -> int -> int, ∀ x y : word('N), `==` (ival (imodular op x y)) (op (ival x) (ival y)) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm relational2 = |- ∀ r : num -> num -> bool, ∀ x y : word('N), relational2 r x y <=> r (val x) (val y)
  #|thm irelational2 = |- ∀ r : int -> int -> bool, ∀ x y : word('N), irelational2 r x y <=> r (ival x) (ival y)
  #|thm bitwise1 = |- ∀ op : bool -> bool, ∀ x : word('N), bitwise1 op x = mk_word (lambda[bool, 'N] (λ i : num, op (`$` (bitvector x) i)))
  #|thm bitwise2 = |- ∀ op : bool -> bool -> bool, ∀ x y : word('N), bitwise2 op x y = mk_word (lambda[bool, 'N] (λ i : num, op (`$` (bitvector x) i) (`$` (bitvector y) i)))
  #|thm BIT_BITWISE1 = |- ∀ op : bool -> bool, ∀ x : word('N), ∀ k : num, bit k (bitwise1 op x) <=> k < dimindex UNIV['N] ∧ op (bit k x)
  #|thm BIT_BITWISE2 = |- ∀ op : bool -> bool -> bool, ∀ x y : word('N), ∀ k : num, bit k (bitwise2 op x y) <=> k < dimindex UNIV['N] ∧ op (bit k x) (bit k y)
  #|thm word_not = |- word_not['?1] = bitwise1['?1] `~`
  #|thm BIT_WORD_NOT = |- ∀ x : word('N), ∀ k : num, bit k (word_not x) <=> k < dimindex UNIV['N] ∧ ¬bit k x
  #|thm BITS_OF_WORD_NOT = |- ∀ w : word('N), bits_of_word (word_not w) = DIFF (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) (bits_of_word w)
  #|thm WORD_OF_BITS_DIFF = |- ∀ s t : num -> bool, SUBSET (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) s ==> word_of_bits['N] (DIFF s t) = word_not (word_of_bits['N] t)
  #|thm VAL_WORD_NOT = |- ∀ w : word('N), val (word_not w) = EXP 2 (dimindex UNIV['N]) - 1 - val w
  #|thm INT_VAL_WORD_NOT = |- ∀ x : word('N), int_of_num (val (word_not x)) = int_sub (int_sub (int_pow (int_of_num 2) (dimindex UNIV['N])) (int_of_num 1)) (int_of_num (val x))
  #|thm REAL_VAL_WORD_NOT = |- ∀ x : word('N), real_of_num (val (word_not x)) = real_sub (real_sub (real_pow (real_of_num 2) (dimindex UNIV['N])) (real_of_num 1)) (real_of_num (val x))
  #|thm WORD_POPCOUNT_NOT = |- ∀ x : word('N), word_popcount (word_not x) = dimindex UNIV['N] - word_popcount x
  #|thm word_and = |- word_and['?1] = bitwise2['?1] `/\\`
  #|thm BIT_WORD_AND = |- ∀ x y : word('N), ∀ k : num, bit k (word_and x y) <=> k < dimindex UNIV['N] ∧ bit k x ∧ bit k y
  #|thm BIT_WORD_AND_ALT = |- ∀ x y : word('N), ∀ k : num, bit k (word_and x y) <=> bit k x ∧ bit k y
  #|thm BITS_OF_WORD_AND = |- ∀ v w : word('N), bits_of_word (word_and v w) = INTER (bits_of_word v) (bits_of_word w)
  #|thm WORD_AND_EQ_0 = |- ∀ v w : word('N), word_and v w = word['N] 0 <=> DISJOINT (bits_of_word v) (bits_of_word w)
  #|thm WORD_OF_BITS_INTER = |- ∀ s t : num -> bool, word_of_bits['N] (INTER s t) = word_and (word_of_bits['N] s) (word_of_bits['N] t)
  #|thm WORD_AND_WORD_OF_BITS_SING = |- ∀ w : word('N), ∀ k : num, word_and w (word_of_bits['N] (INSERT k EMPTY[num])) = COND (bit k w) (word_of_bits['N] (INSERT k EMPTY[num])) (word['N] 0)
  #|thm WORD_OF_BITS_SING_AND_WORD = |- ∀ w : word('N), ∀ k : num, word_and (word_of_bits['N] (INSERT k EMPTY[num])) w = COND (bit k w) (word_of_bits['N] (INSERT k EMPTY[num])) (word['N] 0)
  #|thm WORD_AND_POW2 = |- (∀ x : word('N), ∀ k : num, word_and x (word['N] (EXP 2 k)) = word['N] (EXP 2 k * bitval (bit k x))) ∧ (∀ x : word('N), ∀ k : num, word_and (word['N] (EXP 2 k)) x = word['N] (EXP 2 k * bitval (bit k x)))
  #|thm VAL_WORD_AND_POW2 = |- (∀ x : word('N), ∀ k : num, val (word_and x (word['N] (EXP 2 k))) = EXP 2 k * bitval (bit k x)) ∧ (∀ x : word('N), ∀ k : num, val (word_and (word['N] (EXP 2 k)) x) = EXP 2 k * bitval (bit k x))
  #|thm WORD_AND_POW2_BITVAL = |- (∀ x : word('N), ∀ k : num, ∀ b : bool, word_and x (word['N] (EXP 2 k * bitval b)) = word['N] (EXP 2 k * bitval (bit k x ∧ b))) ∧ (∀ x : word('N), ∀ k : num, ∀ b : bool, word_and (word['N] (EXP 2 k * bitval b)) x = word['N] (EXP 2 k * bitval (b ∧ bit k x)))
  #|thm VAL_WORD_AND_POW2_BITVAL = |- (∀ x : word('N), ∀ k : num, ∀ b : bool, val (word_and x (word['N] (EXP 2 k * bitval b))) = EXP 2 k * bitval (bit k x ∧ b)) ∧ (∀ x : word('N), ∀ k : num, ∀ b : bool, val (word_and (word['N] (EXP 2 k * bitval b)) x) = EXP 2 k * bitval (b ∧ bit k x))
  #|thm VAL_WORD_AND_LE = |- (∀ x y : word('N), val (word_and x y) <= val x) ∧ (∀ x y : word('N), val (word_and x y) <= val y)
  #|thm VAL_WORD_AND_LE_MIN = |- ∀ x y : word('N), val (word_and x y) <= MIN (val x) (val y)
  #|thm VAL_WORD_AND_WORD_LE = |- (∀ x : word('N), ∀ n : num, val (word_and x (word['N] n)) <= n) ∧ (∀ x : word('N), ∀ n : num, val (word_and (word['N] n) x) <= n)
  #|thm WORD_POPCOUNT_AND = |- ∀ x y : word('N), word_popcount (word_and x y) <= MIN (word_popcount x) (word_popcount y)
  #|thm word_or = |- word_or['?1] = bitwise2['?1] `\\/`
  #|thm BIT_WORD_OR = |- ∀ x y : word('N), ∀ k : num, bit k (word_or x y) <=> k < dimindex UNIV['N] ∧ (bit k x ∨ bit k y)
  #|thm BIT_WORD_OR_ALT = |- ∀ x y : word('N), ∀ k : num, bit k (word_or x y) <=> bit k x ∨ bit k y
  #|thm BITS_OF_WORD_OR = |- ∀ v w : word('N), bits_of_word (word_or v w) = UNION (bits_of_word v) (bits_of_word w)
  #|thm WORD_OF_BITS_UNION = |- ∀ s t : num -> bool, word_of_bits['N] (UNION s t) = word_or (word_of_bits['N] s) (word_of_bits['N] t)
  #|thm VAL_WORD_OR_LE = |- (∀ x y : word('N), val x <= val (word_or x y)) ∧ (∀ x y : word('N), val y <= val (word_or x y))
  #|thm VAL_WORD_OR_LE_MAX = |- ∀ x y : word('N), MAX (val x) (val y) <= val (word_or x y)
  #|thm WORD_POPCOUNT_OR = |- ∀ x y : word('N), word_popcount (word_or x y) <= word_popcount x + word_popcount y
  #|thm WORD_POPCOUNT_OR_DISJOINT = |- ∀ x y : word('N), word_and x y = word['N] 0 ==> word_popcount (word_or x y) = word_popcount x + word_popcount y
  #|thm word_xor = |- word_xor['?1] = bitwise2['?1] (λ x y : bool, ¬(x <=> y))
  #|thm BIT_WORD_XOR = |- ∀ x y : word('N), ∀ k : num, bit k (word_xor x y) <=> k < dimindex UNIV['N] ∧ ¬(bit k x <=> bit k y)
  #|thm BIT_WORD_XOR_ALT = |- ∀ x y : word('N), ∀ k : num, bit k (word_xor x y) <=> ¬(bit k x <=> bit k y)
  #|thm VAL_WORD_ADD_AND_XOR = |- ∀ x y : word('N), val x + val y = 2 * val (word_and x y) + val (word_xor x y)
  #|thm VAL_WORD_ADD_AND_OR = |- ∀ x y : word('N), val x + val y = val (word_and x y) + val (word_or x y)
  #|thm VAL_WORD_OR_DISJOINT = |- ∀ x y : word('N), word_and x y = word['N] 0 ==> val (word_or x y) = val x + val y
  #|thm VAL_WORD_OR_AND_XOR = |- ∀ x y : word('N), val (word_or x y) = val (word_and x y) + val (word_xor x y)
  #|thm REAL_VAL_WORD_XOR = |- ∀ x y : word('N), real_of_num (val (word_xor x y)) = real_sub (real_add (real_of_num (val x)) (real_of_num (val y))) (real_mul (real_of_num 2) (real_of_num (val (word_and x y))))
  #|thm word_add = |- word_add['?1] = modular['?1] `+`
  #|thm VAL_WORD_ADD = |- ∀ x y : word('N), val (word_add x y) = MOD (val x + val y) (EXP 2 (dimindex UNIV['N]))
  #|thm VAL_WORD_ADD_CASES = |- ∀ x y : word('N), val (word_add x y) = COND (val x + val y < EXP 2 (dimindex UNIV['N])) (val x + val y) (val x + val y - EXP 2 (dimindex UNIV['N]))
  #|thm VAL_WORD_ADC_CASES = |- ∀ c x y : word('N), val c < 2 ==> val (word_add (word_add x y) c) = COND (val x + (val y + val c) < EXP 2 (dimindex UNIV['N])) (val x + (val y + val c)) (val x + (val y + val c) - EXP 2 (dimindex UNIV['N]))
  #|thm INT_VAL_WORD_ADD_CASES = |- ∀ x y : word('N), int_of_num (val (word_add x y)) = COND (int_lt (int_add (int_of_num (val x)) (int_of_num (val y))) (int_pow (int_of_num 2) (dimindex UNIV['N]))) (int_add (int_of_num (val x)) (int_of_num (val y))) (int_sub (int_add (int_of_num (val x)) (int_of_num (val y))) (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm CONG_WORD_ADD = |- ∀ x y : word('N), `==` (val (word_add x y)) (val x + val y) (num_mod (EXP 2 (dimindex UNIV['N])))
  #|thm INT_CONG_WORD_ADD = |- ∀ x y : word('N), `==` (int_of_num (val (word_add x y))) (int_add (int_of_num (val x)) (int_of_num (val y))) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm WORD_ADD = |- ∀ x y : num, word['N] (x + y) = word_add (word['N] x) (word['N] y)
  #|thm ICONG_WORD_ADD = |- ∀ x y : word('N), `==` (ival (word_add x y)) (int_add (ival x) (ival y)) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm IWORD_INT_ADD = |- ∀ x y : int, iword['N] (int_add x y) = word_add (iword['N] x) (iword['N] y)
  #|thm WORD_ADD_IMODULAR = |- word_add['N] = imodular['N] int_add
  #|thm ODD_VAL_WORD = |- ∀ n : num, ODD (val (word['N] n)) <=> ODD n
  #|thm EVEN_VAL_WORD = |- ∀ n : num, EVEN (val (word['N] n)) <=> EVEN n
  #|thm ODD_VAL_WORD_ADD = |- ∀ x y : word('N), ODD (val (word_add x y)) <=> ¬(ODD (val x) <=> ODD (val y))
  #|thm EVEN_VAL_WORD_ADD = |- ∀ x y : word('N), EVEN (val (word_add x y)) <=> EVEN (val x) <=> EVEN (val y)
  #|thm word_sub = |- word_sub['N] = modular['N] (λ x y : num, x + (EXP 2 (dimindex UNIV['N]) - y))
  #|thm VAL_WORD_SUB = |- ∀ x y : word('N), val (word_sub x y) = MOD (val x + (EXP 2 (dimindex UNIV['N]) - val y)) (EXP 2 (dimindex UNIV['N]))
  #|thm VAL_WORD_SUB_CASES = |- ∀ x y : word('N), val (word_sub x y) = COND (val y <= val x) (val x - val y) (val x + (EXP 2 (dimindex UNIV['N]) - val y))
  #|thm INT_VAL_WORD_SUB_CASES = |- ∀ x y : word('N), int_of_num (val (word_sub x y)) = COND (int_le (int_of_num (val y)) (int_of_num (val x))) (int_sub (int_of_num (val x)) (int_of_num (val y))) (int_add (int_of_num (val x)) (int_sub (int_pow (int_of_num 2) (dimindex UNIV['N])) (int_of_num (val y))))
  #|thm CONG_WORD_SUB = |- ∀ x y : word('N), `==` (val (word_sub x y) + val y) (val x) (num_mod (EXP 2 (dimindex UNIV['N])))
  #|thm INT_CONG_WORD_SUB = |- ∀ x y : word('N), `==` (int_of_num (val (word_sub x y))) (int_sub (int_of_num (val x)) (int_of_num (val y))) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm INT_VAL_WORD_SUB = |- ∀ x y : word('N), int_of_num (val (word_sub x y)) = rem (int_sub (int_of_num (val x)) (int_of_num (val y))) (int_pow (int_of_num 2) (dimindex UNIV['N]))
  #|thm ICONG_WORD_SUB = |- ∀ x y : word('N), `==` (ival (word_sub x y)) (int_sub (ival x) (ival y)) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm IWORD_INT_SUB = |- ∀ x y : int, iword['N] (int_sub x y) = word_sub (iword['N] x) (iword['N] y)
  #|thm WORD_SUB_IMODULAR = |- word_sub['N] = imodular['N] int_sub
  #|thm WORD_SUB = |- ∀ x y : num, word['N] (x - y) = COND (y <= x) (word_sub (word['N] x) (word['N] y)) (word['N] 0)
  #|thm word_neg = |- ∀ a : word('N), word_neg a = word_sub (word['N] 0) a
  #|thm ODD_VAL_WORD_SUB = |- ∀ x y : word('N), ODD (val (word_sub x y)) <=> ¬(ODD (val x) <=> ODD (val y))
  #|thm EVEN_VAL_WORD_SUB = |- ∀ x y : word('N), EVEN (val (word_sub x y)) <=> EVEN (val x) <=> EVEN (val y)
  #|thm VAL_WORD_NEG = |- ∀ x : word('N), val (word_neg x) = MOD (EXP 2 (dimindex UNIV['N]) - val x) (EXP 2 (dimindex UNIV['N]))
  #|thm VAL_WORD_NEG_CASES = |- ∀ x : word('N), val (word_neg x) = COND (val x = 0) 0 (EXP 2 (dimindex UNIV['N]) - val x)
  #|thm INT_VAL_WORD_NEG_CASES = |- ∀ x : word('N), int_of_num (val (word_neg x)) = COND (int_of_num (val x) = int_of_num 0) (int_of_num 0) (int_sub (int_pow (int_of_num 2) (dimindex UNIV['N])) (int_of_num (val x)))
  #|thm REAL_VAL_WORD_NEG_CASES = |- ∀ x : word('N), real_of_num (val (word_neg x)) = COND (real_of_num (val x) = real_of_num 0) (real_of_num 0) (real_sub (real_pow (real_of_num 2) (dimindex UNIV['N])) (real_of_num (val x)))
  #|thm INT_VAL_WORD_NEG = |- ∀ x : word('N), int_of_num (val (word_neg x)) = int_sub (int_mul (int_pow (int_of_num 2) (dimindex UNIV['N])) (int_of_num (bitval (¬(x = word['N] 0))))) (int_of_num (val x))
  #|thm REAL_VAL_WORD_NEG = |- ∀ x : word('N), real_of_num (val (word_neg x)) = real_sub (real_mul (real_pow (real_of_num 2) (dimindex UNIV['N])) (real_of_num (bitval (¬(x = word['N] 0))))) (real_of_num (val x))
  #|thm CONG_WORD_NEG = |- ∀ x : word('N), `==` (val (word_neg x) + val x) 0 (num_mod (EXP 2 (dimindex UNIV['N])))
  #|thm INT_CONG_WORD_NEG = |- ∀ x : word('N), `==` (int_of_num (val (word_neg x))) (int_neg (int_of_num (val x))) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm ICONG_WORD_NEG = |- ∀ x : word('N), `==` (ival (word_neg x)) (int_neg (ival x)) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm IWORD_INT_NEG = |- ∀ x : int, iword['N] (int_neg x) = word_neg (iword['N] x)
  #|thm WORD_NEG_AS_ADD = |- ∀ x : word('N), word_neg x = word_add (word_not x) (word['N] 1)
  #|thm WORD_NOT_AS_SUB = |- ∀ x : word('N), word_not x = word_sub (word_neg x) (word['N] 1)
  #|thm VAL_WORD_NEG_1 = |- val (word_neg (word['N] 1)) = EXP 2 (dimindex UNIV['N]) - 1
  #|thm IVAL_WORD_NEG_1 = |- ival (word_neg (word['N] 1)) = int_neg (int_of_num 1)
  #|thm IVAL_EQ_MINUS1 = |- ∀ w : word('N), ival w = int_neg (int_of_num 1) <=> w = word_neg (word['N] 1)
  #|thm WORD_NEG_1 = |- word_neg (word['N] 1) = word_not (word['N] 0)
  #|thm ODD_VAL_WORD_NEG = |- ∀ x : word('N), ODD (val (word_neg x)) <=> ODD (val x)
  #|thm EVEN_VAL_WORD_NEG = |- ∀ x : word('N), EVEN (val (word_neg x)) <=> EVEN (val x)
  #|thm word_mul = |- word_mul['?1] = modular['?1] `*`
  #|thm VAL_WORD_MUL = |- ∀ x y : word('N), val (word_mul x y) = MOD (val x * val y) (EXP 2 (dimindex UNIV['N]))
  #|thm CONG_WORD_MUL = |- ∀ x y : word('N), `==` (val (word_mul x y)) (val x * val y) (num_mod (EXP 2 (dimindex UNIV['N])))
  #|thm INT_CONG_WORD_MUL = |- ∀ x y : word('N), `==` (int_of_num (val (word_mul x y))) (int_mul (int_of_num (val x)) (int_of_num (val y))) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm WORD_MUL = |- ∀ x y : num, word['N] (x * y) = word_mul (word['N] x) (word['N] y)
  #|thm ICONG_WORD_MUL = |- ∀ x y : word('N), `==` (ival (word_mul x y)) (int_mul (ival x) (ival y)) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm IWORD_INT_MUL = |- ∀ x y : int, iword['N] (int_mul x y) = word_mul (iword['N] x) (iword['N] y)
  #|thm WORD_MUL_IMODULAR = |- word_mul['N] = imodular['N] int_mul
  #|thm ODD_VAL_WORD_MUL = |- ∀ x y : word('N), ODD (val (word_mul x y)) <=> ODD (val x) ∧ ODD (val y)
  #|thm EVEN_VAL_WORD_MUL = |- ∀ x y : word('N), EVEN (val (word_mul x y)) <=> EVEN (val x) ∨ EVEN (val y)
  #|thm word_udiv = |- word_udiv['?1] = modular['?1] DIV
  #|thm VAL_WORD_UDIV = |- ∀ x y : word('N), val (word_udiv x y) = DIV (val x) (val y)
  #|thm word_umod = |- word_umod['?1] = modular['?1] MOD
  #|thm VAL_WORD_UMOD = |- ∀ x y : word('N), val (word_umod x y) = MOD (val x) (val y)
  #|thm word_umax = |- word_umax['?1] = modular['?1] MAX
  #|thm word_imax = |- word_imax['?1] = imodular['?1] int_max
  #|thm VAL_WORD_UMAX = |- ∀ x y : word('N), val (word_umax x y) = MAX (val x) (val y)
  #|thm WORD_UMAX = |- ∀ x y : word('N), word_umax x y = COND (val x <= val y) y x
  #|thm WORD_UMAX_SYM = |- ∀ x y : word('N), word_umax x y = word_umax y x
  #|thm WORD_UMAX_ASSOC = |- ∀ x y z : word('N), word_umax x (word_umax y z) = word_umax (word_umax x y) z
  #|thm IVAL_WORD_IMAX = |- ∀ x y : word('N), ival (word_imax x y) = int_max (ival x) (ival y)
  #|thm word_umin = |- word_umin['?1] = modular['?1] MIN
  #|thm word_imin = |- word_imin['?1] = imodular['?1] int_min
  #|thm VAL_WORD_UMIN = |- ∀ x y : word('N), val (word_umin x y) = MIN (val x) (val y)
  #|thm WORD_UMIN = |- ∀ x y : word('N), word_umin x y = COND (val x <= val y) x y
  #|thm WORD_UMIN_SYM = |- ∀ x y : word('N), word_umin x y = word_umin y x
  #|thm WORD_UMIN_ASSOC = |- ∀ x y z : word('N), word_umin x (word_umin y z) = word_umin (word_umin x y) z
  #|thm IVAL_WORD_IMIN = |- ∀ x y : word('N), ival (word_imin x y) = int_min (ival x) (ival y)
  #|thm word_shl = |- ∀ x : word('N), ∀ n : num, word_shl x n = word['N] (val x * EXP 2 n)
  #|thm VAL_WORD_SHL = |- ∀ x : word('N), ∀ n : num, val (word_shl x n) = MOD (EXP 2 n * val x) (EXP 2 (dimindex UNIV['N]))
  #|thm CONG_WORD_SHL = |- ∀ x : word('N), ∀ n : num, `==` (val (word_shl x n)) (EXP 2 n * val x) (num_mod (EXP 2 (dimindex UNIV['N])))
  #|thm ICONG_WORD_SHL = |- ∀ x : word('N), ∀ n : num, `==` (ival (word_shl x n)) (int_mul (int_pow (int_of_num 2) n) (ival x)) (int_mod (int_pow (int_of_num 2) (dimindex UNIV['N])))
  #|thm BIT_WORD_SHL = |- ∀ x : word('N), ∀ n i : num, bit i (word_shl x n) <=> n <= i ∧ i < dimindex UNIV['N] ∧ bit (i - n) x
  #|thm WORD_SHL_WORD_OF_BITS = |- ∀ x : word('N), ∀ n : num, word_shl x n = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (n <= i ∧ i < dimindex UNIV['N] ∧ bit (i - n) x) i))
  #|thm WORD_SHL_0 = |- ∀ n : num, word_shl (word['N] 0) n = word['N] 0
  #|thm WORD_SHL_ZERO = |- ∀ x : word('N), word_shl x 0 = x
  #|thm WORD_SHL_TRIVIAL = |- ∀ x : word('N), ∀ n : num, dimindex UNIV['N] <= n ==> word_shl x n = word['N] 0
  #|thm WORD_SHL_COMPOSE = |- ∀ x : word('N), ∀ m n : num, word_shl (word_shl x m) n = word_shl x (m + n)
  #|thm WORD_SHL_LSB_ALT = |- ∀ x : word('N), word_shl x (dimindex UNIV['N] - 1) = COND (bit 0 x) (word['N] (EXP 2 (dimindex UNIV['N] - 1))) (word['N] 0)
  #|thm WORD_SHL_LSB = |- ∀ x : word('N), word_shl x (dimindex UNIV['N] - 1) = word['N] (EXP 2 (dimindex UNIV['N] - 1) * bitval (bit 0 x))
  #|thm WORD_SHL_WORD = |- ∀ x n : num, word_shl (word['N] x) n = word['N] (EXP 2 n * x)
  #|thm WORD_SHL_AS_IWORD = |- ∀ x : word('N), ∀ n : num, word_shl x n = iword['N] (int_mul (ival x) (int_pow (int_of_num 2) n))
  #|thm WORD_SHL_IWORD = |- ∀ x : int, ∀ n : num, word_shl (iword['N] x) n = iword['N] (int_mul (int_pow (int_of_num 2) n) x)
  #|thm WORD_MUL_EXPAND = |- ∀ x y : word('N), word_mul x y = word['N] (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) (λ i : num, bitval (bit i x) * val (word_shl y i)))
  #|thm word_ushr = |- ∀ x : word('N), ∀ n : num, word_ushr x n = word['N] (DIV (val x) (EXP 2 n))
  #|thm VAL_WORD_USHR = |- ∀ x : word('N), ∀ n : num, val (word_ushr x n) = DIV (val x) (EXP 2 n)
  #|thm WORD_USHR_EQ_0 = |- ∀ x : word('N), ∀ n : num, word_ushr x n = word['N] 0 <=> val x < EXP 2 n
  #|thm BIT_WORD_USHR = |- ∀ x : word('N), ∀ n i : num, bit i (word_ushr x n) <=> bit (i + n) x
  #|thm WORD_USHR_WORD_OF_BITS = |- ∀ x : word('N), ∀ n : num, word_ushr x n = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N] ∧ bit (i + n) x) i))
  #|thm WORD_USHR_0 = |- ∀ n : num, word_ushr (word['N] 0) n = word['N] 0
  #|thm WORD_USHR_ZERO = |- ∀ x : word('N), word_ushr x 0 = x
  #|thm WORD_USHR_COMPOSE = |- ∀ x : word('N), ∀ m n : num, word_ushr (word_ushr x m) n = word_ushr x (m + n)
  #|thm WORD_USHR_MSB_ALT = |- ∀ x : word('N), word_ushr x (dimindex UNIV['N] - 1) = COND (bit (dimindex UNIV['N] - 1) x) (word['N] 1) (word['N] 0)
  #|thm WORD_USHR_MSB = |- ∀ x : word('N), word_ushr x (dimindex UNIV['N] - 1) = word['N] (bitval (bit (dimindex UNIV['N] - 1) x))
  #|thm WORD_USHR_MSB_EQ = |- (∀ x : word('N), word_ushr x (dimindex UNIV['N] - 1) = word['N] 1 <=> bit (dimindex UNIV['N] - 1) x) ∧ (∀ x : word('N), word_ushr x (dimindex UNIV['N] - 1) = word['N] 0 <=> ¬bit (dimindex UNIV['N] - 1) x) ∧ (∀ P : bool, ∀ x : word('N), word_ushr x (dimindex UNIV['N] - 1) = COND P (word['N] 1) (word['N] 0) <=> bit (dimindex UNIV['N] - 1) x <=> P) ∧ (∀ P : bool, ∀ x : word('N), word_ushr x (dimindex UNIV['N] - 1) = COND P (word['N] 0) (word['N] 1) <=> bit (dimindex UNIV['N] - 1) x <=> ¬P)
  #|thm WORD_POPCOUNT_SHL = |- ∀ x : word('N), ∀ n : num, word_popcount (word_shl x n) <= word_popcount x
  #|thm WORD_POPCOUNT_USHR = |- ∀ x : word('N), ∀ n : num, word_popcount (word_ushr x n) <= word_popcount x
  #|thm word_ishr = |- ∀ x : word('N), ∀ n : num, word_ishr x n = iword['N] (div (ival x) (int_pow (int_of_num 2) n))
  #|thm IVAL_WORD_ISHR = |- ∀ x : word('N), ∀ n : num, ival (word_ishr x n) = div (ival x) (int_pow (int_of_num 2) n)
  #|thm WORD_ISHR_EQ_0 = |- ∀ x : word('N), ∀ n : num, word_ishr x n = word['N] 0 <=> int_le (int_of_num 0) (ival x) ∧ int_lt (ival x) (int_pow (int_of_num 2) n)
  #|thm BIT_WORD_ISHR = |- ∀ w : word('N), ∀ n i : num, bit i (word_ishr w n) <=> COND (i + n < dimindex UNIV['N]) (bit (i + n) w) (i < dimindex UNIV['N] ∧ bit (dimindex UNIV['N] - 1) w)
  #|thm WORD_ISHR_WORD_OF_BITS = |- ∀ x : word('N), ∀ n : num, word_ishr x n = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (COND (i < dimindex UNIV['N] - n) (bit (i + n) x) (bit (dimindex UNIV['N] - 1) x)) i))
  #|thm WORD_ISHR_0 = |- ∀ n : num, word_ishr (word['N] 0) n = word['N] 0
  #|thm WORD_ISHR_ZERO = |- ∀ x : word('N), word_ishr x 0 = x
  #|thm WORD_ISHR_COMPOSE = |- ∀ x : word('N), ∀ m n : num, word_ishr (word_ishr x m) n = word_ishr x (m + n)
  #|thm WORD_ISHR_UNIQUE = |- ∀ x : word('N), ∀ y : int, ∀ n : num, ival x = int_mul (int_pow (int_of_num 2) n) y ==> word_ishr x n = iword['N] y
  #|thm IVAL_WORD_ISHR_SHL_UNIQUE = |- ∀ n : num, ∀ x : word('N), ∀ y : int, ival (word_ishr (word_shl x n) n) = y <=> ival (word_shl x n) = int_mul (int_pow (int_of_num 2) n) y
  #|thm word_ror = |- ∀ n : num, ∀ w : word('N), word_ror w n = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit (MOD (i + n) (dimindex UNIV['N])) w) i))
  #|thm word_rol = |- ∀ n : num, ∀ w : word('N), word_rol w n = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit (num_of_int (rem (int_sub (int_of_num i) (int_of_num n)) (int_of_num (dimindex UNIV['N])))) w) i))
  #|thm WORD_ROR_ROL_GEN = |- ∀ w : word('N), ∀ n : num, word_ror w n = word_rol w (dimindex UNIV['N] - MOD n (dimindex UNIV['N]))
  #|thm WORD_ROL_ROR_GEN = |- ∀ w : word('N), ∀ n : num, word_rol w n = word_ror w (dimindex UNIV['N] - MOD n (dimindex UNIV['N]))
  #|thm WORD_ROR_PERIODIC = |- ∀ w : word('N), ∀ m n : num, `==` m n (num_mod (dimindex UNIV['N])) ==> word_ror w m = word_ror w n
  #|thm WORD_ROR_MOD = |- ∀ w : word('N), ∀ n : num, word_ror w n = word_ror w (MOD n (dimindex UNIV['N]))
  #|thm WORD_ROR_EQ_SELF = |- ∀ w : word('N), ∀ n : num, num_divides (dimindex UNIV['N]) n ==> word_ror w n = w
  #|thm WORD_ROR_ZERO = |- ∀ w : word('N), word_ror w 0 = w
  #|thm WORD_ROL_PERIODIC = |- ∀ w : word('N), ∀ m n : num, `==` m n (num_mod (dimindex UNIV['N])) ==> word_rol w m = word_rol w n
  #|thm WORD_ROL_MOD = |- ∀ w : word('N), ∀ n : num, word_rol w n = word_rol w (MOD n (dimindex UNIV['N]))
  #|thm WORD_ROL_EQ_SELF = |- ∀ w : word('N), ∀ n : num, num_divides (dimindex UNIV['N]) n ==> word_rol w n = w
  #|thm WORD_ROL_ZERO = |- ∀ w : word('N), word_rol w 0 = w
  #|thm WORD_ROR_ROL = |- ∀ w : word('N), ∀ n : num, n <= dimindex UNIV['N] ==> word_ror w n = word_rol w (dimindex UNIV['N] - n)
  #|thm WORD_ROL_ROR = |- ∀ w : word('N), ∀ n : num, n <= dimindex UNIV['N] ==> word_rol w n = word_ror w (dimindex UNIV['N] - n)
  #|thm WORD_ROR_SHIFTS = |- ∀ w : word('N), ∀ n : num, n <= dimindex UNIV['N] ==> word_ror w n = word_or (word_ushr w n) (word_shl w (dimindex UNIV['N] - n))
  #|thm WORD_ROL_SHIFTS = |- ∀ w : word('N), ∀ n : num, n <= dimindex UNIV['N] ==> word_rol w n = word_or (word_shl w n) (word_ushr w (dimindex UNIV['N] - n))
  #|thm BIT_WORD_ROR = |- ∀ w : word('N), ∀ n i : num, bit i (word_ror w n) <=> COND (i + MOD n (dimindex UNIV['N]) < dimindex UNIV['N]) (bit (i + MOD n (dimindex UNIV['N])) w) (i < dimindex UNIV['N] ∧ bit (i + MOD n (dimindex UNIV['N]) - dimindex UNIV['N]) w)
  #|thm BIT_WORD_ROL = |- ∀ w : word('N), ∀ n i : num, bit i (word_rol w n) <=> COND (i < MOD n (dimindex UNIV['N])) (bit (i + (dimindex UNIV['N] - MOD n (dimindex UNIV['N]))) w) (i < dimindex UNIV['N] ∧ bit (i - MOD n (dimindex UNIV['N])) w)
  #|thm WORD_ROR_COMPOSE = |- ∀ x : word('N), ∀ m n : num, word_ror (word_ror x m) n = word_ror x (m + n)
  #|thm WORD_ROL_COMPOSE = |- ∀ x : word('N), ∀ m n : num, word_rol (word_rol x m) n = word_rol x (m + n)
  #|thm VAL_WORD_ROR = |- ∀ w : word('N), ∀ k : num, k <= dimindex UNIV['N] ==> val (word_ror w k) = EXP 2 (dimindex UNIV['N] - k) * MOD (val w) (EXP 2 k) + DIV (val w) (EXP 2 k)
  #|thm VAL_WORD_ROL = |- ∀ w : word('N), ∀ k : num, k <= dimindex UNIV['N] ==> val (word_rol w k) = EXP 2 k * MOD (val w) (EXP 2 (dimindex UNIV['N] - k)) + DIV (val w) (EXP 2 (dimindex UNIV['N] - k))
  #|thm word_ule = |- word_ule['?1] = relational2['?1] `<=`
  #|thm word_uge = |- word_uge['?1] = relational2['?1] `>=`
  #|thm word_ult = |- word_ult['?1] = relational2['?1] `<`
  #|thm word_ugt = |- word_ugt['?1] = relational2['?1] `>`
  #|thm word_ile = |- word_ile['?1] = irelational2['?1] int_le
  #|thm word_ige = |- word_ige['?1] = irelational2['?1] int_ge
  #|thm word_ilt = |- word_ilt['?1] = irelational2['?1] int_lt
  #|thm word_igt = |- word_igt['?1] = irelational2['?1] int_gt
  #|thm WORD_ULT = |- ∀ x y : word('N), word_ult x y <=> val x < val y
  #|thm WORD_ULE = |- ∀ x y : word('N), word_ule x y <=> val x <= val y
  #|thm WORD_UGT = |- ∀ x y : word('N), word_ugt x y <=> val x > val y
  #|thm WORD_UGE = |- ∀ x y : word('N), word_uge x y <=> val x >= val y
  #|thm WORD_ILT = |- ∀ x y : word('N), word_ilt x y <=> int_lt (ival x) (ival y)
  #|thm WORD_ILE = |- ∀ x y : word('N), word_ile x y <=> int_le (ival x) (ival y)
  #|thm WORD_IGT = |- ∀ x y : word('N), word_igt x y <=> int_gt (ival x) (ival y)
  #|thm WORD_IGE = |- ∀ x y : word('N), word_ige x y <=> int_ge (ival x) (ival y)
  #|thm word_zx = |- ∀ w : word('M), word_zx['M, 'N] w = word['N] (val w)
  #|thm VAL_WORD_ZX_GEN = |- ∀ x : word('M), val (word_zx['M, 'N] x) = MOD (val x) (EXP 2 (dimindex UNIV['N]))
  #|thm VAL_WORD_ZX = |- ∀ x : word('M), dimindex UNIV['M] <= dimindex UNIV['N] ==> val (word_zx['M, 'N] x) = val x
  #|thm WORD_ZX_ZX = |- ∀ x : word('M), dimindex UNIV['M] <= dimindex UNIV['N] ==> word_zx['N, 'M] (word_zx['M, 'N] x) = x
  #|thm WORD_ZX_0 = |- word_zx['M, 'N] (word['M] 0) = word['N] 0
  #|thm WORD_ZX_TRIVIAL = |- ∀ x : word('N), word_zx['N, 'N] x = x
  #|thm WORD_ZX_WORD = |- ∀ n : num, word_zx['M, 'N] (word['M] n) = word['N] (MOD n (EXP 2 (dimindex UNIV['M])))
  #|thm WORD_ZX_WORD_SIMPLE = |- ∀ n : num, dimindex UNIV['N] <= dimindex UNIV['M] ==> word_zx['M, 'N] (word['M] n) = word['N] n
  #|thm WORD_ZX_1 = |- word_zx['M, 'N] (word['M] 1) = word['N] 1
  #|thm WORD_ZX_BITVAL = |- ∀ b : bool, word_zx['M, 'N] (word['M] (bitval b)) = word['N] (bitval b)
  #|thm BIT_WORD_ZX = |- ∀ x : word('M), ∀ i : num, bit i (word_zx['M, 'N] x) <=> i < dimindex UNIV['N] ∧ bit i x
  #|thm WORD_ZX_AND = |- ∀ x y : word('M), word_zx['M, 'N] (word_and x y) = word_and (word_zx['M, 'N] x) (word_zx['M, 'N] y)
  #|thm WORD_ZX_OR = |- ∀ x y : word('M), word_zx['M, 'N] (word_or x y) = word_or (word_zx['M, 'N] x) (word_zx['M, 'N] y)
  #|thm WORD_ZX_XOR = |- ∀ x y : word('M), word_zx['M, 'N] (word_xor x y) = word_xor (word_zx['M, 'N] x) (word_zx['M, 'N] y)
  #|thm WORD_ZX_NOT = |- ∀ x : word('M), dimindex UNIV['N] <= dimindex UNIV['M] ==> word_zx['M, 'N] (word_not x) = word_not (word_zx['M, 'N] x)
  #|thm WORD_ZX_ADD = |- ∀ x y : word('M), dimindex UNIV['N] <= dimindex UNIV['M] ==> word_zx['M, 'N] (word_add x y) = word_add (word_zx['M, 'N] x) (word_zx['M, 'N] y)
  #|thm WORD_ZX_MUL = |- ∀ x y : word('M), dimindex UNIV['N] <= dimindex UNIV['M] ==> word_zx['M, 'N] (word_mul x y) = word_mul (word_zx['M, 'N] x) (word_zx['M, 'N] y)
  #|thm WORD_ZX_NEG = |- ∀ x : word('M), dimindex UNIV['N] <= dimindex UNIV['M] ==> word_zx['M, 'N] (word_neg x) = word_neg (word_zx['M, 'N] x)
  #|thm WORD_ZX_SUB = |- ∀ x y : word('M), dimindex UNIV['N] <= dimindex UNIV['M] ==> word_zx['M, 'N] (word_sub x y) = word_sub (word_zx['M, 'N] x) (word_zx['M, 'N] y)
  #|thm WORD_ZX_SHL = |- ∀ x : word('M), ∀ n : num, dimindex UNIV['N] <= dimindex UNIV['M] ==> word_zx['M, 'N] (word_shl x n) = word_shl (word_zx['M, 'N] x) n
  #|thm word_sx = |- ∀ w : word('M), word_sx['M, 'N] w = iword['N] (ival w)
  #|thm IVAL_WORD_SX = |- ∀ x : word('M), dimindex UNIV['M] <= dimindex UNIV['N] ==> ival (word_sx['M, 'N] x) = ival x
  #|thm WORD_SX_SX = |- ∀ x : word('M), dimindex UNIV['M] <= dimindex UNIV['N] ==> word_sx['N, 'M] (word_sx['M, 'N] x) = x
  #|thm WORD_SX_0 = |- word_sx['M, 'N] (word['M] 0) = word['N] 0
  #|thm WORD_SX_TRIVIAL = |- ∀ x : word('N), word_sx['N, 'N] x = x
  #|thm WORD_SX_ZX = |- ∀ x : word('M), dimindex UNIV['N] <= dimindex UNIV['M] ==> word_sx['M, 'N] x = word_zx['M, 'N] x
  #|thm word_sxfrom = [x : word('N), n : num] |- word_sxfrom n x = word_ishr (word_shl x (dimindex UNIV['N] - 1 - n)) (dimindex UNIV['N] - 1 - n)
  #|thm BIT_WORD_SXFROM = |- ∀ n i : num, ∀ x : word('N), bit i (word_sxfrom n x) <=> i < dimindex UNIV['N] ∧ bit (MIN n i) x
  #|thm IVAL_WORD_SXFROM_UNIQUE = |- ∀ w : word('N), ∀ k : num, ∀ x : int, k < dimindex UNIV['N] ==> (ival (word_sxfrom k w) = x <=> int_le (int_neg (int_pow (int_of_num 2) k)) x ∧ int_lt x (int_pow (int_of_num 2) k) ∧ `==` (ival w) x (int_mod (int_pow (int_of_num 2) (k + 1))))
  #|thm word_cand = |- ∀ x y : word('N), word_cand x y = COND (¬(x = word['N] 0) ∧ ¬(y = word['N] 0)) (word['N] 1) (word['N] 0)
  #|thm word_cor = |- ∀ x y : word('N), word_cor x y = COND (¬(x = word['N] 0) ∨ ¬(y = word['N] 0)) (word['N] 1) (word['N] 0)
  #|thm WORD_CAND = |- ∀ x y : word('N), word_cand x y = COND (x = word['N] 0 ∨ y = word['N] 0) (word['N] 0) (word['N] 1)
  #|thm WORD_COR = |- ∀ x y : word('N), word_cor x y = COND (x = word['N] 0 ∧ y = word['N] 0) (word['N] 0) (word['N] 1)
  #|thm WORD_CAND_NE_0 = |- ∀ x y : word('N), ¬(word_cand x y = word['N] 0) <=> ¬(x = word['N] 0) ∧ ¬(y = word['N] 0)
  #|thm WORD_COR_NE_0 = |- ∀ x y : word('N), ¬(word_cor x y = word['N] 0) <=> ¬(x = word['N] 0) ∨ ¬(y = word['N] 0)
  #|thm WORD_CAND_EQ_0 = |- ∀ x y : word('N), word_cand x y = word['N] 0 <=> x = word['N] 0 ∨ y = word['N] 0
  #|thm WORD_COR_EQ_0 = |- ∀ x y : word('N), word_cor x y = word['N] 0 <=> x = word['N] 0 ∧ y = word['N] 0
  #|thm VAL_WORD_CAND = |- ∀ x y : word('N), val (word_cand x y) = COND (¬(val x = 0) ∧ ¬(val y = 0)) 1 0
  #|thm VAL_WORD_COR = |- ∀ x y : word('N), val (word_cor x y) = COND (¬(val x = 0) ∨ ¬(val y = 0)) 1 0
  #|thm BIT_WORD_CAND = |- ∀ i : num, ∀ x y : word('N), bit i (word_cand x y) <=> i = 0 ∧ ¬(x = word['N] 0) ∧ ¬(y = word['N] 0)
  #|thm BIT_WORD_COR = |- ∀ i : num, ∀ x y : word('N), bit i (word_cor x y) <=> i = 0 ∧ (¬(x = word['N] 0) ∨ ¬(y = word['N] 0))
  #|thm word_join = |- ∀ v : word('M), ∀ w : word('N), word_join['M, 'N, 'P] v w = word['P] (EXP 2 (dimindex UNIV['N]) * val v + val w)
  #|thm VAL_WORD_JOIN = |- ∀ v : word('M), ∀ w : word('N), val (word_join['M, 'N, 'P] v w) = MOD (EXP 2 (dimindex UNIV['N]) * val v + val w) (EXP 2 (dimindex UNIV['P]))
  #|thm BIT_WORD_JOIN_GEN = |- ∀ e h l i : num, l < EXP 2 e ==> (ODD (DIV (EXP 2 e * h + l) (EXP 2 i)) <=> COND (i < e) (ODD (DIV l (EXP 2 i))) (ODD (DIV h (EXP 2 (i - e)))))
  #|thm BIT_WORD_JOIN = |- ∀ v : word('M), ∀ w : word('N), ∀ i : num, bit i (word_join['M, 'N, 'P] v w) <=> i < dimindex UNIV['P] ∧ COND (i < dimindex UNIV['N]) (bit i w) (bit (i - dimindex UNIV['N]) v)
  #|thm VAL_WORD_JOIN_SIMPLE = |- ∀ v : word('M), ∀ w : word('N), dimindex UNIV['M] + dimindex UNIV['N] = dimindex UNIV['P] ==> val (word_join['M, 'N, 'P] v w) = EXP 2 (dimindex UNIV['N]) * val v + val w
  #|thm WORD_JOIN_NOT = |- ∀ v : word('M), ∀ w : word('N), dimindex UNIV['P] <= dimindex UNIV['M] + dimindex UNIV['N] ==> word_join['M, 'N, 'P] (word_not v) (word_not w) = word_not (word_join['M, 'N, 'P] v w)
  #|thm word_subword = |- ∀ w : word('M), ∀ pos len : num, word_subword['M, 'N] w (pos, len) = word['N] (MOD (DIV (val w) (EXP 2 pos)) (EXP 2 len))
  #|thm VAL_WORD_SUBWORD = |- ∀ pos len : num, ∀ w : word('M), val (word_subword['M, 'N] w (pos, len)) = MOD (DIV (val w) (EXP 2 pos)) (EXP 2 (MIN len (dimindex UNIV['N])))
  #|thm VAL_WORD_SUBWORD_DIMINDEX = |- ∀ pos : num, ∀ w : word('M), val (word_subword['M, 'N] w (pos, dimindex UNIV['N])) = MOD (DIV (val w) (EXP 2 pos)) (EXP 2 (dimindex UNIV['N]))
  #|thm VAL_WORD_SUBWORD_SIMPLE = |- ∀ w : word('M), val (word_subword['M, 'N] w (0, dimindex UNIV['N])) = MOD (val w) (EXP 2 (dimindex UNIV['N]))
  #|thm WORD_SUBWORD_WORD = |- ∀ n pos len : num, pos + len <= dimindex UNIV['N] ==> word_subword['N, '?1] (word['N] n) (pos, len) = word['?1] (MOD (DIV n (EXP 2 pos)) (EXP 2 len))
  #|thm BIT_WORD_SUBWORD = |- ∀ pos len : num, ∀ w : word('M), ∀ i : num, bit i (word_subword['M, 'N] w (pos, len)) <=> i < MIN len (dimindex UNIV['N]) ∧ bit (pos + i) w
  #|thm WORD_SUBWORD_0 = |- ∀ pos len : num, word_subword['?2, '?1] (word['?2] 0) (pos, len) = word['?1] 0
  #|thm WORD_SUBWORD_JOIN_SELF = |- ∀ w : word('N), ∀ k : num, k <= dimindex UNIV['N] ==> word_subword[tybit0('N), 'N] (word_join['N, 'N, tybit0('N)] w w) (k, dimindex UNIV['N]) = word_ror w k
  #|thm VAL_WORD_SUBWORD_JOIN = |- ∀ h l : word('N), ∀ n m : num, m <= dimindex UNIV['N] ==> val (word_subword[tybit0('N), 'N] (word_join['N, 'N, tybit0('N)] h l) (n, m)) = MOD (DIV (EXP 2 (dimindex UNIV['N]) * val h + val l) (EXP 2 n)) (EXP 2 m)
  #|thm WORD_SUBWORD_JOIN_LOWER = |- ∀ h : word('M), ∀ l : word('N), ∀ pos len : num, pos + len <= dimindex UNIV['N] ∧ dimindex UNIV['N] <= dimindex UNIV['P] ==> word_subword['P, 'Q] (word_join['M, 'N, 'P] h l) (pos, len) = word_subword['N, 'Q] l (pos, len)
  #|thm WORD_SUBWORD_JOIN_UPPER = |- ∀ h : word('M), ∀ l : word('N), ∀ pos len : num, dimindex UNIV['N] <= pos ∧ pos + len <= dimindex UNIV['P] ==> word_subword['P, 'Q] (word_join['M, 'N, 'P] h l) (pos, len) = word_subword['M, 'Q] h (pos - dimindex UNIV['N], len)
  #|thm WORD_SUBWORD_SUBWORD = |- ∀ x : word('M), ∀ pos1 len1 pos2 len2 : num, len1 <= dimindex UNIV['N] ∧ dimindex UNIV['N] <= dimindex UNIV['M] ==> word_subword['N, 'P] (word_subword['M, 'N] x (pos1, len1)) (pos2, len2) = word_subword['M, 'P] x (pos1 + pos2, MIN len2 (len1 - pos2))
  #|thm WORD_SUBWORD_TRIVIAL = |- ∀ x : word('N), ∀ n : num, dimindex UNIV['N] <= n ==> word_subword['N, 'N] x (0, n) = x
  #|thm WORD_SUBWORD_DIMINDEX = |- ∀ x : word('N), ∀ k : num, word_subword['N, 'M] x (k, dimindex UNIV['M]) = word_zx['N, 'M] (word_ushr x k)
  #|thm WORD_ZX_SUBWORD = |- ∀ x : word('N), word_zx['N, 'M] x = word_subword['N, 'M] x (0, dimindex UNIV['M])
  #|thm VAL_WORD_SUBWORD_JOIN_FULL = |- ∀ h l : word('N), ∀ k : num, k <= dimindex UNIV['N] ==> val (word_subword[tybit0('N), 'N] (word_join['N, 'N, tybit0('N)] h l) (k, dimindex UNIV['N])) = EXP 2 (dimindex UNIV['N] - k) * MOD (val h) (EXP 2 k) + DIV (val l) (EXP 2 k)
  #|thm WORD_SUBWORD_JOIN_AS_USHR = |- ∀ x : word('N), ∀ k : num, word_subword[tybit0('N), 'N] (word_join['N, 'N, tybit0('N)] (word['N] 0) x) (k, dimindex UNIV['N]) = word_ushr x k
  #|thm WORD_SUBWORD_JOIN_AS_SHL = |- ∀ x : word('N), ∀ k : num, k <= dimindex UNIV['N] ==> word_subword[tybit0('N), 'N] (word_join['N, 'N, tybit0('N)] x (word['N] 0)) (k, dimindex UNIV['N]) = word_shl x (dimindex UNIV['N] - k)
  #|thm WORD_SUBWORD_AS_USHR = |- ∀ x : word('N), ∀ k l : num, dimindex UNIV['N] <= k + l ==> word_subword['N, 'N] x (k, l) = word_ushr x k
  #|thm WORD_USHR_AS_SUBWORD = |- ∀ x : word('N), ∀ k : num, word_ushr x k = word_subword['N, 'N] x (k, dimindex UNIV['N] - k)
  #|thm WORD_SHL_SUBWORD = |- ∀ x : word('N), ∀ d l : num, dimindex UNIV['N] <= l + d ==> word_shl (word_subword['N, 'N] x (0, l)) d = word_shl x d
  #|thm WORD_SUBWORD_AND = |- ∀ x y : word('M), ∀ pos len : num, word_subword['M, 'N] (word_and x y) (pos, len) = word_and (word_subword['M, 'N] x (pos, len)) (word_subword['M, 'N] y (pos, len))
  #|thm WORD_SUBWORD_OR = |- ∀ x y : word('M), ∀ pos len : num, word_subword['M, 'N] (word_or x y) (pos, len) = word_or (word_subword['M, 'N] x (pos, len)) (word_subword['M, 'N] y (pos, len))
  #|thm WORD_SUBWORD_XOR = |- ∀ x y : word('M), ∀ pos len : num, word_subword['M, 'N] (word_xor x y) (pos, len) = word_xor (word_subword['M, 'N] x (pos, len)) (word_subword['M, 'N] y (pos, len))
  #|thm WORD_SUBWORD_NOT = |- ∀ x : word('M), ∀ pos len : num, dimindex UNIV['N] <= len ∧ pos + len <= dimindex UNIV['M] ==> word_subword['M, 'N] (word_not x) (pos, len) = word_not (word_subword['M, 'N] x (pos, len))
  #|thm WORD_SUBWORD_ADD = [pos : num, len : num] |- ∀ x y : word('N), dimindex UNIV['M] = len ∧ pos + len <= dimindex UNIV['N] ∧ MOD (val x) (EXP 2 pos) + MOD (val y) (EXP 2 pos) < EXP 2 pos ==> word_subword['N, 'M] (word_add x y) (pos, len) = word_add (word_subword['N, 'M] x (pos, len)) (word_subword['N, 'M] y (pos, len))
  #|thm WORD_SUBWORD_AS_IWORD = |- ∀ w : word('N), ∀ pos len : num, pos + len <= dimindex UNIV['N] ==> word_subword['N, 'M] w (pos, len) = iword['M] (rem (div (ival w) (int_pow (int_of_num 2) pos)) (int_pow (int_of_num 2) len))
  #|thm `WORD_SUBWORD_IWORD#v1` = |- ∀ x : int, ∀ pos len : num, pos + len <= dimindex UNIV['N] ==> word_subword['N, 'M] (iword['N] x) (pos, len) = iword['M] (rem (div x (int_pow (int_of_num 2) pos)) (int_pow (int_of_num 2) len))
  #|thm WORD_SUBWORD_IWORD = |- ∀ x : int, ∀ pos len : num, pos + len <= dimindex UNIV['N] ==> word_subword['N, 'N] (iword['N] x) (pos, len) = iword['N] (rem (div x (int_pow (int_of_num 2) pos)) (int_pow (int_of_num 2) len))
  #|thm WORD_SUBWORD_AS_USHR_SHL = |- ∀ x : word('N), ∀ pos len : num, pos + len <= dimindex UNIV['N] ==> word_subword['N, 'N] x (pos, len) = word_ushr (word_shl x (dimindex UNIV['N] - (pos + len))) (dimindex UNIV['N] - len)
  #|thm WORD_SXFROM_SUBWORD_AS_ISHR_SHL = |- ∀ x : word('N), ∀ pos len : num, pos + len <= dimindex UNIV['N] ∧ 0 < len ==> word_sxfrom (len - 1) (word_subword['N, 'N] x (pos, len)) = word_ishr (word_shl x (dimindex UNIV['N] - (pos + len))) (dimindex UNIV['N] - len)
  #|thm VAL_EXPAND_SUBWORDS = |- ∀ k m : num, ∀ x : word('N), dimindex UNIV['M] = k ∧ dimindex UNIV['N] = k * m ==> nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < m) i)) (λ i : num, EXP 2 (k * i) * val (word_subword['N, 'M] x (k * i, k))) = val x
  #|thm VAL_SUBWORDS_EQ = |- ∀ k m : num, ∀ f : num -> num, ∀ x : word('N), dimindex UNIV['M] = k ∧ dimindex UNIV['N] = k * m ==> ((∀ i : num, i < m ==> val (word_subword['N, 'M] x (k * i, k)) = f i) <=> (∀ i : num, i < m ==> f i < EXP 2 k) ∧ val x = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < m) i)) (λ i : num, EXP 2 (k * i) * f i))
  #|thm WORD_SUBWORDS_EQ = |- ∀ k m : num, ∀ f : num -> num, ∀ x : word('N), dimindex UNIV['M] = k ∧ dimindex UNIV['N] = k * m ==> ((∀ i : num, i < m ==> val (word_subword['N, 'M] x (k * i, k)) = f i) <=> (∀ i : num, i < m ==> f i < EXP 2 k) ∧ word['N] (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < m) i)) (λ i : num, EXP 2 (k * i) * f i)) = x)
  #|thm word_insert = |- ∀ x' : word('M), ∀ len : num, ∀ x : word('N), ∀ pos : num, word_insert['N, 'M, 'P] x (pos, len) x' = word['P] (EXP 2 (pos + len) * DIV (val x) (EXP 2 (pos + len)) + (EXP 2 pos * MOD (val x') (EXP 2 len) + MOD (val x) (EXP 2 pos)))
  #|thm BIT_WORD_INSERT = |- ∀ x : word('N), ∀ x' : word('M), ∀ pos len i : num, bit i (word_insert['N, 'M, 'P] x (pos, len) x') <=> i < dimindex UNIV['P] ∧ COND (pos <= i ∧ i < pos + len) (bit (i - pos) x') (bit i x)
  #|thm WORD_SUBWORD_INSERT_OUTER = |- ∀ x : word('M), ∀ y : word('N), ∀ pos1 len1 pos2 len2 : num, pos2 + len2 <= dimindex UNIV['P] ∧ (pos2 + len2 <= pos1 ∨ pos1 + len1 <= pos2) ==> word_subword['P, 'Q] (word_insert['M, 'N, 'P] x (pos1, len1) y) (pos2, len2) = word_subword['M, 'Q] x (pos2, len2)
  #|thm WORD_SUBWORD_INSERT_INNER = |- ∀ x : word('M), ∀ y : word('N), ∀ pos1 len1 pos2 len2 : num, pos2 + len2 <= dimindex UNIV['P] ∧ pos1 <= pos2 ∧ pos2 + len2 <= pos1 + len1 ==> word_subword['P, 'Q] (word_insert['M, 'N, 'P] x (pos1, len1) y) (pos2, len2) = word_subword['N, 'Q] y (pos2 - pos1, len2)
  #|thm word_duplicate = |- ∀ x : word('M), word_duplicate['M, 'N] x = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (bit (MOD i (dimindex UNIV['M])) x) i))
  #|thm BIT_WORD_DUPLICATE = |- ∀ x : word('M), ∀ i : num, bit i (word_duplicate['M, 'N] x) <=> i < dimindex UNIV['N] ∧ bit (MOD i (dimindex UNIV['M])) x
  #|thm WORD_DUPLICATE_REFL = |- ∀ x : word('N), word_duplicate['N, 'N] x = x
  #|thm WORD_DUPLICATE_DOUBLE = |- ∀ x : word('M), word_duplicate[tybit0('M), 'N] (word_join['M, 'M, tybit0('M)] x x) = word_duplicate['M, 'N] x
  #|thm WORD_SUBWORD_DUPLICATE = |- ∀ x : word('M), ∀ pos len : num, MOD pos (dimindex UNIV['M]) + len <= dimindex UNIV['M] ∧ pos + len <= dimindex UNIV['N] ==> word_subword['N, 'P] (word_duplicate['M, 'N] x) (pos, len) = word_subword['M, 'P] x (MOD pos (dimindex UNIV['M]), len)
  #|thm WORD_SUBWORD_DUPLICATE_DUPLICATE = |- ∀ x : word('M), ∀ pos len : num, MOD pos (dimindex UNIV['M]) = 0 ∧ dimindex UNIV['P] <= len ∧ pos + len <= dimindex UNIV['N] ==> word_subword['N, 'P] (word_duplicate['M, 'N] x) (pos, len) = word_duplicate['M, 'P] x
  #|thm VAL_WORD_DUPLICATE = |- ∀ x : word('M), ∀ k : num, dimindex UNIV['N] <= k * dimindex UNIV['M] ==> val (word_duplicate['M, 'N] x) = MOD (DIV (EXP 2 (k * dimindex UNIV['M]) - 1) (EXP 2 (dimindex UNIV['M]) - 1) * val x) (EXP 2 (dimindex UNIV['N]))
  #|thm WORD_DUPLICATE = |- ∀ m k : num, dimindex UNIV['N] <= k * dimindex UNIV['M] ==> word_duplicate['M, 'N] (word['M] m) = word['N] (DIV (EXP 2 (k * dimindex UNIV['M]) - 1) (EXP 2 (dimindex UNIV['M]) - 1) * MOD m (EXP 2 (dimindex UNIV['M])))
  #|thm WORD_SUBWORD_ZX = |- ∀ x : word('M), ∀ pos len : num, MIN (pos + dimindex UNIV['P]) (dimindex UNIV['M]) <= dimindex UNIV['N] ==> word_subword['N, 'P] (word_zx['M, 'N] x) (pos, len) = word_subword['M, 'P] x (pos, len)
  #|thm WORD_SUBWORD_ZX_TRIVIAL = |- ∀ x : word('M), ∀ pos len : num, MIN (dimindex UNIV['M]) (dimindex UNIV['N]) <= pos ==> word_subword['N, 'P] (word_zx['M, 'N] x) (pos, len) = word['P] 0
  #|thm BIT_WORD_ADD = |- ∀ x y : word('N), ∀ i : num, bit i (word_add x y) <=> i < dimindex UNIV['N] ∧ ((bit i x <=> bit i y) <=> ¬(i = 0) ∧ (bit (i - 1) x ∧ bit (i - 1) y ∨ (bit (i - 1) x ∨ bit (i - 1) y) ∧ ¬bit (i - 1) (word_add x y)))
  #|thm BIT_WORD_SUB = |- ∀ x y : word('N), ∀ i : num, bit i (word_sub x y) <=> i < dimindex UNIV['N] ∧ ((bit i x <=> bit i y) <=> ¬(i = 0) ∧ (¬bit (i - 1) x ∧ bit (i - 1) y ∨ (¬bit (i - 1) x ∨ bit (i - 1) y) ∧ bit (i - 1) (word_sub x y)))
  #|thm BIT_WORD_NEG = |- ∀ x : word('N), ∀ i : num, bit i (word_neg x) <=> i < dimindex UNIV['N] ∧ (bit i x <=> i = 0 ∨ ¬bit (i - 1) x ∧ ¬bit (i - 1) (word_neg x))
  #|thm BIT_WORD_ADD_CLAUSES = |- (∀ x y : word('N), bit 0 (word_add x y) <=> ¬(bit 0 x <=> bit 0 y)) ∧ (∀ x y : word('N), ∀ i : num, bit (i + 1) (word_add x y) <=> i + 1 < dimindex UNIV['N] ∧ ((bit (i + 1) x <=> bit (i + 1) y) <=> bit i x ∧ bit i y ∨ (bit i x ∨ bit i y) ∧ ¬bit i (word_add x y)))
  #|thm BIT_WORD_SUB_CLAUSES = |- (∀ x y : word('N), bit 0 (word_sub x y) <=> ¬(bit 0 x <=> bit 0 y)) ∧ (∀ x y : word('N), ∀ i : num, bit (i + 1) (word_sub x y) <=> i + 1 < dimindex UNIV['N] ∧ ((bit (i + 1) x <=> bit (i + 1) y) <=> ¬bit i x ∧ bit i y ∨ (¬bit i x ∨ bit i y) ∧ bit i (word_sub x y)))
  #|thm BIT_WORD_NEG_CLAUSES = |- (∀ x : word('N), bit 0 (word_neg x) <=> bit 0 x) ∧ (∀ x : word('N), ∀ i : num, bit (i + 1) (word_neg x) <=> i + 1 < dimindex UNIV['N] ∧ (bit (i + 1) x <=> ¬bit i x ∧ ¬bit i (word_neg x)))
  #|thm LE_VAL_MOD_STEP = |- ∀ x y : word('N), ∀ i : num, MOD (val x) (EXP 2 (i + 1)) <= MOD (val y) (EXP 2 (i + 1)) <=> ¬bit i x ∧ bit i y ∨ (bit i x <=> bit i y) ∧ MOD (val x) (EXP 2 i) <= MOD (val y) (EXP 2 i)
  #|thm LT_VAL_MOD_STEP = |- ∀ x y : word('N), ∀ i : num, MOD (val x) (EXP 2 (i + 1)) < MOD (val y) (EXP 2 (i + 1)) <=> ¬bit i x ∧ bit i y ∨ (bit i x <=> bit i y) ∧ MOD (val x) (EXP 2 i) < MOD (val y) (EXP 2 i)
  #|thm WORD_ADD_0 = |- (∀ x : word('N), word_add x (word['N] 0) = x) ∧ (∀ x : word('N), word_add (word['N] 0) x = x)
  #|thm WORD_ADD_SYM = |- ∀ x y : word('N), word_add x y = word_add y x
  #|thm WORD_ADD_ASSOC = |- ∀ x y z : word('N), word_add x (word_add y z) = word_add (word_add x y) z
  #|thm WORD_ADD_AC = [y : word('?1), x : word('?1), z : word('?1)] |- word_add x y = word_add y x ∧ word_add (word_add x y) z = word_add x (word_add y z) ∧ word_add x (word_add y z) = word_add y (word_add x z)
  #|thm WORD_MUL_0 = |- (∀ x : word('N), word_mul x (word['N] 0) = word['N] 0) ∧ (∀ x : word('N), word_mul (word['N] 0) x = word['N] 0)
  #|thm WORD_MUL_SYM = |- ∀ x y : word('N), word_mul x y = word_mul y x
  #|thm WORD_MUL_ASSOC = |- ∀ x y z : word('N), word_mul x (word_mul y z) = word_mul (word_mul x y) z
  #|thm WORD_MUL_AC = [y : word('?1), x : word('?1), z : word('?1)] |- word_mul x y = word_mul y x ∧ word_mul (word_mul x y) z = word_mul x (word_mul y z) ∧ word_mul x (word_mul y z) = word_mul y (word_mul x z)
  #|thm WORD_SUB_0 = |- ∀ x : word('N), word_sub x (word['N] 0) = x
  #|thm WORD_SUB_LZERO = |- ∀ x : word('N), word_sub (word['N] 0) x = word_neg x
  #|thm WORD_SUB_EQ_0 = |- ∀ x y : word('N), word_sub x y = word['N] 0 <=> x = y
  #|thm WORD_SUB_REFL = |- ∀ x : word('N), word_sub x x = word['N] 0
  #|thm WORD_NEG_NEG = |- ∀ x : word('N), word_neg (word_neg x) = x
  #|thm WORD_NEG_0 = |- word_neg (word['?1] 0) = word['?1] 0
  #|thm WORD_NEG_SUB = |- ∀ x y : word('N), word_neg (word_sub x y) = word_sub y x
  #|thm WORD_NEG_EQ_0 = |- ∀ x : word('N), word_neg x = word['N] 0 <=> x = word['N] 0
  #|thm WORD_NOT_NOT = |- ∀ x : word('N), word_not (word_not x) = x
  #|thm WORD_AND_REFL = |- ∀ x : word('N), word_and x x = x
  #|thm WORD_AND_0 = |- (∀ x : word('N), word_and x (word['N] 0) = word['N] 0) ∧ (∀ x : word('N), word_and (word['N] 0) x = word['N] 0)
  #|thm WORD_AND_NOT0 = |- (∀ x : word('N), word_and x (word_not (word['N] 0)) = x) ∧ (∀ x : word('N), word_and (word_not (word['N] 0)) x = x)
  #|thm WORD_AND_SYM = |- ∀ x y : word('N), word_and x y = word_and y x
  #|thm WORD_AND_ASSOC = |- ∀ x y z : word('N), word_and x (word_and y z) = word_and (word_and x y) z
  #|thm WORD_OR_REFL = |- ∀ x : word('N), word_or x x = x
  #|thm WORD_OR_0 = |- (∀ x : word('N), word_or x (word['N] 0) = x) ∧ (∀ x : word('N), word_or (word['N] 0) x = x)
  #|thm WORD_OR_NOT0 = |- (∀ x : word('N), word_or x (word_not (word['N] 0)) = word_not (word['N] 0)) ∧ (∀ x : word('N), word_or (word_not (word['N] 0)) x = word_not (word['N] 0))
  #|thm WORD_OR_SYM = |- ∀ x y : word('N), word_or x y = word_or y x
  #|thm WORD_OR_ASSOC = |- ∀ x y z : word('N), word_or x (word_or y z) = word_or (word_or x y) z
  #|thm WORD_OR_EQ_0 = |- ∀ x y : word('N), word_or x y = word['N] 0 <=> x = word['N] 0 ∧ y = word['N] 0
  #|thm WORD_NOT_AND = |- ∀ x y : word('N), word_not (word_and x y) = word_or (word_not x) (word_not y)
  #|thm WORD_NOT_OR = |- ∀ x y : word('N), word_not (word_or x y) = word_and (word_not x) (word_not y)
  #|thm WORD_XOR_EQ_0 = |- ∀ x y : word('N), word_xor x y = word['N] 0 <=> x = y
  #|thm WORD_XOR_0 = |- (∀ x : word('N), word_xor x (word['N] 0) = x) ∧ (∀ x : word('N), word_xor (word['N] 0) x = x)
  #|thm WORD_XOR_NOT = |- (∀ x y : word('N), word_xor (word_not x) y = word_not (word_xor x y)) ∧ (∀ x y : word('N), word_xor x (word_not y) = word_not (word_xor x y))
  #|thm WORD_XOR_NOT0 = |- (∀ x : word('N), word_xor x (word_not (word['N] 0)) = word_not x) ∧ (∀ x : word('N), word_xor (word_not (word['N] 0)) x = word_not x)
  #|thm WORD_XOR_REFL = |- ∀ x : word('N), word_xor x x = word['N] 0
  #|thm WORD_XOR_SYM = |- ∀ x y : word('N), word_xor x y = word_xor y x
  #|thm WORD_XOR_ASSOC = |- ∀ x y z : word('N), word_xor x (word_xor y z) = word_xor (word_xor x y) z
  #|thm WORD_AND_1 = |- (∀ x : word('N), word_and x (word['N] 1) = COND (bit 0 x) (word['N] 1) (word['N] 0)) ∧ (∀ x : word('N), word_and (word['N] 1) x = COND (bit 0 x) (word['N] 1) (word['N] 0))
  #|thm WORD_AND_1_BITVAL = |- (∀ x : word('N), word_and (word['N] 1) x = word['N] (bitval (bit 0 x))) ∧ (∀ x : word('N), word_and x (word['N] 1) = word['N] (bitval (bit 0 x)))
  #|thm WORD_NOT_NEG = |- ∀ x : word('N), word_not (word_neg x) = word_sub x (word['N] 1)
  #|thm WORD_NOT_SUB = |- ∀ x y : word('N), word_not (word_sub x y) = word_add (word_not x) y
  #|thm WORD_NOT_ADD = |- ∀ x y : word('N), word_not (word_add x y) = word_add (word_not x) (word_neg y)
  #|thm VAL_WORD_SUB_EQ_0 = |- ∀ x y : word('N), val (word_sub x y) = 0 <=> val x = val y
  #|thm VAL_EQ_MAX_ALT = |- ∀ x : word('N), val x = EXP 2 (dimindex UNIV['N]) - 1 <=> x = word_not (word['N] 0)
  #|thm VAL_EQ_MAX = |- ∀ x : word('N), val x = EXP 2 (dimindex UNIV['N]) - 1 <=> word_not x = word['N] 0
  #|thm VAL_EQ_MAX_MASK = |- ∀ x : word('N), val x = EXP 2 (dimindex UNIV['N]) - 1 <=> x = word_neg (word['N] 1)
  #|thm VAL_WORD_OR_EQ_0 = |- ∀ x y : word('N), val (word_or x y) = 0 <=> val x = 0 ∧ val y = 0
  #|thm VAL_WORD_AND_EQ_MAX = |- ∀ x y : word('N), val (word_and x y) = EXP 2 (dimindex UNIV['N]) - 1 <=> val x = EXP 2 (dimindex UNIV['N]) - 1 ∧ val y = EXP 2 (dimindex UNIV['N]) - 1
  #|thm WORD_SHL_AND = |- ∀ v w : word('N), ∀ n : num, word_shl (word_and v w) n = word_and (word_shl v n) (word_shl w n)
  #|thm WORD_USHR_AND = |- ∀ v w : word('N), ∀ n : num, word_ushr (word_and v w) n = word_and (word_ushr v n) (word_ushr w n)
  #|thm WORD_SHL_OR = |- ∀ v w : word('N), ∀ n : num, word_shl (word_or v w) n = word_or (word_shl v n) (word_shl w n)
  #|thm WORD_USHR_OR = |- ∀ v w : word('N), ∀ n : num, word_ushr (word_or v w) n = word_or (word_ushr v n) (word_ushr w n)
  #|thm WORD_SHL_XOR = |- ∀ v w : word('N), ∀ n : num, word_shl (word_xor v w) n = word_xor (word_shl v n) (word_shl w n)
  #|thm WORD_USHR_XOR = |- ∀ v w : word('N), ∀ n : num, word_ushr (word_xor v w) n = word_xor (word_ushr v n) (word_ushr w n)
  #|thm WORD_ADD_XOR_GEN = |- ∀ x y : word('N), word_add x y = word_add (word_shl (word_and x y) 1) (word_xor x y)
  #|thm WORD_ADD_OR_GEN = |- ∀ x y : word('N), word_add x y = word_add (word_and x y) (word_or x y)
  #|thm WORD_OR_XOR_GEN = |- ∀ x y : word('N), word_or x y = word_add (word_and x y) (word_xor x y)
  #|thm WORD_ADD_OR_EQ = |- ∀ x y : word('N), word_add x y = word_or x y <=> word_and x y = word['N] 0
  #|thm WORD_OR_XOR_EQ = |- ∀ x y : word('N), word_or x y = word_xor x y <=> word_and x y = word['N] 0
  #|thm WORD_ADD_OR = |- ∀ x y : word('N), word_and x y = word['N] 0 ==> word_add x y = word_or x y
  #|thm WORD_OR_XOR = |- ∀ x y : word('N), word_and x y = word['N] 0 ==> word_or x y = word_xor x y
  #|thm WORD_ADD_XOR = |- ∀ x y : word('N), word_and x y = word['N] 0 ==> word_add x y = word_xor x y
  #|thm WORD_POPCOUNT_ADD_DISJOINT = |- ∀ x y : word('N), word_and x y = word['N] 0 ==> word_popcount (word_add x y) = word_popcount x + word_popcount y
  #|thm WORD_POPCOUNT_XOR_AND = |- ∀ x y : word('N), word_popcount (word_xor x y) + word_popcount (word_and x y) = word_popcount (word_or x y)
  #|thm WORD_POPCOUNT_OR_AND = |- ∀ x y : word('N), word_popcount (word_or x y) + word_popcount (word_and x y) = word_popcount x + word_popcount y
  #|thm WORD_POPCOUNT_XOR_AND2 = |- ∀ x y : word('N), word_popcount (word_xor x y) + 2 * word_popcount (word_and x y) = word_popcount x + word_popcount y
  #|thm WORD_POPCOUNT_XOR = |- ∀ x y : word('N), word_popcount (word_xor x y) <= word_popcount x + word_popcount y
  #|thm WORD_SUB_XOR = |- ∀ x y : word('N), word_and (word_not x) y = word['N] 0 ==> word_sub x y = word_xor x y
  #|thm WORD_XOR_SUB = |- ∀ x y : word('N), word_and (word_not x) y = word['N] 0 ==> word_xor x y = word_sub x y
  #|thm WORD_SUB_MASK_WORD = |- ∀ k : num, ∀ x : word('N), val x < EXP 2 k ==> word_sub (word['N] (EXP 2 k - 1)) x = word_xor (word['N] (EXP 2 k - 1)) x
  #|thm WORD_XOR_MASK_WORD = |- ∀ k : num, ∀ x : word('N), val x < EXP 2 k ==> word_xor (word['N] (EXP 2 k - 1)) x = word_sub (word['N] (EXP 2 k - 1)) x
  #|thm WORD_XOR_INT_MIN = |- ∀ w : word('N), word_xor word_INT_MIN['N] w = word_add word_INT_MIN['N] w
  #|thm WORD_BITVAL_NOT = |- ∀ b : bool, word['?1] (bitval (¬b)) = word_sub (word['?1] 1) (word['?1] (bitval b))
  #|thm IVAL_WORD_NOT = |- ∀ x : word('N), ival (word_not x) = int_neg (int_add (ival x) (int_of_num 1))
  #|thm BIT_WORD_NEG_CASES = |- ∀ x : word('N), ∀ i : num, bit i (word_neg x) <=> i < dimindex UNIV['N] ∧ COND (∃ j : num, j < i ∧ bit j x) (¬bit i x) (bit i x)
  #|thm BIT_WORD_ADD_1_CASES = |- ∀ x : word('N), ∀ i : num, bit i (word_add x (word['N] 1)) <=> i < dimindex UNIV['N] ∧ COND (∃ j : num, j < i ∧ ¬bit j x) (bit i x) (¬bit i x)
  #|thm BIT_WORD_SUB_1_CASES = |- ∀ x : word('N), ∀ i : num, bit i (word_sub x (word['N] 1)) <=> i < dimindex UNIV['N] ∧ COND (∃ j : num, j < i ∧ bit j x) (bit i x) (¬bit i x)
  #|thm BIT_WORD_AND_NEG = |- ∀ x : word('N), ∀ i : num, bit i (word_and x (word_neg x)) <=> bit i x ∧ (∀ j : num, j < i ==> ¬bit j x)
  #|thm BIT_WORD_OR_NEG = |- ∀ x : word('N), ∀ i : num, bit i (word_or x (word_neg x)) <=> i < dimindex UNIV['N] ∧ (∃ j : num, j <= i ∧ bit j x)
  #|thm BIT_WORD_XOR_NEG = |- ∀ x : word('N), ∀ i : num, bit i (word_xor x (word_neg x)) <=> i < dimindex UNIV['N] ∧ (∃ j : num, j < i ∧ bit j x)
  #|thm BIT_WORD_AND_ADD_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_and x (word_add x (word['N] 1))) <=> bit i x ∧ (∃ j : num, j < i ∧ ¬bit j x)
  #|thm BIT_WORD_AND_SUB_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_and x (word_sub x (word['N] 1))) <=> bit i x ∧ (∃ j : num, j < i ∧ bit j x)
  #|thm BIT_WORD_OR_ADD_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_or x (word_add x (word['N] 1))) <=> i < dimindex UNIV['N] ∧ (bit i x ∨ (∀ j : num, j < i ==> bit j x))
  #|thm BIT_WORD_OR_SUB_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_or x (word_sub x (word['N] 1))) <=> i < dimindex UNIV['N] ∧ (bit i x ∨ (∀ j : num, j < i ==> ¬bit j x))
  #|thm BIT_WORD_XOR_ADD_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_xor x (word_add x (word['N] 1))) <=> i < dimindex UNIV['N] ∧ (∀ j : num, j < i ==> bit j x)
  #|thm BIT_WORD_XOR_SUB_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_xor x (word_sub x (word['N] 1))) <=> i < dimindex UNIV['N] ∧ (∀ j : num, j < i ==> ¬bit j x)
  #|thm BIT_WORD_AND_NOT_SUB_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_and (word_not x) (word_sub x (word['N] 1))) <=> i < dimindex UNIV['N] ∧ (∀ j : num, j <= i ==> ¬bit j x)
  #|thm BIT_WORD_AND_NOT_ADD_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_and (word_not x) (word_add x (word['N] 1))) <=> i < dimindex UNIV['N] ∧ ¬bit i x ∧ (∀ j : num, j < i ==> bit j x)
  #|thm WORD_OR_SHL_USHR = |- ∀ h l : word('N), ∀ m n : num, m + n = dimindex UNIV['N] ==> word_or (word_shl h m) (word_ushr l n) = word_zx[tybit0('N), 'N] (word_ushr (word_join['N, 'N, tybit0('N)] h l) n)
  #|thm WORD_OR_USHR_SHL = |- ∀ h l : word('N), ∀ m n : num, m + n = dimindex UNIV['N] ==> word_or (word_ushr l m) (word_shl h n) = word_zx[tybit0('N), 'N] (word_ushr (word_join['N, 'N, tybit0('N)] h l) m)
  #|thm WORD_ADD_SHL_USHR = |- ∀ h l : word('N), ∀ m n : num, m + n = dimindex UNIV['N] ==> word_add (word_shl h m) (word_ushr l n) = word_zx[tybit0('N), 'N] (word_ushr (word_join['N, 'N, tybit0('N)] h l) n)
  #|thm WORD_ADD_USHR_SHL = |- ∀ h l : word('N), ∀ m n : num, m + n = dimindex UNIV['N] ==> word_add (word_ushr l m) (word_shl h n) = word_zx[tybit0('N), 'N] (word_ushr (word_join['N, 'N, tybit0('N)] h l) m)
  #|thm WORD_MASK_ALT = |- ∀ p : bool, word_neg (word['?1] (bitval p)) = COND p (word_neg (word['?1] 1)) (word['?1] 0)
  #|thm WORD_MASK = |- ∀ p : bool, word_neg (word['?1] (bitval p)) = COND p (word_not (word['?1] 0)) (word['?1] 0)
  #|thm BIT_WORD_MASK = |- ∀ p : bool, ∀ i : num, bit i (word_neg (word['N] (bitval p))) <=> i < dimindex UNIV['N] ∧ p
  #|thm WORD_ISHR_MSB = |- ∀ x : word('N), word_ishr x (dimindex UNIV['N] - 1) = word_neg (word['N] (bitval (bit (dimindex UNIV['N] - 1) x)))
  #|thm WORD_NOT_MASK = |- ∀ p : bool, word_not (word_neg (word['?1] (bitval p))) = word_neg (word['?1] (bitval (¬p)))
  #|thm WORD_AND_MASK = |- (∀ p : bool, ∀ x : word('?1), word_and (word_neg (word['?1] (bitval p))) x = COND p x (word['?1] 0)) ∧ (∀ p : bool, ∀ x : word('?2), word_and x (word_neg (word['?2] (bitval p))) = COND p x (word['?2] 0))
  #|thm WORD_OR_MASK = |- (∀ p : bool, ∀ x : word('?1), word_or (word_neg (word['?1] (bitval p))) x = COND p (word_neg (word['?1] (bitval p))) x) ∧ (∀ p : bool, ∀ x : word('?2), word_or x (word_neg (word['?2] (bitval p))) = COND p (word_neg (word['?2] (bitval p))) x)
  #|thm WORD_XOR_MASK = |- (∀ p : bool, ∀ x : word('?1), word_xor (word_neg (word['?1] (bitval p))) x = COND p (word_not x) x) ∧ (∀ p : bool, ∀ x : word('?2), word_xor x (word_neg (word['?2] (bitval p))) = COND p (word_not x) x)
  #|thm WORD_NEG_AND_MASK = |- (∀ b : bool, ∀ x : word('?1), word_neg (word_and (word_neg (word['?1] (bitval b))) x) = word_and (word_neg (word['?1] (bitval b))) (word_neg x)) ∧ (∀ b : bool, ∀ x : word('?2), word_neg (word_and x (word_neg (word['?2] (bitval b)))) = word_and (word_neg x) (word_neg (word['?2] (bitval b))))
  #|thm WORD_AND_MASKS = |- ∀ p q : bool, word_and (word_neg (word['?1] (bitval p))) (word_neg (word['?1] (bitval q))) = word_neg (word['?1] (bitval (p ∧ q)))
  #|thm WORD_OR_MASKS = |- ∀ p q : bool, word_or (word_neg (word['?1] (bitval p))) (word_neg (word['?1] (bitval q))) = word_neg (word['?1] (bitval (p ∨ q)))
  #|thm WORD_XOR_MASKS = |- ∀ p q : bool, word_xor (word_neg (word['?1] (bitval p))) (word_neg (word['?1] (bitval q))) = word_neg (word['?1] (bitval (¬(p <=> q))))
  #|thm WORD_AND_CONDITIONS = |- ∀ p q : bool, word_and (word['?1] (bitval p)) (word['?1] (bitval q)) = word['?1] (bitval (p ∧ q))
  #|thm WORD_OR_CONDITIONS = |- ∀ p q : bool, word_or (word['?1] (bitval p)) (word['?1] (bitval q)) = word['?1] (bitval (p ∨ q))
  #|thm WORD_XOR_CONDITIONS = |- ∀ p q : bool, word_xor (word['?1] (bitval p)) (word['?1] (bitval q)) = word['?1] (bitval (¬(p <=> q)))
  #|thm VAL_WORD_MASK = |- ∀ b : bool, val (word_neg (word['N] (bitval b))) = (EXP 2 (dimindex UNIV['N]) - 1) * bitval b
  #|thm IVAL_WORD_MASK = |- ∀ b : bool, ival (word_neg (word['N] (bitval b))) = int_neg (int_of_num (bitval b))
  #|thm INT_VAL_WORD_MASK = |- ∀ b : bool, int_of_num (val (word_neg (word['N] (bitval b)))) = int_mul (int_sub (int_pow (int_of_num 2) (dimindex UNIV['N])) (int_of_num 1)) (int_of_num (bitval b))
  #|thm REAL_VAL_WORD_MASK = |- ∀ b : bool, real_of_num (val (word_neg (word['N] (bitval b)))) = real_mul (real_sub (real_pow (real_of_num 2) (dimindex UNIV['N])) (real_of_num 1)) (real_of_num (bitval b))
  #|thm WORD_MUL_EXPAND_ALT = |- ∀ x y : word('N), word_mul x y = word['N] (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N]) i)) (λ i : num, val (word_and (word_neg (word['N] (bitval (bit i x)))) (word_shl y i))))
  #|thm WORD_SX_ZX_GEN = |- ∀ x : word('M), word_sx['M, 'N] x = word_or (word_shl (word_neg (word['N] (bitval (bit (dimindex UNIV['M] - 1) x)))) (dimindex UNIV['M])) (word_zx['M, 'N] x)
  #|thm BIT_WORD_SX = |- ∀ x : word('M), ∀ i : num, bit i (word_sx['M, 'N] x) <=> i < dimindex UNIV['N] ∧ bit (MIN i (dimindex UNIV['M] - 1)) x
  #|thm VAL_WORD_AND_MASK = |- ∀ x : word('N), ∀ k : num, val (word_and x (word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)))) = MOD (val x) (EXP 2 k)
  #|thm IVAL_WORD_AND_MASK = |- ∀ x : word('N), ∀ k : num, k < dimindex UNIV['N] ==> ival (word_and x (word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)))) = rem (ival x) (int_pow (int_of_num 2) k)
  #|thm VAL_WORD_AND_MASK_WORD = |- ∀ x : word('?1), ∀ k : num, val (word_and x (word['?1] (EXP 2 k - 1))) = MOD (val x) (EXP 2 k)
  #|thm WORD_AND_MASK_WORD = |- (∀ x : word('N), ∀ k : num, word_and x (word['N] (EXP 2 k - 1)) = word['N] (MOD (val x) (EXP 2 k))) ∧ (∀ x : word('N), ∀ k : num, word_and (word['N] (EXP 2 k - 1)) x = word['N] (MOD (val x) (EXP 2 k)))
  #|thm VAL_WORD_AND_NOT_MASK_WORD = |- ∀ x : word('N), ∀ k : num, val (word_and x (word_not (word['N] (EXP 2 k - 1)))) = EXP 2 k * DIV (val x) (EXP 2 k)
  #|thm WORD_AND_NOT_MASK_WORD = |- (∀ x : word('N), ∀ k : num, word_and x (word_not (word['N] (EXP 2 k - 1))) = word['N] (EXP 2 k * DIV (val x) (EXP 2 k))) ∧ (∀ x : word('N), ∀ k : num, word_and (word_not (word['N] (EXP 2 k - 1))) x = word['N] (EXP 2 k * DIV (val x) (EXP 2 k)))
  #|thm WORD_BITMASK = |- ∀ k : num, word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < k) i)) = word_sub (word_of_bits['N] (INSERT k EMPTY[num])) (word['N] 1)
  #|thm MASK_WORD_SUB = |- ∀ k : num, word_sub (word['N] (EXP 2 k)) (word['N] 1) = word['N] (EXP 2 k - 1)
  #|thm WORD_AND_MASK_WORDS = |- ∀ j k : num, word_and (word['N] (EXP 2 j - 1)) (word['N] (EXP 2 k - 1)) = word['N] (EXP 2 (MIN j k) - 1)
  #|thm WORD_OR_MASK_WORDS = |- ∀ j k : num, word_or (word['N] (EXP 2 j - 1)) (word['N] (EXP 2 k - 1)) = word['N] (EXP 2 (MAX j k) - 1)
  #|thm WORD_USHR_MASK_WORD = |- ∀ k i : num, k <= dimindex UNIV['N] ==> word_ushr (word['N] (EXP 2 k - 1)) i = word['N] (EXP 2 (k - i) - 1)
  #|thm word_ctz = |- ∀ a : word('N), word_ctz a = COND (a = word['N] 0) (dimindex UNIV['N]) (minimal (λ i : num, bit i a))
  #|thm word_clz = |- ∀ a : word('N), word_clz a = dimindex UNIV['N] - minimal (λ m : num, ∀ i : num, m <= i ==> ¬bit i a)
  #|thm WORD_CLZ = |- ∀ x : word('N), word_clz x = dimindex UNIV['N] - minimal (λ m : num, val x < EXP 2 m)
  #|thm WORD_CTZ_0 = |- word_ctz (word['N] 0) = dimindex UNIV['N]
  #|thm WORD_LE_CTZ = |- ∀ a : word('N), ∀ n : num, n <= word_ctz a <=> n <= dimindex UNIV['N] ∧ (∀ i : num, bit i a ==> n <= i)
  #|thm WORD_CTZ_LE = |- ∀ a : word('N), ∀ n : num, word_ctz a <= n <=> n < dimindex UNIV['N] ==> (∃ i : num, i <= n ∧ bit i a)
  #|thm WORD_CTZ_LE_DIMINDEX = |- ∀ a : word('N), word_ctz a <= dimindex UNIV['N]
  #|thm WORD_CTZ_LBOUND = |- ∀ a : word('N), ∀ i : num, bit i a ==> word_ctz a <= i
  #|thm WORD_CTZ_EQ_DIMINDEX = |- ∀ a : word('N), word_ctz a = dimindex UNIV['N] <=> a = word['N] 0
  #|thm WORD_CTZ_LT_DIMINDEX = |- ∀ a : word('N), word_ctz a < dimindex UNIV['N] <=> ¬(a = word['N] 0)
  #|thm WORD_CTZ_EQ_0 = |- ∀ a : word('N), word_ctz a = 0 <=> bit 0 a
  #|thm WORD_CTZ_UNIQUE_GEN = |- ∀ a : word('N), ∀ n : num, word_ctz a = n <=> n <= dimindex UNIV['N] ∧ (n < dimindex UNIV['N] ==> bit n a) ∧ (∀ i : num, i < n ==> ¬bit i a)
  #|thm WORD_CTZ_UNIQUE = |- ∀ a : word('N), ∀ n : num, n < dimindex UNIV['N] ==> (word_ctz a = n <=> bit n a ∧ (∀ i : num, i < n ==> ¬bit i a))
  #|thm WORD_LE_CTZ_VAL_MOD = |- ∀ a : word('N), ∀ n : num, n <= word_ctz a <=> n <= dimindex UNIV['N] ∧ MOD (val a) (EXP 2 n) = 0
  #|thm WORD_LE_CTZ_VAL = |- ∀ a : word('N), ∀ n : num, n <= word_ctz a <=> n <= dimindex UNIV['N] ∧ num_divides (EXP 2 n) (val a)
  #|thm WORD_CTZ_UNIQUE_VAL = |- ∀ a : word('N), ∀ n : num, MOD (val a) (EXP 2 (n + 1)) = EXP 2 n ==> word_ctz a = n
  #|thm WORD_CLZ_0 = |- word_clz (word['N] 0) = dimindex UNIV['N]
  #|thm WORD_SIZE_SUB_CLZ = |- ∀ a : word('N), dimindex UNIV['N] - word_clz a = minimal (λ m : num, ∀ i : num, m <= i ==> ¬bit i a)
  #|thm WORD_CLZ_LE_DIMINDEX = |- ∀ a : word('N), word_clz a <= dimindex UNIV['N]
  #|thm WORD_LE_CLZ = |- ∀ a : word('N), ∀ n : num, n <= word_clz a <=> n <= dimindex UNIV['N] ∧ (∀ i : num, bit i a ==> i + n < dimindex UNIV['N])
  #|thm WORD_CLZ_LE = |- ∀ a : word('N), ∀ n : num, word_clz a <= n <=> n < dimindex UNIV['N] ==> (∃ i : num, dimindex UNIV['N] <= i + (n + 1) ∧ bit i a)
  #|thm WORD_CLZ_LBOUND_ALT = |- ∀ a : word('N), ∀ i : num, bit i a ==> word_clz a + i < dimindex UNIV['N]
  #|thm WORD_CLZ_LBOUND = |- ∀ a : word('N), ∀ i : num, bit i a ==> word_clz a < dimindex UNIV['N] - i
  #|thm WORD_CLZ_EQ_DIMINDEX = |- ∀ a : word('N), word_clz a = dimindex UNIV['N] <=> a = word['N] 0
  #|thm WORD_CLZ_LT_DIMINDEX = |- ∀ a : word('N), word_clz a < dimindex UNIV['N] <=> ¬(a = word['N] 0)
  #|thm WORD_CLZ_EQ_0 = |- ∀ a : word('N), word_clz a = 0 <=> bit (dimindex UNIV['N] - 1) a
  #|thm WORD_CLZ_DECOMP = |- ∀ a : word('N), word_clz a + minimal (λ m : num, ∀ i : num, m <= i ==> ¬bit i a) = dimindex UNIV['N]
  #|thm WORD_CLZ_UNIQUE_GEN = |- ∀ a : word('N), ∀ n : num, word_clz a = n <=> n <= dimindex UNIV['N] ∧ (n < dimindex UNIV['N] ==> bit (dimindex UNIV['N] - n - 1) a) ∧ (∀ i : num, dimindex UNIV['N] - n <= i ==> ¬bit i a)
  #|thm WORD_CLZ_UNIQUE = |- ∀ a : word('N), ∀ n : num, n < dimindex UNIV['N] ==> (word_clz a = n <=> bit (dimindex UNIV['N] - n - 1) a ∧ (∀ i : num, dimindex UNIV['N] - n <= i ==> ¬bit i a))
  #|thm WORD_LE_CLZ_VAL = |- ∀ a : word('N), ∀ n : num, n <= word_clz a <=> n <= dimindex UNIV['N] ∧ val a < EXP 2 (dimindex UNIV['N] - n)
  #|thm WORD_LE_CLZ_VAL_MULT = |- ∀ a : word('N), ∀ n : num, n <= word_clz a <=> n <= dimindex UNIV['N] ∧ EXP 2 n * val a < EXP 2 (dimindex UNIV['N])
  #|thm WORD_LE_CLZ_VAL_DIV = |- ∀ a : word('N), ∀ n : num, n <= word_clz a <=> n <= dimindex UNIV['N] ∧ DIV (val a) (EXP 2 (dimindex UNIV['N] - n)) = 0
  #|thm VAL_BOUND_CLZ = |- ∀ a : word('N), ∀ n : num, EXP 2 n * val a < EXP 2 (dimindex UNIV['N]) <=> a = word['N] 0 ∨ n <= word_clz a
  #|thm WORD_CLZ_UNIQUE_VAL = |- ∀ a : word('N), ∀ n : num, n < dimindex UNIV['N] ∧ DIV (val a) (EXP 2 (dimindex UNIV['N] - n - 1)) = 1 ==> word_clz a = n
  #|thm WORD_CTZ_BIT = |- ∀ k : num, word_ctz (word_of_bits['N] (INSERT k EMPTY[num])) = MIN k (dimindex UNIV['N])
  #|thm WORD_CLZ_BIT = |- ∀ k : num, word_clz (word_of_bits['N] (INSERT k EMPTY[num])) = COND (k < dimindex UNIV['N]) (dimindex UNIV['N] - 1 - k) (dimindex UNIV['N])
  #|thm WORD_CTZ_MASK_WORD = |- ∀ k : num, word_ctz (word['N] (EXP 2 k - 1)) = COND (k = 0) (dimindex UNIV['N]) 0
  #|thm WORD_CLZ_MASK_WORD = |- ∀ k : num, word_clz (word['N] (EXP 2 k - 1)) = dimindex UNIV['N] - k
  #|thm WORD_AND_NEG_CTZ = |- ∀ x : word('N), word_and x (word_neg x) = word_of_bits['N] (INSERT (word_ctz x) EMPTY[num])
  #|thm WORD_XOR_SUB_1_CTZ = |- ∀ x : word('N), word_xor x (word_sub x (word['N] 1)) = word['N] (EXP 2 (word_ctz x + 1) - 1)
  #|thm WORD_AND_NOT_SUB_1_CTZ = |- ∀ x : word('N), word_and (word_not x) (word_sub x (word['N] 1)) = word['N] (EXP 2 (word_ctz x) - 1)
  #|thm WORD_CTZ_EMULATION_REV = |- ∀ x : word('N), word_clz (word_and (word_not x) (word_sub x (word['N] 1))) = dimindex UNIV['N] - word_ctz x
  #|thm WORD_CTZ_EMULATION_AND_NEG_REV = |- ∀ x : word('N), word_clz (word_and x (word_neg x)) = COND (x = word['N] 0) (dimindex UNIV['N]) (dimindex UNIV['N] - 1 - word_ctz x)
  #|thm WORD_CTZ_EMULATION_XOR_SUB_1_REV = |- ∀ x : word('N), word_clz (word_xor x (word_sub x (word['N] 1))) = dimindex UNIV['N] - 1 - word_ctz x
  #|thm WORD_CTZ_EMULATION = |- ∀ x : word('N), word_ctz x = dimindex UNIV['N] - word_clz (word_and (word_not x) (word_sub x (word['N] 1)))
  #|thm WORD_CTZ_EMULATION_AND_NEG = |- ∀ x : word('N), word_ctz x = COND (x = word['N] 0) (dimindex UNIV['N]) (dimindex UNIV['N] - 1 - word_clz (word_and x (word_neg x)))
  #|thm WORD_CTZ_EMULATION_XOR_SUB_1 = |- ∀ x : word('N), word_ctz x = COND (x = word['N] 0) (dimindex UNIV['N]) (dimindex UNIV['N] - 1 - word_clz (word_xor x (word_sub x (word['N] 1))))
  #|thm WORD_CLZ_IMP = |- ∀ x y : word('N), (∀ i : num, i < dimindex UNIV['N] ∧ bit i x ==> bit i y) ==> word_clz y <= word_clz x
  #|thm WORD_CLZ_OR = |- ∀ x y : word('N), word_clz (word_or x y) = MIN (word_clz x) (word_clz y)
  #|thm WORD_CTZ_IMP = |- ∀ x y : word('N), (∀ i : num, i < dimindex UNIV['N] ∧ bit i x ==> bit i y) ==> word_ctz y <= word_ctz x
  #|thm WORD_CTZ_OR = |- ∀ x y : word('N), word_ctz (word_or x y) = MIN (word_ctz x) (word_ctz y)
  #|thm WORD_CLZ_MONO = |- ∀ x y : word('N), val x <= val y ==> word_clz y <= word_clz x
  #|thm WORD_CTZ_EMULATION_POPCOUNT = |- ∀ x : word('N), word_ctz x = word_popcount (word_and (word_not x) (word_sub x (word['N] 1)))
  #|thm word_reversefields = |- ∀ b : num, ∀ w : word('N), word_reversefields b w = word_of_bits['N] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < dimindex UNIV['N] ∧ bit (COND (i < b * DIV (dimindex UNIV['N]) b) (b * (DIV (dimindex UNIV['N]) b - 1 - DIV i b) + MOD i b) i) w) i))
  #|thm BIT_WORD_REVERSEFIELDS = |- ∀ x : word('N), ∀ b i : num, bit i (word_reversefields b x) <=> i < dimindex UNIV['N] ∧ bit (COND (i < b * DIV (dimindex UNIV['N]) b) (b * (DIV (dimindex UNIV['N]) b - 1 - DIV i b) + MOD i b) i) x
  #|thm WORD_REVERSEFIELDS_REVERSEFIELDS = |- ∀ x : word('N), ∀ b : num, word_reversefields b (word_reversefields b x) = x
  #|thm BIT_REVERSEFIELDS_1 = |- ∀ x : word('N), ∀ i : num, bit i (word_reversefields 1 x) <=> i < dimindex UNIV['N] ∧ bit (dimindex UNIV['N] - 1 - i) x
  #|thm WORD_CTZ_REVERSEFIELDS = |- ∀ x : word('N), word_ctz (word_reversefields 1 x) = word_clz x
  #|thm WORD_CLZ_REVERSEFIELDS = |- ∀ x : word('N), word_clz (word_reversefields 1 x) = word_ctz x
  #|thm WORD_CLZ_USHR = |- ∀ x : word('N), ∀ n : num, word_clz (word_ushr x n) = MIN (dimindex UNIV['N]) (word_clz x + n)
  #|thm WORD_SHL_AS_USHR = |- ∀ x : word('N), ∀ n : num, word_shl x n = word_reversefields 1 (word_ushr (word_reversefields 1 x) n)
  #|thm WORD_USHR_AS_SHL = |- ∀ x : word('N), ∀ n : num, word_ushr x n = word_reversefields 1 (word_shl (word_reversefields 1 x) n)
  #|thm WORD_CTZ_SHL = |- ∀ x : word('N), ∀ n : num, word_ctz (word_shl x n) = MIN (dimindex UNIV['N]) (word_ctz x + n)
  #|thm word_bytereverse = |- ∀ x : word(tybit0(tybit0(tybit0('N)))), word_bytereverse x = word_of_bits[tybit0(tybit0(tybit0('N)))] (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < 8 * dimindex UNIV['N] ∧ bit (8 * (dimindex UNIV['N] - 1 - DIV i 8) + MOD i 8) x) i))
  #|thm BIT_WORD_BYTEREVERSE = |- ∀ x : word(tybit0(tybit0(tybit0('N)))), ∀ i : num, bit i (word_bytereverse x) <=> i < 8 * dimindex UNIV['N] ∧ bit (8 * (dimindex UNIV['N] - 1 - DIV i 8) + MOD i 8) x
  #|thm WORD_BYTEREVERSE_BYTEREVERSE = |- ∀ x : word(tybit0(tybit0(tybit0('N)))), word_bytereverse (word_bytereverse x) = x
  #|thm WORD_BYTEREVERSE_REVERSEFIELDS = |- word_bytereverse['?1] = word_reversefields[tybit0(tybit0(tybit0('?1)))] 8
  #|thm word_pmul = [x : word('M), y : word('N)] |- word_pmul['M, 'N, 'P] x y = word_of_bits['P] (GSPEC (λ `GEN%PVAR%1` : num, ∃ k : num, SETSPEC `GEN%PVAR%1` (ODD (CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (i <= k ∧ bit i x ∧ bit (k - i) y) i)))) k))
  #|thm BIT_WORD_PMUL_ALT = |- ∀ x : word('M), ∀ y : word('N), ∀ k : num, bit k (word_pmul['M, 'N, 'P] x y) <=> k < dimindex UNIV['P] ∧ ODD (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i <= k ∧ bit i x ∧ bit (k - i) y) i)))
  #|thm BIT_WORD_PMUL = |- ∀ x : word('M), ∀ y : word('N), ∀ k : num, bit k (word_pmul['M, 'N, 'P] x y) <=> k < dimindex UNIV['P] ∧ ODD (nsum (`..` 0 k) (λ i : num, bitval (bit i x) * bitval (bit (k - i) y)))
  #|thm BITVAL_BIT_WORD_PMUL = |- ∀ x : word('M), ∀ y : word('N), ∀ k : num, bitval (bit k (word_pmul['M, 'N, 'P] x y)) = COND (k < dimindex UNIV['P]) (MOD (nsum (`..` 0 k) (λ i : num, bitval (bit i x) * bitval (bit (k - i) y))) 2) 0
  #|thm WORD_PMUL_0 = |- (∀ y : word('N), word_pmul['M, 'N, 'P] (word['M] 0) y = word['P] 0) ∧ (∀ x : word('M), word_pmul['M, 'N, 'P] x (word['N] 0) = word['P] 0)
  #|thm WORD_PMUL_XOR = |- (∀ x y : word('M), ∀ z : word('N), word_pmul['M, 'N, 'P] (word_xor x y) z = word_xor (word_pmul['M, 'N, 'P] x z) (word_pmul['M, 'N, 'P] y z)) ∧ (∀ x : word('M), ∀ y z : word('N), word_pmul['M, 'N, 'P] x (word_xor y z) = word_xor (word_pmul['M, 'N, 'P] x y) (word_pmul['M, 'N, 'P] x z))
  #|thm WORD_PMUL_ZX = |- (∀ x : word('M), ∀ y : word('N), word_pmul['P, 'N, 'P] (word_zx['M, 'P] x) y = word_pmul['M, 'N, 'P] x y) ∧ (∀ x : word('M), ∀ y : word('N), word_pmul['M, 'P, 'P] x (word_zx['N, 'P] y) = word_pmul['M, 'N, 'P] x y)
  #|thm WORD_PMUL_STEP = |- ∀ x : word('M), ∀ y : word('N), word_pmul['M, 'N, 'N] x y = word_xor (COND (bit 0 x) y (word['N] 0)) (word_pmul['M, 'N, 'N] (word_ushr x 1) (word_shl y 1))
  #|thm WORD_PMUL_SYM = |- ∀ x y : word('M), word_pmul['M, 'M, 'N] x y = word_pmul['M, 'M, 'N] y x
  #|thm WORD_PMUL_POW2 = |- (∀ x : word('N), ∀ n : num, word_pmul['N, 'N, 'N] (word['N] (EXP 2 n)) x = word_shl x n) ∧ (∀ x : word('N), ∀ n : num, word_pmul['N, 'N, 'N] x (word['N] (EXP 2 n)) = word_shl x n)
  #|thm aligned = |- ∀ n : num, ∀ a : word('N), aligned n a <=> num_divides n (EXP 2 (dimindex UNIV['N])) ∧ num_divides n (val a)
  #|thm ALIGNED = |- ∀ n : num, ∀ x : word('N), aligned n x <=> num_divides n (EXP 2 (dimindex UNIV['N])) ∧ int_divides (int_of_num n) (ival x)
  #|thm ALIGNED_WORD = |- ∀ n k : num, aligned n (word['N] k) <=> num_divides n (EXP 2 (dimindex UNIV['N])) ∧ num_divides n k
  #|thm ALIGNED_IWORD = |- ∀ n : num, ∀ k : int, aligned n (iword['N] k) <=> num_divides n (EXP 2 (dimindex UNIV['N])) ∧ int_divides (int_of_num n) k
  #|thm ALIGNED_WORD_0 = |- ∀ n : num, aligned n (word['N] 0) <=> num_divides n (EXP 2 (dimindex UNIV['N]))
  #|thm ALIGNED_WORD_NEG = |- ∀ n : num, ∀ x : word('N), aligned n (word_neg x) <=> aligned n x
  #|thm ALIGNED_WORD_ADD = |- ∀ n : num, ∀ a b : word('N), aligned n a ∧ aligned n b ==> aligned n (word_add a b)
  #|thm ALIGNED_WORD_MUL = |- ∀ n : num, ∀ a b : word('N), aligned n a ∨ aligned n b ==> aligned n (word_mul a b)
  #|thm ALIGNED_WORD_SUB = |- ∀ n : num, ∀ a b : word('N), aligned n a ∧ aligned n b ==> aligned n (word_sub a b)
  #|thm ALIGNED_WORD_ADD_EQ = |- (∀ n : num, ∀ x y : word('N), aligned n x ==> (aligned n (word_add x y) <=> aligned n y)) ∧ (∀ n : num, ∀ x y : word('N), aligned n y ==> (aligned n (word_add x y) <=> aligned n x))
  #|thm ALIGNED_WORD_SUB_EQ = |- (∀ n : num, ∀ x y : word('N), aligned n x ==> (aligned n (word_sub x y) <=> aligned n y)) ∧ (∀ n : num, ∀ x y : word('N), aligned n y ==> (aligned n (word_sub x y) <=> aligned n x))
  #|thm word_jshl = |- ∀ x y : word('N), word_jshl x y = word_shl x (MOD (val y) (dimindex UNIV['N]))
  #|thm word_jshr = |- ∀ x y : word('N), word_jshr x y = word_ishr x (MOD (val y) (dimindex UNIV['N]))
  #|thm word_jushr = |- ∀ x y : word('N), word_jushr x y = word_ushr x (MOD (val y) (dimindex UNIV['N]))
  #|thm word_jdiv = |- word_jdiv['N] = imodular['N] (λ a b : int, int_mul (int_sgn a) (int_mul (int_sgn b) (div (int_abs a) (int_abs b))))
  #|thm word_jrem = |- ∀ x y : word('N), word_jrem x y = word_sub x (word_mul (word_jdiv x y) y)
  #|thm word_jror = |- ∀ w k : word('N), word_jror w k = word_ror w (val k)
  #|thm word_jrol = |- ∀ w k : word('N), word_jrol w k = word_rol w (val k)
  #|thm VAL_WORD_NEG_MOD_DIMINDEX = |- ∀ k : word('N), num_divides (dimindex UNIV['N]) (EXP 2 (dimindex UNIV['N])) ==> `==` (val (word_neg k)) (dimindex UNIV['N] - MOD (val k) (dimindex UNIV['N])) (num_mod (dimindex UNIV['N]))
  #|thm WORD_JROL_JROR = |- ∀ w k : word('N), num_divides (dimindex UNIV['N]) (EXP 2 (dimindex UNIV['N])) ==> word_jrol w k = word_jror w (word_neg k)
  #|thm WORD_JROR_JROL = |- ∀ w k : word('N), num_divides (dimindex UNIV['N]) (EXP 2 (dimindex UNIV['N])) ==> word_jror w k = word_jrol w (word_neg k)
  #|thm WORD_JROR = |- ∀ w k : word('N), num_divides (dimindex UNIV['N]) (EXP 2 (dimindex UNIV['N])) ==> word_jror w k = word_or (word_jushr w k) (word_jshl w (word_neg k))
  #|thm WORD_JROL = |- ∀ w k : word('N), num_divides (dimindex UNIV['N]) (EXP 2 (dimindex UNIV['N])) ==> word_jrol w k = word_or (word_jshl w k) (word_jushr w (word_neg k))
  #|thm WORD_JUSHR_NEG = |- ∀ w k : word('N), num_divides (dimindex UNIV['N]) (EXP 2 (dimindex UNIV['N])) ==> word_jushr w (word_neg k) = COND (MOD (val k) (dimindex UNIV['N]) = 0) w (word_ushr w (dimindex UNIV['N] - MOD (val k) (dimindex UNIV['N])))
  #|thm WORD_JSHL_NEG = |- ∀ w k : word('N), num_divides (dimindex UNIV['N]) (EXP 2 (dimindex UNIV['N])) ==> word_jshl w (word_neg k) = COND (MOD (val k) (dimindex UNIV['N]) = 0) w (word_shl w (dimindex UNIV['N] - MOD (val k) (dimindex UNIV['N])))
  #|thm IVAL_TOPFLIP_VAL = |- ∀ w : word('N), ival (word_xor word_INT_MIN['N] w) = int_sub (int_of_num (val w)) (int_pow (int_of_num 2) (dimindex UNIV['N] - 1))
  #|thm WORD_ULE_TOPFLIP = |- ∀ v w : word('N), word_ule v w <=> word_ile (word_xor word_INT_MIN['N] v) (word_xor word_INT_MIN['N] w)
  #|thm WORD_ULT_TOPFLIP = |- ∀ v w : word('N), word_ult v w <=> word_ilt (word_xor word_INT_MIN['N] v) (word_xor word_INT_MIN['N] w)
  #|thm WORD_UGE_TOPFLIP = |- ∀ v w : word('N), word_uge v w <=> word_ige (word_xor word_INT_MIN['N] v) (word_xor word_INT_MIN['N] w)
  #|thm WORD_UGT_TOPFLIP = |- ∀ v w : word('N), word_ugt v w <=> word_igt (word_xor word_INT_MIN['N] v) (word_xor word_INT_MIN['N] w)
  #|thm WORD_ILT_TOPFLIP = |- ∀ v w : word('N), word_ilt v w <=> word_ult (word_xor word_INT_MIN['N] v) (word_xor word_INT_MIN['N] w)
  #|thm WORD_ILE_TOPFLIP = |- ∀ v w : word('N), word_ile v w <=> word_ule (word_xor word_INT_MIN['N] v) (word_xor word_INT_MIN['N] w)
  #|thm WORD_IGT_TOPFLIP = |- ∀ v w : word('N), word_igt v w <=> word_ugt (word_xor word_INT_MIN['N] v) (word_xor word_INT_MIN['N] w)
  #|thm WORD_IGE_TOPFLIP = |- ∀ v w : word('N), word_ige v w <=> word_uge (word_xor word_INT_MIN['N] v) (word_xor word_INT_MIN['N] w)
  #|thm WORD_LE_ADD_EXACT = |- (∀ x y : word('N), val x <= val (word_add x y) <=> val (word_add x y) = val x + val y) ∧ (∀ x y : word('N), val y <= val (word_add x y) <=> val (word_add x y) = val x + val y)
  #|thm WORD_ADD_LT_EXACT = |- (∀ x y : word('N), val (word_add x y) < val x <=> val (word_add x y) + EXP 2 (dimindex UNIV['N]) = val x + val y) ∧ (∀ x y : word('N), val (word_add x y) < val y <=> val (word_add x y) + EXP 2 (dimindex UNIV['N]) = val x + val y)
  #|thm WORD_ADD_LT_INEXACT = |- (∀ x y : word('N), val (word_add x y) < val x <=> ¬(val (word_add x y) = val x + val y)) ∧ (∀ x y : word('N), val (word_add x y) < val y <=> ¬(val (word_add x y) = val x + val y))
  #|thm WORD_LT_ADC_EXACT = |- (∀ x y : word('N), val x < val (word_add (word_add x y) (word['N] 1)) <=> val (word_add (word_add x y) (word['N] 1)) = val x + (val y + 1)) ∧ (∀ x y : word('N), val y < val (word_add (word_add x y) (word['N] 1)) <=> val (word_add (word_add x y) (word['N] 1)) = val x + (val y + 1))
  #|thm WORD_ADC_LE_EXACT = |- (∀ x y : word('N), val (word_add (word_add x y) (word['N] 1)) <= val x <=> val (word_add (word_add x y) (word['N] 1)) + EXP 2 (dimindex UNIV['N]) = val x + (val y + 1)) ∧ (∀ x y : word('N), val (word_add (word_add x y) (word['N] 1)) <= val y <=> val (word_add (word_add x y) (word['N] 1)) + EXP 2 (dimindex UNIV['N]) = val x + (val y + 1))
  #|thm WORD_ADC_LE_INEXACT = |- (∀ x y : word('N), val (word_add (word_add x y) (word['N] 1)) <= val x <=> ¬(val (word_add (word_add x y) (word['N] 1)) = val x + (val y + 1))) ∧ (∀ x y : word('N), val (word_add (word_add x y) (word['N] 1)) <= val y <=> ¬(val (word_add (word_add x y) (word['N] 1)) = val x + (val y + 1)))
  #|thm WORD_POPCOUNT_ADD_OR = |- ∀ x y : word('N), word_popcount (word_add x y) <= word_popcount (word_or x y)
  #|thm WORD_POPCOUNT_ADD = |- ∀ x y : word('N), word_popcount (word_add x y) <= word_popcount x + word_popcount y
  #|thm WORD_POPCOUNT_MUL = |- ∀ x y : word('N), word_popcount (word_mul x y) <= word_popcount x * word_popcount y
  #|thm WORD_ODDPARITY_POPCOUNT = |- ∀ x : word('N), word['M] (bitval (word_oddparity x)) = word_zx[`1`, 'M] (word[`1`] (word_popcount x))
  #|thm WORD_EVENPARITY_POPCOUNT = |- ∀ x : word('N), word['M] (bitval (word_evenparity x)) = word_zx[`1`, 'M] (word_not (word[`1`] (word_popcount x)))
  #|thm WORD_COMPARISON_ULT = |- ∀ x y : word('N), val x < val y <=> bit (dimindex UNIV['N] - 1) (word_or (word_and (word_not x) y) (word_and (word_or (word_not x) y) (word_sub x y)))
  #|thm WORD_COMPARISON_ULE = |- ∀ x y : word('N), val x <= val y <=> bit (dimindex UNIV['N] - 1) (word_and (word_or (word_not x) y) (word_or (word_xor x y) (word_not (word_sub y x))))
  #|thm WORD_COMPARISON_ILT = |- ∀ x y : word('N), int_lt (ival x) (ival y) <=> bit (dimindex UNIV['N] - 1) (word_or (word_and x (word_not y)) (word_and (word_not (word_xor x y)) (word_sub x y)))
  #|thm WORD_COMPARISON_ILE = |- ∀ x y : word('N), int_le (ival x) (ival y) <=> bit (dimindex UNIV['N] - 1) (word_and (word_or x (word_not y)) (word_or (word_xor x y) (word_not (word_sub y x))))
  #|thm WORD_COMPARISON_NE = |- ∀ x y : word('N), ¬(x = y) <=> bit (dimindex UNIV['N] - 1) (word_or (word_xor x y) (word_neg (word_xor x y)))
  #|thm WORD_COMPARISON_EQ = |- ∀ x y : word('N), x = y <=> bit (dimindex UNIV['N] - 1) (word_not (word_or (word_xor x y) (word_neg (word_xor x y))))
  #|thm usimd2 = |- ∀ f : word('N) -> word('M), ∀ x : word(tybit0('N)), usimd2 f x = word_join['M, 'M, tybit0('M)] (f (word_subword[tybit0('N), 'N] x (dimindex UNIV['N], dimindex UNIV['N]))) (f (word_subword[tybit0('N), 'N] x (0, dimindex UNIV['N])))
  #|thm simd2 = |- ∀ f : word('N) -> word('N) -> word('N), ∀ x y : word(tybit0('N)), simd2 f x y = word_join['N, 'N, tybit0('N)] (f (word_subword[tybit0('N), 'N] x (dimindex UNIV['N], dimindex UNIV['N])) (word_subword[tybit0('N), 'N] y (dimindex UNIV['N], dimindex UNIV['N]))) (f (word_subword[tybit0('N), 'N] x (0, dimindex UNIV['N])) (word_subword[tybit0('N), 'N] y (0, dimindex UNIV['N])))
  #|thm usimd4 = |- ∀ f : word('N) -> word('M), usimd4 f = usimd2 (usimd2 f)
  #|thm simd4 = |- ∀ f : word('N) -> word('N) -> word('N), simd4 f = simd2 (simd2 f)
  #|thm usimd8 = |- ∀ f : word('N) -> word('M), usimd8 f = usimd2 (usimd4 f)
  #|thm simd8 = |- ∀ f : word('N) -> word('N) -> word('N), simd8 f = simd2 (simd4 f)
  #|thm usimd16 = |- ∀ f : word('N) -> word('M), usimd16 f = usimd2 (usimd8 f)
  #|thm simd16 = |- ∀ f : word('N) -> word('N) -> word('N), simd16 f = simd2 (simd8 f)
  #|thm USIMD2 = |- ∀ f : word('N) -> word('M), ∀ xhi xlo : word('N), usimd2 f (word_join['N, 'N, tybit0('N)] xhi xlo) = word_join['M, 'M, tybit0('M)] (f xhi) (f xlo)
  #|thm SIMD2 = |- ∀ f : word('N) -> word('N) -> word('N), ∀ xhi xlo yhi ylo : word('N), simd2 f (word_join['N, 'N, tybit0('N)] xhi xlo) (word_join['N, 'N, tybit0('N)] yhi ylo) = word_join['N, 'N, tybit0('N)] (f xhi yhi) (f xlo ylo)
  #|
  #|state pair_def bitval
  #|state pair_def bit
  #|state pair_def bits_of_word
  #|state pair_def word_of_bits
  #|state pair_def val_def
  #|state pair_def word
  #|state pair_def ival
  #|state pair_def iword
  #|state pair_def word_sgn
  #|state pair_def numbit
  #|state pair_def bits_of_num
  #|state pair_def num_shift_add
  #|state pair_def word_UINT_MAX
  #|state pair_def word_INT_MIN
  #|state pair_def word_INT_MAX
  #|state pair_def word_saturate
  #|state pair_def iword_saturate
  #|state pair_def word_popcount
  #|state pair_def word_evenparity
  #|state pair_def word_oddparity
  #|state pair_def modular
  #|state pair_def imodular
  #|state pair_def relational2
  #|state pair_def irelational2
  #|state pair_def bitwise1
  #|state pair_def bitwise2
  #|state pair_def word_not
  #|state pair_def word_and
  #|state pair_def word_or
  #|state pair_def word_xor
  #|state pair_def word_add
  #|state pair_def word_sub
  #|state pair_def word_neg
  #|state pair_def word_mul
  #|state pair_def word_udiv
  #|state pair_def word_umod
  #|state pair_def word_umax
  #|state pair_def word_imax
  #|state pair_def word_umin
  #|state pair_def word_imin
  #|state pair_def word_shl
  #|state pair_def word_ushr
  #|state pair_def word_ishr
  #|state pair_def word_ror
  #|state pair_def word_rol
  #|state pair_def word_ule
  #|state pair_def word_uge
  #|state pair_def word_ult
  #|state pair_def word_ugt
  #|state pair_def word_ile
  #|state pair_def word_ige
  #|state pair_def word_ilt
  #|state pair_def word_igt
  #|state pair_def word_zx
  #|state pair_def word_sx
  #|state pair_def (|- word_sxfrom['N] = `@` (λ word_sxfrom : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> num -> word('N) -> word('N), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ n : num, ∀ x : word('N), word_sxfrom _v1 n x = word_ishr (word_shl x (dimindex UNIV['N] - 1 - n)) (dimindex UNIV['N] - 1 - n)) (119, 111, 114, 100, 95, 115, 120, 102, 114, 111, 109))
  #|state pair_def word_sxfrom
  #|state pair_def word_cand
  #|state pair_def word_cor
  #|state pair_def word_join
  #|state pair_def word_subword
  #|state pair_def word_insert
  #|state pair_def word_duplicate
  #|state pair_def word_ctz
  #|state pair_def word_clz
  #|state pair_def word_reversefields
  #|state pair_def word_bytereverse
  #|state pair_def (|- word_pmul['M, 'N, 'P] = `@` (λ word_pmul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> word('M) -> word('N) -> word('P), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ x : word('M), ∀ y : word('N), word_pmul _v1 x y = word_of_bits['P] (GSPEC (λ `GEN%PVAR%1` : num, ∃ k : num, SETSPEC `GEN%PVAR%1` (ODD (CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (i <= k ∧ bit i x ∧ bit (k - i) y) i)))) k))) (119, 111, 114, 100, 95, 112, 109, 117, 108))
  #|state pair_def word_pmul
  #|state pair_def aligned
  #|state pair_def word_jshl
  #|state pair_def word_jshr
  #|state pair_def word_jushr
  #|state pair_def word_jdiv
  #|state pair_def word_jrem
  #|state pair_def word_jror
  #|state pair_def word_jrol
  #|state pair_def usimd2
  #|state pair_def simd2
  #|state pair_def usimd4
  #|state pair_def simd4
  #|state pair_def usimd8
  #|state pair_def simd8
  #|state pair_def usimd16
  #|state pair_def simd16
  #|state spec ["word_sxfrom"] (|- ∃ word_sxfrom : num -> word('N) -> word('N), ∀ n : num, ∀ x : word('N), word_sxfrom n x = word_ishr (word_shl x (dimindex UNIV['N] - 1 - n)) (dimindex UNIV['N] - 1 - n)) => (|- ∀ n : num, ∀ x : word('N), word_sxfrom n x = word_ishr (word_shl x (dimindex UNIV['N] - 1 - n)) (dimindex UNIV['N] - 1 - n))
  #|state spec ["word_pmul"] (|- ∃ word_pmul : word('M) -> word('N) -> word('P), ∀ x : word('M), ∀ y : word('N), word_pmul x y = word_of_bits['P] (GSPEC (λ `GEN%PVAR%1` : num, ∃ k : num, SETSPEC `GEN%PVAR%1` (ODD (CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (i <= k ∧ bit i x ∧ bit (k - i) y) i)))) k))) => (|- ∀ x : word('M), ∀ y : word('N), word_pmul['M, 'N, 'P] x y = word_of_bits['P] (GSPEC (λ `GEN%PVAR%1` : num, ∃ k : num, SETSPEC `GEN%PVAR%1` (ODD (CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (i <= k ∧ bit i x ∧ bit (k - i) y) i)))) k)))
  #|state tydef ("word", "mk_word", "bitvector") (|- ∃ x : cart(bool, 'N), T) (|- (∀ a : word('N), mk_word (bitvector a) = a) ∧ (∀ r : cart(bool, 'N), T <=> bitvector (mk_word r) = r))

///|
fn init {
  @theory.register_interface("Library/words", theory_interface)
}

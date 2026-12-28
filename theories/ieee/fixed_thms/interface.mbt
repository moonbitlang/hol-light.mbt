// Checked-in human-readable theory interface for IEEE/fixed_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ieee/fixed_thms`.

///|
pub let theory_interface : String =
  #|theory "IEEE/fixed_thms"
  #|
  #|const fixed_corr : fformat -> num -> real
  #|const fixed_preimage : fformat -> num -> bool
  #|const is_closest : fformat -> real -> real -> bool
  #|const to_even : fformat -> real -> real -> bool
  #|const to_zero : fformat -> real -> real -> bool
  #|const to_pinf : fformat -> real -> real -> bool
  #|const to_ninf : fformat -> real -> real -> bool
  #|
  #|def fixed_corr = `@` (λ fixed_corr : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> fformat -> num -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ fmt : fformat, ∀ n : num, fixed_corr _v1 fmt n = COND (n = 0) (real_of_num 0) (COND (ODD n) (real_mul (real_neg (real_of_num (DIV (n + 1) 2))) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))) (real_mul (real_of_num (DIV n 2)) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))))) (102, 105, 120, 101, 100, 95, 99, 111, 114, 114)
  #|def fixed_preimage = `@` (λ fixed_preimage : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> fformat -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), ∀ fmt : fformat, fixed_preimage _v1 fmt = GSPEC (λ `GEN%PVAR%1` : num, ∃ n : num, SETSPEC `GEN%PVAR%1` (0 <= n ∧ n <= 2 * EXP (fr fmt) (fp fmt - 1)) n)) (102, 105, 120, 101, 100, 95, 112, 114, 101, 105, 109, 97, 103, 101)
  #|def is_closest = `@` (λ is_closest : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ fmt : fformat, ∀ x y : real, is_closest _v1 fmt x y <=> (∀ s : real, IN s (fixed fmt) ∧ ¬(s = y) ==> closer y s x ∨ ¬closer s y x)) (105, 115, 95, 99, 108, 111, 115, 101, 115, 116)
  #|def to_even = `@` (λ to_even : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x y : real, to_even _v1 fmt x y <=> (∀ y2 : real, ∀ f : num, IN y2 (fixed fmt) ∧ is_closest fmt x y ∧ is_closest fmt x y2 ∧ ¬(y2 = y) ∧ is_frac fmt y f ==> EVEN f)) (116, 111, 95, 101, 118, 101, 110)
  #|def to_zero = `@` (λ to_zero : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x y : real, to_zero _v1 fmt x y <=> COND (real_le (real_of_num 0) x) (real_le (real_of_num 0) y ∧ real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)) (real_le y (real_of_num 0) ∧ real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y'))) (116, 111, 95, 122, 101, 114, 111)
  #|def to_pinf = `@` (λ to_pinf : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x y : real, to_pinf _v1 fmt x y <=> real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y')) (116, 111, 95, 112, 105, 110, 102)
  #|def to_ninf = `@` (λ to_ninf : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x y : real, to_ninf _v1 fmt x y <=> real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)) (116, 111, 95, 110, 105, 110, 102)
  #|
  #|thm FFORMAT_SPLIT = |- ∀ fmt : fformat, dest_fformat fmt = (FST (dest_fformat fmt), FST (SND (dest_fformat fmt)), SND (SND (dest_fformat fmt)))
  #|thm FFORMAT_VALID_IMP_RADIX_LT_1 = |- ∀ r p : num, ∀ e : int, is_valid_fformat (r, p, e) ==> 1 < FST (r, p, e)
  #|thm FFORMAT_VALID_IMP_RADIX_EVEN = |- ∀ r p : num, ∀ e : int, is_valid_fformat (r, p, e) ==> EVEN (FST (r, p, e))
  #|thm FFORMAT_VALID_IMP_PREC_LT_0 = |- ∀ r p : num, ∀ e : int, is_valid_fformat (r, p, e) ==> 0 < FST (SND (r, p, e))
  #|thm FFORMAT_VALID = |- ∀ fmt : fformat, is_valid_fformat (dest_fformat fmt)
  #|thm FFORMAT_RADIX_LT_1 = |- ∀ fmt : fformat, 1 < fr fmt
  #|thm FFORMAT_RADIX_LT_0 = |- ∀ fmt : fformat, 0 < fr fmt
  #|thm FFORMAT_RADIX_NE_0 = |- ∀ fmt : fformat, ¬(real_of_num (fr fmt) = real_of_num 0)
  #|thm FFORMAT_RADIX_EVEN = |- ∀ fmt : fformat, EVEN (fr fmt)
  #|thm FFORMAT_PREC_LT_0 = |- ∀ fmt : fformat, 0 < fp fmt
  #|thm FFORMAT_PREC_MINUS_1 = |- ∀ fmt : fformat, int_le (int_of_num 0) (int_sub (int_of_num (fp fmt)) (int_of_num 1))
  #|thm FFORMAT_PREC_IPOW_EQ_EXP = |- ∀ fmt : fformat, ipow (real_of_num (fr fmt)) (int_sub (int_of_num (fp fmt)) (int_of_num 1)) = real_of_num (EXP (fr fmt) (fp fmt - 1))
  #|thm FFORMAT_RADIX_IPOW_LE_0 = |- ∀ fmt : fformat, ∀ e : int, real_le (real_of_num 0) (ipow (real_of_num (fr fmt)) e)
  #|thm FFORMAT_RADIX_IPOW_LT_0 = |- ∀ fmt : fformat, ∀ e : int, real_lt (real_of_num 0) (ipow (real_of_num (fr fmt)) e)
  #|thm FFORMAT_RADIX_IPOW_NEQ_0 = |- ∀ fmt : fformat, ∀ e : int, ¬(ipow (real_of_num (fr fmt)) e = real_of_num 0)
  #|thm FFORMAT_RADIX_IPOW_ADD_EXP = |- ∀ fmt : fformat, ∀ u v : int, real_mul (ipow (real_of_num (fr fmt)) u) (ipow (real_of_num (fr fmt)) v) = ipow (real_of_num (fr fmt)) (int_add u v)
  #|thm FIXED_NEG_SYM = |- ∀ fmt : fformat, ∀ x : real, IN x (fixed fmt) <=> IN (real_neg x) (fixed fmt)
  #|thm FIXED_FINF_IN_FIXED = |- ∀ fmt : fformat, IN (finf fmt) (fixed fmt) ∧ IN (real_neg (finf fmt)) (fixed fmt)
  #|thm FIXED_ZERO_IN_FIXED = |- ∀ fmt : fformat, IN (real_of_num 0) (fixed fmt)
  #|thm FIXED_FULP_IN_FIXED = |- ∀ fmt : fformat, IN (fulp fmt) (fixed fmt)
  #|thm FIXED_FINF_BOUNDS = |- ∀ fmt : fformat, ∀ x : real, IN x (fixed fmt) ==> real_le (real_neg (finf fmt)) x ∧ real_le x (finf fmt)
  #|thm FIXED_FRAC_LT_0 = |- ∀ fmt : fformat, ∀ u : real, ∀ f : num, ¬(u = real_of_num 0) ∧ is_frac fmt u f ==> 0 < f
  #|thm FIXED_FF_EXISTS = |- ∀ fmt : fformat, ∀ x : real, IN x (fixed fmt) ==> (∃ f : num, ff fmt x = f ∧ is_frac fmt x f)
  #|thm FIXED_FF_UNIQUE = |- ∀ fmt : fformat, ∀ x : real, ∀ f1 f2 : num, is_frac fmt x f1 ∧ is_frac fmt x f2 ==> f1 = f2
  #|thm FIXED_FULP_LE_0 = |- ∀ fmt : fformat, real_le (real_of_num 0) (fulp fmt)
  #|thm FIXED_FULP_LT_0 = |- ∀ fmt : fformat, real_lt (real_of_num 0) (fulp fmt)
  #|thm FIXED_FULP_LE_FINF = |- ∀ fmt : fformat, real_le (fulp fmt) (finf fmt)
  #|thm FIXED_FF_LE = |- ∀ fmt : fformat, ∀ x : real, is_fixed fmt x ==> ff fmt x <= EXP (fr fmt) (fp fmt - 1)
  #|thm FIXED_FF_LT = |- ∀ fmt : fformat, ∀ x : real, is_fixed fmt x ∧ real_lt (real_abs x) (finf fmt) ==> ff fmt x < EXP (fr fmt) (fp fmt - 1)
  #|thm FIXED_FF_FINF = |- ∀ fmt : fformat, ff fmt (finf fmt) = EXP (fr fmt) (fp fmt - 1)
  #|thm FIXED_FF_NEG = |- ∀ fmt : fformat, ∀ x : real, is_fixed fmt x ==> ff fmt (real_neg x) = ff fmt x
  #|thm FIXED_FF_REP = |- ∀ fmt : fformat, ∀ x : real, is_fixed fmt x ==> real_abs x = real_mul (real_of_num (ff fmt x)) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))
  #|thm FIXED_FF_ZERO = |- ∀ fmt : fformat, ff fmt (real_of_num 0) = 0
  #|thm FIXED_CORR = [n : num, fmt : fformat] |- fixed_corr fmt n = COND (n = 0) (real_of_num 0) (COND (ODD n) (real_mul (real_neg (real_of_num (DIV (n + 1) 2))) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))) (real_mul (real_of_num (DIV n 2)) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))))
  #|thm FIXED_PREIMAGE = [fmt : fformat] |- fixed_preimage fmt = GSPEC (λ `GEN%PVAR%1` : num, ∃ n : num, SETSPEC `GEN%PVAR%1` (0 <= n ∧ n <= 2 * EXP (fr fmt) (fp fmt - 1)) n)
  #|thm FIXED_IN_IMAGE = |- ∀ fmt : fformat, ∀ x : real, IN x (fixed fmt) ==> (∃ n : num, IN n (fixed_preimage fmt) ∧ fixed_corr fmt n = x)
  #|thm FIXED_FINITE = |- ∀ fmt : fformat, FINITE (fixed fmt)
  #|thm FIXED_NONEMPTY = |- ∀ fmt : fformat, ¬(fixed fmt = EMPTY[real])
  #|thm FIXED_GLB_EXISTS = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∃ y : real, glb fmt x = y ∧ is_glb fmt x y)
  #|thm FIXED_LUB_EXISTS = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∃ y : real, lub fmt x = y ∧ is_lub fmt x y)
  #|thm FIXED_GLB_UNIQUE = |- ∀ fmt : fformat, ∀ x y1 y2 : real, real_le (real_abs x) (finf fmt) ∧ is_glb fmt x y1 ∧ is_glb fmt x y2 ==> y1 = y2
  #|thm FIXED_LUB_UNIQUE = |- ∀ fmt : fformat, ∀ x y1 y2 : real, real_le (real_abs x) (finf fmt) ∧ is_lub fmt x y1 ∧ is_lub fmt x y2 ==> y1 = y2
  #|thm FIXED_GLB_IS_FIXED = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> IN (glb fmt x) (fixed fmt)
  #|thm FIXED_LUB_IS_FIXED = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> IN (lub fmt x) (fixed fmt)
  #|thm FIXED_PLUS_FULP_NNEG = |- ∀ fmt : fformat, ∀ u : real, ∀ f : num, real_le (real_of_num 0) u ∧ is_frac fmt u f ==> real_add u (fulp fmt) = real_mul (real_of_num (f + 1)) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))
  #|thm FIXED_PLUS_FULP_NEG = |- ∀ fmt : fformat, ∀ u : real, ∀ f : num, real_lt u (real_of_num 0) ∧ is_frac fmt u f ==> real_add u (fulp fmt) = real_mul (real_neg (real_of_num (f - 1))) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))
  #|thm FIXED_FULP_DISTANCE = |- ∀ fmt : fformat, ∀ u v : real, IN u (fixed fmt) ∧ IN v (fixed fmt) ∧ real_le u v ∧ real_le v (real_add u (fulp fmt)) ==> v = u ∨ v = real_add u (fulp fmt)
  #|thm FIXED_GLB_LUB_BOUNDS = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> real_le (glb fmt x) (lub fmt x) ∧ real_le (lub fmt x) (real_add (glb fmt x) (fulp fmt))
  #|thm FIXED_GLB_LUB_DIST = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> lub fmt x = glb fmt x ∨ lub fmt x = real_add (glb fmt x) (fulp fmt)
  #|thm FIXED_GLB_LUB_DIST_2 = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> real_le (real_abs (real_sub (lub fmt x) (glb fmt x))) (fulp fmt)
  #|thm FIXED_GLB_LUB_FRAC = |- ∀ fmt : fformat, ∀ x : real, ∀ f1 f2 : num, real_le (real_abs x) (finf fmt) ==> is_frac fmt (lub fmt x) f1 ∧ is_frac fmt (glb fmt x) f2 ==> f1 = f2 ∧ lub fmt x = glb fmt x ∨ f1 = f2 + 1 ∨ f1 = f2 - 1
  #|thm FIXED_GLB_LUB_DISCRETE = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∀ s : real, IN s (fixed fmt) ==> real_le s (glb fmt x) ∨ real_le (lub fmt x) s)
  #|thm FIXED_GLB_LE_0 = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ∧ real_le (real_of_num 0) x ==> real_le (real_of_num 0) (glb fmt x)
  #|thm FIXED_GLB_LE_0_2 = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ∧ real_le x (real_of_num 0) ==> real_le (glb fmt x) (real_of_num 0)
  #|thm FIXED_LUB_LE_0 = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ∧ real_le (real_of_num 0) x ==> real_le (real_of_num 0) (lub fmt x)
  #|thm FIXED_LUB_LE_0_2 = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ∧ real_le x (real_of_num 0) ==> real_le (lub fmt x) (real_of_num 0)
  #|thm CLOSER_LOWER = |- ∀ x y z : real, real_lt x y ∧ real_le y z ==> closer y x z
  #|thm CLOSER_HIGHER = |- ∀ x y z : real, real_le x y ∧ real_lt y z ==> closer y z x
  #|thm CLOSER_EQ = |- ∀ x y : real, closer y y x <=> F
  #|thm CLOSER_NEG = |- ∀ a x y : real, closer x y a ==> ¬closer y x a
  #|thm CLOSER_TRANS = |- ∀ a x y z : real, closer x y a ∧ closer y z a ==> closer x z a
  #|thm CLOSER_TRANS_2 = |- ∀ a x y z : real, ¬closer x y a ∧ ¬closer y x a ∧ closer y z a ==> closer x z a
  #|thm CLOSER_BETWEEN_1 = |- ∀ a x y : real, (closer x y a ∨ ¬closer y x a) ∧ real_le x a ∧ real_le a y ==> real_le (real_abs (real_sub x a)) (real_div (real_abs (real_sub y x)) (real_of_num 2))
  #|thm CLOSER_BETWEEN_2 = |- ∀ a x y : real, (closer y x a ∨ ¬closer x y a) ∧ real_le x a ∧ real_le a y ==> real_le (real_abs (real_sub y a)) (real_div (real_abs (real_sub y x)) (real_of_num 2))
  #|thm is_closest = [fmt : fformat, y : real, x : real] |- is_closest fmt x y <=> (∀ s : real, IN s (fixed fmt) ∧ ¬(s = y) ==> closer y s x ∨ ¬closer s y x)
  #|thm to_even = [x : real, fmt : fformat, y : real] |- to_even fmt x y <=> (∀ y2 : real, ∀ f : num, IN y2 (fixed fmt) ∧ is_closest fmt x y ∧ is_closest fmt x y2 ∧ ¬(y2 = y) ∧ is_frac fmt y f ==> EVEN f)
  #|thm FIXED_RD_NEAREST_CLOSEST = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∃ y : real, fround fmt To_near x = y ∧ is_fixed fmt y ∧ is_closest fmt x y)
  #|thm FIXED_RD_NEAREST_EVEN = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∃ y : real, fround fmt To_near x = y ∧ is_fixed fmt y ∧ to_even fmt x y)
  #|thm FIXED_RD_NEAREST_EXISTS = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∃ y : real, fround fmt To_near x = y ∧ is_fixed fmt y ∧ is_closest fmt x y ∧ to_even fmt x y)
  #|thm to_zero = [fmt : fformat, x : real, y : real] |- to_zero fmt x y <=> COND (real_le (real_of_num 0) x) (real_le (real_of_num 0) y ∧ real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)) (real_le y (real_of_num 0) ∧ real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y'))
  #|thm FIXED_RD_ZERO_EXISTS = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∃ y : real, fround fmt To_zero x = y ∧ is_fixed fmt y ∧ to_zero fmt x y)
  #|thm to_pinf = [fmt : fformat, x : real, y : real] |- to_pinf fmt x y <=> real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y')
  #|thm FIXED_RD_PINF_EXISTS = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∃ y : real, fround fmt To_pinf x = y ∧ is_fixed fmt y ∧ to_pinf fmt x y)
  #|thm to_ninf = [fmt : fformat, x : real, y : real] |- to_ninf fmt x y <=> real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)
  #|thm FIXED_RD_NINF_EXISTS = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> (∃ y : real, fround fmt To_ninf x = y ∧ is_fixed fmt y ∧ to_ninf fmt x y)
  #|thm FIXED_RD_IS_GLB_LUB = |- ∀ fmt : fformat, ∀ x : real, ∀ m : roundmode, ∀ y : real, fround fmt m x = y ==> y = glb fmt x ∨ y = lub fmt x
  #|thm FIXED_RD_IS_GLB_LUB_2 = |- ∀ fmt : fformat, ∀ x : real, ∀ m : roundmode, fround fmt m x = glb fmt x ∨ fround fmt m x = lub fmt x
  #|thm FIXED_RD_LE_0 = |- ∀ fmt : fformat, ∀ x : real, ∀ m : roundmode, real_le (real_abs x) (finf fmt) ∧ real_le (real_of_num 0) x ==> real_le (real_of_num 0) (fround fmt m x)
  #|thm FIXED_RD_LE_0_2 = |- ∀ fmt : fformat, ∀ x : real, ∀ m : roundmode, real_le (real_abs x) (finf fmt) ∧ real_le x (real_of_num 0) ==> real_le (fround fmt m x) (real_of_num 0)
  #|thm FIXED_RD_MONO = |- ∀ fmt : fformat, ∀ x y : real, ∀ m : roundmode, real_le (real_abs x) (finf fmt) ∧ is_fixed fmt y ∧ real_le x y ==> real_le (fround fmt m x) y
  #|thm FIXED_RD_MONO_2 = |- ∀ fmt : fformat, ∀ x y : real, ∀ m : roundmode, real_le (real_abs x) (finf fmt) ∧ is_fixed fmt y ∧ real_le y x ==> real_le y (fround fmt m x)
  #|thm FIXED_RD_EQ_0 = |- ∀ fmt : fformat, ∀ m : roundmode, fround fmt m (real_of_num 0) = real_of_num 0
  #|thm FIXED_RD_IS_FIXED = |- ∀ fmt : fformat, ∀ x : real, ∀ m : roundmode, real_le (real_abs x) (finf fmt) ==> is_fixed fmt (fround fmt m x)
  #|thm FIXED_RD_NEAREST_ABS_ERROR = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> real_le (real_abs (real_sub (fround fmt To_near x) x)) (real_div (fulp fmt) (real_of_num 2))
  #|thm FIXED_RD_ZERO_ABS_ERROR = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> real_le (real_abs (real_sub (fround fmt To_zero x) x)) (fulp fmt)
  #|thm FIXED_RD_PINF_ABS_ERROR = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> real_le (real_abs (real_sub (fround fmt To_pinf x) x)) (fulp fmt)
  #|thm FIXED_RD_NINF_ABS_ERROR = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ==> real_le (real_abs (real_sub (fround fmt To_ninf x) x)) (fulp fmt)
  #|thm FIXED_RD_NEAREST_TO_GLB = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ∧ real_lt x (real_add (glb fmt x) (real_div (fulp fmt) (real_of_num 2))) ==> fround fmt To_near x = glb fmt x
  #|thm FIXED_RD_NEAREST_TO_LUB = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ∧ real_lt (real_sub (lub fmt x) (real_div (fulp fmt) (real_of_num 2))) x ==> fround fmt To_near x = lub fmt x
  #|thm FIXED_RD_NEAREST_TO_0 = |- ∀ fmt : fformat, ∀ x : real, real_lt (real_abs x) (real_div (fulp fmt) (real_of_num 2)) ==> fround fmt To_near x = real_of_num 0
  #|thm FIXED_RD_NEAREST_REL_ERROR = |- ∀ fmt : fformat, ∀ x : real, real_le (real_abs x) (finf fmt) ∧ ¬(x = real_of_num 0) ==> real_le (rerror x (fround fmt To_near x)) (real_of_num 1)
  #|
  #|state pair_def (|- fixed_corr = `@` (λ fixed_corr : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> fformat -> num -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ fmt : fformat, ∀ n : num, fixed_corr _v1 fmt n = COND (n = 0) (real_of_num 0) (COND (ODD n) (real_mul (real_neg (real_of_num (DIV (n + 1) 2))) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))) (real_mul (real_of_num (DIV n 2)) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))))) (102, 105, 120, 101, 100, 95, 99, 111, 114, 114))
  #|state pair_def FIXED_CORR
  #|state pair_def (|- fixed_preimage = `@` (λ fixed_preimage : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> fformat -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), ∀ fmt : fformat, fixed_preimage _v1 fmt = GSPEC (λ `GEN%PVAR%1` : num, ∃ n : num, SETSPEC `GEN%PVAR%1` (0 <= n ∧ n <= 2 * EXP (fr fmt) (fp fmt - 1)) n)) (102, 105, 120, 101, 100, 95, 112, 114, 101, 105, 109, 97, 103, 101))
  #|state pair_def FIXED_PREIMAGE
  #|state pair_def (|- is_closest = `@` (λ is_closest : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ fmt : fformat, ∀ x y : real, is_closest _v1 fmt x y <=> (∀ s : real, IN s (fixed fmt) ∧ ¬(s = y) ==> closer y s x ∨ ¬closer s y x)) (105, 115, 95, 99, 108, 111, 115, 101, 115, 116))
  #|state pair_def is_closest
  #|state pair_def (|- to_even = `@` (λ to_even : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x y : real, to_even _v1 fmt x y <=> (∀ y2 : real, ∀ f : num, IN y2 (fixed fmt) ∧ is_closest fmt x y ∧ is_closest fmt x y2 ∧ ¬(y2 = y) ∧ is_frac fmt y f ==> EVEN f)) (116, 111, 95, 101, 118, 101, 110))
  #|state pair_def to_even
  #|state pair_def (|- to_zero = `@` (λ to_zero : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x y : real, to_zero _v1 fmt x y <=> COND (real_le (real_of_num 0) x) (real_le (real_of_num 0) y ∧ real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)) (real_le y (real_of_num 0) ∧ real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y'))) (116, 111, 95, 122, 101, 114, 111))
  #|state pair_def to_zero
  #|state pair_def (|- to_pinf = `@` (λ to_pinf : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x y : real, to_pinf _v1 fmt x y <=> real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y')) (116, 111, 95, 112, 105, 110, 102))
  #|state pair_def to_pinf
  #|state pair_def (|- to_ninf = `@` (λ to_ninf : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x y : real, to_ninf _v1 fmt x y <=> real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)) (116, 111, 95, 110, 105, 110, 102))
  #|state pair_def to_ninf
  #|state spec ["fixed_corr"] (|- ∃ fixed_corr : fformat -> num -> real, ∀ fmt : fformat, ∀ n : num, fixed_corr fmt n = COND (n = 0) (real_of_num 0) (COND (ODD n) (real_mul (real_neg (real_of_num (DIV (n + 1) 2))) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))) (real_mul (real_of_num (DIV n 2)) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))))) => (|- ∀ fmt : fformat, ∀ n : num, fixed_corr fmt n = COND (n = 0) (real_of_num 0) (COND (ODD n) (real_mul (real_neg (real_of_num (DIV (n + 1) 2))) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))) (real_mul (real_of_num (DIV n 2)) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1))))))
  #|state spec ["fixed_preimage"] (|- ∃ fixed_preimage : fformat -> num -> bool, ∀ fmt : fformat, fixed_preimage fmt = GSPEC (λ `GEN%PVAR%1` : num, ∃ n : num, SETSPEC `GEN%PVAR%1` (0 <= n ∧ n <= 2 * EXP (fr fmt) (fp fmt - 1)) n)) => (|- ∀ fmt : fformat, fixed_preimage fmt = GSPEC (λ `GEN%PVAR%1` : num, ∃ n : num, SETSPEC `GEN%PVAR%1` (0 <= n ∧ n <= 2 * EXP (fr fmt) (fp fmt - 1)) n))
  #|state spec ["is_closest"] (|- ∃ is_closest : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, is_closest fmt x y <=> (∀ s : real, IN s (fixed fmt) ∧ ¬(s = y) ==> closer y s x ∨ ¬closer s y x)) => (|- ∀ fmt : fformat, ∀ x y : real, is_closest fmt x y <=> (∀ s : real, IN s (fixed fmt) ∧ ¬(s = y) ==> closer y s x ∨ ¬closer s y x))
  #|state spec ["to_even"] (|- ∃ to_even : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, to_even fmt x y <=> (∀ y2 : real, ∀ f : num, IN y2 (fixed fmt) ∧ is_closest fmt x y ∧ is_closest fmt x y2 ∧ ¬(y2 = y) ∧ is_frac fmt y f ==> EVEN f)) => (|- ∀ fmt : fformat, ∀ x y : real, to_even fmt x y <=> (∀ y2 : real, ∀ f : num, IN y2 (fixed fmt) ∧ is_closest fmt x y ∧ is_closest fmt x y2 ∧ ¬(y2 = y) ∧ is_frac fmt y f ==> EVEN f))
  #|state spec ["to_zero"] (|- ∃ to_zero : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, to_zero fmt x y <=> COND (real_le (real_of_num 0) x) (real_le (real_of_num 0) y ∧ real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)) (real_le y (real_of_num 0) ∧ real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y'))) => (|- ∀ fmt : fformat, ∀ x y : real, to_zero fmt x y <=> COND (real_le (real_of_num 0) x) (real_le (real_of_num 0) y ∧ real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)) (real_le y (real_of_num 0) ∧ real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y')))
  #|state spec ["to_pinf"] (|- ∃ to_pinf : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, to_pinf fmt x y <=> real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y')) => (|- ∀ fmt : fformat, ∀ x y : real, to_pinf fmt x y <=> real_le x y ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le x y' ==> real_le y y'))
  #|state spec ["to_ninf"] (|- ∃ to_ninf : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, to_ninf fmt x y <=> real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y)) => (|- ∀ fmt : fformat, ∀ x y : real, to_ninf fmt x y <=> real_le y x ∧ (∀ y' : real, IN y' (fixed fmt) ∧ real_le y' x ==> real_le y' y))

///|
fn init {
  @theory.register_interface("IEEE/fixed_thms", theory_interface)
}

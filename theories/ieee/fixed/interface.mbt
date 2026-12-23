// Checked-in human-readable theory interface for IEEE/fixed.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ieee/fixed`.

///|
pub let theory_interface : String =
  #|theory "IEEE/fixed"
  #|
  #|type fformat/0
  #|type roundmode/0
  #|
  #|const is_valid_fformat : prod(num, prod(num, int)) -> bool
  #|const mk_fformat : prod(num, prod(num, int)) -> fformat
  #|const dest_fformat : fformat -> prod(num, prod(num, int))
  #|const fr : fformat -> num
  #|const fp : fformat -> num
  #|const fe : fformat -> int
  #|const is_frac : fformat -> real -> num -> bool
  #|const ff : fformat -> real -> num
  #|const is_fixed : fformat -> real -> bool
  #|const fulp : fformat -> real
  #|const finf : fformat -> real
  #|const fixed : fformat -> real -> bool
  #|const is_lb : fformat -> real -> real -> bool
  #|const is_glb : fformat -> real -> real -> bool
  #|const is_ub : fformat -> real -> real -> bool
  #|const is_lub : fformat -> real -> real -> bool
  #|const glb : fformat -> real -> real
  #|const lub : fformat -> real -> real
  #|const _mk_roundmode : recspace(bool) -> roundmode
  #|const _dest_roundmode : roundmode -> recspace(bool)
  #|const _g_IEEE_fixed_1 : roundmode
  #|const _g_IEEE_fixed_2 : roundmode
  #|const _g_IEEE_fixed_3 : roundmode
  #|const _g_IEEE_fixed_4 : roundmode
  #|const To_near : roundmode
  #|const To_zero : roundmode
  #|const To_pinf : roundmode
  #|const To_ninf : roundmode
  #|const fround : fformat -> roundmode -> real -> real
  #|
  #|def is_valid_fformat = `@` (λ is_valid_fformat : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> prod(num, prod(num, int)) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), ∀ r p : num, ∀ e : int, is_valid_fformat _v1 (r, p, e) <=> 1 < r ∧ EVEN r ∧ 0 < p) (105, 115, 95, 118, 97, 108, 105, 100, 95, 102, 102, 111, 114, 109, 97, 116)
  #|def fr = `@` (λ fr : prod(num, num) -> fformat -> num, ∀ _v1 : prod(num, num), ∀ fmt : fformat, fr _v1 fmt = FST (dest_fformat fmt)) (102, 114)
  #|def fp = `@` (λ fp : prod(num, num) -> fformat -> num, ∀ _v1 : prod(num, num), ∀ fmt : fformat, fp _v1 fmt = FST (SND (dest_fformat fmt))) (102, 112)
  #|def fe = `@` (λ fe : prod(num, num) -> fformat -> int, ∀ _v1 : prod(num, num), ∀ fmt : fformat, fe _v1 fmt = SND (SND (dest_fformat fmt))) (102, 101)
  #|def is_frac = `@` (λ is_frac : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x : real, ∀ f : num, is_frac _v1 fmt x f <=> f <= EXP (fr fmt) (fp fmt - 1) ∧ real_abs x = real_mul (real_of_num f) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))) (105, 115, 95, 102, 114, 97, 99)
  #|def ff = `@` (λ ff : prod(num, num) -> fformat -> real -> num, ∀ _v1 : prod(num, num), ∀ fmt : fformat, ∀ x : real, ff _v1 fmt x = `@` (λ f : num, is_frac fmt x f)) (102, 102)
  #|def is_fixed = `@` (λ is_fixed : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> fformat -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ fmt : fformat, ∀ x : real, is_fixed _v1 fmt x <=> (∃ f : num, is_frac fmt x f)) (105, 115, 95, 102, 105, 120, 101, 100)
  #|def fulp = `@` (λ fulp : prod(num, prod(num, prod(num, num))) -> fformat -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ fmt : fformat, fulp _v1 fmt = ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1))) (102, 117, 108, 112)
  #|def finf = `@` (λ finf : prod(num, prod(num, prod(num, num))) -> fformat -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ fmt : fformat, finf _v1 fmt = ipow (real_of_num (fr fmt)) (fe fmt)) (102, 105, 110, 102)
  #|def fixed = `@` (λ fixed : prod(num, prod(num, prod(num, prod(num, num)))) -> fformat -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ fmt : fformat, fixed _v1 fmt = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (is_fixed fmt x) x)) (102, 105, 120, 101, 100)
  #|def is_lb = `@` (λ is_lb : prod(num, prod(num, prod(num, prod(num, num)))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ fmt : fformat, ∀ x y : real, is_lb _v1 fmt x y <=> IN y (fixed fmt) ∧ real_le y x) (105, 115, 95, 108, 98)
  #|def is_glb = `@` (λ is_glb : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ fmt : fformat, ∀ x y : real, is_glb _v1 fmt x y <=> is_lb fmt x y ∧ (∀ y' : real, is_lb fmt x y' ==> real_le y' y)) (105, 115, 95, 103, 108, 98)
  #|def is_ub = `@` (λ is_ub : prod(num, prod(num, prod(num, prod(num, num)))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ fmt : fformat, ∀ x y : real, is_ub _v1 fmt x y <=> IN y (fixed fmt) ∧ real_le x y) (105, 115, 95, 117, 98)
  #|def is_lub = `@` (λ is_lub : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ fmt : fformat, ∀ x y : real, is_lub _v1 fmt x y <=> is_ub fmt x y ∧ (∀ y' : real, is_ub fmt x y' ==> real_le y y')) (105, 115, 95, 108, 117, 98)
  #|def glb = `@` (λ glb : prod(num, prod(num, num)) -> fformat -> real -> real, ∀ _v1 : prod(num, prod(num, num)), ∀ fmt : fformat, ∀ x : real, glb _v1 fmt x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le y x) y))) (103, 108, 98)
  #|def lub = `@` (λ lub : prod(num, prod(num, num)) -> fformat -> real -> real, ∀ _v1 : prod(num, prod(num, num)), ∀ fmt : fformat, ∀ x : real, lub _v1 fmt x = inf (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le x y) y))) (108, 117, 98)
  #|def _g_IEEE_fixed_1 = _mk_roundmode (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_IEEE_fixed_2 = _mk_roundmode (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_IEEE_fixed_3 = _mk_roundmode (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_IEEE_fixed_4 = _mk_roundmode (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def To_near = _g_IEEE_fixed_1
  #|def To_zero = _g_IEEE_fixed_2
  #|def To_pinf = _g_IEEE_fixed_3
  #|def To_ninf = _g_IEEE_fixed_4
  #|def fround = `@` (λ fround : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> fformat -> roundmode -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ fmt : fformat, ∀ x : real, fround _v1 fmt To_near x = LET (λ lo hi : real, LET_END (COND (closer lo hi x) lo (COND (closer hi lo x) hi (COND (EVEN (ff fmt lo)) lo hi)))) (glb fmt x) (lub fmt x)) ∧ (∀ fmt : fformat, ∀ x : real, fround _v1 fmt To_zero x = COND (real_le (real_of_num 0) x) (glb fmt x) (lub fmt x)) ∧ (∀ fmt : fformat, ∀ x : real, fround _v1 fmt To_pinf x = lub fmt x) ∧ (∀ fmt : fformat, ∀ x : real, fround _v1 fmt To_ninf x = glb fmt x)) (102, 114, 111, 117, 110, 100)
  #|
  #|thm is_valid_fformat = [e : int, r : num, p : num] |- is_valid_fformat (r, p, e) <=> 1 < r ∧ EVEN r ∧ 0 < p
  #|thm fformat_typbij = |- (∀ a : fformat, mk_fformat (dest_fformat a) = a) ∧ (∀ r : prod(num, prod(num, int)), is_valid_fformat r <=> dest_fformat (mk_fformat r) = r)
  #|thm fr = [fmt : fformat] |- fr fmt = FST (dest_fformat fmt)
  #|thm fp = [fmt : fformat] |- fp fmt = FST (SND (dest_fformat fmt))
  #|thm fe = [fmt : fformat] |- fe fmt = SND (SND (dest_fformat fmt))
  #|thm is_frac = [x : real, f : num, fmt : fformat] |- is_frac fmt x f <=> f <= EXP (fr fmt) (fp fmt - 1) ∧ real_abs x = real_mul (real_of_num f) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))
  #|thm ff = [fmt : fformat, x : real] |- ff fmt x = `@` (λ f : num, is_frac fmt x f)
  #|thm is_fixed = [fmt : fformat, x : real] |- is_fixed fmt x <=> (∃ f : num, is_frac fmt x f)
  #|thm fulp = [fmt : fformat] |- fulp fmt = ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1))
  #|thm finf = [fmt : fformat] |- finf fmt = ipow (real_of_num (fr fmt)) (fe fmt)
  #|thm fixed = [fmt : fformat] |- fixed fmt = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (is_fixed fmt x) x)
  #|thm is_lb = [fmt : fformat, y : real, x : real] |- is_lb fmt x y <=> IN y (fixed fmt) ∧ real_le y x
  #|thm is_glb = [fmt : fformat, x : real, y : real] |- is_glb fmt x y <=> is_lb fmt x y ∧ (∀ y' : real, is_lb fmt x y' ==> real_le y' y)
  #|thm is_ub = [fmt : fformat, x : real, y : real] |- is_ub fmt x y <=> IN y (fixed fmt) ∧ real_le x y
  #|thm is_lub = [fmt : fformat, x : real, y : real] |- is_lub fmt x y <=> is_ub fmt x y ∧ (∀ y' : real, is_ub fmt x y' ==> real_le y y')
  #|thm glb = [fmt : fformat, x : real] |- glb fmt x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le y x) y))
  #|thm lub = [fmt : fformat, x : real] |- lub fmt x = inf (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le x y) y))
  #|thm roundmode_INDUCT = |- ∀ P : roundmode -> bool, P To_near ∧ P To_zero ∧ P To_pinf ∧ P To_ninf ==> (∀ x : roundmode, P x)
  #|thm roundmode_RECURSION = |- ∀ f0 f1 f2 f3 : 'Z, ∃ fn_ : roundmode -> 'Z, fn_ To_near = f0 ∧ fn_ To_zero = f1 ∧ fn_ To_pinf = f2 ∧ fn_ To_ninf = f3
  #|thm fround = [fmt : fformat, x : real] |- fround fmt To_near x = LET (λ lo hi : real, LET_END (COND (closer lo hi x) lo (COND (closer hi lo x) hi (COND (EVEN (ff fmt lo)) lo hi)))) (glb fmt x) (lub fmt x) ∧ fround fmt To_zero x = COND (real_le (real_of_num 0) x) (glb fmt x) (lub fmt x) ∧ fround fmt To_pinf x = lub fmt x ∧ fround fmt To_ninf x = glb fmt x
  #|
  #|state pair_def (|- is_valid_fformat = `@` (λ is_valid_fformat : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> prod(num, prod(num, int)) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), ∀ r p : num, ∀ e : int, is_valid_fformat _v1 (r, p, e) <=> 1 < r ∧ EVEN r ∧ 0 < p) (105, 115, 95, 118, 97, 108, 105, 100, 95, 102, 102, 111, 114, 109, 97, 116))
  #|state pair_def is_valid_fformat
  #|state pair_def (|- fr = `@` (λ fr : prod(num, num) -> fformat -> num, ∀ _v1 : prod(num, num), ∀ fmt : fformat, fr _v1 fmt = FST (dest_fformat fmt)) (102, 114))
  #|state pair_def fr
  #|state pair_def (|- fp = `@` (λ fp : prod(num, num) -> fformat -> num, ∀ _v1 : prod(num, num), ∀ fmt : fformat, fp _v1 fmt = FST (SND (dest_fformat fmt))) (102, 112))
  #|state pair_def fp
  #|state pair_def (|- fe = `@` (λ fe : prod(num, num) -> fformat -> int, ∀ _v1 : prod(num, num), ∀ fmt : fformat, fe _v1 fmt = SND (SND (dest_fformat fmt))) (102, 101))
  #|state pair_def fe
  #|state pair_def (|- is_frac = `@` (λ is_frac : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> fformat -> real -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ fmt : fformat, ∀ x : real, ∀ f : num, is_frac _v1 fmt x f <=> f <= EXP (fr fmt) (fp fmt - 1) ∧ real_abs x = real_mul (real_of_num f) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))) (105, 115, 95, 102, 114, 97, 99))
  #|state pair_def is_frac
  #|state pair_def (|- ff = `@` (λ ff : prod(num, num) -> fformat -> real -> num, ∀ _v1 : prod(num, num), ∀ fmt : fformat, ∀ x : real, ff _v1 fmt x = `@` (λ f : num, is_frac fmt x f)) (102, 102))
  #|state pair_def ff
  #|state pair_def (|- is_fixed = `@` (λ is_fixed : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> fformat -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ fmt : fformat, ∀ x : real, is_fixed _v1 fmt x <=> (∃ f : num, is_frac fmt x f)) (105, 115, 95, 102, 105, 120, 101, 100))
  #|state pair_def is_fixed
  #|state pair_def (|- fulp = `@` (λ fulp : prod(num, prod(num, prod(num, num))) -> fformat -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ fmt : fformat, fulp _v1 fmt = ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1))) (102, 117, 108, 112))
  #|state pair_def fulp
  #|state pair_def (|- finf = `@` (λ finf : prod(num, prod(num, prod(num, num))) -> fformat -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ fmt : fformat, finf _v1 fmt = ipow (real_of_num (fr fmt)) (fe fmt)) (102, 105, 110, 102))
  #|state pair_def finf
  #|state pair_def (|- fixed = `@` (λ fixed : prod(num, prod(num, prod(num, prod(num, num)))) -> fformat -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ fmt : fformat, fixed _v1 fmt = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (is_fixed fmt x) x)) (102, 105, 120, 101, 100))
  #|state pair_def fixed
  #|state pair_def (|- is_lb = `@` (λ is_lb : prod(num, prod(num, prod(num, prod(num, num)))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ fmt : fformat, ∀ x y : real, is_lb _v1 fmt x y <=> IN y (fixed fmt) ∧ real_le y x) (105, 115, 95, 108, 98))
  #|state pair_def is_lb
  #|state pair_def (|- is_glb = `@` (λ is_glb : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ fmt : fformat, ∀ x y : real, is_glb _v1 fmt x y <=> is_lb fmt x y ∧ (∀ y' : real, is_lb fmt x y' ==> real_le y' y)) (105, 115, 95, 103, 108, 98))
  #|state pair_def is_glb
  #|state pair_def (|- is_ub = `@` (λ is_ub : prod(num, prod(num, prod(num, prod(num, num)))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ fmt : fformat, ∀ x y : real, is_ub _v1 fmt x y <=> IN y (fixed fmt) ∧ real_le x y) (105, 115, 95, 117, 98))
  #|state pair_def is_ub
  #|state pair_def (|- is_lub = `@` (λ is_lub : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> fformat -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ fmt : fformat, ∀ x y : real, is_lub _v1 fmt x y <=> is_ub fmt x y ∧ (∀ y' : real, is_ub fmt x y' ==> real_le y y')) (105, 115, 95, 108, 117, 98))
  #|state pair_def is_lub
  #|state pair_def (|- glb = `@` (λ glb : prod(num, prod(num, num)) -> fformat -> real -> real, ∀ _v1 : prod(num, prod(num, num)), ∀ fmt : fformat, ∀ x : real, glb _v1 fmt x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le y x) y))) (103, 108, 98))
  #|state pair_def glb
  #|state pair_def (|- lub = `@` (λ lub : prod(num, prod(num, num)) -> fformat -> real -> real, ∀ _v1 : prod(num, prod(num, num)), ∀ fmt : fformat, ∀ x : real, lub _v1 fmt x = inf (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le x y) y))) (108, 117, 98))
  #|state pair_def lub
  #|state pair_def (|- _g_IEEE_fixed_1 = _mk_roundmode (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_IEEE_fixed_2 = _mk_roundmode (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_IEEE_fixed_3 = _mk_roundmode (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_IEEE_fixed_4 = _mk_roundmode (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- To_near = _g_IEEE_fixed_1)
  #|state pair_def (|- To_zero = _g_IEEE_fixed_2)
  #|state pair_def (|- To_pinf = _g_IEEE_fixed_3)
  #|state pair_def (|- To_ninf = _g_IEEE_fixed_4)
  #|state pair_def (|- fround = `@` (λ fround : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> fformat -> roundmode -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ fmt : fformat, ∀ x : real, fround _v1 fmt To_near x = LET (λ lo hi : real, LET_END (COND (closer lo hi x) lo (COND (closer hi lo x) hi (COND (EVEN (ff fmt lo)) lo hi)))) (glb fmt x) (lub fmt x)) ∧ (∀ fmt : fformat, ∀ x : real, fround _v1 fmt To_zero x = COND (real_le (real_of_num 0) x) (glb fmt x) (lub fmt x)) ∧ (∀ fmt : fformat, ∀ x : real, fround _v1 fmt To_pinf x = lub fmt x) ∧ (∀ fmt : fformat, ∀ x : real, fround _v1 fmt To_ninf x = glb fmt x)) (102, 114, 111, 117, 110, 100))
  #|state pair_def fround
  #|state spec ["is_valid_fformat"] (|- ∃ is_valid_fformat : prod(num, prod(num, int)) -> bool, ∀ r p : num, ∀ e : int, is_valid_fformat (r, p, e) <=> 1 < r ∧ EVEN r ∧ 0 < p) => (|- ∀ r p : num, ∀ e : int, is_valid_fformat (r, p, e) <=> 1 < r ∧ EVEN r ∧ 0 < p)
  #|state spec ["fr"] (|- ∃ fr : fformat -> num, ∀ fmt : fformat, fr fmt = FST (dest_fformat fmt)) => (|- ∀ fmt : fformat, fr fmt = FST (dest_fformat fmt))
  #|state spec ["fp"] (|- ∃ fp : fformat -> num, ∀ fmt : fformat, fp fmt = FST (SND (dest_fformat fmt))) => (|- ∀ fmt : fformat, fp fmt = FST (SND (dest_fformat fmt)))
  #|state spec ["fe"] (|- ∃ fe : fformat -> int, ∀ fmt : fformat, fe fmt = SND (SND (dest_fformat fmt))) => (|- ∀ fmt : fformat, fe fmt = SND (SND (dest_fformat fmt)))
  #|state spec ["is_frac"] (|- ∃ is_frac : fformat -> real -> num -> bool, ∀ fmt : fformat, ∀ x : real, ∀ f : num, is_frac fmt x f <=> f <= EXP (fr fmt) (fp fmt - 1) ∧ real_abs x = real_mul (real_of_num f) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))) => (|- ∀ fmt : fformat, ∀ x : real, ∀ f : num, is_frac fmt x f <=> f <= EXP (fr fmt) (fp fmt - 1) ∧ real_abs x = real_mul (real_of_num f) (ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1))))
  #|state spec ["ff"] (|- ∃ ff : fformat -> real -> num, ∀ fmt : fformat, ∀ x : real, ff fmt x = `@` (λ f : num, is_frac fmt x f)) => (|- ∀ fmt : fformat, ∀ x : real, ff fmt x = `@` (λ f : num, is_frac fmt x f))
  #|state spec ["is_fixed"] (|- ∃ is_fixed : fformat -> real -> bool, ∀ fmt : fformat, ∀ x : real, is_fixed fmt x <=> (∃ f : num, is_frac fmt x f)) => (|- ∀ fmt : fformat, ∀ x : real, is_fixed fmt x <=> (∃ f : num, is_frac fmt x f))
  #|state spec ["fulp"] (|- ∃ fulp : fformat -> real, ∀ fmt : fformat, fulp fmt = ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1))) => (|- ∀ fmt : fformat, fulp fmt = ipow (real_of_num (fr fmt)) (int_add (int_sub (fe fmt) (int_of_num (fp fmt))) (int_of_num 1)))
  #|state spec ["finf"] (|- ∃ finf : fformat -> real, ∀ fmt : fformat, finf fmt = ipow (real_of_num (fr fmt)) (fe fmt)) => (|- ∀ fmt : fformat, finf fmt = ipow (real_of_num (fr fmt)) (fe fmt))
  #|state spec ["fixed"] (|- ∃ fixed : fformat -> real -> bool, ∀ fmt : fformat, fixed fmt = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (is_fixed fmt x) x)) => (|- ∀ fmt : fformat, fixed fmt = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (is_fixed fmt x) x))
  #|state spec ["is_lb"] (|- ∃ is_lb : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, is_lb fmt x y <=> IN y (fixed fmt) ∧ real_le y x) => (|- ∀ fmt : fformat, ∀ x y : real, is_lb fmt x y <=> IN y (fixed fmt) ∧ real_le y x)
  #|state spec ["is_glb"] (|- ∃ is_glb : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, is_glb fmt x y <=> is_lb fmt x y ∧ (∀ y' : real, is_lb fmt x y' ==> real_le y' y)) => (|- ∀ fmt : fformat, ∀ x y : real, is_glb fmt x y <=> is_lb fmt x y ∧ (∀ y' : real, is_lb fmt x y' ==> real_le y' y))
  #|state spec ["is_ub"] (|- ∃ is_ub : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, is_ub fmt x y <=> IN y (fixed fmt) ∧ real_le x y) => (|- ∀ fmt : fformat, ∀ x y : real, is_ub fmt x y <=> IN y (fixed fmt) ∧ real_le x y)
  #|state spec ["is_lub"] (|- ∃ is_lub : fformat -> real -> real -> bool, ∀ fmt : fformat, ∀ x y : real, is_lub fmt x y <=> is_ub fmt x y ∧ (∀ y' : real, is_ub fmt x y' ==> real_le y y')) => (|- ∀ fmt : fformat, ∀ x y : real, is_lub fmt x y <=> is_ub fmt x y ∧ (∀ y' : real, is_ub fmt x y' ==> real_le y y'))
  #|state spec ["glb"] (|- ∃ glb : fformat -> real -> real, ∀ fmt : fformat, ∀ x : real, glb fmt x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le y x) y))) => (|- ∀ fmt : fformat, ∀ x : real, glb fmt x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le y x) y)))
  #|state spec ["lub"] (|- ∃ lub : fformat -> real -> real, ∀ fmt : fformat, ∀ x : real, lub fmt x = inf (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le x y) y))) => (|- ∀ fmt : fformat, ∀ x : real, lub fmt x = inf (GSPEC (λ `GEN%PVAR%1` : real, ∃ y : real, SETSPEC `GEN%PVAR%1` (IN y (fixed fmt) ∧ real_le x y) y)))
  #|state spec ["fround"] (|- ∃ fround : fformat -> roundmode -> real -> real, (∀ fmt : fformat, ∀ x : real, fround fmt To_near x = LET (λ lo hi : real, LET_END (COND (closer lo hi x) lo (COND (closer hi lo x) hi (COND (EVEN (ff fmt lo)) lo hi)))) (glb fmt x) (lub fmt x)) ∧ (∀ fmt : fformat, ∀ x : real, fround fmt To_zero x = COND (real_le (real_of_num 0) x) (glb fmt x) (lub fmt x)) ∧ (∀ fmt : fformat, ∀ x : real, fround fmt To_pinf x = lub fmt x) ∧ (∀ fmt : fformat, ∀ x : real, fround fmt To_ninf x = glb fmt x)) => (|- (∀ fmt : fformat, ∀ x : real, fround fmt To_near x = LET (λ lo hi : real, LET_END (COND (closer lo hi x) lo (COND (closer hi lo x) hi (COND (EVEN (ff fmt lo)) lo hi)))) (glb fmt x) (lub fmt x)) ∧ (∀ fmt : fformat, ∀ x : real, fround fmt To_zero x = COND (real_le (real_of_num 0) x) (glb fmt x) (lub fmt x)) ∧ (∀ fmt : fformat, ∀ x : real, fround fmt To_pinf x = lub fmt x) ∧ (∀ fmt : fformat, ∀ x : real, fround fmt To_ninf x = glb fmt x))
  #|state tydef ("fformat", "mk_fformat", "dest_fformat") (|- ∃ fmt : prod(num, prod(num, int)), is_valid_fformat fmt) fformat_typbij
  #|state ind_store ("roundmode", 4) roundmode_INDUCT roundmode_RECURSION
  #|state ind_type "enum Roundmode { To_near; To_zero; To_pinf; To_ninf }" roundmode_INDUCT roundmode_RECURSION
  #|state distinct "roundmode" (|- ¬(To_near = To_zero) ∧ ¬(To_near = To_pinf) ∧ ¬(To_near = To_ninf) ∧ ¬(To_zero = To_pinf) ∧ ¬(To_zero = To_ninf) ∧ ¬(To_pinf = To_ninf))

///|
fn init {
  @theory.register_interface("IEEE/fixed", theory_interface)
}

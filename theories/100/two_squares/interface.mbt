// Checked-in human-readable theory interface for 100/two_squares.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/two_squares`.

///|
pub let theory_interface : String =
  #|theory "100/two_squares"
  #|
  #|const involution : ('?1 -> '?1) -> ('?1 -> bool) -> bool
  #|const zset : num -> prod(num, prod(num, num)) -> bool
  #|const zag : prod(num, prod(num, num)) -> prod(num, prod(num, num))
  #|const tag : prod(num, prod(num, num)) -> prod(num, prod(num, num))
  #|
  #|def involution['?1] = (λ _v1 : '?1 -> '?1, λ _v2 : '?1 -> bool, ∀ x : '?1, IN x _v2 ==> IN (_v1 x) _v2 ∧ _v1 (_v1 x) = x)
  #|def zset = (λ _v1 : num, GSPEC (λ `GEN%PVAR%1` : prod(num, prod(num, num)), ∃ x y z : num, SETSPEC `GEN%PVAR%1` (EXP x 2 + 4 * (y * z) = _v1) (x, y, z)))
  #|def zag = (λ _v1 : prod(num, prod(num, num)), COND (FST _v1 + SND (SND _v1) < FST (SND _v1)) (FST _v1 + 2 * SND (SND _v1), SND (SND _v1), FST (SND _v1) - (FST _v1 + SND (SND _v1))) (COND (FST _v1 < 2 * FST (SND _v1)) (2 * FST (SND _v1) - FST _v1, FST (SND _v1), FST _v1 + SND (SND _v1) - FST (SND _v1)) (FST _v1 - 2 * FST (SND _v1), FST _v1 + SND (SND _v1) - FST (SND _v1), FST (SND _v1))))
  #|def tag = (λ _v1 : prod(num, prod(num, num)), (FST _v1, SND (SND _v1), FST (SND _v1)))
  #|
  #|thm involution = |- ∀ s : '?1 -> bool, ∀ f : '?1 -> '?1, involution f s <=> (∀ x : '?1, IN x s ==> IN (f x) s ∧ f (f x) = x)
  #|thm INVOLUTION_IMAGE = |- ∀ f : '?1 -> '?1, ∀ s : '?1 -> bool, involution f s ==> IMAGE f s = s
  #|thm INVOLUTION_DELETE = [f : '?1 -> '?1, s : '?1 -> bool, a : '?1] |- involution f s ∧ IN a s ∧ f a = a ==> involution f (DELETE s a)
  #|thm INVOLUTION_STEPDOWN = [s : '?1 -> bool, f : '?1 -> '?1, a : '?1] |- involution f s ∧ IN a s ==> involution f (DIFF s (INSERT a (INSERT (f a) EMPTY['?1])))
  #|thm INVOLUTION_NOFIXES = [s : '?1 -> bool, f : '?1 -> '?1] |- involution f s ==> involution f (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = x)) x))
  #|thm INVOLUTION_SUBSET = |- ∀ f : '?1 -> '?1, ∀ s t : '?1 -> bool, involution f s ∧ (∀ x : '?1, IN x t ==> IN (f x) t) ∧ SUBSET t s ==> involution f t
  #|thm INVOLUTION_EVEN = [f : 'A -> 'A] |- ∀ s : 'A -> bool, FINITE s ∧ involution f s ∧ (∀ x : 'A, IN x s ==> ¬(f x = x)) ==> EVEN (CARD s)
  #|thm INVOLUTION_FIX_ODD = [f : 'A -> 'A, s : 'A -> bool] |- FINITE s ∧ involution f s ∧ (∃! a : 'A, IN a s ∧ f a = a) ==> ODD (CARD s)
  #|thm INVOLUTION_ODD = [f : '?2 -> '?2] |- ∀ n : '?1, ∀ s : '?2 -> bool, FINITE s ∧ involution f s ∧ ODD (CARD s) ==> (∃ a : '?2, IN a s ∧ f a = a)
  #|thm INVOLUTION_FIX_FIX = |- ∀ f g : '?1 -> '?1, ∀ s : '?1 -> bool, FINITE s ∧ involution f s ∧ involution g s ∧ (∃! x : '?1, IN x s ∧ f x = x) ==> (∃ x : '?1, IN x s ∧ g x = x)
  #|thm zset = |- ∀ a : num, zset a = GSPEC (λ `GEN%PVAR%1` : prod(num, prod(num, num)), ∃ x y z : num, SETSPEC `GEN%PVAR%1` (EXP x 2 + 4 * (y * z) = a) (x, y, z))
  #|thm zag = |- ∀ x z y : num, zag (x, y, z) = COND (x + z < y) (x + 2 * z, z, y - (x + z)) (COND (x < 2 * y) (2 * y - x, y, x + z - y) (x - 2 * y, x + z - y, y))
  #|thm tag = |- ∀ x z y : num, tag (x, y, z) = (x, z, y)
  #|thm ZAG_INVOLUTION_GENERAL = [x : num, y : num, z : num] |- 0 < x ∧ 0 < y ∧ 0 < z ==> zag (zag (x, y, z)) = (x, y, z)
  #|thm IN_TRIPLE = [P : '?1 -> '?2 -> '?3 -> bool, a : '?1, b : '?2, c : '?3] |- IN (a, b, c) (GSPEC (λ `GEN%PVAR%1` : prod('?1, prod('?2, '?3)), ∃ x : '?1, ∃ y : '?2, ∃ z : '?3, SETSPEC `GEN%PVAR%1` (P x y z) (x, y, z))) <=> P a b c
  #|thm PRIME_SQUARE = |- ∀ n : num, ¬prime (n * n)
  #|thm PRIME_4X = |- ∀ n : num, ¬prime (4 * n)
  #|thm PRIME_XYZ_NONZERO = [x : num, y : num, z : num] |- prime (EXP x 2 + 4 * (y * z)) ==> 0 < x ∧ 0 < y ∧ 0 < z
  #|thm ZAG_INVOLUTION = |- ∀ p : num, prime p ==> involution zag (zset p)
  #|thm TAG_INVOLUTION = |- ∀ a : num, involution tag (zset a)
  #|thm ZAG_LEMMA = [z : num, y : num, x : num] |- zag (x, y, z) = (x, y, z) ==> y = x
  #|thm ZSET_BOUND = [x : num, y : num, z : num, p : num] |- 0 < y ∧ 0 < z ∧ EXP x 2 + 4 * (y * z) = p ==> x <= p ∧ y <= p ∧ z <= p
  #|thm ZSET_FINITE = |- ∀ p : num, prime p ==> FINITE (zset p)
  #|thm SUM_OF_TWO_SQUARES = |- ∀ p k : num, prime p ∧ p = 4 * k + 1 ==> (∃ x y : num, p = EXP x 2 + EXP y 2)
  #|
  #|state pair_def involution
  #|state pair_def zset
  #|state pair_def zag
  #|state pair_def tag

///|
fn init {
  @theory.register_interface("100/two_squares", theory_interface)
}

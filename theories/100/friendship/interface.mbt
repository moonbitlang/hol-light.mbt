// Checked-in human-readable theory interface for 100/friendship.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/friendship`.

///|
pub let theory_interface : String =
  #|theory "100/friendship"
  #|
  #|const cycle : ('?1 -> '?1 -> bool) -> num -> (num -> '?1) -> bool
  #|const path : ('?1 -> '?1 -> bool) -> num -> (num -> '?1) -> bool
  #|const shiftable : (num -> '?1) -> (num -> '?1) -> bool
  #|
  #|def cycle['?1] = (λ _v1 : '?1 -> '?1 -> bool, λ _v2 : num, λ _v3 : num -> '?1, (∀ i : num, _v1 (_v3 i) (_v3 (i + 1))) ∧ (∀ i : num, _v3 (i + _v2) = _v3 i))
  #|def path['?1] = (λ _v1 : '?1 -> '?1 -> bool, λ _v2 : num, λ _v3 : num -> '?1, (∀ i : num, i < _v2 ==> _v1 (_v3 i) (_v3 (i + 1))) ∧ (∀ i : num, _v2 < i ==> _v3 i = `@` (λ x : '?1, T)))
  #|def shiftable['?1] = (λ _v1 _v2 : num -> '?1, ∃ k : num, ∀ i : num, _v1 i = _v2 (i + k))
  #|
  #|thm GCD_INDUCT = |- ∀ P : num -> bool, (∀ m n : num, P m ∧ P (m + n) ==> P n) ==> (∀ m n : num, P m ∧ P n ==> P (num_gcd (m, n)))
  #|thm LOOP_GCD = |- ∀ x : num -> '?1, ∀ m n : num, (∀ i : num, x (i + m) = x i) ∧ (∀ i : num, x (i + n) = x i) ==> (∀ i : num, x (i + num_gcd (m, n)) = x i)
  #|thm LOOP_COPRIME = |- ∀ x : num -> '?1, ∀ m n : num, (∀ i : num, x (i + m) = x i) ∧ (∀ i : num, x (i + n) = x i) ∧ num_coprime (m, n) ==> (∀ i : num, x i = x 0)
  #|thm EQUIVALENCE_UNIFORM_PARTITION = |- ∀ R : 'A -> 'A -> bool, ∀ s : 'A -> bool, ∀ k : num, FINITE s ∧ (∀ x : 'A, IN x s ==> R x x) ∧ (∀ x y : 'A, R x y ==> R y x) ∧ (∀ x y z : 'A, R x y ∧ R y z ==> R x z) ∧ (∀ x : 'A, IN x s ==> CARD (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (IN y s ∧ R x y) y)) = k) ==> num_divides k (CARD s)
  #|thm EQUIVALENCE_UNIFORM_PARTITION_RESTRICT = |- ∀ R : 'A -> 'A -> bool, ∀ s : 'A -> bool, ∀ k : num, FINITE s ∧ (∀ x : 'A, IN x s ==> R x x) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ R x y ==> R y x) ∧ (∀ x y z : 'A, IN x s ∧ IN y s ∧ IN z s ∧ R x y ∧ R y z ==> R x z) ∧ (∀ x : 'A, IN x s ==> CARD (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (IN y s ∧ R x y) y)) = k) ==> num_divides k (CARD s)
  #|thm ELEMENTS_PAIR_UP = |- ∀ s : 'A -> bool, ∀ r : 'A -> 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> ¬r x x) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ r x y ==> r y x) ∧ (∀ x : 'A, IN x s ==> (∃! y : 'A, IN y s ∧ r x y)) ==> EVEN (CARD s)
  #|thm cycle = |- ∀ r : '?1 -> '?1 -> bool, ∀ k : num, ∀ x : num -> '?1, cycle r k x <=> (∀ i : num, r (x i) (x (i + 1))) ∧ (∀ i : num, x (i + k) = x i)
  #|thm path = |- ∀ r : '?1 -> '?1 -> bool, ∀ k : num, ∀ x : num -> '?1, path r k x <=> (∀ i : num, i < k ==> r (x i) (x (i + 1))) ∧ (∀ i : num, k < i ==> x i = `@` (λ x : '?1, T))
  #|thm CYCLE_OFFSET = |- ∀ r : 'A -> 'A -> bool, ∀ k : num, ∀ x : num -> 'A, cycle r k x ==> (∀ i m : num, x (m * k + i) = x i)
  #|thm CYCLE_MOD = |- ∀ r : 'A -> 'A -> bool, ∀ k : num, ∀ x : num -> 'A, cycle r k x ∧ ¬(k = 0) ==> (∀ i : num, x (MOD i k) = x i)
  #|thm PATHS_MONO = [r : '?1 -> '?1 -> bool, s : '?1 -> '?1 -> bool, k : num] |- (∀ x y : '?1, r x y ==> s x y) ==> SUBSET (GSPEC (λ `GEN%PVAR%1` : num -> '?1, ∃ x : num -> '?1, SETSPEC `GEN%PVAR%1` (path r k x) x)) (GSPEC (λ `GEN%PVAR%2` : num -> '?1, ∃ x : num -> '?1, SETSPEC `GEN%PVAR%2` (path s k x) x))
  #|thm HAS_SIZE_PATHS = |- ∀ N m : num, ∀ r : 'A -> 'A -> bool, ∀ k : num, HAS_SIZE UNIV['A] N ∧ (∀ x : 'A, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (r x y) y)) m) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%2` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%2` (path r k x) x)) (N * EXP m k)
  #|thm FINITE_PATHS = |- ∀ r : 'A -> 'A -> bool, ∀ k : num, FINITE UNIV['A] ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%1` (path r k x) x))
  #|thm HAS_SIZE_CYCLES = |- ∀ r : 'A -> 'A -> bool, ∀ k : num, FINITE UNIV['A] ∧ ¬(k = 0) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%1` (cycle r k x) x)) (CARD (GSPEC (λ `GEN%PVAR%2` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%2` (path r k x ∧ x k = x 0) x)))
  #|thm FINITE_CYCLES = |- ∀ r : 'A -> 'A -> bool, ∀ k : num, FINITE UNIV['A] ∧ ¬(k = 0) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%1` (cycle r k x) x))
  #|thm CARD_PATHCYCLES_STEP = |- ∀ N m : num, ∀ r : 'A -> 'A -> bool, ∀ k : num, HAS_SIZE UNIV['A] N ∧ ¬(k = 0) ∧ ¬(m = 0) ∧ (∀ x : 'A, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (r x y) y)) m) ∧ (∀ x y : 'A, r x y ==> r y x) ∧ (∀ x y : 'A, ¬(x = y) ==> (∃! z : 'A, r x z ∧ r z y)) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%2` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%2` (path r (k + 2) x ∧ x (k + 2) = x 0) x)) (m * CARD (GSPEC (λ `GEN%PVAR%3` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%3` (path r k x ∧ x k = x 0) x)) + CARD (GSPEC (λ `GEN%PVAR%4` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%4` (path r k x ∧ ¬(x k = x 0)) x)))
  #|thm shiftable = |- ∀ x y : num -> '?1, shiftable x y <=> (∃ k : num, ∀ i : num, x i = y (i + k))
  #|thm SHIFTABLE_REFL = |- ∀ x : num -> '?1, shiftable x x
  #|thm SHIFTABLE_TRANS = |- ∀ x y z : num -> '?1, shiftable x y ∧ shiftable y z ==> shiftable x z
  #|thm SHIFTABLE_LOCAL = |- ∀ x y : num -> '?1, ∀ p : num, ∀ r : '?1 -> '?1 -> bool, cycle r p x ∧ cycle r p y ∧ ¬(p = 0) ==> (shiftable x y <=> (∃ k : num, k < p ∧ (∀ i : num, x i = y (i + k))))
  #|thm SHIFTABLE_SYM = |- ∀ x y : num -> '?1, ∀ p : num, ∀ r : '?1 -> '?1 -> bool, cycle r p x ∧ cycle r p y ∧ ¬(p = 0) ∧ shiftable x y ==> shiftable y x
  #|thm CYCLES_PRIME_LEMMA = |- ∀ r : 'A -> 'A -> bool, ∀ p : num, ∀ x : '?1, FINITE UNIV['A] ∧ prime p ∧ (∀ x : 'A, ¬r x x) ==> num_divides p (CARD (GSPEC (λ `GEN%PVAR%1` : num -> 'A, ∃ x : num -> 'A, SETSPEC `GEN%PVAR%1` (cycle r p x) x)))
  #|thm FRIENDSHIP = |- ∀ friend : 'Person -> 'Person -> bool, FINITE UNIV['Person] ∧ (∀ x : 'Person, ¬friend x x) ∧ (∀ x y : 'Person, friend x y ==> friend y x) ∧ (∀ x y : 'Person, ¬(x = y) ==> (∃! z : 'Person, friend x z ∧ friend y z)) ==> (∃ u : 'Person, ∀ v : 'Person, ¬(v = u) ==> friend u v)
  #|
  #|state pair_def cycle
  #|state pair_def path
  #|state pair_def shiftable

///|
fn init {
  @theory.register_interface("100/friendship", theory_interface)
}

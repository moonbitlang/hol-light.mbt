// Checked-in human-readable theory interface for 100/derangements.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/derangements`.

///|
pub let theory_interface : String =
  #|theory "100/derangements"
  #|
  #|const domain : (prod('?1, '?2) -> bool) -> '?1 -> bool
  #|const range : (prod('?1, '?2) -> bool) -> '?2 -> bool
  #|const `%` : (prod('?1, '?2) -> bool) -> (prod('?2, '?3) -> bool) -> prod('?1, '?3) -> bool
  #|const id : ('?1 -> bool) -> prod('?1, '?1) -> bool
  #|const converse : (prod('?1, '?2) -> '?3) -> prod('?2, '?1) -> '?3
  #|const swap : prod('?1, '?1) -> prod('?1, '?1) -> bool
  #|const pairsup : (prod('?1, '?2) -> bool) -> prod('?1 -> bool, '?2 -> bool) -> bool
  #|const permutes : (prod('?1, '?1) -> bool) -> ('?1 -> bool) -> bool
  #|const deranges : (prod('?1, '?1) -> bool) -> ('?1 -> bool) -> bool
  #|const derangements : num -> num
  #|const round : real -> real
  #|
  #|def domain['?1, '?2] = (λ _v1 : prod('?1, '?2) -> bool, GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (∃ y : '?2, _v1 (x, y)) x))
  #|def range['?1, '?2] = (λ _v1 : prod('?1, '?2) -> bool, GSPEC (λ `GEN%PVAR%1` : '?2, ∃ y : '?2, SETSPEC `GEN%PVAR%1` (∃ x : '?1, _v1 (x, y)) y))
  #|def `%`['?1, '?2, '?3] = (λ _v1 : prod('?1, '?2) -> bool, λ _v2 : prod('?2, '?3) -> bool, λ _v3 : prod('?1, '?3), ∃ z : '?2, _v1 (FST _v3, z) ∧ _v2 (z, SND _v3))
  #|def id['?1] = (λ _v1 : '?1 -> bool, λ _v2 : prod('?1, '?1), IN (FST _v2) _v1 ∧ FST _v2 = SND _v2)
  #|def converse['?1, '?2, '?3] = (λ _v1 : prod('?1, '?2) -> '?3, λ _v2 : prod('?2, '?1), _v1 (SND _v2, FST _v2))
  #|def swap['?1] = (λ _v1 _v2 : prod('?1, '?1), FST _v2 = FST _v1 ∧ SND _v2 = SND _v1 ∨ FST _v2 = SND _v1 ∧ SND _v2 = FST _v1)
  #|def pairsup['?1, '?2] = (λ _v1 : prod('?1, '?2) -> bool, λ _v2 : prod('?1 -> bool, '?2 -> bool), `%` _v1 (converse _v1) = id (FST _v2) ∧ `%` (converse _v1) _v1 = id (SND _v2))
  #|def permutes['?1] = (λ _v1 : prod('?1, '?1) -> bool, λ _v2 : '?1 -> bool, pairsup _v1 (_v2, _v2))
  #|def deranges['?1] = (λ _v1 : prod('?1, '?1) -> bool, λ _v2 : '?1 -> bool, permutes _v1 _v2 ∧ (∀ x : '?1, ¬_v1 (x, x)))
  #|def derangements = `@` (λ derangements : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), derangements _v1 0 = 1 ∧ derangements _v1 1 = 0 ∧ (∀ n : num, derangements _v1 (n + 2) = (n + 1) * (derangements _v1 n + derangements _v1 (n + 1)))) (100, 101, 114, 97, 110, 103, 101, 109, 101, 110, 116, 115)
  #|def round = (λ _v1 : real, `@` (λ n : real, integer n ∧ real_le (real_sub n (real_div (real_of_num 1) (real_of_num 2))) _v1 ∧ real_lt _v1 (real_add n (real_div (real_of_num 1) (real_of_num 2)))))
  #|
  #|thm PAIR_BETA_THM = [P : '?2 -> '?3 -> '?1, a : '?2, b : '?3] |- GABS (λ _v1 : prod('?2, '?3) -> '?1, ∀ x : '?2, ∀ y : '?3, GEQ (_v1 (x, y)) (P x y)) (a, b) = P a b
  #|thm domain = |- ∀ r : prod('?1, '?2) -> bool, domain r = GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (∃ y : '?2, r (x, y)) x)
  #|thm range = |- ∀ r : prod('?1, '?2) -> bool, range r = GSPEC (λ `GEN%PVAR%1` : '?2, ∃ y : '?2, SETSPEC `GEN%PVAR%1` (∃ x : '?1, r (x, y)) y)
  #|thm compose = |- ∀ r : prod('?1, '?2) -> bool, ∀ x : '?1, ∀ s : prod('?2, '?3) -> bool, ∀ y : '?3, `%` r s (x, y) <=> (∃ z : '?2, r (x, z) ∧ s (z, y))
  #|thm id = |- ∀ s : '?1 -> bool, ∀ x y : '?1, id s (x, y) <=> IN x s ∧ x = y
  #|thm converse = |- ∀ r : prod('?1, '?2) -> '?3, ∀ y : '?1, ∀ x : '?2, converse r (x, y) = r (y, x)
  #|thm swap = |- ∀ x b y a : '?1, swap (a, b) (x, y) <=> x = a ∧ y = b ∨ x = b ∧ y = a
  #|thm pairsup = |- ∀ s : '?1 -> bool, ∀ r : prod('?1, '?2) -> bool, ∀ t : '?2 -> bool, pairsup r (s, t) <=> `%` r (converse r) = id s ∧ `%` (converse r) r = id t
  #|thm permutes = |- ∀ r : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, permutes r s <=> pairsup r (s, s)
  #|thm deranges = |- ∀ s : '?1 -> bool, ∀ r : prod('?1, '?1) -> bool, deranges r s <=> permutes r s ∧ (∀ x : '?1, ¬r (x, x))
  #|thm CONVERSE_COMPOSE = |- ∀ r : prod('?1, '?2) -> bool, ∀ s : prod('?2, '?3) -> bool, converse (`%` r s) = `%` (converse s) (converse r)
  #|thm CONVERSE_CONVERSE = |- ∀ r : prod('?1, '?2) -> '?3, converse (converse r) = r
  #|thm PAIRSUP_EXPLICIT = |- ∀ p : prod('?1, '?2) -> bool, ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, pairsup p (s, t) <=> (∀ x : '?1, ∀ y : '?2, p (x, y) ==> IN x s ∧ IN y t) ∧ (∀ x : '?1, IN x s ==> (∃! y : '?2, IN y t ∧ p (x, y))) ∧ (∀ y : '?2, IN y t ==> (∃! x : '?1, IN x s ∧ p (x, y)))
  #|thm PERMUTES_EXPLICIT = |- ∀ p : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, permutes p s <=> (∀ x y : '?1, p (x, y) ==> IN x s ∧ IN y s) ∧ (∀ x : '?1, IN x s ==> (∃! y : '?1, IN y s ∧ p (x, y))) ∧ (∀ y : '?1, IN y s ==> (∃! x : '?1, IN x s ∧ p (x, y)))
  #|thm PAIRSUP_DOMRAN = |- ∀ p : prod('?1, '?2) -> bool, ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, pairsup p (s, t) ==> domain p = s ∧ range p = t
  #|thm PERMUTES_DOMRAN = |- ∀ p : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, permutes p s ==> domain p = s ∧ range p = s
  #|thm PAIRSUP_FUNCTIONAL = |- ∀ p : prod('?1, '?2) -> bool, ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, pairsup p (s, t) ==> (∀ x : '?1, ∀ y y' : '?2, p (x, y) ∧ p (x, y') ==> y = y')
  #|thm PERMUTES_FUNCTIONAL = |- ∀ p : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, permutes p s ==> (∀ x y y' : '?1, p (x, y) ∧ p (x, y') ==> y = y')
  #|thm PAIRSUP_COFUNCTIONAL = |- ∀ p : prod('?1, '?2) -> bool, ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, pairsup p (s, t) ==> (∀ x x' : '?1, ∀ y : '?2, p (x, y) ∧ p (x', y) ==> x = x')
  #|thm PERMUTES_COFUNCTIONAL = |- ∀ p : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, permutes p s ==> (∀ x x' y : '?1, p (x, y) ∧ p (x', y) ==> x = x')
  #|thm PAIRSUP_ID = |- ∀ s : '?1 -> bool, pairsup (id s) (s, s)
  #|thm PERMUTES_ID = |- ∀ s : '?1 -> bool, permutes (id s) s
  #|thm PAIRSUP_CONVERSE = |- ∀ p : prod('?1, '?2) -> bool, ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, pairsup p (s, t) ==> pairsup (converse p) (t, s)
  #|thm PERMUTES_CONVERSE = |- ∀ p : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, permutes p s ==> permutes (converse p) s
  #|thm PAIRSUP_COMPOSE = |- ∀ p : prod('?1, '?2) -> bool, ∀ p' : prod('?2, '?3) -> bool, ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, ∀ u : '?3 -> bool, pairsup p (s, t) ∧ pairsup p' (t, u) ==> pairsup (`%` p p') (s, u)
  #|thm PERMUTES_COMPOSE = |- ∀ p p' : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, permutes p s ∧ permutes p' s ==> permutes (`%` p p') s
  #|thm PERMUTES_SWAP = [a : '?1, b : '?1] |- permutes (swap (a, b)) (INSERT a (INSERT b EMPTY['?1]))
  #|thm PAIRSUP_EMPTY = [p : prod('?1, '?2) -> bool] |- pairsup p (EMPTY['?1], EMPTY['?2]) <=> p = EMPTY[prod('?1, '?2)]
  #|thm PAIRSUP_INSERT = |- ∀ x : 'A, ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ p : prod('A, 'B) -> bool, pairsup p (INSERT x s, t) <=> COND (IN x s) (pairsup p (s, t)) (∃ y : 'B, ∃ q : prod('A, 'B) -> bool, IN y t ∧ p = INSERT (x, y) q ∧ pairsup q (s, DELETE t y))
  #|thm NUMBER_OF_PAIRINGS = |- ∀ n : num, ∀ s : 'A -> bool, ∀ t : 'B -> bool, HAS_SIZE s n ∧ HAS_SIZE t n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : prod('A, 'B) -> bool, ∃ p : prod('A, 'B) -> bool, SETSPEC `GEN%PVAR%1` (pairsup p (s, t)) p)) (FACT n)
  #|thm NUMBER_OF_PERMUTATIONS = |- ∀ s : '?1 -> bool, ∀ n : num, HAS_SIZE s n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : prod('?1, '?1) -> bool, ∃ p : prod('?1, '?1) -> bool, SETSPEC `GEN%PVAR%1` (permutes p s) p)) (FACT n)
  #|thm derangements = [n : num] |- derangements 0 = 1 ∧ derangements 1 = 0 ∧ derangements (n + 2) = (n + 1) * (derangements n + derangements (n + 1))
  #|thm DERANGEMENT_INDUCT = |- ∀ P : num -> bool, P 0 ∧ P 1 ∧ (∀ n : num, P n ∧ P (n + 1) ==> P (n + 2)) ==> (∀ n : num, P n)
  #|thm DERANGEMENT_ADD2 = |- ∀ p : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, ∀ x y : '?1, deranges p s ∧ ¬IN x s ∧ ¬IN y s ∧ ¬(x = y) ==> deranges (INSERT (x, y) (INSERT (y, x) p)) (INSERT x (INSERT y s))
  #|thm DERANGEMENT_ADD1 = [z : '?1] |- ∀ p : prod('?1, '?1) -> bool, ∀ s : '?1 -> bool, ∀ y x : '?1, deranges p s ∧ ¬IN y s ∧ p (x, z) ==> deranges (INSERT (x, y) (INSERT (y, z) (DELETE p (x, z)))) (INSERT y s)
  #|thm DERANGEMENT_EMPTY = |- ∀ p : prod('?1, '?1) -> bool, deranges p EMPTY['?1] <=> p = EMPTY[prod('?1, '?1)]
  #|thm DERANGEMENT_SING = |- ∀ x : '?1, ∀ p : prod('?1, '?1) -> bool, ¬deranges p (INSERT x EMPTY['?1])
  #|thm NUMBER_OF_DERANGEMENTS = |- ∀ n : num, ∀ s : 'A -> bool, HAS_SIZE s n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ p : prod('A, 'A) -> bool, SETSPEC `GEN%PVAR%1` (deranges p s) p)) (derangements n)
  #|thm SUM_1 = [f : num -> real] |- sum (`..` 0 1) f = real_add (f 0) (f 1)
  #|thm SUM_2 = [f : num -> real] |- sum (`..` 0 2) f = real_add (f 0) (real_add (f 1) (f 2))
  #|thm DERANGEMENTS = |- ∀ n : num, ¬(n = 0) ==> real_of_num (derangements n) = real_mul (real_of_num (FACT n)) (sum (`..` 0 n) (λ k : num, real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (FACT k))))
  #|thm `DERANGEMENTS_EXP#v1` = |- ∀ n : num, ¬(n = 0) ==> LET (λ e : real, LET_END (real_lt (real_abs (real_sub (real_of_num (derangements n)) (real_div (real_of_num (FACT n)) e))) (real_div (real_of_num 1) (real_of_num 2)))) (exp (real_of_num 1))
  #|thm round = |- ∀ x : real, round x = `@` (λ n : real, integer n ∧ real_le (real_sub n (real_div (real_of_num 1) (real_of_num 2))) x ∧ real_lt x (real_add n (real_div (real_of_num 1) (real_of_num 2))))
  #|thm ROUND_WORKS = |- ∀ x : real, integer (round x) ∧ real_le (real_sub (round x) (real_div (real_of_num 1) (real_of_num 2))) x ∧ real_lt x (real_add (round x) (real_div (real_of_num 1) (real_of_num 2)))
  #|thm DERANGEMENTS_EXP = |- ∀ n : num, ¬(n = 0) ==> LET (λ e : real, LET_END (real_of_num (derangements n) = round (real_div (real_of_num (FACT n)) e))) (exp (real_of_num 1))
  #|thm THE_DERANGEMENTS_FORMULA = |- ∀ n : num, ∀ s : '?1 -> bool, HAS_SIZE s n ∧ ¬(n = 0) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : prod('?1, '?1) -> bool, ∃ p : prod('?1, '?1) -> bool, SETSPEC `GEN%PVAR%1` (deranges p s) p)) ∧ LET (λ e : real, LET_END (real_of_num (CARD (GSPEC (λ `GEN%PVAR%2` : prod('?1, '?1) -> bool, ∃ p : prod('?1, '?1) -> bool, SETSPEC `GEN%PVAR%2` (deranges p s) p))) = round (real_div (real_of_num (FACT n)) e))) (exp (real_of_num 1))
  #|
  #|state pair_def domain
  #|state pair_def range
  #|state pair_def compose
  #|state pair_def id
  #|state pair_def converse
  #|state pair_def swap
  #|state pair_def pairsup
  #|state pair_def permutes
  #|state pair_def deranges
  #|state pair_def (|- derangements = `@` (λ derangements : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), derangements _v1 0 = 1 ∧ derangements _v1 1 = 0 ∧ (∀ n : num, derangements _v1 (n + 2) = (n + 1) * (derangements _v1 n + derangements _v1 (n + 1)))) (100, 101, 114, 97, 110, 103, 101, 109, 101, 110, 116, 115))
  #|state pair_def derangements
  #|state pair_def round
  #|state spec ["derangements"] (|- ∃ derangements : num -> num, derangements 0 = 1 ∧ derangements 1 = 0 ∧ (∀ n : num, derangements (n + 2) = (n + 1) * (derangements n + derangements (n + 1)))) => (|- derangements 0 = 1 ∧ derangements 1 = 0 ∧ (∀ n : num, derangements (n + 2) = (n + 1) * (derangements n + derangements (n + 1))))

///|
fn init {
  @theory.register_interface("100/derangements", theory_interface)
}

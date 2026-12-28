// Checked-in human-readable theory interface for 100/euler.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/euler`.

///|
pub let theory_interface : String =
  #|theory "100/euler"
  #|
  #|const index : num -> num
  #|const oddpart : num -> num
  #|const partitions : (num -> num) -> num -> bool
  #|const odd_of_distinct : (num -> num) -> num -> num
  #|const distinct_of_odd : (num -> num) -> num -> num
  #|
  #|def index = `@` (λ index : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ n : num, index _v1 n = COND (n = 0) 0 (COND (ODD n) 0 (SUC (index _v1 (DIV n 2))))) (105, 110, 100, 101, 120)
  #|def oddpart = `@` (λ oddpart : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ n : num, oddpart _v1 n = COND (n = 0) 0 (COND (ODD n) n (oddpart _v1 (DIV n 2)))) (111, 100, 100, 112, 97, 114, 116)
  #|def partitions = (λ _v1 : num -> num, λ _v2 : num, (∀ i : num, ¬(_v1 i = 0) ==> 1 <= i ∧ i <= _v2) ∧ nsum (`..` 1 _v2) (λ i : num, _v1 i * i) = _v2)
  #|def odd_of_distinct = (λ _v1 : num -> num, λ i : num, COND (ODD i) (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (_v1 (EXP 2 j * i) = 1) j)) (λ j : num, EXP 2 j)) 0)
  #|def distinct_of_odd = (λ _v1 : num -> num, λ i : num, COND (IN (index i) (bitset (_v1 (oddpart i)))) 1 0)
  #|
  #|thm NSUM_BOUND_LEMMA = |- ∀ f : num -> num, ∀ a b n : num, nsum (`..` a b) f = n ==> (∀ i : num, a <= i ∧ i <= b ==> f i <= n)
  #|thm CARD_EQ_LEMMA = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ∧ (∀ x : 'A, IN x s ==> IN (f x) t) ∧ (∀ y : 'B, IN y t ==> IN (g y) s) ∧ (∀ x : 'A, IN x s ==> g (f x) = x) ∧ (∀ y : 'B, IN y t ==> f (g y) = y) ==> FINITE s ∧ FINITE t ∧ CARD s = CARD t
  #|thm index = [n : num] |- index n = COND (n = 0) 0 (COND (ODD n) 0 (SUC (index (DIV n 2))))
  #|thm oddpart = [n : num] |- oddpart n = COND (n = 0) 0 (COND (ODD n) n (oddpart (DIV n 2)))
  #|thm INDEX_ODDPART_WORK = |- ∀ n : num, n = EXP 2 (index n) * oddpart n ∧ (ODD (oddpart n) <=> ¬(n = 0))
  #|thm INDEX_ODDPART_DECOMPOSITION = |- ∀ n : num, n = EXP 2 (index n) * oddpart n
  #|thm ODD_ODDPART = |- ∀ n : num, ODD (oddpart n) <=> ¬(n = 0)
  #|thm ODDPART_LE = |- ∀ n : num, oddpart n <= n
  #|thm INDEX_ODDPART_UNIQUE = |- ∀ i m i' m' : num, ODD m ∧ ODD m' ==> (EXP 2 i * m = EXP 2 i' * m' <=> i = i' ∧ m = m')
  #|thm INDEX_ODDPART = |- ∀ i m : num, ODD m ==> index (EXP 2 i * m) = i ∧ oddpart (EXP 2 i * m) = m
  #|thm partitions = |- ∀ p : num -> num, ∀ n : num, partitions p n <=> (∀ i : num, ¬(p i = 0) ==> 1 <= i ∧ i <= n) ∧ nsum (`..` 1 n) (λ i : num, p i * i) = n
  #|thm PARTITIONS_BOUND = |- ∀ p : num -> num, ∀ n : num, partitions p n ==> (∀ i : num, p i <= n)
  #|thm FINITE_PARTITIONS_LEMMA = |- ∀ m n : num, FINITE (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` ((∀ i : num, p i <= n) ∧ (∀ i : num, m <= i ==> p i = 0)) p))
  #|thm FINITE_PARTITIONS = |- ∀ n : num, FINITE (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (partitions p n) p))
  #|thm FINITE_SUBSET_PARTITIONS = |- ∀ P : (num -> num) -> bool, ∀ n : num, FINITE (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (partitions p n ∧ P p) p))
  #|thm odd_of_distinct = |- ∀ p : num -> num, odd_of_distinct p = (λ i : num, COND (ODD i) (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (p (EXP 2 j * i) = 1) j)) (λ j : num, EXP 2 j)) 0)
  #|thm distinct_of_odd = |- ∀ p : num -> num, distinct_of_odd p = (λ i : num, COND (IN (index i) (bitset (p (oddpart i)))) 1 0)
  #|thm ODD_ODD_OF_DISTINCT = |- ∀ p : num -> num, ∀ i : num, ¬(odd_of_distinct p i = 0) ==> ODD i
  #|thm DISTINCT_DISTINCT_OF_ODD = |- ∀ p : num -> num, ∀ i : num, distinct_of_odd p i <= 1
  #|thm SUPPORT_ODD_OF_DISTINCT = [n : num] |- ∀ p : num -> num, (∀ i : num, ¬(p i = 0) ==> i <= n) ==> (∀ i : num, ¬(odd_of_distinct p i = 0) ==> 1 <= i ∧ i <= n)
  #|thm SUPPORT_DISTINCT_OF_ODD = [n : num] |- ∀ p : num -> num, (∀ i : num, p i * i <= n) ∧ (∀ i : num, ¬(p i = 0) ==> ODD i) ==> (∀ i : num, ¬(distinct_of_odd p i = 0) ==> 1 <= i ∧ i <= n)
  #|thm ODD_OF_DISTINCT_OF_ODD = |- ∀ p : num -> num, (∀ i : num, ¬(p i = 0) ==> ODD i) ==> odd_of_distinct (distinct_of_odd p) = p
  #|thm DISTINCT_OF_ODD_OF_DISTINCT = [n : num] |- ∀ p : num -> num, (∀ i : num, ¬(p i = 0) ==> 1 <= i ∧ i <= n) ∧ (∀ i : num, p i <= 1) ==> distinct_of_odd (odd_of_distinct p) = p
  #|thm NSUM_DISTINCT_OF_ODD = [n : num] |- ∀ p : num -> num, (∀ i : num, ¬(p i = 0) ==> 1 <= i ∧ i <= n) ∧ (∀ i : num, p i * i <= n) ∧ (∀ i : num, ¬(p i = 0) ==> ODD i) ==> nsum (`..` 1 n) (λ i : num, distinct_of_odd p i * i) = nsum (`..` 1 n) (λ i : num, p i * i)
  #|thm DISTINCT_OF_ODD = [n : num] |- ∀ p : num -> num, IN p (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (partitions p n ∧ (∀ i : num, ¬(p i = 0) ==> ODD i)) p)) ==> IN (distinct_of_odd p) (GSPEC (λ `GEN%PVAR%2` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%2` (partitions p n ∧ (∀ i : num, p i <= 1)) p))
  #|thm ODD_OF_DISTINCT = [n : num] |- ∀ p : num -> num, IN p (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (partitions p n ∧ (∀ i : num, p i <= 1)) p)) ==> IN (odd_of_distinct p) (GSPEC (λ `GEN%PVAR%2` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%2` (partitions p n ∧ (∀ i : num, ¬(p i = 0) ==> ODD i)) p))
  #|thm EULER_PARTITION_THEOREM = [n : num] |- FINITE (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (partitions p n ∧ (∀ i : num, p i <= 1)) p)) ∧ FINITE (GSPEC (λ `GEN%PVAR%2` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%2` (partitions p n ∧ (∀ i : num, ¬(p i = 0) ==> ODD i)) p)) ∧ CARD (GSPEC (λ `GEN%PVAR%3` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%3` (partitions p n ∧ (∀ i : num, p i <= 1)) p)) = CARD (GSPEC (λ `GEN%PVAR%4` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%4` (partitions p n ∧ (∀ i : num, ¬(p i = 0) ==> ODD i)) p))
  #|
  #|state pair_def (|- index = `@` (λ index : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ n : num, index _v1 n = COND (n = 0) 0 (COND (ODD n) 0 (SUC (index _v1 (DIV n 2))))) (105, 110, 100, 101, 120))
  #|state pair_def index
  #|state pair_def (|- oddpart = `@` (λ oddpart : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ n : num, oddpart _v1 n = COND (n = 0) 0 (COND (ODD n) n (oddpart _v1 (DIV n 2)))) (111, 100, 100, 112, 97, 114, 116))
  #|state pair_def oddpart
  #|state pair_def partitions
  #|state pair_def odd_of_distinct
  #|state pair_def distinct_of_odd
  #|state spec ["index"] (|- ∃ index : num -> num, ∀ n : num, index n = COND (n = 0) 0 (COND (ODD n) 0 (SUC (index (DIV n 2))))) => (|- ∀ n : num, index n = COND (n = 0) 0 (COND (ODD n) 0 (SUC (index (DIV n 2)))))
  #|state spec ["oddpart"] (|- ∃ oddpart : num -> num, ∀ n : num, oddpart n = COND (n = 0) 0 (COND (ODD n) n (oddpart (DIV n 2)))) => (|- ∀ n : num, oddpart n = COND (n = 0) 0 (COND (ODD n) n (oddpart (DIV n 2))))

///|
fn init {
  @theory.register_interface("100/euler", theory_interface)
}

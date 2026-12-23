// Checked-in human-readable theory interface for Library/permutations.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/permutations`.

///|
pub let theory_interface : String =
  #|theory "Library/permutations"
  #|
  #|const permutes : ('?1 -> '?1) -> ('?1 -> bool) -> bool
  #|const inverse : ('?1 -> '?2) -> '?2 -> '?1
  #|const swap : prod('?1, '?1) -> '?1 -> '?1
  #|const three_cycle : 'A -> 'A -> 'A -> 'A -> 'A
  #|const swapseq : num -> ('?1 -> '?1) -> bool
  #|const permutation : ('?1 -> '?1) -> bool
  #|const evenperm : ('?1 -> '?1) -> bool
  #|const sign : ('?1 -> '?1) -> real
  #|
  #|def permutes['?1] = (λ _v1 : '?1 -> '?1, λ _v2 : '?1 -> bool, (∀ x : '?1, ¬IN x _v2 ==> _v1 x = x) ∧ (∀ y : '?1, ∃! x : '?1, _v1 x = y))
  #|def inverse['?1, '?2] = (λ _v1 : '?1 -> '?2, λ y : '?2, `@` (λ x : '?1, _v1 x = y))
  #|def swap['?1] = (λ _v1 : prod('?1, '?1), λ _v2 : '?1, COND (_v2 = FST _v1) (SND _v1) (COND (_v2 = SND _v1) (FST _v1) _v2))
  #|def three_cycle['A] = (λ _v1 _v2 _v3 x : 'A, COND (x = _v1) _v2 (COND (x = _v2) _v3 (COND (x = _v3) _v1 x)))
  #|def swapseq['?1] = (λ a0 : num, λ a1 : '?1 -> '?1, ∀ swapseq' : num -> ('?1 -> '?1) -> bool, (∀ a0 : num, ∀ a1 : '?1 -> '?1, a0 = 0 ∧ a1 = I['?1] ∨ (∃ a b : '?1, ∃ p : '?1 -> '?1, ∃ n : num, a0 = SUC n ∧ a1 = o (swap (a, b)) p ∧ swapseq' n p ∧ ¬(a = b)) ==> swapseq' a0 a1) ==> swapseq' a0 a1)
  #|def permutation['?1] = (λ _v1 : '?1 -> '?1, ∃ n : num, swapseq n _v1)
  #|def evenperm['?1] = (λ _v1 : '?1 -> '?1, EVEN (`@` (λ n : num, swapseq n _v1)))
  #|def sign['?1] = (λ _v1 : '?1 -> '?1, COND (evenperm _v1) (real_of_num 1) (real_neg (real_of_num 1)))
  #|
  #|thm permutes = |- ∀ s : '?1 -> bool, ∀ p : '?1 -> '?1, permutes p s <=> (∀ x : '?1, ¬IN x s ==> p x = x) ∧ (∀ y : '?1, ∃! x : '?1, p x = y)
  #|thm inverse = |- ∀ f : '?1 -> '?2, inverse f = (λ y : '?2, `@` (λ x : '?1, f x = y))
  #|thm SURJECTIVE_INVERSE = |- ∀ f : '?1 -> '?2, (∀ y : '?2, ∃ x : '?1, f x = y) <=> (∀ y : '?2, f (inverse f y) = y)
  #|thm SURJECTIVE_INVERSE_o = |- ∀ f : '?1 -> '?2, (∀ y : '?2, ∃ x : '?1, f x = y) <=> o f (inverse f) = I['?2]
  #|thm INJECTIVE_INVERSE = |- ∀ f : '?1 -> '?2, (∀ x x' : '?1, f x = f x' ==> x = x') <=> (∀ x : '?1, inverse f (f x) = x)
  #|thm INJECTIVE_INVERSE_o = |- ∀ f : '?1 -> '?2, (∀ x x' : '?1, f x = f x' ==> x = x') <=> o (inverse f) f = I['?1]
  #|thm INVERSE_UNIQUE_o = |- ∀ f : '?1 -> '?2, ∀ g : '?2 -> '?1, o f g = I['?2] ∧ o g f = I['?1] ==> inverse f = g
  #|thm INVERSE_I = |- inverse I['?1] = I['?1]
  #|thm INVERSE_UNIQUE_ALT = |- ∀ f g : 'A -> 'A, (∀ x : 'A, f (g x) = x) ∧ (∀ x : 'A, g (f x) = x) ==> inverse f = g
  #|thm swap = |- ∀ j i k : '?1, swap (i, j) k = COND (k = i) j (COND (k = j) i k)
  #|thm SWAP_REFL = |- ∀ a : '?1, swap (a, a) = I['?1]
  #|thm SWAP_SYM = |- ∀ a b : '?1, swap (a, b) = swap (b, a)
  #|thm SWAP_IDEMPOTENT = |- ∀ a b : '?1, o (swap (a, b)) (swap (a, b)) = I['?1]
  #|thm INVERSE_SWAP = |- ∀ a b : '?1, inverse (swap (a, b)) = swap (a, b)
  #|thm SWAP_GALOIS = |- ∀ a b x y : '?1, x = swap (a, b) y <=> y = swap (a, b) x
  #|thm SWAP_LEFT = |- ∀ a b : 'A, swap (a, b) a = b
  #|thm SWAP_RIGHT = |- ∀ a b : 'A, swap (a, b) b = a
  #|thm SWAP_OTHER = |- ∀ a b x : 'A, ¬(x = a) ∧ ¬(x = b) ==> swap (a, b) x = x
  #|thm SWAP_TRIPLE = |- ∀ a b c : 'A, ¬(a = b) ∧ ¬(b = c) ∧ ¬(a = c) ==> o (swap (a, b)) (o (swap (b, c)) (swap (a, b))) = swap (a, c)
  #|thm SWAP_TRIPLE_ALT = |- ∀ a x y : 'A, ¬(a = x) ∧ ¬(a = y) ∧ ¬(x = y) ==> o (swap (a, x)) (o (swap (a, y)) (swap (a, x))) = swap (x, y)
  #|thm INVOLUTION_SIZE_2_IS_SWAP = |- ∀ s : 'A -> bool, ∀ p : 'A -> 'A, (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ x : 'A, IN x s ==> p (p x) = x) ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(p x = x)) x)) 2 ==> (∃ a b : 'A, IN a s ∧ IN b s ∧ ¬(a = b) ∧ (∀ x : 'A, IN x s ==> p x = swap (a, b) x))
  #|thm INVOLUTION_MOVES_2_IS_SWAP = |- ∀ s : 'A -> bool, ∀ p : 'A -> 'A, FINITE s ∧ (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ x : 'A, IN x s ==> p (p x) = x) ∧ CARD (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(p x = x)) x)) = 2 ==> (∃ a b : 'A, IN a s ∧ IN b s ∧ ¬(a = b) ∧ (∀ x : 'A, IN x s ==> p x = swap (a, b) x))
  #|thm PERMUTES_IN_IMAGE = |- ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, ∀ x : '?1, permutes p s ==> (IN (p x) s <=> IN x s)
  #|thm PERMUTES_IMAGE = |- ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> IMAGE p s = s
  #|thm PERMUTES_INJECTIVE = |- ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> (∀ x y : '?1, p x = p y <=> x = y)
  #|thm PERMUTES_SURJECTIVE = |- ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> (∀ y : '?1, ∃ x : '?1, p x = y)
  #|thm PERMUTES_INVERSES_o = |- ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> o p (inverse p) = I['?1] ∧ o (inverse p) p = I['?1]
  #|thm PERMUTES_INVERSES = |- ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> (∀ x : '?1, p (inverse p x) = x) ∧ (∀ x : '?1, inverse p (p x) = x)
  #|thm PERMUTES_SUBSET = |- ∀ p : '?1 -> '?1, ∀ s t : '?1 -> bool, permutes p s ∧ SUBSET s t ==> permutes p t
  #|thm PERMUTES_EMPTY = |- ∀ p : '?1 -> '?1, permutes p EMPTY['?1] <=> p = I['?1]
  #|thm PERMUTES_SING = |- ∀ p : '?1 -> '?1, ∀ a : '?1, permutes p (INSERT a EMPTY['?1]) <=> p = I['?1]
  #|thm PERMUTES_UNIV = |- ∀ p : 'A -> 'A, permutes p UNIV['A] <=> (∀ y : 'A, ∃! x : 'A, p x = y)
  #|thm PERMUTES_INVERSE_EQ = |- ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> (∀ x y : '?1, inverse p y = x <=> p x = y)
  #|thm PERMUTES_SWAP = |- ∀ a b : '?1, ∀ s : '?1 -> bool, IN a s ∧ IN b s ==> permutes (swap (a, b)) s
  #|thm PERMUTES_SUPERSET = |- ∀ p : '?1 -> '?1, ∀ s t : '?1 -> bool, permutes p s ∧ (∀ x : '?1, IN x (DIFF s t) ==> p x = x) ==> permutes p t
  #|thm PERMUTES_BIJECTIONS = [s : '?1 -> bool] |- ∀ p q : '?1 -> '?1, (∀ x : '?1, IN x s ==> IN (p x) s) ∧ (∀ x : '?1, ¬IN x s ==> p x = x) ∧ (∀ x : '?1, IN x s ==> IN (q x) s) ∧ (∀ x : '?1, ¬IN x s ==> q x = x) ∧ (∀ x : '?1, p (q x) = x) ∧ (∀ x : '?1, q (p x) = x) ==> permutes p s
  #|thm PERMUTES_INVERSE_FUNCTION = |- ∀ s : 'A -> bool, ∀ p : 'A -> 'A, permutes p s <=> (∃ q : 'A -> 'A, (∀ x : 'A, ¬IN x s ==> p x = x) ∧ (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ x : 'A, IN x s ==> p (q x) = x ∧ q (p x) = x))
  #|thm PERMUTES_ALT = |- ∀ p : 'A -> 'A, ∀ s : 'A -> bool, permutes p s <=> (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ x : 'A, ¬IN x s ==> p x = x) ∧ (∀ y : 'A, IN y s ==> (∃! x : 'A, IN x s ∧ p x = y))
  #|thm PERMUTES_RESTRICT_SET = |- ∀ Q : 'A -> bool, ∀ p : 'A -> 'A, ∀ s : 'A -> bool, permutes p s ∧ (∀ x : 'A, IN x s ==> (Q (p x) <=> Q x)) ==> permutes (λ i : 'A, COND (Q i) (p i) i) (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ Q x) x))
  #|thm PERMUTES_RESTRICT = |- ∀ Q : 'A -> bool, ∀ p : 'A -> 'A, ∀ s : 'A -> bool, permutes p s ∧ (∀ x : 'A, IN x s ==> (Q (p x) <=> Q x)) ==> permutes (λ i : 'A, COND (Q i) (p i) i) s
  #|thm PERMUTES_CARTESIAN_PRODUCT = |- ∀ p : 'A -> 'A, ∀ q : 'B -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, permutes p s ∧ permutes q t ==> permutes (GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ i : 'A, ∀ j : 'B, GEQ (f (i, j)) (COND (IN i s ∧ IN j t) (p i, q j) (i, j)))) (CROSS s t)
  #|thm PERMUTES_TRANSFER_BIJECTIONS = |- ∀ f : 'A -> 'B, ∀ f' : 'B -> 'A, ∀ p : 'B -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, (∀ x : 'A, f' (f x) = x) ∧ (∀ y : 'B, f (f' y) = y) ∧ (∀ x : 'A, IN x s ==> IN (f x) t) ∧ (∀ y : 'B, IN y t ==> IN (f' y) s) ==> (permutes (o f' (o p f)) s <=> permutes p t)
  #|thm PERMUTES_TRANSFER = |- ∀ f : 'A -> 'B, ∀ p : 'A -> 'A, ∀ q : 'B -> 'B, ∀ s : 'A -> bool, permutes p s ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ (∀ x : 'A, IN x s ==> q (f x) = f (p x)) ∧ (∀ y : 'B, ¬IN y (IMAGE f s) ==> q y = y) ==> permutes q (IMAGE f s)
  #|thm SWAP_CONJUGATE = |- ∀ p : 'A -> 'A, ∀ s : 'A -> bool, ∀ a b : 'A, permutes p s ==> o p (o (swap (a, b)) (inverse p)) = swap (p a, p b)
  #|thm PERMUTES_ID = |- ∀ s : 'A -> bool, permutes (λ x : 'A, x) s
  #|thm PERMUTES_I = |- ∀ s : '?1 -> bool, permutes I['?1] s
  #|thm PERMUTES_COMPOSE = |- ∀ p q : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ∧ permutes q s ==> permutes (o q p) s
  #|thm PERMUTES_INVERSE = |- ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> permutes (inverse p) s
  #|thm PERMUTES_INVERSE_INVERSE = [s : '?1 -> bool] |- ∀ p : '?1 -> '?1, permutes p s ==> inverse (inverse p) = p
  #|thm PERMUTES_INSERT_LEMMA = |- ∀ p : 'A -> 'A, ∀ a : 'A, ∀ s : 'A -> bool, permutes p (INSERT a s) ==> permutes (o (swap (a, p a)) p) s
  #|thm PERMUTES_INSERT = [a : 'A, s : 'A -> bool] |- GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p (INSERT a s)) p) = IMAGE (GABS (λ f : prod('A, 'A -> 'A) -> 'A -> 'A, ∀ b : 'A, ∀ p : 'A -> 'A, GEQ (f (b, p)) (o (swap (a, b)) p))) (GSPEC (λ `GEN%PVAR%2` : prod('A, 'A -> 'A), ∃ b : 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%2` (IN b (INSERT a s) ∧ IN p (GSPEC (λ `GEN%PVAR%3` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%3` (permutes p s) p))) (b, p)))
  #|thm HAS_SIZE_PERMUTATIONS = |- ∀ s : 'A -> bool, ∀ n : num, HAS_SIZE s n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p s) p)) (FACT n)
  #|thm FINITE_PERMUTATIONS = |- ∀ s : '?1 -> bool, FINITE s ==> FINITE (GSPEC (λ `GEN%PVAR%1` : '?1 -> '?1, ∃ p : '?1 -> '?1, SETSPEC `GEN%PVAR%1` (permutes p s) p))
  #|thm CARD_PERMUTATIONS = |- ∀ s : '?1 -> bool, FINITE s ==> CARD (GSPEC (λ `GEN%PVAR%1` : '?1 -> '?1, ∃ p : '?1 -> '?1, SETSPEC `GEN%PVAR%1` (permutes p s) p)) = FACT (CARD s)
  #|thm PERMUTES_FINITE_INJECTIVE = |- ∀ s : 'A -> bool, ∀ p : 'A -> 'A, FINITE s ==> (permutes p s <=> (∀ x : 'A, ¬IN x s ==> p x = x) ∧ (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ p x = p y ==> x = y))
  #|thm PERMUTES_FINITE_SURJECTIVE = |- ∀ s : 'A -> bool, ∀ p : 'A -> 'A, FINITE s ==> (permutes p s <=> (∀ x : 'A, ¬IN x s ==> p x = x) ∧ (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ y : 'A, IN y s ==> (∃ x : 'A, IN x s ∧ p x = y)))
  #|thm RESTRICT_PERMUTES_SUBSET = |- ∀ s t : 'A -> bool, ∀ f : 'A -> 'A, FINITE t ∧ SUBSET t s ∧ permutes f s ∧ IMAGE f t = t ==> permutes (λ x : 'A, COND (IN x t) (f x) x) t
  #|thm RESTRICT_I = |- ∀ t : 'A -> bool, (λ x : 'A, COND (IN x t) (I x) x) = I['A]
  #|thm RESTRICT_COMPOSE = |- ∀ s t : 'A -> bool, ∀ f g : 'A -> 'A, SUBSET t s ∧ permutes f s ∧ permutes g s ∧ IMAGE f t = t ∧ IMAGE g t = t ==> (λ x : 'A, COND (IN x t) (o f g x) x) = o (λ x : 'A, COND (IN x t) (f x) x) (λ x : 'A, COND (IN x t) (g x) x)
  #|thm RESTRICT_INVERSE = |- ∀ s t : 'A -> bool, ∀ f : 'A -> 'A, FINITE t ∧ SUBSET t s ∧ permutes f s ∧ IMAGE f t = t ==> (λ x : 'A, COND (IN x t) (inverse f x) x) = inverse (λ x : 'A, COND (IN x t) (f x) x)
  #|thm RESTRICT_SWAP = |- ∀ s : 'A -> bool, ∀ a b : 'A, IN a s ∧ IN b s ==> (λ x : 'A, COND (IN x s) (swap (a, b) x) x) = swap (a, b)
  #|thm ITERATE_PERMUTE = |- ∀ op : '?1 -> '?1 -> '?1, monoidal op ==> (∀ f : '?2 -> '?1, ∀ p : '?2 -> '?2, ∀ s : '?2 -> bool, permutes p s ==> iterate op s f = iterate op s (o f p))
  #|thm NSUM_PERMUTE = |- ∀ f : '?1 -> num, ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> nsum s f = nsum s (o f p)
  #|thm NSUM_PERMUTE_NUMSEG = |- ∀ f p : num -> num, ∀ m n : num, permutes p (`..` m n) ==> nsum (`..` m n) f = nsum (`..` m n) (o f p)
  #|thm SUM_PERMUTE = |- ∀ f : '?1 -> real, ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, permutes p s ==> sum s f = sum s (o f p)
  #|thm SUM_PERMUTE_NUMSEG = |- ∀ f : num -> real, ∀ p : num -> num, ∀ m n : num, permutes p (`..` m n) ==> sum (`..` m n) f = sum (`..` m n) (o f p)
  #|thm SWAP_COMMON = |- ∀ a b c : 'A, ¬(a = c) ∧ ¬(b = c) ==> o (swap (a, b)) (swap (a, c)) = o (swap (b, c)) (swap (a, b))
  #|thm SWAP_COMMON' = |- ∀ a b c : 'A, ¬(a = b) ∧ ¬(a = c) ==> o (swap (a, c)) (swap (b, c)) = o (swap (b, c)) (swap (a, b))
  #|thm SWAP_INDEPENDENT = |- ∀ a b c d : 'A, ¬(a = c) ∧ ¬(a = d) ∧ ¬(b = c) ∧ ¬(b = d) ==> o (swap (a, b)) (swap (c, d)) = o (swap (c, d)) (swap (a, b))
  #|thm three_cycle = |- ∀ b c a : 'A, three_cycle a b c = (λ x : 'A, COND (x = a) b (COND (x = b) c (COND (x = c) a x)))
  #|thm PERMUTES_THREE_CYCLE = |- ∀ s : 'A -> bool, ∀ a b c : 'A, IN a s ∧ IN b s ∧ IN c s ∧ ¬(a = b) ∧ ¬(b = c) ∧ ¬(a = c) ==> permutes (three_cycle a b c) s
  #|thm THREE_CYCLE_COMPOSE_REVERSE = |- ∀ a b c : 'A, ¬(a = b) ∧ ¬(b = c) ∧ ¬(a = c) ==> o (three_cycle a b c) (three_cycle a c b) = I['A] ∧ o (three_cycle a c b) (three_cycle a b c) = I['A]
  #|thm THREE_CYCLE_INVERSE = |- ∀ a b c : 'A, ¬(a = b) ∧ ¬(b = c) ∧ ¬(a = c) ==> inverse (three_cycle a b c) = three_cycle a c b
  #|thm THREE_CYCLE_AS_COMMUTATOR = |- ∀ a b c d e : 'A, ¬(a = b) ∧ ¬(a = c) ∧ ¬(a = d) ∧ ¬(a = e) ∧ ¬(b = c) ∧ ¬(b = d) ∧ ¬(b = e) ∧ ¬(c = d) ∧ ¬(c = e) ∧ ¬(d = e) ==> three_cycle a b c = o (three_cycle d c a) (o (three_cycle c b e) (o (three_cycle d a c) (three_cycle c e b)))
  #|thm THREE_CYCLE_COMMUTATOR = |- ∀ a b c d e : 'A, ¬(a = b) ∧ ¬(a = c) ∧ ¬(a = d) ∧ ¬(a = e) ∧ ¬(b = c) ∧ ¬(b = d) ∧ ¬(b = e) ∧ ¬(c = d) ∧ ¬(c = e) ∧ ¬(d = e) ==> three_cycle a b c = o (inverse (three_cycle d a c)) (o (inverse (three_cycle c e b)) (o (three_cycle d a c) (three_cycle c e b)))
  #|thm THREE_CYCLE_NOT_I = |- ∀ a b c : 'A, ¬(a = b) ∧ ¬(b = c) ∧ ¬(a = c) ==> ¬(three_cycle a b c = I['A])
  #|thm swapseq_RULES = |- swapseq 0 I['?1] ∧ (∀ a b : '?1, ∀ p : '?1 -> '?1, ∀ n : num, swapseq n p ∧ ¬(a = b) ==> swapseq (SUC n) (o (swap (a, b)) p))
  #|thm swapseq_INDUCT = |- ∀ swapseq' : num -> ('?1 -> '?1) -> bool, swapseq' 0 I['?1] ∧ (∀ a b : '?1, ∀ p : '?1 -> '?1, ∀ n : num, swapseq' n p ∧ ¬(a = b) ==> swapseq' (SUC n) (o (swap (a, b)) p)) ==> (∀ a0 : num, ∀ a1 : '?1 -> '?1, swapseq a0 a1 ==> swapseq' a0 a1)
  #|thm swapseq_CASES = |- ∀ a0 : num, ∀ a1 : '?1 -> '?1, swapseq a0 a1 <=> a0 = 0 ∧ a1 = I['?1] ∨ (∃ a b : '?1, ∃ p : '?1 -> '?1, ∃ n : num, a0 = SUC n ∧ a1 = o (swap (a, b)) p ∧ swapseq n p ∧ ¬(a = b))
  #|thm permutation = |- ∀ p : '?1 -> '?1, permutation p <=> (∃ n : num, swapseq n p)
  #|thm SWAPSEQ_I = |- swapseq 0 I['?1]
  #|thm PERMUTATION_I = |- permutation I['?1]
  #|thm SWAPSEQ_SWAP = |- ∀ a b : '?1, swapseq (COND (a = b) 0 1) (swap (a, b))
  #|thm PERMUTATION_SWAP = |- ∀ a b : '?1, permutation (swap (a, b))
  #|thm SWAPSEQ_COMPOSE = |- ∀ n : num, ∀ p : '?1 -> '?1, ∀ m : num, ∀ q : '?1 -> '?1, swapseq n p ∧ swapseq m q ==> swapseq (n + m) (o p q)
  #|thm PERMUTATION_COMPOSE = |- ∀ p q : '?1 -> '?1, permutation p ∧ permutation q ==> permutation (o p q)
  #|thm SWAPSEQ_ENDSWAP = |- ∀ n : num, ∀ p : 'A -> 'A, ∀ a b : 'A, swapseq n p ∧ ¬(a = b) ==> swapseq (SUC n) (o p (swap (a, b)))
  #|thm SWAPSEQ_INVERSE_EXISTS = |- ∀ n : num, ∀ p : 'A -> 'A, swapseq n p ==> (∃ q : 'A -> 'A, swapseq n q ∧ o p q = I['A] ∧ o q p = I['A])
  #|thm SWAPSEQ_INVERSE = |- ∀ n : num, ∀ p : '?1 -> '?1, swapseq n p ==> swapseq n (inverse p)
  #|thm PERMUTATION_INVERSE = |- ∀ p : '?1 -> '?1, permutation p ==> permutation (inverse p)
  #|thm SYMMETRY_LEMMA = [P : 'A -> 'A -> 'A -> 'A -> bool] |- (∀ a b c d : 'A, P a b c d ==> P a b d c) ∧ (∀ a b c d : 'A, ¬(a = b) ∧ ¬(c = d) ∧ (a = c ∧ b = d ∨ a = c ∧ ¬(b = d) ∨ ¬(a = c) ∧ b = d ∨ ¬(a = c) ∧ ¬(a = d) ∧ ¬(b = c) ∧ ¬(b = d)) ==> P a b c d) ==> (∀ a b c d : 'A, ¬(a = b) ∧ ¬(c = d) ==> P a b c d)
  #|thm SWAP_GENERAL = |- ∀ a b c d : 'A, ¬(a = b) ∧ ¬(c = d) ==> o (swap (a, b)) (swap (c, d)) = I['A] ∨ (∃ x y z : 'A, ¬(x = a) ∧ ¬(y = a) ∧ ¬(z = a) ∧ ¬(x = y) ∧ o (swap (a, b)) (swap (c, d)) = o (swap (x, y)) (swap (a, z)))
  #|thm FIXING_SWAPSEQ_DECREASE = |- ∀ n : num, ∀ p : 'A -> 'A, ∀ a b : 'A, swapseq n p ∧ ¬(a = b) ∧ o (swap (a, b)) p a = a ==> ¬(n = 0) ∧ swapseq (n - 1) (o (swap (a, b)) p)
  #|thm SWAPSEQ_IDENTITY_EVEN = |- ∀ n : num, swapseq n I['A] ==> EVEN n
  #|thm evenperm = |- ∀ p : '?1 -> '?1, evenperm p <=> EVEN (`@` (λ n : num, swapseq n p))
  #|thm SWAPSEQ_EVEN_EVEN = |- ∀ m n : num, ∀ p : 'A -> 'A, swapseq m p ∧ swapseq n p ==> (EVEN m <=> EVEN n)
  #|thm EVENPERM_UNIQUE = |- ∀ n : num, ∀ p : '?1 -> '?1, ∀ b : bool, swapseq n p ∧ (EVEN n <=> b) ==> (evenperm p <=> b)
  #|thm EVENPERM_I = |- evenperm I['?1] <=> T
  #|thm EVENPERM_ID = |- evenperm (λ x : 'A, x)
  #|thm EVENPERM_SWAP = |- ∀ a b : 'A, evenperm (swap (a, b)) <=> a = b
  #|thm EVENPERM_COMPOSE = |- ∀ p q : '?1 -> '?1, permutation p ∧ permutation q ==> (evenperm (o p q) <=> evenperm p <=> evenperm q)
  #|thm EVENPERM_INVERSE = |- ∀ p : '?1 -> '?1, permutation p ==> (evenperm (inverse p) <=> evenperm p)
  #|thm PERMUTATION_BIJECTIVE = |- ∀ p : '?1 -> '?1, permutation p ==> (∀ y : '?1, ∃! x : '?1, p x = y)
  #|thm PERMUTATION_FINITE_SUPPORT = |- ∀ p : 'A -> 'A, permutation p ==> FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (¬(p x = x)) x))
  #|thm PERMUTATION_LEMMA = |- ∀ s : 'A -> bool, ∀ p : 'A -> 'A, FINITE s ∧ (∀ y : 'A, ∃! x : 'A, p x = y) ∧ (∀ x : 'A, ¬IN x s ==> p x = x) ==> permutation p
  #|thm PERMUTATION = |- ∀ p : 'A -> 'A, permutation p <=> (∀ y : 'A, ∃! x : 'A, p x = y) ∧ FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (¬(p x = x)) x))
  #|thm PERMUTATION_INVERSE_WORKS = |- ∀ p : '?1 -> '?1, permutation p ==> o (inverse p) p = I['?1] ∧ o p (inverse p) = I['?1]
  #|thm PERMUTATION_INVERSE_COMPOSE = |- ∀ p q : '?1 -> '?1, permutation p ∧ permutation q ==> inverse (o p q) = o (inverse q) (inverse p)
  #|thm PERMUTATION_COMPOSE_EQ = |- (∀ p q : 'A -> 'A, permutation p ==> (permutation (o p q) <=> permutation q)) ∧ (∀ p q : 'A -> 'A, permutation q ==> (permutation (o p q) <=> permutation p))
  #|thm PERMUTATION_COMPOSE_SWAP = |- (∀ p : 'A -> 'A, ∀ a b : 'A, permutation (o (swap (a, b)) p) <=> permutation p) ∧ (∀ p : 'A -> 'A, ∀ a b : 'A, permutation (o p (swap (a, b))) <=> permutation p)
  #|thm PERMUTATION_PERMUTES = |- ∀ p : 'A -> 'A, permutation p <=> (∃ s : 'A -> bool, FINITE s ∧ permutes p s)
  #|thm PERMUTATION_RESTRICT = |- ∀ Q : 'A -> bool, ∀ p : 'A -> 'A, permutation p ∧ (∀ x : 'A, Q (p x) <=> Q x) ==> permutation (λ i : 'A, COND (Q i) (p i) i)
  #|thm PERMUTES_INDUCT = |- ∀ P : ('A -> 'A) -> bool, ∀ s : 'A -> bool, FINITE s ∧ P I['A] ∧ (∀ a b : 'A, ∀ p : 'A -> 'A, IN a s ∧ IN b s ∧ P p ∧ permutation p ==> P (o (swap (a, b)) p)) ==> (∀ p : 'A -> 'A, permutes p s ==> P p)
  #|thm PERMUTES_INDUCT_STRONG = |- ∀ P : ('A -> 'A) -> bool, ∀ s : 'A -> bool, FINITE s ∧ P I['A] ∧ (∀ a b : 'A, ∀ p : 'A -> 'A, IN a s ∧ IN b s ∧ ¬(a = b) ∧ P p ∧ permutes p s ==> P (o (swap (a, b)) p)) ==> (∀ p : 'A -> 'A, permutes p s ==> P p)
  #|thm sign = |- ∀ p : '?1 -> '?1, sign p = COND (evenperm p) (real_of_num 1) (real_neg (real_of_num 1))
  #|thm SIGN_NZ = |- ∀ p : '?1 -> '?1, ¬(sign p = real_of_num 0)
  #|thm SIGN_I = |- sign I['?1] = real_of_num 1
  #|thm SIGN_ID = |- sign (λ x : 'A, x) = real_of_num 1
  #|thm SIGN_INVERSE = |- ∀ p : '?1 -> '?1, permutation p ==> sign (inverse p) = sign p
  #|thm SIGN_COMPOSE = |- ∀ p q : '?1 -> '?1, permutation p ∧ permutation q ==> sign (o p q) = real_mul (sign p) (sign q)
  #|thm SIGN_SWAP = |- ∀ a b : '?1, sign (swap (a, b)) = COND (a = b) (real_of_num 1) (real_neg (real_of_num 1))
  #|thm SIGN_IDEMPOTENT = |- ∀ p : '?1 -> '?1, real_mul (sign p) (sign p) = real_of_num 1
  #|thm REAL_ABS_SIGN = |- ∀ p : '?1 -> '?1, real_abs (sign p) = real_of_num 1
  #|thm REAL_SGN_SIGN = |- ∀ p : 'A -> 'A, real_sgn (sign p) = sign p
  #|thm EVENPERM_TRANSFER = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ p : 'A -> 'A, ∀ q : 'B -> 'B, FINITE s ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ permutes p s ∧ (∀ x : 'A, IN x s ==> q (f x) = f (p x)) ∧ (∀ y : 'B, ¬IN y (IMAGE f s) ==> q y = y) ==> (evenperm q <=> evenperm p)
  #|thm SIGN_TRANSFER = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ p : 'A -> 'A, ∀ q : 'B -> 'B, FINITE s ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ permutes p s ∧ (∀ x : 'A, IN x s ==> q (f x) = f (p x)) ∧ (∀ y : 'B, ¬IN y (IMAGE f s) ==> q y = y) ==> sign q = sign p
  #|thm SIGN_CARTESIAN_PRODUCT = |- ∀ p : 'A -> 'A, ∀ q : 'B -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ∧ permutes p s ∧ permutes q t ==> sign (GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ i : 'A, ∀ j : 'B, GEQ (f (i, j)) (COND (IN i s ∧ IN j t) (p i, q j) (i, j)))) = real_mul (real_pow (sign p) (CARD t)) (real_pow (sign q) (CARD s))
  #|thm PERMUTES_NUMSET_LE = |- ∀ p : num -> num, ∀ s : num -> bool, permutes p s ∧ (∀ i : num, IN i s ==> p i <= i) ==> p = I[num]
  #|thm PERMUTES_NUMSET_GE = |- ∀ p : num -> num, ∀ s : num -> bool, permutes p s ∧ (∀ i : num, IN i s ==> i <= p i) ==> p = I[num]
  #|thm IMAGE_INVERSE_PERMUTATIONS = |- ∀ s : 'A -> bool, GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p s) (inverse p)) = GSPEC (λ `GEN%PVAR%2` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%2` (permutes p s) p)
  #|thm IMAGE_COMPOSE_PERMUTATIONS_L = |- ∀ s : 'A -> bool, ∀ q : 'A -> 'A, permutes q s ==> GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p s) (o q p)) = GSPEC (λ `GEN%PVAR%2` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%2` (permutes p s) p)
  #|thm IMAGE_COMPOSE_PERMUTATIONS_R = |- ∀ s : 'A -> bool, ∀ q : 'A -> 'A, permutes q s ==> GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p s) (o p q)) = GSPEC (λ `GEN%PVAR%2` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%2` (permutes p s) p)
  #|thm PERMUTES_IN_NUMSEG = |- ∀ p : num -> num, ∀ n i : num, permutes p (`..` 1 n) ∧ IN i (`..` 1 n) ==> 1 <= p i ∧ p i <= n
  #|thm SUM_PERMUTATIONS_INVERSE = |- ∀ f : (num -> num) -> real, ∀ m n : num, sum (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (permutes p (`..` m n)) p)) f = sum (GSPEC (λ `GEN%PVAR%2` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%2` (permutes p (`..` m n)) p)) (λ p : num -> num, f (inverse p))
  #|thm SUM_PERMUTATIONS_COMPOSE_L = |- ∀ f : (num -> num) -> real, ∀ m n : num, ∀ q : num -> num, permutes q (`..` m n) ==> sum (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (permutes p (`..` m n)) p)) f = sum (GSPEC (λ `GEN%PVAR%2` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%2` (permutes p (`..` m n)) p)) (λ p : num -> num, f (o q p))
  #|thm SUM_PERMUTATIONS_COMPOSE_R = |- ∀ f : (num -> num) -> real, ∀ m n : num, ∀ q : num -> num, permutes q (`..` m n) ==> sum (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (permutes p (`..` m n)) p)) f = sum (GSPEC (λ `GEN%PVAR%2` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%2` (permutes p (`..` m n)) p)) (λ p : num -> num, f (o p q))
  #|thm CARD_EVEN_PERMUTATIONS = |- ∀ s : 'A -> bool, FINITE s ∧ 2 <= CARD s ==> 2 * CARD (GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p s ∧ evenperm p) p)) = FACT (CARD s)
  #|thm PERMUTES_INVOLUTION = |- ∀ p : 'A -> 'A, ∀ s : 'A -> bool, (∀ x : 'A, p (p x) = x) ∧ (∀ x : 'A, ¬IN x s ==> p x = x) ==> permutes p s
  #|thm SIGN_INVOLUTION = |- ∀ p : 'A -> 'A, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, p (p x) = x) ∧ (∀ x : 'A, ¬IN x s ==> p x = x) ==> sign p = real_pow (real_neg (real_of_num 1)) (DIV (CARD (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (¬(p x = x)) x))) 2)
  #|thm PERMUTES_CYCLIC = |- ∀ n : num, permutes (λ i : num, COND (i < n) (MOD (i + 1) n) i) (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < n) i))
  #|thm PERMUTES_CYCLIC_N = |- ∀ n k : num, permutes (λ i : num, COND (i < n) (MOD (i + k) n) i) (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < n) i))
  #|thm PERMUTATION_CYCLIC = |- ∀ n : num, permutation (λ i : num, COND (i < n) (MOD (i + 1) n) i)
  #|thm PERMUTATION_CYCLIC_N = |- ∀ n k : num, permutation (λ i : num, COND (i < n) (MOD (i + k) n) i)
  #|thm EVENPERM_CYCLIC = |- ∀ n : num, evenperm (λ i : num, COND (i < n) (MOD (i + 1) n) i) <=> n = 0 ∨ ODD n
  #|thm EVENPERM_CYCLIC_N = |- ∀ n k : num, evenperm (λ i : num, COND (i < n) (MOD (i + k) n) i) <=> n = 0 ∨ ODD n ∨ EVEN k
  #|thm SIGN_CYCLIC = |- ∀ n : num, sign (λ i : num, COND (i < n) (MOD (i + 1) n) i) = real_pow (real_neg (real_of_num 1)) (n - 1)
  #|thm SIGN_CYCLIC_N = |- ∀ n k : num, sign (λ i : num, COND (i < n) (MOD (i + k) n) i) = real_pow (real_neg (real_of_num 1)) (k * (n - 1))
  #|thm SUM_OVER_PERMUTATIONS_INSERT = |- ∀ f : ('A -> 'A) -> real, ∀ a : 'A, ∀ s : 'A -> bool, FINITE s ∧ ¬IN a s ==> sum (GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p (INSERT a s)) p)) f = sum (INSERT a s) (λ b : 'A, sum (GSPEC (λ `GEN%PVAR%2` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%2` (permutes p s) p)) (λ q : 'A -> 'A, f (o (swap (a, b)) q)))
  #|thm SUM_OVER_PERMUTATIONS_NUMSEG = |- ∀ f : (num -> num) -> real, ∀ m n : num, m <= n ==> sum (GSPEC (λ `GEN%PVAR%1` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%1` (permutes p (`..` m n)) p)) f = sum (`..` m n) (λ i : num, sum (GSPEC (λ `GEN%PVAR%2` : num -> num, ∃ p : num -> num, SETSPEC `GEN%PVAR%2` (permutes p (`..` (m + 1) n)) p)) (λ q : num -> num, f (o (swap (m, i)) q)))
  #|
  #|state pair_def permutes
  #|state pair_def inverse
  #|state pair_def swap
  #|state pair_def three_cycle
  #|state pair_def permutation
  #|state pair_def evenperm
  #|state pair_def sign
  #|state ind_def swapseq_RULES swapseq_INDUCT swapseq_CASES

///|
fn init {
  @theory.register_interface("Library/permutations", theory_interface)
}

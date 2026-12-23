// Checked-in human-readable theory interface for Library/frag.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/frag`.

///|
pub let theory_interface : String =
  #|theory "Library/frag"
  #|
  #|type frag/1
  #|
  #|const mk_frag : ('A -> int) -> frag('A)
  #|const dest_frag : frag('A) -> 'A -> int
  #|const frag_support : frag('A) -> 'A -> bool
  #|const frag_0 : frag('A)
  #|const frag_of : 'A -> frag('A)
  #|const frag_neg : frag('A) -> frag('A)
  #|const frag_cmul : int -> frag('A) -> frag('A)
  #|const frag_add : frag('A) -> frag('A) -> frag('A)
  #|const frag_sub : frag('A) -> frag('A) -> frag('A)
  #|const frag_extend : ('A -> frag('B)) -> frag('A) -> frag('B)
  #|
  #|def frag_support['A] = (λ _v1 : frag('A), GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (¬(dest_frag _v1 a = int_of_num 0)) a))
  #|def frag_0['A] = mk_frag (λ x : 'A, int_of_num 0)
  #|def frag_of['A] = (λ _v1 : 'A, mk_frag (λ a : 'A, COND (a = _v1) (int_of_num 1) (int_of_num 0)))
  #|def frag_neg['A] = (λ _v1 : frag('A), mk_frag (λ a : 'A, int_neg (dest_frag _v1 a)))
  #|def frag_cmul['A] = (λ _v1 : int, λ _v2 : frag('A), mk_frag (λ a : 'A, int_mul _v1 (dest_frag _v2 a)))
  #|def frag_add['A] = (λ _v1 _v2 : frag('A), mk_frag (λ a : 'A, int_add (dest_frag _v1 a) (dest_frag _v2 a)))
  #|def frag_sub['A] = (λ _v1 _v2 : frag('A), mk_frag (λ a : 'A, int_sub (dest_frag _v1 a) (dest_frag _v2 a)))
  #|def frag_extend['A, 'B] = (λ _v1 : 'A -> frag('B), λ _v2 : frag('A), iterate frag_add['B] (frag_support _v2) (λ a : 'A, frag_cmul (dest_frag _v2 a) (_v1 a)))
  #|
  #|thm frag_tybij = |- (∀ a : frag('A), mk_frag (dest_frag a) = a) ∧ (∀ r : 'A -> int, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (¬(r x = int_of_num 0)) x)) <=> dest_frag (mk_frag r) = r)
  #|thm frag_support = |- ∀ x : frag('A), frag_support x = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (¬(dest_frag x a = int_of_num 0)) a)
  #|thm frag_0 = |- frag_0['A] = mk_frag (λ x : 'A, int_of_num 0)
  #|thm frag_of = |- ∀ c : 'A, frag_of c = mk_frag (λ a : 'A, COND (a = c) (int_of_num 1) (int_of_num 0))
  #|thm frag_neg = |- ∀ x : frag('A), frag_neg x = mk_frag (λ a : 'A, int_neg (dest_frag x a))
  #|thm frag_cmul = |- ∀ c : int, ∀ x : frag('A), frag_cmul c x = mk_frag (λ a : 'A, int_mul c (dest_frag x a))
  #|thm frag_add = |- ∀ x y : frag('A), frag_add x y = mk_frag (λ a : 'A, int_add (dest_frag x a) (dest_frag y a))
  #|thm frag_sub = |- ∀ x y : frag('A), frag_sub x y = mk_frag (λ a : 'A, int_sub (dest_frag x a) (dest_frag y a))
  #|thm FRAG_EQ = |- ∀ c1 c2 : frag('A), c1 = c2 <=> dest_frag c1 = dest_frag c2
  #|thm DEST_FRAG_0 = |- dest_frag frag_0['A] = (λ x : 'A, int_of_num 0)
  #|thm DEST_FRAG_OF = |- ∀ c : 'A, dest_frag (frag_of c) = (λ a : 'A, COND (a = c) (int_of_num 1) (int_of_num 0))
  #|thm DEST_FRAG_NEG = |- ∀ x : frag('A), dest_frag (frag_neg x) = (λ a : 'A, int_neg (dest_frag x a))
  #|thm DEST_FRAG_CMUL = |- ∀ c : int, ∀ x : frag('A), dest_frag (frag_cmul c x) = (λ a : 'A, int_mul c (dest_frag x a))
  #|thm DEST_FRAG_ADD = |- ∀ x y : frag('A), dest_frag (frag_add x y) = (λ a : 'A, int_add (dest_frag x a) (dest_frag y a))
  #|thm DEST_FRAG_SUB = |- ∀ x y : frag('A), dest_frag (frag_sub x y) = (λ a : 'A, int_sub (dest_frag x a) (dest_frag y a))
  #|thm FRAG_OF_NONZERO = |- ∀ a : 'A, ¬(frag_of a = frag_0['A])
  #|thm FINITE_FRAG_SUPPORT = |- ∀ x : frag('A), FINITE (frag_support x)
  #|thm FRAG_SUPPORT_0 = |- frag_support frag_0['?1] = EMPTY['?1]
  #|thm FRAG_SUPPORT_OF = |- ∀ a : 'A, frag_support (frag_of a) = INSERT a EMPTY['A]
  #|thm FRAG_SUPPORT_NEG = |- ∀ x : frag('A), frag_support (frag_neg x) = frag_support x
  #|thm FRAG_SUPPORT_CMUL = |- ∀ a : int, ∀ x : frag('A), SUBSET (frag_support (frag_cmul a x)) (frag_support x)
  #|thm FRAG_SUPPORT_ADD = |- ∀ x y : frag('A), SUBSET (frag_support (frag_add x y)) (UNION (frag_support x) (frag_support y))
  #|thm FRAG_SUPPORT_SUB = |- ∀ x y : frag('A), SUBSET (frag_support (frag_sub x y)) (UNION (frag_support x) (frag_support y))
  #|thm FRAG_SUPPORT_EQ_EMPTY = |- ∀ c : frag('A), frag_support c = EMPTY['A] <=> c = frag_0['A]
  #|thm FRAG_OF_EQ = |- ∀ x y : 'A, frag_of x = frag_of y <=> x = y
  #|thm FRAG_ADD_EQ_0 = |- ∀ c1 c2 : frag('A), DISJOINT (frag_support c1) (frag_support c2) ∧ frag_add c1 c2 = frag_0['A] ==> c1 = frag_0['A] ∧ c2 = frag_0['A]
  #|thm NEUTRAL_FRAG_ADD = |- neutral frag_add['A] = frag_0['A]
  #|thm MONOIDAL_FRAG_ADD = |- monoidal frag_add['?1]
  #|thm FRAG_CMUL_SUM = |- ∀ f : 'B -> frag('A), ∀ k : 'B -> bool, ∀ a : int, frag_cmul a (iterate frag_add['A] k f) = iterate frag_add['A] k (λ b : 'B, frag_cmul a (f b))
  #|thm FRAG_SUPPORT_SUM = |- ∀ f : 'B -> frag('A), ∀ k : 'B -> bool, SUBSET (frag_support (iterate frag_add['A] k f)) (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ i : 'B, SETSPEC `GEN%PVAR%1` (IN i k) (frag_support (f i)))))
  #|thm frag_extend = |- ∀ x : frag('A), ∀ f : 'A -> frag('B), frag_extend f x = iterate frag_add['B] (frag_support x) (λ a : 'A, frag_cmul (dest_frag x a) (f a))
  #|thm FRAG_EXTEND = |- ∀ f : 'A -> frag('B), ∀ x : frag('A), frag_extend f x = iterate frag_add['B] UNIV['A] (λ a : 'A, frag_cmul (dest_frag x a) (f a))
  #|thm FRAG_EXTEND_0 = |- ∀ f : 'A -> frag('B), frag_extend f frag_0['A] = frag_0['B]
  #|thm FRAG_EXTEND_OF = |- ∀ f : 'A -> frag('B), ∀ a : 'A, frag_extend f (frag_of a) = f a
  #|thm FRAG_EXTEND_CMUL = |- ∀ f : 'A -> frag('B), ∀ c : int, ∀ x : frag('A), frag_extend f (frag_cmul c x) = frag_cmul c (frag_extend f x)
  #|thm FRAG_EXTEND_NEG = |- ∀ f : 'A -> frag('B), ∀ x : frag('A), frag_extend f (frag_neg x) = frag_neg (frag_extend f x)
  #|thm FRAG_EXTEND_ADD = |- ∀ f : 'A -> frag('B), ∀ x y : frag('A), frag_extend f (frag_add x y) = frag_add (frag_extend f x) (frag_extend f y)
  #|thm FRAG_EXTEND_SUB = |- ∀ f : 'A -> frag('B), ∀ x y : frag('A), frag_extend f (frag_sub x y) = frag_sub (frag_extend f x) (frag_extend f y)
  #|thm FRAG_EXTEND_SUM = |- ∀ f : 'A -> frag('B), ∀ g : 'C -> frag('A), ∀ k : 'C -> bool, FINITE k ==> frag_extend f (iterate frag_add['A] k g) = iterate frag_add['B] k (o (frag_extend f) g)
  #|thm FRAG_EXTEND_EQ = |- ∀ g h : 'A -> frag('B), ∀ c : frag('A), (∀ f : 'A, IN f (frag_support c) ==> g f = h f) ==> frag_extend g c = frag_extend h c
  #|thm FRAG_EXTEND_EQ_0 = |- ∀ f : 'A -> frag('B), ∀ c : frag('A), (∀ a : 'A, IN a (frag_support c) ==> f a = frag_0['B]) ==> frag_extend f c = frag_0['B]
  #|thm FRAG_SUPPORT_FRAG_EXTEND = |- ∀ f : 'A -> frag('B), ∀ c : frag('A), SUBSET (frag_support (frag_extend f c)) (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'B -> bool, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (IN a (frag_support c)) (frag_support (f a)))))
  #|thm FRAG_EXPANSION = |- ∀ x : frag('A), x = frag_extend frag_of['A] x
  #|thm FRAG_CLOSURE_SUB_CMUL = |- ∀ P : frag('A) -> bool, P frag_0['A] ∧ (∀ c1 c2 : frag('A), P c1 ∧ P c2 ==> P (frag_sub c1 c2)) ==> (∀ a : int, ∀ c : frag('A), P c ==> P (frag_cmul a c))
  #|thm FRAG_INDUCTION = |- ∀ P : frag('A) -> bool, ∀ s : 'A -> bool, P frag_0['A] ∧ (∀ a : 'A, IN a s ==> P (frag_of a)) ∧ (∀ c1 c2 : frag('A), P c1 ∧ P c2 ==> P (frag_sub c1 c2)) ==> (∀ c : frag('A), SUBSET (frag_support c) s ==> P c)
  #|thm FRAG_EXTEND_COMPOSE = |- ∀ f : 'B -> frag('C), ∀ g : 'A -> 'B, ∀ c : frag('A), frag_extend f (frag_extend (o frag_of['B] g) c) = frag_extend (o f g) c
  #|thm FRAG_SPLIT = |- ∀ c : frag('A), ∀ s t : 'A -> bool, SUBSET (frag_support c) (UNION s t) ==> (∃ d e : frag('A), SUBSET (frag_support d) s ∧ SUBSET (frag_support e) t ∧ frag_add d e = c)
  #|
  #|state pair_def frag_support
  #|state pair_def frag_0
  #|state pair_def frag_of
  #|state pair_def frag_neg
  #|state pair_def frag_cmul
  #|state pair_def frag_add
  #|state pair_def frag_sub
  #|state pair_def frag_extend
  #|state tydef ("frag", "mk_frag", "dest_frag") (|- ∃ f : 'A -> int, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (¬(f x = int_of_num 0)) x))) frag_tybij

///|
fn init {
  @theory.register_interface("Library/frag", theory_interface)
}

// Checked-in human-readable theory interface for Examples/padics.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/padics`.

///|
pub let theory_interface : String =
  #|theory "Examples/padics"
  #|
  #|type padic/0
  #|
  #|const qnorm : num -> real -> real
  #|const qadic_metric : num -> metric(real)
  #|const mk_padic : real -> padic
  #|const dest_padic : padic -> real
  #|const prational : padic -> bool
  #|const rational_of_padic : padic -> real
  #|const padic_of_rational : real -> padic
  #|const padic_metric : num -> metric(padic)
  #|const padic_topology : num -> topology(padic)
  #|const pdist : num -> prod(padic, padic) -> real
  #|const padic_add : num -> padic -> padic -> padic
  #|const padic_mul : num -> padic -> padic -> padic
  #|const padic_of_num : num -> padic
  #|const padic_neg : num -> padic -> padic
  #|const padic_sub : num -> padic -> padic -> padic
  #|const pnorm : num -> padic -> real
  #|const padic_inv : num -> padic -> padic
  #|
  #|def qnorm = `@` (λ qnorm : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ p m n : num, prime p ∧ ¬(m = 0) ∧ ¬(n = 0) ==> qnorm _v1 p (real_div (real_of_num m) (real_of_num n)) = real_div (real_pow (real_of_num p) (index p n)) (real_pow (real_of_num p) (index p m))) ∧ (∀ p : num, ∀ x : real, qnorm _v1 p x = real_of_num 0 <=> ¬prime p ∨ ¬rational x ∨ x = real_of_num 0) ∧ (∀ p : num, ∀ x : real, qnorm _v1 p (real_abs x) = qnorm _v1 p x)) (113, 110, 111, 114, 109)
  #|def qadic_metric = (λ _v1 : num, metric (rational, GABS (λ f : prod(real, real) -> real, ∀ x y : real, GEQ (f (x, y)) (qnorm (COND (prime _v1) _v1 2) (real_sub x y)))))
  #|def prational = `@` (λ s : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> padic -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), `=_c` (s _v1) UNIV[num]) (112, 114, 97, 116, 105, 111, 110, 97, 108)
  #|def rational_of_padic = `@` (λ f : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> padic -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), ∃ g : real -> padic, (∀ x : padic, IN x prational ==> IN (f _v1 x) rational ∧ g (f _v1 x) = x) ∧ (∀ y : real, IN y rational ==> IN (g y) prational ∧ f _v1 (g y) = y)) (114, 97, 116, 105, 111, 110, 97, 108, 95, 111, 102, 95, 112, 97, 100, 105, 99)
  #|def padic_of_rational = `@` (λ g : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> real -> padic, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), (∀ x : padic, IN x prational ==> IN (rational_of_padic x) rational ∧ g _v1 (rational_of_padic x) = x) ∧ (∀ y : real, IN y rational ==> IN (g _v1 y) prational ∧ rational_of_padic (g _v1 y) = y)) (112, 97, 100, 105, 99, 95, 111, 102, 95, 114, 97, 116, 105, 111, 110, 97, 108)
  #|def padic_metric = `@` (λ m : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> num -> metric(padic), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), ∀ p : num, mcomplete (m _v1 p) ∧ mspace (m _v1 p) = UNIV[padic] ∧ closure_of (mtopology (m _v1 p)) prational = UNIV[padic] ∧ derived_set_of (mtopology (m _v1 p)) prational = UNIV[padic] ∧ (∀ x y : real, rational x ∧ rational y ==> mdist (m _v1 p) (padic_of_rational x, padic_of_rational y) = qnorm (COND (prime p) p 2) (real_sub x y))) (112, 97, 100, 105, 99, 95, 109, 101, 116, 114, 105, 99)
  #|def padic_topology = (λ _v1 : num, mtopology (padic_metric _v1))
  #|def pdist = (λ _v1 : num, mdist (padic_metric _v1))
  #|def padic_add = `@` (λ plus : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> num -> padic -> padic -> padic, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (plus _v1 p a b))) ∧ (∀ x y : real, rational x ∧ rational y ==> plus _v1 p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_add x y))) (112, 97, 100, 105, 99, 95, 97, 100, 100)
  #|def padic_mul = `@` (λ plus : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> num -> padic -> padic -> padic, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (plus _v1 p a b))) ∧ (∀ x y : real, rational x ∧ rational y ==> plus _v1 p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_mul x y))) (112, 97, 100, 105, 99, 95, 109, 117, 108)
  #|def padic_of_num = (λ _v1 : num, padic_of_rational (real_of_num _v1))
  #|def padic_neg = (λ _v1 : num, λ _v2 : padic, padic_mul _v1 (padic_of_rational (real_neg (real_of_num 1))) _v2)
  #|def padic_sub = (λ _v1 : num, λ _v2 _v3 : padic, padic_add _v1 _v2 (padic_neg _v1 _v3))
  #|def pnorm = (λ _v1 : num, λ _v2 : padic, pdist _v1 (padic_of_num 0, _v2))
  #|def padic_inv = (λ _v1 : num, λ _v2 : padic, COND (_v2 = padic_of_num 0) (padic_of_num 0) (`@` (λ y : padic, padic_mul _v1 _v2 y = padic_of_num 1)))
  #|
  #|thm qnorm_def = |- ∀ p m n : num, prime p ∧ ¬(m = 0) ∧ ¬(n = 0) ==> qnorm p (real_div (real_of_num m) (real_of_num n)) = real_div (real_pow (real_of_num p) (index p n)) (real_pow (real_of_num p) (index p m))
  #|thm QNORM_EQ_0 = |- ∀ p : num, ∀ x : real, qnorm p x = real_of_num 0 <=> ¬prime p ∨ ¬rational x ∨ x = real_of_num 0
  #|thm QNORM_ABS = |- ∀ p : num, ∀ x : real, qnorm p (real_abs x) = qnorm p x
  #|thm qnorm = |- ∀ p m n : num, qnorm p (real_div (real_of_num m) (real_of_num n)) = COND (¬prime p ∨ m = 0 ∨ n = 0) (real_of_num 0) (real_div (real_pow (real_of_num p) (index p n)) (real_pow (real_of_num p) (index p m)))
  #|thm QNORM_NEG = |- ∀ p : num, ∀ x : real, qnorm p (real_neg x) = qnorm p x
  #|thm QNORM_0 = |- ∀ p : num, qnorm p (real_of_num 0) = real_of_num 0
  #|thm QNORM_MUL = |- ∀ p : num, ∀ x y : real, (rational (real_mul x y) ==> rational x ∧ rational y) ==> qnorm p (real_mul x y) = real_mul (qnorm p x) (qnorm p y)
  #|thm QNORM_1 = |- ∀ p : num, qnorm p (real_of_num 1) = COND (prime p) (real_of_num 1) (real_of_num 0)
  #|thm QNORM_INV = |- ∀ p : num, ∀ x : real, rational x ==> qnorm p (real_inv x) = real_inv (qnorm p x)
  #|thm QNORM_POS_LE = |- ∀ p : num, ∀ x : real, real_le (real_of_num 0) (qnorm p x)
  #|thm QNORM_POS_LT = |- ∀ p : num, ∀ x : real, real_lt (real_of_num 0) (qnorm p x) <=> prime p ∧ rational x ∧ ¬(x = real_of_num 0)
  #|thm QNORM_ULTRA = |- ∀ p : num, ∀ x y : real, (rational (real_add x y) ==> rational x ∧ rational y) ==> real_le (qnorm p (real_add x y)) (real_max (qnorm p x) (qnorm p y))
  #|thm QNORM_TRIANGLE = |- ∀ p : num, ∀ x y : real, (rational (real_add x y) ==> rational x ∧ rational y) ==> real_le (qnorm p (real_add x y)) (real_add (qnorm p x) (qnorm p y))
  #|thm qadic_metric = |- ∀ p : num, qadic_metric p = metric (rational, GABS (λ f : prod(real, real) -> real, ∀ x y : real, GEQ (f (x, y)) (qnorm (COND (prime p) p 2) (real_sub x y))))
  #|thm QADIC_METRIC = |- (∀ p : num, mspace (qadic_metric p) = rational) ∧ (∀ p : num, ∀ x y : real, mdist (qadic_metric p) (x, y) = COND (prime p) (qnorm p (real_sub x y)) (qnorm 2 (real_sub x y)))
  #|thm QADIC_ULTRAMETRIC = |- ∀ p : num, ∀ x y z : real, IN x (mspace (qadic_metric p)) ∧ IN y (mspace (qadic_metric p)) ∧ IN z (mspace (qadic_metric p)) ==> real_le (mdist (qadic_metric p) (x, z)) (real_max (mdist (qadic_metric p) (x, y)) (mdist (qadic_metric p) (y, z)))
  #|thm padic_tybij = |- (∀ a : padic, mk_padic (dest_padic a) = a) ∧ (∀ r : real, dest_padic (mk_padic r) = r)
  #|thm CARD_EQ_PADIC = |- `=_c` UNIV[padic] UNIV[real]
  #|thm prational = |- `=_c` prational UNIV[num]
  #|thm padic_of_rational = |- ∀ x : padic, IN x prational ==> IN (rational_of_padic x) rational ∧ padic_of_rational (rational_of_padic x) = x
  #|thm rational_of_padic = |- ∀ y : real, IN y rational ==> IN (padic_of_rational y) prational ∧ rational_of_padic (padic_of_rational y) = y
  #|thm IMAGE_PADIC_OF_RATIONAL_RATIONAL = |- IMAGE padic_of_rational rational = prational
  #|thm padic_metric = |- ∀ p : num, mcomplete (padic_metric p) ∧ mspace (padic_metric p) = UNIV[padic] ∧ closure_of (mtopology (padic_metric p)) prational = UNIV[padic] ∧ derived_set_of (mtopology (padic_metric p)) prational = UNIV[padic] ∧ (∀ x y : real, rational x ∧ rational y ==> mdist (padic_metric p) (padic_of_rational x, padic_of_rational y) = qnorm (COND (prime p) p 2) (real_sub x y))
  #|thm MSPACE_PADIC_METRIC = |- ∀ p : num, mspace (padic_metric p) = UNIV[padic]
  #|thm MCOMPLETE_PADIC_METRIC = |- ∀ p : num, mcomplete (padic_metric p)
  #|thm padic_topology = |- ∀ p : num, padic_topology p = mtopology (padic_metric p)
  #|thm TOPSPACE_PADIC_TOPOLOGY = |- ∀ p : num, topspace (padic_topology p) = UNIV[padic]
  #|thm HAUSDORFF_SPACE_PADIC_TOPOLOGY = |- ∀ p : num, hausdorff_space (padic_topology p)
  #|thm CLOSURE_OF_PRATIONAL = |- ∀ p : num, closure_of (padic_topology p) prational = UNIV[padic]
  #|thm DERIVED_SET_OF_PRATIONAL = |- ∀ p : num, derived_set_of (padic_topology p) prational = UNIV[padic]
  #|thm pdist = |- ∀ p : num, pdist p = mdist (padic_metric p)
  #|thm PDIST_GEN = |- ∀ p : num, ∀ q r : real, rational q ∧ rational r ==> pdist p (padic_of_rational q, padic_of_rational r) = COND (prime p) (qnorm p (real_sub q r)) (qnorm 2 (real_sub q r))
  #|thm PDIST = |- ∀ p : num, ∀ q r : real, prime p ∧ rational q ∧ rational r ==> pdist p (padic_of_rational q, padic_of_rational r) = qnorm p (real_sub q r)
  #|thm PDIST_ALT = |- ∀ p : num, ∀ q r : real, rational q ∧ rational r ==> pdist p (padic_of_rational q, padic_of_rational r) = qnorm (COND (prime p) p 2) (real_sub q r)
  #|thm PDIST_POS_LE = |- ∀ p : num, ∀ x y : padic, real_le (real_of_num 0) (pdist p (x, y))
  #|thm PDIST_REFL = |- ∀ p : num, ∀ x : padic, pdist p (x, x) = real_of_num 0
  #|thm PDIST_SYM = |- ∀ p : num, ∀ x y : padic, pdist p (x, y) = pdist p (y, x)
  #|thm PDIST_EQ_0 = |- ∀ p : num, ∀ x y : padic, pdist p (x, y) = real_of_num 0 <=> x = y
  #|thm PDIST_TRIANGLE = |- ∀ p : num, ∀ x y z : padic, real_le (pdist p (x, z)) (real_add (pdist p (x, y)) (pdist p (y, z)))
  #|thm PDIST_ULTRA = |- ∀ p : num, ∀ x y z : padic, real_le (pdist p (x, z)) (real_max (pdist p (x, y)) (pdist p (y, z)))
  #|thm CONTINUOUS_MAP_PADIC_ADDITION = |- ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (padic_add p a b)))
  #|thm PADIC_ADD_OF_RATIONAL = |- ∀ p : num, ∀ x y : real, rational x ∧ rational y ==> padic_add p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_add x y)
  #|thm CONTINUOUS_MAP_PADIC_MULTIPLICATION = |- ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (padic_mul p a b)))
  #|thm PADIC_MUL_OF_RATIONAL = |- ∀ p : num, ∀ x y : real, rational x ∧ rational y ==> padic_mul p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_mul x y)
  #|thm padic_of_num = |- ∀ n : num, padic_of_num n = padic_of_rational (real_of_num n)
  #|thm padic_neg = |- ∀ p : num, ∀ x : padic, padic_neg p x = padic_mul p (padic_of_rational (real_neg (real_of_num 1))) x
  #|thm padic_sub = |- ∀ x : padic, ∀ p : num, ∀ y : padic, padic_sub p x y = padic_add p x (padic_neg p y)
  #|thm PADIC_NEG_OF_RATIONAL = |- ∀ p : num, ∀ x : real, rational x ==> padic_neg p (padic_of_rational x) = padic_of_rational (real_neg x)
  #|thm PADIC_SUB_OF_RATIONAL = |- ∀ p : num, ∀ x y : real, rational x ∧ rational y ==> padic_sub p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_sub x y)
  #|thm CONTINUOUS_MAP_PADIC_ADD = |- ∀ p : num, ∀ top : topology('A), ∀ f g : 'A -> padic, continuous_map (top, padic_topology p) f ∧ continuous_map (top, padic_topology p) g ==> continuous_map (top, padic_topology p) (λ x : 'A, padic_add p (f x) (g x))
  #|thm CONTINUOUS_MAP_PADIC_MUL = |- ∀ p : num, ∀ top : topology('A), ∀ f g : 'A -> padic, continuous_map (top, padic_topology p) f ∧ continuous_map (top, padic_topology p) g ==> continuous_map (top, padic_topology p) (λ x : 'A, padic_mul p (f x) (g x))
  #|thm CONTINUOUS_MAP_PADIC_NEG = |- ∀ p : num, ∀ top : topology('A), ∀ f : 'A -> padic, continuous_map (top, padic_topology p) f ==> continuous_map (top, padic_topology p) (λ x : 'A, padic_neg p (f x))
  #|thm CONTINUOUS_MAP_PADIC_SUB = |- ∀ p : num, ∀ top : topology('A), ∀ f g : 'A -> padic, continuous_map (top, padic_topology p) f ∧ continuous_map (top, padic_topology p) g ==> continuous_map (top, padic_topology p) (λ x : 'A, padic_sub p (f x) (g x))
  #|thm FORALL_IN_PADIC_CLOSURE_OF = |- ∀ p : num, ∀ top : topology('A), ∀ s : 'A -> bool, ∀ f g : 'A -> padic, (continuous_map (top, padic_topology p) f ∧ continuous_map (top, padic_topology p) g) ∧ (∀ x : 'A, IN x s ==> f x = g x) ==> (∀ x : 'A, IN x (closure_of top s) ==> f x = g x)
  #|thm PADIC_ADD_SYM = |- ∀ p : num, ∀ x y : padic, padic_add p x y = padic_add p y x
  #|thm PADIC_ADD_ASSOC = |- ∀ p : num, ∀ x y z : padic, padic_add p x (padic_add p y z) = padic_add p (padic_add p x y) z
  #|thm PADIC_ADD_LID = |- ∀ p : num, ∀ x : padic, padic_add p (padic_of_num 0) x = x
  #|thm PADIC_ADD_LINV = |- ∀ p : num, ∀ x : padic, padic_add p (padic_neg p x) x = padic_of_num 0
  #|thm PADIC_MUL_SYM = |- ∀ p : num, ∀ x y : padic, padic_mul p x y = padic_mul p y x
  #|thm PADIC_MUL_ASSOC = |- ∀ p : num, ∀ x y z : padic, padic_mul p x (padic_mul p y z) = padic_mul p (padic_mul p x y) z
  #|thm PADIC_MUL_LID = |- ∀ p : num, ∀ x : padic, padic_mul p (padic_of_num 1) x = x
  #|thm PADIC_ADD_LDISTRIB = |- ∀ p : num, ∀ x y z : padic, padic_mul p x (padic_add p y z) = padic_add p (padic_mul p x y) (padic_mul p x z)
  #|thm pnorm = |- ∀ p : num, ∀ x : padic, pnorm p x = pdist p (padic_of_num 0, x)
  #|thm PDIST_PNORM = |- ∀ p : num, ∀ x y : padic, pdist p (x, y) = pnorm p (padic_sub p x y)
  #|thm `PNORM_0#v1` = |- ∀ p : num, pnorm p (padic_of_num 0) = real_of_num 0
  #|thm PNORM_RATIONAL = |- ∀ p : num, ∀ x : real, rational x ==> pnorm p (padic_of_rational x) = qnorm (COND (prime p) p 2) x
  #|thm PNORM_1 = |- ∀ p : num, pnorm p (padic_of_num 1) = real_of_num 1
  #|thm PNORM_NEG = |- ∀ p : num, ∀ x : padic, pnorm p (padic_neg p x) = pnorm p x
  #|thm PNORM_POS_LE = |- ∀ p : num, ∀ x : padic, real_le (real_of_num 0) (pnorm p x)
  #|thm PNORM_0 = |- ∀ p : num, ∀ x : '?1, pnorm p (padic_of_num 0) = real_of_num 0
  #|thm PNORM_EQ_0 = |- ∀ p : num, ∀ x : padic, pnorm p x = real_of_num 0 <=> x = padic_of_num 0
  #|thm PNORM_POS_LT = |- ∀ p : num, ∀ x : padic, real_lt (real_of_num 0) (pnorm p x) <=> ¬(x = padic_of_num 0)
  #|thm PNORM_ULTRA = |- ∀ p : num, ∀ x y : padic, real_le (pnorm p (padic_add p x y)) (real_max (pnorm p x) (pnorm p y))
  #|thm PNORM_TRIANGLE = |- ∀ p : num, ∀ x y : padic, real_le (pnorm p (padic_add p x y)) (real_add (pnorm p x) (pnorm p y))
  #|thm PNORM_MUL = |- ∀ p : num, ∀ x y : padic, pnorm p (padic_mul p x y) = real_mul (pnorm p x) (pnorm p y)
  #|thm PADIC_ENTIRE = |- ∀ p : num, ∀ x y : padic, padic_mul p x y = padic_of_num 0 <=> x = padic_of_num 0 ∨ y = padic_of_num 0
  #|thm padic_inv = |- ∀ p : num, ∀ x : padic, padic_inv p x = COND (x = padic_of_num 0) (padic_of_num 0) (`@` (λ y : padic, padic_mul p x y = padic_of_num 1))
  #|thm PADIC_INV_0 = |- ∀ p : num, padic_inv p (padic_of_num 0) = padic_of_num 0
  #|thm PADIC_MUL_RINV = |- ∀ p : num, ∀ x : padic, ¬(x = padic_of_num 0) ==> padic_mul p x (padic_inv p x) = padic_of_num 1
  #|thm PADIC_MUL_LINV = |- ∀ p : num, ∀ x : padic, ¬(x = padic_of_num 0) ==> padic_mul p (padic_inv p x) x = padic_of_num 1
  #|thm PNORM_INV = |- ∀ p : num, ∀ x : padic, pnorm p (padic_inv p x) = real_inv (pnorm p x)
  #|
  #|state pair_def (|- qnorm = `@` (λ qnorm : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ p m n : num, prime p ∧ ¬(m = 0) ∧ ¬(n = 0) ==> qnorm _v1 p (real_div (real_of_num m) (real_of_num n)) = real_div (real_pow (real_of_num p) (index p n)) (real_pow (real_of_num p) (index p m))) ∧ (∀ p : num, ∀ x : real, qnorm _v1 p x = real_of_num 0 <=> ¬prime p ∨ ¬rational x ∨ x = real_of_num 0) ∧ (∀ p : num, ∀ x : real, qnorm _v1 p (real_abs x) = qnorm _v1 p x)) (113, 110, 111, 114, 109))
  #|state pair_def qadic_metric
  #|state pair_def (|- prational = `@` (λ s : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> padic -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), `=_c` (s _v1) UNIV[num]) (112, 114, 97, 116, 105, 111, 110, 97, 108))
  #|state pair_def (|- rational_of_padic = `@` (λ f : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> padic -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), ∃ g : real -> padic, (∀ x : padic, IN x prational ==> IN (f _v1 x) rational ∧ g (f _v1 x) = x) ∧ (∀ y : real, IN y rational ==> IN (g y) prational ∧ f _v1 (g y) = y)) (114, 97, 116, 105, 111, 110, 97, 108, 95, 111, 102, 95, 112, 97, 100, 105, 99))
  #|state pair_def (|- padic_of_rational = `@` (λ g : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> real -> padic, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), (∀ x : padic, IN x prational ==> IN (rational_of_padic x) rational ∧ g _v1 (rational_of_padic x) = x) ∧ (∀ y : real, IN y rational ==> IN (g _v1 y) prational ∧ rational_of_padic (g _v1 y) = y)) (112, 97, 100, 105, 99, 95, 111, 102, 95, 114, 97, 116, 105, 111, 110, 97, 108))
  #|state pair_def (|- padic_metric = `@` (λ m : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> num -> metric(padic), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), ∀ p : num, mcomplete (m _v1 p) ∧ mspace (m _v1 p) = UNIV[padic] ∧ closure_of (mtopology (m _v1 p)) prational = UNIV[padic] ∧ derived_set_of (mtopology (m _v1 p)) prational = UNIV[padic] ∧ (∀ x y : real, rational x ∧ rational y ==> mdist (m _v1 p) (padic_of_rational x, padic_of_rational y) = qnorm (COND (prime p) p 2) (real_sub x y))) (112, 97, 100, 105, 99, 95, 109, 101, 116, 114, 105, 99))
  #|state pair_def padic_topology
  #|state pair_def pdist
  #|state pair_def (|- padic_add = `@` (λ plus : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> num -> padic -> padic -> padic, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (plus _v1 p a b))) ∧ (∀ x y : real, rational x ∧ rational y ==> plus _v1 p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_add x y))) (112, 97, 100, 105, 99, 95, 97, 100, 100))
  #|state pair_def (|- padic_mul = `@` (λ plus : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> num -> padic -> padic -> padic, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (plus _v1 p a b))) ∧ (∀ x y : real, rational x ∧ rational y ==> plus _v1 p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_mul x y))) (112, 97, 100, 105, 99, 95, 109, 117, 108))
  #|state pair_def padic_of_num
  #|state pair_def padic_neg
  #|state pair_def padic_sub
  #|state pair_def pnorm
  #|state pair_def padic_inv
  #|state spec ["qnorm"] (|- ∃ qnorm : num -> real -> real, (∀ p m n : num, prime p ∧ ¬(m = 0) ∧ ¬(n = 0) ==> qnorm p (real_div (real_of_num m) (real_of_num n)) = real_div (real_pow (real_of_num p) (index p n)) (real_pow (real_of_num p) (index p m))) ∧ (∀ p : num, ∀ x : real, qnorm p x = real_of_num 0 <=> ¬prime p ∨ ¬rational x ∨ x = real_of_num 0) ∧ (∀ p : num, ∀ x : real, qnorm p (real_abs x) = qnorm p x)) => (|- (∀ p m n : num, prime p ∧ ¬(m = 0) ∧ ¬(n = 0) ==> qnorm p (real_div (real_of_num m) (real_of_num n)) = real_div (real_pow (real_of_num p) (index p n)) (real_pow (real_of_num p) (index p m))) ∧ (∀ p : num, ∀ x : real, qnorm p x = real_of_num 0 <=> ¬prime p ∨ ¬rational x ∨ x = real_of_num 0) ∧ (∀ p : num, ∀ x : real, qnorm p (real_abs x) = qnorm p x))
  #|state spec ["prational"] (|- ∃ s : padic -> bool, `=_c` s UNIV[num]) => prational
  #|state spec ["rational_of_padic", "padic_of_rational"] (|- ∃ f : padic -> real, ∃ g : real -> padic, (∀ x : padic, IN x prational ==> IN (f x) rational ∧ g (f x) = x) ∧ (∀ y : real, IN y rational ==> IN (g y) prational ∧ f (g y) = y)) => (|- (∀ x : padic, IN x prational ==> IN (rational_of_padic x) rational ∧ padic_of_rational (rational_of_padic x) = x) ∧ (∀ y : real, IN y rational ==> IN (padic_of_rational y) prational ∧ rational_of_padic (padic_of_rational y) = y))
  #|state spec ["padic_metric"] (|- ∃ m : num -> metric(padic), ∀ p : num, mcomplete (m p) ∧ mspace (m p) = UNIV[padic] ∧ closure_of (mtopology (m p)) prational = UNIV[padic] ∧ derived_set_of (mtopology (m p)) prational = UNIV[padic] ∧ (∀ x y : real, rational x ∧ rational y ==> mdist (m p) (padic_of_rational x, padic_of_rational y) = qnorm (COND (prime p) p 2) (real_sub x y))) => padic_metric
  #|state spec ["padic_add"] (|- ∃ plus : num -> padic -> padic -> padic, ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (plus p a b))) ∧ (∀ x y : real, rational x ∧ rational y ==> plus p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_add x y))) => (|- ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (padic_add p a b))) ∧ (∀ x y : real, rational x ∧ rational y ==> padic_add p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_add x y)))
  #|state spec ["padic_mul"] (|- ∃ plus : num -> padic -> padic -> padic, ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (plus p a b))) ∧ (∀ x y : real, rational x ∧ rational y ==> plus p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_mul x y))) => (|- ∀ p : num, continuous_map (prod_topology (padic_topology p) (padic_topology p), padic_topology p) (GABS (λ f : prod(padic, padic) -> padic, ∀ a b : padic, GEQ (f (a, b)) (padic_mul p a b))) ∧ (∀ x y : real, rational x ∧ rational y ==> padic_mul p (padic_of_rational x) (padic_of_rational y) = padic_of_rational (real_mul x y)))
  #|state tydef ("padic", "mk_padic", "dest_padic") (|- ∃ x : real, T) (|- (∀ a : padic, mk_padic (dest_padic a) = a) ∧ (∀ r : real, T <=> dest_padic (mk_padic r) = r))

///|
fn init {
  @theory.register_interface("Examples/padics", theory_interface)
}

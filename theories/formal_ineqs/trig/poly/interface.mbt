// Checked-in human-readable theory interface for Formal_ineqs/trig/poly.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/poly`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/poly"
  #|
  #|const real_zero : real
  #|const poly_f : list(real) -> real -> real
  #|const poly_f_even : list(real) -> real -> real
  #|const poly_f_odd : list(real) -> real -> real
  #|
  #|def real_zero = real_of_num 0
  #|def poly_f = (λ _v1 : list(real), λ _v2 : real, ITLIST (λ c s : real, real_add c (real_mul _v2 s)) _v1 (real_of_num 0))
  #|def poly_f_even = (λ _v1 : list(real), λ _v2 : real, poly_f _v1 (real_mul _v2 _v2))
  #|def poly_f_odd = (λ _v1 : list(real), λ _v2 : real, real_mul _v2 (poly_f_even _v1 _v2))
  #|
  #|thm real_zero = |- real_zero = real_of_num 0
  #|thm poly_f = |- ∀ x : real, ∀ cs : list(real), poly_f cs x = ITLIST (λ c s : real, real_add c (real_mul x s)) cs (real_of_num 0)
  #|thm poly_f_even = |- ∀ cs : list(real), ∀ x : real, poly_f_even cs x = poly_f cs (real_mul x x)
  #|thm poly_f_odd = |- ∀ cs : list(real), ∀ x : real, poly_f_odd cs x = real_mul x (poly_f_even cs x)
  #|thm poly_f_empty = |- ∀ x : real, poly_f NIL[real] x = real_of_num 0
  #|thm poly_f_cons = |- ∀ x h : real, ∀ t : list(real), poly_f (CONS h t) x = real_add h (real_mul x (poly_f t x))
  #|thm poly_f_even_empty = |- ∀ x : real, poly_f_even NIL[real] x = real_of_num 0
  #|thm poly_f_even_cons = |- ∀ x h : real, ∀ t : list(real), poly_f_even (CONS h t) x = real_add h (real_mul (real_mul x x) (poly_f_even t x))
  #|thm poly_f_odd_empty = |- ∀ x : real, poly_f_odd NIL[real] x = real_of_num 0
  #|thm poly_f_append = |- ∀ x : real, ∀ b a : list(real), poly_f (APPEND a b) x = real_add (poly_f a x) (real_mul (real_pow x (LENGTH a)) (poly_f b x))
  #|thm poly_f_even_append = |- ∀ x : real, ∀ b a : list(real), poly_f_even (APPEND a b) x = real_add (poly_f_even a x) (real_mul (real_pow x (2 * LENGTH a)) (poly_f_even b x))
  #|thm poly_f_odd_append = |- ∀ x : real, ∀ b a : list(real), poly_f_odd (APPEND a b) x = real_add (poly_f_odd a x) (real_mul (real_pow x (2 * LENGTH a)) (poly_f_odd b x))
  #|thm poly_f_empty_interval = |- ∀ x : real, interval_arith (poly_f NIL[real] x) (real_of_num 0, real_of_num 0)
  #|thm poly_f_sing = |- ∀ c x : real, poly_f (CONS c NIL[real]) x = c
  #|thm poly_f_even_sing = |- ∀ c x : real, poly_f_even (CONS c NIL[real]) x = c
  #|thm poly_f_odd_sing = |- ∀ c x : real, poly_f_odd (CONS c NIL[real]) x = real_mul c x
  #|thm poly_f_empty_high_pos = |- ∀ x : real, interval_arith (poly_f NIL[real] x) (real_zero, real_of_num 0)
  #|thm poly_f_sing_high_pos = |- ∀ c x : real, ∀ bounds : prod(real, real), interval_arith c bounds ==> interval_arith (poly_f (CONS c NIL[real]) x) bounds
  #|thm poly_f_cons_high_pos_pos = |- ∀ x h : real, ∀ t : list(real), ∀ a b c m r : real, interval_arith (poly_f t x) (real_zero, a) ∧ interval_arith h (real_zero, b) ∧ interval_arith x (real_zero, c) ∧ real_le (real_mul c a) m ∧ real_le (real_add b m) r ==> interval_arith (poly_f (CONS h t) x) (real_zero, r)
  #|thm poly_f_empty_low_pos = |- ∀ x : real, interval_arith (real_of_num 0) (real_zero, poly_f NIL[real] x)
  #|thm poly_f_sing_low_pos = |- ∀ c b x : real, interval_arith b (real_zero, c) ==> interval_arith b (real_zero, poly_f (CONS c NIL[real]) x)
  #|thm poly_f_cons_low_pos_pos = |- ∀ x h : real, ∀ t : list(real), ∀ a b c m r : real, interval_arith a (real_zero, poly_f t x) ∧ interval_arith b (real_zero, h) ∧ interval_arith c (real_zero, x) ∧ real_le m (real_mul c a) ∧ real_le r (real_add b m) ∧ real_le real_zero r ==> interval_arith r (real_zero, poly_f (CONS h t) x)
  #|thm sum_eq_poly_f = |- ∀ a : num -> real, ∀ x : real, ∀ n : num, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)) = poly_f (TABLE a (SUC n)) x
  #|thm sum_eq_poly_f_even = |- ∀ a : num -> real, ∀ x : real, ∀ n : num, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x (2 * i))) = poly_f_even (TABLE a (SUC n)) x
  #|thm sum_eq_poly_f_odd = |- ∀ a : num -> real, ∀ x : real, ∀ n : num, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x (2 * i + 1))) = poly_f_odd (TABLE a (SUC n)) x
  #|thm two_induct = |- ∀ P : num -> bool, P 0 ∧ P 1 ∧ (∀ k : num, P k ∧ P (k + 1) ==> P (k + 2)) ==> (∀ k : num, P k)
  #|thm alt_sum_eq_poly_f = |- ∀ a : num -> real, ∀ x : real, ∀ n : num, sum (`..` 0 n) (λ i : num, real_mul (real_mul (real_pow (real_neg (real_of_num 1)) i) (a i)) (real_pow x i)) = real_sub (poly_f_even (TABLE (λ i : num, a (2 * i)) (DIV n 2 + 1)) x) (poly_f_odd (TABLE (λ i : num, a (2 * i + 1)) (DIV (SUC n) 2)) x)
  #|thm alt_sum_eq_poly_f_even = |- ∀ a : num -> real, ∀ x : real, ∀ n : num, sum (`..` 0 n) (λ i : num, real_mul (real_mul (real_pow (real_neg (real_of_num 1)) i) (a i)) (real_pow x (2 * i))) = real_sub (poly_f_even (TABLE (λ i : num, a (2 * i)) (DIV n 2 + 1)) (real_mul x x)) (poly_f_odd (TABLE (λ i : num, a (2 * i + 1)) (DIV (SUC n) 2)) (real_mul x x))
  #|thm alt_sum_eq_poly_f_odd = |- ∀ a : num -> real, ∀ x : real, ∀ n : num, sum (`..` 0 n) (λ i : num, real_mul (real_mul (real_pow (real_neg (real_of_num 1)) i) (a i)) (real_pow x (2 * i + 1))) = real_mul x (real_sub (poly_f_even (TABLE (λ i : num, a (2 * i)) (DIV n 2 + 1)) (real_mul x x)) (poly_f_odd (TABLE (λ i : num, a (2 * i + 1)) (DIV (SUC n) 2)) (real_mul x x)))
  #|
  #|state pair_def real_zero
  #|state pair_def poly_f
  #|state pair_def poly_f_even
  #|state pair_def poly_f_odd

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/poly", theory_interface)
}

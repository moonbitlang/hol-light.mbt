// Checked-in human-readable theory interface for Rqe/main_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/main_thms`.

///|
pub let theory_interface : String =
  #|theory "Rqe/main_thms"
  #|
  #|thm empty_mat = |- interpmat NIL[real] NIL[real -> real] (CONS NIL[sign] NIL[list(sign)])
  #|thm monic_isign_lem = |- (∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_gt c (real_of_num 0) ==> interpsign s mp Pos ==> interpsign s p Pos) ∧ (∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_lt c (real_of_num 0) ==> interpsign s mp Pos ==> interpsign s p Neg) ∧ (∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_gt c (real_of_num 0) ==> interpsign s mp Neg ==> interpsign s p Neg) ∧ (∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_lt c (real_of_num 0) ==> interpsign s mp Neg ==> interpsign s p Pos) ∧ (∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_gt c (real_of_num 0) ==> interpsign s mp Zero ==> interpsign s p Zero) ∧ (∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_lt c (real_of_num 0) ==> interpsign s mp Zero ==> interpsign s p Zero)
  #|thm gtpos = |- ∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_gt c (real_of_num 0) ==> interpsign s mp Pos ==> interpsign s p Pos
  #|thm ltpos = |- ∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_lt c (real_of_num 0) ==> interpsign s mp Pos ==> interpsign s p Neg
  #|thm gtneg = |- ∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_gt c (real_of_num 0) ==> interpsign s mp Neg ==> interpsign s p Neg
  #|thm ltneg = |- ∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_lt c (real_of_num 0) ==> interpsign s mp Neg ==> interpsign s p Pos
  #|thm gtzero = |- ∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_gt c (real_of_num 0) ==> interpsign s mp Zero ==> interpsign s p Zero
  #|thm ltzero = |- ∀ s : real -> bool, ∀ c : real, ∀ mp p : real -> real, (∀ x : real, real_mul c (p x) = mp x) ==> real_lt c (real_of_num 0) ==> interpsign s mp Zero ==> interpsign s p Zero
  #|thm main_lem000 = |- ∀ l : list('?1), ∀ n : num, LENGTH l = SUC n ==> 0 < LENGTH l
  #|thm main_lem001 = [x : real, l : list(real)] |- `<>` x (real_of_num 0) ==> LAST l = x ==> `<>` (LAST l) (real_of_num 0)
  #|thm main_lem002 = [x : real, y : real] |- (`<>` x y ==> `<>` x y) ∧ (real_lt x y ==> `<>` x y) ∧ (real_gt x y ==> `<>` x y) ∧ (¬real_ge x y ==> `<>` x y) ∧ (¬real_le x y ==> `<>` x y) ∧ (¬(x = y) ==> `<>` x y)
  #|thm factor_pos_pos = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Pos ==> interpsign s p Pos ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Pos
  #|thm factor_pos_neg = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Pos ==> interpsign s p Neg ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Neg
  #|thm factor_pos_zero = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Pos ==> interpsign s p Zero ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Zero
  #|thm factor_zero_pos = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Zero ==> interpsign s p Pos ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Zero
  #|thm factor_zero_neg = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Zero ==> interpsign s p Neg ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Zero
  #|thm factor_zero_zero = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Zero ==> interpsign s p Zero ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Zero
  #|thm factor_neg_even_pos = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Neg ==> interpsign s p Pos ==> EVEN k ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Pos
  #|thm factor_neg_even_neg = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Neg ==> interpsign s p Neg ==> EVEN k ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Neg
  #|thm factor_neg_even_zero = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Neg ==> interpsign s p Zero ==> EVEN k ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Zero
  #|thm factor_neg_odd_pos = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Neg ==> interpsign s p Pos ==> ODD k ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Neg
  #|thm factor_neg_odd_neg = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Neg ==> interpsign s p Neg ==> ODD k ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Pos
  #|thm factor_neg_odd_zero = [k : num, p : real -> real, s : real -> bool, q : real -> real] |- interpsign s (λ x : real, real_add (real_of_num 0) (real_mul x (real_of_num 1))) Neg ==> interpsign s p Zero ==> ODD k ==> ¬(k = 0) ==> (∀ x : real, real_mul (real_pow x k) (p x) = q x) ==> interpsign s q Zero
  #|
  #|thm_list empty_sgns = [(|- real_gt (real_of_num 1) (real_of_num 0))]

///|
fn init {
  @theory.register_interface("Rqe/main_thms", theory_interface)
}

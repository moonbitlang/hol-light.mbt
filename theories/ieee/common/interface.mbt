// Checked-in human-readable theory interface for IEEE/common.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ieee/common`.

///|
pub let theory_interface : String =
  #|theory "IEEE/common"
  #|
  #|const ipow : real -> int -> real
  #|const rerror : real -> real -> real
  #|const closer : real -> real -> real -> bool
  #|const is_sup_num : (num -> bool) -> num -> bool
  #|const is_sup_int : (int -> bool) -> int -> bool
  #|const sup_num : (num -> bool) -> num
  #|const sup_int : (int -> bool) -> int
  #|
  #|def ipow = `@` (λ ipow : prod(num, prod(num, prod(num, num))) -> real -> int -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ x : real, ∀ e : int, ipow _v1 x e = COND (int_le (int_of_num 0) e) (real_pow x (num_of_int e)) (real_inv (real_pow x (num_of_int (int_neg e))))) (105, 112, 111, 119)
  #|def rerror = `@` (λ rerror : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> real -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ a b : real, rerror _v1 a b = real_abs (real_div (real_sub b a) a)) (114, 101, 114, 114, 111, 114)
  #|def closer = `@` (λ closer : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> real -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ x y z : real, closer _v1 x y z <=> real_lt (real_abs (real_sub x z)) (real_abs (real_sub y z))) (99, 108, 111, 115, 101, 114)
  #|def is_sup_num = `@` (λ is_sup_num : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ s : num -> bool, ∀ n : num, is_sup_num _v1 s n <=> IN n s ∧ (∀ n' : num, IN n' s ==> n' <= n)) (105, 115, 95, 115, 117, 112, 95, 110, 117, 109)
  #|def is_sup_int = `@` (λ is_sup_int : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> (int -> bool) -> int -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ s : int -> bool, ∀ e : int, is_sup_int _v1 s e <=> IN e s ∧ (∀ e' : int, IN e' s ==> int_le e' e)) (105, 115, 95, 115, 117, 112, 95, 105, 110, 116)
  #|def sup_num = `@` (λ sup_num : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (num -> bool) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ s : num -> bool, sup_num _v1 s = `@` (λ n : num, is_sup_num s n)) (115, 117, 112, 95, 110, 117, 109)
  #|def sup_int = `@` (λ sup_int : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (int -> bool) -> int, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ s : int -> bool, sup_int _v1 s = `@` (λ e : int, is_sup_int s e)) (115, 117, 112, 95, 105, 110, 116)
  #|
  #|thm ipow = [x : real, e : int] |- ipow x e = COND (int_le (int_of_num 0) e) (real_pow x (num_of_int e)) (real_inv (real_pow x (num_of_int (int_neg e))))
  #|thm IPOW_LT_0 = |- ∀ r : real, ∀ i : int, real_lt (real_of_num 0) r ==> real_lt (real_of_num 0) (ipow r i)
  #|thm IPOW_INV_NEG = |- ∀ x : real, ∀ i : int, ¬(x = real_of_num 0) ==> ipow x i = real_inv (ipow x (int_neg i))
  #|thm IPOW_ADD_EXP = |- ∀ x : real, ∀ u v : int, ¬(x = real_of_num 0) ==> real_mul (ipow x u) (ipow x v) = ipow x (int_add u v)
  #|thm IPOW_EQ_EXP = |- ∀ r : num, ∀ i : int, int_le (int_of_num 0) i ==> (∃ m : num, m = num_of_int i ∧ ipow (real_of_num r) i = real_of_num (EXP r m))
  #|thm IPOW_EQ_EXP_P = |- ∀ r p : num, 0 < p ==> ipow (real_of_num r) (int_sub (int_of_num p) (int_of_num 1)) = real_of_num (EXP r (p - 1))
  #|thm IPOW_BETWEEN = |- ∀ x : real, ∀ y z : num, ∀ e : int, real_lt (real_of_num 0) x ∧ real_le (real_mul (real_of_num y) (ipow x e)) (real_mul (real_of_num z) (ipow x e)) ∧ real_le (real_mul (real_of_num z) (ipow x e)) (real_mul (real_add (real_of_num y) (real_of_num 1)) (ipow x e)) ==> z = y ∨ z = y + 1
  #|thm IPOW_TO_1 = |- ∀ x : real, ipow x (int_of_num 1) = x
  #|thm IPOW_TO_0 = |- ∀ x : real, ipow x (int_of_num 0) = real_of_num 1
  #|thm IPOW_LE_1 = |- ∀ x : real, ∀ e : int, real_le (real_of_num 1) x ∧ int_le (int_of_num 0) e ==> real_le (real_of_num 1) (ipow x e)
  #|thm IPOW_LT_1 = |- ∀ x : real, ∀ e : int, real_lt (real_of_num 1) x ∧ int_lt (int_of_num 0) e ==> real_lt (real_of_num 1) (ipow x e)
  #|thm IPOW_LE_NUM = |- ∀ r n : num, 2 <= r ==> (∃ e : int, real_le (real_of_num n) (ipow (real_of_num r) e))
  #|thm IPOW_LE_REAL = |- ∀ r : num, ∀ z : real, 2 <= r ==> (∃ e : int, real_le z (ipow (real_of_num r) e))
  #|thm IPOW_LE_REAL_2 = |- ∀ r : num, ∀ z : real, real_lt (real_of_num 0) z ∧ 2 <= r ==> (∃ e : int, real_le (ipow (real_of_num r) e) z)
  #|thm IPOW_MONOTONE = |- ∀ x : num, ∀ e1 e2 : int, 2 <= x ∧ real_le (ipow (real_of_num x) e1) (ipow (real_of_num x) e2) ==> int_le e1 e2
  #|thm IPOW_MONOTONE_2 = |- ∀ x : real, ∀ e1 e2 : int, real_le (real_of_num 1) x ∧ int_le e1 e2 ==> real_le (ipow x e1) (ipow x e2)
  #|thm IPOW_MUL_INV_EQ_1 = |- ∀ x : real, ∀ i : int, real_lt (real_of_num 0) x ==> real_mul (ipow x i) (ipow x (int_neg i)) = real_of_num 1
  #|thm rerror = [b : real, a : real] |- rerror a b = real_abs (real_div (real_sub b a) a)
  #|thm closer = [x : real, y : real, z : real] |- closer x y z <=> real_lt (real_abs (real_sub x z)) (real_abs (real_sub y z))
  #|thm DOUBLE_NOT_ODD = |- ∀ n : num, ODD (2 * n) <=> F
  #|thm DOUBLE_NEG_1_ODD = |- ∀ f : num, 0 < f ==> ODD (2 * f - 1)
  #|thm REAL_MULT_NOT_0 = [z : real, x : real, y : real] |- z = real_mul x y ∧ ¬(z = real_of_num 0) ==> ¬(x = real_of_num 0) ∧ ¬(y = real_of_num 0)
  #|thm EXP_LE_1 = |- ∀ x n : num, ¬(x = 0) ==> 1 <= EXP x n
  #|thm NUM_LE_MUL_1 = |- ∀ a b : num, 1 <= a * b ==> 1 <= a
  #|thm is_sup_num = [s : num -> bool, n : num] |- is_sup_num s n <=> IN n s ∧ (∀ n' : num, IN n' s ==> n' <= n)
  #|thm is_sup_int = [s : int -> bool, e : int] |- is_sup_int s e <=> IN e s ∧ (∀ e' : int, IN e' s ==> int_le e' e)
  #|thm sup_num = [s : num -> bool] |- sup_num s = `@` (λ n : num, is_sup_num s n)
  #|thm sup_int = [s : int -> bool] |- sup_int s = `@` (λ e : int, is_sup_int s e)
  #|thm SUP_NUM_BOUNDED = |- ∀ s : num -> bool, ∀ b : num, ¬(s = EMPTY[num]) ∧ (∀ n : num, IN n s ==> n <= b) ==> (∃ n' : num, sup_num s = n' ∧ is_sup_num s n')
  #|thm SUP_INT_BOUNDED = |- ∀ s : int -> bool, ∀ b : int, ¬(s = EMPTY[int]) ∧ (∀ e : int, IN e s ==> int_le e b) ==> (∃ e' : int, sup_int s = e' ∧ is_sup_int s e')
  #|
  #|state pair_def (|- ipow = `@` (λ ipow : prod(num, prod(num, prod(num, num))) -> real -> int -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ x : real, ∀ e : int, ipow _v1 x e = COND (int_le (int_of_num 0) e) (real_pow x (num_of_int e)) (real_inv (real_pow x (num_of_int (int_neg e))))) (105, 112, 111, 119))
  #|state pair_def ipow
  #|state pair_def (|- rerror = `@` (λ rerror : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> real -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ a b : real, rerror _v1 a b = real_abs (real_div (real_sub b a) a)) (114, 101, 114, 114, 111, 114))
  #|state pair_def rerror
  #|state pair_def (|- closer = `@` (λ closer : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> real -> real -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ x y z : real, closer _v1 x y z <=> real_lt (real_abs (real_sub x z)) (real_abs (real_sub y z))) (99, 108, 111, 115, 101, 114))
  #|state pair_def closer
  #|state pair_def (|- is_sup_num = `@` (λ is_sup_num : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ s : num -> bool, ∀ n : num, is_sup_num _v1 s n <=> IN n s ∧ (∀ n' : num, IN n' s ==> n' <= n)) (105, 115, 95, 115, 117, 112, 95, 110, 117, 109))
  #|state pair_def is_sup_num
  #|state pair_def (|- is_sup_int = `@` (λ is_sup_int : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> (int -> bool) -> int -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ s : int -> bool, ∀ e : int, is_sup_int _v1 s e <=> IN e s ∧ (∀ e' : int, IN e' s ==> int_le e' e)) (105, 115, 95, 115, 117, 112, 95, 105, 110, 116))
  #|state pair_def is_sup_int
  #|state pair_def (|- sup_num = `@` (λ sup_num : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (num -> bool) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ s : num -> bool, sup_num _v1 s = `@` (λ n : num, is_sup_num s n)) (115, 117, 112, 95, 110, 117, 109))
  #|state pair_def sup_num
  #|state pair_def (|- sup_int = `@` (λ sup_int : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (int -> bool) -> int, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ s : int -> bool, sup_int _v1 s = `@` (λ e : int, is_sup_int s e)) (115, 117, 112, 95, 105, 110, 116))
  #|state pair_def sup_int
  #|state spec ["ipow"] (|- ∃ ipow : real -> int -> real, ∀ x : real, ∀ e : int, ipow x e = COND (int_le (int_of_num 0) e) (real_pow x (num_of_int e)) (real_inv (real_pow x (num_of_int (int_neg e))))) => (|- ∀ x : real, ∀ e : int, ipow x e = COND (int_le (int_of_num 0) e) (real_pow x (num_of_int e)) (real_inv (real_pow x (num_of_int (int_neg e)))))
  #|state spec ["rerror"] (|- ∃ rerror : real -> real -> real, ∀ a b : real, rerror a b = real_abs (real_div (real_sub b a) a)) => (|- ∀ a b : real, rerror a b = real_abs (real_div (real_sub b a) a))
  #|state spec ["closer"] (|- ∃ closer : real -> real -> real -> bool, ∀ x y z : real, closer x y z <=> real_lt (real_abs (real_sub x z)) (real_abs (real_sub y z))) => (|- ∀ x y z : real, closer x y z <=> real_lt (real_abs (real_sub x z)) (real_abs (real_sub y z)))
  #|state spec ["is_sup_num"] (|- ∃ is_sup_num : (num -> bool) -> num -> bool, ∀ s : num -> bool, ∀ n : num, is_sup_num s n <=> IN n s ∧ (∀ n' : num, IN n' s ==> n' <= n)) => (|- ∀ s : num -> bool, ∀ n : num, is_sup_num s n <=> IN n s ∧ (∀ n' : num, IN n' s ==> n' <= n))
  #|state spec ["is_sup_int"] (|- ∃ is_sup_int : (int -> bool) -> int -> bool, ∀ s : int -> bool, ∀ e : int, is_sup_int s e <=> IN e s ∧ (∀ e' : int, IN e' s ==> int_le e' e)) => (|- ∀ s : int -> bool, ∀ e : int, is_sup_int s e <=> IN e s ∧ (∀ e' : int, IN e' s ==> int_le e' e))
  #|state spec ["sup_num"] (|- ∃ sup_num : (num -> bool) -> num, ∀ s : num -> bool, sup_num s = `@` (λ n : num, is_sup_num s n)) => (|- ∀ s : num -> bool, sup_num s = `@` (λ n : num, is_sup_num s n))
  #|state spec ["sup_int"] (|- ∃ sup_int : (int -> bool) -> int, ∀ s : int -> bool, sup_int s = `@` (λ e : int, is_sup_int s e)) => (|- ∀ s : int -> bool, sup_int s = `@` (λ e : int, is_sup_int s e))

///|
fn init {
  @theory.register_interface("IEEE/common", theory_interface)
}

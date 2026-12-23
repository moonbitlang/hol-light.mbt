// Checked-in human-readable theory interface for Formal_ineqs/list/list_float.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/list/list_float`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/list/list_float"
  #|
  #|const list_sum : list('?1) -> ('?1 -> real) -> real
  #|const list_sum2 : ('?1 -> '?2 -> real) -> list('?1) -> list('?2) -> real
  #|const error_mul_f2 : real -> prod(real, real) -> real
  #|const error_mul_f1 : list(real) -> real -> list(prod(real, real)) -> real
  #|
  #|def list_sum['?1] = (λ _v1 : list('?1), λ _v2 : '?1 -> real, ITLIST (λ t1 : '?1, λ t2 : real, real_add (_v2 t1) t2) _v1 (real_of_num 0))
  #|def list_sum2['?1, '?2] = (λ _v1 : '?1 -> '?2 -> real, λ _v2 : list('?1), λ _v3 : list('?2), ITLIST2 (λ a : '?1, λ b : '?2, λ c : real, real_add (_v1 a b) c) _v2 _v3 (real_of_num 0))
  #|def error_mul_f2 = (λ _v1 : real, λ _v2 : prod(real, real), real_mul _v1 (iabs _v2))
  #|def error_mul_f1 = (λ _v1 : list(real), λ _v2 : real, λ _v3 : list(prod(real, real)), real_mul _v2 (list_sum2 error_mul_f2 _v1 _v3))
  #|
  #|thm list_sum = |- ∀ f : '?1 -> real, ∀ list : list('?1), list_sum list f = ITLIST (λ t1 : '?1, λ t2 : real, real_add (f t1) t2) list (real_of_num 0)
  #|thm list_sum2 = |- ∀ f : '?1 -> '?2 -> real, ∀ l1 : list('?1), ∀ l2 : list('?2), list_sum2 f l1 l2 = ITLIST2 (λ a : '?1, λ b : '?2, λ c : real, real_add (f a b) c) l1 l2 (real_of_num 0)
  #|thm error_mul_f2 = |- ∀ a : real, ∀ int : prod(real, real), error_mul_f2 a int = real_mul a (iabs int)
  #|thm error_mul_f1 = |- ∀ x : real, ∀ w : list(real), ∀ list : list(prod(real, real)), error_mul_f1 w x list = real_mul x (list_sum2 error_mul_f2 w list)
  #|thm LIST_SUM_A_EMPTY = [f : 'A -> real] |- list_sum NIL['A] f = real_of_num 0
  #|thm LIST_SUM_A_H = [f : 'A -> real, h : 'A] |- list_sum (CONS h NIL['A]) f = f h
  #|thm LIST_SUM_A_CONS = [h : 'A, t : list('A), f : 'A -> real] |- list_sum (CONS h t) f = real_add (f h) (list_sum t f)
  #|thm LIST_SUM2_0_LE' = [f : 'A -> 'B -> real] |- real_le (list_sum2 f NIL['A] NIL['B]) (float_num F _0 (D50 _0))
  #|thm LIST_SUM2_1_LE' = [f : 'A -> 'B -> real, h1 : 'A, h2 : 'B, x : real] real_le (f h1 h2) x |- real_le (list_sum2 f (CONS h1 NIL['A]) (CONS h2 NIL['B])) x
  #|thm LIST_SUM2_LE' = [x : real, y : real, z : real, f : 'A -> 'B -> real, h1 : 'A, h2 : 'B, t1 : list('A), t2 : list('B)] real_le (real_add x y) z, real_le (f h1 h2) x, real_le (list_sum2 f t1 t2) y |- real_le (list_sum2 f (CONS h1 t1) (CONS h2 t2)) z
  #|thm ERROR_MUL_F2' = [a : real, int : prod(real, real)] |- real_mul a (iabs int) = error_mul_f2 a int
  #|thm ERROR_MUL_F2_LEMMA' = [int : prod(real, real), x : real, a : real, y : real] iabs int = x, real_le (real_mul a x) y |- real_le (error_mul_f2 a int) y
  #|thm ERROR_MUL_F1_LEMMA' = [x : real, w : list(real), list : list(prod(real, real)), z : real] real_le (real_mul x (list_sum2 error_mul_f2 w list)) z |- real_le (error_mul_f1 w x list) z
  #|
  #|state pair_def list_sum
  #|state pair_def list_sum2
  #|state pair_def error_mul_f2
  #|state pair_def error_mul_f1

///|
fn init {
  @theory.register_interface("Formal_ineqs/list/list_float", theory_interface)
}

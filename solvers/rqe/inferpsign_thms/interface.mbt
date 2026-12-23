// Checked-in human-readable theory interface for Rqe/inferpsign_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/inferpsign_thms`.

///|
pub let theory_interface : String =
  #|theory "Rqe/inferpsign_thms"
  #|
  #|thm EVEN_DIV_LEM = |- ∀ set : real -> bool, ∀ p q c d : real -> real, ∀ a : real, ∀ n : num, (∀ x : real, real_mul (real_pow a n) (p x) = real_add (real_mul (c x) (q x)) (d x)) ==> `<>` a (real_of_num 0) ==> EVEN n ==> (interpsign set q Zero ==> interpsign set d Neg ==> interpsign set p Neg) ∧ (interpsign set q Zero ==> interpsign set d Pos ==> interpsign set p Pos) ∧ (interpsign set q Zero ==> interpsign set d Zero ==> interpsign set p Zero)
  #|thm GT_DIV_LEM = |- ∀ set : real -> bool, ∀ p q c d : real -> real, ∀ a : real, ∀ n : num, (∀ x : real, real_mul (real_pow a n) (p x) = real_add (real_mul (c x) (q x)) (d x)) ==> real_gt a (real_of_num 0) ==> (interpsign set q Zero ==> interpsign set d Neg ==> interpsign set p Neg) ∧ (interpsign set q Zero ==> interpsign set d Pos ==> interpsign set p Pos) ∧ (interpsign set q Zero ==> interpsign set d Zero ==> interpsign set p Zero)
  #|thm NEG_ODD_LEM = |- ∀ set : real -> bool, ∀ p q c d : real -> real, ∀ a : real, ∀ n : num, (∀ x : real, real_mul (real_pow a n) (p x) = real_add (real_mul (c x) (q x)) (d x)) ==> real_lt a (real_of_num 0) ==> ODD n ==> (interpsign set q Zero ==> interpsign set (λ x : real, real_neg (d x)) Neg ==> interpsign set p Neg) ∧ (interpsign set q Zero ==> interpsign set (λ x : real, real_neg (d x)) Pos ==> interpsign set p Pos) ∧ (interpsign set q Zero ==> interpsign set (λ x : real, real_neg (d x)) Zero ==> interpsign set p Zero)
  #|thm NEQ_ODD_LEM = |- ∀ set : real -> bool, ∀ p q c d : real -> real, ∀ a : real, ∀ n : num, (∀ x : real, real_mul (real_pow a n) (p x) = real_add (real_mul (c x) (q x)) (d x)) ==> `<>` a (real_of_num 0) ==> ODD n ==> (interpsign set q Zero ==> interpsign set (λ x : real, real_mul a (d x)) Neg ==> interpsign set p Neg) ∧ (interpsign set q Zero ==> interpsign set (λ x : real, real_mul a (d x)) Pos ==> interpsign set p Pos) ∧ (interpsign set q Zero ==> interpsign set (λ x : real, real_mul a (d x)) Zero ==> interpsign set p Zero)
  #|thm NEQ_MULT_LT_LEM = |- ∀ a : real, ∀ q : '?1, ∀ d : real -> real, ∀ d' : '?2, ∀ set : real -> bool, real_lt a (real_of_num 0) ==> (interpsign set d Neg ==> interpsign set (λ x : real, real_mul a (d x)) Pos) ∧ (interpsign set d Pos ==> interpsign set (λ x : real, real_mul a (d x)) Neg) ∧ (interpsign set d Zero ==> interpsign set (λ x : real, real_mul a (d x)) Zero)
  #|thm NEQ_MULT_GT_LEM = |- ∀ a : real, ∀ q : '?1, ∀ d : real -> real, ∀ d' : '?2, ∀ set : real -> bool, real_gt a (real_of_num 0) ==> (interpsign set d Neg ==> interpsign set (λ x : real, real_mul a (d x)) Neg) ∧ (interpsign set d Pos ==> interpsign set (λ x : real, real_mul a (d x)) Pos) ∧ (interpsign set d Zero ==> interpsign set (λ x : real, real_mul a (d x)) Zero)
  #|thm unknown_thm = |- ∀ set : real -> bool, ∀ p : real -> real, interpsign set p Unknown
  #|thm ips_gt_nz_thm = |- ∀ x : real, real_gt x (real_of_num 0) ==> `<>` x (real_of_num 0)
  #|thm ips_lt_nz_thm = |- ∀ x : real, real_lt x (real_of_num 0) ==> `<>` x (real_of_num 0)

///|
fn init {
  @theory.register_interface("Rqe/inferpsign_thms", theory_interface)
}

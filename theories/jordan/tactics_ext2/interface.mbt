// Checked-in human-readable theory interface for Jordan/tactics_ext2.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/jordan/tactics_ext2`.

///|
pub let theory_interface : String =
  #|theory "Jordan/tactics_ext2"
  #|
  #|const TAGB : bool -> bool
  #|const mark_term : 'A -> 'A
  #|
  #|def TAGB = (λ _v1 : bool, _v1)
  #|def mark_term['A] = (λ _v1 : 'A, _v1)
  #|
  #|thm pthm = |- (λ x : 'A, T) (`@` (λ x : 'A, T))
  #|thm SELECT_EXIST = |- ∀ P Q : 'A -> bool, (∃ y : 'A, P y) ∧ (∀ t : 'A, P t ==> Q t) ==> Q (`@` P)
  #|thm SELECT_THM = |- ∀ P Q : 'A -> bool, ((∃ y : 'A, P y) ==> (∀ t : 'A, P t ==> Q t)) ∧ (¬(∃ y : 'A, P y) ==> (∀ t : 'A, Q t)) ==> Q (`@` P)
  #|thm test_real_poly_tac = |- ∀ x y : real, real_mul (real_add x (real_mul (real_of_num 2) y)) (real_sub x (real_mul (real_of_num 2) y)) = real_sub (real_mul x x) (real_mul (real_of_num 4) (real_mul y y))
  #|thm strict_lemma = |- ∀ A B C : real, real_add A B = C ==> real_lt (real_of_num 0) B ==> real_lt A C
  #|thm weak_lemma = |- ∀ A B C : real, real_add A B = C ==> real_le (real_of_num 0) B ==> real_le A C
  #|thm strip_lt_lemma = |- ∀ B1 B2 : real, ∀ C : bool, (real_lt (real_of_num 0) (real_add B1 B2) ==> C) ==> real_lt (real_of_num 0) B2 ==> real_le (real_of_num 0) B1 ==> C
  #|thm strip_le_lemma = |- ∀ B1 B2 : real, ∀ C : bool, (real_le (real_of_num 0) (real_add B1 B2) ==> C) ==> real_le (real_of_num 0) B2 ==> real_le (real_of_num 0) B1 ==> C
  #|thm switch_lemma_le = |- ∀ A B : real, ∀ C : bool, real_le (real_of_num 0) A ==> real_le (real_of_num 0) B ==> C <=> real_le (real_of_num 0) B ==> real_le (real_of_num 0) A ==> C
  #|thm switch_lemma_let = |- ∀ A B : real, ∀ C : bool, real_lt (real_of_num 0) A ==> real_le (real_of_num 0) B ==> C <=> real_le (real_of_num 0) B ==> real_lt (real_of_num 0) A ==> C
  #|thm switch_lemma_lt = |- ∀ A B : real, ∀ C : bool, real_lt (real_of_num 0) A ==> real_lt (real_of_num 0) B ==> C <=> real_lt (real_of_num 0) B ==> real_lt (real_of_num 0) A ==> C
  #|thm expand_prod_lt = |- ∀ B1 B2 : real, ∀ C : bool, (real_lt (real_of_num 0) (real_mul B1 B2) ==> C) ==> real_lt (real_of_num 0) B1 ==> real_lt (real_of_num 0) B2 ==> C
  #|thm expand_prod_le = |- ∀ B1 B2 : real, ∀ C : bool, (real_le (real_of_num 0) (real_mul B1 B2) ==> C) ==> real_le (real_of_num 0) B1 ==> real_le (real_of_num 0) B2 ==> C
  #|thm test_ineq_tac = |- ∀ x y z : real, real_le (real_of_num 0) (real_mul x y) ∧ real_lt (real_of_num 0) z ==> real_lt (real_mul x y) (real_add (real_mul x x) (real_add (real_mul (real_of_num 3) (real_mul x y)) (real_of_num 4)))
  #|thm tagb = |- ∀ x : bool, TAGB x <=> x
  #|thm mark_term = |- ∀ u : 'A, mark_term u = u
  #|thm REAL_POW_2_LE = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_le (real_pow x 2) (real_pow y 2) ==> real_le x y
  #|thm REAL_POW_2_LT = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_lt (real_pow x 2) (real_pow y 2) ==> real_lt x y
  #|thm unify_exists_tac_example = |- T <=> T
  #|thm unify_exists_example = |- ∃ x y : num, x = y
  #|thm drop_ant_tac_example = |- ∀ A B C D E : bool, A ∧ (A ==> B) ∧ (C ==> D) ∧ C ==> E ∨ C ∨ B
  #|
  #|thm_list rewrite_conjs = [(|- ∀ A B C : bool, (A ∧ B) ∧ C <=> A ∧ B ∧ C), (|- ∀ u : 'A, mark_term u = mark_term u <=> T), (|- ∀ u t : 'A, t = mark_term u <=> mark_term u = t), (|- ∀ u a b : 'A, mark_term u = a ∧ mark_term u = b <=> mark_term u = a ∧ a = b), (|- ∀ u a b : 'A, ∀ B : bool, mark_term u = a ∧ mark_term u = b ∧ B <=> mark_term u = a ∧ a = b ∧ B), (|- ∀ u t : 'A, ∀ A C : bool, A ∧ mark_term u = t ∧ C <=> mark_term u = t ∧ A ∧ C), (|- ∀ A : bool, ∀ u t : 'A, A ∧ mark_term u = t <=> mark_term u = t ∧ A), (|- ∀ u t : 'A, ∀ C D : bool, mark_term u = t ∧ C ==> D <=> mark_term u = t ==> C ==> D), (|- ∀ A : bool, ∀ u t : 'A, ∀ B : bool, A ==> mark_term u = t ==> B <=> mark_term u = t ==> A ==> B)]
  #|thm_list higher_conjs = [(|- ∀ C : 'A -> bool, ∀ u t : 'A, mark_term u = t ==> C (mark_term u) <=> mark_term u = t ==> C t), (|- ∀ C : 'A -> bool, ∀ u t : 'A, mark_term u = t ∧ C (mark_term u) <=> mark_term u = t ∧ C t)]
  #|
  #|state pair_def tagb
  #|state pair_def mark_term

///|
fn init {
  @theory.register_interface("Jordan/tactics_ext2", theory_interface)
}

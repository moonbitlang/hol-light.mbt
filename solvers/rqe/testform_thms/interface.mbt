// Checked-in human-readable theory interface for Rqe/testform_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/testform_thms`.

///|
pub let theory_interface : String =
  #|theory "Rqe/testform_thms"
  #|
  #|thm t_thm = |- ∀ set : real -> bool, ∀ x : real, set x ==> T
  #|thm f_thm = |- ∀ set : real -> bool, ¬(∃ x : real, set x ∧ F)
  #|thm neg_thm_p = |- ∀ P set : '?1 -> bool, (∀ x : '?1, set x ==> P x) ==> ¬(∃ x : '?1, set x ∧ ¬P x)
  #|thm neg_thm_n = |- ∀ P set : '?1 -> bool, ¬(∃ x : '?1, set x ∧ P x) ==> (∀ x : '?1, set x ==> ¬P x)
  #|thm and_thm_pp = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> (∀ x : '?1, set x ==> P x) ==> (∀ x : '?1, set x ==> Q x) ==> (∀ x : '?1, set x ==> P x ∧ Q x)
  #|thm and_thm_pn = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> (∀ x : '?1, set x ==> P x) ==> ¬(∃ x : '?1, set x ∧ Q x) ==> ¬(∃ x : '?1, set x ∧ P x ∧ Q x)
  #|thm and_thm_np = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> ¬(∃ x : '?1, set x ∧ P x) ==> (∀ x : '?1, set x ==> Q x) ==> ¬(∃ x : '?1, set x ∧ P x ∧ Q x)
  #|thm and_thm_nn = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> ¬(∃ x : '?1, set x ∧ P x) ==> ¬(∃ x : '?1, set x ∧ Q x) ==> ¬(∃ x : '?1, set x ∧ P x ∧ Q x)
  #|thm or_thm_p = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> (∀ x : '?1, set x ==> P x) ==> (∀ x : '?1, set x ==> P x ∨ Q x)
  #|thm or_thm_q = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> (∀ x : '?1, set x ==> Q x) ==> (∀ x : '?1, set x ==> P x ∨ Q x)
  #|thm or_thm_nn = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> ¬(∃ x : '?1, set x ∧ P x) ==> ¬(∃ x : '?1, set x ∧ Q x) ==> ¬(∃ x : '?1, set x ∧ (P x ∨ Q x))
  #|thm imp_thm_pp = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> (∀ x : '?1, set x ==> Q x) ==> (∀ x : '?1, set x ==> P x ==> Q x)
  #|thm imp_thm_pn = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> (∀ x : '?1, set x ==> P x) ==> ¬(∃ x : '?1, set x ∧ Q x) ==> ¬(∃ x : '?1, set x ∧ (P x ==> Q x))
  #|thm imp_thm_n = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> ¬(∃ x : '?1, set x ∧ P x) ==> (∀ x : '?1, set x ==> P x ==> Q x)
  #|thm iff_thm_pp = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> (∀ x : '?1, set x ==> P x) ==> (∀ x : '?1, set x ==> Q x) ==> (∀ x : '?1, set x ==> (P x <=> Q x))
  #|thm iff_thm_pn = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> (∀ x : '?1, set x ==> P x) ==> ¬(∃ x : '?1, set x ∧ Q x) ==> ¬(∃ x : '?1, set x ∧ (P x <=> Q x))
  #|thm iff_thm_np = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> ¬(∃ x : '?1, set x ∧ P x) ==> (∀ x : '?1, set x ==> Q x) ==> ¬(∃ x : '?1, set x ∧ (P x <=> Q x))
  #|thm iff_thm_nn = |- ∀ P Q set : '?1 -> bool, (∃ x : '?1, set x) ==> ¬(∃ x : '?1, set x ∧ P x) ==> ¬(∃ x : '?1, set x ∧ Q x) ==> (∀ x : '?1, set x ==> (P x <=> Q x))
  #|thm eq_lt_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> P x = real_of_num 0) ==> ¬(∃ x : '?1, set x ∧ real_lt (P x) (real_of_num 0))
  #|thm gt_lt_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> real_gt (P x) (real_of_num 0)) ==> ¬(∃ x : '?1, set x ∧ real_lt (P x) (real_of_num 0))
  #|thm lt_eq_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> real_lt (P x) (real_of_num 0)) ==> ¬(∃ x : '?1, set x ∧ P x = real_of_num 0)
  #|thm gt_eq_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> real_gt (P x) (real_of_num 0)) ==> ¬(∃ x : '?1, set x ∧ P x = real_of_num 0)
  #|thm eq_gt_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> P x = real_of_num 0) ==> ¬(∃ x : '?1, set x ∧ real_gt (P x) (real_of_num 0))
  #|thm lt_gt_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> real_lt (P x) (real_of_num 0)) ==> ¬(∃ x : '?1, set x ∧ real_gt (P x) (real_of_num 0))
  #|thm lt_le_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> real_lt (P x) (real_of_num 0)) ==> (∀ x : '?1, set x ==> real_le (P x) (real_of_num 0))
  #|thm eq_le_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> P x = real_of_num 0) ==> (∀ x : '?1, set x ==> real_le (P x) (real_of_num 0))
  #|thm gt_le_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> real_gt (P x) (real_of_num 0)) ==> ¬(∃ x : '?1, set x ∧ real_le (P x) (real_of_num 0))
  #|thm lt_ge_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> real_lt (P x) (real_of_num 0)) ==> ¬(∃ x : '?1, set x ∧ real_ge (P x) (real_of_num 0))
  #|thm eq_ge_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> P x = real_of_num 0) ==> (∀ x : '?1, set x ==> real_ge (P x) (real_of_num 0))
  #|thm gt_ge_thm = |- ∀ P : '?1 -> real, ∀ set : '?1 -> bool, (∀ x : '?1, set x ==> real_gt (P x) (real_of_num 0)) ==> (∀ x : '?1, set x ==> real_ge (P x) (real_of_num 0))
  #|thm NOT_EXISTS_CONJ_THM = [P : '?1 -> bool, Q : '?1 -> bool] |- ¬(∃ x : '?1, P x ∧ Q x) ==> (∀ x : '?1, P x ==> ¬Q x)
  #|thm testform_itlem = [P : '?1 -> bool, P2 : '?1 -> bool, Q : '?1 -> bool] |- (∀ x : '?1, P x ==> ¬Q x) ==> (∀ x : '?1, P2 x ==> ¬Q x) ==> (∀ x : '?1, P x ∨ P2 x ==> ¬Q x)

///|
fn init {
  @theory.register_interface("Rqe/testform_thms", theory_interface)
}

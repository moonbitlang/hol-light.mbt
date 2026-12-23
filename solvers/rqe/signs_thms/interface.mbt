// Checked-in human-readable theory interface for Rqe/signs_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/signs_thms`.

///|
pub let theory_interface : String =
  #|theory "Rqe/signs_thms"
  #|
  #|thm pth_0g = [c : real, p : real] |- p = real_of_num 0 ==> real_gt c (real_of_num 0) ==> real_mul c p = real_of_num 0
  #|thm pth_0l = [c : real, p : real] |- p = real_of_num 0 ==> real_lt c (real_of_num 0) ==> real_mul c p = real_of_num 0
  #|thm pth_gg = [c : real, p : real] |- real_gt p (real_of_num 0) ==> real_gt c (real_of_num 0) ==> real_gt (real_mul c p) (real_of_num 0)
  #|thm pth_gl = [c : real, p : real] |- real_gt p (real_of_num 0) ==> real_lt c (real_of_num 0) ==> real_lt (real_mul c p) (real_of_num 0)
  #|thm pth_lg = [c : real, p : real] |- real_lt p (real_of_num 0) ==> real_gt c (real_of_num 0) ==> real_lt (real_mul c p) (real_of_num 0)
  #|thm pth_ll = [c : real, p : real] |- real_lt p (real_of_num 0) ==> real_lt c (real_of_num 0) ==> real_gt (real_mul c p) (real_of_num 0)
  #|thm pth_nzg = [c : real, p : real] |- `<>` p (real_of_num 0) ==> real_gt c (real_of_num 0) ==> `<>` (real_mul c p) (real_of_num 0)
  #|thm pth_nzl = [c : real, p : real] |- `<>` p (real_of_num 0) ==> real_lt c (real_of_num 0) ==> `<>` (real_mul c p) (real_of_num 0)
  #|thm signs_lem01 = [c : real, p : real, p' : real] |- real_lt c (real_of_num 0) ==> real_lt p (real_of_num 0) ==> real_mul c p = p' ==> real_gt p' (real_of_num 0)
  #|thm signs_lem02 = [c : real, p : real, p' : real] |- real_gt c (real_of_num 0) ==> real_lt p (real_of_num 0) ==> real_mul c p = p' ==> real_lt p' (real_of_num 0)
  #|thm signs_lem03 = [c : real, p : real, p' : real] |- real_lt c (real_of_num 0) ==> real_gt p (real_of_num 0) ==> real_mul c p = p' ==> real_lt p' (real_of_num 0)
  #|thm signs_lem04 = [c : real, p : real, p' : real] |- real_gt c (real_of_num 0) ==> real_gt p (real_of_num 0) ==> real_mul c p = p' ==> real_gt p' (real_of_num 0)
  #|thm signs_lem05 = [c : real, p : real, p' : real] |- real_lt c (real_of_num 0) ==> p = real_of_num 0 ==> real_mul c p = p' ==> p' = real_of_num 0
  #|thm signs_lem06 = [c : real, p : real, p' : real] |- real_gt c (real_of_num 0) ==> p = real_of_num 0 ==> real_mul c p = p' ==> p' = real_of_num 0
  #|thm signs_lem07 = [c : real, p : real, p' : real] |- real_lt c (real_of_num 0) ==> `<>` p (real_of_num 0) ==> real_mul c p = p' ==> `<>` p' (real_of_num 0)
  #|thm signs_lem08 = [c : real, p : real, p' : real] |- real_gt c (real_of_num 0) ==> `<>` p (real_of_num 0) ==> real_mul c p = p' ==> `<>` p' (real_of_num 0)
  #|thm signs_lem002 = |- ∀ p : real, p = real_of_num 0 ∨ `<>` p (real_of_num 0)
  #|thm signs_lem003 = [a : bool, x : bool, b : bool, y : bool] |- a ∨ b ==> (a ==> x) ==> (b ==> y) ==> a ∧ x ∨ b ∧ y
  #|thm PULL_CASES_THM = |- ∀ a : real, ∀ p p0 p1 : bool, a = real_of_num 0 ∧ (p <=> p0) ∨ `<>` a (real_of_num 0) ∧ (p <=> p1) <=> p <=> a = real_of_num 0 ∧ p0 ∨ `<>` a (real_of_num 0) ∧ p1
  #|thm signs_lem0002 = |- ∀ p : real, `<>` p (real_of_num 0) ==> real_gt p (real_of_num 0) ∨ real_lt p (real_of_num 0)
  #|thm signs_lem0003 = [a : bool, x : bool, b : bool, y : bool] |- a ∨ b ==> (a ==> x) ==> (b ==> y) ==> a ∧ x ∨ b ∧ y
  #|thm PULL_CASES_THM_NZ = |- ∀ a : real, ∀ p p1 p2 : bool, `<>` a (real_of_num 0) ==> (real_gt a (real_of_num 0) ∧ (p <=> p1) ∨ real_lt a (real_of_num 0) ∧ (p <=> p2) <=> p <=> real_gt a (real_of_num 0) ∧ p1 ∨ real_lt a (real_of_num 0) ∧ p2)

///|
fn init {
  @theory.register_interface("Rqe/signs_thms", theory_interface)
}

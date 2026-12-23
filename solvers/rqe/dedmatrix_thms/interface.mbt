// Checked-in human-readable theory interface for Rqe/dedmatrix_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/dedmatrix_thms`.

///|
pub let theory_interface : String =
  #|theory "Rqe/dedmatrix_thms"
  #|
  #|thm le_lem = [Y : real, P : real -> bool] |- (∀ y : real, real_le y Y ==> P y) ==> (∀ y : real, real_lt y Y ==> P y) ∧ (∀ y : real, y = Y ==> P y)
  #|thm lt_int_lem = [X : real, Y : real, P : real -> bool] |- (∀ y : real, real_lt y Y ==> P y) ==> real_lt X Y ==> (∀ y : real, real_lt X y ∧ real_lt y Y ==> P y)
  #|thm ge_lem = [Y : real, P : real -> bool] |- (∀ y : real, real_le Y y ==> P y) ==> (∀ y : real, real_lt Y y ==> P y) ∧ (∀ y : real, y = Y ==> P y)
  #|thm gt_int_lem = [Y : real, X : real, P : real -> bool] |- (∀ y : real, real_lt Y y ==> P y) ==> real_lt Y X ==> (∀ y : real, real_lt Y y ∧ real_lt y X ==> P y)
  #|thm rest_lt_lem = [X : real, Y : real, P : real -> bool] |- real_lt Y X ==> (∀ x : real, real_lt x X ==> P x) ==> (∀ x : real, real_lt x Y ==> P x)
  #|thm rest_gt_lem = [X : real, Y : real, P : real -> bool] |- real_lt X Y ==> (∀ x : real, real_lt X x ==> P x) ==> (∀ x : real, real_lt Y x ==> P x)
  #|thm rest_eq_lt_lem = [X : real, Y : real, P : real -> bool] |- real_lt Y X ==> (∀ x : real, real_lt x X ==> P x) ==> (∀ x : real, x = Y ==> P x)
  #|thm rest_eq_gt_lem = [X : real, Y : real, P : real -> bool] |- real_lt X Y ==> (∀ x : real, real_lt X x ==> P x) ==> (∀ x : real, x = Y ==> P x)
  #|thm rest_int_lt_lem = [Y : real, X : real, P : real -> bool] |- real_lt Y X ==> (∀ x : real, real_lt x X ==> P x) ==> (∀ x : real, real_lt Y x ∧ real_lt x X ==> P x)
  #|thm rest_int_gt_lem = [X : real, Y : real, P : real -> bool] |- real_lt X Y ==> (∀ x : real, real_lt X x ==> P x) ==> (∀ x : real, real_lt X x ∧ real_lt x Y ==> P x)
  #|thm INTERPSIGN_SUBSET = |- ∀ P Q : real -> bool, ∀ p : real -> real, ∀ s : sign, interpsign P p s ∧ SUBSET Q P ==> interpsign Q p s
  #|thm INTERPSIGNS_SUBSET = |- ∀ P Q : real -> bool, ∀ ps : list(real -> real), ∀ ss : list(sign), interpsigns ps P ss ∧ SUBSET Q P ==> interpsigns ps Q ss
  #|thm NOPOINT_LEM = |- ∀ pl : list(real -> real), ∀ sl : list(sign), interpsigns pl (λ x : real, T) sl ==> interpsigns pl (λ x : real, real_lt x (real_of_num 0)) sl ∧ interpsigns pl (λ x : real, x = real_of_num 0) sl ∧ interpsigns pl (λ x : real, real_lt (real_of_num 0) x) sl

///|
fn init {
  @theory.register_interface("Rqe/dedmatrix_thms", theory_interface)
}

// Checked-in human-readable theory interface for Multivariate/wlog.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/wlog`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/wlog"
  #|
  #|const plane : (cart(real, '?1) -> bool) -> bool
  #|const pad2d3d : cart(real, tybit0(`1`)) -> cart(real, tybit1(`1`))
  #|
  #|def plane['?1] = (λ _v1 : cart(real, '?1) -> bool, ∃ u v w : cart(real, '?1), ¬collinear (INSERT u (INSERT v (INSERT w EMPTY[cart(real, '?1)]))) ∧ _v1 = hull affine['?1] (INSERT u (INSERT v (INSERT w EMPTY[cart(real, '?1)]))))
  #|def pad2d3d = (λ _v1 : cart(real, tybit0(`1`)), lambda[real, tybit1(`1`)] (λ i : num, COND (i < 3) (`$` _v1 i) (real_of_num 0)))
  #|
  #|thm plane = |- ∀ x : cart(real, '?1) -> bool, plane x <=> (∃ u v w : cart(real, '?1), ¬collinear (INSERT u (INSERT v (INSERT w EMPTY[cart(real, '?1)]))) ∧ x = hull affine['?1] (INSERT u (INSERT v (INSERT w EMPTY[cart(real, '?1)]))))
  #|thm PLANE_TRANSLATION_EQ = |- ∀ a : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, plane (IMAGE (λ x : cart(real, 'N), vector_add a x) s) <=> plane s
  #|thm PLANE_TRANSLATION = |- ∀ a : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, plane s ==> plane (IMAGE (λ x : cart(real, 'N), vector_add a x) s)
  #|thm PLANE_LINEAR_IMAGE_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ p : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> (plane (IMAGE f p) <=> plane p)
  #|thm PLANE_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ p : cart(real, 'M) -> bool, linear f ∧ plane p ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> plane (IMAGE f p)
  #|thm ROTATION_PLANE_HORIZONTAL = |- ∀ s : cart(real, tybit1(`1`)) -> bool, plane s ==> (∃ a : cart(real, tybit1(`1`)), ∃ f : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)), orthogonal_transformation f ∧ det (matrix f) = real_of_num 1 ∧ IMAGE f (IMAGE (λ x : cart(real, tybit1(`1`)), vector_add a x) s) = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit1(`1`)), ∃ z : cart(real, tybit1(`1`)), SETSPEC `GEN%PVAR%1` (`$` z 3 = real_of_num 0) z))
  #|thm ROTATION_HORIZONTAL_PLANE = |- ∀ p : cart(real, tybit1(`1`)) -> bool, plane p ==> (∃ a : cart(real, tybit1(`1`)), ∃ f : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)), orthogonal_transformation f ∧ det (matrix f) = real_of_num 1 ∧ IMAGE (λ x : cart(real, tybit1(`1`)), vector_add a x) (IMAGE f (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit1(`1`)), ∃ z : cart(real, tybit1(`1`)), SETSPEC `GEN%PVAR%1` (`$` z 3 = real_of_num 0) z))) = p)
  #|thm pad2d3d = |- ∀ x : cart(real, tybit0(`1`)), pad2d3d x = lambda[real, tybit1(`1`)] (λ i : num, COND (i < 3) (`$` x i) (real_of_num 0))
  #|thm FORALL_PAD2D3D_THM = |- ∀ P : cart(real, tybit1(`1`)) -> bool, (∀ y : cart(real, tybit1(`1`)), `$` y 3 = real_of_num 0 ==> P y) <=> (∀ x : cart(real, tybit0(`1`)), P (pad2d3d x))
  #|thm QUANTIFY_PAD2D3D_THM = |- (∀ P : cart(real, tybit1(`1`)) -> bool, (∀ y : cart(real, tybit1(`1`)), `$` y 3 = real_of_num 0 ==> P y) <=> (∀ x : cart(real, tybit0(`1`)), P (pad2d3d x))) ∧ (∀ P : cart(real, tybit1(`1`)) -> bool, (∃ y : cart(real, tybit1(`1`)), `$` y 3 = real_of_num 0 ∧ P y) <=> (∃ x : cart(real, tybit0(`1`)), P (pad2d3d x)))
  #|thm LINEAR_PAD2D3D = |- linear pad2d3d
  #|thm INJECTIVE_PAD2D3D = |- ∀ x y : cart(real, tybit0(`1`)), pad2d3d x = pad2d3d y ==> x = y
  #|thm NORM_PAD2D3D = |- ∀ x : cart(real, tybit0(`1`)), vector_norm (pad2d3d x) = vector_norm x
  #|thm ROTATION_HORIZONTAL_LINE = |- ∀ a : cart(real, 'N), ∃ b : cart(real, 'N), ∃ f : cart(real, 'N) -> cart(real, 'N), orthogonal_transformation f ∧ det (matrix f) = real_of_num 1 ∧ f b = a ∧ (∀ k : num, 1 < k ∧ k <= dimindex UNIV['N] ==> `$` b k = real_of_num 0)
  #|
  #|state pair_def plane
  #|state pair_def pad2d3d

///|
fn init {
  @theory.register_interface("Multivariate/wlog", theory_interface)
}

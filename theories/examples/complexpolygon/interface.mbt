// Checked-in human-readable theory interface for Examples/complexpolygon.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/complexpolygon`.

///|
pub let theory_interface : String =
  #|theory "Examples/complexpolygon"
  #|
  #|const circle_group : group(cart(real, tybit0(`1`)))
  #|
  #|def circle_group = group (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (vector_norm z = real_of_num 1) z), Cx (real_of_num 1), complex_inv, complex_mul)
  #|
  #|thm circle_group = |- circle_group = group (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (vector_norm z = real_of_num 1) z), Cx (real_of_num 1), complex_inv, complex_mul)
  #|thm CIRCLE_GROUP = |- group_carrier circle_group = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (vector_norm z = real_of_num 1) z) ∧ group_id circle_group = Cx (real_of_num 1) ∧ group_inv circle_group = complex_inv ∧ group_mul circle_group = complex_mul
  #|thm ABELIAN_CIRCLE_GROUP = |- abelian_group circle_group
  #|thm GROUP_POW_CIRCLE_GROUP = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, group_pow circle_group z n = complex_pow z n
  #|thm FINITE_SUBGROUP_OF_CIRCLE_GROUP = |- ∀ s : cart(real, tybit0(`1`)) -> bool, FINITE s ∧ subgroup_of s circle_group ==> (∃ n : num, 1 <= n ∧ s = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (complex_pow z n = Cx (real_of_num 1)) z))
  #|thm DARIO_LEMMA1 = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ==> vector_norm z = real_of_num 1) ==> ((∀ w z : cart(real, tybit0(`1`)), IN w (hull convex[tybit0(`1`)] s) ∧ IN z (hull convex[tybit0(`1`)] s) ==> IN (complex_mul w z) (hull convex[tybit0(`1`)] s)) <=> (∀ w z : cart(real, tybit0(`1`)), IN w s ∧ IN z s ==> IN (complex_mul w z) s))
  #|thm DARIO_LEMMA2 = |- ∀ s : cart(real, tybit0(`1`)) -> bool, FINITE s ∧ ¬(s = EMPTY[cart(real, tybit0(`1`))]) ∧ (∀ z : cart(real, tybit0(`1`)), IN z s ==> vector_norm z = real_of_num 1) ==> ((∀ w z : cart(real, tybit0(`1`)), IN w s ∧ IN z s ==> IN (complex_mul w z) s) <=> subgroup_of s circle_group)
  #|thm DARIO = |- ∀ s : cart(real, tybit0(`1`)) -> bool, FINITE s ∧ ¬(s = EMPTY[cart(real, tybit0(`1`))]) ∧ (∀ z : cart(real, tybit0(`1`)), IN z s ==> vector_norm z = real_of_num 1) ==> ((∀ w z : cart(real, tybit0(`1`)), IN w (hull convex[tybit0(`1`)] s) ∧ IN z (hull convex[tybit0(`1`)] s) ==> IN (complex_mul w z) (hull convex[tybit0(`1`)] s)) <=> (∃ n : num, 1 <= n ∧ s = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (complex_pow z n = Cx (real_of_num 1)) z)))
  #|
  #|state pair_def circle_group

///|
fn init {
  @theory.register_interface("Examples/complexpolygon", theory_interface)
}

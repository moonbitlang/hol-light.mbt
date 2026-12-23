// Checked-in human-readable theory interface for Tutorial/Abstractions_and_quantifiers.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Abstractions_and_quantifiers`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Abstractions_and_quantifiers"
  #|
  #|thm `ewd1062#v1` = [f : num -> num, g : num -> num] |- (∀ x : num, x <= x) ∧ (∀ x y z : num, x <= y ∧ y <= z ==> x <= z) ∧ (∀ x y : num, f x <= y <=> x <= g y) ==> (∀ x y : num, x <= y ==> f x <= f y) ∧ (∀ x y : num, x <= y ==> g x <= g y)
  #|thm ewd1062 = [f : '?1 -> '?1, R : '?1 -> '?1 -> bool, g : '?1 -> '?1] |- (∀ x : '?1, R x x) ∧ (∀ x y z : '?1, R x y ∧ R y z ==> R x z) ∧ (∀ x y : '?1, R (f x) y <=> R x (g y)) ==> (∀ x y : '?1, R x y ==> R (f x) (f y)) ∧ (∀ x y : '?1, R x y ==> R (g x) (g y))

///|
fn init {
  @theory.register_interface("Tutorial/Abstractions_and_quantifiers", theory_interface)
}

// Checked-in human-readable theory interface for Tutorial/Sets_and_functions.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Sets_and_functions`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Sets_and_functions"
  #|
  #|const cantor : prod(num, num) -> num
  #|
  #|def cantor = (λ _v1 : prod(num, num), DIV (EXP (FST _v1 + SND _v1) 2 + (3 * FST _v1 + SND _v1)) 2)
  #|
  #|thm SURJECTIVE_IFF_RIGHT_INVERSE = [g : '?2 -> '?1] |- (∀ y : '?1, ∃ x : '?2, g x = y) <=> (∃ f : '?1 -> '?2, o g f = I['?1])
  #|thm INJECTIVE_IFF_LEFT_INVERSE = [f : '?1 -> '?2] |- (∀ x y : '?1, f x = f y ==> x = y) <=> (∃ g : '?2 -> '?1, o g f = I['?1])
  #|thm cantor = |- ∀ x y : num, cantor (x, y) = DIV (EXP (x + y) 2 + (3 * x + y)) 2
  #|thm CANTOR_LEMMA_LEMMA = [x : num, y : num, x' : num, y' : num] |- x + y < x' + y' ==> cantor (x, y) < cantor (x', y')
  #|thm CANTOR_LEMMA = [x : num, y : num, x' : num, y' : num] |- cantor (x, y) = cantor (x', y') ==> x + y = x' + y'
  #|thm CANTOR_INJ = |- ∀ w z : prod(num, num), cantor w = cantor z ==> w = z
  #|thm CANTOR_THM = |- ¬(∃ f : ('A -> bool) -> 'A, ∀ x y : 'A -> bool, f x = f y ==> x = y)
  #|
  #|state pair_def cantor

///|
fn init {
  @theory.register_interface("Tutorial/Sets_and_functions", theory_interface)
}

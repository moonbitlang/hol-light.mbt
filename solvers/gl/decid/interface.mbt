// Checked-in human-readable theory interface for GL/decid.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/gl/decid`.

///|
pub let theory_interface : String =
  #|theory "GL/decid"
  #|
  #|thm HOLDS_NNFC_UNFOLD = [W : 'W -> bool, R : 'W -> 'W -> bool] |- (∀ V : list(char) -> 'W -> bool, ∀ w : 'W, ¬holds (W, R) V False w) ∧ (∀ V : list(char) -> 'W -> bool, ∀ w : 'W, holds (W, R) V True w) ∧ (∀ V : list(char) -> 'W -> bool, ∀ s : list(char), ∀ w : 'W, holds (W, R) V (Atom s) w <=> V s w) ∧ (∀ V : list(char) -> 'W -> bool, ∀ p : form, ∀ w : 'W, holds (W, R) V (Not p) w <=> ¬holds (W, R) V p w) ∧ (∀ p : form, ∀ V : list(char) -> 'W -> bool, ∀ q : form, ∀ w : 'W, holds (W, R) V (`&&` p q) w <=> holds (W, R) V p w ∧ holds (W, R) V q w) ∧ (∀ p : form, ∀ V : list(char) -> 'W -> bool, ∀ q : form, ∀ w : 'W, holds (W, R) V (`||` p q) w <=> holds (W, R) V p w ∨ holds (W, R) V q w) ∧ (∀ p : form, ∀ V : list(char) -> 'W -> bool, ∀ q : form, ∀ w : 'W, holds (W, R) V (`-->` p q) w <=> ¬holds (W, R) V p w ∨ holds (W, R) V q w) ∧ (∀ p : form, ∀ V : list(char) -> 'W -> bool, ∀ q : form, ∀ w : 'W, holds (W, R) V (`<->` p q) w <=> (holds (W, R) V p w ∨ ¬holds (W, R) V q w) ∧ (¬holds (W, R) V p w ∨ holds (W, R) V q w))
  #|thm COMPLETENESS_NUM = |- ∀ p : form, (∀ W : num -> bool, ∀ R : num -> num -> bool, ∀ V : list(char) -> num -> bool, ∀ w : num, (∀ x y z : num, R y z ==> R x y ==> R x z) ∧ (∀ p : form, ∀ w : num, IN w W ∧ (∀ y : num, IN y W ∧ R w y ∧ holds (W, R) V (Box p) y ==> holds (W, R) V p y) ==> holds (W, R) V (Box p) w) ∧ (∀ Q : bool, ∀ p : form, ∀ w : num, IN w W ∧ (∀ y : num, IN y W ∧ R w y ∧ holds (W, R) V (Box p) y ==> holds (W, R) V p y ∨ Q) ==> holds (W, R) V (Box p) w ∨ Q) ∧ (∀ w w' : num, R w w' ==> (∀ p : form, holds (W, R) V (Box p) w ==> holds (W, R) V p w')) ∧ (∀ p : form, ∀ w : num, holds (W, R) V (Box p) w ==> (∀ w' : num, R w w' ==> holds (W, R) V p w')) ∧ IN w W ==> holds (W, R) V p w) ==> `|--` p
  #|thm GL_second_incompleteness_theorem = |- `|--` (`-->` (Not (Box False)) (Not (Box (Diam True))))
  #|thm GL_PA_ignorance = |- ∀ p : form, `|--` (`<->` (Box False) (Box (Diam p)))
  #|thm GL_PA_undecidability_of_consistency = |- `|--` (`-->` (Not (Box (Box False))) (`&&` (Not (Box (Not (Box False)))) (Not (Box (Not (Not (Box False)))))))
  #|thm GL_undecidability_of_Godels_formula = |- ∀ p : form, `|--` (`-->` (`&&` (Box (`<->` p (Not (Box p)))) (Not (Box (Box False)))) (`&&` (Not (Box p)) (Not (Box (Not p)))))
  #|thm GL_reflection_and_iterated_consistency = |- ∀ p : form, `|--` (`-->` (Box (`-->` (`-->` (Box p) p) (Diam (Diam True)))) (`-->` (Diam (Diam True)) (`-->` (Box p) p)))
  #|thm GL_Godel_sentence_equiconsistent_consistency = |- ∀ p : form, `|--` (`<->` (Box (`<->` p (Not (Box p)))) (Box (`<->` p (Not (Box False)))))
  #|thm GL_arithmetical_fixpoint = |- ∀ p q : form, `|--` (`<->` (Dotbox (`<->` p (Not (Box (`-->` q p))))) (Dotbox (`<->` p (Diam q))))

///|
fn init {
  @theory.register_interface("GL/decid", theory_interface)
}

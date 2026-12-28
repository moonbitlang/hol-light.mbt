// Checked-in human-readable theory interface for Examples/safetyliveness.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/safetyliveness`.

///|
pub let theory_interface : String =
  #|theory "Examples/safetyliveness"
  #|
  #|const safety : ((num -> 'S) -> bool) -> bool
  #|const liveness : ((num -> 'S) -> bool) -> bool
  #|
  #|def safety['S] = (λ _v1 : (num -> 'S) -> bool, ∀ s : num -> 'S, ¬_v1 s ==> (∃ n : num, ∀ s' : num -> 'S, (∀ m : num, m <= n ==> s m = s' m) ==> ¬_v1 s'))
  #|def liveness['S] = (λ _v1 : (num -> 'S) -> bool, ∀ s : num -> 'S, ∀ n : num, ∃ s' : num -> 'S, (∀ m : num, m <= n ==> s m = s' m) ∧ _v1 s')
  #|
  #|thm safety = |- ∀ p : (num -> 'S) -> bool, safety p <=> (∀ s : num -> 'S, ¬p s ==> (∃ n : num, ∀ s' : num -> 'S, (∀ m : num, m <= n ==> s m = s' m) ==> ¬p s'))
  #|thm liveness = |- ∀ p : (num -> 'S) -> bool, liveness p <=> (∀ s : num -> 'S, ∀ n : num, ∃ s' : num -> 'S, (∀ m : num, m <= n ==> s m = s' m) ∧ p s')
  #|thm SAFETY = |- ∀ p : (num -> 'S) -> bool, safety p <=> (∀ s : num -> 'S, ¬p s ==> (∃ n : num, ∀ s' : num -> 'S, (∀ m : num, m < n ==> s m = s' m) ==> ¬p s'))
  #|thm LIVENESS = |- ∀ p : (num -> 'S) -> bool, liveness p <=> (∀ s : num -> 'S, ∀ n : num, ∃ s' : num -> 'S, (∀ m : num, m < n ==> s m = s' m) ∧ p s')
  #|thm SAFETY_LIVENESS_DECOMPOSITION = |- ∀ P : (num -> 'S) -> bool, ∃ S L : (num -> 'S) -> bool, safety S ∧ liveness L ∧ (∀ x : num -> 'S, S x ∧ L x <=> P x)
  #|
  #|state pair_def safety
  #|state pair_def liveness

///|
fn init {
  @theory.register_interface("Examples/safetyliveness", theory_interface)
}

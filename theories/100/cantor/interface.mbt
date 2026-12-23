// Checked-in human-readable theory interface for 100/cantor.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/cantor`.

///|
pub let theory_interface : String =
  #|theory "100/cantor"
  #|
  #|thm CANTOR_THM_INJ = |- ¬(∃ f : ('A -> bool) -> 'A, ∀ x y : 'A -> bool, f x = f y ==> x = y)
  #|thm CANTOR_THM_SURJ = |- ¬(∃ f : 'A -> 'A -> bool, ∀ s : 'A -> bool, ∃ x : 'A, f x = s)
  #|thm `CANTOR#v1` = |- ∀ s : 'A -> bool, `<_c` s (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s) t))
  #|thm CANTOR_THM_INJ' = |- ¬(∃ f : ('A -> bool) -> 'A, ∀ x y : 'A -> bool, f x = f y ==> x = y)
  #|thm CANTOR_LAWVERE = |- ∀ h : 'A -> 'A -> 'B, (∀ f : 'A -> 'B, ∃ x : 'A, h x = f) ==> (∀ n : 'B -> 'B, ∃ x : 'B, n x = x)
  #|thm CANTOR = |- ∀ f : 'A -> 'A -> bool, ¬(∀ s : 'A -> bool, ∃ x : 'A, f x = s)
  #|thm CANTOR_TAYLOR = |- ∀ f : ('A -> bool) -> 'A, ¬(∀ x y : 'A -> bool, f x = f y ==> x = y)
  #|thm SURJECTIVE_COMPOSE = [g : '?1 -> '?3, f : '?2 -> '?1] |- (∀ y : '?1, ∃ x : '?2, f x = y) ∧ (∀ z : '?3, ∃ y : '?1, g y = z) ==> (∀ z : '?3, ∃ x : '?2, o g f x = z)
  #|thm INJECTIVE_SURJECTIVE_PREIMAGE = |- ∀ f : 'A -> 'B, (∀ x y : 'A, f x = f y ==> x = y) ==> (∀ t : 'A -> bool, ∃ s : 'B -> bool, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN (f x) s) x) = t)
  #|thm CANTOR_JOHNSTONE = |- ∀ i : 'B -> 'S, ∀ f : 'B -> 'S -> bool, ¬((∀ x y : 'B, i x = i y ==> x = y) ∧ (∀ s : 'S -> bool, ∃ z : 'B, f z = s))

///|
fn init {
  @theory.register_interface("100/cantor", theory_interface)
}

// Checked-in human-readable theory interface for 100/lagrange.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/lagrange`.

///|
pub let theory_interface : String =
  #|theory "100/lagrange"
  #|
  #|const group : prod('A -> bool, prod('A -> 'A -> 'A, prod('A -> 'A, 'A))) -> bool
  #|const subgroup : ('A -> bool) -> prod('A -> bool, prod('A -> 'A -> 'A, prod('A -> 'A, 'A))) -> bool
  #|
  #|def group['A] = (λ _v1 : prod('A -> bool, prod('A -> 'A -> 'A, prod('A -> 'A, 'A))), IN (SND (SND (SND _v1))) (FST _v1) ∧ (∀ x : 'A, IN x (FST _v1) ==> IN (FST (SND (SND _v1)) x) (FST _v1)) ∧ (∀ x y : 'A, IN x (FST _v1) ∧ IN y (FST _v1) ==> IN (FST (SND _v1) x y) (FST _v1)) ∧ (∀ x y z : 'A, IN x (FST _v1) ∧ IN y (FST _v1) ∧ IN z (FST _v1) ==> FST (SND _v1) x (FST (SND _v1) y z) = FST (SND _v1) (FST (SND _v1) x y) z) ∧ (∀ x : 'A, IN x (FST _v1) ==> FST (SND _v1) x (SND (SND (SND _v1))) = x ∧ FST (SND _v1) (SND (SND (SND _v1))) x = x) ∧ (∀ x : 'A, IN x (FST _v1) ==> FST (SND _v1) x (FST (SND (SND _v1)) x) = SND (SND (SND _v1)) ∧ FST (SND _v1) (FST (SND (SND _v1)) x) x = SND (SND (SND _v1))))
  #|def subgroup['A] = (λ _v1 : 'A -> bool, λ _v2 : prod('A -> bool, prod('A -> 'A -> 'A, prod('A -> 'A, 'A))), SUBSET _v1 (FST _v2) ∧ group (_v1, FST (SND _v2), FST (SND (SND _v2)), SND (SND (SND _v2))))
  #|
  #|thm group = |- ∀ g : 'A -> bool, ∀ `**` : 'A -> 'A -> 'A, ∀ i : 'A -> 'A, ∀ e : 'A, group (g, `**`, i, e) <=> IN e g ∧ (∀ x : 'A, IN x g ==> IN (i x) g) ∧ (∀ x y : 'A, IN x g ∧ IN y g ==> IN (`**` x y) g) ∧ (∀ x y z : 'A, IN x g ∧ IN y g ∧ IN z g ==> `**` x (`**` y z) = `**` (`**` x y) z) ∧ (∀ x : 'A, IN x g ==> `**` x e = x ∧ `**` e x = x) ∧ (∀ x : 'A, IN x g ==> `**` x (i x) = e ∧ `**` (i x) x = e)
  #|thm subgroup = |- ∀ g h : 'A -> bool, ∀ `**` : 'A -> 'A -> 'A, ∀ i : 'A -> 'A, ∀ e : 'A, subgroup h (g, `**`, i, e) <=> SUBSET h g ∧ group (h, `**`, i, e)
  #|thm GROUP_LAGRANGE_COSETS = |- ∀ g h : 'A -> bool, ∀ `**` : 'A -> 'A -> 'A, ∀ i : 'A -> 'A, ∀ e : 'A, group (g, `**`, i, e) ∧ subgroup h (g, `**`, i, e) ∧ FINITE g ==> (∃ q : 'A -> bool, CARD g = CARD q * CARD h ∧ (∀ b : 'A, IN b g ==> (∃ a x : 'A, IN a q ∧ IN x h ∧ b = `**` a x)))
  #|thm GROUP_LAGRANGE = |- ∀ g h : 'A -> bool, ∀ `**` : 'A -> 'A -> 'A, ∀ i : 'A -> 'A, ∀ e : 'A, group (g, `**`, i, e) ∧ subgroup h (g, `**`, i, e) ∧ FINITE g ==> num_divides (CARD h) (CARD g)
  #|
  #|state pair_def group
  #|state pair_def subgroup

///|
fn init {
  @theory.register_interface("100/lagrange", theory_interface)
}

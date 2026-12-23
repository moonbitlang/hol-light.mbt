// Checked-in human-readable theory interface for Examples/multiwf.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/multiwf`.

///|
pub let theory_interface : String =
  #|theory "Examples/multiwf"
  #|
  #|type multiset/1
  #|
  #|const multiset : ('A -> num) -> multiset('A)
  #|const multiplicity : multiset('A) -> 'A -> num
  #|const mempty : multiset('?1)
  #|const mmember : '?1 -> multiset('?1) -> bool
  #|const msing : '?1 -> multiset('?1)
  #|const munion : multiset('?1) -> multiset('?1) -> multiset('?1)
  #|const mdiff : multiset('?1) -> multiset('?1) -> multiset('?1)
  #|const WFP : ('?1 -> '?1 -> bool) -> '?1 -> bool
  #|const morder : ('?1 -> '?1 -> bool) -> multiset('?1) -> multiset('?1) -> bool
  #|
  #|def mempty['?1] = multiset (λ b : '?1, 0)
  #|def mmember['?1] = (λ _v1 : '?1, λ _v2 : multiset('?1), ¬(multiplicity _v2 _v1 = 0))
  #|def msing['?1] = (λ _v1 : '?1, multiset (λ b : '?1, COND (b = _v1) 1 0))
  #|def munion['?1] = (λ _v1 _v2 : multiset('?1), multiset (λ b : '?1, multiplicity _v1 b + multiplicity _v2 b))
  #|def mdiff['?1] = (λ _v1 _v2 : multiset('?1), multiset (λ b : '?1, multiplicity _v1 b - multiplicity _v2 b))
  #|def WFP['?1] = (λ `<<` : '?1 -> '?1 -> bool, λ a : '?1, ∀ WFP' : '?1 -> bool, (∀ a : '?1, (∀ y : '?1, `<<` y a ==> WFP' y) ==> WFP' a) ==> WFP' a)
  #|def morder['?1] = (λ _v1 : '?1 -> '?1 -> bool, λ _v2 _v3 : multiset('?1), ∃ M0 : multiset('?1), ∃ a : '?1, ∃ K : multiset('?1), _v3 = munion M0 (msing a) ∧ _v2 = munion M0 K ∧ (∀ b : '?1, mmember b K ==> _v1 b a))
  #|
  #|thm EMPTY_IS_FINITE = |- ∀ s : '?1 -> bool, s = EMPTY['?1] ==> FINITE s
  #|thm SING_IS_FINITE = |- ∀ s : '?1 -> bool, ∀ a : '?1, s = INSERT a EMPTY['?1] ==> FINITE s
  #|thm UNION_NONZERO = [f : '?1 -> num, g : '?1 -> num] |- GSPEC (λ `GEN%PVAR%1` : '?1, ∃ a : '?1, SETSPEC `GEN%PVAR%1` (¬(f a + g a = 0)) a) = UNION (GSPEC (λ `GEN%PVAR%2` : '?1, ∃ a : '?1, SETSPEC `GEN%PVAR%2` (¬(f a = 0)) a)) (GSPEC (λ `GEN%PVAR%3` : '?1, ∃ a : '?1, SETSPEC `GEN%PVAR%3` (¬(g a = 0)) a))
  #|thm multiset_tybij_th = |- ∃ f : 'A -> num, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (¬(f a = 0)) a))
  #|thm multiset_tybij = |- (∀ a : multiset('A), multiset (multiplicity a) = a) ∧ (∀ r : 'A -> num, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (¬(r a = 0)) a)) <=> multiplicity (multiset r) = r)
  #|thm mempty = |- mempty['?1] = multiset (λ b : '?1, 0)
  #|thm mmember = |- ∀ M : multiset('?1), ∀ a : '?1, mmember a M <=> ¬(multiplicity M a = 0)
  #|thm msing = |- ∀ a : '?1, msing a = multiset (λ b : '?1, COND (b = a) 1 0)
  #|thm munion = |- ∀ M N : multiset('?1), munion M N = multiset (λ b : '?1, multiplicity M b + multiplicity N b)
  #|thm mdiff = |- ∀ M N : multiset('?1), mdiff M N = multiset (λ b : '?1, multiplicity M b - multiplicity N b)
  #|thm MEXTENSION = [M : multiset('?1), N : multiset('?1)] |- M = N <=> (∀ a : '?1, multiplicity M a = multiplicity N a)
  #|thm MULTIPLICITY_MULTISET = [f : '?1 -> num, a : '?1, y : num] |- FINITE (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ a : '?1, SETSPEC `GEN%PVAR%1` (¬(f a = 0)) a)) ∧ f a = y ==> multiplicity (multiset f) a = y
  #|thm MEMPTY = [a : '?1] |- multiplicity mempty['?1] a = 0
  #|thm MSING = [b : 'A, a : 'A] |- multiplicity (msing a) b = COND (b = a) 1 0
  #|thm MUNION = [M : multiset('?1), N : multiset('?1), a : '?1] |- multiplicity (munion M N) a = multiplicity M a + multiplicity N a
  #|thm MDIFF = [M : multiset('A), N : multiset('A), a : 'A] |- multiplicity (mdiff M N) a = multiplicity M a - multiplicity N a
  #|thm MUNION_MEMPTY = [M : multiset('A), a : 'A] |- ¬(munion M (msing a) = mempty['A])
  #|thm MMEMBER_MUNION = [M : multiset('?1), x : '?1, N : multiset('?1)] |- mmember x (munion M N) <=> mmember x M ∨ mmember x N
  #|thm MMEMBER_MSING = [x : '?1, a : '?1] |- mmember x (msing a) <=> x = a
  #|thm MUNION_EMPTY = [M : multiset('?1)] |- munion M mempty['?1] = M
  #|thm MUNION_ASSOC = [M1 : multiset('?1), M2 : multiset('?1), M3 : multiset('?1)] |- munion M1 (munion M2 M3) = munion (munion M1 M2) M3
  #|thm MUNION_AC = [M2 : multiset('?1), M1 : multiset('?1), M3 : multiset('?1)] |- munion M1 M2 = munion M2 M1 ∧ munion (munion M1 M2) M3 = munion M1 (munion M2 M3) ∧ munion M1 (munion M2 M3) = munion M2 (munion M1 M3)
  #|thm MUNION_11 = [N : multiset('?1), M1 : multiset('?1), M2 : multiset('?1)] |- munion M1 N = munion M2 N <=> M1 = M2
  #|thm MUNION_INUNION = [b : '?1, a : '?1, M : multiset('?1)] |- mmember a (munion M (msing b)) ∧ ¬(b = a) ==> mmember a M
  #|thm MMEMBER_MDIFF = [M : multiset('A), a : 'A] |- mmember a M ==> M = munion (mdiff M (msing a)) (msing a)
  #|thm MULTISET_INDUCT_LEMMA1 = [a : 'A, s : 'A -> bool, P : multiset('A) -> bool] |- (∀ M : multiset('A), SUBSET (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (¬(multiplicity M a = 0)) a)) s ==> P M) ∧ (∀ a : 'A, ∀ M : multiset('A), P M ==> P (munion M (msing a))) ==> (∀ n : num, ∀ M : multiset('A), multiplicity M a = n ∧ SUBSET (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%2` (¬(multiplicity M a = 0)) a)) (INSERT a s) ==> P M)
  #|thm MULTISET_INDUCT_LEMMA2 = [P : multiset('A) -> bool] |- P mempty['A] ∧ (∀ a : 'A, ∀ M : multiset('A), P M ==> P (munion M (msing a))) ==> (∀ s : 'A -> bool, FINITE s ==> (∀ M : multiset('A), SUBSET (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (¬(multiplicity M a = 0)) a)) s ==> P M))
  #|thm MULTISET_INDUCT = [P : multiset('A) -> bool] |- P mempty['A] ∧ (∀ a : 'A, ∀ M : multiset('A), P M ==> P (munion M (msing a))) ==> (∀ M : multiset('A), P M)
  #|thm WFP_RULES = |- ∀ `<<` : '?1 -> '?1 -> bool, ∀ x : '?1, (∀ y : '?1, `<<` y x ==> WFP `<<` y) ==> WFP `<<` x
  #|thm WFP_INDUCT = |- ∀ `<<` : '?1 -> '?1 -> bool, ∀ WFP' : '?1 -> bool, (∀ x : '?1, (∀ y : '?1, `<<` y x ==> WFP' y) ==> WFP' x) ==> (∀ a : '?1, WFP `<<` a ==> WFP' a)
  #|thm WFP_CASES = |- ∀ `<<` : '?1 -> '?1 -> bool, ∀ a : '?1, WFP `<<` a <=> (∀ y : '?1, `<<` y a ==> WFP `<<` y)
  #|thm WFP_PART_INDUCT = [`<<` : 'A -> 'A -> bool] |- ∀ P : 'A -> bool, (∀ x : 'A, IN x (WFP `<<`) ∧ (∀ y : 'A, `<<` y x ==> P y) ==> P x) ==> (∀ x : 'A, IN x (WFP `<<`) ==> P x)
  #|thm WFP_WF = [`<<` : 'A -> 'A -> bool] |- WF `<<` <=> WFP `<<` = UNIV['A]
  #|thm WFP_DCHAIN = |- ∀ `<<` : 'A -> 'A -> bool, WFP `<<` = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (∀ x : num -> 'A, (∀ n : num, `<<` (x (SUC n)) (x n)) ==> ¬(x 0 = a)) a)
  #|thm morder = |- ∀ M N : multiset('?1), ∀ `<<` : '?1 -> '?1 -> bool, morder `<<` N M <=> (∃ M0 : multiset('?1), ∃ a : '?1, ∃ K : multiset('?1), M = munion M0 (msing a) ∧ N = munion M0 K ∧ (∀ b : '?1, mmember b K ==> `<<` b a))
  #|thm LEMMA_2_0 = [N : multiset('A), M0 : multiset('A), `<<` : 'A -> 'A -> bool, a : 'A] |- morder `<<` N (munion M0 (msing a)) ==> (∃ M : multiset('A), morder `<<` M M0 ∧ N = munion M (msing a)) ∨ (∃ K : multiset('A), N = munion M0 K ∧ (∀ b : 'A, mmember b K ==> `<<` b a))
  #|thm LEMMA_2_1 = [M0 : multiset('A), a : 'A, `<<` : 'A -> 'A -> bool] |- (∀ M : multiset('A), ∀ b : 'A, `<<` b a ∧ IN M (WFP (morder `<<`)) ==> IN (munion M (msing b)) (WFP (morder `<<`))) ∧ IN M0 (WFP (morder `<<`)) ∧ (∀ M : multiset('A), morder `<<` M M0 ==> IN (munion M (msing a)) (WFP (morder `<<`))) ==> IN (munion M0 (msing a)) (WFP (morder `<<`))
  #|thm LEMMA_2_2 = [a : '?1, `<<` : '?1 -> '?1 -> bool] |- (∀ M : multiset('?1), ∀ b : '?1, `<<` b a ∧ IN M (WFP (morder `<<`)) ==> IN (munion M (msing b)) (WFP (morder `<<`))) ==> (∀ M : multiset('?1), IN M (WFP (morder `<<`)) ==> IN (munion M (msing a)) (WFP (morder `<<`)))
  #|thm LEMMA_2_3 = [`<<` : '?1 -> '?1 -> bool] |- WF `<<` ==> (∀ a : '?1, ∀ M : multiset('?1), IN M (WFP (morder `<<`)) ==> IN (munion M (msing a)) (WFP (morder `<<`)))
  #|thm LEMMA_2_4 = [`<<` : '?1 -> '?1 -> bool] |- WF `<<` ==> (∀ M : multiset('?1), IN M (WFP (morder `<<`)))
  #|thm MORDER_WF = [`<<` : '?1 -> '?1 -> bool] |- WF `<<` ==> WF (morder `<<`)
  #|
  #|state pair_def mempty
  #|state pair_def mmember
  #|state pair_def msing
  #|state pair_def munion
  #|state pair_def mdiff
  #|state pair_def morder
  #|state tydef ("multiset", "multiset", "multiplicity") multiset_tybij_th multiset_tybij
  #|state ind_def WFP_RULES WFP_INDUCT WFP_CASES

///|
fn init {
  @theory.register_interface("Examples/multiwf", theory_interface)
}

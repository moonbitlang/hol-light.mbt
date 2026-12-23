// Checked-in human-readable theory interface for Tutorial/Semantics_of_programming_languages_shallow.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Semantics_of_programming_languages_shallow`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Semantics_of_programming_languages_shallow"
  #|
  #|const Assign : ('S -> 'S) -> ('S -> bool) -> 'S -> bool
  #|const `;;` : (('S -> bool) -> 'S -> bool) -> (('S -> bool) -> 'S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const If : ('S -> bool) -> (('S -> bool) -> 'S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const Ite : ('S -> bool) -> (('S -> bool) -> 'S -> bool) -> (('S -> bool) -> 'S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const while_ : ('?1 -> bool) -> (('?1 -> bool) -> '?1 -> bool) -> ('?1 -> bool) -> '?1 -> bool
  #|const While : ('S -> bool) -> (('S -> bool) -> 'S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const monotonic : (('?1 -> bool) -> '?2 -> bool) -> bool
  #|const correct : ('?1 -> bool) -> ('?2 -> '?1 -> bool) -> '?2 -> bool
  #|const assert_ : ('S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const variant : ('S -> 'S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const refines : ('?1 -> '?2 -> bool) -> ('?1 -> '?2 -> bool) -> bool
  #|const specification : prod('?1 -> bool, '?2 -> bool) -> ('?2 -> bool) -> '?1 -> bool
  #|
  #|def Assign['S] = (λ _v1 : 'S -> 'S, λ _v2 : 'S -> bool, o _v2 _v1)
  #|def `;;`['S] = (λ _v1 _v2 : ('S -> bool) -> 'S -> bool, o _v1 _v2)
  #|def If['S] = (λ _v1 : 'S -> bool, λ _v2 : ('S -> bool) -> 'S -> bool, λ _v3 : 'S -> bool, GSPEC (λ `GEN%PVAR%1` : 'S, ∃ s : 'S, SETSPEC `GEN%PVAR%1` (COND (_v1 s) (_v2 _v3 s) (_v3 s)) s))
  #|def Ite['S] = (λ _v1 : 'S -> bool, λ _v2 _v3 : ('S -> bool) -> 'S -> bool, λ _v4 : 'S -> bool, GSPEC (λ `GEN%PVAR%1` : 'S, ∃ s : 'S, SETSPEC `GEN%PVAR%1` (COND (_v1 s) (_v2 _v4 s) (_v3 _v4 s)) s))
  #|def while_['?1] = (λ e : '?1 -> bool, λ c : ('?1 -> bool) -> '?1 -> bool, λ a0 : '?1 -> bool, λ a1 : '?1, ∀ while_' : ('?1 -> bool) -> '?1 -> bool, (∀ a0 : '?1 -> bool, ∀ a1 : '?1, If e (`;;` c while_') a0 a1 ==> while_' a0 a1) ==> while_' a0 a1)
  #|def While['S] = (λ _v1 : 'S -> bool, λ _v2 : ('S -> bool) -> 'S -> bool, λ _v3 : 'S -> bool, GSPEC (λ `GEN%PVAR%1` : 'S, ∃ s : 'S, SETSPEC `GEN%PVAR%1` (∀ w : 'S -> bool, (∀ s : 'S, COND (_v1 s) (_v2 w s) (_v3 s) ==> w s) ==> w s) s))
  #|def monotonic['?1, '?2] = (λ _v1 : ('?1 -> bool) -> '?2 -> bool, ∀ q q' : '?1 -> bool, SUBSET q q' ==> SUBSET (_v1 q) (_v1 q'))
  #|def correct['?1, '?2] = (λ _v1 : '?1 -> bool, λ _v2 : '?2 -> '?1 -> bool, λ _v3 : '?2, SUBSET _v1 (_v2 _v3))
  #|def assert_['S] = (λ _v1 _v2 : 'S -> bool, _v2)
  #|def variant['S] = (λ _v1 : 'S -> 'S -> bool, λ _v2 : 'S -> bool, _v2)
  #|def refines['?1, '?2] = (λ _v1 _v2 : '?1 -> '?2 -> bool, ∀ q : '?1, SUBSET (_v2 q) (_v1 q))
  #|def specification['?1, '?2] = (λ _v1 : prod('?1 -> bool, '?2 -> bool), λ _v2 : '?2 -> bool, COND (SUBSET (SND _v1) _v2) (FST _v1) EMPTY['?1])
  #|
  #|thm assign = |- ∀ q : 'S -> bool, ∀ f : 'S -> 'S, Assign f q = o q f
  #|thm sequence = |- ∀ c1 c2 : ('S -> bool) -> 'S -> bool, `;;` c1 c2 = o c1 c2
  #|thm if_def = |- ∀ e : 'S -> bool, ∀ c : ('S -> bool) -> 'S -> bool, ∀ q : 'S -> bool, If e c q = GSPEC (λ `GEN%PVAR%1` : 'S, ∃ s : 'S, SETSPEC `GEN%PVAR%1` (COND (e s) (c q s) (q s)) s)
  #|thm ite_def = |- ∀ e : 'S -> bool, ∀ c1 c2 : ('S -> bool) -> 'S -> bool, ∀ q : 'S -> bool, Ite e c1 c2 q = GSPEC (λ `GEN%PVAR%1` : 'S, ∃ s : 'S, SETSPEC `GEN%PVAR%1` (COND (e s) (c1 q s) (c2 q s)) s)
  #|thm while_RULES = ∀ e : '?1 -> bool, ∀ c while_ while_' : ('?1 -> bool) -> '?1 -> bool, (∀ a0 : '?1 -> bool, ∀ a1 : '?1, while_ a0 a1 ==> while_' a0 a1) ==> (∀ a0 : '?1 -> bool, ∀ a1 : '?1, If e (`;;` c while_) a0 a1 ==> If e (`;;` c while_') a0 a1) |- ∀ e : '?1 -> bool, ∀ c : ('?1 -> bool) -> '?1 -> bool, ∀ q : '?1 -> bool, ∀ s : '?1, If e (`;;` c (while_ e c)) q s ==> while_ e c q s
  #|thm while_INDUCT = ∀ e : '?1 -> bool, ∀ c while_ while_' : ('?1 -> bool) -> '?1 -> bool, (∀ a0 : '?1 -> bool, ∀ a1 : '?1, while_ a0 a1 ==> while_' a0 a1) ==> (∀ a0 : '?1 -> bool, ∀ a1 : '?1, If e (`;;` c while_) a0 a1 ==> If e (`;;` c while_') a0 a1) |- ∀ e : '?1 -> bool, ∀ c while_' : ('?1 -> bool) -> '?1 -> bool, (∀ q : '?1 -> bool, ∀ s : '?1, If e (`;;` c while_') q s ==> while_' q s) ==> (∀ a0 : '?1 -> bool, ∀ a1 : '?1, while_ e c a0 a1 ==> while_' a0 a1)
  #|thm while_CASES = ∀ e : '?1 -> bool, ∀ c while_ while_' : ('?1 -> bool) -> '?1 -> bool, (∀ a0 : '?1 -> bool, ∀ a1 : '?1, while_ a0 a1 ==> while_' a0 a1) ==> (∀ a0 : '?1 -> bool, ∀ a1 : '?1, If e (`;;` c while_) a0 a1 ==> If e (`;;` c while_') a0 a1) |- ∀ e : '?1 -> bool, ∀ c : ('?1 -> bool) -> '?1 -> bool, ∀ a0 : '?1 -> bool, ∀ a1 : '?1, while_ e c a0 a1 <=> If e (`;;` c (while_ e c)) a0 a1
  #|thm while_def = |- ∀ e : 'S -> bool, ∀ c : ('S -> bool) -> 'S -> bool, ∀ q : 'S -> bool, While e c q = GSPEC (λ `GEN%PVAR%1` : 'S, ∃ s : 'S, SETSPEC `GEN%PVAR%1` (∀ w : 'S -> bool, (∀ s : 'S, COND (e s) (c w s) (q s) ==> w s) ==> w s) s)
  #|thm monotonic = |- ∀ c : ('?1 -> bool) -> '?2 -> bool, monotonic c <=> (∀ q q' : '?1 -> bool, SUBSET q q' ==> SUBSET (c q) (c q'))
  #|thm MONOTONIC_ASSIGN = [f : '?1 -> '?1] |- monotonic (Assign f)
  #|thm MONOTONIC_IF = [e : '?1 -> bool, c : ('?1 -> bool) -> '?1 -> bool] |- monotonic c ==> monotonic (If e c)
  #|thm MONOTONIC_ITE = [e : '?1 -> bool, c1 : ('?1 -> bool) -> '?1 -> bool, c2 : ('?1 -> bool) -> '?1 -> bool] |- monotonic c1 ∧ monotonic c2 ==> monotonic (Ite e c1 c2)
  #|thm MONOTONIC_SEQ = [c1 : ('?1 -> bool) -> '?1 -> bool, c2 : ('?1 -> bool) -> '?1 -> bool] |- monotonic c1 ∧ monotonic c2 ==> monotonic (`;;` c1 c2)
  #|thm MONOTONIC_WHILE = [e : '?1 -> bool, c : ('?1 -> bool) -> '?1 -> bool] |- monotonic c ==> monotonic (While e c)
  #|thm WHILE_THM = |- ∀ e : 'S -> bool, ∀ c : ('S -> bool) -> 'S -> bool, ∀ q : 'S -> bool, monotonic c ==> (∀ s : 'S, If e (`;;` c (While e c)) q s ==> While e c q s) ∧ (∀ w' : 'S -> bool, (∀ s : 'S, If e (`;;` c (λ q : 'S -> bool, w')) q s ==> w' s) ==> (∀ a : 'S, While e c q a ==> w' a)) ∧ (∀ s : 'S, While e c q s <=> If e (`;;` c (While e c)) q s)
  #|thm WHILE_FIX = |- ∀ e : '?1 -> bool, ∀ c : ('?1 -> bool) -> '?1 -> bool, monotonic c ==> While e c = If e (`;;` c (While e c))
  #|thm correct = |- ∀ p : '?1 -> bool, ∀ c : '?2 -> '?1 -> bool, ∀ q : '?2, correct p c q <=> SUBSET p (c q)
  #|thm CORRECT_PRESTRENGTH = |- ∀ p p' : '?1 -> bool, ∀ c : '?2 -> '?1 -> bool, ∀ q : '?2, SUBSET p p' ∧ correct p' c q ==> correct p c q
  #|thm CORRECT_POSTWEAK = |- ∀ p : '?1 -> bool, ∀ c : ('?2 -> bool) -> '?1 -> bool, ∀ q q' : '?2 -> bool, monotonic c ∧ correct p c q' ∧ SUBSET q' q ==> correct p c q
  #|thm CORRECT_ASSIGN = |- ∀ p : '?1 -> bool, ∀ f : '?1 -> '?1, ∀ q : '?1 -> bool, SUBSET p (o q f) ==> correct p (Assign f) q
  #|thm CORRECT_SEQ = |- ∀ p q r : '?1 -> bool, ∀ c1 c2 : ('?1 -> bool) -> '?1 -> bool, monotonic c1 ∧ correct p c1 r ∧ correct r c2 q ==> correct p (`;;` c1 c2) q
  #|thm CORRECT_ITE = |- ∀ p e : '?1 -> bool, ∀ c1 c2 : ('?1 -> bool) -> '?1 -> bool, ∀ q : '?1 -> bool, correct (INTER p e) c1 q ∧ correct (INTER p (DIFF UNIV['?1] e)) c2 q ==> correct p (Ite e c1 c2) q
  #|thm CORRECT_IF = |- ∀ p e : '?1 -> bool, ∀ c : ('?1 -> bool) -> '?1 -> bool, ∀ q : '?1 -> bool, correct (INTER p e) c q ∧ SUBSET (INTER p (DIFF UNIV['?1] e)) q ==> correct p (If e c) q
  #|thm CORRECT_WHILE = |- ∀ `<<` : 'S -> 'S -> bool, ∀ p : 'S -> bool, ∀ c : ('S -> bool) -> 'S -> bool, ∀ q e invariant : 'S -> bool, monotonic c ∧ WF `<<` ∧ SUBSET p invariant ∧ SUBSET (INTER (DIFF UNIV['S] e) invariant) q ∧ (∀ X : 'S, correct (INTER invariant (INTER e (λ s : 'S, X = s))) c (INTER invariant (λ s : 'S, `<<` s X))) ==> correct p (While e c) q
  #|thm assert_def = |- ∀ p q : 'S -> bool, assert_ p q = q
  #|thm variant_def = |- ∀ `<<` : 'S -> 'S -> bool, ∀ q : 'S -> bool, variant `<<` q = q
  #|thm CORRECT_SEQ_VC = |- ∀ p q r : '?1 -> bool, ∀ c1 c2 : ('?1 -> bool) -> '?1 -> bool, monotonic c1 ∧ correct p c1 r ∧ correct r c2 q ==> correct p (`;;` c1 (`;;` (assert_ r) c2)) q
  #|thm CORRECT_WHILE_VC = |- ∀ `<<` : 'S -> 'S -> bool, ∀ p : 'S -> bool, ∀ c : ('S -> bool) -> 'S -> bool, ∀ q e invariant : 'S -> bool, monotonic c ∧ WF `<<` ∧ SUBSET p invariant ∧ SUBSET (INTER (DIFF UNIV['S] e) invariant) q ∧ (∀ X : 'S, correct (INTER invariant (INTER e (λ s : 'S, X = s))) c (INTER invariant (λ s : 'S, `<<` s X))) ==> correct p (While e (`;;` (assert_ invariant) (`;;` (variant `<<`) c))) q
  #|thm MONOTONIC_ASSERT = [p : '?1 -> bool] |- monotonic (assert_ p)
  #|thm MONOTONIC_VARIANT = [p : '?1 -> '?1 -> bool] |- monotonic (variant p)
  #|thm refines = |- ∀ c1 c2 : '?1 -> '?2 -> bool, refines c2 c1 <=> (∀ q : '?1, SUBSET (c1 q) (c2 q))
  #|thm REFINES_REFL = |- ∀ c : '?1 -> '?2 -> bool, refines c c
  #|thm REFINES_TRANS = |- ∀ c1 c2 c3 : '?1 -> '?2 -> bool, refines c3 c2 ∧ refines c2 c1 ==> refines c3 c1
  #|thm REFINES_CORRECT = [c1 : '?2 -> '?1 -> bool, p : '?1 -> bool, c2 : '?2 -> '?1 -> bool, q : '?2] |- correct p c1 q ∧ refines c2 c1 ==> correct p c2 q
  #|thm REFINES_WHILE = [c' : ('?1 -> bool) -> '?1 -> bool, e : '?1 -> bool, c : ('?1 -> bool) -> '?1 -> bool] |- refines c' c ==> refines (While e c') (While e c)
  #|thm specification = |- ∀ q r : '?1 -> bool, ∀ p : '?2 -> bool, specification (p, q) r = COND (SUBSET q r) p EMPTY['?2]
  #|thm REFINES_SPECIFICATION = [p : '?2 -> bool, c : ('?1 -> bool) -> '?2 -> bool, q : '?1 -> bool] |- refines c (specification (p, q)) ==> correct p c q
  #|
  #|state pair_def assign
  #|state pair_def sequence
  #|state pair_def if_def
  #|state pair_def ite_def
  #|state pair_def while_def
  #|state pair_def monotonic
  #|state pair_def correct
  #|state pair_def assert_def
  #|state pair_def variant_def
  #|state pair_def refines
  #|state pair_def specification
  #|state ind_def while_RULES while_INDUCT while_CASES

///|
fn init {
  @theory.register_interface("Tutorial/Semantics_of_programming_languages_shallow", theory_interface)
}

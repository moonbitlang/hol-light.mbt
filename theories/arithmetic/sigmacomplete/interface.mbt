// Checked-in human-readable theory interface for Arithmetic/sigmacomplete.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/arithmetic/sigmacomplete`.

///|
pub let theory_interface : String =
  #|theory "Arithmetic/sigmacomplete"
  #|
  #|const robinson : form
  #|const complete : (form -> bool) -> bool
  #|const sound : (form -> bool) -> bool
  #|const semcomplete : (form -> bool) -> bool
  #|const generalize : list(num) -> form -> form
  #|const closure : form -> form
  #|
  #|def robinson = `&&` (`!!` 0 (`!!` 1 (`-->` (`===` (Suc (V 0)) (Suc (V 1))) (`===` (V 0) (V 1))))) (`&&` (`!!` 1 (`<->` (Not (`===` (V 1) Z)) (`??` 0 (`===` (V 1) (Suc (V 0)))))) (`&&` (`!!` 1 (`===` (`++` Z (V 1)) (V 1))) (`&&` (`!!` 0 (`!!` 1 (`===` (`++` (Suc (V 0)) (V 1)) (Suc (`++` (V 0) (V 1)))))) (`&&` (`!!` 1 (`===` (`**` Z (V 1)) Z)) (`&&` (`!!` 0 (`!!` 1 (`===` (`**` (Suc (V 0)) (V 1)) (`++` (V 1) (`**` (V 0) (V 1)))))) (`&&` (`!!` 0 (`!!` 1 (`<->` (`<<=` (V 0) (V 1)) (`??` 2 (`===` (`++` (V 0) (V 2)) (V 1)))))) (`!!` 0 (`!!` 1 (`<->` (`<<` (V 0) (V 1)) (`<<=` (Suc (V 0)) (V 1)))))))))))
  #|def complete = (λ _v1 : form -> bool, ∀ p : form, closed p ==> `|--` _v1 p ∨ `|--` _v1 (Not p))
  #|def sound = (λ _v1 : form -> bool, ∀ p : form, `|--` _v1 p ==> arithtrue p)
  #|def semcomplete = (λ _v1 : form -> bool, ∀ p : form, arithtrue p ==> `|--` _v1 p)
  #|def generalize = (λ _v1 : list(num), λ _v2 : form, ITLIST `!!` _v1 _v2)
  #|def closure = (λ _v1 : form, generalize (list_of_set (FV _v1)) _v1)
  #|
  #|thm robinson = |- robinson = `&&` (`!!` 0 (`!!` 1 (`-->` (`===` (Suc (V 0)) (Suc (V 1))) (`===` (V 0) (V 1))))) (`&&` (`!!` 1 (`<->` (Not (`===` (V 1) Z)) (`??` 0 (`===` (V 1) (Suc (V 0)))))) (`&&` (`!!` 1 (`===` (`++` Z (V 1)) (V 1))) (`&&` (`!!` 0 (`!!` 1 (`===` (`++` (Suc (V 0)) (V 1)) (Suc (`++` (V 0) (V 1)))))) (`&&` (`!!` 1 (`===` (`**` Z (V 1)) Z)) (`&&` (`!!` 0 (`!!` 1 (`===` (`**` (Suc (V 0)) (V 1)) (`++` (V 1) (`**` (V 0) (V 1)))))) (`&&` (`!!` 0 (`!!` 1 (`<->` (`<<=` (V 0) (V 1)) (`??` 2 (`===` (`++` (V 0) (V 2)) (V 1)))))) (`!!` 0 (`!!` 1 (`<->` (`<<` (V 0) (V 1)) (`<<=` (Suc (V 0)) (V 1)))))))))))
  #|thm suc_inj = |- `|--` (INSERT robinson EMPTY[form]) (`!!` 0 (`!!` 1 (`-->` (`===` (Suc (V 0)) (Suc (V 1))) (`===` (V 0) (V 1)))))
  #|thm num_cases = |- `|--` (INSERT robinson EMPTY[form]) (`!!` 1 (`<->` (Not (`===` (V 1) Z)) (`??` 0 (`===` (V 1) (Suc (V 0))))))
  #|thm add_0 = |- `|--` (INSERT robinson EMPTY[form]) (`!!` 1 (`===` (`++` Z (V 1)) (V 1)))
  #|thm add_suc = |- `|--` (INSERT robinson EMPTY[form]) (`!!` 0 (`!!` 1 (`===` (`++` (Suc (V 0)) (V 1)) (Suc (`++` (V 0) (V 1))))))
  #|thm mul_0 = |- `|--` (INSERT robinson EMPTY[form]) (`!!` 1 (`===` (`**` Z (V 1)) Z))
  #|thm mul_suc = |- `|--` (INSERT robinson EMPTY[form]) (`!!` 0 (`!!` 1 (`===` (`**` (Suc (V 0)) (V 1)) (`++` (V 1) (`**` (V 0) (V 1))))))
  #|thm le_def = |- `|--` (INSERT robinson EMPTY[form]) (`!!` 0 (`!!` 1 (`<->` (`<<=` (V 0) (V 1)) (`??` 2 (`===` (`++` (V 0) (V 2)) (V 1))))))
  #|thm lt_def = |- `|--` (INSERT robinson EMPTY[form]) (`!!` 0 (`!!` 1 (`<->` (`<<` (V 0) (V 1)) (`<<=` (Suc (V 0)) (V 1)))))
  #|thm suc_inj' = |- ∀ s t : term, `|--` (INSERT robinson EMPTY[form]) (`-->` (`===` (Suc s) (Suc t)) (`===` s t))
  #|thm num_cases' = |- ∀ t : term, ∀ z : num, ¬IN z (FVT t) ==> `|--` (INSERT robinson EMPTY[form]) (`<->` (Not (`===` t Z)) (`??` z (`===` t (Suc (V z)))))
  #|thm add_0' = |- ∀ t : term, `|--` (INSERT robinson EMPTY[form]) (`===` (`++` Z t) t)
  #|thm add_suc' = |- ∀ s t : term, `|--` (INSERT robinson EMPTY[form]) (`===` (`++` (Suc s) t) (Suc (`++` s t)))
  #|thm mul_0' = |- ∀ t : term, `|--` (INSERT robinson EMPTY[form]) (`===` (`**` Z t) Z)
  #|thm mul_suc' = |- ∀ s t : term, `|--` (INSERT robinson EMPTY[form]) (`===` (`**` (Suc s) t) (`++` t (`**` s t)))
  #|thm lt_def' = |- ∀ s t : term, `|--` (INSERT robinson EMPTY[form]) (`<->` (`<<` s t) (`<<=` (Suc s) t))
  #|thm SIGMA1_COMPLETE_ADD = |- ∀ m n : num, `|--` (INSERT robinson EMPTY[form]) (`===` (`++` (numeral m) (numeral n)) (numeral (m + n)))
  #|thm SIGMA1_COMPLETE_MUL = |- ∀ m n : num, `|--` (INSERT robinson EMPTY[form]) (`===` (`**` (numeral m) (numeral n)) (numeral (m * n)))
  #|thm SIGMA1_COMPLETE_TERM = |- ∀ v : num -> num, ∀ t : term, ∀ n : num, FVT t = EMPTY[num] ∧ termval v t = n ==> `|--` (INSERT robinson EMPTY[form]) (`===` t (numeral n))
  #|thm canonize_clauses = [q : form, A : form -> bool, x : num, p : form] |- ((`|--` A True <=> `|--` A (`-->` False False)) ∧ (`|--` A (`-->` True False) <=> `|--` A (`-->` (`-->` False False) False))) ∧ ((`|--` A (Not p) <=> `|--` A (`-->` p False)) ∧ (`|--` A (`-->` (Not p) False) <=> `|--` A (`-->` (`-->` p False) False))) ∧ ((`|--` A (`&&` p q) <=> `|--` A (`-->` (`-->` p (`-->` q False)) False)) ∧ (`|--` A (`-->` (`&&` p q) False) <=> `|--` A (`-->` (`-->` (`-->` p (`-->` q False)) False) False))) ∧ ((`|--` A (`||` p q) <=> `|--` A (Not (`&&` (Not p) (Not q)))) ∧ (`|--` A (`-->` (`||` p q) False) <=> `|--` A (`-->` (Not (`&&` (Not p) (Not q))) False))) ∧ ((`|--` A (`<->` p q) <=> `|--` A (`&&` (`-->` p q) (`-->` q p))) ∧ (`|--` A (`-->` (`<->` p q) False) <=> `|--` A (`-->` (`&&` (`-->` p q) (`-->` q p)) False))) ∧ ((`|--` A (`??` x p) <=> `|--` A (Not (`!!` x (Not p)))) ∧ (`|--` A (`-->` (`??` x p) False) <=> `|--` A (`-->` (Not (`!!` x (Not p))) False))) ∧ (∀ A : form -> bool, ∀ p : form, `|--` A (`-->` (`-->` p False) False) <=> `|--` A p)
  #|thm false_imp = [A : form -> bool, p : form, q : form] |- `|--` A p ∧ `|--` A (`-->` q False) ==> `|--` A (`-->` (`-->` p q) False)
  #|thm true_imp = [A : form -> bool, p : form, q : form] |- `|--` A (`-->` p False) ∨ `|--` A q ==> `|--` A (`-->` p q)
  #|thm suc_inj_eq = |- ∀ s t : term, `|--` (INSERT robinson EMPTY[form]) (`<->` (`===` (Suc s) (Suc t)) (`===` s t))
  #|thm suc_le_eq = |- ∀ s t : term, `|--` (INSERT robinson EMPTY[form]) (`<->` (`<<=` (Suc s) (Suc t)) (`<<=` s t))
  #|thm le_iff_lt = |- ∀ s t : term, `|--` (INSERT robinson EMPTY[form]) (`<->` (`<<=` s t) (`<<` s (Suc t)))
  #|thm suc_lt_eq = |- ∀ s t : term, `|--` (INSERT robinson EMPTY[form]) (`<->` (`<<` (Suc s) (Suc t)) (`<<` s t))
  #|thm not_suc_eq_0 = |- ∀ t : term, `|--` (INSERT robinson EMPTY[form]) (`-->` (`===` (Suc t) Z) False)
  #|thm not_suc_le_0 = |- ∀ t : term, `|--` (INSERT robinson EMPTY[form]) (`-->` (`<<=` (Suc t) Z) False)
  #|thm not_lt_0 = |- ∀ t : term, `|--` (INSERT robinson EMPTY[form]) (`-->` (`<<` t Z) False)
  #|thm add_0_right = |- ∀ n : num, `|--` (INSERT robinson EMPTY[form]) (`===` (`++` (numeral n) Z) (numeral n))
  #|thm ATOM_EQ_FALSE = |- ∀ m n : num, ¬(m = n) ==> `|--` (INSERT robinson EMPTY[form]) (`-->` (`===` (numeral m) (numeral n)) False)
  #|thm ATOM_LE_FALSE = |- ∀ m n : num, n < m ==> `|--` (INSERT robinson EMPTY[form]) (`-->` (`<<=` (numeral m) (numeral n)) False)
  #|thm ATOM_LT_FALSE = |- ∀ m n : num, n <= m ==> `|--` (INSERT robinson EMPTY[form]) (`-->` (`<<` (numeral m) (numeral n)) False)
  #|thm ATOM_EQ_TRUE = |- ∀ m n : num, m = n ==> `|--` (INSERT robinson EMPTY[form]) (`===` (numeral m) (numeral n))
  #|thm ATOM_LE_TRUE = |- ∀ m n : num, m <= n ==> `|--` (INSERT robinson EMPTY[form]) (`<<=` (numeral m) (numeral n))
  #|thm ATOM_LT_TRUE = |- ∀ m n : num, m < n ==> `|--` (INSERT robinson EMPTY[form]) (`<<` (numeral m) (numeral n))
  #|thm FORMSUBST_FORMSUBST_SAME_NONE = |- ∀ s t : term, ∀ x : num, ∀ p : form, FVT t = INSERT x EMPTY[num] ∧ FVT s = EMPTY[num] ==> formsubst (`|=>` x s) (formsubst (`|=>` x t) p) = formsubst (`|=>` x (termsubst (`|=>` x s) t)) p
  #|thm num_cases_rule = |- ∀ p : form, ∀ x : num, `|--` (INSERT robinson EMPTY[form]) (formsubst (`|=>` x Z) p) ∧ `|--` (INSERT robinson EMPTY[form]) (formsubst (`|=>` x (Suc (V x))) p) ==> `|--` (INSERT robinson EMPTY[form]) p
  #|thm SIGMAPI1_COMPLETE = |- ∀ v : num -> num, ∀ p : form, ∀ b : bool, sigmapi b 1 p ∧ closed p ==> (b ∧ holds v p ==> `|--` (INSERT robinson EMPTY[form]) p) ∧ (¬b ∧ ¬holds v p ==> `|--` (INSERT robinson EMPTY[form]) (`-->` p False))
  #|thm G1_ROBINSON = |- ∀ A : form -> bool, definable_by (SIGMA 1) (IMAGE gform A) ∧ consistent A ∧ `|--` A robinson ==> (∃ G : form, PI 1 G ∧ closed G ∧ arithtrue G ∧ ¬`|--` A G ∧ (sound_for (INTER (SIGMA 1) closed) A ==> ¬`|--` A (Not G)))
  #|thm complete = |- ∀ A : form -> bool, complete A <=> (∀ p : form, closed p ==> `|--` A p ∨ `|--` A (Not p))
  #|thm sound = |- ∀ A : form -> bool, sound A <=> (∀ p : form, `|--` A p ==> arithtrue p)
  #|thm semcomplete = |- ∀ A : form -> bool, semcomplete A <=> (∀ p : form, arithtrue p ==> `|--` A p)
  #|thm generalize = |- ∀ vs : list(num), ∀ p : form, generalize vs p = ITLIST `!!` vs p
  #|thm closure = |- ∀ p : form, closure p = generalize (list_of_set (FV p)) p
  #|thm TRUE_GENERALIZE = |- ∀ vs : list(num), ∀ p : form, arithtrue (generalize vs p) <=> arithtrue p
  #|thm PROVABLE_GENERALIZE = |- ∀ A : form -> bool, ∀ p : form, ∀ vs : list(num), `|--` A (generalize vs p) <=> `|--` A p
  #|thm FV_GENERALIZE = |- ∀ p : form, ∀ vs : list(num), FV (generalize vs p) = DIFF (FV p) (set_of_list vs)
  #|thm CLOSED_CLOSURE = |- ∀ p : form, closed (closure p)
  #|thm TRUE_CLOSURE = |- ∀ p : form, arithtrue (closure p) <=> arithtrue p
  #|thm PROVABLE_CLOSURE = |- ∀ A : form -> bool, ∀ p : form, `|--` A (closure p) <=> `|--` A p
  #|thm DEFINABLE_DEFINABLE_BY = |- definable = definable_by (λ x : form, T)
  #|thm DEFINABLE_ONEVAR = [s : num -> bool] |- definable s <=> (∃ p : form, ∃ x : num, FV p = INSERT x EMPTY[num] ∧ (∀ v : num -> num, holds v p <=> IN (v x) s))
  #|thm CLOSED_TRUE_OR_FALSE = |- ∀ p : form, closed p ==> arithtrue p ∨ arithtrue (Not p)
  #|thm SEMCOMPLETE_IMP_COMPLETE = |- ∀ A : form -> bool, semcomplete A ==> complete A
  #|thm SOUND_CLOSED = [A : form -> bool] |- sound A <=> (∀ p : form, closed p ∧ `|--` A p ==> arithtrue p)
  #|thm SOUND_IMP_CONSISTENT = |- ∀ A : form -> bool, sound A ==> consistent A
  #|thm SEMCOMPLETE_SOUND_EQ_CONSISTENT = |- ∀ A : form -> bool, semcomplete A ==> (sound A <=> consistent A)
  #|
  #|state pair_def robinson
  #|state pair_def complete
  #|state pair_def sound
  #|state pair_def semcomplete
  #|state pair_def generalize
  #|state pair_def closure

///|
fn init {
  @theory.register_interface("Arithmetic/sigmacomplete", theory_interface)
}

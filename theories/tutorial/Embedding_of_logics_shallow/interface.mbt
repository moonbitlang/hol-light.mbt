// Checked-in human-readable theory interface for Tutorial/Embedding_of_logics_shallow.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Embedding_of_logics_shallow`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Embedding_of_logics_shallow"
  #|
  #|const False : num -> bool
  #|const True : num -> bool
  #|const Not : (num -> bool) -> num -> bool
  #|const `&&` : (num -> bool) -> (num -> bool) -> num -> bool
  #|const `||` : (num -> bool) -> (num -> bool) -> num -> bool
  #|const `-->` : (num -> bool) -> (num -> bool) -> num -> bool
  #|const `<->` : (num -> bool) -> (num -> bool) -> num -> bool
  #|const forever : (num -> bool) -> num -> bool
  #|const sometime : (num -> bool) -> num -> bool
  #|const next : (num -> '?1) -> num -> '?1
  #|const until : (num -> bool) -> (num -> bool) -> num -> bool
  #|
  #|def False = `@` (λ False : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), False _v1 = (λ t : num, F)) (70, 97, 108, 115, 101)
  #|def True = `@` (λ True : prod(num, prod(num, prod(num, num))) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), True _v1 = (λ t : num, T)) (84, 114, 117, 101)
  #|def Not = `@` (λ Not : prod(num, prod(num, num)) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, num)), ∀ p : num -> bool, Not _v1 p = (λ t : num, ¬p t)) (78, 111, 116)
  #|def `&&` = `@` (λ `&&` : prod(num, num) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, num), ∀ p q : num -> bool, `&&` _v1 p q = (λ t : num, p t ∧ q t)) (38, 38)
  #|def `||` = `@` (λ `||` : prod(num, num) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, num), ∀ p q : num -> bool, `||` _v1 p q = (λ t : num, p t ∨ q t)) (124, 124)
  #|def `-->` = `@` (λ `-->` : prod(num, prod(num, num)) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, num)), ∀ p q : num -> bool, `-->` _v1 p q = (λ t : num, p t ==> q t)) (45, 45, 62)
  #|def `<->` = `@` (λ `<->` : prod(num, prod(num, num)) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, num)), ∀ p q : num -> bool, `<->` _v1 p q = (λ t : num, p t <=> q t)) (60, 45, 62)
  #|def forever = `@` (λ forever : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ p : num -> bool, forever _v1 p = (λ t : num, ∀ t' : num, t <= t' ==> p t')) (102, 111, 114, 101, 118, 101, 114)
  #|def sometime = `@` (λ sometime : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ p : num -> bool, sometime _v1 p = (λ t : num, ∃ t' : num, t <= t' ∧ p t')) (115, 111, 109, 101, 116, 105, 109, 101)
  #|def next['?1] = `@` (λ next : prod(num, prod(num, prod(num, num))) -> (num -> '?1) -> num -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ p : num -> '?1, next _v1 p = (λ t : num, p (t + 1))) (110, 101, 120, 116)
  #|def until = `@` (λ until : prod(num, prod(num, prod(num, prod(num, num)))) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ p q : num -> bool, until _v1 p q = (λ t : num, ∃ t' : num, t <= t' ∧ (∀ t'' : num, t <= t'' ∧ t'' < t' ==> p t'') ∧ q t')) (117, 110, 116, 105, 108)
  #|
  #|thm false_def = |- False = (λ t : num, F)
  #|thm true_def = |- True = (λ t : num, T)
  #|thm not_def = [p : num -> bool] |- Not p = (λ t : num, ¬p t)
  #|thm and_def = [p : num -> bool, q : num -> bool] |- `&&` p q = (λ t : num, p t ∧ q t)
  #|thm or_def = [p : num -> bool, q : num -> bool] |- `||` p q = (λ t : num, p t ∨ q t)
  #|thm imp_def = [p : num -> bool, q : num -> bool] |- `-->` p q = (λ t : num, p t ==> q t)
  #|thm iff_def = [p : num -> bool, q : num -> bool] |- `<->` p q = (λ t : num, p t <=> q t)
  #|thm forever = [p : num -> bool] |- forever p = (λ t : num, ∀ t' : num, t <= t' ==> p t')
  #|thm sometime = [p : num -> bool] |- sometime p = (λ t : num, ∃ t' : num, t <= t' ∧ p t')
  #|thm next = [p : num -> '?1] |- next p = (λ t : num, p (t + 1))
  #|thm until = [p : num -> bool, q : num -> bool] |- until p q = (λ t : num, ∃ t' : num, t <= t' ∧ (∀ t'' : num, t <= t'' ∧ t'' < t' ==> p t'') ∧ q t')
  #|
  #|state pair_def (|- False = `@` (λ False : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), False _v1 = (λ t : num, F)) (70, 97, 108, 115, 101))
  #|state pair_def false_def
  #|state pair_def (|- True = `@` (λ True : prod(num, prod(num, prod(num, num))) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), True _v1 = (λ t : num, T)) (84, 114, 117, 101))
  #|state pair_def true_def
  #|state pair_def (|- Not = `@` (λ Not : prod(num, prod(num, num)) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, num)), ∀ p : num -> bool, Not _v1 p = (λ t : num, ¬p t)) (78, 111, 116))
  #|state pair_def not_def
  #|state pair_def (|- `&&` = `@` (λ `&&` : prod(num, num) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, num), ∀ p q : num -> bool, `&&` _v1 p q = (λ t : num, p t ∧ q t)) (38, 38))
  #|state pair_def and_def
  #|state pair_def (|- `||` = `@` (λ `||` : prod(num, num) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, num), ∀ p q : num -> bool, `||` _v1 p q = (λ t : num, p t ∨ q t)) (124, 124))
  #|state pair_def or_def
  #|state pair_def (|- `-->` = `@` (λ `-->` : prod(num, prod(num, num)) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, num)), ∀ p q : num -> bool, `-->` _v1 p q = (λ t : num, p t ==> q t)) (45, 45, 62))
  #|state pair_def imp_def
  #|state pair_def (|- `<->` = `@` (λ `<->` : prod(num, prod(num, num)) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, num)), ∀ p q : num -> bool, `<->` _v1 p q = (λ t : num, p t <=> q t)) (60, 45, 62))
  #|state pair_def iff_def
  #|state pair_def (|- forever = `@` (λ forever : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ p : num -> bool, forever _v1 p = (λ t : num, ∀ t' : num, t <= t' ==> p t')) (102, 111, 114, 101, 118, 101, 114))
  #|state pair_def forever
  #|state pair_def (|- sometime = `@` (λ sometime : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ p : num -> bool, sometime _v1 p = (λ t : num, ∃ t' : num, t <= t' ∧ p t')) (115, 111, 109, 101, 116, 105, 109, 101))
  #|state pair_def sometime
  #|state pair_def (|- next['?1] = `@` (λ next : prod(num, prod(num, prod(num, num))) -> (num -> '?1) -> num -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ p : num -> '?1, next _v1 p = (λ t : num, p (t + 1))) (110, 101, 120, 116))
  #|state pair_def next
  #|state pair_def (|- until = `@` (λ until : prod(num, prod(num, prod(num, prod(num, num)))) -> (num -> bool) -> (num -> bool) -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ p q : num -> bool, until _v1 p q = (λ t : num, ∃ t' : num, t <= t' ∧ (∀ t'' : num, t <= t'' ∧ t'' < t' ==> p t'') ∧ q t')) (117, 110, 116, 105, 108))
  #|state pair_def until
  #|state spec ["False"] (|- ∃ False : num -> bool, False = (λ t : num, F)) => false_def
  #|state spec ["True"] (|- ∃ True : num -> bool, True = (λ t : num, T)) => true_def
  #|state spec ["Not"] (|- ∃ Not : (num -> bool) -> num -> bool, ∀ p : num -> bool, Not p = (λ t : num, ¬p t)) => (|- ∀ p : num -> bool, Not p = (λ t : num, ¬p t))
  #|state spec ["&&"] (|- ∃ `&&` : (num -> bool) -> (num -> bool) -> num -> bool, ∀ p q : num -> bool, `&&` p q = (λ t : num, p t ∧ q t)) => (|- ∀ p q : num -> bool, `&&` p q = (λ t : num, p t ∧ q t))
  #|state spec ["||"] (|- ∃ `||` : (num -> bool) -> (num -> bool) -> num -> bool, ∀ p q : num -> bool, `||` p q = (λ t : num, p t ∨ q t)) => (|- ∀ p q : num -> bool, `||` p q = (λ t : num, p t ∨ q t))
  #|state spec ["-->"] (|- ∃ `-->` : (num -> bool) -> (num -> bool) -> num -> bool, ∀ p q : num -> bool, `-->` p q = (λ t : num, p t ==> q t)) => (|- ∀ p q : num -> bool, `-->` p q = (λ t : num, p t ==> q t))
  #|state spec ["<->"] (|- ∃ `<->` : (num -> bool) -> (num -> bool) -> num -> bool, ∀ p q : num -> bool, `<->` p q = (λ t : num, p t <=> q t)) => (|- ∀ p q : num -> bool, `<->` p q = (λ t : num, p t <=> q t))
  #|state spec ["forever"] (|- ∃ forever : (num -> bool) -> num -> bool, ∀ p : num -> bool, forever p = (λ t : num, ∀ t' : num, t <= t' ==> p t')) => (|- ∀ p : num -> bool, forever p = (λ t : num, ∀ t' : num, t <= t' ==> p t'))
  #|state spec ["sometime"] (|- ∃ sometime : (num -> bool) -> num -> bool, ∀ p : num -> bool, sometime p = (λ t : num, ∃ t' : num, t <= t' ∧ p t')) => (|- ∀ p : num -> bool, sometime p = (λ t : num, ∃ t' : num, t <= t' ∧ p t'))
  #|state spec ["next"] (|- ∃ next : (num -> '?1) -> num -> '?1, ∀ p : num -> '?1, next p = (λ t : num, p (t + 1))) => (|- ∀ p : num -> '?1, next p = (λ t : num, p (t + 1)))
  #|state spec ["until"] (|- ∃ until : (num -> bool) -> (num -> bool) -> num -> bool, ∀ p q : num -> bool, until p q = (λ t : num, ∃ t' : num, t <= t' ∧ (∀ t'' : num, t <= t'' ∧ t'' < t' ==> p t'') ∧ q t')) => (|- ∀ p q : num -> bool, until p q = (λ t : num, ∃ t' : num, t <= t' ∧ (∀ t'' : num, t <= t'' ∧ t'' < t' ==> p t'') ∧ q t'))

///|
fn init {
  @theory.register_interface("Tutorial/Embedding_of_logics_shallow", theory_interface)
}

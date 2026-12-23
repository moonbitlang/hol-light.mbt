// Checked-in human-readable theory interface for 100/ratcountable.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/ratcountable`.

///|
pub let theory_interface : String =
  #|theory "100/ratcountable"
  #|
  #|const rational : real -> bool
  #|const countable : ('?1 -> bool) -> bool
  #|const denumerable : ('?1 -> bool) -> bool
  #|
  #|def rational = (λ _v1 : real, ∃ p q : num, ¬(q = 0) ∧ real_abs _v1 = real_div (real_of_num p) (real_of_num q))
  #|def countable['?1] = (λ _v1 : '?1 -> bool, `<=_c` _v1 UNIV[num])
  #|def denumerable['?1] = (λ _v1 : '?1 -> bool, `=_c` _v1 UNIV[num])
  #|
  #|thm rational = |- ∀ r : real, rational r <=> (∃ p q : num, ¬(q = 0) ∧ real_abs r = real_div (real_of_num p) (real_of_num q))
  #|thm countable = |- ∀ s : '?1 -> bool, countable s <=> `<=_c` s UNIV[num]
  #|thm COUNTABLE_RATIONALS = |- countable (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (rational x) x))
  #|thm denumerable = |- ∀ s : '?1 -> bool, denumerable s <=> `=_c` s UNIV[num]
  #|thm DENUMERABLE_RATIONALS = |- denumerable (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (rational x) x))
  #|thm DENUMERABLE_RATIONALS_EXPAND = |- ∃ rat : num -> real, (∀ n : num, rational (rat n)) ∧ (∀ x : real, rational x ==> (∃! n : num, x = rat n))
  #|
  #|state pair_def rational
  #|state pair_def countable
  #|state pair_def denumerable

///|
fn init {
  @theory.register_interface("100/ratcountable", theory_interface)
}

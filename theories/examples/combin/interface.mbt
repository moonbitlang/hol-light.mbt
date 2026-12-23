// Checked-in human-readable theory interface for Examples/combin.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/combin`.

///|
pub let theory_interface : String =
  #|theory "Examples/combin"
  #|
  #|type cl/0
  #|
  #|const confluent : ('?1 -> '?1 -> bool) -> bool
  #|const _mk_cl : recspace(bool) -> cl
  #|const _dest_cl : cl -> recspace(bool)
  #|const _g_Examples_combin_1 : cl
  #|const _g_Examples_combin_2 : cl
  #|const _g_Examples_combin_3 : cl -> cl -> cl
  #|const S : cl
  #|const K : cl
  #|const `%` : cl -> cl -> cl
  #|const `-->` : cl -> cl -> bool
  #|const `-||->` : cl -> cl -> bool
  #|const `-->*` : cl -> cl -> bool
  #|const `-||->*` : cl -> cl -> bool
  #|
  #|def confluent['?1] = `@` (λ confluent : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> ('?1 -> '?1 -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ R : '?1 -> '?1 -> bool, confluent _v1 R <=> (∀ x y z : '?1, RTC R x y ∧ RTC R x z ==> (∃ u : '?1, RTC R y u ∧ RTC R z u))) (99, 111, 110, 102, 108, 117, 101, 110, 116)
  #|def _g_Examples_combin_1 = _mk_cl (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_combin_2 = _mk_cl (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_combin_3 = (λ a0 a1 : cl, _mk_cl ((λ a0 a1 : recspace(bool), CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[bool])))) (_dest_cl a0) (_dest_cl a1)))
  #|def S = _g_Examples_combin_1
  #|def K = _g_Examples_combin_2
  #|def `%` = _g_Examples_combin_3
  #|def `-->` = (λ a0 a1 : cl, ∀ `-->'` : cl -> cl -> bool, (∀ a0 a1 : cl, (∃ x y f : cl, a0 = `%` f x ∧ a1 = `%` f y ∧ `-->'` x y) ∨ (∃ f g x : cl, a0 = `%` f x ∧ a1 = `%` g x ∧ `-->'` f g) ∨ (∃ y : cl, a0 = `%` (`%` K a1) y) ∨ (∃ f g x : cl, a0 = `%` (`%` (`%` S f) g) x ∧ a1 = `%` (`%` f x) (`%` g x)) ==> `-->'` a0 a1) ==> `-->'` a0 a1)
  #|def `-||->` = (λ a0 a1 : cl, ∀ `-||->'` : cl -> cl -> bool, (∀ a0 a1 : cl, a1 = a0 ∨ (∃ x y u v : cl, a0 = `%` x u ∧ a1 = `%` y v ∧ `-||->'` x y ∧ `-||->'` u v) ∨ (∃ y : cl, a0 = `%` (`%` K a1) y) ∨ (∃ f g x : cl, a0 = `%` (`%` (`%` S f) g) x ∧ a1 = `%` (`%` f x) (`%` g x)) ==> `-||->'` a0 a1) ==> `-||->'` a0 a1)
  #|def `-->*` = `@` (λ `-->*` : prod(num, prod(num, prod(num, num))) -> cl -> cl -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), `-->*` _v1 = RTC `-->`) (45, 45, 62, 42)
  #|def `-||->*` = `@` (λ `-||->*` : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> cl -> cl -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), `-||->*` _v1 = RTC `-||->`) (45, 124, 124, 45, 62, 42)
  #|
  #|thm confluent = [R : '?1 -> '?1 -> bool] |- confluent R <=> (∀ x y z : '?1, RTC R x y ∧ RTC R x z ==> (∃ u : '?1, RTC R y u ∧ RTC R z u))
  #|thm confluent_diamond_RTC = |- ∀ R : '?1 -> '?1 -> bool, confluent R <=> CR (RTC R)
  #|thm cl_INDUCT = |- ∀ P : cl -> bool, P S ∧ P K ∧ (∀ a0 a1 : cl, P a0 ∧ P a1 ==> P (`%` a0 a1)) ==> (∀ x : cl, P x)
  #|thm cl_RECURSION = |- ∀ f0 f1 : 'Z, ∀ f2 : cl -> cl -> 'Z -> 'Z -> 'Z, ∃ fn_ : cl -> 'Z, fn_ S = f0 ∧ fn_ K = f1 ∧ (∀ a0 a1 : cl, fn_ (`%` a0 a1) = f2 a0 a1 (fn_ a0) (fn_ a1))
  #|thm redn_rules = |- (∀ x y f : cl, `-->` x y ==> `-->` (`%` f x) (`%` f y)) ∧ (∀ f g x : cl, `-->` f g ==> `-->` (`%` f x) (`%` g x)) ∧ (∀ x y : cl, `-->` (`%` (`%` K x) y) x) ∧ (∀ f g x : cl, `-->` (`%` (`%` (`%` S f) g) x) (`%` (`%` f x) (`%` g x)))
  #|thm redn_ind = |- ∀ `-->'` : cl -> cl -> bool, (∀ x y f : cl, `-->'` x y ==> `-->'` (`%` f x) (`%` f y)) ∧ (∀ f g x : cl, `-->'` f g ==> `-->'` (`%` f x) (`%` g x)) ∧ (∀ x y : cl, `-->'` (`%` (`%` K x) y) x) ∧ (∀ f g x : cl, `-->'` (`%` (`%` (`%` S f) g) x) (`%` (`%` f x) (`%` g x))) ==> (∀ a0 a1 : cl, `-->` a0 a1 ==> `-->'` a0 a1)
  #|thm redn_cases = |- ∀ a0 a1 : cl, `-->` a0 a1 <=> (∃ x y f : cl, a0 = `%` f x ∧ a1 = `%` f y ∧ `-->` x y) ∨ (∃ f g x : cl, a0 = `%` f x ∧ a1 = `%` g x ∧ `-->` f g) ∨ (∃ y : cl, a0 = `%` (`%` K a1) y) ∨ (∃ f g x : cl, a0 = `%` (`%` (`%` S f) g) x ∧ a1 = `%` (`%` f x) (`%` g x))
  #|thm predn_rules = |- (∀ x : cl, `-||->` x x) ∧ (∀ x y u v : cl, `-||->` x y ∧ `-||->` u v ==> `-||->` (`%` x u) (`%` y v)) ∧ (∀ x y : cl, `-||->` (`%` (`%` K x) y) x) ∧ (∀ f g x : cl, `-||->` (`%` (`%` (`%` S f) g) x) (`%` (`%` f x) (`%` g x)))
  #|thm predn_ind = |- ∀ `-||->'` : cl -> cl -> bool, (∀ x : cl, `-||->'` x x) ∧ (∀ x y u v : cl, `-||->'` x y ∧ `-||->'` u v ==> `-||->'` (`%` x u) (`%` y v)) ∧ (∀ x y : cl, `-||->'` (`%` (`%` K x) y) x) ∧ (∀ f g x : cl, `-||->'` (`%` (`%` (`%` S f) g) x) (`%` (`%` f x) (`%` g x))) ==> (∀ a0 a1 : cl, `-||->` a0 a1 ==> `-||->'` a0 a1)
  #|thm predn_cases = |- ∀ a0 a1 : cl, `-||->` a0 a1 <=> a1 = a0 ∨ (∃ x y u v : cl, a0 = `%` x u ∧ a1 = `%` y v ∧ `-||->` x y ∧ `-||->` u v) ∨ (∃ y : cl, a0 = `%` (`%` K a1) y) ∨ (∃ f g x : cl, a0 = `%` (`%` (`%` S f) g) x ∧ a1 = `%` (`%` f x) (`%` g x))
  #|thm RTCredn = |- `-->*` = RTC `-->`
  #|thm RTCpredn = |- `-||->*` = RTC `-||->`
  #|thm RTCredn_rules = |- (∀ x y : cl, `-->` x y ==> `-->*` x y) ∧ (∀ x : cl, `-->*` x x) ∧ (∀ x y z : cl, `-->*` x y ∧ `-->*` y z ==> `-->*` x z)
  #|thm RTCredn_ind = |- ∀ P : cl -> cl -> bool, (∀ x y : cl, `-->` x y ==> P x y) ∧ (∀ x : cl, P x x) ∧ (∀ x y z : cl, P x y ∧ P y z ==> P x z) ==> (∀ x y : cl, `-->*` x y ==> P x y)
  #|thm RTCpredn_rules = |- (∀ x y : cl, `-||->` x y ==> `-||->*` x y) ∧ (∀ x : cl, `-||->*` x x) ∧ (∀ x y z : cl, `-||->*` x y ∧ `-||->*` y z ==> `-||->*` x z)
  #|thm RTCpredn_ind = |- ∀ P : cl -> cl -> bool, (∀ x y : cl, `-||->` x y ==> P x y) ∧ (∀ x : cl, P x x) ∧ (∀ x y z : cl, P x y ∧ P y z ==> P x z) ==> (∀ x y : cl, `-||->*` x y ==> P x y)
  #|thm RTCredn_RTCpredn = |- ∀ x y : cl, `-->*` x y ==> `-||->*` x y
  #|thm RTCredn_ap_monotonic = |- ∀ x y : cl, `-->*` x y ==> (∀ z : cl, `-->*` (`%` x z) (`%` y z) ∧ `-->*` (`%` z x) (`%` z y))
  #|thm predn_RTCredn = |- ∀ x y : cl, `-||->` x y ==> `-->*` x y
  #|thm RTCpredn_RTCredn = |- ∀ x y : cl, `-||->*` x y ==> `-->*` x y
  #|thm RTCpredn_EQ_RTCredn = |- `-||->*` = `-->*`
  #|thm Sx_PREDN = |- ∀ x y : cl, `-||->` (`%` S x) y <=> (∃ z : cl, y = `%` S z ∧ `-||->` x z)
  #|thm Kx_PREDN = |- ∀ x y : cl, `-||->` (`%` K x) y <=> (∃ z : cl, y = `%` K z ∧ `-||->` x z)
  #|thm Kxy_PREDN = |- ∀ x y z : cl, `-||->` (`%` (`%` K x) y) z <=> (∃ u v : cl, z = `%` (`%` K u) v ∧ `-||->` x u ∧ `-||->` y v) ∨ z = x
  #|thm Sxy_PREDN = |- ∀ x y z : cl, `-||->` (`%` (`%` S x) y) z <=> (∃ u v : cl, z = `%` (`%` S u) v ∧ `-||->` x u ∧ `-||->` y v)
  #|thm Sxyz_PREDN = |- ∀ w x y z : cl, `-||->` (`%` (`%` (`%` S w) x) y) z <=> (∃ p q r : cl, z = `%` (`%` (`%` S p) q) r ∧ `-||->` w p ∧ `-||->` x q ∧ `-||->` y r) ∨ z = `%` (`%` w y) (`%` x y)
  #|thm predn_diamond_lemma = |- ∀ x y : cl, `-||->` x y ==> (∀ z : cl, `-||->` x z ==> (∃ u : cl, `-||->` y u ∧ `-||->` z u))
  #|thm predn_diamond = |- CR `-||->`
  #|thm confluent_redn = |- confluent `-->`
  #|
  #|state pair_def (|- confluent['?1] = `@` (λ confluent : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> ('?1 -> '?1 -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ R : '?1 -> '?1 -> bool, confluent _v1 R <=> (∀ x y z : '?1, RTC R x y ∧ RTC R x z ==> (∃ u : '?1, RTC R y u ∧ RTC R z u))) (99, 111, 110, 102, 108, 117, 101, 110, 116))
  #|state pair_def confluent
  #|state pair_def (|- _g_Examples_combin_1 = _mk_cl (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_combin_2 = _mk_cl (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_combin_3 = (λ a0 a1 : cl, _mk_cl ((λ a0 a1 : recspace(bool), CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[bool])))) (_dest_cl a0) (_dest_cl a1))))
  #|state pair_def (|- S = _g_Examples_combin_1)
  #|state pair_def (|- K = _g_Examples_combin_2)
  #|state pair_def (|- `%` = _g_Examples_combin_3)
  #|state pair_def (|- `-->*` = `@` (λ `-->*` : prod(num, prod(num, prod(num, num))) -> cl -> cl -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), `-->*` _v1 = RTC `-->`) (45, 45, 62, 42))
  #|state pair_def RTCredn
  #|state pair_def (|- `-||->*` = `@` (λ `-||->*` : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> cl -> cl -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), `-||->*` _v1 = RTC `-||->`) (45, 124, 124, 45, 62, 42))
  #|state pair_def RTCpredn
  #|state spec ["confluent"] (|- ∃ confluent : ('?1 -> '?1 -> bool) -> bool, ∀ R : '?1 -> '?1 -> bool, confluent R <=> (∀ x y z : '?1, RTC R x y ∧ RTC R x z ==> (∃ u : '?1, RTC R y u ∧ RTC R z u))) => (|- ∀ R : '?1 -> '?1 -> bool, confluent R <=> (∀ x y z : '?1, RTC R x y ∧ RTC R x z ==> (∃ u : '?1, RTC R y u ∧ RTC R z u)))
  #|state spec ["-->*"] (|- ∃ `-->*` : cl -> cl -> bool, `-->*` = RTC `-->`) => RTCredn
  #|state spec ["-||->*"] (|- ∃ `-||->*` : cl -> cl -> bool, `-||->*` = RTC `-||->`) => RTCpredn
  #|state ind_store ("cl", 3) cl_INDUCT cl_RECURSION
  #|state ind_def redn_rules redn_ind redn_cases
  #|state ind_def predn_rules predn_ind predn_cases
  #|state ind_type "enum Cl { S; K; `%`(Cl, Cl) }" cl_INDUCT cl_RECURSION
  #|state distinct "cl" (|- ¬(S = K) ∧ (∀ a0' a1' : cl, ¬(S = `%` a0' a1')) ∧ (∀ a0' a1' : cl, ¬(K = `%` a0' a1')))
  #|state injective "cl" (|- ∀ a0 a1 a0' a1' : cl, `%` a0 a1 = `%` a0' a1' <=> a0 = a0' ∧ a1 = a1')

///|
fn init {
  @theory.register_interface("Examples/combin", theory_interface)
}

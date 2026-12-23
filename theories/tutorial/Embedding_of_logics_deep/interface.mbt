// Checked-in human-readable theory interface for Tutorial/Embedding_of_logics_deep.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Embedding_of_logics_deep`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Embedding_of_logics_deep"
  #|
  #|type string/0
  #|type form/0
  #|
  #|const _mk_string : recspace(num) -> string
  #|const _dest_string : string -> recspace(num)
  #|const _g_Tutorial_Embedding_of_logics_deep_1 : num -> string
  #|const String : num -> string
  #|const _mk_form : recspace(list(char)) -> form
  #|const _dest_form : form -> recspace(list(char))
  #|const _g_Tutorial_Embedding_of_logics_deep_2 : form
  #|const _g_Tutorial_Embedding_of_logics_deep_3 : form
  #|const _g_Tutorial_Embedding_of_logics_deep_4 : list(char) -> form
  #|const _g_Tutorial_Embedding_of_logics_deep_5 : form -> form
  #|const _g_Tutorial_Embedding_of_logics_deep_6 : form -> form -> form
  #|const _g_Tutorial_Embedding_of_logics_deep_7 : form -> form -> form
  #|const _g_Tutorial_Embedding_of_logics_deep_8 : form -> form -> form
  #|const _g_Tutorial_Embedding_of_logics_deep_9 : form -> form -> form
  #|const _g_Tutorial_Embedding_of_logics_deep_10 : form -> form
  #|const _g_Tutorial_Embedding_of_logics_deep_11 : form -> form
  #|const False : form
  #|const True : form
  #|const Atom : list(char) -> form
  #|const Not : form -> form
  #|const `&&` : form -> form -> form
  #|const `||` : form -> form -> form
  #|const `-->` : form -> form -> form
  #|const `<->` : form -> form -> form
  #|const Box : form -> form
  #|const Diamond : form -> form
  #|const holds : prod('?1 -> bool, '?1 -> '?1 -> bool) -> (list(char) -> '?1 -> bool) -> form -> '?1 -> bool
  #|const holds_in : prod('?1 -> bool, '?1 -> '?1 -> bool) -> form -> bool
  #|const `|=` : (prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool) -> form -> bool
  #|const S4 : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool
  #|const LTL : prod('?1 -> bool, num -> num -> bool) -> bool
  #|const GL : prod(num -> bool, num -> num -> bool) -> bool
  #|
  #|def _g_Tutorial_Embedding_of_logics_deep_1 = (λ a : num, _mk_string ((λ a : num, CONSTR 0 a (λ n : num, BOTTOM[num])) a))
  #|def String = _g_Tutorial_Embedding_of_logics_deep_1
  #|def _g_Tutorial_Embedding_of_logics_deep_2 = _mk_form (CONSTR 0 (`@` (λ v : list(char), T)) (λ n : num, BOTTOM[list(char)]))
  #|def _g_Tutorial_Embedding_of_logics_deep_3 = _mk_form (CONSTR (SUC 0) (`@` (λ v : list(char), T)) (λ n : num, BOTTOM[list(char)]))
  #|def _g_Tutorial_Embedding_of_logics_deep_4 = (λ a : list(char), _mk_form ((λ a : list(char), CONSTR (SUC (SUC 0)) a (λ n : num, BOTTOM[list(char)])) a))
  #|def _g_Tutorial_Embedding_of_logics_deep_5 = (λ a : form, _mk_form ((λ a : recspace(list(char)), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : list(char), T)) (FCONS a (λ n : num, BOTTOM[list(char)]))) (_dest_form a)))
  #|def _g_Tutorial_Embedding_of_logics_deep_6 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[list(char)])))) (_dest_form a0) (_dest_form a1)))
  #|def _g_Tutorial_Embedding_of_logics_deep_7 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC 0))))) (`@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[list(char)])))) (_dest_form a0) (_dest_form a1)))
  #|def _g_Tutorial_Embedding_of_logics_deep_8 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC (SUC 0)))))) (`@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[list(char)])))) (_dest_form a0) (_dest_form a1)))
  #|def _g_Tutorial_Embedding_of_logics_deep_9 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC (SUC (SUC 0))))))) (`@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[list(char)])))) (_dest_form a0) (_dest_form a1)))
  #|def _g_Tutorial_Embedding_of_logics_deep_10 = (λ a : form, _mk_form ((λ a : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC (SUC (SUC (SUC 0)))))))) (`@` (λ v : list(char), T)) (FCONS a (λ n : num, BOTTOM[list(char)]))) (_dest_form a)))
  #|def _g_Tutorial_Embedding_of_logics_deep_11 = (λ a : form, _mk_form ((λ a : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC (SUC (SUC (SUC (SUC 0))))))))) (`@` (λ v : list(char), T)) (FCONS a (λ n : num, BOTTOM[list(char)]))) (_dest_form a)))
  #|def False = _g_Tutorial_Embedding_of_logics_deep_2
  #|def True = _g_Tutorial_Embedding_of_logics_deep_3
  #|def Atom = _g_Tutorial_Embedding_of_logics_deep_4
  #|def Not = _g_Tutorial_Embedding_of_logics_deep_5
  #|def `&&` = _g_Tutorial_Embedding_of_logics_deep_6
  #|def `||` = _g_Tutorial_Embedding_of_logics_deep_7
  #|def `-->` = _g_Tutorial_Embedding_of_logics_deep_8
  #|def `<->` = _g_Tutorial_Embedding_of_logics_deep_9
  #|def Box = _g_Tutorial_Embedding_of_logics_deep_10
  #|def Diamond = _g_Tutorial_Embedding_of_logics_deep_11
  #|def holds['?1] = `@` (λ holds : prod(num, prod(num, prod(num, prod(num, num)))) -> prod('?1 -> bool, '?1 -> '?1 -> bool) -> (list(char) -> '?1 -> bool) -> form -> '?1 -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, holds _v1 (W, R) V False w <=> F) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, holds _v1 (W, R) V True w <=> T) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ a : list(char), ∀ w : '?1, holds _v1 (W, R) V (Atom a) w <=> V a w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds _v1 (W, R) V (Not p) w <=> ¬holds _v1 (W, R) V p w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds _v1 (W, R) V (`&&` p q) w <=> holds _v1 (W, R) V p w ∧ holds _v1 (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds _v1 (W, R) V (`||` p q) w <=> holds _v1 (W, R) V p w ∨ holds _v1 (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds _v1 (W, R) V (`-->` p q) w <=> holds _v1 (W, R) V p w ==> holds _v1 (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds _v1 (W, R) V (`<->` p q) w <=> holds _v1 (W, R) V p w <=> holds _v1 (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds _v1 (W, R) V (Box p) w <=> (∀ w' : '?1, IN w' W ∧ R w w' ==> holds _v1 (W, R) V p w')) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds _v1 (W, R) V (Diamond p) w <=> (∃ w' : '?1, IN w' W ∧ R w w' ∧ holds _v1 (W, R) V p w'))) (104, 111, 108, 100, 115)
  #|def holds_in['?1] = (λ _v1 : prod('?1 -> bool, '?1 -> '?1 -> bool), λ _v2 : form, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, IN w (FST _v1) ==> holds (FST _v1, SND _v1) V _v2 w)
  #|def `|=`['?1] = (λ _v1 : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool, λ _v2 : form, ∀ f : prod('?1 -> bool, '?1 -> '?1 -> bool), _v1 f ==> holds_in f _v2)
  #|def S4['?1] = (λ _v1 : prod('?1 -> bool, '?1 -> '?1 -> bool), ¬(FST _v1 = EMPTY['?1]) ∧ (∀ x y : '?1, SND _v1 x y ==> IN x (FST _v1) ∧ IN y (FST _v1)) ∧ (∀ x : '?1, IN x (FST _v1) ==> SND _v1 x x) ∧ (∀ x y z : '?1, SND _v1 x y ∧ SND _v1 y z ==> SND _v1 x z))
  #|def LTL['?1] = (λ _v1 : prod('?1 -> bool, num -> num -> bool), FST _v1 = UNIV['?1] ∧ (∀ x y : num, SND _v1 x y <=> x <= y))
  #|def GL = (λ _v1 : prod(num -> bool, num -> num -> bool), ¬(FST _v1 = EMPTY[num]) ∧ (∀ x y : num, SND _v1 x y ==> IN x (FST _v1) ∧ IN y (FST _v1)) ∧ WF (λ x y : num, SND _v1 y x) ∧ (∀ x y z : num, SND _v1 x y ∧ SND _v1 y z ==> SND _v1 x z))
  #|
  #|thm string_INDUCT = |- ∀ P : string -> bool, (∀ a : num, P (String a)) ==> (∀ x : string, P x)
  #|thm string_RECURSION = |- ∀ f : num -> 'Z, ∃ fn_ : string -> 'Z, ∀ a : num, fn_ (String a) = f a
  #|thm form_INDUCT = |- ∀ P : form -> bool, P False ∧ P True ∧ (∀ a : list(char), P (Atom a)) ∧ (∀ a : form, P a ==> P (Not a)) ∧ (∀ a0 a1 : form, P a0 ∧ P a1 ==> P (`&&` a0 a1)) ∧ (∀ a0 a1 : form, P a0 ∧ P a1 ==> P (`||` a0 a1)) ∧ (∀ a0 a1 : form, P a0 ∧ P a1 ==> P (`-->` a0 a1)) ∧ (∀ a0 a1 : form, P a0 ∧ P a1 ==> P (`<->` a0 a1)) ∧ (∀ a : form, P a ==> P (Box a)) ∧ (∀ a : form, P a ==> P (Diamond a)) ==> (∀ x : form, P x)
  #|thm form_RECURSION = |- ∀ f0 f1 : 'Z, ∀ f2 : list(char) -> 'Z, ∀ f3 : form -> 'Z -> 'Z, ∀ f4 f5 f6 f7 : form -> form -> 'Z -> 'Z -> 'Z, ∀ f8 f9 : form -> 'Z -> 'Z, ∃ fn_ : form -> 'Z, fn_ False = f0 ∧ fn_ True = f1 ∧ (∀ a : list(char), fn_ (Atom a) = f2 a) ∧ (∀ a : form, fn_ (Not a) = f3 a (fn_ a)) ∧ (∀ a0 a1 : form, fn_ (`&&` a0 a1) = f4 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a0 a1 : form, fn_ (`||` a0 a1) = f5 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a0 a1 : form, fn_ (`-->` a0 a1) = f6 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a0 a1 : form, fn_ (`<->` a0 a1) = f7 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a : form, fn_ (Box a) = f8 a (fn_ a)) ∧ (∀ a : form, fn_ (Diamond a) = f9 a (fn_ a))
  #|thm holds = [a : list(char), q : form, w : '?1, W : '?1 -> bool, R : '?1 -> '?1 -> bool, V : list(char) -> '?1 -> bool, p : form] |- (holds (W, R) V False w <=> F) ∧ (holds (W, R) V True w <=> T) ∧ (holds (W, R) V (Atom a) w <=> V a w) ∧ (holds (W, R) V (Not p) w <=> ¬holds (W, R) V p w) ∧ (holds (W, R) V (`&&` p q) w <=> holds (W, R) V p w ∧ holds (W, R) V q w) ∧ (holds (W, R) V (`||` p q) w <=> holds (W, R) V p w ∨ holds (W, R) V q w) ∧ (holds (W, R) V (`-->` p q) w <=> holds (W, R) V p w ==> holds (W, R) V q w) ∧ (holds (W, R) V (`<->` p q) w <=> holds (W, R) V p w <=> holds (W, R) V q w) ∧ (holds (W, R) V (Box p) w <=> (∀ w' : '?1, IN w' W ∧ R w w' ==> holds (W, R) V p w')) ∧ (holds (W, R) V (Diamond p) w <=> (∃ w' : '?1, IN w' W ∧ R w w' ∧ holds (W, R) V p w'))
  #|thm holds_in = |- ∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ p : form, holds_in (W, R) p <=> (∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, IN w W ==> holds (W, R) V p w)
  #|thm valid = |- ∀ L : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool, ∀ p : form, `|=` L p <=> (∀ f : prod('?1 -> bool, '?1 -> '?1 -> bool), L f ==> holds_in f p)
  #|thm S4 = |- ∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, S4 (W, R) <=> ¬(W = EMPTY['?1]) ∧ (∀ x y : '?1, R x y ==> IN x W ∧ IN y W) ∧ (∀ x : '?1, IN x W ==> R x x) ∧ (∀ x y z : '?1, R x y ∧ R y z ==> R x z)
  #|thm LTL = |- ∀ W : '?1 -> bool, ∀ R : num -> num -> bool, LTL (W, R) <=> W = UNIV['?1] ∧ (∀ x y : num, R x y <=> x <= y)
  #|thm GL = |- ∀ W : num -> bool, ∀ R : num -> num -> bool, GL (W, R) <=> ¬(W = EMPTY[num]) ∧ (∀ x y : num, R x y ==> IN x W ∧ IN y W) ∧ WF (λ x y : num, R y x) ∧ (∀ x y z : num, R x y ∧ R y z ==> R x z)
  #|thm TAUT_1 = [L : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool] |- `|=` L (Box True)
  #|thm TAUT_2 = [L : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool, A : form, B : form] |- `|=` L (`-->` (Box (`-->` A B)) (`-->` (Box A) (Box B)))
  #|thm TAUT_3 = [L : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool, A : form, B : form] |- `|=` L (`-->` (Diamond (`-->` A B)) (`-->` (Box A) (Diamond B)))
  #|thm TAUT_4 = [L : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool, A : form, B : form] |- `|=` L (`-->` (Box (`-->` A B)) (`-->` (Diamond A) (Diamond B)))
  #|thm TAUT_5 = [L : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool, A : form, B : form] |- `|=` L (`-->` (Box (`&&` A B)) (`&&` (Box A) (Box B)))
  #|thm TAUT_6 = [L : prod('?1 -> bool, '?1 -> '?1 -> bool) -> bool, A : form, B : form] |- `|=` L (`-->` (Diamond (`||` A B)) (`||` (Diamond A) (Diamond B)))
  #|thm HOLDS_FORALL_LEMMA = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, ∀ P : ('W -> bool) -> bool, (∀ A : form, ∀ V : list(char) -> 'W -> bool, P (holds (W, R) V A)) <=> (∀ p : 'W -> bool, P p)
  #|thm MODAL_REFL = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, (∀ w : 'W, IN w W ==> R w w) <=> (∀ A : form, holds_in (W, R) (`-->` (Box A) A))
  #|thm MODAL_TRANS = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, (∀ w w' w'' : 'W, IN w W ∧ IN w' W ∧ IN w'' W ∧ R w w' ∧ R w' w'' ==> R w w'') <=> (∀ A : form, holds_in (W, R) (`-->` (Box A) (Box (Box A))))
  #|thm MODAL_SERIAL = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, (∀ w : 'W, IN w W ==> (∃ w' : 'W, IN w' W ∧ R w w')) <=> (∀ A : form, holds_in (W, R) (`-->` (Box A) (Diamond A)))
  #|thm MODAL_SYM = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, (∀ w w' : 'W, IN w W ∧ IN w' W ∧ R w w' ==> R w' w) <=> (∀ A : form, holds_in (W, R) (`-->` A (Box (Diamond A))))
  #|thm MODAL_WFTRANS = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, (∀ x y z : 'W, IN x W ∧ IN y W ∧ IN z W ∧ R x y ∧ R y z ==> R x z) ∧ WF (λ x y : 'W, IN x W ∧ IN y W ∧ R y x) <=> (∀ A : form, holds_in (W, R) (`-->` (Box (`-->` (Box A) A)) (Box A)))
  #|
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_1 = (λ a : num, _mk_string ((λ a : num, CONSTR 0 a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- String = _g_Tutorial_Embedding_of_logics_deep_1)
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_2 = _mk_form (CONSTR 0 (`@` (λ v : list(char), T)) (λ n : num, BOTTOM[list(char)])))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_3 = _mk_form (CONSTR (SUC 0) (`@` (λ v : list(char), T)) (λ n : num, BOTTOM[list(char)])))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_4 = (λ a : list(char), _mk_form ((λ a : list(char), CONSTR (SUC (SUC 0)) a (λ n : num, BOTTOM[list(char)])) a)))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_5 = (λ a : form, _mk_form ((λ a : recspace(list(char)), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : list(char), T)) (FCONS a (λ n : num, BOTTOM[list(char)]))) (_dest_form a))))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_6 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[list(char)])))) (_dest_form a0) (_dest_form a1))))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_7 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC 0))))) (`@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[list(char)])))) (_dest_form a0) (_dest_form a1))))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_8 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC (SUC 0)))))) (`@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[list(char)])))) (_dest_form a0) (_dest_form a1))))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_9 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC (SUC (SUC 0))))))) (`@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[list(char)])))) (_dest_form a0) (_dest_form a1))))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_10 = (λ a : form, _mk_form ((λ a : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC (SUC (SUC (SUC 0)))))))) (`@` (λ v : list(char), T)) (FCONS a (λ n : num, BOTTOM[list(char)]))) (_dest_form a))))
  #|state pair_def (|- _g_Tutorial_Embedding_of_logics_deep_11 = (λ a : form, _mk_form ((λ a : recspace(list(char)), CONSTR (SUC (SUC (SUC (SUC (SUC (SUC (SUC (SUC (SUC 0))))))))) (`@` (λ v : list(char), T)) (FCONS a (λ n : num, BOTTOM[list(char)]))) (_dest_form a))))
  #|state pair_def (|- False = _g_Tutorial_Embedding_of_logics_deep_2)
  #|state pair_def (|- True = _g_Tutorial_Embedding_of_logics_deep_3)
  #|state pair_def (|- Atom = _g_Tutorial_Embedding_of_logics_deep_4)
  #|state pair_def (|- Not = _g_Tutorial_Embedding_of_logics_deep_5)
  #|state pair_def (|- `&&` = _g_Tutorial_Embedding_of_logics_deep_6)
  #|state pair_def (|- `||` = _g_Tutorial_Embedding_of_logics_deep_7)
  #|state pair_def (|- `-->` = _g_Tutorial_Embedding_of_logics_deep_8)
  #|state pair_def (|- `<->` = _g_Tutorial_Embedding_of_logics_deep_9)
  #|state pair_def (|- Box = _g_Tutorial_Embedding_of_logics_deep_10)
  #|state pair_def (|- Diamond = _g_Tutorial_Embedding_of_logics_deep_11)
  #|state pair_def (|- holds['?1] = `@` (λ holds : prod(num, prod(num, prod(num, prod(num, num)))) -> prod('?1 -> bool, '?1 -> '?1 -> bool) -> (list(char) -> '?1 -> bool) -> form -> '?1 -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, holds _v1 (W, R) V False w <=> F) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, holds _v1 (W, R) V True w <=> T) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ a : list(char), ∀ w : '?1, holds _v1 (W, R) V (Atom a) w <=> V a w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds _v1 (W, R) V (Not p) w <=> ¬holds _v1 (W, R) V p w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds _v1 (W, R) V (`&&` p q) w <=> holds _v1 (W, R) V p w ∧ holds _v1 (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds _v1 (W, R) V (`||` p q) w <=> holds _v1 (W, R) V p w ∨ holds _v1 (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds _v1 (W, R) V (`-->` p q) w <=> holds _v1 (W, R) V p w ==> holds _v1 (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds _v1 (W, R) V (`<->` p q) w <=> holds _v1 (W, R) V p w <=> holds _v1 (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds _v1 (W, R) V (Box p) w <=> (∀ w' : '?1, IN w' W ∧ R w w' ==> holds _v1 (W, R) V p w')) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds _v1 (W, R) V (Diamond p) w <=> (∃ w' : '?1, IN w' W ∧ R w w' ∧ holds _v1 (W, R) V p w'))) (104, 111, 108, 100, 115))
  #|state pair_def holds
  #|state pair_def holds_in
  #|state pair_def valid
  #|state pair_def S4
  #|state pair_def LTL
  #|state pair_def GL
  #|state spec ["holds"] (|- ∃ holds : prod('?1 -> bool, '?1 -> '?1 -> bool) -> (list(char) -> '?1 -> bool) -> form -> '?1 -> bool, (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, holds (W, R) V False w <=> F) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, holds (W, R) V True w <=> T) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ a : list(char), ∀ w : '?1, holds (W, R) V (Atom a) w <=> V a w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds (W, R) V (Not p) w <=> ¬holds (W, R) V p w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds (W, R) V (`&&` p q) w <=> holds (W, R) V p w ∧ holds (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds (W, R) V (`||` p q) w <=> holds (W, R) V p w ∨ holds (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds (W, R) V (`-->` p q) w <=> holds (W, R) V p w ==> holds (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds (W, R) V (`<->` p q) w <=> holds (W, R) V p w <=> holds (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds (W, R) V (Box p) w <=> (∀ w' : '?1, IN w' W ∧ R w w' ==> holds (W, R) V p w')) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds (W, R) V (Diamond p) w <=> (∃ w' : '?1, IN w' W ∧ R w w' ∧ holds (W, R) V p w'))) => (|- (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, holds (W, R) V False w <=> F) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ w : '?1, holds (W, R) V True w <=> T) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ a : list(char), ∀ w : '?1, holds (W, R) V (Atom a) w <=> V a w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds (W, R) V (Not p) w <=> ¬holds (W, R) V p w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds (W, R) V (`&&` p q) w <=> holds (W, R) V p w ∧ holds (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds (W, R) V (`||` p q) w <=> holds (W, R) V p w ∨ holds (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds (W, R) V (`-->` p q) w <=> holds (W, R) V p w ==> holds (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p q : form, ∀ w : '?1, holds (W, R) V (`<->` p q) w <=> holds (W, R) V p w <=> holds (W, R) V q w) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds (W, R) V (Box p) w <=> (∀ w' : '?1, IN w' W ∧ R w w' ==> holds (W, R) V p w')) ∧ (∀ W : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ V : list(char) -> '?1 -> bool, ∀ p : form, ∀ w : '?1, holds (W, R) V (Diamond p) w <=> (∃ w' : '?1, IN w' W ∧ R w w' ∧ holds (W, R) V p w')))
  #|state ind_store ("string", 1) string_INDUCT string_RECURSION
  #|state ind_store ("form", 10) form_INDUCT form_RECURSION
  #|state ind_type "enum String { String(Num) }" string_INDUCT string_RECURSION
  #|state ind_type "enum Form { False; True; Atom(String); Not(Form); `&&`(Form, Form); `||`(Form, Form); `-->`(Form, Form); `<->`(Form, Form); Box(Form); Diamond(Form) }" form_INDUCT form_RECURSION
  #|state distinct "form" (|- ¬(False = True) ∧ (∀ a' : list(char), ¬(False = Atom a')) ∧ (∀ a' : form, ¬(False = Not a')) ∧ (∀ a0' a1' : form, ¬(False = `&&` a0' a1')) ∧ (∀ a0' a1' : form, ¬(False = `||` a0' a1')) ∧ (∀ a0' a1' : form, ¬(False = `-->` a0' a1')) ∧ (∀ a0' a1' : form, ¬(False = `<->` a0' a1')) ∧ (∀ a' : form, ¬(False = Box a')) ∧ (∀ a' : form, ¬(False = Diamond a')) ∧ (∀ a' : list(char), ¬(True = Atom a')) ∧ (∀ a' : form, ¬(True = Not a')) ∧ (∀ a0' a1' : form, ¬(True = `&&` a0' a1')) ∧ (∀ a0' a1' : form, ¬(True = `||` a0' a1')) ∧ (∀ a0' a1' : form, ¬(True = `-->` a0' a1')) ∧ (∀ a0' a1' : form, ¬(True = `<->` a0' a1')) ∧ (∀ a' : form, ¬(True = Box a')) ∧ (∀ a' : form, ¬(True = Diamond a')) ∧ (∀ a : list(char), ∀ a' : form, ¬(Atom a = Not a')) ∧ (∀ a : list(char), ∀ a0' a1' : form, ¬(Atom a = `&&` a0' a1')) ∧ (∀ a : list(char), ∀ a0' a1' : form, ¬(Atom a = `||` a0' a1')) ∧ (∀ a : list(char), ∀ a0' a1' : form, ¬(Atom a = `-->` a0' a1')) ∧ (∀ a : list(char), ∀ a0' a1' : form, ¬(Atom a = `<->` a0' a1')) ∧ (∀ a : list(char), ∀ a' : form, ¬(Atom a = Box a')) ∧ (∀ a : list(char), ∀ a' : form, ¬(Atom a = Diamond a')) ∧ (∀ a a0' a1' : form, ¬(Not a = `&&` a0' a1')) ∧ (∀ a a0' a1' : form, ¬(Not a = `||` a0' a1')) ∧ (∀ a a0' a1' : form, ¬(Not a = `-->` a0' a1')) ∧ (∀ a a0' a1' : form, ¬(Not a = `<->` a0' a1')) ∧ (∀ a a' : form, ¬(Not a = Box a')) ∧ (∀ a a' : form, ¬(Not a = Diamond a')) ∧ (∀ a0 a1 a0' a1' : form, ¬(`&&` a0 a1 = `||` a0' a1')) ∧ (∀ a0 a1 a0' a1' : form, ¬(`&&` a0 a1 = `-->` a0' a1')) ∧ (∀ a0 a1 a0' a1' : form, ¬(`&&` a0 a1 = `<->` a0' a1')) ∧ (∀ a0 a1 a' : form, ¬(`&&` a0 a1 = Box a')) ∧ (∀ a0 a1 a' : form, ¬(`&&` a0 a1 = Diamond a')) ∧ (∀ a0 a1 a0' a1' : form, ¬(`||` a0 a1 = `-->` a0' a1')) ∧ (∀ a0 a1 a0' a1' : form, ¬(`||` a0 a1 = `<->` a0' a1')) ∧ (∀ a0 a1 a' : form, ¬(`||` a0 a1 = Box a')) ∧ (∀ a0 a1 a' : form, ¬(`||` a0 a1 = Diamond a')) ∧ (∀ a0 a1 a0' a1' : form, ¬(`-->` a0 a1 = `<->` a0' a1')) ∧ (∀ a0 a1 a' : form, ¬(`-->` a0 a1 = Box a')) ∧ (∀ a0 a1 a' : form, ¬(`-->` a0 a1 = Diamond a')) ∧ (∀ a0 a1 a' : form, ¬(`<->` a0 a1 = Box a')) ∧ (∀ a0 a1 a' : form, ¬(`<->` a0 a1 = Diamond a')) ∧ (∀ a a' : form, ¬(Box a = Diamond a')))
  #|state injective "string" (|- ∀ a a' : num, String a = String a' <=> a = a')
  #|state injective "form" (|- (∀ a a' : list(char), Atom a = Atom a' <=> a = a') ∧ (∀ a a' : form, Not a = Not a' <=> a = a') ∧ (∀ a0 a1 a0' a1' : form, `&&` a0 a1 = `&&` a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 a1 a0' a1' : form, `||` a0 a1 = `||` a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 a1 a0' a1' : form, `-->` a0 a1 = `-->` a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 a1 a0' a1' : form, `<->` a0 a1 = `<->` a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a a' : form, Box a = Box a' <=> a = a') ∧ (∀ a a' : form, Diamond a = Diamond a' <=> a = a'))

///|
fn init {
  @theory.register_interface("Tutorial/Embedding_of_logics_deep", theory_interface)
}

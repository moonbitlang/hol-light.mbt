// Checked-in human-readable theory interface for Formal_ineqs/lib/ssrfun.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/lib/ssrfun`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/lib/ssrfun"
  #|
  #|const oapp : ('?1 -> '?2) -> '?2 -> option('?1) -> '?2
  #|const odflt : '?1 -> option('?1) -> '?1
  #|const obind : ('?1 -> option('?2)) -> option('?1) -> option('?2)
  #|const omap : ('?1 -> '?2) -> option('?1) -> option('?2)
  #|const pcomp : ('?1 -> option('?2)) -> ('?3 -> option('?1)) -> '?3 -> option('?2)
  #|const injective : ('?1 -> '?2) -> bool
  #|const cancel : ('?1 -> '?2) -> ('?2 -> '?1) -> bool
  #|const pcancel : ('?1 -> '?2) -> ('?2 -> option('?1)) -> bool
  #|const ocancel : ('?1 -> option('?2)) -> ('?2 -> '?1) -> bool
  #|const bijective : ('?1 -> '?2) -> bool
  #|const involutive : ('?1 -> '?1) -> bool
  #|const left_inverse : '?1 -> (real -> real) -> (real -> real -> '?1) -> bool
  #|const right_inverse : '?1 -> (real -> real) -> (real -> real -> '?1) -> bool
  #|const left_injective : ('?1 -> '?2 -> '?3) -> bool
  #|const right_injective : ('?1 -> '?2 -> '?3) -> bool
  #|const right_id : '?1 -> ('?2 -> '?1 -> '?2) -> bool
  #|const left_zero : '?1 -> ('?1 -> '?2 -> '?1) -> bool
  #|const right_commutative : ('?1 -> '?2 -> '?1) -> bool
  #|const left_distributive : ('?1 -> '?2 -> '?1) -> ('?1 -> '?1 -> '?1) -> bool
  #|const right_loop : (real -> real) -> ('?1 -> real -> '?1) -> bool
  #|const rev_right_loop : (real -> real) -> ('?1 -> real -> '?1) -> bool
  #|const left_id : '?1 -> ('?1 -> '?2 -> '?2) -> bool
  #|const right_zero : '?1 -> ('?2 -> '?1 -> '?1) -> bool
  #|const left_commutative : ('?1 -> '?2 -> '?2) -> bool
  #|const right_distributive : ('?1 -> '?2 -> '?2) -> ('?2 -> '?2 -> '?2) -> bool
  #|const left_loop : (real -> real) -> (real -> '?1 -> '?1) -> bool
  #|const rev_left_loop : (real -> real) -> (real -> '?1 -> '?1) -> bool
  #|const self_inverse : '?1 -> ('?2 -> '?2 -> '?1) -> bool
  #|const commutative : ('?1 -> '?1 -> '?2) -> bool
  #|const idempotent : ('?1 -> '?1 -> '?1) -> bool
  #|const associative : ('?1 -> '?1 -> '?1) -> bool
  #|
  #|def oapp['?1, '?2] = `@` (λ oapp : prod(num, prod(num, prod(num, num))) -> ('?1 -> '?2) -> '?2 -> option('?1) -> '?2, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ f : '?1 -> '?2, ∀ x : '?2, ∀ y : '?1, oapp _v1 f x (SOME y) = f y) ∧ (∀ f : '?1 -> '?2, ∀ x : '?2, oapp _v1 f x NONE['?1] = x)) (111, 97, 112, 112)
  #|def odflt['?1] = oapp I['?1]
  #|def obind['?1, '?2] = (λ _v1 : '?1 -> option('?2), oapp _v1 NONE['?2])
  #|def omap['?1, '?2] = (λ _v1 : '?1 -> '?2, obind (λ x : '?1, SOME (_v1 x)))
  #|def pcomp['?1, '?2, '?3] = (λ _v1 : '?1 -> option('?2), λ _v2 : '?3 -> option('?1), λ _v3 : '?3, obind _v1 (_v2 _v3))
  #|def injective['?1, '?2] = (λ _v1 : '?1 -> '?2, ∀ x1 x2 : '?1, _v1 x1 = _v1 x2 ==> x1 = x2)
  #|def cancel['?1, '?2] = (λ _v1 : '?1 -> '?2, λ _v2 : '?2 -> '?1, ∀ x : '?1, _v2 (_v1 x) = x)
  #|def pcancel['?1, '?2] = (λ _v1 : '?1 -> '?2, λ _v2 : '?2 -> option('?1), ∀ x : '?1, _v2 (_v1 x) = SOME x)
  #|def ocancel['?1, '?2] = (λ _v1 : '?1 -> option('?2), λ _v2 : '?2 -> '?1, ∀ x : '?1, oapp _v2 x (_v1 x) = x)
  #|def bijective['?1, '?2] = (λ _v1 : '?1 -> '?2, ∃ g : '?2 -> '?1, cancel _v1 g ∧ cancel g _v1)
  #|def involutive['?1] = (λ _v1 : '?1 -> '?1, cancel _v1 _v1)
  #|def left_inverse['?1] = (λ _v1 : '?1, λ _v2 : real -> real, λ _v3 : real -> real -> '?1, ∀ x : real, _v3 (_v2 x) x = _v1)
  #|def right_inverse['?1] = (λ _v1 : '?1, λ _v2 : real -> real, λ _v3 : real -> real -> '?1, ∀ x : real, _v3 x (_v2 x) = _v1)
  #|def left_injective['?1, '?2, '?3] = (λ _v1 : '?1 -> '?2 -> '?3, ∀ x : '?2, injective (λ y : '?1, _v1 y x))
  #|def right_injective['?1, '?2, '?3] = (λ _v1 : '?1 -> '?2 -> '?3, ∀ y : '?1, injective (_v1 y))
  #|def right_id['?1, '?2] = (λ _v1 : '?1, λ _v2 : '?2 -> '?1 -> '?2, ∀ x : '?2, _v2 x _v1 = x)
  #|def left_zero['?1, '?2] = (λ _v1 : '?1, λ _v2 : '?1 -> '?2 -> '?1, ∀ x : '?2, _v2 _v1 x = _v1)
  #|def right_commutative['?1, '?2] = (λ _v1 : '?1 -> '?2 -> '?1, ∀ x : '?1, ∀ y z : '?2, _v1 (_v1 x y) z = _v1 (_v1 x z) y)
  #|def left_distributive['?1, '?2] = (λ _v1 : '?1 -> '?2 -> '?1, λ _v2 : '?1 -> '?1 -> '?1, ∀ x y : '?1, ∀ z : '?2, _v1 (_v2 x y) z = _v2 (_v1 x z) (_v1 y z))
  #|def right_loop['?1] = (λ _v1 : real -> real, λ _v2 : '?1 -> real -> '?1, ∀ y : real, cancel (λ x : '?1, _v2 x y) (λ x : '?1, _v2 x (_v1 y)))
  #|def rev_right_loop['?1] = (λ _v1 : real -> real, λ _v2 : '?1 -> real -> '?1, ∀ y : real, cancel (λ x : '?1, _v2 x (_v1 y)) (λ x : '?1, _v2 x y))
  #|def left_id['?1, '?2] = (λ _v1 : '?1, λ _v2 : '?1 -> '?2 -> '?2, ∀ x : '?2, _v2 _v1 x = x)
  #|def right_zero['?1, '?2] = (λ _v1 : '?1, λ _v2 : '?2 -> '?1 -> '?1, ∀ x : '?2, _v2 x _v1 = _v1)
  #|def left_commutative['?1, '?2] = (λ _v1 : '?1 -> '?2 -> '?2, ∀ x y : '?1, ∀ z : '?2, _v1 x (_v1 y z) = _v1 y (_v1 x z))
  #|def right_distributive['?1, '?2] = (λ _v1 : '?1 -> '?2 -> '?2, λ _v2 : '?2 -> '?2 -> '?2, ∀ x : '?1, ∀ y z : '?2, _v1 x (_v2 y z) = _v2 (_v1 x y) (_v1 x z))
  #|def left_loop['?1] = (λ _v1 : real -> real, λ _v2 : real -> '?1 -> '?1, ∀ x : real, cancel (_v2 x) (_v2 (_v1 x)))
  #|def rev_left_loop['?1] = (λ _v1 : real -> real, λ _v2 : real -> '?1 -> '?1, ∀ x : real, cancel (_v2 (_v1 x)) (_v2 x))
  #|def self_inverse['?1, '?2] = (λ _v1 : '?1, λ _v2 : '?2 -> '?2 -> '?1, ∀ x : '?2, _v2 x x = _v1)
  #|def commutative['?1, '?2] = (λ _v1 : '?1 -> '?1 -> '?2, ∀ x y : '?1, _v1 x y = _v1 y x)
  #|def idempotent['?1] = (λ _v1 : '?1 -> '?1 -> '?1, ∀ x : '?1, _v1 x x = x)
  #|def associative['?1] = (λ _v1 : '?1 -> '?1 -> '?1, ∀ x y z : '?1, _v1 x (_v1 y z) = _v1 (_v1 x y) z)
  #|
  #|thm oapp = |- ∀ f : '?1 -> '?2, ∀ x : '?2, ∀ y : '?1, oapp f x (SOME y) = f y ∧ oapp f x NONE['?1] = x
  #|thm odflt = |- odflt['?1] = oapp I['?1]
  #|thm obind = |- ∀ f : '?1 -> option('?2), obind f = oapp f NONE['?2]
  #|thm omap = |- ∀ f : '?1 -> '?2, omap f = obind (λ x : '?1, SOME (f x))
  #|thm pcomp = |- ∀ f : '?1 -> option('?2), ∀ g : '?3 -> option('?1), ∀ x : '?3, pcomp f g x = obind f (g x)
  #|thm odflt_alt = |- ∀ x : '?1, (∀ y : '?1, odflt x (SOME y) = y) ∧ odflt x NONE['?1] = x
  #|thm obind_alt = |- ∀ f : '?1 -> option('?2), obind f NONE['?1] = NONE['?2] ∧ (∀ x : '?1, obind f (SOME x) = f x)
  #|thm omap_alt = |- ∀ f : '?1 -> '?2, omap f NONE['?1] = NONE['?2] ∧ (∀ x : '?1, omap f (SOME x) = SOME (f x))
  #|thm eq_sym = |- ∀ x y : '?1, x = y ==> y = x
  #|thm eq_trans = |- ∀ x y z : '?1, x = y ==> y = z ==> x = z
  #|thm f_equal = |- ∀ f : '?1 -> '?2, ∀ x y : '?1, x = y ==> f x = f y
  #|thm f_equal2 = |- ∀ f : '?1 -> '?2 -> '?3, ∀ x1 y1 : '?1, ∀ x2 y2 : '?2, x1 = y1 ==> x2 = y2 ==> f x1 x2 = f y1 y2
  #|thm erefl = |- ∀ x y : '?1, x = y ==> y = x
  #|thm esym = |- ∀ x y : '?1, x = y ==> y = x
  #|thm etrans = |- ∀ x y z : '?1, x = y ==> y = z ==> x = z
  #|thm congr1 = |- ∀ f : '?1 -> '?2, ∀ x y : '?1, x = y ==> f x = f y
  #|thm congr2 = |- ∀ f : '?1 -> '?2 -> '?3, ∀ x1 y1 : '?1, ∀ x2 y2 : '?2, x1 = y1 ==> x2 = y2 ==> f x1 x2 = f y1 y2
  #|thm eq_ext = |- ∀ f g : '?1 -> '?2, (∀ x : '?1, f x = g x) <=> f = g
  #|thm injective = |- ∀ f : '?1 -> '?2, injective f <=> (∀ x1 x2 : '?1, f x1 = f x2 ==> x1 = x2)
  #|thm cancel = |- ∀ g : '?1 -> '?2, ∀ f : '?2 -> '?1, cancel f g <=> (∀ x : '?2, g (f x) = x)
  #|thm pcancel = |- ∀ g : '?1 -> option('?2), ∀ f : '?2 -> '?1, pcancel f g <=> (∀ x : '?2, g (f x) = SOME x)
  #|thm ocancel = |- ∀ h : '?1 -> '?2, ∀ g : '?2 -> option('?1), ocancel g h <=> (∀ x : '?2, oapp h x (g x) = x)
  #|thm can_pcan = [f : 'A -> 'R] |- ∀ g : 'R -> 'A, cancel f g ==> pcancel f (λ y : 'R, SOME (g y))
  #|thm pcan_inj = [f : 'A -> 'R] |- ∀ g : 'R -> option('A), pcancel f g ==> injective f
  #|thm can_inj = [f : 'A -> 'R] |- ∀ g : 'R -> 'A, cancel f g ==> injective f
  #|thm canLR = [f : 'A -> 'R] |- ∀ g : 'R -> 'A, ∀ x : 'R, ∀ y : 'A, cancel f g ==> x = f y ==> g x = y
  #|thm canRL = [f : 'A -> 'R] |- ∀ g : 'R -> 'A, ∀ x : 'A, ∀ y : 'R, cancel f g ==> f x = y ==> x = g y
  #|thm `can_pcan#v1` = |- ∀ f : 'A -> 'R, ∀ g : 'R -> 'A, cancel f g ==> pcancel f (λ y : 'R, SOME (g y))
  #|thm `pcan_inj#v1` = |- ∀ f : 'A -> 'R, ∀ g : 'R -> option('A), pcancel f g ==> injective f
  #|thm `can_inj#v1` = |- ∀ f : 'A -> 'R, ∀ g : 'R -> 'A, cancel f g ==> injective f
  #|thm `canLR#v1` = |- ∀ f : 'A -> 'R, ∀ g : 'R -> 'A, ∀ x : 'R, ∀ y : 'A, cancel f g ==> x = f y ==> g x = y
  #|thm `canRL#v1` = |- ∀ f : 'A -> 'R, ∀ g : 'R -> 'A, ∀ x : 'A, ∀ y : 'R, cancel f g ==> f x = y ==> x = g y
  #|thm some_inj = |- injective SOME['?1]
  #|thm inj_id = |- injective I['?1]
  #|thm inj_can_sym = [f : 'B -> 'A] |- ∀ f' : 'A -> 'B, cancel f f' ==> injective f' ==> cancel f' f
  #|thm inj_comp = [f : 'B -> 'A, h : 'C -> 'B] |- injective f ==> injective h ==> injective (o f h)
  #|thm can_comp = [f : 'B -> 'A, h : 'C -> 'B] |- ∀ f' : 'A -> 'B, ∀ h' : 'B -> 'C, cancel f f' ==> cancel h h' ==> cancel (o f h) (o h' f')
  #|thm pcan_pcomp = [f : 'B -> 'A, h : 'C -> 'B] |- ∀ f' : 'A -> option('B), ∀ h' : 'B -> option('C), pcancel f f' ==> pcancel h h' ==> pcancel (o f h) (pcomp h' f')
  #|thm eq_inj = [f : 'B -> 'A, g : 'B -> 'A] |- injective f ==> (∀ x : 'B, f x = g x) ==> injective g
  #|thm eq_can = [f : 'B -> 'A, g : 'B -> 'A] |- ∀ f' g' : 'A -> 'B, cancel f f' ==> (∀ x : 'B, f x = g x) ==> (∀ x : 'A, f' x = g' x) ==> cancel g g'
  #|thm inj_can_eq = [f : 'B -> 'A, g : 'B -> 'A] |- ∀ f' : 'A -> 'B, cancel f f' ==> injective f' ==> cancel g f' ==> f = g
  #|thm `inj_id#v1` = |- injective I['?1]
  #|thm `inj_can_sym#v1` = |- ∀ f : 'B -> 'A, ∀ f' : 'A -> 'B, cancel f f' ==> injective f' ==> cancel f' f
  #|thm `inj_comp#v1` = |- ∀ f : 'B -> 'A, ∀ h : 'C -> 'B, injective f ==> injective h ==> injective (o f h)
  #|thm `can_comp#v1` = |- ∀ f : 'B -> 'A, ∀ h : 'C -> 'B, ∀ f' : 'A -> 'B, ∀ h' : 'B -> 'C, cancel f f' ==> cancel h h' ==> cancel (o f h) (o h' f')
  #|thm `pcan_pcomp#v1` = |- ∀ f : 'B -> 'A, ∀ h : 'C -> 'B, ∀ f' : 'A -> option('B), ∀ h' : 'B -> option('C), pcancel f f' ==> pcancel h h' ==> pcancel (o f h) (pcomp h' f')
  #|thm `eq_inj#v1` = |- ∀ f g : 'B -> 'A, injective f ==> (∀ x : 'B, f x = g x) ==> injective g
  #|thm `eq_can#v1` = |- ∀ f g : 'B -> 'A, ∀ f' g' : 'A -> 'B, cancel f f' ==> (∀ x : 'B, f x = g x) ==> (∀ x : 'A, f' x = g' x) ==> cancel g g'
  #|thm `inj_can_eq#v1` = |- ∀ f g : 'B -> 'A, ∀ f' : 'A -> 'B, cancel f f' ==> injective f' ==> cancel g f' ==> f = g
  #|thm bijective = |- ∀ f : '?1 -> '?2, bijective f <=> (∃ g : '?2 -> '?1, cancel f g ∧ cancel g f)
  #|thm bij_inj = [f : 'B -> 'A] bijective f |- injective f
  #|thm bij_can_sym = [f : 'B -> 'A] bijective f |- ∀ f' : 'A -> 'B, cancel f' f <=> cancel f f'
  #|thm bij_can_eq = [f : 'B -> 'A] bijective f |- ∀ f' f'' : 'A -> 'B, cancel f f' ==> cancel f f'' ==> f' = f''
  #|thm `bij_inj#v1` = |- ∀ f : 'B -> 'A, bijective f ==> injective f
  #|thm `bij_can_sym#v1` = |- ∀ f : 'B -> 'A, bijective f ==> (∀ f' : 'A -> 'B, cancel f' f <=> cancel f f')
  #|thm `bij_can_eq#v1` = |- ∀ f : 'B -> 'A, bijective f ==> (∀ f' f'' : 'A -> 'B, cancel f f' ==> cancel f f'' ==> f' = f'')
  #|thm eq_bij = [f : 'BB -> 'AA] |- bijective f ==> (∀ g : 'BB -> 'AA, (∀ x : 'BB, f x = g x) ==> bijective g)
  #|thm bij_comp = [f : 'BB -> 'AA, h : 'CC -> 'BB] |- bijective f ==> bijective h ==> bijective (o f h)
  #|thm bij_can_bij = [f : 'BB -> 'AA] |- bijective f ==> (∀ f' : 'AA -> 'BB, cancel f f' ==> bijective f')
  #|thm `eq_bij#v1` = |- ∀ f : 'BB -> 'AA, bijective f ==> (∀ g : 'BB -> 'AA, (∀ x : 'BB, f x = g x) ==> bijective g)
  #|thm `bij_comp#v1` = |- ∀ f : 'BB -> 'AA, ∀ h : 'CC -> 'BB, bijective f ==> bijective h ==> bijective (o f h)
  #|thm `bij_can_bij#v1` = |- ∀ f : 'BB -> 'AA, bijective f ==> (∀ f' : 'AA -> 'BB, cancel f f' ==> bijective f')
  #|thm involutive = |- ∀ f : '?1 -> '?1, involutive f <=> cancel f f
  #|thm inv_inj = [f : 'A -> 'A] involutive f |- injective f
  #|thm inv_bij = [f : 'A -> 'A] involutive f |- bijective f
  #|thm `inv_inj#v1` = |- ∀ f : 'A -> 'A, involutive f ==> injective f
  #|thm `inv_bij#v1` = |- ∀ f : 'A -> 'A, involutive f ==> bijective f
  #|thm left_inverse = |- ∀ op : real -> real -> '?1, ∀ e : '?1, left_inverse e real_inv op <=> (∀ x : real, op (real_inv x) x = e)
  #|thm right_inverse = |- ∀ op : real -> real -> '?1, ∀ e : '?1, right_inverse e real_inv op <=> (∀ x : real, op x (real_inv x) = e)
  #|thm left_injective = |- ∀ op : '?1 -> '?2 -> '?3, left_injective op <=> (∀ x : '?2, injective (λ y : '?1, op y x))
  #|thm right_injective = |- ∀ op : '?1 -> '?2 -> '?3, right_injective op <=> (∀ y : '?1, injective (op y))
  #|thm right_id = |- ∀ op : '?1 -> '?2 -> '?1, ∀ e : '?2, right_id e op <=> (∀ x : '?1, op x e = x)
  #|thm left_zero = |- ∀ op : '?1 -> '?2 -> '?1, ∀ z : '?1, left_zero z op <=> (∀ x : '?2, op z x = z)
  #|thm right_commutative = |- ∀ op : '?1 -> '?2 -> '?1, right_commutative op <=> (∀ x : '?1, ∀ y z : '?2, op (op x y) z = op (op x z) y)
  #|thm left_distributive = |- ∀ add : '?1 -> '?1 -> '?1, ∀ op : '?1 -> '?2 -> '?1, left_distributive op add <=> (∀ x y : '?1, ∀ z : '?2, op (add x y) z = add (op x z) (op y z))
  #|thm right_loop = |- ∀ op : '?1 -> real -> '?1, right_loop real_inv op <=> (∀ y : real, cancel (λ x : '?1, op x y) (λ x : '?1, op x (real_inv y)))
  #|thm rev_right_loop = |- ∀ op : '?1 -> real -> '?1, rev_right_loop real_inv op <=> (∀ y : real, cancel (λ x : '?1, op x (real_inv y)) (λ x : '?1, op x y))
  #|thm left_id = |- ∀ op : '?1 -> '?2 -> '?2, ∀ e : '?1, left_id e op <=> (∀ x : '?2, op e x = x)
  #|thm right_zero = |- ∀ op : '?1 -> '?2 -> '?2, ∀ z : '?2, right_zero z op <=> (∀ x : '?1, op x z = z)
  #|thm left_commutative = |- ∀ op : '?1 -> '?2 -> '?2, left_commutative op <=> (∀ x y : '?1, ∀ z : '?2, op x (op y z) = op y (op x z))
  #|thm right_distributive = |- ∀ add : '?1 -> '?1 -> '?1, ∀ op : '?2 -> '?1 -> '?1, right_distributive op add <=> (∀ x : '?2, ∀ y z : '?1, op x (add y z) = add (op x y) (op x z))
  #|thm left_loop = |- ∀ op : real -> '?1 -> '?1, left_loop real_inv op <=> (∀ x : real, cancel (op x) (op (real_inv x)))
  #|thm rev_left_loop = |- ∀ op : real -> '?1 -> '?1, rev_left_loop real_inv op <=> (∀ x : real, cancel (op (real_inv x)) (op x))
  #|thm self_inverse = |- ∀ op : '?1 -> '?1 -> '?2, ∀ e : '?2, self_inverse e op <=> (∀ x : '?1, op x x = e)
  #|thm commutative = |- ∀ op : '?1 -> '?1 -> '?2, commutative op <=> (∀ x y : '?1, op x y = op y x)
  #|thm idempotent = |- ∀ op : '?1 -> '?1 -> '?1, idempotent op <=> (∀ x : '?1, op x x = x)
  #|thm associative = |- ∀ op : '?1 -> '?1 -> '?1, associative op <=> (∀ x y z : '?1, op x (op y z) = op (op x y) z)
  #|
  #|state pair_def (|- oapp['?1, '?2] = `@` (λ oapp : prod(num, prod(num, prod(num, num))) -> ('?1 -> '?2) -> '?2 -> option('?1) -> '?2, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ f : '?1 -> '?2, ∀ x : '?2, ∀ y : '?1, oapp _v1 f x (SOME y) = f y) ∧ (∀ f : '?1 -> '?2, ∀ x : '?2, oapp _v1 f x NONE['?1] = x)) (111, 97, 112, 112))
  #|state pair_def oapp
  #|state pair_def odflt
  #|state pair_def obind
  #|state pair_def omap
  #|state pair_def pcomp
  #|state pair_def injective
  #|state pair_def cancel
  #|state pair_def pcancel
  #|state pair_def ocancel
  #|state pair_def bijective
  #|state pair_def involutive
  #|state pair_def left_inverse
  #|state pair_def right_inverse
  #|state pair_def left_injective
  #|state pair_def right_injective
  #|state pair_def right_id
  #|state pair_def left_zero
  #|state pair_def right_commutative
  #|state pair_def left_distributive
  #|state pair_def right_loop
  #|state pair_def rev_right_loop
  #|state pair_def left_id
  #|state pair_def right_zero
  #|state pair_def left_commutative
  #|state pair_def right_distributive
  #|state pair_def left_loop
  #|state pair_def rev_left_loop
  #|state pair_def self_inverse
  #|state pair_def commutative
  #|state pair_def idempotent
  #|state pair_def associative
  #|state spec ["oapp"] (|- ∃ oapp : ('?1 -> '?2) -> '?2 -> option('?1) -> '?2, (∀ f : '?1 -> '?2, ∀ x : '?2, ∀ y : '?1, oapp f x (SOME y) = f y) ∧ (∀ f : '?1 -> '?2, ∀ x : '?2, oapp f x NONE['?1] = x)) => (|- (∀ f : '?1 -> '?2, ∀ x : '?2, ∀ y : '?1, oapp f x (SOME y) = f y) ∧ (∀ f : '?1 -> '?2, ∀ x : '?2, oapp f x NONE['?1] = x))

///|
fn init {
  @theory.register_interface("Formal_ineqs/lib/ssrfun", theory_interface)
}

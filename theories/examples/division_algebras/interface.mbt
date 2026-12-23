// Checked-in human-readable theory interface for Examples/division_algebras.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/division_algebras`.

///|
pub let theory_interface : String =
  #|theory "Examples/division_algebras"
  #|
  #|thm DIVISION_ALGEBRA = |- ∀ m : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N), bilinear m ∧ (∀ x y : cart(real, 'N), m x y = vec['N] 0 ==> x = vec['N] 0 ∨ y = vec['N] 0) ==> dimindex UNIV['N] = 1 ∨ EVEN (dimindex UNIV['N])
  #|thm COMMUTATIVE_DIVISION_ALGEBRA_GEN = |- ∀ m : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N), ∀ s : cart(real, 'N) -> bool, bilinear m ∧ subspace s ∧ (∀ x y : cart(real, 'N), m x y = vec['N] 0 ==> x = vec['N] 0 ∨ y = vec['N] 0) ∧ (∀ x y : cart(real, 'N), IN x s ∧ IN y s ==> IN (m x y) s ∧ m x y = m y x) ==> dim s <= 2
  #|thm COMMUTATIVE_DIVISION_ALGEBRA = |- ∀ m : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N), bilinear m ∧ (∀ x y : cart(real, 'N), m x y = m y x) ∧ (∀ x y : cart(real, 'N), m x y = vec['N] 0 ==> x = vec['N] 0 ∨ y = vec['N] 0) ==> IN (dimindex UNIV['N]) (INSERT 1 (INSERT 2 EMPTY[num]))
  #|thm ALTERNATIVE_DIVISION_ALGEBRA_HAS_IDENTITY = |- ∀ m : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N), bilinear m ∧ (∀ x y : cart(real, 'N), m (m x x) y = m x (m x y)) ∧ (∀ x y : cart(real, 'N), m (m x y) y = m x (m y y)) ∧ (∀ x y : cart(real, 'N), m x y = vec['N] 0 ==> x = vec['N] 0 ∨ y = vec['N] 0) ==> (∃ e : cart(real, 'N), (∀ x : cart(real, 'N), m e x = x) ∧ (∀ x : cart(real, 'N), m x e = x))
  #|thm ASSOCIATIVE_DIVISION_ALGEBRA_HAS_IDENTITY = |- ∀ m : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N), bilinear m ∧ (∀ x y z : cart(real, 'N), m (m x y) z = m x (m y z)) ∧ (∀ x y : cart(real, 'N), m x y = vec['N] 0 ==> x = vec['N] 0 ∨ y = vec['N] 0) ==> (∃ e : cart(real, 'N), (∀ x : cart(real, 'N), m e x = x) ∧ (∀ x : cart(real, 'N), m x e = x))
  #|thm ALTERNATIVE_DIVISION_ALGEBRA_IS_QUADRATIC = |- ∀ m : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N), bilinear m ∧ (∀ x y : cart(real, 'N), m (m x x) y = m x (m x y)) ∧ (∀ x y : cart(real, 'N), m (m x y) y = m x (m y y)) ∧ (∀ x y : cart(real, 'N), m x y = vec['N] 0 ==> x = vec['N] 0 ∨ y = vec['N] 0) ==> (∃ e : cart(real, 'N), (∀ x : cart(real, 'N), m e x = x) ∧ (∀ x : cart(real, 'N), m x e = x) ∧ (∀ x : cart(real, 'N), IN (m x x) (span (INSERT e (INSERT x EMPTY[cart(real, 'N)])))))
  #|thm ASSOCIATIVE_DIVISION_ALGEBRA = |- ∀ m : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N), bilinear m ∧ (∀ x y z : cart(real, 'N), m (m x y) z = m x (m y z)) ∧ (∀ x y : cart(real, 'N), m x y = vec['N] 0 ==> x = vec['N] 0 ∨ y = vec['N] 0) ==> IN (dimindex UNIV['N]) (INSERT 1 (INSERT 2 (INSERT 4 EMPTY[num])))

///|
fn init {
  @theory.register_interface("Examples/division_algebras", theory_interface)
}

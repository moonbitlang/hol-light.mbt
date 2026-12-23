// Checked-in human-readable theory interface for Jordan/num_ext_gcd.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/jordan/num_ext_gcd`.

///|
pub let theory_interface : String =
  #|theory "Jordan/num_ext_gcd"
  #|
  #|const DIVIDE : num -> num -> bool
  #|const GCD : num -> num -> num
  #|
  #|def DIVIDE = (λ _v1 _v2 : num, ∃ m : num, _v2 = m * _v1)
  #|def GCD = (λ _v1 _v2 : num, `@` (λ g : num, DIVIDE g _v1 ∧ DIVIDE g _v2 ∧ (∀ h : num, DIVIDE h _v1 ∧ DIVIDE h _v2 ==> DIVIDE h g)))
  #|
  #|thm DIVIDE = |- ∀ b a : num, DIVIDE a b <=> (∃ m : num, b = m * a)
  #|thm DIVIDE_DIVIDE = |- ∀ a b c : num, DIVIDE a b ∧ DIVIDE b c ==> DIVIDE a c
  #|thm DIVIDE_EQ = |- ∀ a b : num, DIVIDE a b ∧ DIVIDE b a ==> a = b
  #|thm DIVIDE_SUM = |- ∀ a b h : num, DIVIDE h a ∧ DIVIDE h b ==> DIVIDE h (a + b)
  #|thm DIVIDE_SUMMAND = |- ∀ a b h : num, DIVIDE h b ∧ DIVIDE h (a + b) ==> DIVIDE h a
  #|thm DIVIDE_PROD = |- ∀ a b h : num, DIVIDE h a ==> DIVIDE h (b * a)
  #|thm DIVIDE_PROD2 = |- ∀ a b h : num, DIVIDE h a ==> DIVIDE h (a * b)
  #|thm GCD = |- ∀ a b : num, GCD a b = `@` (λ g : num, DIVIDE g a ∧ DIVIDE g b ∧ (∀ h : num, DIVIDE h a ∧ DIVIDE h b ==> DIVIDE h g))
  #|thm gcd_certificate = |- ∀ a b g : num, (∃ r s r' s' a' b' : num, a = a' * g ∧ b = b' * g ∧ g + (r' * a + s' * b) = r * a + s * b) ==> GCD a b = g
  #|thm divide = |- ∀ b a : num, DIVIDE a b <=> (∃ m : num, b = m * a)
  #|thm gcd = |- ∀ a b : num, GCD a b = `@` (λ g : num, DIVIDE g a ∧ DIVIDE g b ∧ (∀ h : num, DIVIDE h a ∧ DIVIDE h b ==> DIVIDE h g))
  #|
  #|state pair_def DIVIDE
  #|state pair_def GCD

///|
fn init {
  @theory.register_interface("Jordan/num_ext_gcd", theory_interface)
}

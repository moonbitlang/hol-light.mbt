// Checked-in human-readable theory interface for Examples/zolotarev.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/zolotarev`.

///|
pub let theory_interface : String =
  #|theory "Examples/zolotarev"
  #|
  #|const zolotarev : prod(num, num) -> num -> num
  #|const zolotarevu : prod(num, num) -> num -> num
  #|
  #|def zolotarev = (λ _v1 : prod(num, num), λ m : num, COND (m < SND _v1) (MOD (FST _v1 * m) (SND _v1)) m)
  #|def zolotarevu = (λ _v1 : prod(num, num), λ m : num, COND (num_coprime (m, SND _v1) ∧ m < SND _v1) (MOD (FST _v1 * m) (SND _v1)) m)
  #|
  #|thm zolotarev = |- ∀ a n : num, zolotarev (a, n) = (λ m : num, COND (m < n) (MOD (a * m) n) m)
  #|thm PERMUTES_ZOLOTAREV = |- ∀ a n : num, num_coprime (a, n) ==> permutes (zolotarev (a, n)) (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (m < n) m))
  #|thm PERMUTES_ZOLOTAREV_ALT = |- ∀ a n : num, num_coprime (a, n) ==> permutes (zolotarev (a, n)) (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m < n) m))
  #|thm PERMUTATION_ZOLOTAREV = |- ∀ a n : num, num_coprime (a, n) ==> permutation (zolotarev (a, n))
  #|thm ZOLATAREV_MOD = |- ∀ a n : num, zolotarev (MOD a n, n) = zolotarev (a, n)
  #|thm ZOLOTAREV_CONG = |- ∀ a b n : num, `==` a b (num_mod n) ==> zolotarev (a, n) = zolotarev (b, n)
  #|thm zolotarevu = |- ∀ a n : num, zolotarevu (a, n) = (λ m : num, COND (num_coprime (m, n) ∧ m < n) (MOD (a * m) n) m)
  #|thm PERMUTES_ZOLOTAREVU = |- ∀ a n : num, num_coprime (a, n) ==> permutes (zolotarevu (a, n)) (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (num_coprime (m, n) ∧ m < n) m))
  #|thm PERMUTATION_ZOLOTAREVU = |- ∀ a n : num, num_coprime (a, n) ==> permutation (zolotarevu (a, n))
  #|thm ZOLATAREVU_MOD = |- ∀ a n : num, zolotarevu (MOD a n, n) = zolotarevu (a, n)
  #|thm ZOLOTAREVU_PRIMITIVE = |- ∀ a n : num, 3 <= n ∧ num_coprime (a, n) ∧ (∃ g : num, order n g = phi n) ==> (evenperm (zolotarevu (a, n)) <=> (∃ x : num, `==` (EXP x 2) a (num_mod n)))
  #|thm ZOLATAREV_EQ_ZOLATAREVU = |- ∀ a p : num, prime p ==> zolotarev (a, p) = zolotarevu (a, p)
  #|thm ZOLOTAREV_1 = |- ∀ a : num, zolotarev (a, 1) = I[num]
  #|thm JACOBI_EQ_ZOLOTAREV_PRIMEPOW = |- ∀ a p k : num, prime p ∧ ODD p ∧ num_coprime (a, p) ==> real_of_int (jacobi (a, EXP p k)) = sign (zolotarev (a, EXP p k))
  #|thm JACOBI_EQ_ZOLOTAREV = |- ∀ a n : num, ODD n ∧ num_coprime (a, n) ==> real_of_int (jacobi (a, n)) = sign (zolotarev (a, n))
  #|
  #|state pair_def zolotarev
  #|state pair_def zolotarevu

///|
fn init {
  @theory.register_interface("Examples/zolotarev", theory_interface)
}

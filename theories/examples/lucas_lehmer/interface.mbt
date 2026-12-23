// Checked-in human-readable theory interface for Examples/lucas_lehmer.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/lucas_lehmer`.

///|
pub let theory_interface : String =
  #|theory "Examples/lucas_lehmer"
  #|
  #|const llseq : num -> num -> num
  #|
  #|def llseq = `@` (λ llseq : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ p : num, llseq _v1 p 0 = MOD 4 p) ∧ (∀ p n : num, llseq _v1 p (SUC n) = MOD (EXP (llseq _v1 p n) 2 + (p - 2)) p)) (108, 108, 115, 101, 113)
  #|
  #|thm REAL_POW_ITER = |- ∀ x : real, ∀ n : num, real_pow x n = ITER n (λ y : real, real_mul x y) (real_of_num 1)
  #|thm llseq = [n : num, p : num] |- llseq p 0 = MOD 4 p ∧ llseq p (SUC n) = MOD (EXP (llseq p n) 2 + (p - 2)) p
  #|thm LLSEQ_CLOSEDFORM = |- ∀ p n : num, ¬(p = 0) ==> (∃ x : num, llseq p n = MOD x p ∧ real_of_num x = real_add (real_pow (real_add (real_of_num 2) (sqrt (real_of_num 3))) (EXP 2 n)) (real_pow (real_sub (real_of_num 2) (sqrt (real_of_num 3))) (EXP 2 n)))
  #|thm LUCAS_LEHMER = |- ∀ p : num, 2 <= p ∧ llseq (EXP 2 p - 1) (p - 2) = 0 ==> prime (EXP 2 p - 1)
  #|
  #|state pair_def (|- llseq = `@` (λ llseq : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ p : num, llseq _v1 p 0 = MOD 4 p) ∧ (∀ p n : num, llseq _v1 p (SUC n) = MOD (EXP (llseq _v1 p n) 2 + (p - 2)) p)) (108, 108, 115, 101, 113))
  #|state pair_def llseq
  #|state spec ["llseq"] (|- ∃ llseq : num -> num -> num, (∀ p : num, llseq p 0 = MOD 4 p) ∧ (∀ p n : num, llseq p (SUC n) = MOD (EXP (llseq p n) 2 + (p - 2)) p)) => (|- (∀ p : num, llseq p 0 = MOD 4 p) ∧ (∀ p n : num, llseq p (SUC n) = MOD (EXP (llseq p n) 2 + (p - 2)) p))

///|
fn init {
  @theory.register_interface("Examples/lucas_lehmer", theory_interface)
}

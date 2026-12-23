// Checked-in human-readable theory interface for Functionspaces/L2.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/functionspaces/L2`.

///|
pub let theory_interface : String =
  #|theory "Functionspaces/L2"
  #|
  #|const complex_measurable_on : (real -> cart(real, tybit0(`1`))) -> (real -> bool) -> bool
  #|const sq_integrable : (real -> cart(real, tybit0(`1`))) -> bool
  #|const r_inprod : (real -> cart(real, tybit0(`1`))) -> (real -> cart(real, tybit0(`1`))) -> cart(real, tybit0(`1`))
  #|const cfun_almost_zero : real -> cart(real, tybit0(`1`))
  #|const is_almost_zero1 : (real -> cart(real, tybit0(`1`))) -> bool
  #|
  #|def complex_measurable_on = (λ _v1 : real -> cart(real, tybit0(`1`)), λ _v2 : real -> bool, real_measurable_on (λ x : real, Re (_v1 x)) _v2 ∧ real_measurable_on (λ x : real, Im (_v1 x)) _v2)
  #|def sq_integrable = `@` (λ s : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))) -> (real -> cart(real, tybit0(`1`))) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))), ∀ f : real -> cart(real, tybit0(`1`)), IN f (s _v1) <=> complex_measurable_on f UNIV[real] ∧ real_integrable_on (λ x : real, real_pow (vector_norm (f x)) 2) UNIV[real]) (115, 113, 95, 105, 110, 116, 101, 103, 114, 97, 98, 108, 101)
  #|def r_inprod = (λ _v1 _v2 : real -> cart(real, tybit0(`1`)), complex (real_integral UNIV[real] (λ x : real, Re (complex_mul (cnj (_v1 x)) (_v2 x))), real_integral UNIV[real] (λ x : real, Im (complex_mul (cnj (_v1 x)) (_v2 x)))))
  #|def cfun_almost_zero = `@` (λ f : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> real -> cart(real, tybit0(`1`)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), ∃ k : real -> bool, real_negligible k ∧ (∀ x : real, ¬IN x k ==> f _v1 x = Cx (real_of_num 0))) (99, 102, 117, 110, 95, 97, 108, 109, 111, 115, 116, 95, 122, 101, 114, 111)
  #|def is_almost_zero1 = (λ _v1 : real -> cart(real, tybit0(`1`)), ∀ a b : real, ∃ k : real -> bool, real_negligible k ∧ (∀ x : real, IN x (DIFF (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) k) ==> _v1 x = Cx (real_of_num 0)))
  #|
  #|thm complex_measurable = |- ∀ f : real -> cart(real, tybit0(`1`)), ∀ s : real -> bool, complex_measurable_on f s <=> real_measurable_on (λ x : real, Re (f x)) s ∧ real_measurable_on (λ x : real, Im (f x)) s
  #|thm sq_integrable = |- ∀ f : real -> cart(real, tybit0(`1`)), IN f sq_integrable <=> complex_measurable_on f UNIV[real] ∧ real_integrable_on (λ x : real, real_pow (vector_norm (f x)) 2) UNIV[real]
  #|thm r_inprod = |- ∀ f g : real -> cart(real, tybit0(`1`)), r_inprod f g = complex (real_integral UNIV[real] (λ x : real, Re (complex_mul (cnj (f x)) (g x))), real_integral UNIV[real] (λ x : real, Im (complex_mul (cnj (f x)) (g x))))
  #|thm FRECHET_REAL_DERIVATIVE_UNIQUE_WITHIN_CLOSED_INTERVAL = |- ∀ f : real -> real, ∀ f' f'' x a b : real, real_lt a b ∧ IN x (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) ∧ has_real_derivative f f' (within (atreal x) (closed_real_interval (CONS (a, b) NIL[prod(real, real)]))) ∧ has_real_derivative f f'' (within (atreal x) (closed_real_interval (CONS (a, b) NIL[prod(real, real)]))) ==> f' = f''
  #|thm cfun_almost_zero = |- ∃ k : real -> bool, real_negligible k ∧ (∀ x : real, ¬IN x k ==> cfun_almost_zero x = Cx (real_of_num 0))
  #|thm is_almost_zero = |- ∀ f : real -> cart(real, tybit0(`1`)), is_almost_zero1 f <=> (∀ a b : real, ∃ k : real -> bool, real_negligible k ∧ (∀ x : real, IN x (DIFF (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) k) ==> f x = Cx (real_of_num 0)))
  #|thm REAL_INTEGRA_ZERO_SUBINTERVALS = |- ∀ f : real -> real, (∀ x : real, real_le (real_of_num 0) (f x)) ∧ has_real_integral f (real_of_num 0) UNIV[real] ==> (∀ a b : real, has_real_integral f (real_of_num 0) (closed_real_interval (CONS (a, b) NIL[prod(real, real)])))
  #|thm REAL_POW2_0 = |- ∀ y : real, real_pow y 2 = real_of_num 0 <=> y = real_of_num 0
  #|thm RINPROD_ALMOST_ZERO = |- ∀ f : real -> cart(real, tybit0(`1`)), IN f sq_integrable ==> (r_inprod f f = Cx (real_of_num 0) <=> is_almost_zero1 f)
  #|thm ALOMST_ZERO_ZERO = |- ∀ f g : real -> cart(real, tybit0(`1`)), is_almost_zero1 f ==> r_inprod g f = Cx (real_of_num 0)
  #|thm RINPROD_ZERO_EQ = |- ∀ x y : real -> cart(real, tybit0(`1`)), IN x sq_integrable ∧ r_inprod x x = Cx (real_of_num 0) ==> r_inprod y x = Cx (real_of_num 0)
  #|thm SQ_RULE = [a : real, b : real] |- real_pow (real_add a b) 2 = real_add (real_pow a 2) (real_add (real_pow b 2) (real_mul (real_of_num 2) (real_mul a b)))
  #|thm SQ_RULE_SUB = [a : real, b : real] |- real_pow (real_sub a b) 2 = real_add (real_pow a 2) (real_sub (real_pow b 2) (real_mul (real_of_num 2) (real_mul a b)))
  #|thm ABS_POW_2 = |- ∀ x : real, real_abs (real_pow x 2) = real_pow x 2
  #|thm SQ_INTEGRABLE_SUBSPACE = |- is_cfun_subspace sq_integrable
  #|thm RINPROD_SELF_POS = |- ∀ f : real -> cart(real, tybit0(`1`)), IN f sq_integrable ==> real (r_inprod f f) ∧ real_le (real_of_num 0) (real_of_complex (r_inprod f f))
  #|thm RINPROD_CNJ = |- ∀ f g : real -> cart(real, tybit0(`1`)), IN f sq_integrable ∧ IN g sq_integrable ==> cnj (r_inprod f g) = r_inprod g f
  #|thm RINPROD_RSMUL = |- ∀ f g : real -> cart(real, tybit0(`1`)), ∀ a : cart(real, tybit0(`1`)), IN f sq_integrable ∧ IN g sq_integrable ==> r_inprod f (cfun_smul a g) = complex_mul a (r_inprod f g)
  #|thm RINPROD_LADD = |- ∀ f g z : real -> cart(real, tybit0(`1`)), IN f sq_integrable ∧ IN g sq_integrable ∧ IN z sq_integrable ==> r_inprod (cfun_add f g) z = vector_add (r_inprod f z) (r_inprod g z)
  #|thm SQ_INTEGRABLE_INNER_SPACE = |- is_inner_space (sq_integrable, r_inprod)
  #|
  #|state pair_def complex_measurable
  #|state pair_def (|- sq_integrable = `@` (λ s : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))) -> (real -> cart(real, tybit0(`1`))) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))), ∀ f : real -> cart(real, tybit0(`1`)), IN f (s _v1) <=> complex_measurable_on f UNIV[real] ∧ real_integrable_on (λ x : real, real_pow (vector_norm (f x)) 2) UNIV[real]) (115, 113, 95, 105, 110, 116, 101, 103, 114, 97, 98, 108, 101))
  #|state pair_def r_inprod
  #|state pair_def (|- cfun_almost_zero = `@` (λ f : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> real -> cart(real, tybit0(`1`)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), ∃ k : real -> bool, real_negligible k ∧ (∀ x : real, ¬IN x k ==> f _v1 x = Cx (real_of_num 0))) (99, 102, 117, 110, 95, 97, 108, 109, 111, 115, 116, 95, 122, 101, 114, 111))
  #|state pair_def is_almost_zero
  #|state spec ["sq_integrable"] (|- ∃ s : (real -> cart(real, tybit0(`1`))) -> bool, ∀ f : real -> cart(real, tybit0(`1`)), IN f s <=> complex_measurable_on f UNIV[real] ∧ real_integrable_on (λ x : real, real_pow (vector_norm (f x)) 2) UNIV[real]) => sq_integrable
  #|state spec ["cfun_almost_zero"] (|- ∃ f : real -> cart(real, tybit0(`1`)), ∃ k : real -> bool, real_negligible k ∧ (∀ x : real, ¬IN x k ==> f x = Cx (real_of_num 0))) => cfun_almost_zero

///|
fn init {
  @theory.register_interface("Functionspaces/L2", theory_interface)
}

// Checked-in human-readable theory interface for Jordan/misc_defs_and_lemmas.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/jordan/misc_defs_and_lemmas`.

///|
pub let theory_interface : String =
  #|theory "Jordan/misc_defs_and_lemmas"
  #|
  #|const dirac_delta : num -> num -> real
  #|const min_num : (num -> bool) -> num
  #|const max_real : real -> real -> real
  #|const min_real : real -> real -> real
  #|const deriv : (real -> real) -> real -> real
  #|const deriv2 : (real -> real) -> real -> real
  #|const prod : prod(num, num) -> (num -> real) -> real
  #|const preimage : ('A -> bool) -> ('A -> 'B) -> ('B -> bool) -> 'A -> bool
  #|const supp : ('A -> 'B) -> 'A -> bool
  #|const func : ('A -> bool) -> ('B -> bool) -> ('A -> 'B) -> bool
  #|const reflexive : ('A -> 'A -> bool) -> bool
  #|const symmetric : ('A -> 'A -> bool) -> bool
  #|const transitive : ('A -> 'A -> bool) -> bool
  #|const equivalence_relation : ('A -> 'A -> bool) -> bool
  #|const partition : ('A -> bool) -> (('A -> bool) -> bool) -> bool
  #|const SUPP : ('A -> 'B) -> 'A -> bool
  #|const FUN : ('A -> bool) -> ('B -> bool) -> ('A -> 'B) -> bool
  #|const compose : ('?1 -> '?2) -> ('?3 -> '?1) -> '?3 -> '?2
  #|const INV : ('A -> 'B) -> ('A -> bool) -> ('B -> bool) -> 'B -> 'A
  #|const drop0 : prod('A, 'B) -> 'B
  #|const drop1 : prod('A, prod('B, 'C)) -> 'C
  #|const drop2 : prod('A, prod('B, prod('C, 'D))) -> 'D
  #|const drop3 : prod('A, prod('B, prod('C, prod('D, 'E)))) -> 'E
  #|const part0 : prod('A, 'B) -> 'A
  #|const part1 : prod('A, prod('B, 'C)) -> 'B
  #|const part2 : prod('A, prod('B, prod('C, 'D))) -> 'C
  #|const part3 : prod('A, prod('B, prod('C, prod('D, 'E)))) -> 'D
  #|const part4 : prod('A, prod('B, prod('C, prod('D, prod('E, 'F))))) -> 'E
  #|const part5 : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, 'G)))))) -> 'F
  #|const part6 : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, prod('G, 'H))))))) -> 'G
  #|const part7 : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, prod('G, prod('H, 'I)))))))) -> 'H
  #|const euclid_euclid_scale : real -> (num -> real) -> num -> real
  #|const euclid_euclid_neg : (num -> real) -> num -> real
  #|const euclid_euclid_plus : (num -> real) -> (num -> real) -> num -> real
  #|const euclid_euclid : num -> (num -> real) -> bool
  #|const euclid_euclidean : (num -> real) -> bool
  #|const euclid_euclid_minus : (num -> real) -> (num -> real) -> num -> real
  #|const euclid_euclid0 : num -> real
  #|const euclid_coord : num -> (num -> real) -> real
  #|const euclid_dot : (num -> real) -> (num -> real) -> real
  #|const euclid_norm : (num -> real) -> real
  #|const euclid_d_euclid : (num -> real) -> (num -> real) -> real
  #|const sum_vector : prod(num, num) -> (num -> num -> real) -> num -> real
  #|const euclid_mk_segment : (num -> real) -> (num -> real) -> (num -> real) -> bool
  #|const euclid_mk_open_segment : (num -> real) -> (num -> real) -> (num -> real) -> bool
  #|const euclid_convex : ((num -> real) -> bool) -> bool
  #|const euclid_convex_hull : ((num -> real) -> bool) -> (num -> real) -> bool
  #|const euclid_affine_hull : ((num -> real) -> bool) -> (num -> real) -> bool
  #|const euclid_mk_line : (num -> real) -> (num -> real) -> (num -> real) -> bool
  #|const euclid_affine : ((num -> real) -> bool) -> bool
  #|const euclid_affine_dim : num -> ((num -> real) -> bool) -> bool
  #|const euclid_collinear : ((num -> real) -> bool) -> bool
  #|const euclid_coplanar : ((num -> real) -> bool) -> bool
  #|const euclid_line : ((num -> real) -> bool) -> bool
  #|const euclid_plane : ((num -> real) -> bool) -> bool
  #|const euclid_space : ((num -> real) -> bool) -> bool
  #|const euclid_mk_open_half_set : ((num -> real) -> bool) -> ((num -> real) -> bool) -> (num -> real) -> bool
  #|const euclid_mk_half_set : ((num -> real) -> bool) -> ((num -> real) -> bool) -> (num -> real) -> bool
  #|const euclid_mk_angle : (num -> real) -> (num -> real) -> (num -> real) -> (num -> real) -> bool
  #|const euclid_mk_signed_angle : (num -> real) -> (num -> real) -> (num -> real) -> prod((num -> real) -> bool, (num -> real) -> bool)
  #|const euclid_mk_convex_cone : (num -> real) -> ((num -> real) -> bool) -> (num -> real) -> bool
  #|const euclid_packing : ((num -> real) -> bool) -> bool
  #|const euclid_saturated_packing : ((num -> real) -> bool) -> bool
  #|const euclid_cross_product3 : (num -> real) -> (num -> real) -> num -> real
  #|const euclid_triple_product : (num -> real) -> (num -> real) -> (num -> real) -> real
  #|const euclid_mk_triangle : (num -> real) -> (num -> real) -> (num -> real) -> (num -> real) -> bool
  #|const euclid_mk_interior_triangle : (num -> real) -> (num -> real) -> (num -> real) -> (num -> real) -> bool
  #|const euclid_mk_triangular_region : (num -> real) -> (num -> real) -> (num -> real) -> (num -> real) -> bool
  #|const euclid_metric_space : prod('A -> bool, 'A -> 'A -> real) -> bool
  #|const euclid_set_translate : (num -> real) -> ((num -> real) -> bool) -> (num -> real) -> bool
  #|const euclid_set_scale : real -> ((num -> real) -> bool) -> (num -> real) -> bool
  #|const euclid_mk_rectangle : (num -> real) -> (num -> real) -> (num -> real) -> bool
  #|const euclid_one_vec : num -> num -> real
  #|const euclid_mk_cube : num -> num -> (num -> int) -> (num -> real) -> bool
  #|const euclid_inner_cube : num -> num -> ((num -> real) -> bool) -> (num -> int) -> bool
  #|const euclid_outer_cube : num -> num -> ((num -> real) -> bool) -> (num -> int) -> bool
  #|const euclid_inner_vol : num -> num -> ((num -> real) -> bool) -> real
  #|const euclid_outer_vol : num -> num -> ((num -> real) -> bool) -> real
  #|const euclid_euclid_bounded : ((num -> real) -> bool) -> bool
  #|const euclid_vol : num -> ((num -> real) -> bool) -> real
  #|const trig_pi_fun : num -> real
  #|const trig_pi_bound_fun : num -> real
  #|
  #|def dirac_delta = (λ _v1 j : num, COND (_v1 = j) (real_of_num 1) (real_of_num 0))
  #|def min_num = (λ _v1 : num -> bool, `@` (λ m : num, IN m _v1 ∧ (∀ n : num, IN n _v1 ==> m <= n)))
  #|def max_real = (λ _v1 _v2 : real, COND (real_lt _v2 _v1) _v1 _v2)
  #|def min_real = (λ _v1 _v2 : real, COND (real_lt _v1 _v2) _v1 _v2)
  #|def deriv = (λ _v1 : real -> real, λ _v2 : real, `@` (λ d : real, diffl _v1 d _v2))
  #|def deriv2 = (λ _v1 : real -> real, deriv (deriv _v1))
  #|def prod = `@` (λ prod : prod(num, prod(num, prod(num, num))) -> prod(num, num) -> (num -> real) -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ f : num -> real, ∀ n : num, prod _v1 (n, 0) f = real_of_num 1) ∧ (∀ f : num -> real, ∀ m n : num, prod _v1 (n, SUC m) f = real_mul (prod _v1 (n, m) f) (f (n + m)))) (112, 114, 111, 100)
  #|def preimage['A, 'B] = (λ _v1 : 'A -> bool, λ _v2 : 'A -> 'B, λ _v3 : 'B -> bool, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x _v1 ∧ IN (_v2 x) _v3) x))
  #|def supp['A, 'B] = (λ _v1 : 'A -> 'B, λ x : 'A, ¬(_v1 x = CHOICE UNIV['B]))
  #|def func['A, 'B] = (λ _v1 : 'A -> bool, λ _v2 : 'B -> bool, λ f : 'A -> 'B, (∀ x : 'A, IN x _v1 ==> IN (f x) _v2) ∧ SUBSET (supp f) _v1)
  #|def reflexive['A] = (λ _v1 : 'A -> 'A -> bool, ∀ x : 'A, _v1 x x)
  #|def symmetric['A] = (λ _v1 : 'A -> 'A -> bool, ∀ x y : 'A, _v1 x y ==> _v1 y x)
  #|def transitive['A] = (λ _v1 : 'A -> 'A -> bool, ∀ x y z : 'A, _v1 x y ∧ _v1 y z ==> _v1 x z)
  #|def equivalence_relation['A] = (λ _v1 : 'A -> 'A -> bool, reflexive _v1 ∧ symmetric _v1 ∧ transitive _v1)
  #|def partition['A] = (λ _v1 : 'A -> bool, λ _v2 : ('A -> bool) -> bool, UNIONS _v2 = _v1 ∧ (∀ a b : 'A -> bool, IN a _v2 ∧ IN b _v2 ∧ ¬(a = b) ==> EMPTY['A] = INTER a b))
  #|def SUPP['A, 'B] = (λ _v1 : 'A -> 'B, λ x : 'A, ¬(_v1 x = CHOICE UNIV['B]))
  #|def FUN['A, 'B] = (λ _v1 : 'A -> bool, λ _v2 : 'B -> bool, λ f : 'A -> 'B, (∀ x : 'A, IN x _v1 ==> IN (f x) _v2) ∧ SUBSET (SUPP f) _v1)
  #|def compose['?1, '?2, '?3] = (λ _v1 : '?1 -> '?2, λ _v2 : '?3 -> '?1, λ x : '?3, _v1 (_v2 x))
  #|def INV['A, 'B] = `@` (λ INV : prod(num, prod(num, num)) -> ('A -> 'B) -> ('A -> bool) -> ('B -> bool) -> 'B -> 'A, ∀ _v1 : prod(num, prod(num, num)), ∀ f : 'A -> 'B, ∀ a : 'A -> bool, ∀ b : 'B -> bool, SURJ f a b ==> INJ (INV _v1 f a b) b a ∧ (∀ x : 'B, IN x b ==> f (INV _v1 f a b x) = x)) (73, 78, 86)
  #|def drop0['A, 'B] = (λ _v1 : prod('A, 'B), SND _v1)
  #|def drop1['A, 'B, 'C] = (λ _v1 : prod('A, prod('B, 'C)), SND (SND _v1))
  #|def drop2['A, 'B, 'C, 'D] = (λ _v1 : prod('A, prod('B, prod('C, 'D))), SND (SND (SND _v1)))
  #|def drop3['A, 'B, 'C, 'D, 'E] = (λ _v1 : prod('A, prod('B, prod('C, prod('D, 'E)))), SND (SND (SND (SND _v1))))
  #|def part0['A, 'B] = (λ _v1 : prod('A, 'B), FST _v1)
  #|def part1['A, 'B, 'C] = (λ _v1 : prod('A, prod('B, 'C)), FST (drop0 _v1))
  #|def part2['A, 'B, 'C, 'D] = (λ _v1 : prod('A, prod('B, prod('C, 'D))), FST (drop1 _v1))
  #|def part3['A, 'B, 'C, 'D, 'E] = (λ _v1 : prod('A, prod('B, prod('C, prod('D, 'E)))), FST (drop2 _v1))
  #|def part4['A, 'B, 'C, 'D, 'E, 'F] = (λ _v1 : prod('A, prod('B, prod('C, prod('D, prod('E, 'F))))), FST (drop3 _v1))
  #|def part5['A, 'B, 'C, 'D, 'E, 'F, 'G] = (λ _v1 : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, 'G)))))), FST (SND (SND (SND (SND (SND _v1))))))
  #|def part6['A, 'B, 'C, 'D, 'E, 'F, 'G, 'H] = (λ _v1 : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, prod('G, 'H))))))), FST (SND (SND (SND (SND (SND (SND _v1)))))))
  #|def part7['A, 'B, 'C, 'D, 'E, 'F, 'G, 'H, 'I] = (λ _v1 : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, prod('G, prod('H, 'I)))))))), FST (SND (SND (SND (SND (SND (SND (SND _v1))))))))
  #|def euclid_euclid_scale = (λ _v1 : real, λ _v2 : num -> real, λ i : num, real_mul _v1 (_v2 i))
  #|def euclid_euclid_neg = (λ _v1 : num -> real, λ i : num, real_neg (_v1 i))
  #|def euclid_euclid_plus = (λ _v1 _v2 : num -> real, λ i : num, real_add (_v1 i) (_v2 i))
  #|def euclid_euclid = (λ _v1 : num, λ _v2 : num -> real, ∀ m : num, _v1 <= m ==> _v2 m = real_of_num 0)
  #|def euclid_euclidean = (λ _v1 : num -> real, ∃ n : num, euclid_euclid n _v1)
  #|def euclid_euclid_minus = (λ _v1 _v2 : num -> real, λ i : num, real_sub (_v1 i) (_v2 i))
  #|def euclid_euclid0 = (λ i : num, real_of_num 0)
  #|def euclid_coord = (λ _v1 : num, λ _v2 : num -> real, _v2 _v1)
  #|def euclid_dot = (λ _v1 _v2 : num -> real, LET (λ n : num, LET_END (psum (0, n) (λ i : num, real_mul (_v1 i) (_v2 i)))) (min_num (λ m : num, euclid_euclid m _v1 ∧ euclid_euclid m _v2)))
  #|def euclid_norm = (λ _v1 : num -> real, sqrt (euclid_dot _v1 _v1))
  #|def euclid_d_euclid = (λ _v1 _v2 : num -> real, euclid_norm (euclid_euclid_minus _v1 _v2))
  #|def sum_vector = `@` (λ sum_vector : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> prod(num, num) -> (num -> num -> real) -> num -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), (∀ f : num -> num -> real, ∀ n : num, sum_vector _v1 (n, 0) f = (λ n : num, real_of_num 0)) ∧ (∀ f : num -> num -> real, ∀ m n : num, sum_vector _v1 (n, SUC m) f = euclid_euclid_plus (sum_vector _v1 (n, m) f) (f (n + m)))) (115, 117, 109, 95, 118, 101, 99, 116, 111, 114)
  #|def euclid_mk_segment = (λ _v1 _v2 : num -> real, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ a : real, real_le (real_of_num 0) a ∧ real_le a (real_of_num 1) ∧ u = euclid_euclid_plus (euclid_euclid_scale a _v1) (euclid_euclid_scale (real_sub (real_of_num 1) a) _v2)) u))
  #|def euclid_mk_open_segment = (λ _v1 _v2 : num -> real, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ a : real, real_lt (real_of_num 0) a ∧ real_lt a (real_of_num 1) ∧ u = euclid_euclid_plus (euclid_euclid_scale a _v1) (euclid_euclid_scale (real_sub (real_of_num 1) a) _v2)) u))
  #|def euclid_convex = (λ _v1 : (num -> real) -> bool, ∀ x y : num -> real, _v1 x ∧ _v1 y ==> SUBSET (euclid_mk_segment x y) _v1)
  #|def euclid_convex_hull = (λ _v1 : (num -> real) -> bool, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ f : num -> num -> real, ∃ alpha : num -> real, ∃ m : num, (∀ n : num, n < m ==> _v1 (f n)) ∧ psum (0, m) alpha = real_of_num 1 ∧ (∀ n : num, n < m ==> real_le (real_of_num 0) (alpha n)) ∧ u = sum_vector (0, m) (λ n : num, euclid_euclid_scale (alpha n) (f n))) u))
  #|def euclid_affine_hull = (λ _v1 : (num -> real) -> bool, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ f : num -> num -> real, ∃ alpha : num -> real, ∃ m : num, (∀ n : num, n < m ==> _v1 (f n)) ∧ psum (0, m) alpha = real_of_num 1 ∧ u = sum_vector (0, m) (λ n : num, euclid_euclid_scale (alpha n) (f n))) u))
  #|def euclid_mk_line = (λ _v1 _v2 : num -> real, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ z : num -> real, SETSPEC `GEN%PVAR%1` (∃ t : real, z = euclid_euclid_plus (euclid_euclid_scale t _v1) (euclid_euclid_scale (real_sub (real_of_num 1) t) _v2)) z))
  #|def euclid_affine = (λ _v1 : (num -> real) -> bool, ∀ x y : num -> real, _v1 x ∧ _v1 y ==> SUBSET (euclid_mk_line x y) _v1)
  #|def euclid_affine_dim = (λ _v1 : num, λ _v2 : (num -> real) -> bool, (∃ T : (num -> real) -> bool, HAS_SIZE T (SUC _v1) ∧ euclid_affine_hull T = euclid_affine_hull _v2) ∧ (∀ T : (num -> real) -> bool, ∀ m : num, HAS_SIZE T (SUC m) ∧ m < _v1 ==> ¬(euclid_affine_hull T = euclid_affine_hull _v2)))
  #|def euclid_collinear = (λ _v1 : (num -> real) -> bool, ∃ n : num, euclid_affine_dim n _v1 ∧ n < 2)
  #|def euclid_coplanar = (λ _v1 : (num -> real) -> bool, ∃ n : num, euclid_affine_dim n _v1 ∧ n < 3)
  #|def euclid_line = (λ _v1 : (num -> real) -> bool, euclid_affine _v1 ∧ euclid_affine_dim 1 _v1)
  #|def euclid_plane = (λ _v1 : (num -> real) -> bool, euclid_affine _v1 ∧ euclid_affine_dim 2 _v1)
  #|def euclid_space = (λ _v1 : (num -> real) -> bool, euclid_affine _v1 ∧ euclid_affine_dim 3 _v1)
  #|def euclid_mk_open_half_set = (λ _v1 _v2 : (num -> real) -> bool, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ t : real, ∃ v c : num -> real, _v1 v ∧ _v2 c ∧ real_lt (real_of_num 0) t ∧ u = euclid_euclid_plus (euclid_euclid_scale t (euclid_euclid_minus c v)) (euclid_euclid_scale (real_sub (real_of_num 1) t) v)) u))
  #|def euclid_mk_half_set = (λ _v1 _v2 : (num -> real) -> bool, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ t : real, ∃ v c : num -> real, _v1 v ∧ _v2 c ∧ real_le (real_of_num 0) t ∧ u = euclid_euclid_plus (euclid_euclid_scale t (euclid_euclid_minus c v)) (euclid_euclid_scale (real_sub (real_of_num 1) t) v)) u))
  #|def euclid_mk_angle = (λ _v1 _v2 _v3 : num -> real, UNION (euclid_mk_half_set (INSERT _v1 EMPTY[num -> real]) (INSERT _v2 EMPTY[num -> real])) (euclid_mk_half_set (INSERT _v1 EMPTY[num -> real]) (INSERT _v3 EMPTY[num -> real])))
  #|def euclid_mk_signed_angle = (λ _v1 _v2 _v3 : num -> real, (euclid_mk_half_set (INSERT _v1 EMPTY[num -> real]) (INSERT _v2 EMPTY[num -> real]), euclid_mk_half_set (INSERT _v1 EMPTY[num -> real]) (INSERT _v3 EMPTY[num -> real])))
  #|def euclid_mk_convex_cone = (λ _v1 : num -> real, λ _v2 : (num -> real) -> bool, euclid_mk_half_set (INSERT _v1 EMPTY[num -> real]) (euclid_convex_hull _v2))
  #|def euclid_packing = (λ _v1 : (num -> real) -> bool, ∀ x y : num -> real, _v1 x ∧ _v1 y ∧ real_lt (euclid_d_euclid x y) (real_of_num 2) ==> x = y)
  #|def euclid_saturated_packing = (λ _v1 : (num -> real) -> bool, euclid_packing _v1 ∧ (∀ z : num -> real, euclid_affine_hull _v1 z ==> (∃ x : num -> real, _v1 x ∧ real_lt (euclid_d_euclid x z) (real_of_num 2))))
  #|def euclid_cross_product3 = (λ _v1 _v2 : num -> real, LET (λ x1 x2 x3 : real, LET_END (LET (λ y1 y2 y3 : real, LET_END (λ k : num, COND (k = 0) (real_sub (real_mul x2 y3) (real_mul x3 y2)) (COND (k = 1) (real_sub (real_mul x3 y1) (real_mul x1 y3)) (COND (k = 2) (real_sub (real_mul x1 y2) (real_mul x2 y1)) (real_of_num 0))))) (_v2 0) (_v2 1) (_v2 2))) (_v1 0) (_v1 1) (_v1 2))
  #|def euclid_triple_product = (λ _v1 _v2 _v3 : num -> real, euclid_dot _v1 (euclid_cross_product3 _v2 _v3))
  #|def euclid_mk_triangle = (λ _v1 _v2 _v3 : num -> real, UNION (euclid_mk_segment _v1 _v2) (UNION (euclid_mk_segment _v2 _v3) (euclid_mk_segment _v3 _v1)))
  #|def euclid_mk_interior_triangle = (λ _v1 _v2 _v3 : num -> real, INTER (euclid_mk_open_half_set (euclid_mk_line _v1 _v2) (INSERT _v3 EMPTY[num -> real])) (INTER (euclid_mk_open_half_set (euclid_mk_line _v2 _v3) (INSERT _v1 EMPTY[num -> real])) (euclid_mk_open_half_set (euclid_mk_line _v3 _v1) (INSERT _v2 EMPTY[num -> real]))))
  #|def euclid_mk_triangular_region = (λ _v1 _v2 _v3 : num -> real, UNION (euclid_mk_triangle _v1 _v2 _v3) (euclid_mk_interior_triangle _v1 _v2 _v3))
  #|def euclid_metric_space['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), ∀ x y z : 'A, FST _v1 x ∧ FST _v1 y ∧ FST _v1 z ==> real_le (real_of_num 0) (SND _v1 x y) ∧ (real_of_num 0 = SND _v1 x y <=> x = y) ∧ SND _v1 x y = SND _v1 y x ∧ real_le (SND _v1 x z) (real_add (SND _v1 x y) (SND _v1 y z)))
  #|def euclid_set_translate = (λ _v1 : num -> real, λ _v2 : (num -> real) -> bool, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ z : num -> real, SETSPEC `GEN%PVAR%1` (∃ x : num -> real, _v2 x ∧ z = euclid_euclid_plus _v1 x) z))
  #|def euclid_set_scale = (λ _v1 : real, λ _v2 : (num -> real) -> bool, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ z : num -> real, SETSPEC `GEN%PVAR%1` (∃ x : num -> real, _v2 x ∧ z = euclid_euclid_scale _v1 x) z))
  #|def euclid_mk_rectangle = (λ _v1 _v2 : num -> real, GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ z : num -> real, SETSPEC `GEN%PVAR%1` (∀ i : num, real_le (_v1 i) (z i) ∧ real_lt (z i) (_v2 i)) z))
  #|def euclid_one_vec = (λ _v1 i : num, COND (i < _v1) (real_of_num 1) (real_of_num 0))
  #|def euclid_mk_cube = (λ _v1 _v2 : num, λ _v3 : num -> int, LET (λ r : real, LET_END (LET (λ vv : num -> real, LET_END (euclid_mk_rectangle (euclid_euclid_scale r vv) (euclid_euclid_scale r (euclid_euclid_plus vv (euclid_one_vec _v1))))) (λ i : num, real_of_int (_v3 i)))) (twopow (int_neg (int_of_num _v2))))
  #|def euclid_inner_cube = (λ _v1 _v2 : num, λ _v3 : (num -> real) -> bool, GSPEC (λ `GEN%PVAR%1` : num -> int, ∃ v : num -> int, SETSPEC `GEN%PVAR%1` (SUBSET (euclid_mk_cube _v1 _v2 v) _v3 ∧ (∀ i : num, _v1 < i ==> int_of_num 0 = v i)) v))
  #|def euclid_outer_cube = (λ _v1 _v2 : num, λ _v3 : (num -> real) -> bool, GSPEC (λ `GEN%PVAR%1` : num -> int, ∃ v : num -> int, SETSPEC `GEN%PVAR%1` (¬(INTER (euclid_mk_cube _v1 _v2 v) _v3 = EMPTY[num -> real]) ∧ (∀ i : num, _v1 < i ==> int_of_num 0 = v i)) v))
  #|def euclid_inner_vol = (λ _v1 _v2 : num, λ _v3 : (num -> real) -> bool, real_mul (real_of_num (CARD (euclid_inner_cube _v1 _v2 _v3))) (twopow (int_neg (int_of_num (_v1 * _v2)))))
  #|def euclid_outer_vol = (λ _v1 _v2 : num, λ _v3 : (num -> real) -> bool, real_mul (real_of_num (CARD (euclid_outer_cube _v1 _v2 _v3))) (twopow (int_neg (int_of_num (_v1 * _v2)))))
  #|def euclid_euclid_bounded = (λ _v1 : (num -> real) -> bool, ∃ R : real, ∀ x : num -> real, ∀ i : num, _v1 x ==> real_lt (x i) R)
  #|def euclid_vol = (λ _v1 : num, λ _v2 : (num -> real) -> bool, lim (λ k : num, euclid_outer_vol _v1 k _v2))
  #|def trig_pi_fun = (λ _v1 : num, real_mul (real_inv (real_pow (real_of_num 16) _v1)) (real_sub (real_sub (real_sub (real_div (real_of_num 4) (real_of_num (8 * _v1 + 1))) (real_div (real_of_num 2) (real_of_num (8 * _v1 + 4)))) (real_div (real_of_num 1) (real_of_num (8 * _v1 + 5)))) (real_div (real_of_num 1) (real_of_num (8 * _v1 + 6)))))
  #|def trig_pi_bound_fun = (λ _v1 : num, COND (_v1 = 0) (real_of_num 8) (real_mul (real_div (real_of_num 15) (real_of_num 16)) (real_inv (real_pow (real_of_num 16) _v1))))
  #|
  #|thm dirac_delta = |- ∀ i : num, dirac_delta i = (λ j : num, COND (i = j) (real_of_num 1) (real_of_num 0))
  #|thm min_num = |- ∀ X : num -> bool, min_num X = `@` (λ m : num, IN m X ∧ (∀ n : num, IN n X ==> m <= n))
  #|thm min_least = |- ∀ X : num -> bool, ∀ c : num, X c ==> X (min_num X) ∧ min_num X <= c
  #|thm max_real = |- ∀ x y : real, max_real x y = COND (real_lt y x) x y
  #|thm min_real = |- ∀ x y : real, min_real x y = COND (real_lt x y) x y
  #|thm deriv = |- ∀ f : real -> real, ∀ x : real, deriv f x = `@` (λ d : real, diffl f d x)
  #|thm deriv2 = |- ∀ f : real -> real, deriv2 f = deriv (deriv f)
  #|thm square_le = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_le (real_mul x x) (real_mul y y) ==> real_le x y
  #|thm max_num_sequence = |- ∀ t : num -> num, (∃ n : num, ∀ m : num, n <= m ==> t m = 0) ==> (∃ M : num, ∀ i : num, t i <= M)
  #|thm REAL_INV_LT = |- ∀ x y z : real, real_lt (real_of_num 0) x ==> (real_lt (real_mul (real_inv x) y) z <=> real_lt y (real_mul x z))
  #|thm REAL_MUL_NN = |- ∀ x y : real, real_le (real_of_num 0) (real_mul x y) <=> real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∨ real_le x (real_of_num 0) ∧ real_le y (real_of_num 0)
  #|thm ABS_SQUARE = |- ∀ t u : real, real_lt (real_abs t) u ==> real_lt (real_mul t t) (real_mul u u)
  #|thm ABS_SQUARE_LE = |- ∀ t u : real, real_le (real_abs t) u ==> real_le (real_mul t t) (real_mul u u)
  #|thm twopow_eps = |- ∀ R e : real, ∃ n : num, real_lt (real_of_num 0) R ∧ real_lt (real_of_num 0) e ==> real_lt (real_mul R (twopow (int_neg (int_of_num n)))) e
  #|thm prod_EXISTS = |- ∃ prod : prod(num, num) -> (num -> real) -> real, (∀ f : num -> real, ∀ n : num, prod (n, 0) f = real_of_num 1) ∧ (∀ f : num -> real, ∀ m n : num, prod (n, SUC m) f = real_mul (prod (n, m) f) (f (n + m)))
  #|thm prod_DEF = |- (∀ f : num -> real, ∀ n : num, prod (n, 0) f = real_of_num 1) ∧ (∀ f : num -> real, ∀ m n : num, prod (n, SUC m) f = real_mul (prod (n, m) f) (f (n + m)))
  #|thm prod = [f : num -> real] |- ∀ n m : num, prod (n, 0) f = real_of_num 1 ∧ prod (n, SUC m) f = real_mul (prod (n, m) f) (f (n + m))
  #|thm PROD_TWO = |- ∀ f : num -> real, ∀ n p : num, real_mul (prod (0, n) f) (prod (n, p) f) = prod (0, n + p) f
  #|thm ABS_PROD = |- ∀ f : num -> real, ∀ m n : num, real_abs (prod (m, n) f) = prod (m, n) (λ n : num, real_abs (f n))
  #|thm PROD_EQ = |- ∀ f g : num -> real, ∀ m n : num, (∀ r : num, m <= r ∧ r < n + m ==> f r = g r) ==> prod (m, n) f = prod (m, n) g
  #|thm PROD_POS = |- ∀ f : num -> real, (∀ n : num, real_le (real_of_num 0) (f n)) ==> (∀ m n : num, real_le (real_of_num 0) (prod (m, n) f))
  #|thm PROD_POS_GEN = |- ∀ f : num -> real, ∀ m n : num, (∀ n : num, m <= n ==> real_le (real_of_num 0) (f n)) ==> real_le (real_of_num 0) (prod (m, n) f)
  #|thm PROD_ABS = |- ∀ f : num -> real, ∀ m n : num, real_abs (prod (m, n) (λ m : num, real_abs (f m))) = prod (m, n) (λ m : num, real_abs (f m))
  #|thm PROD_ZERO = |- ∀ f : num -> real, ∀ m n : num, (∃ p : num, m <= p ∧ p < n + m ∧ f p = real_of_num 0) ==> prod (m, n) f = real_of_num 0
  #|thm PROD_MUL = |- ∀ f g : num -> real, ∀ m n : num, prod (m, n) (λ n : num, real_mul (f n) (g n)) = real_mul (prod (m, n) f) (prod (m, n) g)
  #|thm PROD_CMUL = |- ∀ f : num -> real, ∀ c : real, ∀ m n : num, prod (m, n) (λ n : num, real_mul c (f n)) = real_mul (real_pow c n) (prod (m, n) f)
  #|thm IN_ELIM_THM' = |- (∀ P : (bool -> 'A -> bool) -> bool, ∀ x : 'A, IN x (GSPEC (λ v : 'A, P (SETSPEC v))) <=> P (λ p : bool, λ t : 'A, p ∧ x = t)) ∧ (∀ p : 'A -> bool, ∀ x : 'A, IN x (GSPEC (λ v : 'A, ∃ y : 'A, SETSPEC v (p y) y)) <=> p x) ∧ (∀ P : (bool -> 'A -> bool) -> bool, ∀ x : 'A, GSPEC (λ v : 'A, P (SETSPEC v)) x <=> P (λ p : bool, λ t : 'A, p ∧ x = t)) ∧ (∀ p : 'A -> bool, ∀ x : 'A, GSPEC (λ v : 'A, ∃ y : 'A, SETSPEC v (p y) y) x <=> p x) ∧ (∀ p : 'A -> bool, ∀ x : 'A, IN x (λ y : 'A, p y) <=> p x)
  #|thm SURJ_IMAGE = |- ∀ f : 'A -> 'B, ∀ a : 'A -> bool, ∀ b : 'B -> bool, SURJ f a b ==> b = IMAGE f a
  #|thm SURJ_FINITE = |- ∀ a : 'A -> bool, ∀ b : 'B -> bool, ∀ f : 'A -> 'B, FINITE a ∧ SURJ f a b ==> FINITE b
  #|thm BIJ_INVERSE = |- ∀ a : 'A -> bool, ∀ b : 'B -> bool, ∀ f : 'A -> 'B, SURJ f a b ==> (∃ g : 'B -> 'A, INJ g b a)
  #|thm UNIONS_INTERS = |- ∀ X : 'A -> bool, ∀ V : ('A -> bool) -> bool, DIFF X (INTERS V) = UNIONS (IMAGE (DIFF X) V)
  #|thm INTERS_SUBSET = |- ∀ X : ('A -> bool) -> bool, ∀ A : 'A -> bool, IN A X ==> SUBSET (INTERS X) A
  #|thm sub_union = |- ∀ X : 'A -> bool, ∀ U : ('A -> bool) -> bool, U X ==> SUBSET X (UNIONS U)
  #|thm IMAGE_SURJ = |- ∀ f : 'A -> 'B, ∀ a : 'A -> bool, SURJ f a (IMAGE f a)
  #|thm SUBSET_PREIMAGE = |- ∀ f : 'A -> 'B, ∀ X : 'A -> bool, ∀ Y : 'B -> bool, SUBSET Y (IMAGE f X) ==> (∃ Z : 'A -> bool, SUBSET Z X ∧ Y = IMAGE f Z)
  #|thm UNIONS_INTER = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, INTER (UNIONS U) A = UNIONS (IMAGE (INTER A) U)
  #|thm UNIONS_SUBSET = |- ∀ U : ('A -> bool) -> bool, ∀ X : 'A -> bool, (∀ A : 'A -> bool, IN A U ==> SUBSET A X) ==> SUBSET (UNIONS U) X
  #|thm SUBSET_INTER = |- ∀ X A B : 'A -> bool, SUBSET X (INTER A B) <=> SUBSET X A ∧ SUBSET X B
  #|thm EMPTY_EXISTS = |- ∀ X : 'A -> bool, ¬(X = EMPTY['A]) <=> (∃ u : 'A, IN u X)
  #|thm UNIONS_UNIONS = |- ∀ A B : ('A -> bool) -> bool, SUBSET A B ==> SUBSET (UNIONS A) (UNIONS B)
  #|thm UNIONS_IMAGE_UNIONS = |- ∀ X : (('A -> bool) -> bool) -> bool, UNIONS (UNIONS X) = UNIONS (IMAGE UNIONS['A] X)
  #|thm INTERS_SUBSET2 = |- ∀ X : 'A -> bool, ∀ A : ('A -> bool) -> bool, (∃ x : 'A -> bool, A x ∧ SUBSET x X) ==> SUBSET (INTERS A) X
  #|thm INTERS_EMPTY = |- INTERS EMPTY['A -> bool] = UNIV['A]
  #|thm preimage = |- ∀ dom : 'A -> bool, ∀ f : 'A -> 'B, ∀ Z : 'B -> bool, preimage dom f Z = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x dom ∧ IN (f x) Z) x)
  #|thm in_preimage = |- ∀ f : 'A -> 'B, ∀ x : 'A, ∀ Z : 'B -> bool, ∀ dom : 'A -> bool, IN x (preimage dom f Z) <=> IN x dom ∧ IN (f x) Z
  #|thm supp = |- ∀ f : 'A -> 'B, supp f = (λ x : 'A, ¬(f x = CHOICE UNIV['B]))
  #|thm func = |- ∀ b : 'B -> bool, ∀ a : 'A -> bool, func a b = (λ f : 'A -> 'B, (∀ x : 'A, IN x a ==> IN (f x) b) ∧ SUBSET (supp f) a)
  #|thm reflexive = |- ∀ f : 'A -> 'A -> bool, reflexive f <=> (∀ x : 'A, f x x)
  #|thm symmetric = |- ∀ f : 'A -> 'A -> bool, symmetric f <=> (∀ x y : 'A, f x y ==> f y x)
  #|thm transitive = |- ∀ f : 'A -> 'A -> bool, transitive f <=> (∀ x y z : 'A, f x y ∧ f y z ==> f x z)
  #|thm equivalence_relation = |- ∀ f : 'A -> 'A -> bool, equivalence_relation f <=> reflexive f ∧ symmetric f ∧ transitive f
  #|thm partition_DEF = |- ∀ A : 'A -> bool, ∀ SA : ('A -> bool) -> bool, partition A SA <=> UNIONS SA = A ∧ (∀ a b : 'A -> bool, IN a SA ∧ IN b SA ∧ ¬(a = b) ==> EMPTY['A] = INTER a b)
  #|thm DIFF_DIFF2 = |- ∀ X A : 'A -> bool, SUBSET A X ==> DIFF X (DIFF X A) = A
  #|thm GSPEC_THM = |- ∀ P : 'A -> bool, ∀ x : 'A, (∃ y : 'A, P y ∧ x = y) <=> P x
  #|thm CARD_GE_REFL = |- ∀ s : 'A -> bool, `>=_c` s s
  #|thm FINITE_HAS_SIZE_LEMMA = |- ∀ s : 'A -> bool, FINITE s ==> (∃ n : num, `>=_c` (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n) x)) s)
  #|thm NUM_COUNTABLE = |- COUNTABLE UNIV[num]
  #|thm NUM2_COUNTABLE = |- COUNTABLE (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ x y : num, SETSPEC `GEN%PVAR%1` T (x, y)))
  #|thm COUNTABLE_UNIONS = |- ∀ A : ('A -> bool) -> bool, COUNTABLE A ∧ (∀ a : 'A -> bool, IN a A ==> COUNTABLE a) ==> COUNTABLE (UNIONS A)
  #|thm COUNTABLE_IMAGE = |- ∀ A : 'A -> bool, ∀ B : 'B -> bool, COUNTABLE A ∧ (∃ f : 'A -> 'B, SUBSET B (IMAGE f A)) ==> COUNTABLE B
  #|thm COUNTABLE_CARD = |- ∀ A : 'A -> bool, ∀ B : 'B -> bool, COUNTABLE A ∧ `>=_c` A B ==> COUNTABLE B
  #|thm COUNTABLE_NUMSEG = |- ∀ n : num, COUNTABLE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n) x))
  #|thm FINITE_COUNTABLE = |- ∀ A : 'A -> bool, FINITE A ==> COUNTABLE A
  #|thm num_infinite = |- ¬FINITE UNIV[num]
  #|thm num_SEG_UNION = |- ∀ i : num, UNION (GSPEC (λ `GEN%PVAR%1` : num, ∃ u : num, SETSPEC `GEN%PVAR%1` (i < u) u)) (GSPEC (λ `GEN%PVAR%2` : num, ∃ m : num, SETSPEC `GEN%PVAR%2` (m <= i) m)) = UNIV[num]
  #|thm num_above_infinite = |- ∀ i : num, ¬FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ u : num, SETSPEC `GEN%PVAR%1` (i < u) u))
  #|thm INTER_FINITE = |- ∀ s t : 'A -> bool, (FINITE s ==> FINITE (INTER s t)) ∧ (FINITE t ==> FINITE (INTER s t))
  #|thm num_above_finite = |- ∀ i : num, ∀ J : num -> bool, FINITE (INTER J (GSPEC (λ `GEN%PVAR%1` : num, ∃ u : num, SETSPEC `GEN%PVAR%1` (i < u) u))) ==> FINITE J
  #|thm SUBSET_SUC = |- ∀ f : num -> 'A -> bool, (∀ i : num, SUBSET (f i) (f (SUC i))) ==> (∀ i j : num, i <= j ==> SUBSET (f i) (f j))
  #|thm SUBSET_SUC2 = |- ∀ f : num -> 'A -> bool, (∀ i : num, SUBSET (f (SUC i)) (f i)) ==> (∀ i j : num, i <= j ==> SUBSET (f j) (f i))
  #|thm INFINITE_PIGEONHOLE = |- ∀ I : 'A -> bool, ∀ f : 'A -> 'B, ∀ B : ('B -> bool) -> bool, ∀ C : 'B -> bool, ¬FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ i : 'A, SETSPEC `GEN%PVAR%1` (I i ∧ C (f i)) i)) ∧ FINITE B ∧ SUBSET C (UNIONS B) ==> (∃ b : 'B -> bool, B b ∧ ¬FINITE (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ i : 'A, SETSPEC `GEN%PVAR%2` (I i ∧ INTER C b (f i)) i)))
  #|thm real_FINITE = |- ∀ s : real -> bool, FINITE s ==> (∃ a : real, ∀ x : real, IN x s ==> real_le x a)
  #|thm UNIONS_DELETE = |- ∀ s : ('A -> bool) -> bool, UNIONS s = UNIONS (DELETE s EMPTY['A])
  #|thm SUPP = |- ∀ f : 'A -> 'B, SUPP f = (λ x : 'A, ¬(f x = CHOICE UNIV['B]))
  #|thm FUN = |- ∀ b : 'B -> bool, ∀ a : 'A -> bool, FUN a b = (λ f : 'A -> 'B, (∀ x : 'A, IN x a ==> IN (f x) b) ∧ SUBSET (SUPP f) a)
  #|thm compose = |- ∀ f : '?1 -> '?2, ∀ g : '?3 -> '?1, compose f g = (λ x : '?3, f (g x))
  #|thm COMP_ASSOC = |- ∀ f g h : num -> num, compose f (compose g h) = compose (compose f g) h
  #|thm COMP_INJ = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, INJ f s t ∧ INJ g t u ==> INJ (compose g f) s u
  #|thm COMP_SURJ = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, SURJ f s t ∧ SURJ g t u ==> SURJ (compose g f) s u
  #|thm COMP_BIJ = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ g : 'B -> 'C, ∀ u : 'C -> bool, BIJ f s t ∧ BIJ g t u ==> BIJ (compose g f) s u
  #|thm INVERSE_FN = |- ∃ INV : ('A -> 'B) -> ('A -> bool) -> ('B -> bool) -> 'B -> 'A, ∀ f : 'A -> 'B, ∀ a : 'A -> bool, ∀ b : 'B -> bool, SURJ f a b ==> INJ (INV f a b) b a ∧ (∀ x : 'B, IN x b ==> f (INV f a b x) = x)
  #|thm INVERSE_DEF = |- ∀ f : 'A -> 'B, ∀ a : 'A -> bool, ∀ b : 'B -> bool, SURJ f a b ==> INJ (INV f a b) b a ∧ (∀ x : 'B, IN x b ==> f (INV f a b x) = x)
  #|thm INVERSE_BIJ = |- ∀ f : 'A -> 'B, ∀ a : 'A -> bool, ∀ b : 'B -> bool, BIJ f a b ==> BIJ (INV f a b) b a
  #|thm INVERSE_XY = |- ∀ f : 'A -> 'B, ∀ a : 'A -> bool, ∀ b : 'B -> bool, ∀ x : 'A, ∀ y : 'B, BIJ f a b ∧ IN x a ∧ IN y b ==> (INV f a b y = x <=> f x = y)
  #|thm FINITE_BIJ = |- ∀ a : 'A -> bool, ∀ b : 'B -> bool, ∀ f : 'A -> 'B, FINITE a ∧ BIJ f a b ==> FINITE b
  #|thm FINITE_INJ = |- ∀ a : 'A -> bool, ∀ b : 'B -> bool, ∀ f : 'A -> 'B, FINITE b ∧ INJ f a b ==> FINITE a
  #|thm FINITE_BIJ2 = |- ∀ a : 'A -> bool, ∀ b : 'B -> bool, ∀ f : 'A -> 'B, FINITE b ∧ BIJ f a b ==> FINITE a
  #|thm BIJ_CARD = |- ∀ a : 'A -> bool, ∀ b : 'B -> bool, ∀ f : 'A -> 'B, FINITE a ∧ BIJ f a b ==> CARD a = CARD b
  #|thm PAIR_LEMMA = |- ∀ x : prod(num, num), ∀ i j : num, FST x = i ∧ SND x = j <=> x = (i, j)
  #|thm CARD_SING = |- ∀ u : 'A -> bool, SING u ==> CARD u = 1
  #|thm FINITE_SING = |- ∀ x : 'A, FINITE (INSERT x EMPTY['A])
  #|thm NUM_INTRO = |- ∀ f : 'A -> num, ∀ P : 'A -> bool, (∀ n : num, ∀ g : 'A, f g = n ==> P g) ==> (∀ g : 'A, P g)
  #|thm DOMAIN_EMPTY = |- ∀ b : 'B -> bool, FUN EMPTY['A] b = INSERT (λ u : 'A, CHOICE UNIV['B]) EMPTY['A -> 'B]
  #|thm DOMAIN_INSERT = |- ∀ a : 'A -> bool, ∀ b : 'B -> bool, ∀ s : 'A, ¬IN s a ==> (∃ F : ('A -> 'B) -> prod('A -> 'B, 'B), BIJ F (FUN (INSERT s a) b) (GSPEC (λ `GEN%PVAR%1` : prod('A -> 'B, 'B), ∃ u : 'A -> 'B, ∃ v : 'B, SETSPEC `GEN%PVAR%1` (IN u (FUN a b) ∧ IN v b) (u, v))))
  #|thm CARD_DELETE_CHOICE = |- ∀ a : 'A -> bool, FINITE a ∧ ¬(a = EMPTY['A]) ==> SUC (CARD (DELETE a (CHOICE a))) = CARD a
  #|thm FUN_SIZE = |- ∀ b : 'B -> bool, ∀ a : 'A -> bool, FINITE a ∧ FINITE b ==> HAS_SIZE (FUN a b) (EXP (CARD b) (CARD a))
  #|thm drop0 = |- ∀ u : prod('A, 'B), drop0 u = SND u
  #|thm drop1 = |- ∀ u : prod('A, prod('B, 'C)), drop1 u = SND (SND u)
  #|thm drop2 = |- ∀ u : prod('A, prod('B, prod('C, 'D))), drop2 u = SND (SND (SND u))
  #|thm drop3 = |- ∀ u : prod('A, prod('B, prod('C, prod('D, 'E)))), drop3 u = SND (SND (SND (SND u)))
  #|thm part0 = |- ∀ u : prod('A, 'B), part0 u = FST u
  #|thm part1 = |- ∀ u : prod('A, prod('B, 'C)), part1 u = FST (drop0 u)
  #|thm part2 = |- ∀ u : prod('A, prod('B, prod('C, 'D))), part2 u = FST (drop1 u)
  #|thm part3 = |- ∀ u : prod('A, prod('B, prod('C, prod('D, 'E)))), part3 u = FST (drop2 u)
  #|thm part4 = |- ∀ u : prod('A, prod('B, prod('C, prod('D, prod('E, 'F))))), part4 u = FST (drop3 u)
  #|thm part5 = |- ∀ u : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, 'G)))))), part5 u = FST (SND (SND (SND (SND (SND u)))))
  #|thm part6 = |- ∀ u : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, prod('G, 'H))))))), part6 u = FST (SND (SND (SND (SND (SND (SND u))))))
  #|thm part7 = |- ∀ u : prod('A, prod('B, prod('C, prod('D, prod('E, prod('F, prod('G, prod('H, 'I)))))))), part7 u = FST (SND (SND (SND (SND (SND (SND (SND u)))))))
  #|thm euclid_scale = |- ∀ t : real, ∀ f : num -> real, euclid_euclid_scale t f = (λ i : num, real_mul t (f i))
  #|thm euclid_neg = |- ∀ f : num -> real, euclid_euclid_neg f = (λ i : num, real_neg (f i))
  #|thm euclid_plus = |- ∀ f g : num -> real, euclid_euclid_plus f g = (λ i : num, real_add (f i) (g i))
  #|thm euclid = |- ∀ n : num, ∀ v : num -> real, euclid_euclid n v <=> (∀ m : num, n <= m ==> v m = real_of_num 0)
  #|thm euclidean = |- ∀ v : num -> real, euclid_euclidean v <=> (∃ n : num, euclid_euclid n v)
  #|thm euclid_minus = |- ∀ f g : num -> real, euclid_euclid_minus f g = (λ i : num, real_sub (f i) (g i))
  #|thm euclid0 = |- euclid_euclid0 = (λ i : num, real_of_num 0)
  #|thm coord = |- ∀ f : num -> real, ∀ i : num, euclid_coord i f = f i
  #|thm dot = |- ∀ f g : num -> real, euclid_dot f g = LET (λ n : num, LET_END (psum (0, n) (λ i : num, real_mul (f i) (g i)))) (min_num (λ m : num, euclid_euclid m f ∧ euclid_euclid m g))
  #|thm norm = |- ∀ f : num -> real, euclid_norm f = sqrt (euclid_dot f f)
  #|thm d_euclid = |- ∀ f g : num -> real, euclid_d_euclid f g = euclid_norm (euclid_euclid_minus f g)
  #|thm sum_vector_EXISTS = |- ∃ sum_vector : prod(num, num) -> (num -> num -> real) -> num -> real, (∀ f : num -> num -> real, ∀ n : num, sum_vector (n, 0) f = (λ n : num, real_of_num 0)) ∧ (∀ f : num -> num -> real, ∀ m n : num, sum_vector (n, SUC m) f = euclid_euclid_plus (sum_vector (n, m) f) (f (n + m)))
  #|thm sum_vector = |- (∀ f : num -> num -> real, ∀ n : num, sum_vector (n, 0) f = (λ n : num, real_of_num 0)) ∧ (∀ f : num -> num -> real, ∀ m n : num, sum_vector (n, SUC m) f = euclid_euclid_plus (sum_vector (n, m) f) (f (n + m)))
  #|thm mk_segment = |- ∀ x y : num -> real, euclid_mk_segment x y = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ a : real, real_le (real_of_num 0) a ∧ real_le a (real_of_num 1) ∧ u = euclid_euclid_plus (euclid_euclid_scale a x) (euclid_euclid_scale (real_sub (real_of_num 1) a) y)) u)
  #|thm mk_open_segment = |- ∀ x y : num -> real, euclid_mk_open_segment x y = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ a : real, real_lt (real_of_num 0) a ∧ real_lt a (real_of_num 1) ∧ u = euclid_euclid_plus (euclid_euclid_scale a x) (euclid_euclid_scale (real_sub (real_of_num 1) a) y)) u)
  #|thm convex = |- ∀ S : (num -> real) -> bool, euclid_convex S <=> (∀ x y : num -> real, S x ∧ S y ==> SUBSET (euclid_mk_segment x y) S)
  #|thm convex_hull = |- ∀ S : (num -> real) -> bool, euclid_convex_hull S = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ f : num -> num -> real, ∃ alpha : num -> real, ∃ m : num, (∀ n : num, n < m ==> S (f n)) ∧ psum (0, m) alpha = real_of_num 1 ∧ (∀ n : num, n < m ==> real_le (real_of_num 0) (alpha n)) ∧ u = sum_vector (0, m) (λ n : num, euclid_euclid_scale (alpha n) (f n))) u)
  #|thm affine_hull = |- ∀ S : (num -> real) -> bool, euclid_affine_hull S = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ f : num -> num -> real, ∃ alpha : num -> real, ∃ m : num, (∀ n : num, n < m ==> S (f n)) ∧ psum (0, m) alpha = real_of_num 1 ∧ u = sum_vector (0, m) (λ n : num, euclid_euclid_scale (alpha n) (f n))) u)
  #|thm mk_line = |- ∀ x y : num -> real, euclid_mk_line x y = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ z : num -> real, SETSPEC `GEN%PVAR%1` (∃ t : real, z = euclid_euclid_plus (euclid_euclid_scale t x) (euclid_euclid_scale (real_sub (real_of_num 1) t) y)) z)
  #|thm affine = |- ∀ S : (num -> real) -> bool, euclid_affine S <=> (∀ x y : num -> real, S x ∧ S y ==> SUBSET (euclid_mk_line x y) S)
  #|thm affine_dim = |- ∀ n : num, ∀ S : (num -> real) -> bool, euclid_affine_dim n S <=> (∃ T : (num -> real) -> bool, HAS_SIZE T (SUC n) ∧ euclid_affine_hull T = euclid_affine_hull S) ∧ (∀ T : (num -> real) -> bool, ∀ m : num, HAS_SIZE T (SUC m) ∧ m < n ==> ¬(euclid_affine_hull T = euclid_affine_hull S))
  #|thm collinear = |- ∀ S : (num -> real) -> bool, euclid_collinear S <=> (∃ n : num, euclid_affine_dim n S ∧ n < 2)
  #|thm coplanar = |- ∀ S : (num -> real) -> bool, euclid_coplanar S <=> (∃ n : num, euclid_affine_dim n S ∧ n < 3)
  #|thm line = |- ∀ L : (num -> real) -> bool, euclid_line L <=> euclid_affine L ∧ euclid_affine_dim 1 L
  #|thm plane = |- ∀ P : (num -> real) -> bool, euclid_plane P <=> euclid_affine P ∧ euclid_affine_dim 2 P
  #|thm space = |- ∀ R : (num -> real) -> bool, euclid_space R <=> euclid_affine R ∧ euclid_affine_dim 3 R
  #|thm mk_open_half_set = |- ∀ L S : (num -> real) -> bool, euclid_mk_open_half_set L S = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ t : real, ∃ v c : num -> real, L v ∧ S c ∧ real_lt (real_of_num 0) t ∧ u = euclid_euclid_plus (euclid_euclid_scale t (euclid_euclid_minus c v)) (euclid_euclid_scale (real_sub (real_of_num 1) t) v)) u)
  #|thm mk_half_set = |- ∀ L S : (num -> real) -> bool, euclid_mk_half_set L S = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ u : num -> real, SETSPEC `GEN%PVAR%1` (∃ t : real, ∃ v c : num -> real, L v ∧ S c ∧ real_le (real_of_num 0) t ∧ u = euclid_euclid_plus (euclid_euclid_scale t (euclid_euclid_minus c v)) (euclid_euclid_scale (real_sub (real_of_num 1) t) v)) u)
  #|thm mk_angle = |- ∀ y x z : num -> real, euclid_mk_angle x y z = UNION (euclid_mk_half_set (INSERT x EMPTY[num -> real]) (INSERT y EMPTY[num -> real])) (euclid_mk_half_set (INSERT x EMPTY[num -> real]) (INSERT z EMPTY[num -> real]))
  #|thm mk_signed_angle = |- ∀ y x z : num -> real, euclid_mk_signed_angle x y z = (euclid_mk_half_set (INSERT x EMPTY[num -> real]) (INSERT y EMPTY[num -> real]), euclid_mk_half_set (INSERT x EMPTY[num -> real]) (INSERT z EMPTY[num -> real]))
  #|thm mk_convex_cone = |- ∀ v : num -> real, ∀ S : (num -> real) -> bool, euclid_mk_convex_cone v S = euclid_mk_half_set (INSERT v EMPTY[num -> real]) (euclid_convex_hull S)
  #|thm packing = |- ∀ S : (num -> real) -> bool, euclid_packing S <=> (∀ x y : num -> real, S x ∧ S y ∧ real_lt (euclid_d_euclid x y) (real_of_num 2) ==> x = y)
  #|thm saturated_packing = |- ∀ S : (num -> real) -> bool, euclid_saturated_packing S <=> euclid_packing S ∧ (∀ z : num -> real, euclid_affine_hull S z ==> (∃ x : num -> real, S x ∧ real_lt (euclid_d_euclid x z) (real_of_num 2)))
  #|thm cross_product3 = |- ∀ v2 v1 : num -> real, euclid_cross_product3 v1 v2 = LET (λ x1 x2 x3 : real, LET_END (LET (λ y1 y2 y3 : real, LET_END (λ k : num, COND (k = 0) (real_sub (real_mul x2 y3) (real_mul x3 y2)) (COND (k = 1) (real_sub (real_mul x3 y1) (real_mul x1 y3)) (COND (k = 2) (real_sub (real_mul x1 y2) (real_mul x2 y1)) (real_of_num 0))))) (v2 0) (v2 1) (v2 2))) (v1 0) (v1 1) (v1 2)
  #|thm triple_product = |- ∀ v1 v2 v3 : num -> real, euclid_triple_product v1 v2 v3 = euclid_dot v1 (euclid_cross_product3 v2 v3)
  #|thm mk_triangle = |- ∀ v2 v3 v1 : num -> real, euclid_mk_triangle v1 v2 v3 = UNION (euclid_mk_segment v1 v2) (UNION (euclid_mk_segment v2 v3) (euclid_mk_segment v3 v1))
  #|thm mk_interior_triangle = |- ∀ v3 v1 v2 : num -> real, euclid_mk_interior_triangle v1 v2 v3 = INTER (euclid_mk_open_half_set (euclid_mk_line v1 v2) (INSERT v3 EMPTY[num -> real])) (INTER (euclid_mk_open_half_set (euclid_mk_line v2 v3) (INSERT v1 EMPTY[num -> real])) (euclid_mk_open_half_set (euclid_mk_line v3 v1) (INSERT v2 EMPTY[num -> real])))
  #|thm mk_triangular_region = |- ∀ v1 v2 v3 : num -> real, euclid_mk_triangular_region v1 v2 v3 = UNION (euclid_mk_triangle v1 v2 v3) (euclid_mk_interior_triangle v1 v2 v3)
  #|thm metric_space = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) <=> (∀ x y z : 'A, X x ∧ X y ∧ X z ==> real_le (real_of_num 0) (d x y) ∧ (real_of_num 0 = d x y <=> x = y) ∧ d x y = d y x ∧ real_le (d x z) (real_add (d x y) (d y z)))
  #|thm set_translate = |- ∀ X : (num -> real) -> bool, ∀ v : num -> real, euclid_set_translate v X = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ z : num -> real, SETSPEC `GEN%PVAR%1` (∃ x : num -> real, X x ∧ z = euclid_euclid_plus v x) z)
  #|thm set_scale = |- ∀ X : (num -> real) -> bool, ∀ r : real, euclid_set_scale r X = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ z : num -> real, SETSPEC `GEN%PVAR%1` (∃ x : num -> real, X x ∧ z = euclid_euclid_scale r x) z)
  #|thm mk_rectangle = |- ∀ a b : num -> real, euclid_mk_rectangle a b = GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ z : num -> real, SETSPEC `GEN%PVAR%1` (∀ i : num, real_le (a i) (z i) ∧ real_lt (z i) (b i)) z)
  #|thm one_vec = |- ∀ n : num, euclid_one_vec n = (λ i : num, COND (i < n) (real_of_num 1) (real_of_num 0))
  #|thm mk_cube = |- ∀ n : num, ∀ v : num -> int, ∀ k : num, euclid_mk_cube n k v = LET (λ r : real, LET_END (LET (λ vv : num -> real, LET_END (euclid_mk_rectangle (euclid_euclid_scale r vv) (euclid_euclid_scale r (euclid_euclid_plus vv (euclid_one_vec n))))) (λ i : num, real_of_int (v i)))) (twopow (int_neg (int_of_num k)))
  #|thm inner_cube = |- ∀ k : num, ∀ A : (num -> real) -> bool, ∀ n : num, euclid_inner_cube n k A = GSPEC (λ `GEN%PVAR%1` : num -> int, ∃ v : num -> int, SETSPEC `GEN%PVAR%1` (SUBSET (euclid_mk_cube n k v) A ∧ (∀ i : num, n < i ==> int_of_num 0 = v i)) v)
  #|thm outer_cube = |- ∀ k : num, ∀ A : (num -> real) -> bool, ∀ n : num, euclid_outer_cube n k A = GSPEC (λ `GEN%PVAR%1` : num -> int, ∃ v : num -> int, SETSPEC `GEN%PVAR%1` (¬(INTER (euclid_mk_cube n k v) A = EMPTY[num -> real]) ∧ (∀ i : num, n < i ==> int_of_num 0 = v i)) v)
  #|thm inner_vol = |- ∀ A : (num -> real) -> bool, ∀ n k : num, euclid_inner_vol n k A = real_mul (real_of_num (CARD (euclid_inner_cube n k A))) (twopow (int_neg (int_of_num (n * k))))
  #|thm outer_vol = |- ∀ A : (num -> real) -> bool, ∀ n k : num, euclid_outer_vol n k A = real_mul (real_of_num (CARD (euclid_outer_cube n k A))) (twopow (int_neg (int_of_num (n * k))))
  #|thm euclid_bounded = |- ∀ A : (num -> real) -> bool, euclid_euclid_bounded A <=> (∃ R : real, ∀ x : num -> real, ∀ i : num, A x ==> real_lt (x i) R)
  #|thm vol = |- ∀ n : num, ∀ A : (num -> real) -> bool, euclid_vol n A = lim (λ k : num, euclid_outer_vol n k A)
  #|thm SER_APPROX1 = |- ∀ s : real, ∀ f g : num -> real, sums f s ∧ summable g ==> (∀ k : num, (∀ n : num, real_le (real_abs (f (n + k))) (g (n + k))) ==> real_le (real_sub s (psum (0, k) f)) (suminf (λ n : num, g (n + k))))
  #|thm SER_APPROX = |- ∀ s : real, ∀ f g : num -> real, sums f s ∧ (∀ n : num, real_le (real_abs (f n)) (g n)) ∧ summable g ==> (∀ k : num, real_le (real_abs (real_sub s (psum (0, k) f))) (suminf (λ n : num, g (n + k))))
  #|thm PI_EST = |- ∀ n : num, 1 <= n ==> real_le (real_abs (real_sub (real_sub (real_sub (real_div (real_of_num 4) (real_of_num (8 * n + 1))) (real_div (real_of_num 2) (real_of_num (8 * n + 4)))) (real_div (real_of_num 1) (real_of_num (8 * n + 5)))) (real_div (real_of_num 1) (real_of_num (8 * n + 6))))) (real_div (real_of_num 622) (real_of_num 819))
  #|thm pi_fun = |- ∀ n : num, trig_pi_fun n = real_mul (real_inv (real_pow (real_of_num 16) n)) (real_sub (real_sub (real_sub (real_div (real_of_num 4) (real_of_num (8 * n + 1))) (real_div (real_of_num 2) (real_of_num (8 * n + 4)))) (real_div (real_of_num 1) (real_of_num (8 * n + 5)))) (real_div (real_of_num 1) (real_of_num (8 * n + 6))))
  #|thm pi_bound_fun = |- ∀ n : num, trig_pi_bound_fun n = COND (n = 0) (real_of_num 8) (real_mul (real_div (real_of_num 15) (real_of_num 16)) (real_inv (real_pow (real_of_num 16) n)))
  #|thm PI_EST2 = |- ∀ k : num, real_le (real_abs (trig_pi_fun k)) (trig_pi_bound_fun k)
  #|thm GP16 = |- ∀ k : num, sums (λ n : num, real_mul (real_inv (real_pow (real_of_num 16) k)) (real_inv (real_pow (real_of_num 16) n))) (real_mul (real_inv (real_pow (real_of_num 16) k)) (real_div (real_of_num 16) (real_of_num 15)))
  #|thm GP16a = |- ∀ k : num, 0 < k ==> sums (λ n : num, trig_pi_bound_fun (n + k)) (real_inv (real_pow (real_of_num 16) k))
  #|thm PI_SER = |- ∀ k : num, 0 < k ==> real_le (real_abs (real_sub pi (psum (0, k) trig_pi_fun))) (real_inv (real_pow (real_of_num 16) k))
  #|thm inv_twopow = |- ∀ n : num, real_inv (real_pow (real_of_num 16) n) = twopow (int_neg (int_of_num (4 * n)))
  #|
  #|state pair_def dirac_delta
  #|state pair_def min_num
  #|state pair_def max_real
  #|state pair_def min_real
  #|state pair_def deriv
  #|state pair_def deriv2
  #|state pair_def (|- prod = `@` (λ prod : prod(num, prod(num, prod(num, num))) -> prod(num, num) -> (num -> real) -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ f : num -> real, ∀ n : num, prod _v1 (n, 0) f = real_of_num 1) ∧ (∀ f : num -> real, ∀ m n : num, prod _v1 (n, SUC m) f = real_mul (prod _v1 (n, m) f) (f (n + m)))) (112, 114, 111, 100))
  #|state pair_def preimage
  #|state pair_def supp
  #|state pair_def func
  #|state pair_def reflexive
  #|state pair_def symmetric
  #|state pair_def transitive
  #|state pair_def equivalence_relation
  #|state pair_def partition_DEF
  #|state pair_def SUPP
  #|state pair_def FUN
  #|state pair_def compose
  #|state pair_def (|- INV['A, 'B] = `@` (λ INV : prod(num, prod(num, num)) -> ('A -> 'B) -> ('A -> bool) -> ('B -> bool) -> 'B -> 'A, ∀ _v1 : prod(num, prod(num, num)), ∀ f : 'A -> 'B, ∀ a : 'A -> bool, ∀ b : 'B -> bool, SURJ f a b ==> INJ (INV _v1 f a b) b a ∧ (∀ x : 'B, IN x b ==> f (INV _v1 f a b x) = x)) (73, 78, 86))
  #|state pair_def drop0
  #|state pair_def drop1
  #|state pair_def drop2
  #|state pair_def drop3
  #|state pair_def part0
  #|state pair_def part1
  #|state pair_def part2
  #|state pair_def part3
  #|state pair_def part4
  #|state pair_def part5
  #|state pair_def part6
  #|state pair_def part7
  #|state pair_def euclid_scale
  #|state pair_def euclid_neg
  #|state pair_def euclid_plus
  #|state pair_def euclid
  #|state pair_def euclidean
  #|state pair_def euclid_minus
  #|state pair_def euclid0
  #|state pair_def coord
  #|state pair_def dot
  #|state pair_def norm
  #|state pair_def d_euclid
  #|state pair_def (|- sum_vector = `@` (λ sum_vector : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> prod(num, num) -> (num -> num -> real) -> num -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), (∀ f : num -> num -> real, ∀ n : num, sum_vector _v1 (n, 0) f = (λ n : num, real_of_num 0)) ∧ (∀ f : num -> num -> real, ∀ m n : num, sum_vector _v1 (n, SUC m) f = euclid_euclid_plus (sum_vector _v1 (n, m) f) (f (n + m)))) (115, 117, 109, 95, 118, 101, 99, 116, 111, 114))
  #|state pair_def mk_segment
  #|state pair_def mk_open_segment
  #|state pair_def convex
  #|state pair_def convex_hull
  #|state pair_def affine_hull
  #|state pair_def mk_line
  #|state pair_def affine
  #|state pair_def affine_dim
  #|state pair_def collinear
  #|state pair_def coplanar
  #|state pair_def line
  #|state pair_def plane
  #|state pair_def space
  #|state pair_def mk_open_half_set
  #|state pair_def mk_half_set
  #|state pair_def mk_angle
  #|state pair_def mk_signed_angle
  #|state pair_def mk_convex_cone
  #|state pair_def packing
  #|state pair_def saturated_packing
  #|state pair_def cross_product3
  #|state pair_def triple_product
  #|state pair_def mk_triangle
  #|state pair_def mk_interior_triangle
  #|state pair_def mk_triangular_region
  #|state pair_def metric_space
  #|state pair_def set_translate
  #|state pair_def set_scale
  #|state pair_def mk_rectangle
  #|state pair_def one_vec
  #|state pair_def mk_cube
  #|state pair_def inner_cube
  #|state pair_def outer_cube
  #|state pair_def inner_vol
  #|state pair_def outer_vol
  #|state pair_def euclid_bounded
  #|state pair_def vol
  #|state pair_def pi_fun
  #|state pair_def pi_bound_fun
  #|state spec ["prod"] prod_EXISTS => prod_DEF
  #|state spec ["INV"] INVERSE_FN => INVERSE_DEF
  #|state spec ["sum_vector"] sum_vector_EXISTS => sum_vector

///|
fn init {
  @theory.register_interface("Jordan/misc_defs_and_lemmas", theory_interface)
}

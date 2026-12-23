// Checked-in human-readable theory interface for Jordan/metric_spaces.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/jordan/metric_spaces`.

///|
pub let theory_interface : String =
  #|theory "Jordan/metric_spaces"
  #|
  #|const euclid_proj : num -> (num -> real) -> num -> real
  #|const euclid_topology_ : (('A -> bool) -> bool) -> bool
  #|const euclid_open_ : (('A -> bool) -> bool) -> ('A -> bool) -> bool
  #|const euclid_closed_ : (('A -> bool) -> bool) -> ('A -> bool) -> bool
  #|const euclid_closure : (('A -> bool) -> bool) -> ('A -> bool) -> 'A -> bool
  #|const euclid_induced_top : (('A -> bool) -> bool) -> ('A -> bool) -> ('A -> bool) -> bool
  #|const euclid_open_ball : prod('A -> bool, 'A -> 'A -> real) -> 'A -> real -> 'A -> bool
  #|const euclid_closed_ball : prod('A -> bool, 'A -> 'A -> real) -> 'A -> real -> 'A -> bool
  #|const euclid_open_balls : prod('A -> bool, 'A -> 'A -> real) -> ('A -> bool) -> bool
  #|const euclid_top_of_metric : prod('A -> bool, 'A -> 'A -> real) -> ('A -> bool) -> bool
  #|const euclid_gen : (('A -> bool) -> bool) -> ('A -> bool) -> bool
  #|const euclid_continuous : ('A -> 'B) -> (('A -> bool) -> bool) -> (('B -> bool) -> bool) -> bool
  #|const euclid_metric_continuous_pt : ('A -> 'B) -> prod('A -> bool, 'A -> 'A -> real) -> prod('B -> bool, 'B -> 'B -> real) -> 'A -> bool
  #|const euclid_metric_continuous : ('A -> 'B) -> prod('A -> bool, 'A -> 'A -> real) -> prod('B -> bool, 'B -> 'B -> real) -> bool
  #|const euclid_sequence : ('A -> bool) -> (num -> 'A) -> bool
  #|const euclid_converge : prod('A -> bool, 'A -> 'A -> real) -> (num -> 'A) -> bool
  #|const euclid_cauchy_seq : prod('A -> bool, 'A -> 'A -> real) -> (num -> 'A) -> bool
  #|const euclid_complete : prod('A -> bool, 'A -> 'A -> real) -> bool
  #|const euclid_totally_bounded : prod('A -> bool, 'A -> 'A -> real) -> bool
  #|const euclid_dense : (('A -> bool) -> bool) -> ('A -> bool) -> bool
  #|const euclid_hausdorff : (('A -> bool) -> bool) -> bool
  #|const euclid_compact : (('A -> bool) -> bool) -> ('A -> bool) -> bool
  #|const euclid_uniformly_continuous : ('A -> 'B) -> prod('A -> bool, 'A -> 'A -> real) -> prod('B -> bool, 'B -> 'B -> real) -> bool
  #|const euclid_metric_bounded : prod('A -> bool, 'A -> 'A -> real) -> bool
  #|const euclid_homeomorphism : ('A -> 'B) -> (('A -> bool) -> bool) -> (('B -> bool) -> bool) -> bool
  #|const euclid_d_real : real -> real -> real
  #|const euclid_joinf : (real -> 'A) -> (real -> 'A) -> real -> real -> 'A
  #|const euclid_connected : (('A -> bool) -> bool) -> ('A -> bool) -> bool
  #|const euclid_component : (('A -> bool) -> bool) -> 'A -> 'A -> bool
  #|const euclid_path : (('A -> bool) -> bool) -> 'A -> 'A -> bool
  #|const euclid_path_component : (('A -> bool) -> bool) -> 'A -> 'A -> bool
  #|const euclid_loc_path_conn : (('A -> bool) -> bool) -> bool
  #|
  #|def euclid_proj = (λ _v1 : num, λ _v2 : num -> real, λ j : num, COND (j = 0) (_v2 _v1) (real_of_num 0))
  #|def euclid_topology_['A] = (λ _v1 : ('A -> bool) -> bool, ∀ A B : 'A -> bool, ∀ V : ('A -> bool) -> bool, _v1 EMPTY['A] ∧ (_v1 A ∧ _v1 B ==> _v1 (INTER A B)) ∧ (SUBSET V _v1 ==> _v1 (UNIONS V)))
  #|def euclid_open_['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 : 'A -> bool, _v1 _v2)
  #|def euclid_closed_['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 : 'A -> bool, SUBSET _v2 (UNIONS _v1) ∧ euclid_open_ _v1 (DIFF (UNIONS _v1) _v2))
  #|def euclid_closure['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 : 'A -> bool, INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ B : 'A -> bool, SETSPEC `GEN%PVAR%1` (euclid_closed_ _v1 B ∧ SUBSET _v2 B) B)))
  #|def euclid_induced_top['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 : 'A -> bool, IMAGE (λ B : 'A -> bool, INTER B _v2) _v1)
  #|def euclid_open_ball['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), λ _v2 : 'A, λ _v3 : real, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (FST _v1 _v2 ∧ FST _v1 y ∧ real_lt (SND _v1 _v2 y) _v3) y))
  #|def euclid_closed_ball['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), λ _v2 : 'A, λ _v3 : real, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (FST _v1 _v2 ∧ FST _v1 y ∧ real_le (SND _v1 _v2 y) _v3) y))
  #|def euclid_open_balls['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ B : 'A -> bool, SETSPEC `GEN%PVAR%1` (∃ x : 'A, ∃ r : real, B = euclid_open_ball (FST _v1, SND _v1) x r) B))
  #|def euclid_top_of_metric['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ A : 'A -> bool, SETSPEC `GEN%PVAR%1` (∃ F : ('A -> bool) -> bool, SUBSET F (euclid_open_balls (FST _v1, SND _v1)) ∧ A = UNIONS F) A))
  #|def euclid_gen['A] = (λ _v1 : ('A -> bool) -> bool, GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ A : 'A -> bool, SETSPEC `GEN%PVAR%1` (∃ Y : ('A -> bool) -> bool, SUBSET Y _v1 ∧ A = UNIONS Y) A))
  #|def euclid_continuous['A, 'B] = (λ _v1 : 'A -> 'B, λ _v2 : ('A -> bool) -> bool, λ _v3 : ('B -> bool) -> bool, ∀ v : 'B -> bool, IN v _v3 ==> IN (preimage (UNIONS _v2) _v1 v) _v2)
  #|def euclid_metric_continuous_pt['A, 'B] = (λ _v1 : 'A -> 'B, λ _v2 : prod('A -> bool, 'A -> 'A -> real), λ _v3 : prod('B -> bool, 'B -> 'B -> real), λ _v4 : 'A, ∀ epsilon : real, ∃ delta : real, real_lt (real_of_num 0) epsilon ==> real_lt (real_of_num 0) delta ∧ (∀ y : 'A, IN _v4 (FST _v2) ∧ IN y (FST _v2) ∧ real_lt (SND _v2 _v4 y) delta ==> real_lt (SND _v3 (_v1 _v4) (_v1 y)) epsilon))
  #|def euclid_metric_continuous['A, 'B] = (λ _v1 : 'A -> 'B, λ _v2 : prod('A -> bool, 'A -> 'A -> real), λ _v3 : prod('B -> bool, 'B -> 'B -> real), ∀ x : 'A, euclid_metric_continuous_pt _v1 (FST _v2, SND _v2) (FST _v3, SND _v3) x)
  #|def euclid_sequence['A] = (λ _v1 : 'A -> bool, λ _v2 : num -> 'A, SUBSET (IMAGE _v2 UNIV[num]) _v1)
  #|def euclid_converge['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), λ _v2 : num -> 'A, ∃ x : 'A, IN x (FST _v1) ∧ (∀ eps : real, ∃ n : num, real_lt (real_of_num 0) eps ==> (∀ i : num, n <= i ==> real_lt (SND _v1 x (_v2 i)) eps)))
  #|def euclid_cauchy_seq['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), λ _v2 : num -> 'A, euclid_sequence (FST _v1) _v2 ∧ (∀ eps : real, ∃ n : num, ∀ i j : num, real_lt (real_of_num 0) eps ∧ n <= i ∧ n <= j ==> real_lt (SND _v1 (_v2 i) (_v2 j)) eps))
  #|def euclid_complete['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), ∀ f : num -> 'A, euclid_cauchy_seq (FST _v1, SND _v1) f ==> euclid_converge (FST _v1, SND _v1) f)
  #|def euclid_totally_bounded['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), ∀ eps : real, ∃ B : ('A -> bool) -> bool, real_lt (real_of_num 0) eps ==> FINITE B ∧ (∀ b : 'A -> bool, B b ==> (∃ x : 'A, b = euclid_open_ball (FST _v1, SND _v1) x eps)) ∧ FST _v1 = UNIONS B)
  #|def euclid_dense['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 : 'A -> bool, euclid_closure _v1 _v2 = UNIONS _v1)
  #|def euclid_hausdorff['A] = (λ _v1 : ('A -> bool) -> bool, ∀ x y : 'A, UNIONS _v1 x ∧ UNIONS _v1 y ∧ ¬(x = y) ==> (∃ A B : 'A -> bool, _v1 A ∧ _v1 B ∧ A x ∧ B y ∧ INTER A B = EMPTY['A]))
  #|def euclid_compact['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 : 'A -> bool, SUBSET _v2 (UNIONS _v1) ∧ (∀ V : ('A -> bool) -> bool, SUBSET _v2 (UNIONS V) ∧ SUBSET V _v1 ==> (∃ W : ('A -> bool) -> bool, SUBSET W V ∧ FINITE W ∧ SUBSET _v2 (UNIONS W))))
  #|def euclid_uniformly_continuous['A, 'B] = (λ _v1 : 'A -> 'B, λ _v2 : prod('A -> bool, 'A -> 'A -> real), λ _v3 : prod('B -> bool, 'B -> 'B -> real), ∀ epsilon : real, ∃ delta : real, real_lt (real_of_num 0) epsilon ==> real_lt (real_of_num 0) delta ∧ (∀ x y : 'A, FST _v2 x ∧ FST _v2 y ∧ real_lt (SND _v2 x y) delta ==> real_lt (SND _v3 (_v1 x) (_v1 y)) epsilon))
  #|def euclid_metric_bounded['A] = (λ _v1 : prod('A -> bool, 'A -> 'A -> real), ∃ x : 'A, ∃ r : real, SUBSET (FST _v1) (euclid_open_ball (FST _v1, SND _v1) x r))
  #|def euclid_homeomorphism['A, 'B] = (λ _v1 : 'A -> 'B, λ _v2 : ('A -> bool) -> bool, λ _v3 : ('B -> bool) -> bool, BIJ _v1 (UNIONS _v2) (UNIONS _v3) ∧ euclid_continuous _v1 _v2 _v3 ∧ (∀ A : 'A -> bool, _v2 A ==> _v3 (IMAGE _v1 A)))
  #|def euclid_d_real = (λ _v1 _v2 : real, real_abs (real_sub _v1 _v2))
  #|def euclid_joinf['A] = (λ _v1 _v2 : real -> 'A, λ _v3 x : real, COND (real_lt x _v3) (_v1 x) (_v2 x))
  #|def euclid_connected['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 : 'A -> bool, SUBSET _v2 (UNIONS _v1) ∧ (∀ A B : 'A -> bool, _v1 A ∧ _v1 B ∧ INTER A B = EMPTY['A] ∧ SUBSET _v2 (UNION A B) ==> SUBSET _v2 A ∨ SUBSET _v2 B))
  #|def euclid_component['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 _v3 : 'A, ∃ Z : 'A -> bool, euclid_connected _v1 Z ∧ Z _v2 ∧ Z _v3)
  #|def euclid_path['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 _v3 : 'A, ∃ f : real -> 'A, ∃ a b : real, euclid_continuous f (euclid_top_of_metric (UNIV[real], euclid_d_real)) _v1 ∧ f a = _v2 ∧ f b = _v3)
  #|def euclid_path_component['A] = (λ _v1 : ('A -> bool) -> bool, λ _v2 _v3 : 'A, ∃ f : real -> 'A, ∃ a b : real, euclid_continuous f (euclid_top_of_metric (UNIV[real], euclid_d_real)) _v1 ∧ real_lt a b ∧ f a = _v2 ∧ f b = _v3 ∧ SUBSET (IMAGE f (GSPEC (λ `GEN%PVAR%1` : real, ∃ t : real, SETSPEC `GEN%PVAR%1` (real_le a t ∧ real_le t b) t))) (UNIONS _v1))
  #|def euclid_loc_path_conn['A] = (λ _v1 : ('A -> bool) -> bool, ∀ A : 'A -> bool, ∀ x : 'A, _v1 A ∧ A x ==> _v1 (euclid_path_component (euclid_induced_top _v1 A) x))
  #|
  #|thm Q_ELIM_THM = |- ∀ P : 'A -> 'B, ∀ Q : 'A -> bool, ∀ R : 'B -> bool, (∃ u : 'B, (∃ x : 'A, u = P x ∧ Q x) ∧ R u) <=> (∃ x : 'A, Q x ∧ R (P x))
  #|thm Q_ELIM_THM' = |- ∀ P : 'A -> bool, ∀ Q : 'A -> 'B, ∀ R : 'B -> bool, (∀ t : 'B, (∃ x : 'A, P x ∧ t = Q x) ==> R t) <=> (∀ x : 'A, P x ==> R (Q x))
  #|thm Q_ELIM_THM'' = |- ∀ P : 'A -> bool, ∀ Q : 'A -> 'B, ∀ R : 'B -> bool, (∀ t : 'B, (∃ x : 'A, t = Q x ∧ P x) ==> R t) <=> (∀ x : 'A, P x ==> R (Q x))
  #|thm DIFF_SUBSET = |- ∀ X A B : 'A -> bool, SUBSET A (DIFF X B) <=> SUBSET A X ∧ INTER A B = EMPTY['A]
  #|thm SUBSET_INTERS = |- ∀ X : ('A -> bool) -> bool, ∀ A : 'A -> bool, SUBSET A (INTERS X) <=> (∀ x : 'A -> bool, X x ==> SUBSET A x)
  #|thm `EQ_EMPTY#v1` = |- ∀ P : 'A -> bool, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (P x) x) = EMPTY['A] <=> (∀ x : 'A, ¬P x)
  #|thm DIFF_INTER = |- ∀ A B C : 'A -> bool, INTER (DIFF A B) C = EMPTY['A] <=> SUBSET (INTER A C) B
  #|thm SUB_IMP_INTER = |- ∀ A B C : 'A -> bool, (SUBSET A B ==> SUBSET (INTER A C) B) ∧ (SUBSET A B ==> SUBSET (INTER C A) B)
  #|thm SUBSET_UNIONS_INSERT = |- ∀ A B : 'A -> bool, ∀ C : ('A -> bool) -> bool, SUBSET A (UNIONS (INSERT B C)) <=> SUBSET (DIFF A B) (UNIONS C)
  #|thm UNIONS_DELETE2 = |- ∀ A : 'A -> bool, ∀ B : ('A -> bool) -> bool, ∀ C : 'A -> bool, SUBSET A (UNIONS B) ∧ INTER A C = EMPTY['A] ==> SUBSET A (UNIONS (DELETE B C))
  #|thm finite_subset = |- ∀ A : 'A -> bool, ∀ f : 'A -> 'B, ∀ B : 'B -> bool, SUBSET B (IMAGE f A) ∧ FINITE B ==> (∃ C : 'A -> bool, SUBSET C A ∧ FINITE C ∧ B = IMAGE f C)
  #|thm inters_singleton = |- ∀ A : 'A -> bool, INTERS (INSERT A EMPTY['A -> bool]) = A
  #|thm delete_empty = |- ∀ A : 'A -> bool, ∀ x : 'A, DELETE A x = EMPTY['A] <=> ¬(A = EMPTY['A]) ==> A = INSERT x EMPTY['A]
  #|thm inters_subset = |- ∀ A B : ('A -> bool) -> bool, SUBSET A B ==> SUBSET (INTERS B) (INTERS A)
  #|thm delete_inters = |- ∀ V : ('A -> bool) -> bool, ∀ u : 'A -> bool, V u ==> INTERS V = INTER (INTERS (DELETE V u)) u
  #|thm EQ_EMPTY = |- ∀ A : 'A -> bool, A = EMPTY['A] <=> (∀ x : 'A, ¬A x)
  #|thm UNIONS_EQ_EMPTY = |- ∀ U : ('A -> bool) -> bool, UNIONS U = EMPTY['A] <=> U = EMPTY['A -> bool] ∨ U = INSERT EMPTY['A] EMPTY['A -> bool]
  #|thm INTERS_EQ_EMPTY = |- ∀ A : ('A -> bool) -> bool, INTERS A = EMPTY['A] <=> (∀ x : 'A, ∃ a : 'A -> bool, A a ∧ ¬a x)
  #|thm CARD_SING_CONV = |- ∀ X : 'A -> bool, HAS_SIZE X 1 ==> SING X
  #|thm countable_prod = |- ∀ A : 'A -> bool, ∀ B : 'B -> bool, COUNTABLE A ∧ COUNTABLE B ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : prod('A, 'B), ∃ a : 'A, ∃ b : 'B, SETSPEC `GEN%PVAR%1` (A a ∧ B b) (a, b)))
  #|thm IMAGE_I = |- ∀ A : 'A -> bool, IMAGE I['A] A = A
  #|thm EMPTY_NOT_EXISTS = |- ∀ X : 'A -> bool, X = EMPTY['A] <=> ¬(∃ u : 'A, X u)
  #|thm DIFF_SURJ = |- ∀ f : 'A -> 'B, ∀ X : 'A -> bool, ∀ Y : 'B -> bool, BIJ f X Y ==> (∀ t : 'A -> bool, SUBSET t X ==> IMAGE f (DIFF X t) = DIFF Y (IMAGE f t))
  #|thm union_subset = |- ∀ Z1 Z2 A : 'A -> bool, SUBSET (UNION Z1 Z2) A <=> SUBSET Z1 A ∧ SUBSET Z2 A
  #|thm preimage_disjoint = |- ∀ f : 'A -> 'B, ∀ A B : 'B -> bool, ∀ X : 'A -> bool, INTER A B = EMPTY['B] ==> INTER (preimage X f A) (preimage X f B) = EMPTY['A]
  #|thm preimage_union = |- ∀ f : 'A -> 'B, ∀ A B : 'B -> bool, ∀ X Z : 'A -> bool, SUBSET Z (UNION (preimage X f A) (preimage X f B)) <=> SUBSET Z X ∧ SUBSET (IMAGE f Z) (UNION A B)
  #|thm subset_preimage = |- ∀ f : 'A -> 'B, ∀ A : 'B -> bool, ∀ X Z : 'A -> bool, SUBSET Z (preimage X f A) <=> SUBSET Z X ∧ SUBSET (IMAGE f Z) A
  #|thm preimage_unions = |- ∀ dom : 'A -> bool, ∀ f : 'A -> 'B, ∀ C : ('B -> bool) -> bool, preimage dom f (UNIONS C) = UNIONS (IMAGE (preimage dom f) C)
  #|thm preimage_subset = |- ∀ f : 'A -> 'B, ∀ X : 'A -> bool, ∀ A B : 'B -> bool, SUBSET A B ==> SUBSET (preimage X f A) (preimage X f B)
  #|thm INTER_THM = |- ∀ X : 'A -> bool, (λ B : 'A -> bool, INTER B X) = INTER X ∧ (λ B : 'A -> bool, INTER X B) = INTER X
  #|thm REAL_SUM_SQUARE_POS = |- ∀ m n : num, ∀ x : num -> real, real_le (real_of_num 0) (psum (m, n) (λ i : num, real_mul (x i) (x i)))
  #|thm twopow_pos = |- ∀ n : int, real_lt (real_of_num 0) (twopow n)
  #|thm twopow_double = |- ∀ n : num, real_mul (real_of_num 2) (twopow (int_neg (int_of_num (n + 1)))) = twopow (int_neg (int_of_num n))
  #|thm min_finite = |- ∀ X : real -> bool, FINITE X ∧ ¬(X = EMPTY[real]) ==> (∃ delta : real, X delta ∧ (∀ x : real, X x ==> real_le delta x))
  #|thm min_finite_delta = |- ∀ c : real, ∀ X : real -> bool, FINITE X ∧ (∀ x : real, X x ==> real_lt c x) ==> (∃ delta : real, real_lt c delta ∧ (∀ x : real, X x ==> real_le delta x))
  #|thm union_closed_interval = |- ∀ a b c : real, real_le a b ∧ real_le b c ==> UNION (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_lt x b) x)) (GSPEC (λ `GEN%PVAR%2` : real, ∃ x : real, SETSPEC `GEN%PVAR%2` (real_le b x ∧ real_le x c) x)) = GSPEC (λ `GEN%PVAR%3` : real, ∃ x : real, SETSPEC `GEN%PVAR%3` (real_le a x ∧ real_le x c) x)
  #|thm real_half_LT = |- ∀ x y z : real, real_lt x (real_div z (real_of_num 2)) ∧ real_lt y (real_div z (real_of_num 2)) ==> real_lt (real_add x y) z
  #|thm real_half_LE = |- ∀ x y z : real, real_lt x (real_div z (real_of_num 2)) ∧ real_le y (real_div z (real_of_num 2)) ==> real_lt (real_add x y) z
  #|thm real_half_EL = |- ∀ x y z : real, real_le x (real_div z (real_of_num 2)) ∧ real_lt y (real_div z (real_of_num 2)) ==> real_lt (real_add x y) z
  #|thm real_half_LLE = |- ∀ x y z : real, real_le x (real_div z (real_of_num 2)) ∧ real_le y (real_div z (real_of_num 2)) ==> real_le (real_add x y) z
  #|thm interval_finite = |- ∀ N : num, FINITE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (∃ j : num, real_abs x = real_of_num j ∧ j <= N) x))
  #|thm euclid_add_closure = |- ∀ f g : num -> real, ∀ n : num, euclid_euclid n f ∧ euclid_euclid n g ==> euclid_euclid n (euclid_euclid_plus f g)
  #|thm euclid_scale_closure = |- ∀ n : num, ∀ t : real, ∀ f : num -> real, euclid_euclid n f ==> euclid_euclid n (euclid_euclid_scale t f)
  #|thm euclid_neg_closure = |- ∀ f : num -> real, ∀ n : num, euclid_euclid n f ==> euclid_euclid n (euclid_euclid_neg f)
  #|thm euclid_sub_closure = |- ∀ f g : num -> real, ∀ n : num, euclid_euclid n f ∧ euclid_euclid n g ==> euclid_euclid n (euclid_euclid_minus f g)
  #|thm neg_dim = |- ∀ f : num -> real, ∀ n : num, euclid_euclid n f <=> euclid_euclid n (euclid_euclid_neg f)
  #|thm euclid_updim = |- ∀ f : num -> real, ∀ m n : num, m <= n ∧ euclid_euclid m f ==> euclid_euclid n f
  #|thm euclidean_add_closure = |- ∀ f g : num -> real, euclid_euclidean f ∧ euclid_euclidean g ==> euclid_euclidean (euclid_euclid_plus f g)
  #|thm euclidean_sub_closure = |- ∀ f g : num -> real, euclid_euclidean f ∧ euclid_euclidean g ==> euclid_euclidean (euclid_euclid_minus f g)
  #|thm euclidean_scale_closure = |- ∀ s : real, ∀ f : num -> real, euclid_euclidean f ==> euclid_euclidean (euclid_euclid_scale s f)
  #|thm euclidean_neg_closure = |- ∀ f : num -> real, euclid_euclidean f ==> euclid_euclidean (euclid_euclid_neg f)
  #|thm euclid_add_comm = |- ∀ f g : num -> real, euclid_euclid_plus f g = euclid_euclid_plus g f
  #|thm euclid_add_assoc = |- ∀ f g h : num -> real, euclid_euclid_plus (euclid_euclid_plus f g) h = euclid_euclid_plus f (euclid_euclid_plus g h)
  #|thm euclid_lzero = |- ∀ f : num -> real, euclid_euclid_plus euclid_euclid0 f = f
  #|thm euclid_rzero = |- ∀ f : num -> real, euclid_euclid_plus f euclid_euclid0 = f
  #|thm euclid_ldistrib = |- ∀ f g : num -> real, ∀ r : real, euclid_euclid_scale r (euclid_euclid_plus f g) = euclid_euclid_plus (euclid_euclid_scale r f) (euclid_euclid_scale r g)
  #|thm euclid_rdistrib = |- ∀ f : num -> real, ∀ r s : real, euclid_euclid_scale (real_add r s) f = euclid_euclid_plus (euclid_euclid_scale r f) (euclid_euclid_scale s f)
  #|thm euclid_scale_act = |- ∀ r s : real, ∀ f : num -> real, euclid_euclid_scale r (euclid_euclid_scale s f) = euclid_euclid_scale (real_mul r s) f
  #|thm euclid_scale_one = |- ∀ f : num -> real, euclid_euclid_scale (real_of_num 1) f = f
  #|thm euclid_neg_sum = |- ∀ x y : num -> real, euclid_euclid_minus (euclid_euclid_neg x) (euclid_euclid_neg y) = euclid_euclid_neg (euclid_euclid_minus x y)
  #|thm trivial_lin_combo = |- ∀ x : num -> real, ∀ t : real, euclid_euclid_plus (euclid_euclid_scale t x) (euclid_euclid_scale (real_sub (real_of_num 1) t) x) = x
  #|thm dot_euclid = |- ∀ p : num, ∀ f g : num -> real, euclid_euclid p f ∧ euclid_euclid p g ==> euclid_dot f g = psum (0, p) (λ i : num, real_mul (f i) (g i))
  #|thm dot_updim = |- ∀ f g : num -> real, ∀ m n : num, m <= n ∧ euclid_euclid m f ∧ euclid_euclid m g ==> euclid_dot f g = psum (0, n) (λ i : num, real_mul (f i) (g i))
  #|thm dot_nonneg = |- ∀ f : num -> real, real_le (real_of_num 0) (euclid_dot f f)
  #|thm dot_comm = |- ∀ f g : num -> real, euclid_dot f g = euclid_dot g f
  #|thm dot_neg = |- ∀ f g : num -> real, euclid_dot (euclid_euclid_neg f) g = real_neg (euclid_dot f g)
  #|thm dot_neg2 = |- ∀ f g : num -> real, euclid_dot f (euclid_euclid_neg g) = real_neg (euclid_dot f g)
  #|thm dot_scale = |- ∀ n : num, ∀ f g : num -> real, ∀ s : real, euclid_euclid n f ∧ euclid_euclid n g ==> euclid_dot (euclid_euclid_scale s f) g = real_mul s (euclid_dot f g)
  #|thm dot_scale_euclidean = |- ∀ f g : num -> real, ∀ s : real, euclid_euclidean f ∧ euclid_euclidean g ==> euclid_dot (euclid_euclid_scale s f) g = real_mul s (euclid_dot f g)
  #|thm dot_scale2 = |- ∀ n : num, ∀ f g : num -> real, ∀ s : real, euclid_euclid n f ∧ euclid_euclid n g ==> euclid_dot f (euclid_euclid_scale s g) = real_mul s (euclid_dot f g)
  #|thm dot_scale2_euclidean = |- ∀ f g : num -> real, ∀ s : real, euclid_euclidean f ∧ euclid_euclidean g ==> euclid_dot f (euclid_euclid_scale s g) = real_mul s (euclid_dot f g)
  #|thm dot_linear = |- ∀ n : num, ∀ f g h : num -> real, euclid_euclid n f ∧ euclid_euclid n g ∧ euclid_euclid n h ==> euclid_dot (euclid_euclid_plus f g) h = real_add (euclid_dot f h) (euclid_dot g h)
  #|thm dot_minus_linear = |- ∀ n : num, ∀ f g h : num -> real, euclid_euclid n f ∧ euclid_euclid n g ∧ euclid_euclid n h ==> euclid_dot (euclid_euclid_minus f g) h = real_sub (euclid_dot f h) (euclid_dot g h)
  #|thm dot_linear_euclidean = |- ∀ f g h : num -> real, euclid_euclidean f ∧ euclid_euclidean g ∧ euclid_euclidean h ==> euclid_dot (euclid_euclid_plus f g) h = real_add (euclid_dot f h) (euclid_dot g h)
  #|thm dot_minus_linear_euclidean = |- ∀ f g h : num -> real, euclid_euclidean f ∧ euclid_euclidean g ∧ euclid_euclidean h ==> euclid_dot (euclid_euclid_minus f g) h = real_sub (euclid_dot f h) (euclid_dot g h)
  #|thm dot_linear2 = |- ∀ n : num, ∀ f g h : num -> real, euclid_euclid n f ∧ euclid_euclid n g ∧ euclid_euclid n h ==> euclid_dot h (euclid_euclid_plus f g) = real_add (euclid_dot h f) (euclid_dot h g)
  #|thm dot_linear2_euclidean = |- ∀ f g h : num -> real, euclid_euclidean f ∧ euclid_euclidean g ∧ euclid_euclidean h ==> euclid_dot h (euclid_euclid_plus f g) = real_add (euclid_dot h f) (euclid_dot h g)
  #|thm dot_minus_linear2 = |- ∀ n : num, ∀ f g h : num -> real, euclid_euclid n f ∧ euclid_euclid n g ∧ euclid_euclid n h ==> euclid_dot h (euclid_euclid_minus f g) = real_sub (euclid_dot h f) (euclid_dot h g)
  #|thm dot_minus_linear2_euclidean = |- ∀ f g h : num -> real, euclid_euclidean f ∧ euclid_euclidean g ∧ euclid_euclidean h ==> euclid_dot h (euclid_euclid_minus f g) = real_sub (euclid_dot h f) (euclid_dot h g)
  #|thm dot_rzero = |- ∀ f : num -> real, euclid_dot f euclid_euclid0 = real_of_num 0
  #|thm dot_lzero = |- ∀ f : num -> real, euclid_dot euclid_euclid0 f = real_of_num 0
  #|thm dot_zero = |- ∀ f : num -> real, ∀ n : num, euclid_euclid n f ∧ euclid_dot f f = real_of_num 0 ==> f = euclid_euclid0
  #|thm dot_zero_euclidean = |- ∀ f : num -> real, euclid_euclidean f ∧ euclid_dot f f = real_of_num 0 ==> f = euclid_euclid0
  #|thm norm_nonneg = |- ∀ f : num -> real, real_le (real_of_num 0) (euclid_norm f)
  #|thm norm_neg = |- ∀ f : num -> real, euclid_norm (euclid_euclid_neg f) = euclid_norm f
  #|thm cauchy_schwartz = |- ∀ f g : num -> real, euclid_euclidean f ∧ euclid_euclidean g ==> real_le (real_abs (euclid_dot f g)) (real_mul (euclid_norm f) (euclid_norm g))
  #|thm norm_dot = |- ∀ h : num -> real, real_mul (euclid_norm h) (euclid_norm h) = euclid_dot h h
  #|thm norm_triangle = |- ∀ f g : num -> real, euclid_euclidean f ∧ euclid_euclidean g ==> real_le (euclid_norm (euclid_euclid_plus f g)) (real_add (euclid_norm f) (euclid_norm g))
  #|thm metric_space_zero = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, euclid_metric_space (X, d) ∧ X a ==> d a a = real_of_num 0
  #|thm metric_space_symm = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a b : 'A, euclid_metric_space (X, d) ∧ X a ∧ X b ==> d a b = d b a
  #|thm metric_space_triangle = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a b c : 'A, euclid_metric_space (X, d) ∧ X a ∧ X b ∧ X c ==> real_le (d a c) (real_add (d a b) (d b c))
  #|thm metric_subspace = |- ∀ X Y : 'A -> bool, ∀ d : 'A -> 'A -> real, SUBSET Y X ∧ euclid_metric_space (X, d) ==> euclid_metric_space (Y, d)
  #|thm metric_euclidean = |- euclid_metric_space (euclid_euclidean, euclid_d_euclid)
  #|thm metric_euclid = |- ∀ n : num, euclid_metric_space (euclid_euclid n, euclid_d_euclid)
  #|thm euclid1_abs = |- ∀ x y : num -> real, euclid_euclid 1 x ∧ euclid_euclid 1 y ==> euclid_d_euclid x y = real_abs (real_sub (x 0) (y 0))
  #|thm coord_dirac = |- ∀ i : num, ∀ t : real, euclid_coord i (euclid_euclid_scale t (dirac_delta i)) = t
  #|thm dirac_0 = |- ∀ x : real, euclid_euclid_scale x (dirac_delta 0) 0 = x
  #|thm euclid1_dirac = |- ∀ x : num -> real, euclid_euclid 1 x <=> x = euclid_euclid_scale (x 0) (dirac_delta 0)
  #|thm proj = |- ∀ x : num -> real, ∀ i : num, euclid_proj i x = (λ j : num, COND (j = 0) (x i) (real_of_num 0))
  #|thm proj_euclid1 = |- ∀ i : num, ∀ x : num -> real, euclid_euclid 1 (euclid_proj i x)
  #|thm d_euclid_n = |- ∀ n : num, ∀ x y : num -> real, euclid_euclid n x ∧ euclid_euclid n y ==> euclid_d_euclid x y = sqrt (psum (0, n) (λ i : num, real_mul (real_sub (x i) (y i)) (real_sub (x i) (y i))))
  #|thm norm_n = |- ∀ n : num, ∀ x : num -> real, euclid_euclid n x ==> euclid_norm x = sqrt (psum (0, n) (λ i : num, real_mul (x i) (x i)))
  #|thm proj_d_euclid = |- ∀ i : num, ∀ x y : num -> real, euclid_d_euclid (euclid_proj i x) (euclid_proj i y) = real_abs (real_sub (x i) (y i))
  #|thm d_euclid_pos = |- ∀ x y : num -> real, ∀ n : num, euclid_euclid n x ∧ euclid_euclid n y ==> real_le (real_of_num 0) (euclid_d_euclid x y)
  #|thm proj_contraction = |- ∀ n : num, ∀ x y : num -> real, ∀ i : num, euclid_euclid n x ∧ euclid_euclid n y ==> real_le (real_abs (real_sub (x i) (y i))) (euclid_d_euclid x y)
  #|thm euclid_dirac = |- ∀ x : real, euclid_euclid 1 (euclid_euclid_scale x (dirac_delta 0))
  #|thm d_euclid_pow2 = |- ∀ n : num, ∀ x y : num -> real, euclid_euclid n x ∧ euclid_euclid n y ==> real_pow (euclid_d_euclid x y) 2 = psum (0, n) (λ i : num, real_mul (real_sub (x i) (y i)) (real_sub (x i) (y i)))
  #|thm D_EUCLID_BOUND = |- ∀ n : num, ∀ x y : num -> real, ∀ eps : real, euclid_euclid n x ∧ euclid_euclid n y ∧ (∀ i : num, real_le (real_abs (real_sub (x i) (y i))) eps) ==> real_le (euclid_d_euclid x y) (real_mul (sqrt (real_of_num n)) eps)
  #|thm metric_translate = |- ∀ n : num, ∀ x y z : num -> real, euclid_euclid n x ∧ euclid_euclid n y ∧ euclid_euclid n z ==> euclid_d_euclid (euclid_euclid_plus x z) (euclid_euclid_plus y z) = euclid_d_euclid x y
  #|thm metric_translate_LEFT = |- ∀ n : num, ∀ x y z : num -> real, euclid_euclid n x ∧ euclid_euclid n y ∧ euclid_euclid n z ==> euclid_d_euclid (euclid_euclid_plus z x) (euclid_euclid_plus z y) = euclid_d_euclid x y
  #|thm norm_scale = |- ∀ t t' : real, ∀ x : num -> real, euclid_euclidean x ==> euclid_d_euclid (euclid_euclid_scale t x) (euclid_euclid_scale t' x) = real_mul (real_abs (real_sub t t')) (euclid_norm x)
  #|thm norm_scale_vec = |- ∀ n : num, ∀ t : real, ∀ x x' : num -> real, euclid_euclid n x ∧ euclid_euclid n x' ==> euclid_d_euclid (euclid_euclid_scale t x) (euclid_euclid_scale t x') = real_mul (real_abs t) (euclid_d_euclid x x')
  #|thm topology = |- ∀ U : ('A -> bool) -> bool, euclid_topology_ U <=> (∀ A B : 'A -> bool, ∀ V : ('A -> bool) -> bool, U EMPTY['A] ∧ (U A ∧ U B ==> U (INTER A B)) ∧ (SUBSET V U ==> U (UNIONS V)))
  #|thm open_DEF = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, euclid_open_ U A <=> U A
  #|thm closed = |- ∀ U : ('A -> bool) -> bool, ∀ B : 'A -> bool, euclid_closed_ U B <=> SUBSET B (UNIONS U) ∧ euclid_open_ U (DIFF (UNIONS U) B)
  #|thm closure = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, euclid_closure U A = INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ B : 'A -> bool, SETSPEC `GEN%PVAR%1` (euclid_closed_ U B ∧ SUBSET A B) B))
  #|thm induced_top = |- ∀ A : 'A -> bool, ∀ U : ('A -> bool) -> bool, euclid_induced_top U A = IMAGE (λ B : 'A -> bool, INTER B A) U
  #|thm open_ball = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x : 'A, ∀ r : real, euclid_open_ball (X, d) x r = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (X x ∧ X y ∧ real_lt (d x y) r) y)
  #|thm closed_ball = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x : 'A, ∀ r : real, euclid_closed_ball (X, d) x r = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (X x ∧ X y ∧ real_le (d x y) r) y)
  #|thm open_balls = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_open_balls (X, d) = GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ B : 'A -> bool, SETSPEC `GEN%PVAR%1` (∃ x : 'A, ∃ r : real, B = euclid_open_ball (X, d) x r) B)
  #|thm top_of_metric = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_top_of_metric (X, d) = GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ A : 'A -> bool, SETSPEC `GEN%PVAR%1` (∃ F : ('A -> bool) -> bool, SUBSET F (euclid_open_balls (X, d)) ∧ A = UNIONS F) A)
  #|thm open_EMPTY = |- ∀ U : ('A -> bool) -> bool, euclid_topology_ U ==> euclid_open_ U EMPTY['A]
  #|thm open_closed = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, euclid_topology_ U ∧ euclid_open_ U A ==> euclid_closed_ U (DIFF (UNIONS U) A)
  #|thm closed_UNIV = |- ∀ U : ('A -> bool) -> bool, euclid_topology_ U ==> euclid_closed_ U (UNIONS U)
  #|thm top_univ = |- ∀ U : ('A -> bool) -> bool, euclid_topology_ U ==> U (UNIONS U)
  #|thm empty_closed = |- ∀ U : ('A -> bool) -> bool, euclid_topology_ U ==> euclid_closed_ U EMPTY['A]
  #|thm closed_open = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, euclid_closed_ U A ==> euclid_open_ U (DIFF (UNIONS U) A)
  #|thm closed_inter = |- ∀ U V : ('A -> bool) -> bool, euclid_topology_ U ∧ (∀ a : 'A -> bool, V a ==> euclid_closed_ U a) ∧ ¬(V = EMPTY['A -> bool]) ==> euclid_closed_ U (INTERS V)
  #|thm open_nbd = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, euclid_topology_ U ==> (U A <=> (∀ x : 'A, ∃ B : 'A -> bool, A x ==> SUBSET B A ∧ B x ∧ U B))
  #|thm open_inters = |- ∀ U V : ('A -> bool) -> bool, euclid_topology_ U ∧ SUBSET V U ∧ FINITE V ∧ ¬(V = EMPTY['A -> bool]) ==> U (INTERS V)
  #|thm top_unions = |- ∀ U V : ('A -> bool) -> bool, euclid_topology_ U ∧ SUBSET V U ==> U (UNIONS V)
  #|thm top_inter = |- ∀ U : ('A -> bool) -> bool, ∀ A B : 'A -> bool, euclid_topology_ U ∧ U A ∧ U B ==> U (INTER A B)
  #|thm open_ball_nonempty = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, ∀ r : real, euclid_metric_space (X, d) ∧ real_lt (real_of_num 0) r ∧ X a ==> IN a (euclid_open_ball (X, d) a r)
  #|thm open_ball_subset = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, ∀ r : real, SUBSET (euclid_open_ball (X, d) a r) X
  #|thm open_ball_subspace = |- ∀ X Y : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, ∀ r : real, SUBSET Y X ==> SUBSET (euclid_open_ball (Y, d) a r) (euclid_open_ball (X, d) a r)
  #|thm open_ball_empty = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, ∀ r : real, ¬IN a X ==> EMPTY['A] = euclid_open_ball (X, d) a r
  #|thm open_ball_intersect = |- ∀ X Y : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, ∀ r : real, SUBSET Y X ∧ IN a Y ==> euclid_open_ball (Y, d) a r = INTER (euclid_open_ball (X, d) a r) Y
  #|thm open_ball_center = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a b : 'A, ∀ r : real, euclid_metric_space (X, d) ∧ IN a (euclid_open_ball (X, d) b r) ==> (∃ r' : real, real_lt (real_of_num 0) r' ∧ SUBSET (euclid_open_ball (X, d) a r') (euclid_open_ball (X, d) b r))
  #|thm open_ball_nonempty_center = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, ∀ r : real, euclid_metric_space (X, d) ==> (IN a (euclid_open_ball (X, d) a r) <=> ¬(euclid_open_ball (X, d) a r = EMPTY['A]))
  #|thm open_ball_neg_radius = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, ∀ r : real, euclid_metric_space (X, d) ∧ real_lt r (real_of_num 0) ==> EMPTY['A] = euclid_open_ball (X, d) a r
  #|thm open_ball_nest = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a : 'A, ∀ r r' : real, real_lt r r' ==> SUBSET (euclid_open_ball (X, d) a r) (euclid_open_ball (X, d) a r')
  #|thm open_ball_inter = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ a b c : 'A, ∀ r r' : real, euclid_metric_space (X, d) ∧ X a ∧ X b ∧ IN c (INTER (euclid_open_ball (X, d) a r) (euclid_open_ball (X, d) b r')) ==> (∃ r'' : real, real_lt (real_of_num 0) r'' ∧ SUBSET (euclid_open_ball (X, d) c r'') (INTER (euclid_open_ball (X, d) a r) (euclid_open_ball (X, d) b r')))
  #|thm BALL_DIST = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x y z : 'A, ∀ r : real, euclid_metric_space (X, d) ∧ euclid_open_ball (X, d) z r x ∧ euclid_open_ball (X, d) z r y ==> real_lt (d x y) (real_mul (real_of_num 2) r)
  #|thm BALL_DIST_CLOSED = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x y z : 'A, ∀ r : real, euclid_metric_space (X, d) ∧ euclid_closed_ball (X, d) z r x ∧ euclid_closed_ball (X, d) z r y ==> real_le (d x y) (real_mul (real_of_num 2) r)
  #|thm open_ball_sub_closed = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x : 'A, ∀ r : real, SUBSET (euclid_open_ball (X, d) x r) (euclid_closed_ball (X, d) x r)
  #|thm ball_symm = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x y : 'A, ∀ r : real, euclid_metric_space (X, d) ∧ X x ∧ X y ==> (euclid_open_ball (X, d) x r y <=> euclid_open_ball (X, d) y r x)
  #|thm ball_subset_ball = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x z : 'A, ∀ r : real, euclid_metric_space (X, d) ∧ euclid_open_ball (X, d) x r z ==> SUBSET (euclid_open_ball (X, d) z r) (euclid_open_ball (X, d) x (real_mul (real_of_num 2) r))
  #|thm top_of_metric_unions = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ==> X = UNIONS (euclid_top_of_metric (X, d))
  #|thm top_of_metric_empty = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_top_of_metric (X, d) EMPTY['A]
  #|thm top_of_metric_open = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ F : ('A -> bool) -> bool, SUBSET F (euclid_open_balls (X, d)) ==> IN (UNIONS F) (euclid_top_of_metric (X, d))
  #|thm top_of_metric_open_balls = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, SUBSET (euclid_open_balls (X, d)) (euclid_top_of_metric (X, d))
  #|thm open_ball_open = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x : 'A, ∀ r : real, euclid_metric_space (X, d) ==> euclid_top_of_metric (X, d) (euclid_open_ball (X, d) x r)
  #|thm top_of_metric_nbd = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ A : 'A -> bool, euclid_metric_space (X, d) ==> (euclid_top_of_metric (X, d) A <=> SUBSET A X ∧ (∀ a : 'A, IN a A ==> (∃ r : real, real_lt (real_of_num 0) r ∧ SUBSET (euclid_open_ball (X, d) a r) A)))
  #|thm top_of_metric_inter = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ==> (∀ A B : 'A -> bool, euclid_top_of_metric (X, d) A ∧ euclid_top_of_metric (X, d) B ==> euclid_top_of_metric (X, d) (INTER A B))
  #|thm top_of_metric_union = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ==> (∀ V : ('A -> bool) -> bool, SUBSET V (euclid_top_of_metric (X, d)) ==> euclid_top_of_metric (X, d) (UNIONS V))
  #|thm top_of_metric_top = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ==> euclid_topology_ (euclid_top_of_metric (X, d))
  #|thm closed_ball_closed = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x : 'A, ∀ r : real, euclid_metric_space (X, d) ==> euclid_closed_ (euclid_top_of_metric (X, d)) (euclid_closed_ball (X, d) x r)
  #|thm open_ball_nbd = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ C : 'A -> bool, ∀ x : 'A, ∃ e : real, euclid_metric_space (X, d) ∧ C x ∧ euclid_top_of_metric (X, d) C ==> real_lt (real_of_num 0) e ∧ SUBSET (euclid_open_ball (X, d) x e) C
  #|thm closure_closed = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, euclid_topology_ U ∧ SUBSET A (UNIONS U) ==> euclid_closed_ U (euclid_closure U A)
  #|thm subset_closure = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, euclid_topology_ U ==> SUBSET A (euclid_closure U A)
  #|thm closure_subset = |- ∀ U : ('A -> bool) -> bool, ∀ A B : 'A -> bool, euclid_topology_ U ∧ euclid_closed_ U B ∧ SUBSET A B ==> SUBSET (euclid_closure U A) B
  #|thm closure_self = |- ∀ U : ('A -> bool) -> bool, ∀ A : 'A -> bool, euclid_topology_ U ∧ euclid_closed_ U A ==> euclid_closure U A = A
  #|thm closure_close = |- ∀ U : ('A -> bool) -> bool, ∀ Z A : 'A -> bool, euclid_topology_ U ∧ SUBSET Z (UNIONS U) ==> (A = euclid_closure U Z <=> SUBSET Z A ∧ euclid_closed_ U A ∧ (∀ B : 'A -> bool, euclid_closed_ U B ∧ SUBSET Z B ==> SUBSET A B))
  #|thm closure_open = |- ∀ U : ('A -> bool) -> bool, ∀ Z A : 'A -> bool, euclid_topology_ U ∧ SUBSET Z (UNIONS U) ==> (A = euclid_closure U Z <=> SUBSET Z A ∧ euclid_closed_ U A ∧ (∀ B : 'A -> bool, euclid_open_ U B ∧ INTER B Z = EMPTY['A] ==> INTER B A = EMPTY['A]))
  #|thm image_top = |- ∀ U : ('A -> bool) -> bool, ∀ f : ('A -> bool) -> 'B -> bool, euclid_topology_ U ∧ EMPTY['B] = f EMPTY['A] ∧ (∀ a b : 'A -> bool, IN a U ∧ IN b U ==> INTER (f a) (f b) = f (INTER a b)) ∧ (∀ V : ('A -> bool) -> bool, SUBSET V U ==> UNIONS (IMAGE f V) = f (UNIONS V)) ==> euclid_topology_ (IMAGE f U)
  #|thm induced_top_support = |- ∀ U : ('A -> bool) -> bool, ∀ C : 'A -> bool, UNIONS (euclid_induced_top U C) = INTER (UNIONS U) C
  #|thm induced_top_top = |- ∀ U : ('A -> bool) -> bool, ∀ C : 'A -> bool, euclid_topology_ U ==> euclid_topology_ (euclid_induced_top U C)
  #|thm induced_top_open = |- ∀ U : ('A -> bool) -> bool, ∀ C A : 'A -> bool, euclid_topology_ U ==> (euclid_induced_top U C A <=> (∃ B : 'A -> bool, U B ∧ INTER B C = A))
  #|thm induced_trans = |- ∀ U : ('A -> bool) -> bool, ∀ A B : 'A -> bool, euclid_topology_ U ∧ U A ∧ euclid_induced_top U A B ==> U B
  #|thm induced_top_unions = |- ∀ U : ('A -> bool) -> bool, euclid_topology_ U ==> euclid_induced_top U (UNIONS U) = U
  #|thm gen = |- ∀ X : ('A -> bool) -> bool, euclid_gen X = GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ A : 'A -> bool, SETSPEC `GEN%PVAR%1` (∃ Y : ('A -> bool) -> bool, SUBSET Y X ∧ A = UNIONS Y) A)
  #|thm top_of_metric_gen = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_gen (euclid_open_balls (X, d)) = euclid_top_of_metric (X, d)
  #|thm gen_subset = |- ∀ U V : ('A -> bool) -> bool, SUBSET U V ∧ (∀ A : 'A -> bool, IN A V ==> (∃ Y : ('A -> bool) -> bool, SUBSET Y U ∧ A = UNIONS Y)) ==> euclid_gen U = euclid_gen V
  #|thm gen_subspace = |- ∀ X Y : 'A -> bool, ∀ d : 'A -> 'A -> real, SUBSET Y X ∧ euclid_metric_space (X, d) ==> euclid_induced_top (euclid_top_of_metric (X, d)) Y = euclid_gen (euclid_induced_top (euclid_open_balls (X, d)) Y)
  #|thm gen_induced = |- ∀ X Y : 'A -> bool, ∀ d : 'A -> 'A -> real, SUBSET Y X ∧ euclid_metric_space (X, d) ==> euclid_gen (euclid_open_balls (Y, d)) = euclid_gen (euclid_induced_top (euclid_open_balls (X, d)) Y)
  #|thm top_of_metric_induced = |- ∀ X Y : 'A -> bool, ∀ d : 'A -> 'A -> real, SUBSET Y X ∧ euclid_metric_space (X, d) ==> euclid_induced_top (euclid_top_of_metric (X, d)) Y = euclid_top_of_metric (Y, d)
  #|thm continuous = |- ∀ V : ('B -> bool) -> bool, ∀ f : 'A -> 'B, ∀ U : ('A -> bool) -> bool, euclid_continuous f U V <=> (∀ v : 'B -> bool, IN v V ==> IN (preimage (UNIONS U) f v) U)
  #|thm metric_continuous_pt = |- ∀ Y : 'B -> bool, ∀ X : 'A -> bool, ∀ dX : 'A -> 'A -> real, ∀ dY : 'B -> 'B -> real, ∀ x : 'A, ∀ f : 'A -> 'B, euclid_metric_continuous_pt f (X, dX) (Y, dY) x <=> (∀ epsilon : real, ∃ delta : real, real_lt (real_of_num 0) epsilon ==> real_lt (real_of_num 0) delta ∧ (∀ y : 'A, IN x X ∧ IN y X ∧ real_lt (dX x y) delta ==> real_lt (dY (f x) (f y)) epsilon))
  #|thm metric_continuous = |- ∀ f : 'A -> 'B, ∀ X : 'A -> bool, ∀ dX : 'A -> 'A -> real, ∀ Y : 'B -> bool, ∀ dY : 'B -> 'B -> real, euclid_metric_continuous f (X, dX) (Y, dY) <=> (∀ x : 'A, euclid_metric_continuous_pt f (X, dX) (Y, dY) x)
  #|thm metric_continuous_pt_domain = |- ∀ f : 'A -> 'B, ∀ X : 'A -> bool, ∀ dX : 'A -> 'A -> real, ∀ Y : 'B -> bool, ∀ dY : 'B -> 'B -> real, ∀ x : 'A, ¬IN x X ==> euclid_metric_continuous_pt f (X, dX) (Y, dY) x
  #|thm metric_continuous_continuous = |- ∀ f : 'A -> 'B, ∀ X : 'A -> bool, ∀ Y : 'B -> bool, ∀ dX : 'A -> 'A -> real, ∀ dY : 'B -> 'B -> real, SUBSET (IMAGE f X) Y ∧ euclid_metric_space (X, dX) ∧ euclid_metric_space (Y, dY) ==> (euclid_continuous f (euclid_top_of_metric (X, dX)) (euclid_top_of_metric (Y, dY)) <=> euclid_metric_continuous f (X, dX) (Y, dY))
  #|thm continuous_induced = |- ∀ f : 'A -> 'B, ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, ∀ A : 'B -> bool, euclid_topology_ V ∧ euclid_continuous f U V ∧ V A ==> euclid_continuous f U (euclid_induced_top V A)
  #|thm metric_cont = |- ∀ U : ('A -> bool) -> bool, ∀ X : 'B -> bool, ∀ d : 'B -> 'B -> real, ∀ f : 'A -> 'B, euclid_metric_space (X, d) ∧ euclid_topology_ U ==> (euclid_continuous f U (euclid_top_of_metric (X, d)) <=> (∀ x : 'B, ∀ r : real, U (preimage (UNIONS U) f (euclid_open_ball (X, d) x r))))
  #|thm continuous_sum = |- ∀ U : ('A -> bool) -> bool, ∀ f g : 'A -> num -> real, ∀ n : num, euclid_topology_ U ∧ euclid_continuous f U (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid)) ∧ euclid_continuous g U (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid)) ∧ SUBSET (IMAGE f (UNIONS U)) (euclid_euclid n) ∧ SUBSET (IMAGE g (UNIONS U)) (euclid_euclid n) ==> euclid_continuous (λ t : 'A, euclid_euclid_plus (f t) (g t)) U (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid))
  #|thm sequence = |- ∀ f : num -> 'A, ∀ X : 'A -> bool, euclid_sequence X f <=> SUBSET (IMAGE f UNIV[num]) X
  #|thm converge = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, euclid_converge (X, d) f <=> (∃ x : 'A, IN x X ∧ (∀ eps : real, ∃ n : num, real_lt (real_of_num 0) eps ==> (∀ i : num, n <= i ==> real_lt (d x (f i)) eps)))
  #|thm cauchy_seq = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, euclid_cauchy_seq (X, d) f <=> euclid_sequence X f ∧ (∀ eps : real, ∃ n : num, ∀ i j : num, real_lt (real_of_num 0) eps ∧ n <= i ∧ n <= j ==> real_lt (d (f i) (f j)) eps)
  #|thm complete = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_complete (X, d) <=> (∀ f : num -> 'A, euclid_cauchy_seq (X, d) f ==> euclid_converge (X, d) f)
  #|thm converge_cauchy = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, euclid_metric_space (X, d) ∧ euclid_sequence X f ∧ euclid_converge (X, d) f ==> euclid_cauchy_seq (X, d) f
  #|thm cauchy_seq_cauchy = |- ∀ f : num -> num -> real, euclid_cauchy_seq (euclid_euclid 1, euclid_d_euclid) f ==> cauchy (λ x : num, f x 0)
  #|thm complete_real = |- euclid_complete (euclid_euclid 1, euclid_d_euclid)
  #|thm sequence_in = |- ∀ X : 'A -> bool, ∀ f : num -> 'A, ∀ i : num, euclid_sequence X f ==> X (f i)
  #|thm proj_cauchy = |- ∀ i : num, ∀ f : num -> num -> real, ∀ n : num, euclid_cauchy_seq (euclid_euclid n, euclid_d_euclid) f ==> euclid_cauchy_seq (euclid_euclid 1, euclid_d_euclid) (o (euclid_proj i) f)
  #|thm complete_euclid = |- ∀ n : num, euclid_complete (euclid_euclid n, euclid_d_euclid)
  #|thm subset_sequence = |- ∀ X S : 'A -> bool, ∀ f : num -> 'A, SUBSET S X ∧ euclid_sequence S f ==> euclid_sequence X f
  #|thm subset_cauchy = |- ∀ X S : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, SUBSET S X ∧ euclid_cauchy_seq (S, d) f ==> euclid_cauchy_seq (X, d) f
  #|thm complete_closed = |- ∀ n : num, ∀ S : (num -> real) -> bool, euclid_closed_ (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid)) S ∧ SUBSET S (euclid_euclid n) ==> euclid_complete (S, euclid_d_euclid)
  #|thm totally_bounded = |- ∀ d : 'A -> 'A -> real, ∀ X : 'A -> bool, euclid_totally_bounded (X, d) <=> (∀ eps : real, ∃ B : ('A -> bool) -> bool, real_lt (real_of_num 0) eps ==> FINITE B ∧ (∀ b : 'A -> bool, B b ==> (∃ x : 'A, b = euclid_open_ball (X, d) x eps)) ∧ X = UNIONS B)
  #|thm totally_bounded_subset = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ S : 'A -> bool, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ∧ SUBSET S X ==> euclid_totally_bounded (S, d)
  #|thm integer_cube_finite = |- ∀ n N : num, FINITE (GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ f : num -> real, SETSPEC `GEN%PVAR%1` (euclid_euclid n f ∧ (∀ i : num, ∃ j : num, real_abs (f i) = real_of_num j ∧ j <= N)) f))
  #|thm FINITE_scaled_lattice = |- ∀ n N : num, ∀ s : real, real_lt (real_of_num 0) s ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ x : num -> real, SETSPEC `GEN%PVAR%1` (euclid_euclid n x ∧ (∀ i : num, (∃ j : num, real_abs (x i) = real_mul s (real_of_num j)) ∧ real_le (real_abs (x i)) (real_of_num N))) x))
  #|thm totally_bounded_cube = |- ∀ n N : num, euclid_totally_bounded (GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ x : num -> real, SETSPEC `GEN%PVAR%1` (euclid_euclid n x ∧ (∀ i : num, real_le (real_abs (x i)) (real_of_num N))) x), euclid_d_euclid)
  #|thm center_FINITE = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ==> (∀ eps : real, real_lt (real_of_num 0) eps ==> (∃ C : 'A -> bool, SUBSET C X ∧ FINITE C ∧ X = UNIONS (IMAGE (λ x : 'A, euclid_open_ball (X, d) x eps) C)))
  #|thm open_ball_dist = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ x y : 'A, ∀ r : real, euclid_open_ball (X, d) x r y ==> real_lt (d x y) r
  #|thm totally_bounded_bounded = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ==> (∃ a : 'A, ∃ r : real, SUBSET X (euclid_open_ball (X, d) a r))
  #|thm subsequence_rec = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, ∀ C : 'A -> bool, ∀ s n : num, ∀ r : real, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ∧ euclid_sequence X f ∧ SUBSET C X ∧ real_lt (real_of_num 0) r ∧ ¬FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (C (f j)) j)) ∧ C (f s) ∧ (∀ x y : 'A, C x ∧ C y ==> real_lt (d x y) (real_mul r (twopow (int_neg (int_of_num n))))) ==> (∃ C' : 'A -> bool, ∃ s' : num, SUBSET C' C ∧ s < s' ∧ ¬FINITE (GSPEC (λ `GEN%PVAR%2` : num, ∃ j : num, SETSPEC `GEN%PVAR%2` (C' (f j)) j)) ∧ C' (f s') ∧ (∀ x y : 'A, C' x ∧ C' y ==> real_lt (d x y) (real_mul r (twopow (int_neg (int_of_num (SUC n)))))))
  #|thm sequence_subseq = |- ∀ X : 'A -> bool, ∀ f : num -> 'A, ∀ ss : num -> num, euclid_sequence X f ==> euclid_sequence X (o f ss)
  #|thm cauchy_subseq = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ∧ euclid_sequence X f ==> (∃ ss : num -> num, subseq ss ∧ euclid_cauchy_seq (X, d) (o f ss))
  #|thm convergent_subseq = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ∧ euclid_complete (X, d) ∧ euclid_sequence X f ==> (∃ ss : num -> num, subseq ss ∧ euclid_converge (X, d) (o f ss))
  #|thm dense = |- ∀ U : ('A -> bool) -> bool, ∀ Z : 'A -> bool, euclid_dense U Z <=> euclid_closure U Z = UNIONS U
  #|thm hausdorff = |- ∀ U : ('A -> bool) -> bool, euclid_hausdorff U <=> (∀ x y : 'A, UNIONS U x ∧ UNIONS U y ∧ ¬(x = y) ==> (∃ A B : 'A -> bool, U A ∧ U B ∧ A x ∧ B y ∧ INTER A B = EMPTY['A]))
  #|thm dense_subset = |- ∀ U : ('A -> bool) -> bool, ∀ Z : 'A -> bool, euclid_topology_ U ∧ euclid_dense U Z ==> SUBSET Z (UNIONS U)
  #|thm dense_open = |- ∀ U : ('A -> bool) -> bool, ∀ Z : 'A -> bool, euclid_topology_ U ∧ SUBSET Z (UNIONS U) ==> (euclid_dense U Z <=> (∀ A : 'A -> bool, euclid_open_ U A ∧ INTER A Z = EMPTY['A] ==> A = EMPTY['A]))
  #|thm countable_dense = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ==> (∃ Z : 'A -> bool, COUNTABLE Z ∧ euclid_dense (euclid_top_of_metric (X, d)) Z)
  #|thm metric_hausdorff = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ==> euclid_hausdorff (euclid_top_of_metric (X, d))
  #|thm compact = |- ∀ U : ('A -> bool) -> bool, ∀ K : 'A -> bool, euclid_compact U K <=> SUBSET K (UNIONS U) ∧ (∀ V : ('A -> bool) -> bool, SUBSET K (UNIONS V) ∧ SUBSET V U ==> (∃ W : ('A -> bool) -> bool, SUBSET W V ∧ FINITE W ∧ SUBSET K (UNIONS W)))
  #|thm closed_compact = |- ∀ U : ('A -> bool) -> bool, ∀ K S : 'A -> bool, euclid_topology_ U ∧ euclid_compact U K ∧ euclid_closed_ U S ∧ SUBSET S K ==> euclid_compact U S
  #|thm compact_closed = |- ∀ U : ('A -> bool) -> bool, ∀ K : 'A -> bool, euclid_topology_ U ∧ euclid_hausdorff U ∧ euclid_compact U K ==> euclid_closed_ U K
  #|thm compact_totally_bounded = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ∧ euclid_compact (euclid_top_of_metric (X, d)) X ==> euclid_totally_bounded (X, d)
  #|thm finite_inters = |- ∀ U V : ('A -> bool) -> bool, euclid_topology_ U ∧ euclid_compact U (UNIONS U) ∧ INTERS V = EMPTY['A] ∧ (∀ u : 'A -> bool, V u ==> euclid_closed_ U u) ==> (∃ W : ('A -> bool) -> bool, SUBSET W V ∧ FINITE W ∧ INTERS W = EMPTY['A])
  #|thm cauchy_subseq_sublemma = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ∧ euclid_sequence X f ==> (∃ R : real, ∃ Cn : num -> 'A -> bool, ∃ sn : num -> num, ∃ cond : prod('A -> bool, num) -> num -> bool, real_lt (real_of_num 0) R ∧ (∀ x y : 'A, X x ∧ X y ==> real_lt (d x y) R) ∧ cond (X, 0) 0 ∧ sn 0 = 0 ∧ Cn 0 = X ∧ (∀ n : num, SUBSET (Cn n) X ∧ cond (Cn n, sn n) n) ∧ (∀ n : num, SUBSET (Cn (SUC n)) (Cn n) ∧ sn n < sn (SUC n)) ∧ GABS (λ f : prod('A -> bool, num) -> num -> bool, ∀ C : 'A -> bool, ∀ s : num, GEQ (f (C, s)) (λ n : num, ¬FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (C (var(f : num -> 'A) j)) j)) ∧ C (var(f : num -> 'A) s) ∧ (∀ x y : 'A, C x ∧ C y ==> real_lt (d x y) (real_mul R (twopow (int_neg (int_of_num n))))))) = cond)
  #|thm subseq_cauchy = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ f : num -> 'A, ∀ s : num -> num, euclid_metric_space (X, d) ∧ euclid_cauchy_seq (X, d) f ∧ subseq s ∧ euclid_converge (X, d) (o f s) ==> euclid_converge (X, d) f
  #|thm compact_complete = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ∧ euclid_compact (euclid_top_of_metric (X, d)) X ==> euclid_complete (X, d)
  #|thm countable_cover = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ U : ('A -> bool) -> bool, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ∧ SUBSET X (UNIONS U) ∧ SUBSET U (euclid_top_of_metric (X, d)) ==> (∃ V : ('A -> bool) -> bool, SUBSET V U ∧ SUBSET X (UNIONS V) ∧ COUNTABLE V)
  #|thm complete_compact = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_space (X, d) ∧ euclid_totally_bounded (X, d) ∧ euclid_complete (X, d) ==> euclid_compact (euclid_top_of_metric (X, d)) X
  #|thm uniformly_continuous = |- ∀ Y : 'B -> bool, ∀ X : 'A -> bool, ∀ dX : 'A -> 'A -> real, ∀ dY : 'B -> 'B -> real, ∀ f : 'A -> 'B, euclid_uniformly_continuous f (X, dX) (Y, dY) <=> (∀ epsilon : real, ∃ delta : real, real_lt (real_of_num 0) epsilon ==> real_lt (real_of_num 0) delta ∧ (∀ x y : 'A, X x ∧ X y ∧ real_lt (dX x y) delta ==> real_lt (dY (f x) (f y)) epsilon))
  #|thm compact_uniformly_continuous = |- ∀ f : 'A -> 'B, ∀ X : 'A -> bool, ∀ dX : 'A -> 'A -> real, ∀ Y : 'B -> bool, ∀ dY : 'B -> 'B -> real, euclid_metric_continuous f (X, dX) (Y, dY) ∧ euclid_metric_space (X, dX) ∧ euclid_metric_space (Y, dY) ∧ euclid_compact (euclid_top_of_metric (X, dX)) X ∧ SUBSET (IMAGE f X) Y ==> euclid_uniformly_continuous f (X, dX) (Y, dY)
  #|thm image_compact = |- ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, ∀ f : 'A -> 'B, ∀ K : 'A -> bool, euclid_continuous f U V ∧ euclid_compact U K ∧ SUBSET (IMAGE f K) (UNIONS V) ==> euclid_compact V (IMAGE f K)
  #|thm metric_bounded = |- ∀ X : 'A -> bool, ∀ d : 'A -> 'A -> real, euclid_metric_bounded (X, d) <=> (∃ x : 'A, ∃ r : real, SUBSET X (euclid_open_ball (X, d) x r))
  #|thm euclid_ball_cube = |- ∀ n : num, ∀ x : num -> real, ∀ r : real, ∃ N : num, SUBSET (euclid_open_ball (euclid_euclid n, euclid_d_euclid) x r) (GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ x : num -> real, SETSPEC `GEN%PVAR%1` (euclid_euclid n x ∧ (∀ i : num, real_le (real_abs (x i)) (real_of_num N))) x))
  #|thm totally_bounded_euclid = |- ∀ X : (num -> real) -> bool, ∀ n : num, euclid_metric_bounded (X, euclid_d_euclid) ∧ SUBSET X (euclid_euclid n) ==> euclid_totally_bounded (X, euclid_d_euclid)
  #|thm induced_compact = |- ∀ U : ('A -> bool) -> bool, ∀ K : 'A -> bool, SUBSET K (UNIONS U) ==> (euclid_compact U K <=> euclid_compact (euclid_induced_top U K) K)
  #|thm compact_euclid = |- ∀ X : (num -> real) -> bool, ∀ n : num, SUBSET X (euclid_euclid n) ==> (euclid_compact (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid)) X <=> euclid_closed_ (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid)) X ∧ euclid_metric_bounded (X, euclid_d_euclid))
  #|thm neg_continuous = |- ∀ n : num, euclid_metric_continuous euclid_euclid_neg (euclid_euclid n, euclid_d_euclid) (euclid_euclid n, euclid_d_euclid)
  #|thm continuous_comp = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, ∀ W : ('C -> bool) -> bool, euclid_continuous f U V ∧ euclid_continuous g V W ∧ SUBSET (IMAGE f (UNIONS U)) (UNIONS V) ==> euclid_continuous (o g f) U W
  #|thm compact_max = |- ∀ f : 'A -> num -> real, ∀ U : ('A -> bool) -> bool, ∀ K : 'A -> bool, euclid_continuous f U (euclid_top_of_metric (euclid_euclid 1, euclid_d_euclid)) ∧ SUBSET (IMAGE f K) (euclid_euclid 1) ∧ euclid_compact U K ∧ ¬(K = EMPTY['A]) ==> (∃ x : 'A, K x ∧ (∀ y : 'A, K y ==> real_le (f y 0) (f x 0)))
  #|thm homeomorphism = |- ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, ∀ f : 'A -> 'B, euclid_homeomorphism f U V <=> BIJ f (UNIONS U) (UNIONS V) ∧ euclid_continuous f U V ∧ (∀ A : 'A -> bool, U A ==> V (IMAGE f A))
  #|thm INV_homeomorphism = |- ∀ f : 'A -> 'B, ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, euclid_homeomorphism f U V ==> euclid_continuous (INV f (UNIONS U) (UNIONS V)) V U
  #|thm bicont_homeomorphism = |- ∀ f : 'A -> 'B, ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, BIJ f (UNIONS U) (UNIONS V) ∧ euclid_continuous f U V ∧ euclid_continuous (INV f (UNIONS U) (UNIONS V)) V U ==> euclid_homeomorphism f U V
  #|thm open_and_closed = |- ∀ f : 'A -> 'B, ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, euclid_topology_ U ∧ euclid_topology_ V ∧ BIJ f (UNIONS U) (UNIONS V) ==> ((∀ A : 'A -> bool, U A ==> V (IMAGE f A)) <=> (∀ B : 'A -> bool, euclid_closed_ U B ==> euclid_closed_ V (IMAGE f B)))
  #|thm hausdorff_homeomorphsim = |- ∀ f : 'A -> 'B, ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, BIJ f (UNIONS U) (UNIONS V) ∧ euclid_continuous f U V ∧ euclid_compact U (UNIONS U) ∧ euclid_hausdorff V ∧ euclid_topology_ U ∧ euclid_topology_ V ==> euclid_homeomorphism f U V
  #|thm d_real = |- ∀ x y : real, euclid_d_real x y = real_abs (real_sub x y)
  #|thm metric_real = |- euclid_metric_space (UNIV[real], euclid_d_real)
  #|thm continuous_euclid1 = |- ∀ i n : num, euclid_continuous (euclid_coord i) (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid)) (euclid_top_of_metric (UNIV[real], euclid_d_real))
  #|thm interval_closed_ball = |- ∀ a b : real, ∃ x : num -> real, ∃ r : real, real_le a b ==> GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ x : num -> real, SETSPEC `GEN%PVAR%1` (euclid_euclid 1 x ∧ real_le a (x 0) ∧ real_le (x 0) b) x) = euclid_closed_ball (euclid_euclid 1, euclid_d_euclid) x r
  #|thm interval_euclid1_closed = |- ∀ a b : real, euclid_closed_ (euclid_top_of_metric (euclid_euclid 1, euclid_d_euclid)) (GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ x : num -> real, SETSPEC `GEN%PVAR%1` (euclid_euclid 1 x ∧ real_le a (x 0) ∧ real_le (x 0) b) x))
  #|thm interval_euclid1_bounded = |- ∀ a b : real, euclid_metric_bounded (GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ x : num -> real, SETSPEC `GEN%PVAR%1` (euclid_euclid 1 x ∧ real_le a (x 0) ∧ real_le (x 0) b) x), euclid_d_euclid)
  #|thm interval_euclid1_compact = |- ∀ a b : real, euclid_compact (euclid_top_of_metric (euclid_euclid 1, euclid_d_euclid)) (GSPEC (λ `GEN%PVAR%1` : num -> real, ∃ x : num -> real, SETSPEC `GEN%PVAR%1` (euclid_euclid 1 x ∧ real_le a (x 0) ∧ real_le (x 0) b) x))
  #|thm interval_image = |- ∀ a b : real, GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_le x b) x) = IMAGE (euclid_coord 0) (GSPEC (λ `GEN%PVAR%2` : num -> real, ∃ x : num -> real, SETSPEC `GEN%PVAR%2` (euclid_euclid 1 x ∧ real_le a (x 0) ∧ real_le (x 0) b) x))
  #|thm interval_compact = |- ∀ a b : real, euclid_compact (euclid_top_of_metric (UNIV[real], euclid_d_real)) (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_le x b) x))
  #|thm half_open = |- ∀ a : real, euclid_top_of_metric (UNIV[real], euclid_d_real) (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_lt x a) x))
  #|thm half_open_above = |- ∀ a : real, euclid_top_of_metric (UNIV[real], euclid_d_real) (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_lt a x) x))
  #|thm joinf = |- ∀ a : real, ∀ f g : real -> 'A, euclid_joinf f g a = (λ x : real, COND (real_lt x a) (f x) (g x))
  #|thm joinf_cont = |- ∀ U : ('A -> bool) -> bool, ∀ a : real, ∀ f g : real -> 'A, euclid_continuous f (euclid_top_of_metric (UNIV[real], euclid_d_real)) U ∧ euclid_continuous g (euclid_top_of_metric (UNIV[real], euclid_d_real)) U ∧ f a = g a ==> euclid_continuous (euclid_joinf f g a) (euclid_top_of_metric (UNIV[real], euclid_d_real)) U
  #|thm neg_cont = |- euclid_continuous real_neg (euclid_top_of_metric (UNIV[real], euclid_d_real)) (euclid_top_of_metric (UNIV[real], euclid_d_real))
  #|thm add_cont = |- ∀ u : real, euclid_continuous (real_add u) (euclid_top_of_metric (UNIV[real], euclid_d_real)) (euclid_top_of_metric (UNIV[real], euclid_d_real))
  #|thm continuous_scale = |- ∀ x : num -> real, ∀ n : num, euclid_euclid n x ==> euclid_continuous (λ t : real, euclid_euclid_scale t x) (euclid_top_of_metric (UNIV[real], euclid_d_real)) (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid))
  #|thm continuous_lin_combo = |- ∀ x y : num -> real, ∀ n : num, euclid_euclid n x ∧ euclid_euclid n y ==> euclid_continuous (λ t : real, euclid_euclid_plus (euclid_euclid_scale t x) (euclid_euclid_scale (real_sub (real_of_num 1) t) y)) (euclid_top_of_metric (UNIV[real], euclid_d_real)) (euclid_top_of_metric (euclid_euclid n, euclid_d_euclid))
  #|thm connected = |- ∀ U : ('A -> bool) -> bool, ∀ Z : 'A -> bool, euclid_connected U Z <=> SUBSET Z (UNIONS U) ∧ (∀ A B : 'A -> bool, U A ∧ U B ∧ INTER A B = EMPTY['A] ∧ SUBSET Z (UNION A B) ==> SUBSET Z A ∨ SUBSET Z B)
  #|thm connected_unions = |- ∀ U : ('A -> bool) -> bool, ∀ Z1 Z2 : 'A -> bool, euclid_connected U Z1 ∧ euclid_connected U Z2 ∧ ¬(INTER Z1 Z2 = EMPTY['A]) ==> euclid_connected U (UNION Z1 Z2)
  #|thm component_DEF = |- ∀ U : ('A -> bool) -> bool, ∀ x y : 'A, euclid_component U x y <=> (∃ Z : 'A -> bool, euclid_connected U Z ∧ Z x ∧ Z y)
  #|thm connected_sing = |- ∀ U : ('A -> bool) -> bool, ∀ x : 'A, UNIONS U x ==> euclid_connected U (INSERT x EMPTY['A])
  #|thm component_refl = |- ∀ U : ('A -> bool) -> bool, ∀ x : 'A, UNIONS U x ==> euclid_component U x x
  #|thm component_symm = |- ∀ U : ('A -> bool) -> bool, ∀ x y : 'A, euclid_component U x y ==> euclid_component U y x
  #|thm component_trans = |- ∀ U : ('A -> bool) -> bool, ∀ x y z : 'A, euclid_component U x y ∧ euclid_component U y z ==> euclid_component U x z
  #|thm connect_real = |- ∀ a b : real, euclid_connected (euclid_top_of_metric (UNIV[real], euclid_d_real)) (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_le x b) x))
  #|thm connect_image = |- ∀ f : 'A -> 'B, ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, ∀ Z : 'A -> bool, euclid_continuous f U V ∧ SUBSET (IMAGE f Z) (UNIONS V) ∧ euclid_connected U Z ==> euclid_connected V (IMAGE f Z)
  #|thm path = |- ∀ U : ('A -> bool) -> bool, ∀ x y : 'A, euclid_path U x y <=> (∃ f : real -> 'A, ∃ a b : real, euclid_continuous f (euclid_top_of_metric (UNIV[real], euclid_d_real)) U ∧ f a = x ∧ f b = y)
  #|thm const_continuous = |- ∀ U : ('A -> bool) -> bool, ∀ V : ('B -> bool) -> bool, ∀ y : 'B, euclid_topology_ U ==> euclid_continuous (λ x : 'A, y) U V
  #|thm path_component = |- ∀ x y : 'A, ∀ U : ('A -> bool) -> bool, euclid_path_component U x y <=> (∃ f : real -> 'A, ∃ a b : real, euclid_continuous f (euclid_top_of_metric (UNIV[real], euclid_d_real)) U ∧ real_lt a b ∧ f a = x ∧ f b = y ∧ SUBSET (IMAGE f (GSPEC (λ `GEN%PVAR%1` : real, ∃ t : real, SETSPEC `GEN%PVAR%1` (real_le a t ∧ real_le t b) t))) (UNIONS U))
  #|thm path_refl = |- ∀ U : ('A -> bool) -> bool, ∀ x : 'A, UNIONS U x ==> euclid_path_component U x x
  #|thm path_symm = |- ∀ U : ('A -> bool) -> bool, ∀ x y : 'A, euclid_path_component U x y ==> euclid_path_component U y x
  #|thm path_symm_eq = |- ∀ U : ('A -> bool) -> bool, ∀ x y : 'A, euclid_path_component U x y <=> euclid_path_component U y x
  #|thm path_trans = |- ∀ U : ('A -> bool) -> bool, ∀ x y z : 'A, euclid_path_component U x y ∧ euclid_path_component U y z ==> euclid_path_component U x z
  #|thm loc_path_conn = |- ∀ U : ('A -> bool) -> bool, euclid_loc_path_conn U <=> (∀ A : 'A -> bool, ∀ x : 'A, U A ∧ A x ==> U (euclid_path_component (euclid_induced_top U A) x))
  #|thm path_eq_conn = |- ∀ U : ('A -> bool) -> bool, ∀ x : 'A, euclid_loc_path_conn U ∧ euclid_topology_ U ==> euclid_path_component U x = euclid_component U x
  #|thm open_ball_star = |- ∀ x : num -> real, ∀ r : real, ∀ y : num -> real, ∀ t : real, ∀ n : num, euclid_open_ball (euclid_euclid n, euclid_d_euclid) x r y ∧ real_le (real_of_num 0) t ∧ real_le t (real_of_num 1) ==> euclid_open_ball (euclid_euclid n, euclid_d_euclid) x r (euclid_euclid_plus (euclid_euclid_scale t x) (euclid_euclid_scale (real_sub (real_of_num 1) t) y))
  #|thm open_ball_path = |- ∀ x : num -> real, ∀ r : real, ∀ y : num -> real, ∀ n : num, euclid_open_ball (euclid_euclid n, euclid_d_euclid) x r y ==> euclid_path_component (euclid_top_of_metric (euclid_open_ball (euclid_euclid n, euclid_d_euclid) x r, euclid_d_euclid)) y x
  #|thm path_domain = |- ∀ U : ('A -> bool) -> bool, ∀ x y : 'A, euclid_path_component U x y <=> (∃ f : real -> 'A, ∃ a b : real, euclid_continuous f (euclid_top_of_metric (UNIV[real], euclid_d_real)) U ∧ real_lt a b ∧ f a = x ∧ f b = y ∧ SUBSET (IMAGE f UNIV[real]) (UNIONS U))
  #|thm path_component_subspace = |- ∀ X Y : 'A -> bool, ∀ d : 'A -> 'A -> real, ∀ y : 'A, SUBSET Y X ∧ euclid_metric_space (X, d) ∧ Y y ==> SUBSET (euclid_path_component (euclid_top_of_metric (Y, d)) y) (euclid_path_component (euclid_top_of_metric (X, d)) y)
  #|thm path_component_in = |- ∀ x y : 'A, ∀ U : ('A -> bool) -> bool, euclid_path_component U x y ==> UNIONS U y
  #|thm loc_path_conn_euclid = |- ∀ n : num, ∀ A : (num -> real) -> bool, euclid_top_of_metric (euclid_euclid n, euclid_d_euclid) A ==> euclid_loc_path_conn (euclid_top_of_metric (A, euclid_d_euclid))
  #|thm loc_path_euclid_cor = |- ∀ n : num, ∀ A : (num -> real) -> bool, euclid_top_of_metric (euclid_euclid n, euclid_d_euclid) A ==> euclid_path_component (euclid_top_of_metric (A, euclid_d_euclid)) = euclid_component (euclid_top_of_metric (A, euclid_d_euclid))
  #|
  #|state pair_def proj
  #|state pair_def topology
  #|state pair_def open_DEF
  #|state pair_def closed
  #|state pair_def closure
  #|state pair_def induced_top
  #|state pair_def open_ball
  #|state pair_def closed_ball
  #|state pair_def open_balls
  #|state pair_def top_of_metric
  #|state pair_def gen
  #|state pair_def continuous
  #|state pair_def metric_continuous_pt
  #|state pair_def metric_continuous
  #|state pair_def sequence
  #|state pair_def converge
  #|state pair_def cauchy_seq
  #|state pair_def complete
  #|state pair_def totally_bounded
  #|state pair_def dense
  #|state pair_def hausdorff
  #|state pair_def compact
  #|state pair_def uniformly_continuous
  #|state pair_def metric_bounded
  #|state pair_def homeomorphism
  #|state pair_def d_real
  #|state pair_def joinf
  #|state pair_def connected
  #|state pair_def component_DEF
  #|state pair_def path
  #|state pair_def path_component
  #|state pair_def loc_path_conn

///|
fn init {
  @theory.register_interface("Jordan/metric_spaces", theory_interface)
}

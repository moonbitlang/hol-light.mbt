// Checked-in human-readable theory interface for Library/components.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/components`.

///|
pub let theory_interface : String =
  #|theory "Library/components"
  #|
  #|type component/2
  #|
  #|const component : prod('S -> 'V, 'V -> 'S -> 'S) -> component('S, 'V)
  #|const dest_component : component('S, 'V) -> prod('S -> 'V, 'V -> 'S -> 'S)
  #|const read : component('S, 'V) -> 'S -> 'V
  #|const write : component('S, 'V) -> 'V -> 'S -> 'S
  #|const entirety : component('S, 'S)
  #|const `:>` : component('S, 'T) -> component('T, 'U) -> component('S, 'U)
  #|const read_over_write : component('S, 'A) -> bool
  #|const write_over_write : component('S, 'A) -> bool
  #|const write_over_read : component('S, 'A) -> bool
  #|const weak_read_over_write : component('S, 'A) -> bool
  #|const valid_component : component('?1, '?2) -> bool
  #|const weakly_valid_component : component('?1, '?2) -> bool
  #|const strongly_valid_component : component('?1, '?2) -> bool
  #|const extensionally_valid_component : component('S, 'A) -> bool
  #|const orthogonal_components : component('?1, '?2) -> component('?1, '?3) -> bool
  #|
  #|def read['S, 'V] = (λ _v1 : component('S, 'V), FST (dest_component _v1))
  #|def write['S, 'V] = (λ _v1 : component('S, 'V), SND (dest_component _v1))
  #|def entirety['S] = component (λ s : 'S, s, λ x s : 'S, x)
  #|def `:>`['S, 'T, 'U] = (λ _v1 : component('S, 'T), λ _v2 : component('T, 'U), component (o (read _v2) (read _v1), λ v : 'U, λ s : 'S, write _v1 (write _v2 v (read _v1 s)) s))
  #|def read_over_write['S, 'A] = (λ _v1 : component('S, 'A), ∀ y : 'A, ∀ s : 'S, read _v1 (write _v1 y s) = y)
  #|def write_over_write['S, 'A] = (λ _v1 : component('S, 'A), ∀ y z : 'A, ∀ s : 'S, write _v1 z (write _v1 y s) = write _v1 z s)
  #|def write_over_read['S, 'A] = (λ _v1 : component('S, 'A), ∀ s : 'S, write _v1 (read _v1 s) s = s)
  #|def weak_read_over_write['S, 'A] = (λ _v1 : component('S, 'A), ∃ f : 'A -> 'A, ∀ y : 'A, ∀ s : 'S, read _v1 (write _v1 y s) = f y)
  #|def valid_component['?1, '?2] = `@` (λ valid_component : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))) -> component('?1, '?2) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))), ∀ c : component('?1, '?2), valid_component _v1 c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) (118, 97, 108, 105, 100, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116)
  #|def weakly_valid_component['?1, '?2] = `@` (λ weakly_valid_component : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))) -> component('?1, '?2) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))), ∀ c : component('?1, '?2), weakly_valid_component _v1 c <=> (∃ f : '?2 -> '?2, ∀ y : '?2, ∀ s : '?1, read c (write c y s) = f y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) (119, 101, 97, 107, 108, 121, 95, 118, 97, 108, 105, 100, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116)
  #|def strongly_valid_component['?1, '?2] = `@` (λ strongly_valid_component : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))) -> component('?1, '?2) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))), ∀ c : component('?1, '?2), strongly_valid_component _v1 c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ s : '?1, write c (read c s) s = s) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) (115, 116, 114, 111, 110, 103, 108, 121, 95, 118, 97, 108, 105, 100, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116)
  #|def extensionally_valid_component['S, 'A] = `@` (λ extensionally_valid_component : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))))))))))))))) -> component('S, 'A) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))))))))))))))), ∀ c : component('S, 'A), extensionally_valid_component _v1 c <=> (∃ f : 'A -> 'A, ∀ y : 'A, ∀ s : 'S, read c (write c y s) = f y) ∧ (∀ s : 'S, write c (read c s) s = s) ∧ (∀ y z : 'A, ∀ s : 'S, write c z (write c y s) = write c z s)) (101, 120, 116, 101, 110, 115, 105, 111, 110, 97, 108, 108, 121, 95, 118, 97, 108, 105, 100, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116)
  #|def orthogonal_components['?1, '?2, '?3] = `@` (λ orthogonal_components : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))))))) -> component('?1, '?2) -> component('?1, '?3) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))))))), ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?1, '?3), orthogonal_components _v1 sc1 sc2 <=> (∀ y : '?2, ∀ z : '?3, ∀ s : '?1, write sc1 y (write sc2 z s) = write sc2 z (write sc1 y s)) ∧ (∀ y : '?2, ∀ s : '?1, read sc2 (write sc1 y s) = read sc2 s) ∧ (∀ z : '?3, ∀ s : '?1, read sc1 (write sc2 z s) = read sc1 s)) (111, 114, 116, 104, 111, 103, 111, 110, 97, 108, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116, 115)
  #|
  #|thm component_tybij = |- (∀ a : component('S, 'V), component (dest_component a) = a) ∧ (∀ r : prod('S -> 'V, 'V -> 'S -> 'S), dest_component (component r) = r)
  #|thm COMPONENT_INJ = |- ∀ rw rw' : prod('?1 -> '?2, '?2 -> '?1 -> '?1), component rw = component rw' <=> rw = rw'
  #|thm FORALL_COMPONENT = [P : component('S, 'V) -> bool] |- (∀ c : component('S, 'V), P c) <=> (∀ r : 'S -> 'V, ∀ w : 'V -> 'S -> 'S, P (component (r, w)))
  #|thm EXISTS_COMPONENT = [P : component('S, 'V) -> bool] |- (∃ c : component('S, 'V), P c) <=> (∃ r : 'S -> 'V, ∃ w : 'V -> 'S -> 'S, P (component (r, w)))
  #|thm read_def = |- ∀ c : component('S, 'V), read c = FST (dest_component c)
  #|thm write_def = |- ∀ c : component('S, 'V), write c = SND (dest_component c)
  #|thm read = |- ∀ r : 'S -> 'V, ∀ w : 'V -> 'S -> 'S, read (component (r, w)) = r
  #|thm write = |- ∀ r : 'S -> 'V, ∀ w : 'V -> 'S -> 'S, write (component (r, w)) = w
  #|thm COMPONENT_EQ = |- ∀ c1 c2 : component('?1, '?2), c1 = c2 <=> read c1 = read c2 ∧ write c1 = write c2
  #|thm entirety = |- entirety['S] = component (λ s : 'S, s, λ x s : 'S, x)
  #|thm READ_ENTIRETY = |- read entirety['?1] = I['?1] ∧ (∀ s : '?2, read entirety['?2] s = s)
  #|thm WRITE_ENTIRETY = |- (∀ y : '?1, write entirety['?1] y = (λ s : '?1, y)) ∧ (∀ s y : '?2, write entirety['?2] y s = y)
  #|thm READ_WRITE_ENTIRETY = |- ∀ y s : '?1, read entirety['?1] (write entirety['?1] y s) = y
  #|thm component_compose = |- ∀ c2 : component('T, 'U), ∀ c1 : component('S, 'T), `:>` c1 c2 = component (o (read c2) (read c1), λ v : 'U, λ s : 'S, write c1 (write c2 v (read c1 s)) s)
  #|thm COMPONENT_COMPOSE_ASSOC = |- ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?2, '?3), ∀ sc3 : component('?3, '?4), `:>` sc1 (`:>` sc2 sc3) = `:>` (`:>` sc1 sc2) sc3
  #|thm READ_COMPONENT_COMPOSE = |- ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?2, '?3), ∀ s : '?1, read (`:>` sc1 sc2) s = read sc2 (read sc1 s)
  #|thm WRITE_COMPONENT_COMPOSE = |- ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?2, '?3), ∀ s : '?1, ∀ x : '?3, write (`:>` sc1 sc2) x s = write sc1 (write sc2 x (read sc1 s)) s
  #|thm COMPOSE_ENTIRETY = |- (∀ c : component('?1, '?2), `:>` c entirety['?2] = c) ∧ (∀ c : component('?3, '?4), `:>` entirety['?3] c = c)
  #|thm READ_WRITE_COMPONENT_COMPOSE = |- ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?2, '?3), (∀ y : '?2, ∀ s : '?1, read sc1 (write sc1 y s) = y) ∧ (∀ y : '?3, ∀ s : '?2, read sc2 (write sc2 y s) = y) ==> (∀ y : '?3, ∀ s : '?1, read (`:>` sc1 sc2) (write (`:>` sc1 sc2) y s) = y)
  #|thm read_over_write = |- ∀ c : component('S, 'A), read_over_write c <=> (∀ y : 'A, ∀ s : 'S, read c (write c y s) = y)
  #|thm write_over_write = |- ∀ c : component('S, 'A), write_over_write c <=> (∀ y z : 'A, ∀ s : 'S, write c z (write c y s) = write c z s)
  #|thm write_over_read = |- ∀ c : component('S, 'A), write_over_read c <=> (∀ s : 'S, write c (read c s) s = s)
  #|thm weak_read_over_write = |- ∀ c : component('S, 'A), weak_read_over_write c <=> (∃ f : 'A -> 'A, ∀ y : 'A, ∀ s : 'S, read c (write c y s) = f y)
  #|thm valid_component = [c : component('?1, '?2)] |- valid_component c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)
  #|thm VALID_COMPONENT_COMPOSE = |- ∀ c1 : component('?1, '?2), ∀ c2 : component('?2, '?3), valid_component c1 ∧ valid_component c2 ==> valid_component (`:>` c1 c2)
  #|thm VALID_COMPONENT_ENTIRETY = |- valid_component entirety['?1]
  #|thm weakly_valid_component = [c : component('?1, '?2)] |- weakly_valid_component c <=> (∃ f : '?2 -> '?2, ∀ y : '?2, ∀ s : '?1, read c (write c y s) = f y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)
  #|thm VALID_IMP_WEAKLY_VALID_COMPONENT = |- ∀ c : component('S, 'V), valid_component c ==> weakly_valid_component c
  #|thm WEAKLY_VALID_COMPONENT_ENTIRETY = |- weakly_valid_component entirety['?1]
  #|thm strongly_valid_component = [c : component('?1, '?2)] |- strongly_valid_component c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ s : '?1, write c (read c s) s = s) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)
  #|thm STRONGLY_VALID_IMP_VALID_COMPONENT = |- ∀ c : component('S, 'V), strongly_valid_component c ==> valid_component c
  #|thm STRONGLY_VALID_COMPONENT_COMPOSE = |- ∀ c1 : component('?1, '?2), ∀ c2 : component('?2, '?3), strongly_valid_component c1 ∧ strongly_valid_component c2 ==> strongly_valid_component (`:>` c1 c2)
  #|thm STRONGLY_VALID_COMPONENT_ENTIRETY = |- strongly_valid_component entirety['?1]
  #|thm extensionally_valid_component = [c : component('S, 'A)] |- extensionally_valid_component c <=> (∃ f : 'A -> 'A, ∀ y : 'A, ∀ s : 'S, read c (write c y s) = f y) ∧ (∀ s : 'S, write c (read c s) s = s) ∧ (∀ y z : 'A, ∀ s : 'S, write c z (write c y s) = write c z s)
  #|thm STRONGLY_VALID_IMP_EXTENSIONALLY_VALID_COMPONENT = |- ∀ c : component('S, 'V), strongly_valid_component c ==> extensionally_valid_component c
  #|thm EXTENSIONALLY_VALID_COMPONENT_ENTIRETY = |- extensionally_valid_component entirety['?1]
  #|thm orthogonal_components = [sc2 : component('?1, '?3), sc1 : component('?1, '?2)] |- orthogonal_components sc1 sc2 <=> (∀ y : '?2, ∀ z : '?3, ∀ s : '?1, write sc1 y (write sc2 z s) = write sc2 z (write sc1 y s)) ∧ (∀ y : '?2, ∀ s : '?1, read sc2 (write sc1 y s) = read sc2 s) ∧ (∀ z : '?3, ∀ s : '?1, read sc1 (write sc2 z s) = read sc1 s)
  #|thm ORTHOGONAL_COMPONENTS_SYM = |- ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?1, '?3), orthogonal_components sc1 sc2 <=> orthogonal_components sc2 sc1
  #|
  #|state pair_def read_def
  #|state pair_def write_def
  #|state pair_def entirety
  #|state pair_def component_compose
  #|state pair_def read_over_write
  #|state pair_def write_over_write
  #|state pair_def write_over_read
  #|state pair_def weak_read_over_write
  #|state pair_def (|- valid_component['?1, '?2] = `@` (λ valid_component : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))) -> component('?1, '?2) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))), ∀ c : component('?1, '?2), valid_component _v1 c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) (118, 97, 108, 105, 100, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116))
  #|state pair_def valid_component
  #|state pair_def (|- weakly_valid_component['?1, '?2] = `@` (λ weakly_valid_component : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))) -> component('?1, '?2) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))), ∀ c : component('?1, '?2), weakly_valid_component _v1 c <=> (∃ f : '?2 -> '?2, ∀ y : '?2, ∀ s : '?1, read c (write c y s) = f y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) (119, 101, 97, 107, 108, 121, 95, 118, 97, 108, 105, 100, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116))
  #|state pair_def weakly_valid_component
  #|state pair_def (|- strongly_valid_component['?1, '?2] = `@` (λ strongly_valid_component : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))) -> component('?1, '?2) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))), ∀ c : component('?1, '?2), strongly_valid_component _v1 c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ s : '?1, write c (read c s) s = s) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) (115, 116, 114, 111, 110, 103, 108, 121, 95, 118, 97, 108, 105, 100, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116))
  #|state pair_def strongly_valid_component
  #|state pair_def (|- extensionally_valid_component['S, 'A] = `@` (λ extensionally_valid_component : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))))))))))))))) -> component('S, 'A) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))))))))))))))), ∀ c : component('S, 'A), extensionally_valid_component _v1 c <=> (∃ f : 'A -> 'A, ∀ y : 'A, ∀ s : 'S, read c (write c y s) = f y) ∧ (∀ s : 'S, write c (read c s) s = s) ∧ (∀ y z : 'A, ∀ s : 'S, write c z (write c y s) = write c z s)) (101, 120, 116, 101, 110, 115, 105, 111, 110, 97, 108, 108, 121, 95, 118, 97, 108, 105, 100, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116))
  #|state pair_def extensionally_valid_component
  #|state pair_def (|- orthogonal_components['?1, '?2, '?3] = `@` (λ orthogonal_components : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))))))) -> component('?1, '?2) -> component('?1, '?3) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))))))), ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?1, '?3), orthogonal_components _v1 sc1 sc2 <=> (∀ y : '?2, ∀ z : '?3, ∀ s : '?1, write sc1 y (write sc2 z s) = write sc2 z (write sc1 y s)) ∧ (∀ y : '?2, ∀ s : '?1, read sc2 (write sc1 y s) = read sc2 s) ∧ (∀ z : '?3, ∀ s : '?1, read sc1 (write sc2 z s) = read sc1 s)) (111, 114, 116, 104, 111, 103, 111, 110, 97, 108, 95, 99, 111, 109, 112, 111, 110, 101, 110, 116, 115))
  #|state pair_def orthogonal_components
  #|state spec ["valid_component"] (|- ∃ valid_component : component('?1, '?2) -> bool, ∀ c : component('?1, '?2), valid_component c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) => (|- ∀ c : component('?1, '?2), valid_component c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s))
  #|state spec ["weakly_valid_component"] (|- ∃ weakly_valid_component : component('?1, '?2) -> bool, ∀ c : component('?1, '?2), weakly_valid_component c <=> (∃ f : '?2 -> '?2, ∀ y : '?2, ∀ s : '?1, read c (write c y s) = f y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) => (|- ∀ c : component('?1, '?2), weakly_valid_component c <=> (∃ f : '?2 -> '?2, ∀ y : '?2, ∀ s : '?1, read c (write c y s) = f y) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s))
  #|state spec ["strongly_valid_component"] (|- ∃ strongly_valid_component : component('?1, '?2) -> bool, ∀ c : component('?1, '?2), strongly_valid_component c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ s : '?1, write c (read c s) s = s) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s)) => (|- ∀ c : component('?1, '?2), strongly_valid_component c <=> (∀ y : '?2, ∀ s : '?1, read c (write c y s) = y) ∧ (∀ s : '?1, write c (read c s) s = s) ∧ (∀ y z : '?2, ∀ s : '?1, write c z (write c y s) = write c z s))
  #|state spec ["extensionally_valid_component"] (|- ∃ extensionally_valid_component : component('S, 'A) -> bool, ∀ c : component('S, 'A), extensionally_valid_component c <=> (∃ f : 'A -> 'A, ∀ y : 'A, ∀ s : 'S, read c (write c y s) = f y) ∧ (∀ s : 'S, write c (read c s) s = s) ∧ (∀ y z : 'A, ∀ s : 'S, write c z (write c y s) = write c z s)) => (|- ∀ c : component('S, 'A), extensionally_valid_component c <=> (∃ f : 'A -> 'A, ∀ y : 'A, ∀ s : 'S, read c (write c y s) = f y) ∧ (∀ s : 'S, write c (read c s) s = s) ∧ (∀ y z : 'A, ∀ s : 'S, write c z (write c y s) = write c z s))
  #|state spec ["orthogonal_components"] (|- ∃ orthogonal_components : component('?1, '?2) -> component('?1, '?3) -> bool, ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?1, '?3), orthogonal_components sc1 sc2 <=> (∀ y : '?2, ∀ z : '?3, ∀ s : '?1, write sc1 y (write sc2 z s) = write sc2 z (write sc1 y s)) ∧ (∀ y : '?2, ∀ s : '?1, read sc2 (write sc1 y s) = read sc2 s) ∧ (∀ z : '?3, ∀ s : '?1, read sc1 (write sc2 z s) = read sc1 s)) => (|- ∀ sc1 : component('?1, '?2), ∀ sc2 : component('?1, '?3), orthogonal_components sc1 sc2 <=> (∀ y : '?2, ∀ z : '?3, ∀ s : '?1, write sc1 y (write sc2 z s) = write sc2 z (write sc1 y s)) ∧ (∀ y : '?2, ∀ s : '?1, read sc2 (write sc1 y s) = read sc2 s) ∧ (∀ z : '?3, ∀ s : '?1, read sc1 (write sc2 z s) = read sc1 s))
  #|state tydef ("component", "component", "dest_component") (|- ∃ rw : prod('S -> 'V, 'V -> 'S -> 'S), T) (|- (∀ a : component('S, 'V), component (dest_component a) = a) ∧ (∀ r : prod('S -> 'V, 'V -> 'S -> 'S), T <=> dest_component (component r) = r))

///|
fn init {
  @theory.register_interface("Library/components", theory_interface)
}

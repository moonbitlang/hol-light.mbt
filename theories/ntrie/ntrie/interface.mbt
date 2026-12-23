// Checked-in human-readable theory interface for Ntrie/ntrie.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ntrie/ntrie`.

///|
pub let theory_interface : String =
  #|theory "Ntrie/ntrie"
  #|
  #|const NTRIE : (num -> bool) -> num -> bool
  #|const NEMPTY : num -> bool
  #|const NZERO : num -> bool
  #|const NNODE : (num -> bool) -> (num -> bool) -> num -> bool
  #|const NTRIE_IMAGE : (num -> 'A) -> ('A -> bool) -> (num -> bool) -> 'A -> bool
  #|
  #|def NTRIE = (λ _v1 : num -> bool, _v1)
  #|def NEMPTY = EMPTY[num]
  #|def NZERO = INSERT _0 EMPTY[num]
  #|def NNODE = (λ _v1 _v2 : num -> bool, UNION (IMAGE BIT0 _v1) (IMAGE BIT1 _v2))
  #|def NTRIE_IMAGE['A] = (λ _v1 : num -> 'A, λ _v2 : 'A -> bool, λ _v3 : num -> bool, UNION (IMAGE _v1 _v3) _v2)
  #|
  #|thm NTRIE = |- ∀ s : num -> bool, NTRIE s = s
  #|thm NEMPTY = |- NEMPTY = EMPTY[num]
  #|thm NZERO = |- NZERO = INSERT _0 EMPTY[num]
  #|thm NNODE = |- ∀ s t : num -> bool, NNODE s t = UNION (IMAGE BIT0 s) (IMAGE BIT1 t)
  #|thm NTRIE_RELATIONS = |- NNODE NEMPTY NEMPTY = NEMPTY ∧ NNODE NZERO NEMPTY = NZERO
  #|thm NTRIE_IN = |- (∀ s : num -> bool, ∀ n : num, IN (NUMERAL n) (NTRIE s) <=> IN n s) ∧ (∀ n : num, ¬IN n NEMPTY) ∧ (∀ n : num, IN n NZERO <=> n = _0) ∧ (∀ s t : num -> bool, IN _0 (NNODE s t) <=> IN _0 s) ∧ (∀ s t : num -> bool, ∀ n : num, IN (BIT0 n) (NNODE s t) <=> IN n s) ∧ (∀ s t : num -> bool, ∀ n : num, IN (BIT1 n) (NNODE s t) <=> IN n t)
  #|thm NTRIE_SUBSET = |- (∀ s t : num -> bool, SUBSET (NTRIE s) (NTRIE t) <=> SUBSET s t) ∧ (∀ s : num -> bool, SUBSET NEMPTY s) ∧ (∀ s : num -> bool, SUBSET s s) ∧ ¬SUBSET NZERO NEMPTY ∧ (∀ s t : num -> bool, SUBSET (NNODE s t) NEMPTY <=> SUBSET s NEMPTY ∧ SUBSET t NEMPTY) ∧ (∀ s t : num -> bool, SUBSET (NNODE s t) NZERO <=> SUBSET s NZERO ∧ SUBSET t NEMPTY) ∧ (∀ s t : num -> bool, SUBSET NZERO (NNODE s t) <=> SUBSET NZERO s) ∧ (∀ s1 s2 t1 t2 : num -> bool, SUBSET (NNODE s1 t1) (NNODE s2 t2) <=> SUBSET s1 s2 ∧ SUBSET t1 t2)
  #|thm NTRIE_EQ = |- (∀ s t : num -> bool, NTRIE s = NTRIE t <=> s = t) ∧ ¬(NZERO = NEMPTY) ∧ ¬(NEMPTY = NZERO) ∧ (∀ s t : num -> bool, NNODE s t = NEMPTY <=> s = NEMPTY ∧ t = NEMPTY) ∧ (∀ s t : num -> bool, NEMPTY = NNODE s t <=> s = NEMPTY ∧ t = NEMPTY) ∧ (∀ s t : num -> bool, NNODE s t = NZERO <=> s = NZERO ∧ t = NEMPTY) ∧ (∀ s t : num -> bool, NZERO = NNODE s t <=> s = NZERO ∧ t = NEMPTY) ∧ (∀ s1 s2 t1 t2 : num -> bool, NNODE s1 t1 = NNODE s2 t2 <=> s1 = s2 ∧ t1 = t2)
  #|thm NTRIE_SING = |- (∀ n : num, INSERT (NUMERAL n) EMPTY[num] = NTRIE (INSERT n EMPTY[num])) ∧ INSERT _0 EMPTY[num] = NZERO ∧ (∀ n : num, INSERT (BIT0 n) EMPTY[num] = COND (n = _0) NZERO (NNODE (INSERT n EMPTY[num]) NEMPTY)) ∧ (∀ n : num, INSERT (BIT1 n) EMPTY[num] = NNODE NEMPTY (INSERT n EMPTY[num]))
  #|thm NTRIE_INSERT = |- (∀ s : num -> bool, ∀ n : num, INSERT (NUMERAL n) (NTRIE s) = NTRIE (INSERT n s)) ∧ INSERT _0 NEMPTY = NZERO ∧ INSERT _0 NZERO = NZERO ∧ (∀ s t : num -> bool, INSERT _0 (NNODE s t) = NNODE (INSERT _0 s) t) ∧ (∀ n : num, INSERT (BIT0 n) NZERO = COND (n = _0) NZERO (NNODE (INSERT n NZERO) NEMPTY)) ∧ (∀ n : num, INSERT (BIT1 n) NZERO = NNODE NZERO (INSERT n EMPTY[num])) ∧ (∀ s t : num -> bool, ∀ n : num, INSERT (BIT0 n) (NNODE s t) = NNODE (INSERT n s) t) ∧ (∀ s t : num -> bool, ∀ n : num, INSERT (BIT1 n) (NNODE s t) = NNODE s (INSERT n t))
  #|thm NTRIE_UNION = |- (∀ s t : num -> bool, UNION (NTRIE s) (NTRIE t) = NTRIE (UNION s t)) ∧ (∀ s : num -> bool, UNION s NEMPTY = s) ∧ (∀ s : num -> bool, UNION NEMPTY s = s) ∧ UNION NZERO NZERO = NZERO ∧ (∀ s t : num -> bool, UNION (NNODE s t) NZERO = NNODE (UNION s NZERO) t) ∧ (∀ s t : num -> bool, UNION NZERO (NNODE s t) = NNODE (UNION s NZERO) t) ∧ (∀ s t r q : num -> bool, UNION (NNODE s t) (NNODE r q) = NNODE (UNION s r) (UNION t q))
  #|thm NTRIE_INTER = |- (∀ s t : num -> bool, INTER (NTRIE s) (NTRIE t) = NTRIE (INTER s t)) ∧ (∀ s : num -> bool, INTER NEMPTY s = NEMPTY) ∧ (∀ s : num -> bool, INTER s NEMPTY = NEMPTY) ∧ INTER NZERO NZERO = NZERO ∧ (∀ s t : num -> bool, INTER NZERO (NNODE s t) = INTER NZERO s) ∧ (∀ s t : num -> bool, INTER (NNODE s t) NZERO = INTER NZERO s) ∧ (∀ s1 s2 t1 t2 : num -> bool, INTER (NNODE s1 t1) (NNODE s2 t2) = NNODE (INTER s1 s2) (INTER t1 t2))
  #|thm NTRIE_DELETE = |- (∀ s : num -> bool, ∀ n : num, DELETE (NTRIE s) (NUMERAL n) = NTRIE (DELETE s n)) ∧ (∀ n : num, DELETE NEMPTY n = NEMPTY) ∧ (∀ n : num, DELETE NZERO n = COND (n = _0) NEMPTY NZERO) ∧ (∀ s t : num -> bool, DELETE (NNODE s t) _0 = NNODE (DELETE s _0) t) ∧ (∀ s t : num -> bool, ∀ n : num, DELETE (NNODE s t) (BIT0 n) = NNODE (DELETE s n) t) ∧ (∀ s t : num -> bool, ∀ n : num, DELETE (NNODE s t) (BIT1 n) = NNODE s (DELETE t n))
  #|thm NTRIE_DISJOINT = |- (∀ s t : num -> bool, DISJOINT (NTRIE s) (NTRIE t) <=> DISJOINT s t) ∧ (∀ s : num -> bool, DISJOINT s NEMPTY) ∧ (∀ s : num -> bool, DISJOINT NEMPTY s) ∧ ¬DISJOINT NZERO NZERO ∧ (∀ s t : num -> bool, DISJOINT NZERO (NNODE s t) <=> DISJOINT s NZERO) ∧ (∀ s t : num -> bool, DISJOINT (NNODE s t) NZERO <=> DISJOINT s NZERO) ∧ (∀ s1 s2 t1 t2 : num -> bool, DISJOINT (NNODE s1 t1) (NNODE s2 t2) <=> DISJOINT s1 s2 ∧ DISJOINT t1 t2)
  #|thm NTRIE_DIFF = |- (∀ s t : num -> bool, DIFF (NTRIE s) (NTRIE t) = NTRIE (DIFF s t)) ∧ (∀ s : num -> bool, DIFF NEMPTY s = NEMPTY) ∧ (∀ s : num -> bool, DIFF s NEMPTY = s) ∧ DIFF NZERO NZERO = NEMPTY ∧ (∀ s t : num -> bool, DIFF NZERO (NNODE s t) = DIFF NZERO s) ∧ (∀ s t : num -> bool, DIFF (NNODE s t) NZERO = NNODE (DIFF s NZERO) t) ∧ (∀ s1 t1 s2 t2 : num -> bool, DIFF (NNODE s1 t1) (NNODE s2 t2) = NNODE (DIFF s1 s2) (DIFF t1 t2))
  #|thm NTRIE_IMAGE_DEF = |- ∀ f : num -> 'A, ∀ acc : 'A -> bool, ∀ s : num -> bool, NTRIE_IMAGE f acc s = UNION (IMAGE f s) acc
  #|thm NTRIE_IMAGE = |- (∀ f : num -> 'A, ∀ acc : 'A -> bool, NTRIE_IMAGE f acc NEMPTY = acc) ∧ (∀ f : num -> 'A, ∀ acc : 'A -> bool, NTRIE_IMAGE f acc NZERO = INSERT (f _0) acc) ∧ (∀ f : num -> 'A, ∀ acc : 'A -> bool, ∀ s t : num -> bool, NTRIE_IMAGE f acc (NNODE s t) = NTRIE_IMAGE (λ n : num, f (BIT1 n)) (NTRIE_IMAGE (λ n : num, f (BIT0 n)) acc s) t)
  #|thm IMAGE_EQ_NTRIE_IMAGE = |- ∀ f : num -> 'A, ∀ s : num -> bool, IMAGE f (NTRIE s) = NTRIE_IMAGE (λ n : num, f (NUMERAL n)) EMPTY['A] s
  #|
  #|state pair_def NTRIE
  #|state pair_def NEMPTY
  #|state pair_def NZERO
  #|state pair_def NNODE
  #|state pair_def NTRIE_IMAGE_DEF

///|
fn init {
  @theory.register_interface("Ntrie/ntrie", theory_interface)
}

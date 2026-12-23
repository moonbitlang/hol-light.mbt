// Checked-in human-readable theory interface for Formal_ineqs/list/list_conversions.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/list/list_conversions`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/list/list_conversions"
  #|
  #|thm HD_A_CONS = [t : list('A), h : 'A] |- HD (CONS h t) = h
  #|thm EL_0' = [t : list('A), h : 'A] |- EL _0 (CONS h t) = h
  #|thm EL_n' = [n : num, m : num, h : 'A, t : list('A)] _0 < n, PRE n = m |- EL n (CONS h t) = EL m t
  #|thm FST' = [y : 'B, x : 'A] |- FST (x, y) = x
  #|thm SND' = [x : 'A, y : 'B] |- SND (x, y) = y
  #|thm LENGTH_0' = |- LENGTH NIL['A] = _0
  #|thm LENGTH_CONS' = [h : 'A, t : list('A)] |- LENGTH (CONS h t) = SUC (LENGTH t)
  #|thm ZIP_0' = |- ZIP NIL['A] NIL['B] = NIL[prod('A, 'B)]
  #|thm ZIP_CONS' = [h1 : 'A, h2 : 'B, t1 : list('A), t2 : list('B)] |- ZIP (CONS h1 t1) (CONS h2 t2) = CONS (h1, h2) (ZIP t1 t2)
  #|thm ALL_0' = [P : 'A -> bool] |- ALL P NIL['A] <=> T
  #|thm ALL_CONS_T' = [P : 'A -> bool, h : 'A, t : list('A)] P h <=> T, ALL P t <=> T |- ALL P (CONS h t) <=> T
  #|thm ALL_CONS_F2' = [P : 'A -> bool, t : list('A), h : 'A] ALL P t <=> F |- ALL P (CONS h t) <=> F
  #|thm ALL_CONS_F1' = [P : 'A -> bool, h : 'A, t : list('A)] P h <=> F |- ALL P (CONS h t) <=> F
  #|thm ALL2_0' = [P : 'A -> 'B -> bool] |- ALL2 P NIL['A] NIL['B] <=> T
  #|thm ALL2_CONS_T' = [P : 'A -> 'B -> bool, h1 : 'A, h2 : 'B, t1 : list('A), t2 : list('B)] P h1 h2 <=> T, ALL2 P t1 t2 <=> T |- ALL2 P (CONS h1 t1) (CONS h2 t2) <=> T
  #|thm ALL2_CONS_F2' = [P : 'A -> 'B -> bool, t1 : list('A), t2 : list('B), h1 : 'A, h2 : 'B] ALL2 P t1 t2 <=> F |- ALL2 P (CONS h1 t1) (CONS h2 t2) <=> F
  #|thm ALL2_CONS_F1' = [P : 'A -> 'B -> bool, h1 : 'A, h2 : 'B, t1 : list('A), t2 : list('B)] P h1 h2 <=> F |- ALL2 P (CONS h1 t1) (CONS h2 t2) <=> F
  #|thm MEM_A_EMPTY = [x : 'A] |- MEM x NIL['A] <=> F
  #|thm MEM_A_HD = [x : 'A, h : 'A, t : list('A)] x = h <=> T |- MEM x (CONS h t) <=> T
  #|thm MEM_A_TL = [x : 'A, h : 'A, t : list('A)] x = h <=> F |- MEM x (CONS h t) <=> MEM x t
  #|thm FILTER_A_EMPTY = [P : 'A -> bool] |- FILTER P NIL['A] = NIL['A]
  #|thm FILTER_A_HD = [P : 'A -> bool, h : 'A, t : list('A)] P h <=> T |- FILTER P (CONS h t) = CONS h (FILTER P t)
  #|thm FILTER_A_TL = [P : 'A -> bool, h : 'A, t : list('A)] P h <=> F |- FILTER P (CONS h t) = FILTER P t
  #|thm MAP_AB_EMPTY = [f : 'A -> 'B] |- MAP f NIL['A] = NIL['B]
  #|thm MAP_AB_CONS = [h : 'A, f : 'A -> 'B, t : list('A)] |- MAP f (CONS h t) = CONS (f h) (MAP f t)
  #|thm ALL_A_HD = [P : 'A -> bool, h : 'A, t : list('A)] ALL P (CONS h t) |- P h
  #|thm ALL_A_TL = [P : 'A -> bool, h : 'A, t : list('A)] ALL P (CONS h t) |- ALL P t
  #|thm SET_OF_LIST_A_EMPTY = |- set_of_list NIL['A] = EMPTY['A]
  #|thm SET_OF_LIST_A_H = [h : 'A] |- set_of_list (CONS h NIL['A]) = INSERT h EMPTY['A]
  #|thm SET_OF_LIST_A_CONS = [h : 'A, t : list('A)] |- set_of_list (CONS h t) = INSERT h (set_of_list t)

///|
fn init {
  @theory.register_interface("Formal_ineqs/list/list_conversions", theory_interface)
}

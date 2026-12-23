// Checked-in human-readable theory interface for Examples/cong.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/cong`.

///|
pub let theory_interface : String =
  #|theory "Examples/cong"
  #|
  #|thm CONG = [x : int, y : int, n : int] |- `==` x y (int_mod n) <=> (∃ q : int, int_sub x y = int_mul q n)
  #|thm CONG_MOD_0 = [x : int, y : int] |- `==` x y (int_mod (int_of_num 0)) <=> x = y
  #|thm `CONG_MOD_1#v1` = [x : int, y : int] |- `==` x y (int_mod (int_of_num 1))
  #|thm CONG_REFL = |- ∀ n x : int, `==` x x (int_mod n)
  #|thm CONG_SYM = |- ∀ n x y : int, `==` x y (int_mod n) ==> `==` y x (int_mod n)
  #|thm CONG_TRANS = |- ∀ n x y z : int, `==` x y (int_mod n) ∧ `==` y z (int_mod n) ==> `==` x z (int_mod n)
  #|thm CONG_ADD = |- ∀ n x1 x2 y1 y2 : int, `==` x1 x2 (int_mod n) ∧ `==` y1 y2 (int_mod n) ==> `==` (int_add x1 y1) (int_add x2 y2) (int_mod n)
  #|thm CONG_NEG = |- ∀ n x1 x2 : int, `==` x1 x2 (int_mod n) ==> `==` (int_neg x1) (int_neg x2) (int_mod n)
  #|thm CONG_SUB = |- ∀ n x1 x2 y1 y2 : int, `==` x1 x2 (int_mod n) ∧ `==` y1 y2 (int_mod n) ==> `==` (int_sub x1 y1) (int_sub x2 y2) (int_mod n)
  #|thm CONG_MUL = |- ∀ n x1 x2 y1 y2 : int, `==` x1 x2 (int_mod n) ∧ `==` y1 y2 (int_mod n) ==> `==` (int_mul x1 y1) (int_mul x2 y2) (int_mod n)
  #|thm CONG_MOD_NEG = |- ∀ x y n : int, `==` x y (int_mod (int_neg n)) <=> `==` x y (int_mod n)
  #|thm CONG_MOD_ABS = |- ∀ x y n : int, `==` x y (int_mod (int_abs n)) <=> `==` x y (int_mod n)
  #|thm CONG_MULTIPLE = |- ∀ m n : int, `==` (int_mul m n) (int_of_num 0) (int_mod n)
  #|thm CONG_SELF = |- ∀ n : int, `==` n (int_of_num 0) (int_mod n)
  #|thm CONG_SELF_ABS = |- ∀ n : int, `==` (int_abs n) (int_of_num 0) (int_mod n)
  #|thm CONG_MOD_1 = [x : int, y : int] |- `==` x y (int_mod (int_of_num 1))
  #|thm CONG_REP_POS_POS = |- ∀ n x : int, int_le (int_of_num 0) x ∧ ¬(n = int_of_num 0) ==> (∃ y : int, int_le (int_of_num 0) y ∧ int_lt y (int_abs n) ∧ `==` x y (int_mod n))
  #|thm CONG_REP_POS = |- ∀ n x : int, ¬(n = int_of_num 0) ==> (∃ y : int, int_le (int_of_num 0) y ∧ int_lt y (int_abs n) ∧ `==` x y (int_mod n))
  #|thm CONG_REP_MIN = |- ∀ n x : int, ¬(n = int_of_num 0) ==> (∃ y : int, int_le (int_neg (int_abs n)) (int_mul (int_of_num 2) y) ∧ int_lt (int_mul (int_of_num 2) y) (int_abs n) ∧ `==` x y (int_mod n))
  #|thm CONG_REP_MIN_ABS = |- ∀ n x : int, ¬(n = int_of_num 0) ==> (∃ y : int, int_le (int_mul (int_of_num 2) (int_abs y)) (int_abs n) ∧ `==` x y (int_mod n))

///|
fn init {
  @theory.register_interface("Examples/cong", theory_interface)
}

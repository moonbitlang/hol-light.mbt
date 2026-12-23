// Checked-in human-readable theory interface for Complex/quelim_examples.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/complex/quelim_examples`.

///|
pub let theory_interface : String =
  #|theory "Complex/quelim_examples"
  #|
  #|thm `th#v1` = |- ∀ x y : complex, complex_pow x 2 = Cx (real_of_num 2) ∧ complex_pow y 2 = Cx (real_of_num 3) ==> complex_pow (complex_mul x y) 2 = Cx (real_of_num 6)
  #|thm `th#v2` = |- ∀ x a : complex, complex_pow a 2 = Cx (real_of_num 2) ∧ complex_add (complex_pow x 2) (complex_add (complex_mul a x) (Cx (real_of_num 1))) = Cx (real_of_num 0) ==> complex_add (complex_pow x 4) (Cx (real_of_num 1)) = Cx (real_of_num 0)
  #|thm `th#v3` = |- ∀ a x : complex, complex_pow a 2 = Cx (real_of_num 2) ∧ complex_add (complex_pow x 2) (complex_add (complex_mul a x) (Cx (real_of_num 1))) = Cx (real_of_num 0) ==> complex_add (complex_pow x 4) (Cx (real_of_num 1)) = Cx (real_of_num 0)
  #|thm `th#v4` = |- ¬(∃ a x y : complex, complex_pow a 2 = Cx (real_of_num 2) ∧ complex_add (complex_pow x 2) (complex_add (complex_mul a x) (Cx (real_of_num 1))) = Cx (real_of_num 0) ∧ complex_add (complex_mul y (complex_add (complex_pow x 4) (Cx (real_of_num 1)))) (Cx (real_of_num 1)) = Cx (real_of_num 0))
  #|thm `th#v5` = |- ∀ x : complex, ∃ y : complex, complex_pow x 2 = complex_pow y 3
  #|thm `th#v6` = |- ∀ x y z a b : complex, complex_sub (complex_mul (complex_add a b) (complex_add (complex_sub x y) z)) (complex_mul (complex_sub a b) (complex_add x (complex_add y z))) = complex_mul (Cx (real_of_num 2)) (complex_add (complex_mul b x) (complex_sub (complex_mul b z) (complex_mul a y)))
  #|thm `th#v7` = |- ∀ a b : complex, ¬(a = b) ==> (∃ x y : complex, complex_mul y (complex_pow x 2) = a ∧ complex_add (complex_mul y (complex_pow x 2)) x = b)
  #|thm `th#v8` = |- ∀ a b c x y : complex, complex_add (complex_mul a (complex_pow x 2)) (complex_add (complex_mul b x) c) = Cx (real_of_num 0) ∧ complex_add (complex_mul a (complex_pow y 2)) (complex_add (complex_mul b y) c) = Cx (real_of_num 0) ∧ ¬(x = y) ==> complex_mul a (complex_mul x y) = c ∧ complex_add (complex_mul a (complex_add x y)) b = Cx (real_of_num 0)
  #|thm `th#v9` = |- ¬(∀ a b c x y : complex, complex_add (complex_mul a (complex_pow x 2)) (complex_add (complex_mul b x) c) = Cx (real_of_num 0) ∧ complex_add (complex_mul a (complex_pow y 2)) (complex_add (complex_mul b y) c) = Cx (real_of_num 0) ==> complex_mul a (complex_mul x y) = c ∧ complex_add (complex_mul a (complex_add x y)) b = Cx (real_of_num 0))
  #|thm `th#v10` = |- ∀ y_1 y_2 y_3 y_4 : complex, y_1 = complex_mul (Cx (real_of_num 2)) y_3 ∧ y_2 = complex_mul (Cx (real_of_num 2)) y_4 ∧ complex_mul y_1 y_3 = complex_mul y_2 y_4 ==> complex_pow y_1 2 = complex_pow y_2 2
  #|thm `th#v11` = |- ∀ a1 b1 c1 a2 b2 c2 : complex, ¬(complex_mul a1 b2 = complex_mul a2 b1) ==> (∃ x y : complex, complex_add (complex_mul a1 x) (complex_mul b1 y) = c1 ∧ complex_add (complex_mul a2 x) (complex_mul b2 y) = c2)
  #|thm th = [b : complex, a : complex, c : complex] |- (∃ x y : complex, complex_add (complex_mul a (complex_pow x 2)) (complex_add (complex_mul b x) c) = Cx (real_of_num 0) ∧ complex_add (complex_mul a (complex_pow y 2)) (complex_add (complex_mul b y) c) = Cx (real_of_num 0) ∧ ¬(x = y)) <=> a = Cx (real_of_num 0) ∧ b = Cx (real_of_num 0) ∧ c = Cx (real_of_num 0) ∨ ¬(a = Cx (real_of_num 0)) ∧ ¬(complex_pow b 2 = complex_mul (Cx (real_of_num 4)) (complex_mul a c))

///|
fn init {
  @theory.register_interface("Complex/quelim_examples", theory_interface)
}

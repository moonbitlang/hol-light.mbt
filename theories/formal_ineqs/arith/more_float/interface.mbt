// Checked-in human-readable theory interface for Formal_ineqs/arith/more_float.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/arith/more_float`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/arith/more_float"
  #|
  #|thm float0_eq = |- float_num F _0 (D50 _0) = real_of_num 0
  #|thm float1_eq = |- float_num F (D1 _0) (D50 _0) = real_of_num 1
  #|thm float2_eq = |- float_num F (D2 _0) (D50 _0) = real_of_num 2
  #|thm float3_eq = |- float_num F (D3 _0) (D50 _0) = real_of_num 3
  #|thm float4_eq = |- float_num F (D4 _0) (D50 _0) = real_of_num 4
  #|thm num1_eq = |- D1 _0 = 1
  #|thm num2_eq = |- D2 _0 = 2
  #|thm num3_eq = |- D3 _0 = 3
  #|thm one_interval = |- interval_arith (real_of_num 1) (float_num F (D1 _0) (D50 _0), float_num F (D1 _0) (D50 _0))
  #|thm two_interval = |- interval_arith (real_of_num 2) (float_num F (D2 _0) (D50 _0), float_num F (D2 _0) (D50 _0))
  #|thm neg_two_interval = |- interval_arith (real_neg (real_of_num 2)) (float_num T (D2 _0) (D50 _0), float_num T (D2 _0) (D50 _0))
  #|thm FLOAT_EQ_0' = [s : bool, e : num, n : num] |- float_num s n e = real_of_num 0 <=> n = _0
  #|thm FLOAT_INTERVAL_LT0' = [hi : real, x : real, lo : real] real_lt hi (real_of_num 0) <=> T, interval_arith x (lo, hi) |- real_lt x (real_of_num 0)
  #|thm FLOAT_F_POS' = [n : num, e : num] |- real_le (real_of_num 0) (float_num F n e)
  #|thm FLOAT_NEG_F' = [n : num, e : num] |- float_num T n e = real_neg (float_num F n e)
  #|thm FLOAT_NEG_T' = [n : num, e : num] |- float_num F n e = real_neg (float_num T n e)
  #|thm IABS' = [x_hi : real, x_lo : real] |- iabs (x_lo, x_hi) = real_max x_hi (real_neg x_lo)
  #|thm FLOAT_IABS_FF = [n1 : num, e1 : num, n2 : num, e2 : num] |- iabs (float_num F n1 e1, float_num F n2 e2) = float_num F n2 e2
  #|thm FLOAT_IABS_TT = [n2 : num, e2 : num, n1 : num, e1 : num] |- iabs (float_num T n1 e1, float_num T n2 e2) = float_num F n1 e1
  #|thm INTERVAL_NOT_ZERO1' = [lo : real, hi : real] real_lt (real_of_num 0) lo <=> T |- interval_not_zero (lo, hi)
  #|thm INTERVAL_NOT_ZERO2' = [hi : real, lo : real] real_lt hi (real_of_num 0) <=> T |- interval_not_zero (lo, hi)
  #|thm INTERVAL_POS' = [lo : real, hi : real] real_lt (real_of_num 0) lo <=> T |- interval_pos (lo, hi)
  #|thm INTERVAL_NEG' = [hi : real, lo : real] real_lt hi (real_of_num 0) <=> T |- interval_neg (lo, hi)
  #|thm float_inv2_th = |- real_inv (real_of_num 2) = float_num F (D100 _0) (D49 _0)
  #|thm inv2_interval = |- interval_arith (float_num F (D100 _0) (D49 _0)) (float_num F (D100 _0) (D49 _0), float_num F (D100 _0) (D49 _0))
  #|thm BOUNDED_ON_INT = [int : prod(real, real), f : real -> real, f_bounds : prod(real, real)] ∀ x : real, interval_arith x int ==> interval_arith (f x) f_bounds |- bounded_on_int f int f_bounds
  #|thm BOUNDED_ON_INT_DEST = [f : real -> real, int : prod(real, real), f_bounds : prod(real, real)] bounded_on_int f int f_bounds |- ∀ x : real, interval_arith x int ==> interval_arith (f x) f_bounds
  #|thm ADD_INEQ_HI = [x1 : real, y1 : real, x2 : real, y2 : real, y : real] real_le x1 y1, real_le x2 y2, real_le (real_add y1 y2) y |- real_le (real_add x1 x2) y
  #|thm ADD_INEQ_LO = [x : real, x1 : real, x2 : real, y1 : real, y2 : real] real_le x (real_add x1 x2), real_le x1 y1, real_le x2 y2 |- real_le x (real_add y1 y2)
  #|thm SUB_INEQ_HI = [x1 : real, y1 : real, y2 : real, x2 : real, y : real] real_le x1 y1, real_le y2 x2, real_le (real_sub y1 y2) y |- real_le (real_sub x1 x2) y
  #|thm SUB_INEQ_LO = [x : real, x1 : real, x2 : real, y1 : real, y2 : real] real_le x (real_sub x1 x2), real_le x1 y1, real_le y2 x2 |- real_le x (real_sub y1 y2)
  #|thm MUL_INEQ_HI = [x1 : real, y1 : real, x2 : real, y2 : real, y : real] real_le x1 y1, real_le x2 y2, real_le (real_of_num 0) x1, real_le (real_of_num 0) x2, real_le (real_mul y1 y2) y |- real_le (real_mul x1 x2) y
  #|thm MUL_INEQ_POS_CONST_HI = [x : real, y1 : real, y2 : real, z : real] real_le (real_of_num 0) x <=> T, real_le y1 y2, real_le (real_mul x y2) z |- real_le (real_mul x y1) z

///|
fn init {
  @theory.register_interface("Formal_ineqs/arith/more_float", theory_interface)
}

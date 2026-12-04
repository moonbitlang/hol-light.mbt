///|
test "Big_int: Euclidean division, square root, power" {
  debug_inspect(@num.quomod_big_int(-7N, 2N), content="(-4, 1)")
  debug_inspect(@num.quomod_big_int(-7N, -2N), content="(4, 1)")
  debug_inspect(@num.quomod_big_int(7N, -2N), content="(-3, 1)")
  inspect(@num.sqrt_big_int(99N), content="9")
  inspect(@num.sqrt_big_int(100N), content="10")
  inspect(
    @num.sqrt_big_int(@num.power_int_positive_int(10L, 40L)),
    content="100000000000000000000",
  )
  inspect(@num.sign_big_int(-3N), content="-1")
}

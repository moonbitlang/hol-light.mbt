// Checked-in human-readable theory interface for Tutorial/Tactics_and_tacticals.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Tactics_and_tacticals`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Tactics_and_tacticals"
  #|
  #|thm `trivial#v1` = [f : prod(num, num) -> num, n : num] |- 2 <= n ∧ n <= 2 ==> f (2, 2) + n < f (n, n) + 7
  #|thm `trivial#v2` = [f : prod(num, num) -> num, n : num] |- 2 <= n ∧ n <= 2 ==> f (2, 2) + n < f (n, n) + 7
  #|thm `trivial#v3` = [f : prod(num, num) -> num, n : num] |- 2 <= n ∧ n <= 2 ==> f (2, 2) + n < f (n, n) + 7
  #|thm `trivial#v4` = [f : prod(num, num) -> num, n : num] |- 2 <= n ∧ n <= 2 ==> f (2, 2) + n < f (n, n) + 7
  #|thm `trivial#v5` = |- ∀ x y : real, real_lt (real_of_num 0) (real_mul x y) ==> (real_lt (real_of_num 0) x <=> real_lt (real_of_num 0) y)
  #|thm trivial = |- ∀ x y : real, real_lt (real_of_num 0) (real_mul x y) ==> (real_lt (real_of_num 0) x <=> real_lt (real_of_num 0) y)
  #|thm SUM_OF_NUMBERS = |- ∀ n : num, nsum (`..` 1 n) (λ i : num, i) = DIV (n * (n + 1)) 2
  #|thm SUM_OF_SQUARES = |- ∀ n : num, nsum (`..` 1 n) (λ i : num, i * i) = DIV (n * ((n + 1) * (2 * n + 1))) 6
  #|thm SUM_OF_CUBES = |- ∀ n : num, nsum (`..` 1 n) (λ i : num, i * (i * i)) = DIV (n * (n * ((n + 1) * (n + 1)))) 4

///|
fn init {
  @theory.register_interface("Tutorial/Tactics_and_tacticals", theory_interface)
}

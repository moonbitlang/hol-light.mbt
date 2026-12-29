// Edge-case and performance regression tests for tiered ASM_ARITH_TAC,
// ASM_INT_ARITH_TAC, and ASM_REAL_ARITH_TAC.

///|
fn prove_with(stmt : String, tac : @tactics.Tactic) -> @kernel.Thm raise {
  @tactics.prove(@term_syntax.parse_term(stmt), tac)
}

///|
test "asm_arith_tac handles mixed non-arith, conj, disj, cond, int, real, and beta" {
  // 1. Basic arithmetic amidst irrelevant predicates & non-num equalities
  let th1 = prove_with(
    "∀ P : (Num) -> Bool, ∀ f : (A) -> A, ∀ xs : A, ∀ ys : A, ∀ a : Num, ∀ b : Num, " +
    "P(a) && xs == f(ys) && a < b && b < 10 → a + 1 <= 10",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th1).is_empty())

  // 2. Unsplit mixed conjunction (star-like irrelevant conjunct && arith conjunct)
  let th2 = prove_with(
    "∀ P : Bool, ∀ a : Num, ∀ b : Num, " + "(P && a < b) → a <= b",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.gen_tac),
      @tactics.then_tac(@tactics.disch_tac, @int.asm_arith_tac),
    ),
  )
  assert_true(@kernel.hyp(th2).is_empty())

  // 3. Disjunctive arithmetic assumption needed (Tier 2) alongside unrelated noise
  let th3 = prove_with(
    "∀ P : Bool, ∀ a : Num, ∀ b : Num, ∀ c : Num, " +
    "P && (b == 0 || b == 1 || b == 2 || b == 3) && c < 100 && (a == 0 || a == 4 || a == 8) → a < 10",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th3).is_empty())

  // 4. Negated equality `!(a == 0)` needed (Tier 2)
  let th4 = prove_with(
    "∀ a : Num, ∀ b : Num, !(b == 0) && !(a == 0) → 1 <= a",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th4).is_empty())

  // 5. Disconnected contradiction proving an opaque non-arithmetic goal (Tier 3)
  let th5 = prove_with(
    "∀ P : Bool, ∀ a : Num, a < 5 && 10 <= a → P",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th5).is_empty())

  // 6. COND guard sharing with non-arithmetic hypothesis
  let th6 = prove_with(
    "∀ b : Bool, ∀ x : Num, b && x < 5 → (if b { x } else { 100 }) < 10",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th6).is_empty())

  // 7. Negated non-num equality containing COND (REFL_CLAUSE interaction)
  let th7 = prove_with(
    "∀ k : Num, ∀ a : A, ∀ b : A, " +
    "!((if k == 0 { a } else { b }) == a) → !(k == 0)",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th7).is_empty())

  // 8. Mixed Num + Int hypothesis in ASM_ARITH_TAC
  let th8 = prove_with(
    "∀ x : Int, ∀ y : Int, int_le(x, y) && int_lt(y, int_of_num(5)) → int_lt(x, int_of_num(5))",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th8).is_empty())

  // 9. Applied lambda (beta-redex) in assumption
  let th9 = prove_with(
    "∀ n : Num, ((x : Num) => x < 5)(n) → n < 10",
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.then_tac(@tactics.disch_tac, @int.asm_arith_tac),
    ),
  )
  assert_true(@kernel.hyp(th9).is_empty())

  // 10. F hypothesis short-circuit
  let th10 = prove_with(
    "∀ P : Bool, false → P",
    @tactics.then_tac(
      @tactics.gen_tac,
      @tactics.then_tac(@tactics.disch_tac, @int.asm_arith_tac),
    ),
  )
  assert_true(@kernel.hyp(th10).is_empty())

  // 11. TRY ASM_ARITH_TAC fails cleanly on unprovable non-arith goal with heavy COND noise
  let th11 = prove_with(
    "∀ P : (Num) -> Bool, ∀ Q : Bool, ∀ a : Num, ∀ b : Num, ∀ c : Num, ∀ d : Num, " +
    "P(if a == 0 { 1 } else { 2 }) && P(if b == 0 { 1 } else { 2 }) && " +
    "P(if c == 0 { 1 } else { 2 }) && P(if d == 0 { 1 } else { 2 }) && " +
    "a < 10 && Q → Q",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @tactics.then_tac(
        @tactics.try_tac(@int.asm_arith_tac),
        @tactics.first_assum(u => @tactics.accept_tac(u)),
      ),
    ),
  )
  assert_true(@kernel.hyp(th11).is_empty())

  // 12. ASM_INT_ARITH_TAC and ASM_REAL_ARITH_TAC with irrelevant noise
  let th12 = prove_with(
    "∀ P : (Int) -> Bool, ∀ x : Int, ∀ y : Int, " +
    "P(if int_le(x, y) { x } else { y }) && int_lt(x, y) → int_le(int_add(x, int_of_num(1)), y)",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_int_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th12).is_empty())

  let th13 = prove_with(
    "∀ P : (Real) -> Bool, ∀ x : Real, ∀ y : Real, " +
    "P(if real_le(x, y) { x } else { y }) && real_lt(x, y) → real_le(x, y)",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @calc_rat.asm_real_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th13).is_empty())

  // 14. Top-level Bool-typed COND hypothesis (if c then (y = m + z) else (y = -m + z))
  let th14 = prove_with(
    "∀ y : Real, ∀ m : Real, ∀ z : Real, " +
    "z == real_of_num(0) && (if real_le(real_of_num(0), y) { y == m + z } else { y == -m + z }) → abs(y) == abs(m)",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th14).is_empty())

  // 15. Num SUB inside uninterpreted predicate (Tier 5 compatibility fallback)
  let th15 = prove_with(
    "∀ P : (Num) -> Bool, ∀ r : Num, " +
    "!P(r - 1) && !(4 * r == 0) && r < 286 → 4 <= 4 * r",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th15).is_empty())
}

///|
test "asm_arith_tac avoids exponential blowup under many irrelevant COND and disj hypotheses" {
  // 12 irrelevant COND-bearing predicates + a 10-way unrelated disjunction +
  // 8 unrelated negated equalities: upstream ASM_ARITH_TAC explodes (>2^20 branches).
  let th_ok = prove_with(
    "∀ P : (Num) -> Bool, ∀ a : Num, ∀ b : Num, ∀ c : Num, " +
    "∀ d0 : Num, ∀ d1 : Num, ∀ d2 : Num, ∀ d3 : Num, " +
    "∀ d4 : Num, ∀ d5 : Num, ∀ d6 : Num, ∀ d7 : Num, " +
    "P(if d0 == 0 { 1 } else { 2 }) && P(if d1 == 0 { 1 } else { 2 }) && " +
    "P(if d2 == 0 { 1 } else { 2 }) && P(if d3 == 0 { 1 } else { 2 }) && " +
    "P(if d4 == 0 { 1 } else { 2 }) && P(if d5 == 0 { 1 } else { 2 }) && " +
    "P(if d6 == 0 { 1 } else { 2 }) && P(if d7 == 0 { 1 } else { 2 }) && " +
    "P(if a == 0 { d0 } else { d1 }) && P(if b == 0 { d2 } else { d3 }) && " +
    "P(if c == 0 { d4 } else { d5 }) && P(if c == 1 { d6 } else { d7 }) && " +
    "(c == 0 || c == 4 || c == 8 || c == 32 || c == 36 || c == 120 || c == 124 || c == 128 || c == 132 || c == 136) && " +
    "!(d0 == 0) && !(d1 == 0) && !(d2 == 0) && !(d3 == 0) && " +
    "!(d4 == 0) && !(d5 == 0) && !(d6 == 0) && !(d7 == 0) && " +
    "a + 4 <= b && b <= 40960 → a + 4 <= 40960",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th_ok).is_empty())

  // Same irrelevant COND blowup on a failing TRY ASM_ARITH_TAC over an opaque goal.
  let th_try = prove_with(
    "∀ P : (Num) -> Bool, ∀ Q : Bool, ∀ a : Num, " +
    "∀ d0 : Num, ∀ d1 : Num, ∀ d2 : Num, ∀ d3 : Num, " +
    "∀ d4 : Num, ∀ d5 : Num, ∀ d6 : Num, ∀ d7 : Num, " +
    "P(if d0 == 0 { 1 } else { 2 }) && P(if d1 == 0 { 1 } else { 2 }) && " +
    "P(if d2 == 0 { 1 } else { 2 }) && P(if d3 == 0 { 1 } else { 2 }) && " +
    "P(if d4 == 0 { 1 } else { 2 }) && P(if d5 == 0 { 1 } else { 2 }) && " +
    "P(if d6 == 0 { 1 } else { 2 }) && P(if d7 == 0 { 1 } else { 2 }) && " +
    "a < 10 && Q → Q",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @tactics.then_tac(
        @tactics.try_tac(@int.asm_arith_tac),
        @tactics.first_assum(u => @tactics.accept_tac(u)),
      ),
    ),
  )
  assert_true(@kernel.hyp(th_try).is_empty())
}

///|
test "asm_arith_tac splits multi-conjunct goals with independent COND branches" {
  // 8 independent COND-bearing conjuncts in the goal: without goal splitting,
  // linear arithmetic expands 2^8 = 256 branches at once; with splitting, each
  // conjunct is solved independently with 2 branches.
  let th = prove_with(
    "∀ a0 : Num, ∀ a1 : Num, ∀ a2 : Num, ∀ a3 : Num, " +
    "∀ a4 : Num, ∀ a5 : Num, ∀ a6 : Num, ∀ a7 : Num, " +
    "a0 <= 10 && a1 <= 10 && a2 <= 10 && a3 <= 10 && " +
    "a4 <= 10 && a5 <= 10 && a6 <= 10 && a7 <= 10 → " +
    "(if a0 == 0 { a0 + 1 } else { a0 }) <= 10 && " +
    "(if a1 == 0 { a1 + 1 } else { a1 }) <= 10 && " +
    "(if a2 == 0 { a2 + 1 } else { a2 }) <= 10 && " +
    "(if a3 == 0 { a3 + 1 } else { a3 }) <= 10 && " +
    "(if a4 == 0 { a4 + 1 } else { a4 }) <= 10 && " +
    "(if a5 == 0 { a5 + 1 } else { a5 }) <= 10 && " +
    "(if a6 == 0 { a6 + 1 } else { a6 }) <= 10 && " +
    "(if a7 == 0 { a7 + 1 } else { a7 }) <= 10",
    @tactics.then_tac(
      @tactics.repeat_tac(@tactics.strip_tac),
      @int.asm_arith_tac,
    ),
  )
  assert_true(@kernel.hyp(th).is_empty())
}

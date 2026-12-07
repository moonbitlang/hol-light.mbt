// Translated from upstream RichterHilbertAxiomGeometry/inverse_bug_puzzle_read.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("RichterHilbertAxiomGeometry/inverse_bug_puzzle_read")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// RichterHilbertAxiomGeometry/inverse_bug_puzzle_read.ml:22
fn step_1() -> Unit raise {
  @preterm.new_type_abbrev("triple", @term_syntax.parse_type("(Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])"))
}

///|
/// VEC2_TAC
fn step_2() -> Unit raise {
  let t1 = @tactics.conv_tac(@calc_rat.real_ring)
  vec2_tac_c.set(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("FORALL_2"), @vectors.thm("SUM_2"), @cart.thm("DIMINDEX_2"), @vectors.thm("VECTOR_2"), @vectors.thm("vector_add"), @vectors.thm("vec"), @vectors.thm("dot"), @vectors.thm("orthogonal"), @vectors.thm("basis"), @vectors.thm("vector_neg"), @vectors.thm("vector_sub"), @vectors.thm("vector_mul"), @calc_num.thm("ARITH")])), t1))
}

///|
let vec2_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("VEC2_TAC")

///|
/// `VEC2_TAC`
pub fn vec2_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (vec2_tac_c.get())(x)
}

///|
/// oriented_area
fn step_3() -> Unit raise {
  thm_store.set("oriented_area", @pair.new_definition(@term_syntax.parse_term("(oriented_area : ((Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])) -> Real)(((a : Cart[Real, 2]), (b : Cart[Real, 2]), (c : Cart[Real, 2]))) == ((op_dollar(b, 1) - op_dollar(a, 1)) * (op_dollar(c, 2) - op_dollar(a, 2)) - (op_dollar(c, 1) - op_dollar(a, 1)) * (op_dollar(b, 2) - op_dollar(a, 2))) / real_of_num(2)")))
}

///|
/// move
fn step_4() -> Unit raise {
  thm_store.set("move", @readable.newdefinition("∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], (`move` : ((Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])) -> Bool)((A, B, C), (A', B', C')) == (B == B' && C == C' && collinear({vec(0), C - B, A' - A}) || A == A' && C == C' && collinear({vec(0), C - A, B' - B}) || A == A' && B == B' && collinear({vec(0), B - A, C' - C}))"))
}

///|
/// reachable
fn step_5() -> Unit raise {
  thm_store.set("reachable", @readable.newdefinition("∀ p : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∀ p' : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), (reachable : ((Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])) -> Bool)(p, p') == (∃ n : Num, ∃ s : (Num) -> (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), s(0) == p && s(n) == p' && (∀ m : Num, 0 <= m && m < n → `move`(s(m), s(SUC(m)))))"))
}

///|
/// reachableN
fn step_6() -> Unit raise {
  thm_store.set("reachableN", @readable.newdefinition("∀ p : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∀ p' : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∀ n : Num, (reachableN : ((Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), Num) -> Bool)(p, p', n) == (∃ s : (Num) -> (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), s(0) == p && s(n) == p' && (∀ m : Num, 0 <= m && m < n → `move`(s(m), s(SUC(m)))))"))
}

///|
/// move2Cond
fn step_7() -> Unit raise {
  thm_store.set("move2Cond", @readable.newdefinition("∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], (move2Cond : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]) -> Bool)(A, B, A', B') == (!collinear({B, A, A'}) && !collinear({A', B, B'}) || !collinear({A, B, B'}) && !collinear({B', A, A'}))"))
}

///|
/// oriented_areaSymmetry
fn step_8() -> Unit raise {
  thm_store.set("oriented_areaSymmetry", @readable.prove(
    "oriented_area(((A : Cart[Real, 2]), (B : Cart[Real, 2]), (C : Cart[Real, 2]))) == oriented_area(((A' : Cart[Real, 2]), (B' : Cart[Real, 2]), (C' : Cart[Real, 2]))) → oriented_area((B, C, A)) == oriented_area((B', C', A')) && oriented_area((C, A, B)) == oriented_area((C', A', B')) && oriented_area((A, C, B)) == oriented_area((A', C', B')) && oriented_area((B, A, C)) == oriented_area((B', A', C')) && oriented_area((C, B, A)) == oriented_area((C', B', A'))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("oriented_area", () => thm_store.get("oriented_area"))],
        ),
        vec2_tac,
      ],
    ),
  ))
}

///|
/// COLLINEAR_3_2Dzero
fn step_12() -> Unit raise {
  thm_store.set("COLLINEAR_3_2Dzero", @readable.prove(
    "∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], collinear({vec(0), y, z}) == (op_dollar(z, 1) * op_dollar(y, 2) == op_dollar(y, 1) * op_dollar(z, 2))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("COLLINEAR_3_2D", () => @vectors.thm("COLLINEAR_3_2D"))],
        ),
        vec2_tac,
      ],
    ),
  ))
}

///|
/// Noncollinear_3ImpliesDistinct
fn step_14() -> Unit raise {
  thm_store.set("Noncollinear_3ImpliesDistinct", @readable.prove(
    "!collinear({(a : Cart[Real, _]), (b : Cart[Real, _]), (c : Cart[Real, _])}) → !(a == b) && !(a == c) && !(b == c)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm(
          "COLLINEAR_BETWEEN_CASES",
          () => @vectors.thm("COLLINEAR_BETWEEN_CASES"),
        ),
        @readable.Thm("BETWEEN_REFL", () => @vectors.thm("BETWEEN_REFL")),
      ],
    ),
  ))
}

///|
/// collinearSymmetry
fn step_18() -> Unit raise {
  thm_store.set("collinearSymmetry", @readable.prove(
    "collinear({(A : Cart[Real, _]), (B : Cart[Real, _]), (C : Cart[Real, _])}) → collinear({A, C, B}) && collinear({B, A, C}) && collinear({B, C, A}) && collinear({C, A, B}) && collinear({C, B, A})",
    @readable.steps(
      [
        @readable.have(
          "SUBSET({A, C, B}, {A, B, C}) && SUBSET({B, A, C}, {A, B, C}) && SUBSET({B, C, A}, {A, B, C}) && SUBSET({C, A, B}, {A, B, C}) && SUBSET({C, B, A}, {A, B, C})",
          "",
          @readable.by(@readable.set, []),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Thm("COLLINEAR_SUBSET", () => @vectors.thm("COLLINEAR_SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// Noncollinear_2Span
fn step_21() -> Unit raise {
  thm_store.set("Noncollinear_2Span", @readable.prove(
    "∀ u : Cart[Real, 2], ∀ v : Cart[Real, 2], ∀ w : Cart[Real, 2], !collinear({vec(0), v, w}) → (∃ s : Real, ∃ t : Real, op_pct(s, v) + op_pct(t, w) == u)",
    @readable.steps(
      [
        @readable.intro_tac("forall u v w, H1"),
        @readable.have(
          "!(op_dollar(v, 1) * op_dollar(w, 2) - op_dollar(w, 1) * op_dollar(v, 2) == real_of_num(0))",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("COLLINEAR_3_2Dzero", () => thm_store.get("COLLINEAR_3_2Dzero")),
              @readable.Thm("REAL_SUB_0", () => @realarith.thm("REAL_SUB_0")),
            ],
          ),
        ),
        @readable.consider(
          "M",
          "∃ M : Cart[Cart[Real, 2], 2], M == transp(vector([v, w]))",
          "Mexists",
          @readable.by(@readable.fol, [@readable.Prev]),
        ),
        @readable.have(
          "!(det(M) == real_of_num(0)) && (∀ x : Cart[Real, 2], op_dollar(matrix_vector_mul(M, x), 1) == op_dollar(v, 1) * op_dollar(x, 1) + op_dollar(w, 1) * op_dollar(x, 2) && op_dollar(matrix_vector_mul(M, x), 2) == op_dollar(v, 2) * op_dollar(x, 1) + op_dollar(w, 2) * op_dollar(x, 2))",
          "MatMult",
          @readable.by(
            @readable.simplify,
            [
              @readable.Label("H1'"),
              @readable.Label("Mexists"),
              @readable.Thm("matrix_vector_mul", () => @vectors.thm("matrix_vector_mul")),
              @readable.Thm("DIMINDEX_2", () => @cart.thm("DIMINDEX_2")),
              @readable.Thm("SUM_2", () => @vectors.thm("SUM_2")),
              @readable.Thm("TRANSP_COMPONENT", () => @vectors.thm("TRANSP_COMPONENT")),
              @readable.Thm("VECTOR_2", () => @vectors.thm("VECTOR_2")),
              @readable.Thm("LAMBDA_BETA", () => @cart.thm("LAMBDA_BETA")),
              @readable.Thm("ARITH", () => @calc_num.thm("ARITH")),
              @readable.Thm("CART_EQ", () => @cart.thm("CART_EQ")),
              @readable.Thm("FORALL_2", () => @vectors.thm("FORALL_2")),
              @readable.Thm("DET_2", () => @determinants.thm("DET_2")),
            ],
          ),
        ),
        @readable.have(
          "∀ r : Num, ∀ n : Num, !(r < n) && r <= MIN(n, n) → r == n",
          "",
          @readable.by(@readable.arithmetic, []),
        ),
        @readable.consider(
          "x",
          "∃ x : Cart[Real, 2], matrix_vector_mul(M, x) == u",
          "xDef",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("MatMult"),
              @readable.Prev,
              @readable.Thm("DET_EQ_0_RANK", () => @determinants.thm("DET_EQ_0_RANK")),
              @readable.Thm("RANK_BOUND", () => @vectors.thm("RANK_BOUND")),
              @readable.Thm(
                "MATRIX_FULL_LINEAR_EQUATIONS",
                () => @vectors.thm("MATRIX_FULL_LINEAR_EQUATIONS"),
              ),
            ],
          ),
        ),
        @readable.exists("op_dollar(x, 1)"),
        @readable.exists("op_dollar(x, 2)"),
        @readable.have(
          "op_dollar(x, 1) * op_dollar(v, 1) + op_dollar(x, 2) * op_dollar(w, 1) == op_dollar(u, 1) && op_dollar(x, 1) * op_dollar(v, 2) + op_dollar(x, 2) * op_dollar(w, 2) == op_dollar(u, 2)",
          "xDef",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("MatMult"),
              @readable.Label("xDef"),
              @readable.Thm("REAL_MUL_SYM", () => @realax.thm("REAL_MUL_SYM")),
            ],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Prev,
            @readable.Thm("CART_EQ", () => @cart.thm("CART_EQ")),
            @readable.Thm("LAMBDA_BETA", () => @cart.thm("LAMBDA_BETA")),
            @readable.Thm("FORALL_2", () => @vectors.thm("FORALL_2")),
            @readable.Thm("SUM_2", () => @vectors.thm("SUM_2")),
            @readable.Thm("DIMINDEX_2", () => @cart.thm("DIMINDEX_2")),
            @readable.Thm("VECTOR_2", () => @vectors.thm("VECTOR_2")),
            @readable.Thm("vector_add", () => @vectors.thm("vector_add")),
            @readable.Thm("vector_mul", () => @vectors.thm("vector_mul")),
            @readable.Thm("ARITH", () => @calc_num.thm("ARITH")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// moveInvariant
fn step_42() -> Unit raise {
  thm_store.set("moveInvariant", @readable.prove(
    "∀ p : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∀ p' : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), `move`(p, p') → oriented_area(p) == oriented_area(p')",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
            @readable.Thm("move", () => thm_store.get("move")),
            @readable.Thm("oriented_area", () => thm_store.get("oriented_area")),
            @readable.Thm("COLLINEAR_LEMMA", () => @vectors.thm("COLLINEAR_LEMMA")),
            @readable.Thm("vector_mul", () => @vectors.thm("vector_mul")),
          ],
        ),
        vec2_tac,
      ],
    ),
  ))
}

///|
/// ReachLemma
fn step_46() -> Unit raise {
  thm_store.set("ReachLemma", @readable.prove(
    "∀ p : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∀ p' : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), reachable(p, p') == (∃ n : Num, reachableN(p, p', n))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("reachable", () => thm_store.get("reachable")),
            @readable.Thm("reachableN", () => thm_store.get("reachableN")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// reachableN_CLAUSES
fn step_49() -> Unit raise {
  thm_store.set("reachableN_CLAUSES", @readable.prove(
    "∀ p : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∀ p' : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), reachableN(p, p', 0) == (p == p') && (∀ n : Num, reachableN(p, p', SUC(n)) == (∃ q : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), reachableN(p, q, n) && `move`(q, p')))",
    @readable.steps(
      [
        @readable.intro_tac("forall p p'"),
        @readable.consider(
          "s0",
          "∃ s0 : (Num) -> (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), s0 == ((m : Num) => p)",
          "s0exists",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "reachableN(p, p', 0) == (p == p')",
          "0CLAUSE",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("s0exists"),
              @readable.Thm("LE_0", () => @arith.thm("LE_0")),
              @readable.Thm("reachableN", () => thm_store.get("reachableN")),
              @readable.Thm("LT", () => @arith.thm("LT")),
            ],
          ),
        ),
        @readable.have(
          "∀ n : Num, reachableN(p, p', SUC(n)) → (∃ q : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), reachableN(p, q, n) && `move`(q, p'))",
          "Imp1",
          @readable.steps(
            [
              @readable.intro_tac("forall n, H1"),
              @readable.consider(
                "s",
                "∃ s : (Num) -> (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), s(0) == p && s(SUC(n)) == p' && (∀ m : Num, m < SUC(n) → `move`(s(m), s(SUC(m))))",
                "sDef",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("H1"),
                    @readable.Thm("LE_0", () => @arith.thm("LE_0")),
                    @readable.Thm("reachableN", () => thm_store.get("reachableN")),
                  ],
                ),
              ),
              @readable.consider(
                "q",
                "∃ q : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), q == s(n)",
                "qDef",
                @readable.by(@readable.fol, []),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("sDef"),
                  @readable.Label("qDef"),
                  @readable.Thm("LE_0", () => @arith.thm("LE_0")),
                  @readable.Thm("reachableN", () => thm_store.get("reachableN")),
                  @readable.Thm("LT", () => @arith.thm("LT")),
                ],
              ),
            ],
          ),
        ),
        @readable.have(
          "∀ n : Num, (∃ q : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), reachableN(p, q, n) && `move`(q, p')) → reachableN(p, p', SUC(n))",
          "Imp2",
          @readable.steps(
            [
              @readable.intro_tac("forall n"),
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm("IMP_CONJ", () => @theorems.thm("IMP_CONJ")),
                  @readable.Thm(
                    "LEFT_IMP_EXISTS_THM",
                    () => @theorems.thm("LEFT_IMP_EXISTS_THM"),
                  ),
                ],
              ),
              @readable.intro_tac("forall q, nReach, move_qp'"),
              @readable.consider(
                "s",
                "∃ s : (Num) -> (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), s(0) == p && s(n) == q && (∀ m : Num, m < n → `move`(s(m), s(SUC(m))))",
                "sDef",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("nReach"),
                    @readable.Thm("reachableN", () => thm_store.get("reachableN")),
                    @readable.Thm("LT", () => @arith.thm("LT")),
                    @readable.Thm("LE_0", () => @arith.thm("LE_0")),
                  ],
                ),
              ),
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm("reachableN", () => thm_store.get("reachableN")),
                  @readable.Thm("LT", () => @arith.thm("LT")),
                  @readable.Thm("LE_0", () => @arith.thm("LE_0")),
                ],
              ),
              @readable.exists("(m : Num) => if m < SUC(n) { s(m) } else { p' }"),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("sDef"),
                  @readable.Label("move_qp'"),
                  @readable.Thm("LT_0", () => @arith.thm("LT_0")),
                  @readable.Thm("LT_REFL", () => @arith.thm("LT_REFL")),
                  @readable.Thm("LT", () => @arith.thm("LT")),
                  @readable.Thm("LT_SUC", () => @arith.thm("LT_SUC")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Label("0CLAUSE"), @readable.Label("Imp1"), @readable.Label("Imp2")],
        ),
      ],
    ),
  ))
}

///|
/// reachableInvariant
fn step_57() -> Unit raise {
  thm_store.set("reachableInvariant", @readable.prove(
    "∀ p : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∀ p' : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), reachable(p, p') → oriented_area(p) == oriented_area(p')",
    @readable.steps(
      [
        @readable.by(
          @readable.simplify,
          [
            @readable.Thm("ReachLemma", () => thm_store.get("ReachLemma")),
            @readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM")),
            @readable.Thm("SWAP_FORALL_THM", () => @theorems.thm("SWAP_FORALL_THM")),
          ],
        ),
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("num_INDUCTION", () => @nums.thm("num_INDUCTION")),
        ),
        @readable.by(
          @readable.simplify,
          [@readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES"))],
        ),
        @readable.intro_tac("forall n, nStep"),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("nStep"),
            @readable.Thm("moveInvariant", () => thm_store.get("moveInvariant")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// reachableN_One
fn step_64() -> Unit raise {
  thm_store.set("reachableN_One", @readable.prove(
    "reachableN((P0 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), (P1 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), 1) == `move`(P0, P1)",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("ONE", () => @arith.thm("ONE")),
        @readable.Thm("reachableN", () => thm_store.get("reachableN")),
        @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
      ],
    ),
  ))
}

///|
/// reachableN_Two
fn step_66() -> Unit raise {
  thm_store.set("reachableN_Two", @readable.prove(
    "reachableN((P0 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), (P2 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), 2) == (∃ P1 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), `move`(P0, P1) && `move`(P1, P2))",
    @readable.by(
      @readable.fol,
      [
        @readable.Thm("TWO", () => @arith.thm("TWO")),
        @readable.Thm("reachableN_One", () => thm_store.get("reachableN_One")),
        @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
      ],
    ),
  ))
}

///|
/// reachableN_Three
fn step_69() -> Unit raise {
  thm_store.set("reachableN_Three", @readable.prove(
    "reachableN((P0 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), (P3 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), 3) == (∃ P1 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P2 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), `move`(P0, P1) && `move`(P1, P2) && `move`(P2, P3))",
    @readable.by(
      @readable.fol,
      [
        @readable.TermRule(@int.arith_rule, "3 == SUC(2)"),
        @readable.Thm("reachableN_Two", () => thm_store.get("reachableN_Two")),
        @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
      ],
    ),
  ))
}

///|
/// reachableN_Four
fn step_72() -> Unit raise {
  thm_store.set("reachableN_Four", @readable.prove(
    "reachableN((P0 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), (P4 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), 4) == (∃ P1 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P2 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P3 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), `move`(P0, P1) && `move`(P1, P2) && `move`(P2, P3) && `move`(P3, P4))",
    @readable.by(
      @readable.fol,
      [
        @readable.TermRule(@int.arith_rule, "4 == SUC(3)"),
        @readable.Thm("reachableN_Three", () => thm_store.get("reachableN_Three")),
        @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
      ],
    ),
  ))
}

///|
/// reachableN_Five
fn step_74() -> Unit raise {
  thm_store.set("reachableN_Five", @readable.prove(
    "reachableN((P0 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), (P5 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2])), 5) == (∃ P1 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P2 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P3 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P4 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), `move`(P0, P1) && `move`(P1, P2) && `move`(P2, P3) && `move`(P3, P4) && `move`(P4, P5))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.TermRule(@int.arith_rule, "5 == SUC(4)"),
            @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Thm("reachableN_Four", () => thm_store.get("reachableN_Four"))],
        ),
      ],
    ),
  ))
}

///|
/// moveSymmetry
fn step_76() -> Unit raise {
  thm_store.set("moveSymmetry", @readable.prove(
    "`move`(((A : Cart[Real, 2]), (B : Cart[Real, 2]), (C : Cart[Real, 2])), ((A' : Cart[Real, 2]), (B' : Cart[Real, 2]), (C' : Cart[Real, 2]))) → `move`((B, C, A), (B', C', A')) && `move`((C, A, B), (C', A', B')) && `move`((A, C, B), (A', C', B')) && `move`((B, A, C), (B', A', C')) && `move`((C, B, A), (C', B', A'))",
    @readable.steps(
      [
        @readable.have(
          "∀ X : Cart[Real, 2], ∀ Y : Cart[Real, 2], ∀ Z : Cart[Real, 2], ∀ X' : Cart[Real, 2], collinear({vec(0), Z - Y, X' - X}) → collinear({vec(0), Y - Z, X' - X})",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [@readable.Thm("COLLINEAR_3_2Dzero", () => thm_store.get("COLLINEAR_3_2Dzero"))],
              ),
              vec2_tac,
            ],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.by(@readable.rewrite, [@readable.Thm("move", () => thm_store.get("move"))]),
        @readable.have(
          "∀ X : Cart[Real, 2], ∀ Y : Cart[Real, 2], ∀ Z : Cart[Real, 2], ∀ X' : Cart[Real, 2], collinear({vec(0), Z - Y, X' - X}) → collinear({vec(0), Y - Z, X' - X})",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [@readable.Thm("COLLINEAR_3_2Dzero", () => thm_store.get("COLLINEAR_3_2Dzero"))],
              ),
              vec2_tac,
            ],
          ),
        ),
        @readable.by_thm(th => @tactics.mp_tac(th), @readable.Prev),
        @readable.by(@readable.rewrite, [@readable.Thm("move", () => thm_store.get("move"))]),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// reachableNSymmetry
fn step_78() -> Unit raise {
  thm_store.set("reachableNSymmetry", @readable.prove(
    "∀ n : Num, ∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], reachableN((A, B, C), (A', B', C'), n) → reachableN((B, C, A), (B', C', A'), n) && reachableN((C, A, B), (C', A', B'), n) && reachableN((A, C, B), (A', C', B'), n) && reachableN((B, A, C), (B', A', C'), n) && reachableN((C, B, A), (C', B', A'), n)",
    @readable.steps(
      [
        @readable.by_thm(
          @tactics.match_mp_tac,
          @readable.Thm("num_INDUCTION", () => @nums.thm("num_INDUCTION")),
        ),
        @readable.by(
          @readable.rewrite,
          [@readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES"))],
        ),
        @readable.by(
          @readable.simplify,
          [@readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ"))],
        ),
        @readable.intro_tac("forall n, nStep, forall A B C A' B' C'"),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("LEFT_IMP_EXISTS_THM", () => @theorems.thm("LEFT_IMP_EXISTS_THM")),
            @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
          ],
        ),
        @readable.intro_tac("forall [X] [Y] [Z], XYZexists"),
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm(
              "RIGHT_AND_EXISTS_THM",
              () => @theorems.thm("RIGHT_AND_EXISTS_THM"),
            ),
            @readable.Thm("LEFT_AND_EXISTS_THM", () => @theorems.thm("LEFT_AND_EXISTS_THM")),
          ],
        ),
        @readable.exists("(Y, Z, X)"),
        @readable.exists("(Z, X, Y)"),
        @readable.exists("(X, Z, Y)"),
        @readable.exists("(Y, X, Z)"),
        @readable.exists("(Z, Y, X)"),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("nStep"),
            @readable.Label("XYZexists"),
            @readable.Thm("moveSymmetry", () => thm_store.get("moveSymmetry")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// ORIENTED_AREA_COLLINEAR_CONG
fn step_83() -> Unit raise {
  thm_store.set("ORIENTED_AREA_COLLINEAR_CONG", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : _, ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C : Cart[Real, 2], oriented_area((A, B, C)) == oriented_area((A', B', (C' : Cart[Real, 2]))) → collinear({A, B, C}) == collinear({A', B', C'})",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("COLLINEAR_3_2D", () => @vectors.thm("COLLINEAR_3_2D")),
            @readable.Thm("oriented_area", () => thm_store.get("oriented_area")),
          ],
        ),
        @readable.by(@readable.real_ring, []),
      ],
    ),
  ))
}

///|
/// Basic2move_THM
fn step_85() -> Unit raise {
  thm_store.set("Basic2move_THM", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], !collinear({A, B, C}) && !collinear({B, A, A'}) → (∃ X : Cart[Real, 2], `move`((A, B, C), (A, B, X)) && `move`((A, B, X), (A', B, X)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A', H1 H2"),
        @readable.have(
          "∀ r : Real, op_pct(r, A - B) == op_pct(-r, B - A) && op_pct(r, A - B) == op_pct(r, A - B) + op_pct(real_of_num(0), C - B)",
          "add0vector_mul",
          vec2_tac,
        ),
        @readable.have(
          "!(∃ r : Real, A' - A == op_pct(r, A - B))",
          "H2'",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("COLLINEAR_3", () => @vectors.thm("COLLINEAR_3")),
              @readable.Thm("COLLINEAR_LEMMA", () => @vectors.thm("COLLINEAR_LEMMA")),
            ],
          ),
        ),
        @readable.consider(
          "r t",
          "∃ r : Real, ∃ t : Real, A' - A == op_pct(r, A - B) + op_pct(t, C - B)",
          "rExists",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("COLLINEAR_3", () => @vectors.thm("COLLINEAR_3")),
              @readable.Thm("Noncollinear_2Span", () => thm_store.get("Noncollinear_2Span")),
            ],
          ),
        ),
        @readable.have(
          "!(t == real_of_num(0))",
          "tNonzero",
          @readable.by(
            @readable.fol,
            [@readable.Prev, @readable.Label("add0vector_mul"), @readable.Label("H2'")],
          ),
        ),
        @readable.consider(
          "s X",
          "∃ s : Real, ∃ X : Cart[Real, 2], s == r / t && X == C + op_pct(s, A - B)",
          "Xexists",
          @readable.by(@readable.fol, [@readable.Label("rExists")]),
        ),
        @readable.have(
          "A' - A == op_pct(t * s, A - B) + op_pct(t, C - B)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("rExists"),
              @readable.Label("tNonzero"),
              @readable.Thm("REAL_DIV_LMUL", () => @real.thm("REAL_DIV_LMUL")),
            ],
          ),
        ),
        @readable.have(
          "A' - A == op_pct(t, X - B) && X - C == op_pct(-s, B - A)",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [@readable.Prev, @readable.Label("Xexists")],
              ),
              vec2_tac,
            ],
          ),
        ),
        @readable.have(
          "collinear({vec(0), B - A, X - C}) && collinear({vec(0), X - B, A' - A})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("COLLINEAR_LEMMA", () => @vectors.thm("COLLINEAR_LEMMA")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Thm("move", () => thm_store.get("move"))],
        ),
      ],
    ),
  ))
}

///|
/// FourStepMoveAB
fn step_89() -> Unit raise {
  thm_store.set("FourStepMoveAB", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], !collinear({A, B, C}) → !collinear({B, A, A'}) && !collinear({A', B, B'}) → (∃ X : Cart[Real, 2], ∃ Y : Cart[Real, 2], `move`((A, B, C), (A, B, X)) && `move`((A, B, X), (A', B, X)) && `move`((A', B, X), (A', B, Y)) && `move`((A', B, Y), (A', B', Y)))",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A' B', H1, H2"),
        @readable.consider(
          "X",
          "∃ X : Cart[Real, 2], `move`((A, B, C), (A, B, X)) && `move`((A, B, X), (A', B, X))",
          "ABX",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm("Basic2move_THM", () => thm_store.get("Basic2move_THM")),
            ],
          ),
        ),
        @readable.have(
          "!collinear({A, B, X}) && !collinear({A', B, X})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm("moveInvariant", () => thm_store.get("moveInvariant")),
              @readable.Thm(
                "ORIENTED_AREA_COLLINEAR_CONG",
                () => thm_store.get("ORIENTED_AREA_COLLINEAR_CONG"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!collinear({B, A', X})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
            ],
          ),
        ),
        @readable.consider(
          "Y",
          "∃ Y : Cart[Real, 2], `move`((B, A', X), (B, A', Y)) && `move`((B, A', Y), (B', A', Y))",
          "BA'Y",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H2"),
              @readable.Thm("Basic2move_THM", () => thm_store.get("Basic2move_THM")),
            ],
          ),
        ),
        @readable.have(
          "`move`((A', B, X), (A', B, Y)) && `move`((A', B, Y), (A', B', Y))",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("BA'Y"),
              @readable.Thm("moveSymmetry", () => thm_store.get("moveSymmetry")),
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("ABX")]),
      ],
    ),
  ))
}

///|
/// FourStepMoveABBAreach
fn step_93() -> Unit raise {
  thm_store.set("FourStepMoveABBAreach", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], !collinear({A, B, C}) && move2Cond(A, B, A', B') → (∃ Y : Cart[Real, 2], reachableN((A, B, C), (A', B', Y), 4))",
    @readable.steps_then(
      [@readable.intro_tac("forall A B C A' B', H1 H2")],
      @readable.case_split(
        "Case1 | Case2    ",
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("H2"),
            @readable.Thm("move2Cond", () => thm_store.get("move2Cond")),
          ],
        ),
        @list.List(["!collinear({B, A, A'}) && !collinear({A', B, B'})", "!collinear({A, B, B'}) && !collinear({B', A, A'})"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H1"),
                    @readable.Thm("FourStepMoveAB", () => thm_store.get("FourStepMoveAB")),
                    @readable.Thm("reachableN_Four", () => thm_store.get("reachableN_Four")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "!collinear({B, A, C})",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H1"),
                      @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
                    ],
                  ),
                ),
                @readable.consider(
                  "X Y",
                  "∃ X : Cart[Real, 2], ∃ Y : Cart[Real, 2], `move`((B, A, C), (B, A, X)) && `move`((B, A, X), (B', A, X)) && `move`((B', A, X), (B', A, Y)) && `move`((B', A, Y), (B', A', Y))",
                  "BAX",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("Case2"),
                      @readable.Prev,
                      @readable.Thm("FourStepMoveAB", () => thm_store.get("FourStepMoveAB")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("moveSymmetry", () => thm_store.get("moveSymmetry")),
                    @readable.Thm("reachableN_Four", () => thm_store.get("reachableN_Four")),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// NotMove2ImpliesCollinear
fn step_96() -> Unit raise {
  thm_store.set("NotMove2ImpliesCollinear#v1", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], !collinear({A, B, C}) && !collinear({A', B', C'}) && !(A == A') && !(B == B') && !move2Cond(A, B, A', B') → collinear({A, B, A', B'})",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C A' B' C', H1 H1' H2 H2' H3"),
        @readable.have(
          "!(A == B) && !(A' == B')",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H1'"),
              @readable.Thm(
                "Noncollinear_3ImpliesDistinct",
                () => thm_store.get("Noncollinear_3ImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "SUBSET({A, B, A', B'}, {A, A', B, B'}) && SUBSET({A, B, A', B'}, {B, B', A', A}) && SUBSET({A, B, A', B'}, {A', B', B, A})",
          "set4symmetry",
          @readable.by(@sets.set_tac, []),
        ),
      ],
      @readable.case_split(
        "Case1 | Case2 | Case3 | Case4    ",
        @readable.by(
          @readable.fol,
          [@readable.Label("H3"), @readable.Thm("move2Cond", () => thm_store.get("move2Cond"))],
        ),
        @list.List(["collinear({B, A, A'}) && collinear({A, B, B'})", "collinear({B, A, A'}) && collinear({B', A, A'})", "collinear({A', B, B'}) && collinear({A, B, B'})", "collinear({A', B, B'}) && collinear({B', A, A'})"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("Distinct"),
                    @readable.Label("H2"),
                    @readable.Label("H2'"),
                    @readable.Label("set4symmetry"),
                    @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
                    @readable.Thm("COLLINEAR_4_3", () => @vectors.thm("COLLINEAR_4_3")),
                    @readable.Thm("COLLINEAR_SUBSET", () => @vectors.thm("COLLINEAR_SUBSET")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("Distinct"),
                    @readable.Label("H2"),
                    @readable.Label("H2'"),
                    @readable.Label("set4symmetry"),
                    @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
                    @readable.Thm("COLLINEAR_4_3", () => @vectors.thm("COLLINEAR_4_3")),
                    @readable.Thm("COLLINEAR_SUBSET", () => @vectors.thm("COLLINEAR_SUBSET")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("Distinct"),
                    @readable.Label("H2"),
                    @readable.Label("H2'"),
                    @readable.Label("set4symmetry"),
                    @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
                    @readable.Thm("COLLINEAR_4_3", () => @vectors.thm("COLLINEAR_4_3")),
                    @readable.Thm("COLLINEAR_SUBSET", () => @vectors.thm("COLLINEAR_SUBSET")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("Distinct"),
                    @readable.Label("H2"),
                    @readable.Label("H2'"),
                    @readable.Label("set4symmetry"),
                    @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
                    @readable.Thm("COLLINEAR_4_3", () => @vectors.thm("COLLINEAR_4_3")),
                    @readable.Thm("COLLINEAR_SUBSET", () => @vectors.thm("COLLINEAR_SUBSET")),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// NotMove2ImpliesCollinear
fn step_100() -> Unit raise {
  thm_store.set("NotMove2ImpliesCollinear", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], !collinear({A, B, C}) && !collinear({A', B', C'}) && !(A == A') && !(B == B') && !move2Cond(A, B, A', B') → collinear({A, B, A', B'})",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A' B' C', H1 H1' H2 H2' H3"),
        @readable.have(
          "!(A == B) && !(A' == B')",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H1'"),
              @readable.Thm(
                "Noncollinear_3ImpliesDistinct",
                () => thm_store.get("Noncollinear_3ImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.have(
          "SUBSET({A, B, A', B'}, {A, A', B, B'}) && SUBSET({A, B, A', B'}, {B, B', A', A}) && SUBSET({A, B, A', B'}, {A', B', B, A})",
          "set4symmetry",
          @readable.by(@sets.set_tac, []),
        ),
        @readable.have(
          "collinear({B, A, A'}) && collinear({A, B, B'}) || collinear({B, A, A'}) && collinear({B', A, A'}) || collinear({A', B, B'}) && collinear({A, B, B'}) || collinear({A', B, B'}) && collinear({B', A, A'})",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Label("H3"), @readable.Thm("move2Cond", () => thm_store.get("move2Cond"))],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Prev,
            @readable.Label("Distinct"),
            @readable.Label("H2"),
            @readable.Label("H2'"),
            @readable.Label("set4symmetry"),
            @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
            @readable.Thm("COLLINEAR_4_3", () => @vectors.thm("COLLINEAR_4_3")),
            @readable.Thm("COLLINEAR_SUBSET", () => @vectors.thm("COLLINEAR_SUBSET")),
          ],
        ),
      ],
    ),
  ))
}

///|
/// DistinctImplies2moveable
fn step_101() -> Unit raise {
  thm_store.set("DistinctImplies2moveable", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], !collinear({A, B, C}) && !collinear({A', B', C'}) && !(A == A') && !(B == B') && !(C == C') → move2Cond(A, B, A', B') || move2Cond(B, C, B', C')",
    @readable.steps(
      [
        @readable.intro_tac("forall A B C A' B' C', H1 H1' H2a H2b H2c"),
        @readable.have(
          "SUBSET({A, B, B'}, {A, B, A', B'}) && SUBSET({B, B', C}, {B, C, B', C'})",
          "3subset4",
          @readable.by(@sets.set_tac, []),
        ),
        @readable.assuming(
          "!move2Cond(A, B, A', B') && !move2Cond(B, C, B', C')",
          "Con",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "collinear({A, B, A', B'}) && collinear({B, C, B', C'})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Label("H1'"),
              @readable.Label("H2a"),
              @readable.Label("H2b"),
              @readable.Label("H2c"),
              @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
              @readable.Thm(
                "NotMove2ImpliesCollinear",
                () => thm_store.get("NotMove2ImpliesCollinear"),
              ),
            ],
          ),
        ),
        @readable.have(
          "collinear({A, B, C})",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("3subset4"),
              @readable.Label("H2a"),
              @readable.Label("H2b"),
              @readable.Label("H2c"),
              @readable.Thm("COLLINEAR_SUBSET", () => @vectors.thm("COLLINEAR_SUBSET")),
              @readable.Thm("COLLINEAR_3_TRANS", () => @vectors.thm("COLLINEAR_3_TRANS")),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [@readable.Prev, @readable.Label("H1"), @readable.Label("H1'")],
        ),
      ],
    ),
  ))
}

///|
/// SameCdiffAB
fn step_104() -> Unit raise {
  thm_store.set("SameCdiffAB", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], !collinear({A, B, C}) && !collinear({A', B', C'}) → C == C' && !(A == A') && !(B == B') → (∃ Y : Cart[Real, 2], reachableN((A, B, C), (Y, B', C'), 2) || reachableN((A, B, C), (A', B', Y), 4))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C A' B' C', H1, H2"),
        @readable.have(
          "SUBSET({B, B', A}, {A, B, A', B'}) && SUBSET({A, B, C}, {B, B', A, C})",
          "easy_set",
          @readable.by(@sets.set_tac, []),
        ),
      ],
      @readable.case_split(
        "Ncol | move | col_Nmove    ",
        @readable.by(@readable.fol, []),
        @list.List(["!collinear({C, B, B'})", "move2Cond(A, B, A', B')", "collinear({C, B, B'}) && !move2Cond(A, B, A', B')"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.consider(
                  "X",
                  "∃ X : Cart[Real, 2], `move`((B, C, A), (B, C, X)) && `move`((B, C, X), (B', C', X))",
                  "BCX",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("easy_set"),
                      @readable.Label("H1"),
                      @readable.Label("H2"),
                      @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
                      @readable.Thm("Basic2move_THM", () => thm_store.get("Basic2move_THM")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("BCX"),
                    @readable.Thm("reachableN_Two", () => thm_store.get("reachableN_Two")),
                    @readable.Thm("reachableNSymmetry", () => thm_store.get("reachableNSymmetry")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H1"),
                    @readable.Thm(
                      "FourStepMoveABBAreach",
                      () => thm_store.get("FourStepMoveABBAreach"),
                    ),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "collinear({B, B', A}) && collinear({B, B', C})",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("H1"),
                      @readable.Label("H2"),
                      @readable.Label("easy_set"),
                      @readable.Thm(
                        "NotMove2ImpliesCollinear",
                        () => thm_store.get("NotMove2ImpliesCollinear"),
                      ),
                      @readable.Thm(
                        "COLLINEAR_SUBSET",
                        () => @vectors.thm("COLLINEAR_SUBSET"),
                      ),
                      @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H2"),
                    @readable.Label("easy_set"),
                    @readable.Label("H1"),
                    @readable.Thm("COLLINEAR_4_3", () => @vectors.thm("COLLINEAR_4_3")),
                    @readable.Thm("COLLINEAR_SUBSET", () => @vectors.thm("COLLINEAR_SUBSET")),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// FourMovesToCorrectTwo
fn step_107() -> Unit raise {
  thm_store.set("FourMovesToCorrectTwo", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], !collinear({A, B, C}) && !collinear({A', B', C'}) → (∃ n : Num, n < 5 && (∃ Y : Cart[Real, 2], reachableN((A, B, C), (A', B', Y), n) || reachableN((A, B, C), (A', Y, C'), n) || reachableN((A, B, C), (Y, B', C'), n)))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C A' B' C', H1"),
        @readable.have(
          "!collinear({B, C, A}) && !collinear({B', C', A'}) && !collinear({C, A, B}) && !collinear({C', A', B'})",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
            ],
          ),
        ),
        @readable.have(
          "0 < 5 && 2 < 5 && 3 < 5 && 4 < 5",
          "easy_arith",
          @int.arith_tac,
        ),
      ],
      @readable.case_split(
        "case01 | case2 | case3    ",
        @readable.by(@readable.fol, []),
        @list.List(["(A == A' && B == B' && C == C' || A == A' && B == B' && !(C == C') || A == A' && !(B == B') && C == C' || !(A == A') && B == B' && C == C')", "(A == A' && !(B == B') && !(C == C') || !(A == A') && B == B' && !(C == C') || !(A == A') && !(B == B') && C == C')", "!(A == A') && !(B == B') && !(C == C')"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("easy_arith"),
                    @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H1"),
                    @readable.Label("H1'"),
                    @readable.Label("easy_arith"),
                    @readable.Thm("SameCdiffAB", () => thm_store.get("SameCdiffAB")),
                    @readable.Thm("reachableNSymmetry", () => thm_store.get("reachableNSymmetry")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.exists("4"),
                @readable.by(
                  @readable.simplify,
                  [
                    @readable.Label("easy_arith"),
                    @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
                  ],
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H1"),
                    @readable.Label("H1'"),
                    @readable.Thm(
                      "DistinctImplies2moveable",
                      () => thm_store.get("DistinctImplies2moveable"),
                    ),
                    @readable.Thm(
                      "FourStepMoveABBAreach",
                      () => thm_store.get("FourStepMoveABBAreach"),
                    ),
                    @readable.Thm("reachableNSymmetry", () => thm_store.get("reachableNSymmetry")),
                    @readable.Thm("reachableN_Four", () => thm_store.get("reachableN_Four")),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// CorrectFinalPoint
fn step_111() -> Unit raise {
  thm_store.set("CorrectFinalPoint", @readable.prove(
    "oriented_area(((A : Cart[Real, 2]), (B : Cart[Real, 2]), (C : Cart[Real, 2]))) == oriented_area((A, B, (C' : Cart[Real, 2]))) → `move`((A, B, C), (A, B, C'))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("move", () => thm_store.get("move")),
            @readable.Thm("oriented_area", () => thm_store.get("oriented_area")),
            @readable.Thm("COLLINEAR_3_2Dzero", () => thm_store.get("COLLINEAR_3_2Dzero")),
          ],
        ),
        vec2_tac,
      ],
    ),
  ))
}

///|
/// FiveMovesOrLess
fn step_112() -> Unit raise {
  thm_store.set("FiveMovesOrLess", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], !collinear({A, B, C}) && oriented_area((A, B, C)) == oriented_area((A', B', C')) → (∃ n : Num, n <= 5 && reachableN((A, B, C), (A', B', C'), n))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C A' B' C', H1 H2"),
        @readable.have(
          "!collinear({A', B', C'})",
          "H1'",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H2"),
              @readable.Thm(
                "ORIENTED_AREA_COLLINEAR_CONG",
                () => thm_store.get("ORIENTED_AREA_COLLINEAR_CONG"),
              ),
            ],
          ),
        ),
        @readable.have(
          "!(A == B) && !(A == C) && !(B == C) && !(A' == B') && !(A' == C') && !(B' == C')",
          "Distinct",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("H1"),
              @readable.Thm(
                "Noncollinear_3ImpliesDistinct",
                () => thm_store.get("Noncollinear_3ImpliesDistinct"),
              ),
            ],
          ),
        ),
        @readable.consider(
          "n Y",
          "∃ n : Num, ∃ Y : Cart[Real, 2], n < 5 && (reachableN((A, B, C), (A', B', Y), n) || reachableN((A, B, C), (A', Y, C'), n) || reachableN((A, B, C), (Y, B', C'), n))",
          "2Correct",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("H1"),
              @readable.Label("H1'"),
              @readable.Thm("FourMovesToCorrectTwo", () => thm_store.get("FourMovesToCorrectTwo")),
            ],
          ),
        ),
      ],
      @readable.case_split(
        "A'B'Y | A'YC' | YB'C'    ",
        @readable.by(@readable.fol, [@readable.Label("2Correct")]),
        @list.List(["reachableN((A, B, C), (A', B', Y), n)", "reachableN((A, B, C), (A', Y, C'), n)", "reachableN((A, B, C), (Y, B', C'), n)"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.have(
                  "oriented_area((A', B', Y)) == oriented_area((A', B', C'))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("H2"),
                      @readable.Thm("ReachLemma", () => thm_store.get("ReachLemma")),
                      @readable.Thm("reachableInvariant", () => thm_store.get("reachableInvariant")),
                    ],
                  ),
                ),
                @readable.have(
                  "`move`((A', B', Y), (A', B', C'))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("Distinct"),
                      @readable.Thm("CorrectFinalPoint", () => thm_store.get("CorrectFinalPoint")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("A'B'Y"),
                    @readable.Prev,
                    @readable.Label("2Correct"),
                    @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
                    @readable.Thm("LE_SUC_LT", () => @arith.thm("LE_SUC_LT")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "oriented_area((A', C', Y)) == oriented_area((A', C', B'))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H2"),
                      @readable.Prev,
                      @readable.Thm("ReachLemma", () => thm_store.get("ReachLemma")),
                      @readable.Thm("reachableInvariant", () => thm_store.get("reachableInvariant")),
                      @readable.Thm(
                        "oriented_areaSymmetry",
                        () => thm_store.get("oriented_areaSymmetry"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "`move`((A', Y, C'), (A', B', C'))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("Distinct"),
                      @readable.Thm("CorrectFinalPoint", () => thm_store.get("CorrectFinalPoint")),
                      @readable.Thm("moveSymmetry", () => thm_store.get("moveSymmetry")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("A'YC'"),
                    @readable.Prev,
                    @readable.Label("2Correct"),
                    @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
                    @readable.Thm("LE_SUC_LT", () => @arith.thm("LE_SUC_LT")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "oriented_area((B', C', Y)) == oriented_area((B', C', A'))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("H2"),
                      @readable.Prev,
                      @readable.Thm("ReachLemma", () => thm_store.get("ReachLemma")),
                      @readable.Thm("reachableInvariant", () => thm_store.get("reachableInvariant")),
                      @readable.Thm(
                        "oriented_areaSymmetry",
                        () => thm_store.get("oriented_areaSymmetry"),
                      ),
                    ],
                  ),
                ),
                @readable.have(
                  "`move`((Y, B', C'), (A', B', C'))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("Distinct"),
                      @readable.Thm("CorrectFinalPoint", () => thm_store.get("CorrectFinalPoint")),
                      @readable.Thm("moveSymmetry", () => thm_store.get("moveSymmetry")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("YB'C'"),
                    @readable.Prev,
                    @readable.Label("2Correct"),
                    @readable.Thm("reachableN_CLAUSES", () => thm_store.get("reachableN_CLAUSES")),
                    @readable.Thm("LE_SUC_LT", () => @arith.thm("LE_SUC_LT")),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
/// NOTENOUGH_4
fn step_118() -> Unit raise {
  thm_store.set("NOTENOUGH_4", @readable.prove(
    "∃ p0 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ p4 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), oriented_area(p0) == oriented_area(p4) && !reachableN(p0, p4, 4)",
    @readable.steps(
      [
        @readable.consider(
          "p0 p4",
          "∃ p0 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ p4 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), p0 == (vector([real_of_num(0), real_of_num(0)]), vector([real_of_num(0), real_of_num(1)]), vector([real_of_num(1), real_of_num(0)])) && p4 == (vector([real_of_num(1), real_of_num(1)]), vector([real_of_num(1), real_of_num(2)]), vector([real_of_num(2), real_of_num(1)]))",
          "p04Def",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "oriented_area(p0) == oriented_area(p4)",
          "equal_areas",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [@readable.Prev, @readable.Thm("oriented_area", () => thm_store.get("oriented_area"))],
              ),
              vec2_tac,
            ],
          ),
        ),
        @readable.have(
          "!reachableN(p0, p4, 4)",
          "",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Label("p04Def"),
                  @readable.Thm("reachableN_Four", () => thm_store.get("reachableN_Four")),
                  @readable.Thm("NOT_EXISTS_THM", () => @class.thm("NOT_EXISTS_THM")),
                  @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
                  @readable.Thm("move", () => thm_store.get("move")),
                  @readable.Thm("COLLINEAR_3_2Dzero", () => thm_store.get("COLLINEAR_3_2Dzero")),
                  @readable.Thm("FORALL_VECTOR_2", () => @vectors.thm("FORALL_VECTOR_2")),
                ],
              ),
              vec2_tac,
            ],
          ),
        ),
        @readable.by(@readable.fol, [@readable.Prev, @readable.Label("equal_areas")]),
      ],
    ),
  ))
}

///|
/// FiveMovesOrLess_STRONG
fn step_121() -> Unit raise {
  thm_store.set("FiveMovesOrLess_STRONG", @readable.prove(
    "∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ A' : Cart[Real, 2], ∀ B' : Cart[Real, 2], ∀ C' : Cart[Real, 2], oriented_area((A, B, C)) == oriented_area((A', B', C')) → (∃ n : Num, n <= 5 && reachableN((A, B, C), (A', B', C'), n))",
    @readable.steps_then(
      [
        @readable.intro_tac("forall A B C A' B' C', H1"),
        @readable.have(
          "(∀ X : Cart[Real, 2], ∀ Y : Cart[Real, 2], collinear({X, Y, Y})) && (∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ A' : Cart[Real, 2], `move`((A, B, B), (A', B, B))) && (∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], ∀ B' : Cart[Real, 2], collinear({A, B, C}) && collinear({A, B', C}) → `move`((A, B, C), (A, B', C)))",
          "EZcollinear",
          @readable.steps(
            [
              @readable.by(
                @readable.rewrite,
                [
                  @readable.Thm("move", () => thm_store.get("move")),
                  @readable.Thm("COLLINEAR_3_2D", () => @vectors.thm("COLLINEAR_3_2D")),
                ],
              ),
              vec2_tac,
            ],
          ),
        ),
      ],
      @readable.case_split(
        "ABCncol | ABCcol    ",
        @readable.by(@readable.fol, []),
        @list.List(["!collinear({A, B, C})", "collinear({A, B, C})"]),
        @list.List(
          [
            @readable.steps(
              [
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("H1"),
                    @readable.Thm("FiveMovesOrLess", () => thm_store.get("FiveMovesOrLess")),
                  ],
                ),
              ],
            ),
            @readable.steps(
              [
                @readable.have(
                  "collinear({A', B', C'})",
                  "A'B'C'col",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Prev,
                      @readable.Label("H1"),
                      @readable.Thm(
                        "ORIENTED_AREA_COLLINEAR_CONG",
                        () => thm_store.get("ORIENTED_AREA_COLLINEAR_CONG"),
                      ),
                    ],
                  ),
                ),
                @readable.consider(
                  "P1 P2 P3 P4",
                  "∃ P1 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P2 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P3 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), ∃ P4 : (Cart[Real, 2], Cart[Real, 2], Cart[Real, 2]), P1 == (A, C, C) && P2 == (B', C, C) && P3 == (B', B', C) && P4 == (B', B', C')",
                  "P1234exist",
                  @readable.by(@readable.fol, []),
                ),
                @readable.have(
                  "`move`((A, B, C), P1) && `move`(P1, P2) && `move`(P2, P3) && `move`(P3, P4) && `move`(P4, (A', B', C'))",
                  "",
                  @readable.by(
                    @readable.fol,
                    [
                      @readable.Label("ABCcol"),
                      @readable.Label("A'B'C'col"),
                      @readable.Label("EZcollinear"),
                      @readable.Label("P1234exist"),
                      @readable.Thm("collinearSymmetry", () => thm_store.get("collinearSymmetry")),
                      @readable.Thm("moveSymmetry", () => thm_store.get("moveSymmetry")),
                    ],
                  ),
                ),
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Thm("reachableN_Five", () => thm_store.get("reachableN_Five")),
                    @readable.Thm("LE_REFL", () => @arith.thm("LE_REFL")),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_12()
  step_14()
  step_18()
  step_21()
  step_42()
  step_46()
  step_49()
  step_57()
  step_64()
  step_66()
  step_69()
  step_72()
  step_74()
  step_76()
  step_78()
  step_83()
  step_85()
  step_89()
  step_93()
  step_96()
  step_100()
  step_101()
  step_104()
  step_107()
  step_111()
  step_112()
  step_118()
  step_121()
}

// Translated from upstream RichterHilbertAxiomGeometry/UniversalPropCartProd.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("RichterHilbertAxiomGeometry/UniversalPropCartProd")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// RichterHilbertAxiomGeometry/UniversalPropCartProd.ml:11
fn step_1() -> Unit raise {
  @readable.parseasinfix("∉", (11L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/UniversalPropCartProd.ml:12
fn step_2() -> Unit raise {
  @readable.parseasinfix("∏", (20L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/UniversalPropCartProd.ml:13
fn step_3() -> Unit raise {
  @readable.parseasinfix("∘", (20L, "right"))
}

///|
/// RichterHilbertAxiomGeometry/UniversalPropCartProd.ml:14
fn step_4() -> Unit raise {
  @readable.parseasinfix("→", (13L, "right"))
}

///|
/// NOTIN
fn step_5() -> Unit raise {
  thm_store.set("NOTIN", @readable.newdefinition("∀ a : _, ∀ l : (_) -> Bool, (NOTIN : (_, (_) -> Bool) -> Bool)(a, l) == !IN(a, l)"))
}

///|
/// CartesianProduct
fn step_6() -> Unit raise {
  thm_store.set("CartesianProduct", @readable.newdefinition("∀ X : (_) -> Bool, ∀ Y : (_) -> Bool, (prod : ((_) -> Bool, (_) -> Bool, (_, _)) -> Bool)(X, Y) == {((x : _), (y : _)) | IN(x, X) && IN(y, Y)}"))
}

///|
/// FUNCTION
fn step_7() -> Unit raise {
  thm_store.set("FUNCTION", @readable.newdefinition("(FUNCTION : (((_) -> Bool, (_) -> _, (_) -> Bool)) -> Bool)((alpha : ((_) -> Bool, (_) -> _, (_) -> Bool))) == (∃ f : (_) -> _, ∃ s : (_) -> Bool, ∃ t : (_) -> Bool, alpha == (t, f, s) && (∀ x : _, IN(x, s) → IN(f(x), t)) && (∀ x : _, NOTIN(x, s) → f(x) == select((y : _) => true)))"))
}

///|
/// SOURCE
fn step_8() -> Unit raise {
  thm_store.set("SOURCE", @readable.newdefinition("(SOURCE : ((_, _, _)) -> _)((alpha : (_, _, _))) == SND(SND(alpha))"))
}

///|
/// FUN
fn step_9() -> Unit raise {
  thm_store.set("FUN", @readable.newdefinition("(FUN : ((_, _, _)) -> _)((alpha : (_, _, _))) == FST(SND(alpha))"))
}

///|
/// TARGET
fn step_10() -> Unit raise {
  thm_store.set("TARGET", @readable.newdefinition("(TARGET : ((_, _)) -> _)((alpha : (_, _))) == FST(alpha)"))
}

///|
/// FunctionSpace
fn step_11() -> Unit raise {
  thm_store.set("FunctionSpace", @readable.newdefinition("∀ s : (_) -> Bool, ∀ t : (_) -> Bool, (op_minus_minus_minus_gt : ((_) -> Bool, (_) -> Bool, ((_) -> Bool, (_) -> _, (_) -> Bool)) -> Bool)(s, t) == {(alpha : ((_) -> Bool, (_) -> _, (_) -> Bool)) | FUNCTION(alpha) && s == SOURCE(alpha) && t == TARGET(alpha)}"))
}

///|
/// makeFunction
fn step_12() -> Unit raise {
  thm_store.set("makeFunction", @readable.newdefinition("∀ t : _, ∀ f : (_) -> _, ∀ s : (_) -> Bool, (makeFunction : (_, (_) -> _, (_) -> Bool) -> (_, (_) -> _, (_) -> Bool))(t, f, s) == (t, (x : _) => if IN(x, s) { f(x) } else { select((y : _) => true) }, s)"))
}

///|
/// Projection1Function
fn step_13() -> Unit raise {
  thm_store.set("Projection1Function", @readable.newdefinition("(Pi1 : ((_) -> Bool, (_) -> Bool) -> ((_) -> Bool, ((_, _)) -> _, ((_, _)) -> Bool))((X : (_) -> Bool), (Y : (_) -> Bool)) == makeFunction(X, FST, prod(X, Y))"))
}

///|
/// Projection2Function
fn step_14() -> Unit raise {
  thm_store.set("Projection2Function", @readable.newdefinition("(Pi2 : ((_) -> Bool, (_) -> Bool) -> ((_) -> Bool, ((_, _)) -> _, ((_, _)) -> Bool))((X : (_) -> Bool), (Y : (_) -> Bool)) == makeFunction(Y, SND, prod(X, Y))"))
}

///|
/// FunctionComposition
fn step_15() -> Unit raise {
  thm_store.set("FunctionComposition", @readable.newdefinition("∀ alpha : (_, (_) -> _, _), ∀ beta : (_, (_) -> _, (_) -> Bool), (_o_ : ((_, (_) -> _, _), (_, (_) -> _, (_) -> Bool)) -> (_, (_) -> _, (_) -> Bool))(alpha, beta) == makeFunction(TARGET(alpha), o(FUN(alpha), FUN(beta)), SOURCE(beta))"))
}

///|
/// IN_CartesianProduct
fn step_16() -> Unit raise {
  thm_store.set("IN_CartesianProduct#v1", @readable.prove(
    "∀ X : (_) -> Bool, ∀ Y : (_) -> Bool, ∀ x : _, ∀ y : _, IN((x, y), prod(X, Y)) == (IN(x, X) && IN(y, Y))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
            @readable.Thm("CartesianProduct", () => thm_store.get("CartesianProduct")),
          ],
        ),
        @readable.by(@readable.fol, [@readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ"))]),
      ],
    ),
  ))
}

///|
/// IN_CartesianProduct
fn step_22() -> Unit raise {
  thm_store.set("IN_CartesianProduct", @readable.prove(
    "∀ X : (_) -> Bool, ∀ Y : (_) -> Bool, ∀ x : _, ∀ y : _, IN((x, y), prod(X, Y)) == (IN(x, X) && IN(y, Y))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
            @readable.Thm("CartesianProduct", () => thm_store.get("CartesianProduct")),
          ],
        ),
        @readable.by(@readable.fol, [@readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ"))]),
      ],
    ),
  ))
}

///|
/// CartesianFstSnd
fn step_23() -> Unit raise {
  thm_store.set("CartesianFstSnd", @readable.prove(
    "∀ pair : (_, _), IN(pair, prod((X : (_) -> Bool), (Y : (_) -> Bool))) → IN(FST(pair), X) && IN(SND(pair), Y)",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
        @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
        @readable.Thm("IN_CartesianProduct", () => thm_store.get("IN_CartesianProduct")),
      ],
    ),
  ))
}

///|
/// FUNCTION_EQ
fn step_26() -> Unit raise {
  thm_store.set("FUNCTION_EQ", @readable.prove(
    "∀ alpha : ((_) -> Bool, (_) -> _, (_) -> Bool), ∀ beta : ((_) -> Bool, (_) -> _, (_) -> Bool), FUNCTION(alpha) && FUNCTION(beta) && SOURCE(alpha) == SOURCE(beta) && FUN(alpha) == FUN(beta) && TARGET(alpha) == TARGET(beta) → alpha == beta",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
        @readable.Thm("FUNCTION", () => thm_store.get("FUNCTION")),
        @readable.Thm("SOURCE", () => thm_store.get("SOURCE")),
        @readable.Thm("TARGET", () => thm_store.get("TARGET")),
        @readable.Thm("FUN", () => thm_store.get("FUN")),
        @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
      ],
    ),
  ))
}

///|
/// IN_FunctionSpace
fn step_32() -> Unit raise {
  thm_store.set("IN_FunctionSpace", @readable.prove(
    "∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ alpha : ((_) -> Bool, (_) -> _, (_) -> Bool), IN(alpha, op_minus_minus_minus_gt(s, t)) == (FUNCTION(alpha) && s == SOURCE(alpha) && t == TARGET(alpha))",
    @readable.by(
      @readable.rewrite,
      [
        @readable.Thm("IN_ELIM_THM", () => @sets.thm("IN_ELIM_THM")),
        @readable.Thm("FunctionSpace", () => thm_store.get("FunctionSpace")),
      ],
    ),
  ))
}

///|
/// makeFunction_EQ
fn step_34() -> Unit raise {
  thm_store.set("makeFunction_EQ", @readable.prove(
    "∀ f : (_) -> _, ∀ g : (_) -> _, ∀ s : (_) -> Bool, ∀ t : _, (∀ x : _, IN(x, s) → f(x) == g(x)) → makeFunction(t, f, s) == makeFunction(t, g, s)",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("makeFunction", () => thm_store.get("makeFunction")),
        @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
        @readable.Thm("FUN_EQ_THM", () => @class.thm("FUN_EQ_THM")),
      ],
    ),
  ))
}

///|
/// makeFunctionyieldsFUN
fn step_38() -> Unit raise {
  thm_store.set("makeFunctionyieldsFUN", @readable.prove(
    "∀ alpha : (_, (_) -> _, (_) -> Bool), ∀ g : (_) -> _, ∀ t : _, ∀ f : (_) -> _, ∀ s : (_) -> Bool, alpha == makeFunction(t, f, s) && g == FUN(alpha) → (∀ x : _, IN(x, s) → f(x) == g(x))",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("makeFunction", () => thm_store.get("makeFunction")),
        @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
        @readable.Thm("FUN", () => thm_store.get("FUN")),
        @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
      ],
    ),
  ))
}

///|
/// makeFunctionEq
fn step_39() -> Unit raise {
  thm_store.set("makeFunctionEq", @readable.prove(
    "∀ alpha : (_, (_) -> _, (_) -> Bool), ∀ beta : (_, (_) -> _, (_) -> Bool), ∀ f : (_) -> _, ∀ g : (_) -> _, ∀ s : (_) -> Bool, ∀ t : _, alpha == makeFunction(t, f, s) && beta == makeFunction(t, g, s) && (∀ x : _, IN(x, s) → f(x) == g(x)) → alpha == beta",
    @readable.by(
      @readable.simplify,
      [
        @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
        @readable.Thm("makeFunction", () => thm_store.get("makeFunction")),
        @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
      ],
    ),
  ))
}

///|
/// FunctionSpaceOnSource
fn step_40() -> Unit raise {
  thm_store.set("FunctionSpaceOnSource", @readable.prove(
    "∀ alpha : ((_) -> Bool, (_) -> _, (_) -> Bool), ∀ f : (_) -> _, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, IN(alpha, op_minus_minus_minus_gt(s, t)) && f == FUN(alpha) → (∀ x : _, IN(x, s) → IN(f(x), t))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
            @readable.Thm("IN_FunctionSpace", () => thm_store.get("IN_FunctionSpace")),
            @readable.Thm("FUNCTION", () => thm_store.get("FUNCTION")),
            @readable.Thm("SOURCE", () => thm_store.get("SOURCE")),
            @readable.Thm("TARGET", () => thm_store.get("TARGET")),
            @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
            @readable.Thm("FUN", () => thm_store.get("FUN")),
          ],
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// FunctionSpaceOnOffSource
fn step_42() -> Unit raise {
  thm_store.set("FunctionSpaceOnOffSource", @readable.prove(
    "∀ alpha : ((_) -> Bool, (_) -> _, (_) -> Bool), ∀ f : (_) -> _, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, IN(alpha, op_minus_minus_minus_gt(s, t)) && f == FUN(alpha) → (∀ x : _, IN(x, s) → IN(f(x), t)) && (∀ x : _, NOTIN(x, s) → f(x) == select((y : _) => true))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
            @readable.Thm("IN_FunctionSpace", () => thm_store.get("IN_FunctionSpace")),
            @readable.Thm("FUNCTION", () => thm_store.get("FUNCTION")),
            @readable.Thm("SOURCE", () => thm_store.get("SOURCE")),
            @readable.Thm("TARGET", () => thm_store.get("TARGET")),
            @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
            @readable.Thm("FUN", () => thm_store.get("FUN")),
          ],
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// ImpliesTruncatedFunctionSpace
fn step_43() -> Unit raise {
  thm_store.set("ImpliesTruncatedFunctionSpace", @readable.prove(
    "∀ alpha : ((_) -> Bool, (_) -> _, (_) -> Bool), ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ f : (_) -> _, alpha == makeFunction(t, f, s) && (∀ x : _, IN(x, s) → IN(f(x), t)) → IN(alpha, op_minus_minus_minus_gt(s, t))",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
            @readable.Thm("IN_FunctionSpace", () => thm_store.get("IN_FunctionSpace")),
            @readable.Thm("makeFunction", () => thm_store.get("makeFunction")),
            @readable.Thm("FUNCTION", () => thm_store.get("FUNCTION")),
            @readable.Thm("SOURCE", () => thm_store.get("SOURCE")),
            @readable.Thm("TARGET", () => thm_store.get("TARGET")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
          ],
        ),
        @readable.by(@readable.fol, []),
      ],
    ),
  ))
}

///|
/// FunFunctionSpaceImplyFunction
fn step_44() -> Unit raise {
  thm_store.set("FunFunctionSpaceImplyFunction", @readable.prove(
    "∀ alpha : ((_) -> Bool, (_) -> _, (_) -> Bool), ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ f : (_) -> _, IN(alpha, op_minus_minus_minus_gt(s, t)) && f == FUN(alpha) → alpha == makeFunction(t, f, s)",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
            @readable.Thm("IN_FunctionSpace", () => thm_store.get("IN_FunctionSpace")),
            @readable.Thm("makeFunction", () => thm_store.get("makeFunction")),
            @readable.Thm("FUNCTION", () => thm_store.get("FUNCTION")),
            @readable.Thm("SOURCE", () => thm_store.get("SOURCE")),
            @readable.Thm("TARGET", () => thm_store.get("TARGET")),
            @readable.Thm("FUN", () => thm_store.get("FUN")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
          ],
        ),
        @readable.by(
          @readable.fol,
          [@readable.Thm("FUN_EQ_THM", () => @class.thm("FUN_EQ_THM"))],
        ),
      ],
    ),
  ))
}

///|
/// UseFunctionComposition
fn step_45() -> Unit raise {
  thm_store.set("UseFunctionComposition", @readable.prove(
    "∀ alpha : (_, (_) -> _, (_) -> Bool), ∀ beta : ((_) -> Bool, (_) -> _, (_) -> Bool), ∀ u : _, ∀ f : (_) -> _, ∀ t : (_) -> Bool, ∀ g : (_) -> _, ∀ s : (_) -> Bool, alpha == makeFunction(u, f, t) && beta == makeFunction(t, g, s) && IN(beta, op_minus_minus_minus_gt(s, t)) → _o_(alpha, beta) == makeFunction(u, o(f, g), s)",
    @readable.steps(
      [
        @readable.by(
          @readable.rewrite,
          [
            @readable.Thm("FORALL_PAIR_THM", () => @pair.thm("FORALL_PAIR_THM")),
            @readable.Thm("makeFunction", () => thm_store.get("makeFunction")),
            @readable.Thm("FunctionComposition", () => thm_store.get("FunctionComposition")),
            @readable.Thm("SOURCE", () => thm_store.get("SOURCE")),
            @readable.Thm("TARGET", () => thm_store.get("TARGET")),
            @readable.Thm("FUN", () => thm_store.get("FUN")),
            @readable.Thm("BETA_THM", () => @theorems.thm("BETA_THM")),
            @readable.Thm("o_THM", () => @trivia.thm("o_THM")),
            @readable.Thm("IN_FunctionSpace", () => thm_store.get("IN_FunctionSpace")),
            @readable.Thm("FUNCTION", () => thm_store.get("FUNCTION")),
            @readable.Thm("SOURCE", () => thm_store.get("SOURCE")),
            @readable.Thm("TARGET", () => thm_store.get("TARGET")),
            @readable.Thm("NOTIN", () => thm_store.get("NOTIN")),
            @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
          ],
        ),
        @readable.intro_tac(
          "forall [u'] [f'] [t'] [t1] [g1] [s1] [u] [f] [t] [g] [s],\n    Halpha Hbeta Hbeta_st Hs Ht",
        ),
        @readable.have(
          "∀ x : _, IN(x, s) → IN(g(x), t)",
          "g_st",
          @readable.by(
            @readable.fol,
            [@readable.Label("Hbeta_st"), @readable.Label("Hbeta")],
          ),
        ),
        @readable.by(
          @readable.simplify,
          [
            @readable.Label("Halpha"),
            @readable.Rule(@equal.gsym, @readable.Label("Hs")),
            @readable.Label("Hbeta"),
            @readable.Label("g_st"),
          ],
        ),
      ],
    ),
  ))
}

///|
/// PairProjectionFunctions
fn step_50() -> Unit raise {
  thm_store.set("PairProjectionFunctions", @readable.prove(
    "∀ X : (_) -> Bool, ∀ Y : (_) -> Bool, IN(Pi1(X, Y), op_minus_minus_minus_gt(prod(X, Y), X)) && IN(Pi2(X, Y), op_minus_minus_minus_gt(prod(X, Y), Y))",
    @readable.steps(
      [
        @readable.intro_tac("forall X Y"),
        @readable.have(
          "∀ pair : (_, _), IN(pair, prod(X, Y)) → IN(FST(pair), X) && IN(SND(pair), Y)",
          "",
          @readable.by(
            @readable.fol,
            [@readable.Thm("CartesianFstSnd", () => thm_store.get("CartesianFstSnd"))],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Thm("Projection1Function", () => thm_store.get("Projection1Function")),
            @readable.Thm("Projection2Function", () => thm_store.get("Projection2Function")),
            @readable.Prev,
            @readable.Thm(
              "ImpliesTruncatedFunctionSpace",
              () => thm_store.get("ImpliesTruncatedFunctionSpace"),
            ),
          ],
        ),
      ],
    ),
  ))
}

///|
/// UniversalPropertyProduct
fn step_55() -> Unit raise {
  thm_store.set("UniversalPropertyProduct", @readable.prove(
    "∀ M : (_) -> Bool, ∀ A : (_) -> Bool, ∀ B : (_) -> Bool, ∀ alpha : ((_) -> Bool, (_) -> _, (_) -> Bool), ∀ beta : ((_) -> Bool, (_) -> _, (_) -> Bool), IN(alpha, op_minus_minus_minus_gt(M, A)) && IN(beta, op_minus_minus_minus_gt(M, B)) → existsunique((gamma : (((_, _)) -> Bool, (_) -> (_, _), (_) -> Bool)) => IN(gamma, op_minus_minus_minus_gt(M, prod(A, B))) && _o_(Pi1(A, B), gamma) == alpha && _o_(Pi2(A, B), gamma) == beta)",
    @readable.steps(
      [
        @readable.intro_tac("forall M A B alpha beta, H1"),
        @readable.consider(
          "f g",
          "∃ f : (_) -> _, ∃ g : (_) -> _, f == FUN(alpha) && g == FUN(beta)",
          "fgExist",
          @readable.by(@readable.fol, []),
        ),
        @readable.consider(
          "h",
          "∃ h : (_) -> (_, _), h == ((x : _) => (f(x), g(x)))",
          "hExists",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "∀ x : _, IN(x, M) → IN(h(x), prod(A, B))",
          "hProd",
          @readable.by(
            @readable.fol,
            [
              @readable.Label("hExists"),
              @readable.Thm("IN_CartesianProduct", () => thm_store.get("IN_CartesianProduct")),
              @readable.Label("H1"),
              @readable.Label("fgExist"),
              @readable.Thm("FunctionSpaceOnSource", () => thm_store.get("FunctionSpaceOnSource")),
            ],
          ),
        ),
        @readable.consider(
          "gamma",
          "∃ gamma : (((_, _)) -> Bool, (_) -> (_, _), (_) -> Bool), gamma == makeFunction(prod(A, B), h, M)",
          "gammaExists",
          @readable.by(@readable.fol, []),
        ),
        @readable.have(
          "IN(gamma, op_minus_minus_minus_gt(M, prod(A, B)))",
          "gammaFunSpace",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("hProd"),
              @readable.Thm(
                "ImpliesTruncatedFunctionSpace",
                () => thm_store.get("ImpliesTruncatedFunctionSpace"),
              ),
            ],
          ),
        ),
        @readable.have(
          "∀ x : _, IN(x, M) → o(FST, h, x) == f(x) && o(SND, h, x) == g(x)",
          "h_fg",
          @readable.by(
            @readable.simplify,
            [
              @readable.Label("hExists"),
              @readable.Thm("PAIR", () => @pair.thm("PAIR")),
              @readable.Thm("o_THM", () => @trivia.thm("o_THM")),
            ],
          ),
        ),
        @readable.have(
          "_o_(Pi1(A, B), gamma) == makeFunction(A, o(FST, h), M) && _o_(Pi2(A, B), gamma) == makeFunction(B, o(SND, h), M)",
          "",
          @readable.by(
            @readable.fol,
            [
              @readable.Thm("Projection1Function", () => thm_store.get("Projection1Function")),
              @readable.Thm("Projection2Function", () => thm_store.get("Projection2Function")),
              @readable.Label("gammaExists"),
              @readable.Label("gammaFunSpace"),
              @readable.Thm("UseFunctionComposition", () => thm_store.get("UseFunctionComposition")),
            ],
          ),
        ),
        @readable.have(
          "_o_(Pi1(A, B), gamma) == alpha && _o_(Pi2(A, B), gamma) == beta",
          "gammaWorks",
          @readable.by(
            @readable.fol,
            [
              @readable.Prev,
              @readable.Label("h_fg"),
              @readable.Thm("makeFunction_EQ", () => thm_store.get("makeFunction_EQ")),
              @readable.Label("H1"),
              @readable.Label("fgExist"),
              @readable.Thm(
                "FunFunctionSpaceImplyFunction",
                () => thm_store.get("FunFunctionSpaceImplyFunction"),
              ),
            ],
          ),
        ),
        @readable.have(
          "∀ theta : (((_, _)) -> Bool, (_) -> (_, _), (_) -> Bool), IN(theta, op_minus_minus_minus_gt(M, prod(A, B))) && _o_(Pi1(A, B), theta) == alpha && _o_(Pi2(A, B), theta) == beta → theta == gamma",
          "",
          @readable.steps(
            [
              @readable.intro_tac("forall theta, thetaWorks"),
              @readable.consider(
                "k",
                "∃ k : (_) -> (_, _), k == FUN(theta)",
                "kExists",
                @readable.by(@readable.fol, []),
              ),
              @readable.have(
                "theta == makeFunction(prod(A, B), k, M)",
                "thetaFUNk",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Label("thetaWorks"),
                    @readable.Prev,
                    @readable.Thm(
                      "FunFunctionSpaceImplyFunction",
                      () => thm_store.get("FunFunctionSpaceImplyFunction"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "alpha == makeFunction(A, o(FST, k), M) && beta == makeFunction(B, o(SND, k), M)",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Thm("Projection1Function", () => thm_store.get("Projection1Function")),
                    @readable.Thm("Projection2Function", () => thm_store.get("Projection2Function")),
                    @readable.Label("thetaFUNk"),
                    @readable.Label("thetaWorks"),
                    @readable.Thm(
                      "UseFunctionComposition",
                      () => thm_store.get("UseFunctionComposition"),
                    ),
                  ],
                ),
              ),
              @readable.have(
                "∀ x : _, IN(x, M) → f(x) == o(FST, k, x) && g(x) == o(SND, k, x)",
                "fg_k",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.TermsRule(
                      tms => th => @bool.ispecl(tms, th),
                      ["alpha", "f", "A", "o(FST, k)", "M"],
                      @readable.Thm(
                        "makeFunctionyieldsFUN",
                        () => thm_store.get("makeFunctionyieldsFUN"),
                      ),
                    ),
                    @readable.TermsRule(
                      tms => th => @bool.ispecl(tms, th),
                      ["beta", "g", "B", "o(SND, k)", "M"],
                      @readable.Thm(
                        "makeFunctionyieldsFUN",
                        () => thm_store.get("makeFunctionyieldsFUN"),
                      ),
                    ),
                    @readable.Prev,
                    @readable.Label("fgExist"),
                  ],
                ),
              ),
              @readable.have(
                "∀ x : _, IN(x, M) → k(x) == (o(FST, k, x), o(SND, k, x))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Thm("PAIR", () => @pair.thm("PAIR")),
                    @readable.Thm("o_THM", () => @trivia.thm("o_THM")),
                  ],
                ),
              ),
              @readable.have(
                "∀ x : _, IN(x, M) → k(x) == (f(x), g(x))",
                "",
                @readable.by(
                  @readable.fol,
                  [
                    @readable.Prev,
                    @readable.Label("fg_k"),
                    @readable.Thm("PAIR_EQ", () => @pair.thm("PAIR_EQ")),
                  ],
                ),
              ),
              @readable.by(
                @readable.fol,
                [
                  @readable.Label("hExists"),
                  @readable.Label("thetaFUNk"),
                  @readable.Label("gammaExists"),
                  @readable.Prev,
                  @readable.Thm("makeFunctionEq", () => thm_store.get("makeFunctionEq")),
                ],
              ),
            ],
          ),
        ),
        @readable.by(
          @readable.fol,
          [
            @readable.Label("gammaFunSpace"),
            @readable.Label("gammaWorks"),
            @readable.Prev,
            @readable.Thm("EXISTS_UNIQUE_THM", () => @theorems.thm("EXISTS_UNIQUE_THM")),
          ],
        ),
      ],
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
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
  step_15()
  step_16()
  step_22()
  step_23()
  step_26()
  step_32()
  step_34()
  step_38()
  step_39()
  step_40()
  step_42()
  step_43()
  step_44()
  step_45()
  step_50()
  step_55()
}

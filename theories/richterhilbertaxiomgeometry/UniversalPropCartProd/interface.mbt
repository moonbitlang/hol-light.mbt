// Checked-in human-readable theory interface for RichterHilbertAxiomGeometry/UniversalPropCartProd.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/richterhilbertaxiomgeometry/UniversalPropCartProd`.

///|
pub let theory_interface : String =
  #|theory "RichterHilbertAxiomGeometry/UniversalPropCartProd"
  #|
  #|const NOTIN : '?1 -> ('?1 -> bool) -> bool
  #|const prod : ('?1 -> bool) -> ('?2 -> bool) -> prod('?1, '?2) -> bool
  #|const FUNCTION : prod('?1 -> bool, prod('?2 -> '?1, '?2 -> bool)) -> bool
  #|const SOURCE : prod('?1, prod('?2, '?3)) -> '?3
  #|const FUN : prod('?1, prod('?2, '?3)) -> '?2
  #|const TARGET : prod('?1, '?2) -> '?1
  #|const `--->` : ('?1 -> bool) -> ('?2 -> bool) -> prod('?2 -> bool, prod('?1 -> '?2, '?1 -> bool)) -> bool
  #|const makeFunction : '?1 -> ('?2 -> '?3) -> ('?2 -> bool) -> prod('?1, prod('?2 -> '?3, '?2 -> bool))
  #|const Pi1 : ('?1 -> bool) -> ('?2 -> bool) -> prod('?1 -> bool, prod(prod('?1, '?2) -> '?1, prod('?1, '?2) -> bool))
  #|const Pi2 : ('?1 -> bool) -> ('?2 -> bool) -> prod('?2 -> bool, prod(prod('?1, '?2) -> '?2, prod('?1, '?2) -> bool))
  #|const _o_ : prod('?1, prod('?2 -> '?3, '?4)) -> prod('?5, prod('?6 -> '?2, '?6 -> bool)) -> prod('?1, prod('?6 -> '?3, '?6 -> bool))
  #|
  #|def NOTIN['?1] = (λ _v1 : '?1, λ _v2 : '?1 -> bool, ¬IN _v1 _v2)
  #|def prod['?1, '?2] = (λ _v1 : '?1 -> bool, λ _v2 : '?2 -> bool, GSPEC (λ `GEN%PVAR%1` : prod('?1, '?2), ∃ x : '?1, ∃ y : '?2, SETSPEC `GEN%PVAR%1` (IN x _v1 ∧ IN y _v2) (x, y)))
  #|def FUNCTION['?1, '?2] = (λ _v1 : prod('?1 -> bool, prod('?2 -> '?1, '?2 -> bool)), ∃ f : '?2 -> '?1, ∃ s : '?2 -> bool, ∃ t : '?1 -> bool, _v1 = (t, f, s) ∧ (∀ x : '?2, IN x s ==> IN (f x) t) ∧ (∀ x : '?2, NOTIN x s ==> f x = `@` (λ y : '?1, T)))
  #|def SOURCE['?1, '?2, '?3] = (λ _v1 : prod('?1, prod('?2, '?3)), SND (SND _v1))
  #|def FUN['?1, '?2, '?3] = (λ _v1 : prod('?1, prod('?2, '?3)), FST (SND _v1))
  #|def TARGET['?1, '?2] = (λ _v1 : prod('?1, '?2), FST _v1)
  #|def `--->`['?1, '?2] = (λ _v1 : '?1 -> bool, λ _v2 : '?2 -> bool, GSPEC (λ `GEN%PVAR%1` : prod('?2 -> bool, prod('?1 -> '?2, '?1 -> bool)), ∃ alpha : prod('?2 -> bool, prod('?1 -> '?2, '?1 -> bool)), SETSPEC `GEN%PVAR%1` (FUNCTION alpha ∧ _v1 = SOURCE alpha ∧ _v2 = TARGET alpha) alpha))
  #|def makeFunction['?1, '?2, '?3] = (λ _v1 : '?1, λ _v2 : '?2 -> '?3, λ _v3 : '?2 -> bool, (_v1, λ x : '?2, COND (IN x _v3) (_v2 x) (`@` (λ y : '?3, T)), _v3))
  #|def Pi1['?1, '?2] = (λ _v1 : '?1 -> bool, λ _v2 : '?2 -> bool, makeFunction _v1 FST['?1, '?2] (prod _v1 _v2))
  #|def Pi2['?1, '?2] = (λ _v1 : '?1 -> bool, λ _v2 : '?2 -> bool, makeFunction _v2 SND['?1, '?2] (prod _v1 _v2))
  #|def _o_['?1, '?2, '?3, '?4, '?5, '?6] = (λ _v1 : prod('?1, prod('?2 -> '?3, '?4)), λ _v2 : prod('?5, prod('?6 -> '?2, '?6 -> bool)), makeFunction (TARGET _v1) (o (FUN _v1) (FUN _v2)) (SOURCE _v2))
  #|
  #|thm NOTIN = |- ∀ a : '?1, ∀ l : '?1 -> bool, NOTIN a l <=> ¬IN a l
  #|thm CartesianProduct = |- ∀ X : '?1 -> bool, ∀ Y : '?2 -> bool, prod X Y = GSPEC (λ `GEN%PVAR%1` : prod('?1, '?2), ∃ x : '?1, ∃ y : '?2, SETSPEC `GEN%PVAR%1` (IN x X ∧ IN y Y) (x, y))
  #|thm FUNCTION = |- ∀ alpha : prod('?1 -> bool, prod('?2 -> '?1, '?2 -> bool)), FUNCTION alpha <=> (∃ f : '?2 -> '?1, ∃ s : '?2 -> bool, ∃ t : '?1 -> bool, alpha = (t, f, s) ∧ (∀ x : '?2, IN x s ==> IN (f x) t) ∧ (∀ x : '?2, NOTIN x s ==> f x = `@` (λ y : '?1, T)))
  #|thm SOURCE = |- ∀ alpha : prod('?1, prod('?2, '?3)), SOURCE alpha = SND (SND alpha)
  #|thm FUN = |- ∀ alpha : prod('?1, prod('?2, '?3)), FUN alpha = FST (SND alpha)
  #|thm TARGET = |- ∀ alpha : prod('?1, '?2), TARGET alpha = FST alpha
  #|thm FunctionSpace = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `--->` s t = GSPEC (λ `GEN%PVAR%1` : prod('?2 -> bool, prod('?1 -> '?2, '?1 -> bool)), ∃ alpha : prod('?2 -> bool, prod('?1 -> '?2, '?1 -> bool)), SETSPEC `GEN%PVAR%1` (FUNCTION alpha ∧ s = SOURCE alpha ∧ t = TARGET alpha) alpha)
  #|thm makeFunction = |- ∀ t : '?1, ∀ f : '?2 -> '?3, ∀ s : '?2 -> bool, makeFunction t f s = (t, λ x : '?2, COND (IN x s) (f x) (`@` (λ y : '?3, T)), s)
  #|thm Projection1Function = |- ∀ X : '?1 -> bool, ∀ Y : '?2 -> bool, Pi1 X Y = makeFunction X FST['?1, '?2] (prod X Y)
  #|thm Projection2Function = |- ∀ X : '?1 -> bool, ∀ Y : '?2 -> bool, Pi2 X Y = makeFunction Y SND['?1, '?2] (prod X Y)
  #|thm FunctionComposition = |- ∀ alpha : prod('?1, prod('?2 -> '?3, '?4)), ∀ beta : prod('?5, prod('?6 -> '?2, '?6 -> bool)), _o_ alpha beta = makeFunction (TARGET alpha) (o (FUN alpha) (FUN beta)) (SOURCE beta)
  #|thm `IN_CartesianProduct#v1` = |- ∀ X : '?1 -> bool, ∀ Y : '?2 -> bool, ∀ x : '?1, ∀ y : '?2, IN (x, y) (prod X Y) <=> IN x X ∧ IN y Y
  #|thm IN_CartesianProduct = |- ∀ X : '?1 -> bool, ∀ Y : '?2 -> bool, ∀ x : '?1, ∀ y : '?2, IN (x, y) (prod X Y) <=> IN x X ∧ IN y Y
  #|thm CartesianFstSnd = [X : '?1 -> bool, Y : '?2 -> bool] |- ∀ pair : prod('?1, '?2), IN pair (prod X Y) ==> IN (FST pair) X ∧ IN (SND pair) Y
  #|thm FUNCTION_EQ = |- ∀ alpha beta : prod('?1 -> bool, prod('?2 -> '?1, '?2 -> bool)), FUNCTION alpha ∧ FUNCTION beta ∧ SOURCE alpha = SOURCE beta ∧ FUN alpha = FUN beta ∧ TARGET alpha = TARGET beta ==> alpha = beta
  #|thm IN_FunctionSpace = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, ∀ alpha : prod('?2 -> bool, prod('?1 -> '?2, '?1 -> bool)), IN alpha (`--->` s t) <=> FUNCTION alpha ∧ s = SOURCE alpha ∧ t = TARGET alpha
  #|thm makeFunction_EQ = |- ∀ f g : '?1 -> '?2, ∀ s : '?1 -> bool, ∀ t : '?3, (∀ x : '?1, IN x s ==> f x = g x) ==> makeFunction t f s = makeFunction t g s
  #|thm makeFunctionyieldsFUN = |- ∀ alpha : prod('?1, prod('?2 -> '?3, '?2 -> bool)), ∀ g : '?2 -> '?3, ∀ t : '?1, ∀ f : '?2 -> '?3, ∀ s : '?2 -> bool, alpha = makeFunction t f s ∧ g = FUN alpha ==> (∀ x : '?2, IN x s ==> f x = g x)
  #|thm makeFunctionEq = |- ∀ alpha beta : prod('?1, prod('?2 -> '?3, '?2 -> bool)), ∀ f g : '?2 -> '?3, ∀ s : '?2 -> bool, ∀ t : '?1, alpha = makeFunction t f s ∧ beta = makeFunction t g s ∧ (∀ x : '?2, IN x s ==> f x = g x) ==> alpha = beta
  #|thm FunctionSpaceOnSource = |- ∀ alpha : prod('?1 -> bool, prod('?2 -> '?1, '?2 -> bool)), ∀ f : '?2 -> '?1, ∀ s : '?2 -> bool, ∀ t : '?1 -> bool, IN alpha (`--->` s t) ∧ f = FUN alpha ==> (∀ x : '?2, IN x s ==> IN (f x) t)
  #|thm FunctionSpaceOnOffSource = |- ∀ alpha : prod('?1 -> bool, prod('?2 -> '?1, '?2 -> bool)), ∀ f : '?2 -> '?1, ∀ s : '?2 -> bool, ∀ t : '?1 -> bool, IN alpha (`--->` s t) ∧ f = FUN alpha ==> (∀ x : '?2, IN x s ==> IN (f x) t) ∧ (∀ x : '?2, NOTIN x s ==> f x = `@` (λ y : '?1, T))
  #|thm ImpliesTruncatedFunctionSpace = |- ∀ alpha : prod('?1 -> bool, prod('?2 -> '?1, '?2 -> bool)), ∀ s : '?2 -> bool, ∀ t : '?1 -> bool, ∀ f : '?2 -> '?1, alpha = makeFunction t f s ∧ (∀ x : '?2, IN x s ==> IN (f x) t) ==> IN alpha (`--->` s t)
  #|thm FunFunctionSpaceImplyFunction = |- ∀ alpha : prod('?1 -> bool, prod('?2 -> '?1, '?2 -> bool)), ∀ s : '?2 -> bool, ∀ t : '?1 -> bool, ∀ f : '?2 -> '?1, IN alpha (`--->` s t) ∧ f = FUN alpha ==> alpha = makeFunction t f s
  #|thm UseFunctionComposition = |- ∀ alpha : prod('?1, prod('?2 -> '?3, '?2 -> bool)), ∀ beta : prod('?2 -> bool, prod('?4 -> '?2, '?4 -> bool)), ∀ u : '?1, ∀ f : '?2 -> '?3, ∀ t : '?2 -> bool, ∀ g : '?4 -> '?2, ∀ s : '?4 -> bool, alpha = makeFunction u f t ∧ beta = makeFunction t g s ∧ IN beta (`--->` s t) ==> _o_ alpha beta = makeFunction u (o f g) s
  #|thm PairProjectionFunctions = |- ∀ X : '?1 -> bool, ∀ Y : '?2 -> bool, IN (Pi1 X Y) (`--->` (prod X Y) X) ∧ IN (Pi2 X Y) (`--->` (prod X Y) Y)
  #|thm UniversalPropertyProduct = |- ∀ M : '?1 -> bool, ∀ A : '?2 -> bool, ∀ B : '?3 -> bool, ∀ alpha : prod('?2 -> bool, prod('?1 -> '?2, '?1 -> bool)), ∀ beta : prod('?3 -> bool, prod('?1 -> '?3, '?1 -> bool)), IN alpha (`--->` M A) ∧ IN beta (`--->` M B) ==> (∃! gamma : prod(prod('?2, '?3) -> bool, prod('?1 -> prod('?2, '?3), '?1 -> bool)), IN gamma (`--->` M (prod A B)) ∧ _o_ (Pi1 A B) gamma = alpha ∧ _o_ (Pi2 A B) gamma = beta)
  #|
  #|state pair_def NOTIN
  #|state pair_def CartesianProduct
  #|state pair_def FUNCTION
  #|state pair_def SOURCE
  #|state pair_def FUN
  #|state pair_def TARGET
  #|state pair_def FunctionSpace
  #|state pair_def makeFunction
  #|state pair_def Projection1Function
  #|state pair_def Projection2Function
  #|state pair_def FunctionComposition

///|
fn init {
  @theory.register_interface("RichterHilbertAxiomGeometry/UniversalPropCartProd", theory_interface)
}

// Load-fidelity test for normalizer.ml.

///|
using @testkit {sthm}

///|
test "normalizer matches normalizer.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  // END generated theorem list
  let tm = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).join(" ")
  })
  log.attempt("constants", () => @kernel.constants().map(c => c.0).join(" "))
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  log.attempt("norm_sq", () => {
    sthm(@normalizer.num_normalize_conv(tm("((x : Num) + 1) * (x + 2)")))
  })
  log.attempt("norm_cube", () => {
    sthm(@normalizer.num_normalize_conv(tm("EXP((a : Num) + (b : Num), 3)")))
  })
  log.attempt("norm_cancel", () => {
    sthm(
      @normalizer.num_normalize_conv(
        tm("(x : Num) * (y : Num) + (y * x + 0 * (z : Num))"),
      ),
    )
  })
  log.attempt("norm_const", () => {
    sthm(@normalizer.num_normalize_conv(tm("2 * 3 + 4")))
  })
  log.attempt("norm_poly", () => {
    sthm(
      @normalizer.num_normalize_conv(
        tm("((x : Num) + (y : Num)) * (x + y) - x * x"),
      ),
    )
  })
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    log.contents_theory(),
    content=(
      #|types = num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 60
      #|norm_sq =  |- ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) x:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#+:fun(num,fun(num,num)) x:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#+:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) x:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|norm_cube =  |- ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) a:num) b:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#+:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) a:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) a:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) b:num))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#*:fun(num,fun(num,num)) a:num) ((#EXP:fun(num,fun(num,num)) b:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#EXP:fun(num,fun(num,num)) b:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|norm_cancel =  |- ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) x:num) y:num)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) y:num) x:num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) #_0:num)) z:num)))) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#*:fun(num,fun(num,num)) x:num) y:num)))
      #|norm_const =  |- ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|norm_poly =  |- ((#=:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) x:num) y:num)) ((#+:fun(num,fun(num,num)) x:num) y:num))) ((#*:fun(num,fun(num,num)) x:num) x:num))) ((#-:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) x:num) y:num)) ((#+:fun(num,fun(num,num)) x:num) y:num))) ((#*:fun(num,fun(num,num)) x:num) x:num)))
      #|
    ),
  )
}

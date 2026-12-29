// Load-fidelity test for grobner.ml.

///|
using @testkit {sthm}

///|
test "grobner matches grobner.ml" {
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
  log.attempt("ring_sq", () => {
    sthm(
      @grobner.num_ring(
        tm(
          "EXP((x : Num) + (y : Num), 2) == EXP(x, 2) + (2 * (x * y) + EXP(y, 2))",
        ),
      ),
    )
  })
  log.attempt("ring_comm", () => {
    sthm(
      @grobner.num_ring(tm("(a : Num) * (b : Num) + (c : Num) == c + b * a")),
    )
  })
  log.attempt("ring_impl", () => {
    sthm(
      @grobner.num_ring(tm("(x : Num) == (y : Num) → x * (z : Num) == y * z")),
    )
  })
  log.attempt("ring_cancel", () => {
    sthm(
      @grobner.num_ring(tm("(a : Num) + (b : Num) == a + (c : Num) → b == c")),
    )
  })
  log.attempt("ring_false", () => {
    sthm(@grobner.num_ring(tm("(x : Num) * x == 2")))
  })
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    log.contents_theory(),
    content=(
      #|types = num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 60
      #|ring_sq =  |- ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) x:num) y:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#+:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) x:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#*:fun(num,fun(num,num)) x:num) y:num))) ((#EXP:fun(num,fun(num,num)) y:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|ring_comm =  |- ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) a:num) b:num)) c:num)) ((#+:fun(num,fun(num,num)) c:num) ((#*:fun(num,fun(num,num)) b:num) a:num)))
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|ring_impl =  |- ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) x:num) y:num)) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) x:num) z:num)) ((#*:fun(num,fun(num,num)) y:num) z:num)))
      #|1 basis elements and 0 critical pairs
      #|Translating certificate to HOL inferences
      #|ring_cancel =  |- ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) a:num) b:num)) ((#+:fun(num,fun(num,num)) a:num) c:num))) ((#=:fun(num,fun(num,bool)) b:num) c:num))
      #|ring_false ! EQ_MP
      #|
    ),
  )
}

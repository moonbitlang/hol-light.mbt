// Load-fidelity test for recursion.ml.

///|
using @testkit {sthm}

///|
test "recursion matches recursion.ml" {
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
  log.attempt("recdef", () => {
    sthm(
      @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(
        tm(
          "(dbl : (Num) -> Num)(0) == 0 && (∀ n : Num, dbl(SUC(n)) == SUC(SUC(dbl(n))))",
        ),
      ),
    )
  })
  log.attempt("recdef_fail", () => {
    sthm(
      @recursion.new_recursive_definition(@nums.thm("num_RECURSION"))(
        tm("(bad : (Num) -> _)(SUC((n : Num))) == bad(n)"),
      ),
    )
  })
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    log.contents_theory(),
    content=(
      #|types = num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 41
      #|recdef =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#dbl:fun(num,num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#dbl:fun(num,num) (#SUC:fun(num,num) n:num))) (#SUC:fun(num,num) (#SUC:fun(num,num) (#dbl:fun(num,num) n:num)))))))
      #|Warning: inventing type variables
      #|recdef_fail =  |- ((#=:fun('?1,fun('?1,bool)) (#bad:fun(num,'?1) (#SUC:fun(num,num) n:num))) (#bad:fun(num,'?1) n:num))
      #|
    ),
  )
}

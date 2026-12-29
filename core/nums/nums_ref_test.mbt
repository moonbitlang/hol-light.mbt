// Load-fidelity and behaviour test for nums.ml.

///|
using @testkit {stm, sthm}

///|
test "nums matches nums.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  // BEGIN generated theorem list
  log.attempt("ONE_ONE", () => sthm(@nums.thm("ONE_ONE")))
  log.attempt("ONTO", () => sthm(@nums.thm("ONTO")))
  log.attempt("INFINITY_AX", () => sthm(@nums.thm("INFINITY_AX")))
  log.attempt("IND_SUC_0_EXISTS", () => sthm(@nums.thm("IND_SUC_0_EXISTS")))
  log.attempt("IND_SUC_SPEC", () => sthm(@nums.thm("IND_SUC_SPEC")))
  log.attempt("IND_SUC_INJ", () => sthm(@nums.thm("IND_SUC_INJ")))
  log.attempt("IND_SUC_0", () => sthm(@nums.thm("IND_SUC_0")))
  log.attempt("NUM_REP_RULES", () => sthm(@nums.thm("NUM_REP_RULES")))
  log.attempt("NUM_REP_INDUCT", () => sthm(@nums.thm("NUM_REP_INDUCT")))
  log.attempt("NUM_REP_CASES", () => sthm(@nums.thm("NUM_REP_CASES")))
  log.attempt("ZERO_DEF", () => sthm(@nums.thm("ZERO_DEF")))
  log.attempt("SUC_DEF", () => sthm(@nums.thm("SUC_DEF")))
  log.attempt("SUC_INJ", () => sthm(@nums.thm("SUC_INJ")))
  log.attempt("NUMERAL", () => sthm(@nums.thm("NUMERAL")))
  log.attempt("NOT_SUC", () => sthm(@nums.thm("NOT_SUC")))
  log.attempt("num_INDUCTION", () => sthm(@nums.thm("num_INDUCTION")))
  log.attempt("num_Axiom", () => sthm(@nums.thm("num_Axiom")))
  log.attempt("num_RECURSION", () => sthm(@nums.thm("num_RECURSION")))
  log.attempt("num_CASES", () => sthm(@nums.thm("num_CASES")))
  log.attempt("BIT0_DEF", () => sthm(@nums.thm("BIT0_DEF")))
  log.attempt("BIT1_DEF", () => sthm(@nums.thm("BIT1_DEF")))
  // END generated theorem list
  let tm = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).join(" ")
  })
  log.attempt("constants", () => @kernel.constants().map(c => c.0).join(" "))
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  log.attempt("mk_numeral", () => stm(@nums.mk_numeral(@num.num_of_int(12345))))
  log.attempt("mk_big", () => {
    @printer.string_of_term(
      @nums.mk_numeral(@num.power_num(@num.num_of_int(2), @num.num_of_int(70))),
    )
  })
  log.attempt("dest", () => {
    @num.string_of_num(@basics.dest_numeral(tm("123456789")))
  })
  log.attempt("small", () => {
    @nums.dest_small_numeral(@nums.mk_small_numeral(42)).to_string()
  })
  log.attempt("is_numeral", () => {
    @nums.is_numeral(tm("7")).to_string() +
    " " +
    @nums.is_numeral(tm("(x : Num)")).to_string()
  })
  log.attempt("print", () => @printer.string_of_term(tm("SUC(0) == 1")))
  log.attempt("neg", () => stm(@nums.mk_numeral(@num.num_of_int(-1))))
  inspect(
    log.contents_theory(),
    content=(
      #|ONE_ONE =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#=:fun(bool,fun(bool,bool)) (#ONE_ONE:fun(fun('A,'B),bool) f:fun('A,'B))) (#forall:fun(fun('A,bool),bool) (\x1:'A. (#forall:fun(fun('A,bool),bool) (\x2:'A. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x1:'A)) (f:fun('A,'B) x2:'A))) ((#=:fun('A,fun('A,bool)) x1:'A) x2:'A)))))))))
      #|ONTO =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#=:fun(bool,fun(bool,bool)) (#ONTO:fun(fun('A,'B),bool) f:fun('A,'B))) (#forall:fun(fun('B,bool),bool) (\y:'B. (#?:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) y:'B) (f:fun('A,'B) x:'A)))))))))
      #|INFINITY_AX =  |- (#?:fun(fun(fun(ind,ind),bool),bool) (\f:fun(ind,ind). ((#/\:fun(bool,fun(bool,bool)) (#ONE_ONE:fun(fun(ind,ind),bool) f:fun(ind,ind))) (#~:fun(bool,bool) (#ONTO:fun(fun(ind,ind),bool) f:fun(ind,ind))))))
      #|IND_SUC_0_EXISTS =  |- (#?:fun(fun(fun(ind,ind),bool),bool) (\f:fun(ind,ind). (#?:fun(fun(ind,bool),bool) (\z:ind. ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(ind,bool),bool) (\x1:ind. (#forall:fun(fun(ind,bool),bool) (\x2:ind. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(ind,fun(ind,bool)) (f:fun(ind,ind) x1:ind)) (f:fun(ind,ind) x2:ind))) ((#=:fun(ind,fun(ind,bool)) x1:ind) x2:ind))))))) (#forall:fun(fun(ind,bool),bool) (\x:ind. (#~:fun(bool,bool) ((#=:fun(ind,fun(ind,bool)) (f:fun(ind,ind) x:ind)) z:ind)))))))))
      #|IND_SUC_SPEC =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(ind,bool),bool) (\x1:ind. (#forall:fun(fun(ind,bool),bool) (\x2:ind. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(ind,fun(ind,bool)) (#IND_SUC:fun(ind,ind) x1:ind)) (#IND_SUC:fun(ind,ind) x2:ind))) ((#=:fun(ind,fun(ind,bool)) x1:ind) x2:ind))))))) (#forall:fun(fun(ind,bool),bool) (\x:ind. (#~:fun(bool,bool) ((#=:fun(ind,fun(ind,bool)) (#IND_SUC:fun(ind,ind) x:ind)) #IND_0:ind)))))
      #|IND_SUC_INJ =  |- (#forall:fun(fun(ind,bool),bool) (\x1:ind. (#forall:fun(fun(ind,bool),bool) (\x2:ind. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(ind,fun(ind,bool)) (#IND_SUC:fun(ind,ind) x1:ind)) (#IND_SUC:fun(ind,ind) x2:ind))) ((#=:fun(ind,fun(ind,bool)) x1:ind) x2:ind))))))
      #|IND_SUC_0 =  |- (#forall:fun(fun(ind,bool),bool) (\x:ind. (#~:fun(bool,bool) ((#=:fun(ind,fun(ind,bool)) (#IND_SUC:fun(ind,ind) x:ind)) #IND_0:ind))))
      #|NUM_REP_RULES =  |- ((#/\:fun(bool,fun(bool,bool)) (#NUM_REP:fun(ind,bool) #IND_0:ind)) (#forall:fun(fun(ind,bool),bool) (\i:ind. ((#==>:fun(bool,fun(bool,bool)) (#NUM_REP:fun(ind,bool) i:ind)) (#NUM_REP:fun(ind,bool) (#IND_SUC:fun(ind,ind) i:ind))))))
      #|NUM_REP_INDUCT =  |- (#forall:fun(fun(fun(ind,bool),bool),bool) (\NUM_REP':fun(ind,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (NUM_REP':fun(ind,bool) #IND_0:ind)) (#forall:fun(fun(ind,bool),bool) (\i:ind. ((#==>:fun(bool,fun(bool,bool)) (NUM_REP':fun(ind,bool) i:ind)) (NUM_REP':fun(ind,bool) (#IND_SUC:fun(ind,ind) i:ind))))))) (#forall:fun(fun(ind,bool),bool) (\a:ind. ((#==>:fun(bool,fun(bool,bool)) (#NUM_REP:fun(ind,bool) a:ind)) (NUM_REP':fun(ind,bool) a:ind)))))))
      #|NUM_REP_CASES =  |- (#forall:fun(fun(ind,bool),bool) (\a:ind. ((#=:fun(bool,fun(bool,bool)) (#NUM_REP:fun(ind,bool) a:ind)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(ind,fun(ind,bool)) a:ind) #IND_0:ind)) (#?:fun(fun(ind,bool),bool) (\i:ind. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(ind,fun(ind,bool)) a:ind) (#IND_SUC:fun(ind,ind) i:ind))) (#NUM_REP:fun(ind,bool) i:ind))))))))
      #|ZERO_DEF =  |- ((#=:fun(num,fun(num,bool)) #_0:num) (#mk_num:fun(ind,num) #IND_0:ind))
      #|SUC_DEF =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) n:num)) (#mk_num:fun(ind,num) (#IND_SUC:fun(ind,ind) (#dest_num:fun(num,ind) n:num))))))
      #|SUC_INJ =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) m:num)) (#SUC:fun(num,num) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))
      #|NUMERAL =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) n:num)) n:num)))
      #|NOT_SUC =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) (#SUC:fun(num,num) n:num)) (#NUMERAL:fun(num,num) #_0:num)))))
      #|num_INDUCTION =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\P:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(num,bool) (#NUMERAL:fun(num,num) #_0:num))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (P:fun(num,bool) n:num)) (P:fun(num,bool) (#SUC:fun(num,num) n:num))))))) (#forall:fun(fun(num,bool),bool) (\n:num. (P:fun(num,bool) n:num))))))
      #|num_Axiom =  |- (#forall:fun(fun('A,bool),bool) (\e:'A. (#forall:fun(fun(fun('A,fun(num,'A)),bool),bool) (\f:fun('A,fun(num,'A)). (#?!:fun(fun(fun(num,'A),bool),bool) (\fn_:fun(num,'A). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (fn_:fun(num,'A) (#NUMERAL:fun(num,num) #_0:num))) e:'A)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun('A,fun('A,bool)) (fn_:fun(num,'A) (#SUC:fun(num,num) n:num))) ((f:fun('A,fun(num,'A)) (fn_:fun(num,'A) n:num)) n:num)))))))))))
      #|num_RECURSION =  |- (#forall:fun(fun('A,bool),bool) (\e:'A. (#forall:fun(fun(fun('A,fun(num,'A)),bool),bool) (\f:fun('A,fun(num,'A)). (#?:fun(fun(fun(num,'A),bool),bool) (\fn_:fun(num,'A). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (fn_:fun(num,'A) (#NUMERAL:fun(num,num) #_0:num))) e:'A)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun('A,fun('A,bool)) (fn_:fun(num,'A) (#SUC:fun(num,num) n:num))) ((f:fun('A,fun(num,'A)) (fn_:fun(num,'A) n:num)) n:num)))))))))))
      #|num_CASES =  |- (#forall:fun(fun(num,bool),bool) (\m:num. ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) #_0:num))) (#?:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) m:num) (#SUC:fun(num,num) n:num)))))))
      #|BIT0_DEF =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#BIT0:fun(num,num) (#SUC:fun(num,num) n:num))) (#SUC:fun(num,num) (#SUC:fun(num,num) (#BIT0:fun(num,num) n:num)))))))
      #|BIT1_DEF =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#BIT1:fun(num,num) n:num)) (#SUC:fun(num,num) (#BIT0:fun(num,num) n:num)))))
      #|types = num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 41
      #|mk_numeral = (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))
      #|mk_big = 1180591620717411303424
      #|dest = 123456789
      #|small = 42
      #|is_numeral = true false
      #|print = SUC 0 = 1
      #|neg ! mk_numeral: negative argument
      #|
    ),
  )
}

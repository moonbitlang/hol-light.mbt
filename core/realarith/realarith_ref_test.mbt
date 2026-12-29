// Load-fidelity test for realarith.ml.

///|
using @testkit {sthm}

///|
test "realarith matches realarith.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("REAL_LTE_TOTAL", () => sthm(@realarith.thm("REAL_LTE_TOTAL")))
  log.attempt("REAL_LET_TOTAL", () => sthm(@realarith.thm("REAL_LET_TOTAL")))
  log.attempt("REAL_LT_IMP_LE", () => sthm(@realarith.thm("REAL_LT_IMP_LE")))
  log.attempt("REAL_LTE_TRANS", () => sthm(@realarith.thm("REAL_LTE_TRANS")))
  log.attempt("REAL_LET_TRANS", () => sthm(@realarith.thm("REAL_LET_TRANS")))
  log.attempt("REAL_LT_TRANS", () => sthm(@realarith.thm("REAL_LT_TRANS")))
  log.attempt("REAL_LE_ADD", () => sthm(@realarith.thm("REAL_LE_ADD")))
  log.attempt("REAL_LTE_ANTISYM", () => sthm(@realarith.thm("REAL_LTE_ANTISYM")))
  log.attempt("REAL_SUB_LE", () => sthm(@realarith.thm("REAL_SUB_LE")))
  log.attempt("REAL_NEG_SUB", () => sthm(@realarith.thm("REAL_NEG_SUB")))
  log.attempt("REAL_LE_LT", () => sthm(@realarith.thm("REAL_LE_LT")))
  log.attempt("REAL_SUB_LT", () => sthm(@realarith.thm("REAL_SUB_LT")))
  log.attempt("REAL_NOT_LT", () => sthm(@realarith.thm("REAL_NOT_LT")))
  log.attempt("REAL_SUB_0", () => sthm(@realarith.thm("REAL_SUB_0")))
  log.attempt("REAL_LT_LE", () => sthm(@realarith.thm("REAL_LT_LE")))
  log.attempt("REAL_LT_REFL", () => sthm(@realarith.thm("REAL_LT_REFL")))
  log.attempt("REAL_LTE_ADD", () => sthm(@realarith.thm("REAL_LTE_ADD")))
  log.attempt("REAL_LET_ADD", () => sthm(@realarith.thm("REAL_LET_ADD")))
  log.attempt("REAL_LT_ADD", () => sthm(@realarith.thm("REAL_LT_ADD")))
  log.attempt("REAL_ENTIRE", () => sthm(@realarith.thm("REAL_ENTIRE")))
  log.attempt("REAL_LE_NEGTOTAL", () => sthm(@realarith.thm("REAL_LE_NEGTOTAL")))
  log.attempt("REAL_LE_SQUARE", () => sthm(@realarith.thm("REAL_LE_SQUARE")))
  log.attempt("REAL_MUL_RID", () => sthm(@realarith.thm("REAL_MUL_RID")))
  log.attempt("REAL_POW_2", () => sthm(@realarith.thm("REAL_POW_2")))
  log.attempt("REAL_POLY_CLAUSES", () => {
    sthm(@realarith.thm("REAL_POLY_CLAUSES"))
  })
  log.attempt("REAL_POLY_NEG_CLAUSES", () => {
    sthm(@realarith.thm("REAL_POLY_NEG_CLAUSES"))
  })
  log.attempt("REAL_POS", () => sthm(@realarith.thm("REAL_POS")))
  log.attempt("REAL_LT_NZ", () => sthm(@realarith.thm("REAL_LT_NZ")))
  log.attempt("REAL_POS_LT", () => sthm(@realarith.thm("REAL_POS_LT")))
  // END generated theorem list
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).join(" ")
  })
  log.attempt("constants", () => @kernel.constants().map(c => c.0).join(" "))
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    @testkit.normalize_times(log.contents_theory()),
    content=(
      #|REAL_LTE_TOTAL =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#\/:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#real_le:fun(real,fun(real,bool)) y:real) x:real))))))
      #|REAL_LET_TOTAL =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#\/:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) x:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) y:real) x:real))))))
      #|REAL_LT_IMP_LE =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#real_le:fun(real,fun(real,bool)) x:real) y:real))))))
      #|REAL_LTE_TRANS =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#real_le:fun(real,fun(real,bool)) y:real) z:real))) ((#real_lt:fun(real,fun(real,bool)) x:real) z:real))))))))
      #|REAL_LET_TRANS =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) x:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) y:real) z:real))) ((#real_lt:fun(real,fun(real,bool)) x:real) z:real))))))))
      #|REAL_LT_TRANS =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) y:real) z:real))) ((#real_lt:fun(real,fun(real,bool)) x:real) z:real))))))))
      #|REAL_LE_ADD =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) y:real))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_add:fun(real,fun(real,real)) x:real) y:real)))))))
      #|REAL_LTE_ANTISYM =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#real_le:fun(real,fun(real,bool)) y:real) x:real)))))))
      #|REAL_SUB_LE =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_sub:fun(real,fun(real,real)) x:real) y:real))) ((#real_le:fun(real,fun(real,bool)) y:real) x:real))))))
      #|REAL_NEG_SUB =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) (#real_neg:fun(real,real) ((#real_sub:fun(real,fun(real,real)) x:real) y:real))) ((#real_sub:fun(real,fun(real,real)) y:real) x:real))))))
      #|REAL_LE_LT =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) x:real) y:real)) ((#\/:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#=:fun(real,fun(real,bool)) x:real) y:real)))))))
      #|REAL_SUB_LT =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_sub:fun(real,fun(real,real)) x:real) y:real))) ((#real_lt:fun(real,fun(real,bool)) y:real) x:real))))))
      #|REAL_NOT_LT =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real))) ((#real_le:fun(real,fun(real,bool)) y:real) x:real))))))
      #|REAL_SUB_0 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) x:real) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(real,fun(real,bool)) x:real) y:real))))))
      #|REAL_LT_LE =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) x:real) y:real)) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) x:real) y:real))))))))
      #|REAL_LT_REFL =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#~:fun(bool,bool) ((#real_lt:fun(real,fun(real,bool)) x:real) x:real))))
      #|REAL_LTE_ADD =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) y:real))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_add:fun(real,fun(real,real)) x:real) y:real)))))))
      #|REAL_LET_ADD =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) y:real))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_add:fun(real,fun(real,real)) x:real) y:real)))))))
      #|REAL_LT_ADD =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) y:real))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_add:fun(real,fun(real,real)) x:real) y:real)))))))
      #|REAL_ENTIRE =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(real,fun(real,bool)) y:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))
      #|REAL_LE_NEGTOTAL =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#\/:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#real_neg:fun(real,real) x:real)))))
      #|REAL_LE_SQUARE =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_mul:fun(real,fun(real,real)) x:real) x:real))))
      #|REAL_MUL_RID =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) x:real)))
      #|REAL_POW_2 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) x:real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_mul:fun(real,fun(real,real)) x:real) x:real))))
      #|REAL_POLY_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) x:real) ((#real_add:fun(real,fun(real,real)) y:real) z:real))) ((#real_add:fun(real,fun(real,real)) ((#real_add:fun(real,fun(real,real)) x:real) y:real)) z:real))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) x:real) y:real)) ((#real_add:fun(real,fun(real,real)) y:real) x:real))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) x:real)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) ((#real_mul:fun(real,fun(real,real)) y:real) z:real))) ((#real_mul:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)) z:real))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)) ((#real_mul:fun(real,fun(real,real)) y:real) x:real))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) x:real)) x:real)))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) ((#real_add:fun(real,fun(real,real)) y:real) z:real))) ((#real_add:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)) ((#real_mul:fun(real,fun(real,real)) x:real) z:real)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) x:real) (#NUMERAL:fun(num,num) #_0:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) x:real) (#SUC:fun(num,num) n:num))) ((#real_mul:fun(real,fun(real,real)) x:real) ((#real_pow:fun(real,fun(num,real)) x:real) n:num))))))))))))))))
      #|REAL_POLY_NEG_CLAUSES =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) (#real_neg:fun(real,real) x:real)) ((#real_mul:fun(real,fun(real,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) x:real))))) (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) x:real) y:real)) ((#real_add:fun(real,fun(real,real)) x:real) ((#real_mul:fun(real,fun(real,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) y:real))))))))
      #|REAL_POS =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#real_of_num:fun(num,real) n:num))))
      #|REAL_LT_NZ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) n:num)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#real_of_num:fun(num,real) n:num)))))
      #|REAL_POS_LT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_lt:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#real_of_num:fun(num,real) (#SUC:fun(num,num) n:num)))))
      #|types = real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g1 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 148
      #|
    ),
  )
}

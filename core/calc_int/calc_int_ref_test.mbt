// Load-fidelity test for calc_int.ml.

///|
using @testkit {sthm}

///|
test "calc_int matches calc_int.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("REAL_ADD_AC", () => sthm(@calc_int.thm("REAL_ADD_AC")))
  log.attempt("REAL_ADD_RINV", () => sthm(@calc_int.thm("REAL_ADD_RINV")))
  log.attempt("REAL_EQ_ADD_LCANCEL", () => {
    sthm(@calc_int.thm("REAL_EQ_ADD_LCANCEL"))
  })
  log.attempt("REAL_EQ_ADD_RCANCEL", () => {
    sthm(@calc_int.thm("REAL_EQ_ADD_RCANCEL"))
  })
  log.attempt("REAL_MUL_RZERO", () => sthm(@calc_int.thm("REAL_MUL_RZERO")))
  log.attempt("REAL_MUL_LZERO", () => sthm(@calc_int.thm("REAL_MUL_LZERO")))
  log.attempt("REAL_NEG_NEG", () => sthm(@calc_int.thm("REAL_NEG_NEG")))
  log.attempt("REAL_MUL_RNEG", () => sthm(@calc_int.thm("REAL_MUL_RNEG")))
  log.attempt("REAL_MUL_LNEG", () => sthm(@calc_int.thm("REAL_MUL_LNEG")))
  log.attempt("REAL_NEG_ADD", () => sthm(@calc_int.thm("REAL_NEG_ADD")))
  log.attempt("REAL_ADD_RID", () => sthm(@calc_int.thm("REAL_ADD_RID")))
  log.attempt("REAL_NEG_0", () => sthm(@calc_int.thm("REAL_NEG_0")))
  log.attempt("REAL_LE_LNEG", () => sthm(@calc_int.thm("REAL_LE_LNEG")))
  log.attempt("REAL_LE_NEG2", () => sthm(@calc_int.thm("REAL_LE_NEG2")))
  log.attempt("REAL_LE_RNEG", () => sthm(@calc_int.thm("REAL_LE_RNEG")))
  log.attempt("REAL_OF_NUM_POW", () => sthm(@calc_int.thm("REAL_OF_NUM_POW")))
  log.attempt("REAL_POW_NEG", () => sthm(@calc_int.thm("REAL_POW_NEG")))
  log.attempt("REAL_ABS_NUM", () => sthm(@calc_int.thm("REAL_ABS_NUM")))
  log.attempt("REAL_ABS_NEG", () => sthm(@calc_int.thm("REAL_ABS_NEG")))
  // END generated theorem list
  let tm = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).join(" ")
  })
  log.attempt("constants", () => @kernel.constants().map(c => c.0).join(" "))
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  log.attempt("reduce_add", () => {
    sthm(
      @calc_int.real_int_reduce_conv(
        tm("real_of_num(2) + real_of_num(3) * -real_of_num(4)"),
      ),
    )
  })
  log.attempt("reduce_pow", () => {
    sthm(@calc_int.real_int_reduce_conv(tm("pow(-real_of_num(3), 5)")))
  })
  log.attempt("reduce_abs", () => {
    sthm(
      @calc_int.real_int_reduce_conv(
        tm("abs(-real_of_num(17)) - real_of_num(20)"),
      ),
    )
  })
  log.attempt("reduce_cmp", () => {
    sthm(@calc_int.real_int_reduce_conv(tm("-real_of_num(5) < real_of_num(3)")))
  })
  log.attempt("reduce_max", () => {
    sthm(
      @calc_int.real_int_reduce_conv(tm("max(real_of_num(2), -real_of_num(7))")),
    )
  })
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    log.contents_theory(),
    content=(
      #|REAL_ADD_AC =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) m:real) n:real)) ((#real_add:fun(real,fun(real,real)) n:real) m:real))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) ((#real_add:fun(real,fun(real,real)) m:real) n:real)) p:real)) ((#real_add:fun(real,fun(real,real)) m:real) ((#real_add:fun(real,fun(real,real)) n:real) p:real)))) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) m:real) ((#real_add:fun(real,fun(real,real)) n:real) p:real))) ((#real_add:fun(real,fun(real,real)) n:real) ((#real_add:fun(real,fun(real,real)) m:real) p:real)))))
      #|REAL_ADD_RINV =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) x:real) (#real_neg:fun(real,real) x:real))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))
      #|REAL_EQ_ADD_LCANCEL =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) x:real) y:real)) ((#real_add:fun(real,fun(real,real)) x:real) z:real))) ((#=:fun(real,fun(real,bool)) y:real) z:real))))))))
      #|REAL_EQ_ADD_RCANCEL =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) x:real) z:real)) ((#real_add:fun(real,fun(real,real)) y:real) z:real))) ((#=:fun(real,fun(real,bool)) x:real) y:real))))))))
      #|REAL_MUL_RZERO =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))
      #|REAL_MUL_LZERO =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))
      #|REAL_NEG_NEG =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) (#real_neg:fun(real,real) (#real_neg:fun(real,real) x:real))) x:real)))
      #|REAL_MUL_RNEG =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) x:real) (#real_neg:fun(real,real) y:real))) (#real_neg:fun(real,real) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)))))))
      #|REAL_MUL_LNEG =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_neg:fun(real,real) x:real)) y:real)) (#real_neg:fun(real,real) ((#real_mul:fun(real,fun(real,real)) x:real) y:real)))))))
      #|REAL_NEG_ADD =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(real,fun(real,bool)) (#real_neg:fun(real,real) ((#real_add:fun(real,fun(real,real)) x:real) y:real))) ((#real_add:fun(real,fun(real,real)) (#real_neg:fun(real,real) x:real)) (#real_neg:fun(real,real) y:real)))))))
      #|REAL_ADD_RID =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) x:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) x:real)))
      #|REAL_NEG_0 =  |- ((#=:fun(real,fun(real,bool)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))
      #|REAL_LE_LNEG =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_neg:fun(real,real) x:real)) y:real)) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_add:fun(real,fun(real,real)) x:real) y:real)))))))
      #|REAL_LE_NEG2 =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) (#real_neg:fun(real,real) x:real)) (#real_neg:fun(real,real) y:real))) ((#real_le:fun(real,fun(real,bool)) y:real) x:real))))))
      #|REAL_LE_RNEG =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#=:fun(bool,fun(bool,bool)) ((#real_le:fun(real,fun(real,bool)) x:real) (#real_neg:fun(real,real) y:real))) ((#real_le:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) x:real) y:real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|REAL_OF_NUM_POW =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) x:num)) n:num)) (#real_of_num:fun(num,real) ((#EXP:fun(num,fun(num,num)) x:num) n:num)))))))
      #|REAL_POW_NEG =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) x:real)) n:num)) (((#COND:fun(bool,fun(real,fun(real,real))) (#EVEN:fun(num,bool) n:num)) ((#real_pow:fun(real,fun(num,real)) x:real) n:num)) (#real_neg:fun(real,real) ((#real_pow:fun(real,fun(num,real)) x:real) n:num))))))))
      #|REAL_ABS_NUM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) (#real_of_num:fun(num,real) n:num))) (#real_of_num:fun(num,real) n:num))))
      #|REAL_ABS_NEG =  |- (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) (#real_neg:fun(real,real) x:real))) (#real_abs:fun(real,real) x:real))))
      #|types = real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g1 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 148
      #|reduce_add =  |- ((#=:fun(real,fun(real,bool)) ((#real_add:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|reduce_pow =  |- ((#=:fun(real,fun(real,bool)) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))
      #|reduce_abs =  |- ((#=:fun(real,fun(real,bool)) ((#real_sub:fun(real,fun(real,real)) (#real_abs:fun(real,real) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|reduce_cmp =  |- ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) #T:bool)
      #|reduce_max =  |- ((#=:fun(real,fun(real,bool)) ((#real_max:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#real_max:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|
    ),
  )
}

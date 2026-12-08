// IEEE/fixed.hl in its directory's load order: the test block of
// ieee/fixed/fixed_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/IEEE_fixed_ref.expected).

///|
test "IEEE/fixed matches IEEE/fixed.ml" {
  @testkit.release_output()
  @testkit.force_prove("IEEE/fixed")
  @fixed.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("is_valid_fformat", () => sthm(@fixed.thm("is_valid_fformat")))
  log.attempt("fformat_typbij", () => sthm(@fixed.thm("fformat_typbij")))
  log.attempt("fr", () => sthm(@fixed.thm("fr")))
  log.attempt("fp", () => sthm(@fixed.thm("fp")))
  log.attempt("fe", () => sthm(@fixed.thm("fe")))
  log.attempt("is_frac", () => sthm(@fixed.thm("is_frac")))
  log.attempt("ff", () => sthm(@fixed.thm("ff")))
  log.attempt("is_fixed", () => sthm(@fixed.thm("is_fixed")))
  log.attempt("fulp", () => sthm(@fixed.thm("fulp")))
  log.attempt("finf", () => sthm(@fixed.thm("finf")))
  log.attempt("fixed", () => sthm(@fixed.thm("fixed")))
  log.attempt("is_lb", () => sthm(@fixed.thm("is_lb")))
  log.attempt("is_glb", () => sthm(@fixed.thm("is_glb")))
  log.attempt("is_ub", () => sthm(@fixed.thm("is_ub")))
  log.attempt("is_lub", () => sthm(@fixed.thm("is_lub")))
  log.attempt("glb", () => sthm(@fixed.thm("glb")))
  log.attempt("lub", () => sthm(@fixed.thm("lub")))
  log.attempt("roundmode_INDUCT", () => sthm(@fixed.thm("roundmode_INDUCT")))
  log.attempt("roundmode_RECURSION", () => sthm(@fixed.thm("roundmode_RECURSION")))
  log.attempt("fround", () => sthm(@fixed.thm("fround")))
  // END generated theorem list
  let _ = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).to_array().join(" ")
  })
  log.attempt("constants", () => {
    @kernel.constants().map(c => c.0).to_array().join(" ")
  })
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    @testkit.normalize_times(log.contents_theory()),
    content=(
      #|is_valid_fformat =  |- ((#=:fun(bool,fun(bool,bool)) (#is_valid_fformat:fun(prod(num,prod(num,int)),bool) ((#,:fun(num,fun(prod(num,int),prod(num,prod(num,int)))) r:num) ((#,:fun(num,fun(int,prod(num,int))) p:num) e:int)))) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) r:num)) ((#/\:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) r:num)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) p:num))))
      #|fformat_typbij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(fformat,bool),bool) (\a:fformat. ((#=:fun(fformat,fun(fformat,bool)) (#mk_fformat:fun(prod(num,prod(num,int)),fformat) (#dest_fformat:fun(fformat,prod(num,prod(num,int))) a:fformat))) a:fformat)))) (#forall:fun(fun(prod(num,prod(num,int)),bool),bool) (\r:prod(num,prod(num,int)). ((#=:fun(bool,fun(bool,bool)) (#is_valid_fformat:fun(prod(num,prod(num,int)),bool) r:prod(num,prod(num,int)))) ((#=:fun(prod(num,prod(num,int)),fun(prod(num,prod(num,int)),bool)) (#dest_fformat:fun(fformat,prod(num,prod(num,int))) (#mk_fformat:fun(prod(num,prod(num,int)),fformat) r:prod(num,prod(num,int))))) r:prod(num,prod(num,int)))))))
      #|fr =  |- ((#=:fun(num,fun(num,bool)) (#fr:fun(fformat,num) fmt:fformat)) (#FST:fun(prod(num,prod(num,int)),num) (#dest_fformat:fun(fformat,prod(num,prod(num,int))) fmt:fformat)))
      #|fp =  |- ((#=:fun(num,fun(num,bool)) (#fp:fun(fformat,num) fmt:fformat)) (#FST:fun(prod(num,int),num) (#SND:fun(prod(num,prod(num,int)),prod(num,int)) (#dest_fformat:fun(fformat,prod(num,prod(num,int))) fmt:fformat))))
      #|fe =  |- ((#=:fun(int,fun(int,bool)) (#fe:fun(fformat,int) fmt:fformat)) (#SND:fun(prod(num,int),int) (#SND:fun(prod(num,prod(num,int)),prod(num,int)) (#dest_fformat:fun(fformat,prod(num,prod(num,int))) fmt:fformat))))
      #|is_frac =  |- ((#=:fun(bool,fun(bool,bool)) (((#is_frac:fun(fformat,fun(real,fun(num,bool))) fmt:fformat) x:real) f:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) f:num) ((#EXP:fun(num,fun(num,num)) (#fr:fun(fformat,num) fmt:fformat)) ((#-:fun(num,fun(num,num)) (#fp:fun(fformat,num) fmt:fformat)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) x:real)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) f:num)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#fr:fun(fformat,num) fmt:fformat))) ((#int_add:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) (#fe:fun(fformat,int) fmt:fformat)) (#int_of_num:fun(num,int) (#fp:fun(fformat,num) fmt:fformat)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|ff =  |- ((#=:fun(num,fun(num,bool)) ((#ff:fun(fformat,fun(real,num)) fmt:fformat) x:real)) (#@:fun(fun(num,bool),num) (\f:num. (((#is_frac:fun(fformat,fun(real,fun(num,bool))) fmt:fformat) x:real) f:num))))
      #|is_fixed =  |- ((#=:fun(bool,fun(bool,bool)) ((#is_fixed:fun(fformat,fun(real,bool)) fmt:fformat) x:real)) (#?:fun(fun(num,bool),bool) (\f:num. (((#is_frac:fun(fformat,fun(real,fun(num,bool))) fmt:fformat) x:real) f:num))))
      #|fulp =  |- ((#=:fun(real,fun(real,bool)) (#fulp:fun(fformat,real) fmt:fformat)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#fr:fun(fformat,num) fmt:fformat))) ((#int_add:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) (#fe:fun(fformat,int) fmt:fformat)) (#int_of_num:fun(num,int) (#fp:fun(fformat,num) fmt:fformat)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|finf =  |- ((#=:fun(real,fun(real,bool)) (#finf:fun(fformat,real) fmt:fformat)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#fr:fun(fformat,num) fmt:fformat))) (#fe:fun(fformat,int) fmt:fformat)))
      #|fixed =  |- ((#=:fun(fun(real,bool),fun(fun(real,bool),bool)) (#fixed:fun(fformat,fun(real,bool)) fmt:fformat)) (#GSPEC:fun(fun(real,bool),fun(real,bool)) (\GEN%PVAR%1:real. (#?:fun(fun(real,bool),bool) (\x:real. (((#SETSPEC:fun(real,fun(bool,fun(real,bool))) GEN%PVAR%1:real) ((#is_fixed:fun(fformat,fun(real,bool)) fmt:fformat) x:real)) x:real))))))
      #|is_lb =  |- ((#=:fun(bool,fun(bool,bool)) (((#is_lb:fun(fformat,fun(real,fun(real,bool))) fmt:fformat) x:real) y:real)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(real,fun(fun(real,bool),bool)) y:real) (#fixed:fun(fformat,fun(real,bool)) fmt:fformat))) ((#real_le:fun(real,fun(real,bool)) y:real) x:real)))
      #|is_glb =  |- ((#=:fun(bool,fun(bool,bool)) (((#is_glb:fun(fformat,fun(real,fun(real,bool))) fmt:fformat) x:real) y:real)) ((#/\:fun(bool,fun(bool,bool)) (((#is_lb:fun(fformat,fun(real,fun(real,bool))) fmt:fformat) x:real) y:real)) (#forall:fun(fun(real,bool),bool) (\y':real. ((#==>:fun(bool,fun(bool,bool)) (((#is_lb:fun(fformat,fun(real,fun(real,bool))) fmt:fformat) x:real) y':real)) ((#real_le:fun(real,fun(real,bool)) y':real) y:real))))))
      #|is_ub =  |- ((#=:fun(bool,fun(bool,bool)) (((#is_ub:fun(fformat,fun(real,fun(real,bool))) fmt:fformat) x:real) y:real)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(real,fun(fun(real,bool),bool)) y:real) (#fixed:fun(fformat,fun(real,bool)) fmt:fformat))) ((#real_le:fun(real,fun(real,bool)) x:real) y:real)))
      #|is_lub =  |- ((#=:fun(bool,fun(bool,bool)) (((#is_lub:fun(fformat,fun(real,fun(real,bool))) fmt:fformat) x:real) y:real)) ((#/\:fun(bool,fun(bool,bool)) (((#is_ub:fun(fformat,fun(real,fun(real,bool))) fmt:fformat) x:real) y:real)) (#forall:fun(fun(real,bool),bool) (\y':real. ((#==>:fun(bool,fun(bool,bool)) (((#is_ub:fun(fformat,fun(real,fun(real,bool))) fmt:fformat) x:real) y':real)) ((#real_le:fun(real,fun(real,bool)) y:real) y':real))))))
      #|glb =  |- ((#=:fun(real,fun(real,bool)) ((#glb:fun(fformat,fun(real,real)) fmt:fformat) x:real)) (#sup:fun(fun(real,bool),real) (#GSPEC:fun(fun(real,bool),fun(real,bool)) (\GEN%PVAR%2:real. (#?:fun(fun(real,bool),bool) (\y:real. (((#SETSPEC:fun(real,fun(bool,fun(real,bool))) GEN%PVAR%2:real) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(real,fun(fun(real,bool),bool)) y:real) (#fixed:fun(fformat,fun(real,bool)) fmt:fformat))) ((#real_le:fun(real,fun(real,bool)) y:real) x:real))) y:real)))))))
      #|lub =  |- ((#=:fun(real,fun(real,bool)) ((#lub:fun(fformat,fun(real,real)) fmt:fformat) x:real)) (#inf:fun(fun(real,bool),real) (#GSPEC:fun(fun(real,bool),fun(real,bool)) (\GEN%PVAR%3:real. (#?:fun(fun(real,bool),bool) (\y:real. (((#SETSPEC:fun(real,fun(bool,fun(real,bool))) GEN%PVAR%3:real) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(real,fun(fun(real,bool),bool)) y:real) (#fixed:fun(fformat,fun(real,bool)) fmt:fformat))) ((#real_le:fun(real,fun(real,bool)) x:real) y:real))) y:real)))))))
      #|roundmode_INDUCT =  |- (#forall:fun(fun(fun(roundmode,bool),bool),bool) (\P:fun(roundmode,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(roundmode,bool) #To_near:roundmode)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(roundmode,bool) #To_zero:roundmode)) ((#/\:fun(bool,fun(bool,bool)) (P:fun(roundmode,bool) #To_pinf:roundmode)) (P:fun(roundmode,bool) #To_ninf:roundmode))))) (#forall:fun(fun(roundmode,bool),bool) (\x:roundmode. (P:fun(roundmode,bool) x:roundmode))))))
      #|roundmode_RECURSION =  |- (#forall:fun(fun('Z,bool),bool) (\f0:'Z. (#forall:fun(fun('Z,bool),bool) (\f1:'Z. (#forall:fun(fun('Z,bool),bool) (\f2:'Z. (#forall:fun(fun('Z,bool),bool) (\f3:'Z. (#?:fun(fun(fun(roundmode,'Z),bool),bool) (\fn_:fun(roundmode,'Z). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z,fun('Z,bool)) (fn_:fun(roundmode,'Z) #To_near:roundmode)) f0:'Z)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z,fun('Z,bool)) (fn_:fun(roundmode,'Z) #To_zero:roundmode)) f1:'Z)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('Z,fun('Z,bool)) (fn_:fun(roundmode,'Z) #To_pinf:roundmode)) f2:'Z)) ((#=:fun('Z,fun('Z,bool)) (fn_:fun(roundmode,'Z) #To_ninf:roundmode)) f3:'Z))))))))))))))
      #|fround =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (((#fround:fun(fformat,fun(roundmode,fun(real,real))) fmt:fformat) #To_near:roundmode) x:real)) (((#LET:fun(fun(real,fun(real,real)),fun(real,fun(real,real))) (\lo:real. (\hi:real. (#LET_END:fun(real,real) (((#COND:fun(bool,fun(real,fun(real,real))) (((#closer:fun(real,fun(real,fun(real,bool))) lo:real) hi:real) x:real)) lo:real) (((#COND:fun(bool,fun(real,fun(real,real))) (((#closer:fun(real,fun(real,fun(real,bool))) hi:real) lo:real) x:real)) hi:real) (((#COND:fun(bool,fun(real,fun(real,real))) (#EVEN:fun(num,bool) ((#ff:fun(fformat,fun(real,num)) fmt:fformat) lo:real))) lo:real) hi:real))))))) ((#glb:fun(fformat,fun(real,real)) fmt:fformat) x:real)) ((#lub:fun(fformat,fun(real,real)) fmt:fformat) x:real)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (((#fround:fun(fformat,fun(roundmode,fun(real,real))) fmt:fformat) #To_zero:roundmode) x:real)) (((#COND:fun(bool,fun(real,fun(real,real))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#glb:fun(fformat,fun(real,real)) fmt:fformat) x:real)) ((#lub:fun(fformat,fun(real,real)) fmt:fformat) x:real)))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (((#fround:fun(fformat,fun(roundmode,fun(real,real))) fmt:fformat) #To_pinf:roundmode) x:real)) ((#lub:fun(fformat,fun(real,real)) fmt:fformat) x:real))) ((#=:fun(real,fun(real,bool)) (((#fround:fun(fformat,fun(roundmode,fun(real,real))) fmt:fformat) #To_ninf:roundmode) x:real)) ((#glb:fun(fformat,fun(real,real)) fmt:fformat) x:real)))))
      #|types = roundmode/0 fformat/0 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = fround To_ninf To_pinf To_zero To_near _g1 _g2 _g3 _g4 _dest_roundmode _mk_roundmode lub glb is_lub is_ub is_glb is_lb fixed finf fulp is_fixed ff is_frac fe fp fr dest_fformat mk_fformat is_valid_fformat sup_int sup_num is_sup_int is_sup_num closer rerror ipow superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g5 _dest_tybit1 _mk_tybit1 mktybit0 _g6 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g7 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 295
      #|
    ),
  )
}

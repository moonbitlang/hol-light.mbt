// IEEE/float.hl in its directory's load order: the test block of
// ieee/float/float_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/IEEE_float_ref.expected).

///|
test "IEEE/float matches IEEE/float.ml" {
  @testkit.release_output()
  @testkit.force_prove("IEEE/float")
  @float.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("is_valid_flformat", () => sthm(@float.thm("is_valid_flformat")))
  log.attempt("flformat_typbij", () => sthm(@float.thm("flformat_typbij")))
  log.attempt("flr", () => sthm(@float.thm("flr")))
  log.attempt("flp", () => sthm(@float.thm("flp")))
  log.attempt("is_frac_and_exp", () => sthm(@float.thm("is_frac_and_exp")))
  log.attempt("is_float", () => sthm(@float.thm("is_float")))
  log.attempt("to_fformat", () => sthm(@float.thm("to_fformat")))
  log.attempt("greatest_e", () => sthm(@float.thm("greatest_e")))
  log.attempt("greatest_m", () => sthm(@float.thm("greatest_m")))
  log.attempt("greatest_r", () => sthm(@float.thm("greatest_r")))
  log.attempt("flround", () => sthm(@float.thm("flround")))
  log.attempt("fl_eps", () => sthm(@float.thm("fl_eps")))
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
      #|is_valid_flformat =  |- ((#=:fun(bool,fun(bool,bool)) (#is_valid_flformat:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) r:num) p:num))) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) r:num)) ((#/\:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) r:num)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) p:num))))
      #|flformat_typbij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(flformat,bool),bool) (\a:flformat. ((#=:fun(flformat,fun(flformat,bool)) (#mk_flformat:fun(prod(num,num),flformat) (#dest_flformat:fun(flformat,prod(num,num)) a:flformat))) a:flformat)))) (#forall:fun(fun(prod(num,num),bool),bool) (\r:prod(num,num). ((#=:fun(bool,fun(bool,bool)) (#is_valid_flformat:fun(prod(num,num),bool) r:prod(num,num))) ((#=:fun(prod(num,num),fun(prod(num,num),bool)) (#dest_flformat:fun(flformat,prod(num,num)) (#mk_flformat:fun(prod(num,num),flformat) r:prod(num,num)))) r:prod(num,num))))))
      #|flr =  |- ((#=:fun(num,fun(num,bool)) (#flr:fun(flformat,num) fmt:flformat)) (#FST:fun(prod(num,num),num) (#dest_flformat:fun(flformat,prod(num,num)) fmt:flformat)))
      #|flp =  |- ((#=:fun(num,fun(num,bool)) (#flp:fun(flformat,num) fmt:flformat)) (#SND:fun(prod(num,num),num) (#dest_flformat:fun(flformat,prod(num,num)) fmt:flformat)))
      #|is_frac_and_exp =  |- ((#=:fun(bool,fun(bool,bool)) ((((#is_frac_and_exp:fun(flformat,fun(real,fun(num,fun(int,bool)))) fmt:flformat) x:real) f:num) e:int)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) f:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) f:num) ((#EXP:fun(num,fun(num,num)) (#flr:fun(flformat,num) fmt:flformat)) (#flp:fun(flformat,num) fmt:flformat)))) ((#=:fun(real,fun(real,bool)) (#real_abs:fun(real,real) x:real)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) f:num)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#flr:fun(flformat,num) fmt:flformat))) ((#int_add:fun(int,fun(int,int)) ((#int_sub:fun(int,fun(int,int)) e:int) (#int_of_num:fun(num,int) (#flp:fun(flformat,num) fmt:flformat)))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|is_float =  |- ((#=:fun(bool,fun(bool,bool)) ((#is_float:fun(flformat,fun(real,bool)) fmt:flformat) x:real)) (#?:fun(fun(num,bool),bool) (\f:num. (#?:fun(fun(int,bool),bool) (\e:int. ((((#is_frac_and_exp:fun(flformat,fun(real,fun(num,fun(int,bool)))) fmt:flformat) x:real) f:num) e:int))))))
      #|to_fformat =  |- ((#=:fun(fformat,fun(fformat,bool)) ((#to_fformat:fun(flformat,fun(int,fformat)) fmt:flformat) e:int)) (#mk_fformat:fun(prod(num,prod(num,int)),fformat) ((#,:fun(num,fun(prod(num,int),prod(num,prod(num,int)))) (#flr:fun(flformat,num) fmt:flformat)) ((#,:fun(num,fun(int,prod(num,int))) (#flp:fun(flformat,num) fmt:flformat)) e:int))))
      #|greatest_e =  |- ((#=:fun(int,fun(int,bool)) ((#greatest_e:fun(flformat,fun(real,int)) fmt:flformat) x:real)) (#sup_int:fun(fun(int,bool),int) (#GSPEC:fun(fun(int,bool),fun(int,bool)) (\GEN%PVAR%1:int. (#?:fun(fun(int,bool),bool) (\z:int. (((#SETSPEC:fun(int,fun(bool,fun(int,bool))) GEN%PVAR%1:int) ((#real_le:fun(real,fun(real,bool)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#flr:fun(flformat,num) fmt:flformat))) z:int)) (#real_abs:fun(real,real) x:real))) z:int)))))))
      #|greatest_m =  |- ((#=:fun(num,fun(num,bool)) ((#greatest_m:fun(flformat,fun(real,num)) fmt:flformat) x:real)) (#sup_num:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\m:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#real_le:fun(real,fun(real,bool)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) m:num)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#flr:fun(flformat,num) fmt:flformat))) ((#greatest_e:fun(flformat,fun(real,int)) fmt:flformat) x:real)))) (#real_abs:fun(real,real) x:real))) m:num)))))))
      #|greatest_r =  |- ((#=:fun(real,fun(real,bool)) ((#greatest_r:fun(flformat,fun(real,real)) fmt:flformat) x:real)) (((#COND:fun(bool,fun(real,fun(real,real))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_sub:fun(real,fun(real,real)) x:real) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) ((#greatest_m:fun(flformat,fun(real,num)) fmt:flformat) x:real))) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#flr:fun(flformat,num) fmt:flformat))) ((#greatest_e:fun(flformat,fun(real,int)) fmt:flformat) x:real))))) ((#real_add:fun(real,fun(real,real)) x:real) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) ((#greatest_m:fun(flformat,fun(real,num)) fmt:flformat) x:real))) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#flr:fun(flformat,num) fmt:flformat))) ((#greatest_e:fun(flformat,fun(real,int)) fmt:flformat) x:real))))))
      #|flround =  |- ((#=:fun(real,fun(real,bool)) (((#flround:fun(flformat,fun(roundmode,fun(real,real))) fmt:flformat) mode:roundmode) x:real)) ((((#LET:fun(fun(num,fun(int,fun(real,real))),fun(num,fun(int,fun(real,real)))) (\m:num. (\e:int. (\y:real. (#LET_END:fun(real,real) (((#COND:fun(bool,fun(real,fun(real,real))) ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) x:real)) ((#real_add:fun(real,fun(real,real)) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) m:num)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#flr:fun(flformat,num) fmt:flformat))) e:int))) (((#fround:fun(fformat,fun(roundmode,fun(real,real))) ((#to_fformat:fun(flformat,fun(int,fformat)) fmt:flformat) e:int)) mode:roundmode) y:real))) ((#real_add:fun(real,fun(real,real)) (#real_neg:fun(real,real) ((#real_mul:fun(real,fun(real,real)) (#real_of_num:fun(num,real) m:num)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#flr:fun(flformat,num) fmt:flformat))) e:int)))) (((#fround:fun(fformat,fun(roundmode,fun(real,real))) ((#to_fformat:fun(flformat,fun(int,fformat)) fmt:flformat) e:int)) mode:roundmode) y:real)))))))) ((#greatest_m:fun(flformat,fun(real,num)) fmt:flformat) x:real)) ((#greatest_e:fun(flformat,fun(real,int)) fmt:flformat) x:real)) ((#greatest_r:fun(flformat,fun(real,real)) fmt:flformat) x:real)))
      #|fl_eps =  |- ((#=:fun(real,fun(real,bool)) (#fl_eps:fun(flformat,real) fmt:flformat)) ((#real_div:fun(real,fun(real,real)) ((#ipow:fun(real,fun(int,real)) (#real_of_num:fun(num,real) (#flr:fun(flformat,num) fmt:flformat))) ((#int_sub:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#int_of_num:fun(num,int) (#flp:fun(flformat,num) fmt:flformat))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|types = flformat/0 roundmode/0 fformat/0 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = fl_eps flround greatest_r greatest_m greatest_e to_fformat is_float is_frac_and_exp flp flr dest_flformat mk_flformat is_valid_flformat to_ninf to_pinf to_zero to_even is_closest fixed_preimage fixed_corr fround To_ninf To_pinf To_zero To_near _g1 _g2 _g3 _g4 _dest_roundmode _mk_roundmode lub glb is_lub is_ub is_glb is_lb fixed finf fulp is_fixed ff is_frac fe fp fr dest_fformat mk_fformat is_valid_fformat sup_int sup_num is_sup_int is_sup_num closer rerror ipow superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g5 _dest_tybit1 _mk_tybit1 mktybit0 _g6 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g7 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 313
      #|
    ),
  )
}

// Load-fidelity test for Library/binary.ml: replays tools/ocaml_ref/Library_binary_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Library/binary matches Library/binary.ml" {
  @testkit.force_prove("Library/binary")
  @binary.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("BOUNDED_FINITE", () => sthm(@binary.thm("BOUNDED_FINITE")))
  log.attempt("EVEN_NSUM", () => sthm(@binary.thm("EVEN_NSUM")))
  log.attempt("bitset", () => sthm(@binary.thm("bitset")))
  log.attempt("binarysum", () => sthm(@binary.thm("binarysum")))
  log.attempt("BITSET_BOUND_LEMMA", () => sthm(@binary.thm("BITSET_BOUND_LEMMA")))
  log.attempt("BITSET_BOUND_WEAK", () => sthm(@binary.thm("BITSET_BOUND_WEAK")))
  log.attempt("FINITE_BITSET", () => sthm(@binary.thm("FINITE_BITSET")))
  log.attempt("BITSET_0", () => sthm(@binary.thm("BITSET_0")))
  log.attempt("BITSET_STEP", () => sthm(@binary.thm("BITSET_STEP")))
  log.attempt("BINARYSUM_BITSET", () => sthm(@binary.thm("BINARYSUM_BITSET")))
  log.attempt("BITSET_EQ", () => sthm(@binary.thm("BITSET_EQ")))
  log.attempt("BITSET_EQ_EMPTY", () => sthm(@binary.thm("BITSET_EQ_EMPTY")))
  log.attempt("BINARYSUM_BOUND_LEMMA", () => {
    sthm(@binary.thm("BINARYSUM_BOUND_LEMMA"))
  })
  log.attempt("BINARYSUM_DIV_DIVISIBLE", () => {
    sthm(@binary.thm("BINARYSUM_DIV_DIVISIBLE"))
  })
  log.attempt("BINARYSUM_DIV", () => sthm(@binary.thm("BINARYSUM_DIV")))
  log.attempt("BITSET_BINARYSUM", () => sthm(@binary.thm("BITSET_BINARYSUM")))
  log.attempt("BINARYSUM_BOUND", () => sthm(@binary.thm("BINARYSUM_BOUND")))
  log.attempt("BITSET_BOUND", () => sthm(@binary.thm("BITSET_BOUND")))
  log.attempt("BITSET_BOUND_EQ", () => sthm(@binary.thm("BITSET_BOUND_EQ")))
  log.attempt("BINARYSUM_BOUND_EQ", () => sthm(@binary.thm("BINARYSUM_BOUND_EQ")))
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
      #|BOUNDED_FINITE =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\x:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) x:num) s:fun(num,bool))) ((#<=:fun(num,fun(num,bool)) x:num) n:num))))) (#FINITE:fun(fun(num,bool),bool) s:fun(num,bool)))))
      #|EVEN_NSUM =  |- (#forall:fun(fun(fun('?1,bool),bool),bool) (\s:fun('?1,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('?1,bool),bool) s:fun('?1,bool))) (#forall:fun(fun('?1,bool),bool) (\i:'?1. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('?1,fun(fun('?1,bool),bool)) i:'?1) s:fun('?1,bool))) (#EVEN:fun(num,bool) (f:fun('?1,num) i:'?1))))))) (#EVEN:fun(num,bool) ((#nsum:fun(fun('?1,bool),fun(fun('?1,num),num)) s:fun('?1,bool)) f:fun('?1,num))))))
      #|bitset =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#bitset:fun(num,fun(num,bool)) n:num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\i:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) (#ODD:fun(num,bool) ((#DIV:fun(num,fun(num,num)) n:num) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)))) i:num))))))))
      #|binarysum =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#=:fun(num,fun(num,bool)) (#binarysum:fun(fun(num,bool),num) s:fun(num,bool))) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) s:fun(num,bool)) (\i:num. ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num))))))
      #|BITSET_BOUND_LEMMA =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) (#bitset:fun(num,fun(num,bool)) n:num))) ((#<=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) n:num))))))
      #|BITSET_BOUND_WEAK =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) (#bitset:fun(num,fun(num,bool)) n:num))) ((#<:fun(num,fun(num,bool)) i:num) n:num))))))
      #|FINITE_BITSET =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#FINITE:fun(fun(num,bool),bool) (#bitset:fun(num,fun(num,bool)) n:num))))
      #|BITSET_0 =  |- ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#bitset:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num))) #EMPTY:fun(num,bool))
      #|BITSET_STEP =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#bitset:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num))) ((#IMAGE:fun(fun(num,num),fun(fun(num,bool),fun(num,bool))) #SUC:fun(num,num)) (#bitset:fun(num,fun(num,bool)) n:num)))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#bitset:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#INSERT:fun(num,fun(fun(num,bool),fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) ((#IMAGE:fun(fun(num,num),fun(fun(num,bool),fun(num,bool))) #SUC:fun(num,num)) (#bitset:fun(num,fun(num,bool)) n:num)))))))
      #|BINARYSUM_BITSET =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#binarysum:fun(fun(num,bool),num) (#bitset:fun(num,fun(num,bool)) n:num))) n:num)))
      #|BITSET_EQ =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#bitset:fun(num,fun(num,bool)) m:num)) (#bitset:fun(num,fun(num,bool)) n:num))) ((#=:fun(num,fun(num,bool)) m:num) n:num))))))
      #|BITSET_EQ_EMPTY =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#bitset:fun(num,fun(num,bool)) n:num)) #EMPTY:fun(num,bool))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))))
      #|BINARYSUM_BOUND_LEMMA =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) s:fun(num,bool))) ((#<:fun(num,fun(num,bool)) i:num) k:num))))) ((#<:fun(num,fun(num,bool)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) s:fun(num,bool)) (\i:num. ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)))))))
      #|BINARYSUM_DIV_DIVISIBLE =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(num,bool),bool) s:fun(num,bool))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) s:fun(num,bool))) ((#<=:fun(num,fun(num,bool)) k:num) i:num)))))) ((#=:fun(num,fun(num,bool)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) s:fun(num,bool)) (\i:num. ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) s:fun(num,bool)) (\i:num. ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) i:num) k:num)))))))))))
      #|BINARYSUM_DIV =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(num,bool),bool) s:fun(num,bool))) ((#=:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) s:fun(num,bool)) (\j:num. ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) j:num)))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num))) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) s:fun(num,bool)) (\j:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) j:num) k:num)) (#NUMERAL:fun(num,num) #_0:num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) j:num) k:num)))))))))))
      #|BITSET_BINARYSUM =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(num,bool),bool) s:fun(num,bool))) ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#bitset:fun(num,fun(num,bool)) (#binarysum:fun(fun(num,bool),num) s:fun(num,bool)))) s:fun(num,bool)))))
      #|BINARYSUM_BOUND =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) s:fun(num,bool))) ((#<:fun(num,fun(num,bool)) i:num) k:num))))) ((#<:fun(num,fun(num,bool)) (#binarysum:fun(fun(num,bool),num) s:fun(num,bool))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)))))))
      #|BITSET_BOUND =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num))) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) (#bitset:fun(num,fun(num,bool)) n:num)))) ((#<:fun(num,fun(num,bool)) i:num) k:num))))))))
      #|BITSET_BOUND_EQ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) (#bitset:fun(num,fun(num,bool)) n:num))) ((#<:fun(num,fun(num,bool)) i:num) k:num)))))))))
      #|BINARYSUM_BOUND_EQ =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) (#FINITE:fun(fun(num,bool),bool) s:fun(num,bool))) ((#=:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#binarysum:fun(fun(num,bool),num) s:fun(num,bool))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) s:fun(num,bool))) ((#<:fun(num,fun(num,bool)) i:num) k:num))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = binarysum bitset superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 265
      #|
    ),
  )
}

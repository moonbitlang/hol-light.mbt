// Load-fidelity test for 100/realsuncountable.ml: replays tools/ocaml_ref/100_realsuncountable_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "100/realsuncountable matches 100/realsuncountable.ml" {
  @testkit.force_prove("100/realsuncountable")
  @realsuncountable.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("countable", () => sthm(@realsuncountable.thm("countable")))
  log.attempt("repeating", () => sthm(@realsuncountable.thm("repeating")))
  log.attempt("BINARY_BOUND", () => sthm(@realsuncountable.thm("BINARY_BOUND")))
  log.attempt("BINARY_DIV_POW2", () => sthm(@realsuncountable.thm("BINARY_DIV_POW2")))
  log.attempt("PLUS_MOD_REFL", () => sthm(@realsuncountable.thm("PLUS_MOD_REFL")))
  log.attempt("BINARY_PLUS_DIV_POW2", () => {
    sthm(@realsuncountable.thm("BINARY_PLUS_DIV_POW2"))
  })
  log.attempt("BINARY_UNIQUE_LEMMA", () => {
    sthm(@realsuncountable.thm("BINARY_UNIQUE_LEMMA"))
  })
  log.attempt("COUNTABLE_REPEATING", () => {
    sthm(@realsuncountable.thm("COUNTABLE_REPEATING"))
  })
  log.attempt("canonical", () => sthm(@realsuncountable.thm("canonical")))
  log.attempt("UNCOUNTABLE_CANONICAL", () => {
    sthm(@realsuncountable.thm("UNCOUNTABLE_CANONICAL"))
  })
  log.attempt("SUM_BINSEQUENCE_LBOUND", () => {
    sthm(@realsuncountable.thm("SUM_BINSEQUENCE_LBOUND"))
  })
  log.attempt("SUM_BINSEQUENCE_UBOUND_SHARP", () => {
    sthm(@realsuncountable.thm("SUM_BINSEQUENCE_UBOUND_SHARP"))
  })
  log.attempt("SUMMABLE_BINSEQUENCE", () => {
    sthm(@realsuncountable.thm("SUMMABLE_BINSEQUENCE"))
  })
  log.attempt("SUMS_BINSEQUENCE", () => {
    sthm(@realsuncountable.thm("SUMS_BINSEQUENCE"))
  })
  log.attempt("SUM_BINSEQUENCE_UBOUND_LE", () => {
    sthm(@realsuncountable.thm("SUM_BINSEQUENCE_UBOUND_LE"))
  })
  log.attempt("SUMINF_INJ_LEMMA", () => {
    sthm(@realsuncountable.thm("SUMINF_INJ_LEMMA"))
  })
  log.attempt("UNCOUNTABLE_REALS", () => {
    sthm(@realsuncountable.thm("UNCOUNTABLE_REALS"))
  })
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
      #|countable =  |- (#forall:fun(fun(fun('?1,bool),bool),bool) (\s:fun('?1,bool). ((#=:fun(bool,fun(bool,bool)) (#countable:fun(fun('?1,bool),bool) s:fun('?1,bool))) ((#<=_c:fun(fun('?1,bool),fun(fun(num,bool),bool)) s:fun('?1,bool)) #UNIV:fun(num,bool)))))
      #|repeating =  |- ((#=:fun(fun(fun(num,bool),bool),fun(fun(fun(num,bool),bool),bool)) #repeating:fun(fun(num,bool),bool)) (#GSPEC:fun(fun(fun(num,bool),bool),fun(fun(num,bool),bool)) (\GEN%PVAR%1:fun(num,bool). (#?:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (((#SETSPEC:fun(fun(num,bool),fun(bool,fun(fun(num,bool),bool))) GEN%PVAR%1:fun(num,bool)) (#?:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) m:num) n:num)) (s:fun(num,bool) m:num))))))) s:fun(num,bool)))))))
      #|BINARY_BOUND =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#<:fun(num,fun(num,bool)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) n:num)) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) (b:fun(num,bool) i:num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) (#NUMERAL:fun(num,num) #_0:num))))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|BINARY_DIV_POW2 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) n:num)) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) (b:fun(num,bool) i:num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) (#NUMERAL:fun(num,num) #_0:num))))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#SUC:fun(num,num) n:num)))) (#NUMERAL:fun(num,num) #_0:num))))
      #|PLUS_MOD_REFL =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) b:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) ((#MOD:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) a:num) b:num)) b:num)) ((#MOD:fun(num,fun(num,num)) a:num) b:num)))))))
      #|BINARY_PLUS_DIV_POW2 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) ((#DIV:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) n:num)) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) (b:fun(num,bool) i:num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) (#NUMERAL:fun(num,num) #_0:num))))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#SUC:fun(num,num) n:num)))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#SUC:fun(num,num) n:num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|BINARY_UNIQUE_LEMMA =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) n:num)) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) (b:fun(num,bool) i:num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) (#NUMERAL:fun(num,num) #_0:num))))) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) #_0:num)) n:num)) (\i:num. (((#COND:fun(bool,fun(num,fun(num,num))) (c:fun(num,bool) i:num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) (#NUMERAL:fun(num,num) #_0:num)))))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) i:num) n:num)) ((#=:fun(bool,fun(bool,bool)) (b:fun(num,bool) i:num)) (c:fun(num,bool) i:num))))))))
      #|COUNTABLE_REPEATING =  |- (#countable:fun(fun(fun(num,bool),bool),bool) #repeating:fun(fun(num,bool),bool))
      #|canonical =  |- ((#=:fun(fun(fun(num,bool),bool),fun(fun(fun(num,bool),bool),bool)) #canonical:fun(fun(num,bool),bool)) (#GSPEC:fun(fun(fun(num,bool),bool),fun(fun(num,bool),bool)) (\GEN%PVAR%2:fun(num,bool). (#?:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (((#SETSPEC:fun(fun(num,bool),fun(bool,fun(fun(num,bool),bool))) GEN%PVAR%2:fun(num,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. (#?:fun(fun(num,bool),bool) (\m:num. ((#/\:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) m:num) n:num)) (#~:fun(bool,bool) (s:fun(num,bool) m:num)))))))) s:fun(num,bool)))))))
      #|UNCOUNTABLE_CANONICAL =  |- (#~:fun(bool,bool) (#countable:fun(fun(fun(num,bool),bool),bool) #canonical:fun(fun(num,bool),bool)))
      #|SUM_BINSEQUENCE_LBOUND =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) (\i:num. (((#COND:fun(bool,fun(real,fun(real,real))) (s:fun(num,bool) i:num)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) i:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|SUM_BINSEQUENCE_UBOUND_SHARP =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) (\i:num. (((#COND:fun(bool,fun(real,fun(real,real))) (s:fun(num,bool) i:num)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) i:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) ((#real_sub:fun(real,fun(real,real)) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) m:num))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#+:fun(num,fun(num,num)) m:num) n:num)))))))))))
      #|SUMMABLE_BINSEQUENCE =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (#summable:fun(fun(num,real),bool) (\i:num. (((#COND:fun(bool,fun(real,fun(real,real))) (s:fun(num,bool) i:num)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) i:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|SUMS_BINSEQUENCE =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#sums:fun(fun(num,real),fun(real,bool)) (\i:num. (((#COND:fun(bool,fun(real,fun(real,real))) (s:fun(num,bool) i:num)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) i:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))) (#suminf:fun(fun(num,real),real) (\i:num. (((#COND:fun(bool,fun(real,fun(real,real))) (s:fun(num,bool) i:num)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) i:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|SUM_BINSEQUENCE_UBOUND_LE =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) ((#psum:fun(prod(num,num),fun(fun(num,real),real)) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)) (\i:num. (((#COND:fun(bool,fun(real,fun(real,real))) (s:fun(num,bool) i:num)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) i:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) ((#real_div:fun(real,fun(real,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) m:num)))))))))
      #|SUMINF_INJ_LEMMA =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (#forall:fun(fun(fun(num,bool),bool),bool) (\t:fun(num,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (s:fun(num,bool) n:num))) ((#/\:fun(bool,fun(bool,bool)) (t:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun(bool,fun(bool,bool)) (s:fun(num,bool) m:num)) (t:fun(num,bool) m:num)))))) (#forall:fun(fun(num,bool),bool) (\n:num. (#?:fun(fun(num,bool),bool) (\m:num. ((#/\:fun(bool,fun(bool,bool)) ((#>=:fun(num,fun(num,bool)) m:num) n:num)) (#~:fun(bool,bool) (s:fun(num,bool) m:num))))))))))) ((#real_lt:fun(real,fun(real,bool)) (#suminf:fun(fun(num,real),real) (\n:num. (((#COND:fun(bool,fun(real,fun(real,real))) (s:fun(num,bool) n:num)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))) (#suminf:fun(fun(num,real),real) (\n:num. (((#COND:fun(bool,fun(real,fun(real,real))) (t:fun(num,bool) n:num)) (#real_inv:fun(real,real) ((#real_pow:fun(real,fun(num,real)) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))))))))
      #|UNCOUNTABLE_REALS =  |- (#~:fun(bool,bool) (#countable:fun(fun(real,bool),bool) #UNIV:fun(real,bool)))
      #|types = metric/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = canonical repeating countable differentiable contl diffl tends_real_real suminf summable sums mono subseq lim cauchy convergent tends_num_real tendsto bounded tends dorder mr1 ball mtop mdist metric ismet limpt closed neigh open topology istopology re_compl re_subset re_universe re_null re_intersect re_union re_Union psum ^_c *_c +_c ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 315
      #|
    ),
  )
}

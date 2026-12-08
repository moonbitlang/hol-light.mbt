// Load-fidelity test for Examples/dlo.ml: replays tools/ocaml_ref/Examples_dlo_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Examples/dlo matches Examples/dlo.ml" {
  @testkit.force_prove("Examples/dlo")
  @dlo.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("MINL", () => sthm(@dlo.thm("MINL")))
  log.attempt("MAXL", () => sthm(@dlo.thm("MAXL")))
  log.attempt("MAX_LT", () => sthm(@dlo.thm("MAX_LT")))
  log.attempt("MIN_GT", () => sthm(@dlo.thm("MIN_GT")))
  log.attempt("ALL_LT_LEMMA", () => sthm(@dlo.thm("ALL_LT_LEMMA")))
  log.attempt("ALL_GT_LEMMA", () => sthm(@dlo.thm("ALL_GT_LEMMA")))
  log.attempt("REAL_DENSE", () => sthm(@dlo.thm("REAL_DENSE")))
  log.attempt("REAL_LT_EXISTS", () => sthm(@dlo.thm("REAL_LT_EXISTS")))
  log.attempt("REAL_GT_EXISTS", () => sthm(@dlo.thm("REAL_GT_EXISTS")))
  log.attempt("PROFORMA_LEFT", () => sthm(@dlo.thm("PROFORMA_LEFT")))
  log.attempt("PROFORMA_RIGHT", () => sthm(@dlo.thm("PROFORMA_RIGHT")))
  log.attempt("PROFORMA_BOTH", () => sthm(@dlo.thm("PROFORMA_BOTH")))
  log.attempt("forall_thm", () => sthm(@dlo.thm("forall_thm")))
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
      #|MINL =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#MINL:fun(list(real),fun(real,real)) #NIL:list(real)) default:real)) default:real)) ((#=:fun(real,fun(real,bool)) ((#MINL:fun(list(real),fun(real,real)) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real))) default:real)) ((#real_min:fun(real,fun(real,real)) h:real) ((#MINL:fun(list(real),fun(real,real)) t:list(real)) default:real))))
      #|MAXL =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) ((#MAXL:fun(list(real),fun(real,real)) #NIL:list(real)) default:real)) default:real)) ((#=:fun(real,fun(real,bool)) ((#MAXL:fun(list(real),fun(real,real)) ((#CONS:fun(real,fun(list(real),list(real))) h:real) t:list(real))) default:real)) ((#real_max:fun(real,fun(real,real)) h:real) ((#MAXL:fun(list(real),fun(real,real)) t:list(real)) default:real))))
      #|MAX_LT =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) ((#real_max:fun(real,fun(real,real)) x:real) y:real)) z:real)) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) z:real)) ((#real_lt:fun(real,fun(real,bool)) y:real) z:real)))))))))
      #|MIN_GT =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. (#forall:fun(fun(real,bool),bool) (\z:real. ((#=:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) ((#real_min:fun(real,fun(real,real)) y:real) z:real))) ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) ((#real_lt:fun(real,fun(real,bool)) x:real) z:real)))))))))
      #|ALL_LT_LEMMA =  |- (#forall:fun(fun(real,bool),bool) (\left:real. (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(list(real),bool),bool) (\lefts:list(real). ((#=:fun(bool,fun(bool,bool)) ((#ALL:fun(fun(real,bool),fun(list(real),bool)) (\l:real. ((#real_lt:fun(real,fun(real,bool)) l:real) x:real))) ((#CONS:fun(real,fun(list(real),list(real))) left:real) lefts:list(real)))) ((#real_lt:fun(real,fun(real,bool)) ((#MAXL:fun(list(real),fun(real,real)) lefts:list(real)) left:real)) x:real))))))))
      #|ALL_GT_LEMMA =  |- (#forall:fun(fun(real,bool),bool) (\right:real. (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(list(real),bool),bool) (\rights:list(real). ((#=:fun(bool,fun(bool,bool)) ((#ALL:fun(fun(real,bool),fun(list(real),bool)) (\r:real. ((#real_lt:fun(real,fun(real,bool)) x:real) r:real))) ((#CONS:fun(real,fun(list(real),list(real))) right:real) rights:list(real)))) ((#real_lt:fun(real,fun(real,bool)) x:real) ((#MINL:fun(list(real),fun(real,real)) rights:list(real)) right:real)))))))))
      #|REAL_DENSE =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#forall:fun(fun(real,bool),bool) (\y:real. ((#==>:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)) (#?:fun(fun(real,bool),bool) (\z:real. ((#/\:fun(bool,fun(bool,bool)) ((#real_lt:fun(real,fun(real,bool)) x:real) z:real)) ((#real_lt:fun(real,fun(real,bool)) z:real) y:real)))))))))
      #|REAL_LT_EXISTS =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#?:fun(fun(real,bool),bool) (\y:real. ((#real_lt:fun(real,fun(real,bool)) x:real) y:real)))))
      #|REAL_GT_EXISTS =  |- (#forall:fun(fun(real,bool),bool) (\x:real. (#?:fun(fun(real,bool),bool) (\y:real. ((#real_lt:fun(real,fun(real,bool)) y:real) x:real)))))
      #|PROFORMA_LEFT =  |- (#forall:fun(fun(real,bool),bool) (\l:real. (#forall:fun(fun(list(real),bool),bool) (\ls:list(real). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(real,bool),bool) (\x:real. ((#ALL:fun(fun(real,bool),fun(list(real),bool)) (\l:real. ((#real_lt:fun(real,fun(real,bool)) l:real) x:real))) ((#CONS:fun(real,fun(list(real),list(real))) l:real) ls:list(real)))))) #T:bool)))))
      #|PROFORMA_RIGHT =  |- (#forall:fun(fun(real,bool),bool) (\r:real. (#forall:fun(fun(list(real),bool),bool) (\rs:list(real). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(real,bool),bool) (\x:real. ((#ALL:fun(fun(real,bool),fun(list(real),bool)) (\r:real. ((#real_lt:fun(real,fun(real,bool)) x:real) r:real))) ((#CONS:fun(real,fun(list(real),list(real))) r:real) rs:list(real)))))) #T:bool)))))
      #|PROFORMA_BOTH =  |- (#forall:fun(fun(real,bool),bool) (\l:real. (#forall:fun(fun(list(real),bool),bool) (\ls:list(real). (#forall:fun(fun(real,bool),bool) (\r:real. (#forall:fun(fun(list(real),bool),bool) (\rs:list(real). ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(real,bool),bool) (\x:real. ((#/\:fun(bool,fun(bool,bool)) ((#ALL:fun(fun(real,bool),fun(list(real),bool)) (\l:real. ((#real_lt:fun(real,fun(real,bool)) l:real) x:real))) ((#CONS:fun(real,fun(list(real),list(real))) l:real) ls:list(real)))) ((#ALL:fun(fun(real,bool),fun(list(real),bool)) (\r:real. ((#real_lt:fun(real,fun(real,bool)) x:real) r:real))) ((#CONS:fun(real,fun(list(real),list(real))) r:real) rs:list(real))))))) ((#ALL:fun(fun(real,bool),fun(list(real),bool)) (\l:real. ((#ALL:fun(fun(real,bool),fun(list(real),bool)) (\r:real. ((#real_lt:fun(real,fun(real,bool)) l:real) r:real))) ((#CONS:fun(real,fun(list(real),list(real))) r:real) rs:list(real))))) ((#CONS:fun(real,fun(list(real),list(real))) l:real) ls:list(real))))))))))))
      #|forall_thm =  |- (#forall:fun(fun(fun('?1,bool),bool),bool) (\P:fun('?1,bool). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('?1,bool),bool) (\x:'?1. (P:fun('?1,bool) x:'?1)))) (#~:fun(bool,bool) (#?:fun(fun('?1,bool),bool) (\x:'?1. (#~:fun(bool,bool) (P:fun('?1,bool) x:'?1))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = MAXL MINL superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 265
      #|
    ),
  )
}

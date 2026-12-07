// Load-fidelity test for Library/bitmatch.ml: replays tools/ocaml_ref/Library_bitmatch_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Library/bitmatch matches Library/bitmatch.ml" {
  @testkit.force_prove("Library/bitmatch")
  @bitmatch.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  // The disjointness examples use term builders, not parser quotations.
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("_BITMATCH", () => sthm(@bitmatch.thm("_BITMATCH")))
  log.attempt("_ELSEPATTERN", () => sthm(@bitmatch.thm("_ELSEPATTERN")))
  log.attempt("bitpat", () => sthm(@bitmatch.thm("bitpat")))
  log.attempt("pat_size", () => sthm(@bitmatch.thm("pat_size")))
  log.attempt("pat_set", () => sthm(@bitmatch.thm("pat_set")))
  log.attempt("pat_set_lt", () => sthm(@bitmatch.thm("pat_set_lt")))
  log.attempt("pat_thm", () => sthm(@bitmatch.thm("pat_thm")))
  log.attempt("NILPAT", () => sthm(@bitmatch.thm("NILPAT")))
  log.attempt("NILPAT_pat_size", () => sthm(@bitmatch.thm("NILPAT_pat_size")))
  log.attempt("NILPAT_pat_set", () => sthm(@bitmatch.thm("NILPAT_pat_set")))
  log.attempt("CONSPAT", () => sthm(@bitmatch.thm("CONSPAT")))
  log.attempt("CONSPAT_pat_size", () => sthm(@bitmatch.thm("CONSPAT_pat_size")))
  log.attempt("CONSPAT_pat_set", () => sthm(@bitmatch.thm("CONSPAT_pat_set")))
  log.attempt("word1", () => sthm(@bitmatch.thm("word1")))
  log.attempt("BIT0_WORD1", () => sthm(@bitmatch.thm("BIT0_WORD1")))
  log.attempt("VAL_WORD1", () => sthm(@bitmatch.thm("VAL_WORD1")))
  log.attempt("WORD1_ODD", () => sthm(@bitmatch.thm("WORD1_ODD")))
  log.attempt("MATCH_SEQPATTERN", () => sthm(@bitmatch.thm("MATCH_SEQPATTERN")))
  log.attempt("BITMATCH_SEQPATTERN", () => sthm(@bitmatch.thm("BITMATCH_SEQPATTERN")))
  log.attempt("BITMATCH_SEQPATTERN2", () => {
    sthm(@bitmatch.thm("BITMATCH_SEQPATTERN2"))
  })
  log.attempt("MATCH_ELSEPATTERN", () => sthm(@bitmatch.thm("MATCH_ELSEPATTERN")))
  log.attempt("BITMATCH_ELSEPATTERN", () => {
    sthm(@bitmatch.thm("BITMATCH_ELSEPATTERN"))
  })
  log.attempt("pat_extract", () => sthm(@bitmatch.thm("pat_extract")))
  log.attempt("MATCH_EQ", () => sthm(@bitmatch.thm("MATCH_EQ")))
  log.attempt("bitpat_inverts", () => sthm(@bitmatch.thm("bitpat_inverts")))
  log.attempt("bitpat_down", () => sthm(@bitmatch.thm("bitpat_down")))
  log.attempt("CONSPAT_down_inverts", () => {
    sthm(@bitmatch.thm("CONSPAT_down_inverts"))
  })
  log.attempt("CONSPAT_word_inverts", () => {
    sthm(@bitmatch.thm("CONSPAT_word_inverts"))
  })
  log.attempt("bitpat_inverts_comp", () => sthm(@bitmatch.thm("bitpat_inverts_comp")))
  log.attempt("CONSPAT_word1_inverts", () => {
    sthm(@bitmatch.thm("CONSPAT_word1_inverts"))
  })
  // END generated theorem list
  let tm = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).to_array().join(" ")
  })
  log.attempt("constants", () => {
    @kernel.constants().map(c => c.0).to_array().join(" ")
  })
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // word numerals beyond 2^31 (OCaml ints are 63-bit)
  log.attempt("bitmatch_conv_2^31", () => {
    sthm(
      @bitmatch.bitmatch_conv(
        @bitmatch.mk_bitmatch(tm("(word : (Num) -> Word[32])(2147483648)"), [
          (
            @bitmatch.mk_bitpat([tm("(a : Word[Unit])"), tm("(b : Word[31])")]),
            tm("(b : Word[31])"),
          ),
        ]),
      ),
    )
  })
  log.attempt("bitmatch_conv_2^32-1", () => {
    sthm(
      @bitmatch.bitmatch_conv(
        @bitmatch.mk_bitmatch(tm("(word : (Num) -> Word[32])(4294967295)"), [
          (
            @bitmatch.mk_bitpat([tm("(a : Word[16])"), tm("(b : Word[16])")]),
            tm("(a : Word[16])"),
          ),
        ]),
      ),
    )
  })
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    @testkit.normalize_times(log.contents_theory()),
    content=(
      #|_BITMATCH =  |- (#forall:fun(fun(word('N),bool),bool) (\s:word('N). (#forall:fun(fun(fun(num,fun('?1,bool)),bool),bool) (\c:fun(num,fun('?1,bool)). ((#=:fun('?1,fun('?1,bool)) ((#_BITMATCH:fun(word('N),fun(fun(num,fun('?1,bool)),'?1)) s:word('N)) c:fun(num,fun('?1,bool)))) ((#_MATCH:fun(num,fun(fun(num,fun('?1,bool)),'?1)) (#val:fun(word('N),num) s:word('N))) c:fun(num,fun('?1,bool))))))))
      #|_ELSEPATTERN =  |- (#forall:fun(fun('A,bool),bool) (\a:'A. (#forall:fun(fun('B,bool),bool) (\e:'B. ((#=:fun(fun('B,bool),fun(fun('B,bool),bool)) ((#_ELSEPATTERN:fun('B,fun('A,fun('B,bool))) e:'B) a:'A)) (\x:'B. ((#=:fun('B,fun('B,bool)) e:'B) x:'B)))))))
      #|bitpat =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(bitpat,bool),bool) (\a:bitpat. ((#=:fun(bitpat,fun(bitpat,bool)) (#mk_bitpat:fun(prod(num,fun(num,bool)),bitpat) (#dest_bitpat:fun(bitpat,prod(num,fun(num,bool))) a:bitpat))) a:bitpat)))) (#forall:fun(fun(prod(num,fun(num,bool)),bool),bool) (\r:prod(num,fun(num,bool)). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#SND:fun(prod(num,fun(num,bool)),fun(num,bool)) r:prod(num,fun(num,bool))) a:num)) ((#<:fun(num,fun(num,bool)) a:num) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#FST:fun(prod(num,fun(num,bool)),num) r:prod(num,fun(num,bool))))))))) ((#=:fun(prod(num,fun(num,bool)),fun(prod(num,fun(num,bool)),bool)) (#dest_bitpat:fun(bitpat,prod(num,fun(num,bool))) (#mk_bitpat:fun(prod(num,fun(num,bool)),bitpat) r:prod(num,fun(num,bool))))) r:prod(num,fun(num,bool)))))))
      #|pat_size =  |- (#forall:fun(fun(bitpat,bool),bool) (\p:bitpat. ((#=:fun(num,fun(num,bool)) (#pat_size:fun(bitpat,num) p:bitpat)) (#FST:fun(prod(num,fun(num,bool)),num) (#dest_bitpat:fun(bitpat,prod(num,fun(num,bool))) p:bitpat)))))
      #|pat_set =  |- (#forall:fun(fun(bitpat,bool),bool) (\p:bitpat. ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#pat_set:fun(bitpat,fun(num,bool)) p:bitpat)) (#SND:fun(prod(num,fun(num,bool)),fun(num,bool)) (#dest_bitpat:fun(bitpat,prod(num,fun(num,bool))) p:bitpat)))))
      #|pat_set_lt =  |- (#forall:fun(fun(bitpat,bool),bool) (\p:bitpat. (#forall:fun(fun(num,bool),bool) (\s:num. ((#==>:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) p:bitpat) s:num)) ((#<:fun(num,fun(num,bool)) s:num) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#pat_size:fun(bitpat,num) p:bitpat))))))))
      #|pat_thm =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(bitpat,fun(bitpat,bool)) p:bitpat) (#mk_bitpat:fun(prod(num,fun(num,bool)),bitpat) ((#,:fun(num,fun(fun(num,bool),prod(num,fun(num,bool)))) n:num) f:fun(num,bool))))) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (f:fun(num,bool) a:num)) ((#<:fun(num,fun(num,bool)) a:num) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#pat_size:fun(bitpat,num) p:bitpat)) n:num)) (#forall:fun(fun(num,bool),bool) (\s:num. ((#=:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) p:bitpat) s:num)) (f:fun(num,bool) s:num))))))
      #|NILPAT =  |- ((#=:fun(bitpat,fun(bitpat,bool)) #NILPAT:bitpat) (#mk_bitpat:fun(prod(num,fun(num,bool)),bitpat) ((#,:fun(num,fun(fun(num,bool),prod(num,fun(num,bool)))) (#NUMERAL:fun(num,num) #_0:num)) (\s:num. ((#=:fun(num,fun(num,bool)) s:num) (#NUMERAL:fun(num,num) #_0:num))))))
      #|NILPAT_pat_size =  |- ((#=:fun(num,fun(num,bool)) (#pat_size:fun(bitpat,num) #NILPAT:bitpat)) (#NUMERAL:fun(num,num) #_0:num))
      #|NILPAT_pat_set =  |- (#forall:fun(fun(num,bool),bool) (\s:num. ((#=:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) #NILPAT:bitpat) s:num)) ((#=:fun(num,fun(num,bool)) s:num) (#NUMERAL:fun(num,num) #_0:num)))))
      #|CONSPAT =  |- (#forall:fun(fun(bitpat,bool),bool) (\p:bitpat. (#forall:fun(fun(word('N),bool),bool) (\a:word('N). ((#=:fun(bitpat,fun(bitpat,bool)) ((#CONSPAT:fun(bitpat,fun(word('N),bitpat)) p:bitpat) a:word('N))) ((#LET:fun(fun(num,bitpat),fun(num,bitpat)) (\n:num. (#LET_END:fun(bitpat,bitpat) (#mk_bitpat:fun(prod(num,fun(num,bool)),bitpat) ((#,:fun(num,fun(fun(num,bool),prod(num,fun(num,bool)))) ((#+:fun(num,fun(num,num)) n:num) (#pat_size:fun(bitpat,num) p:bitpat))) (\s:num. (#?:fun(fun(num,bool),bool) (\t:num. ((#/\:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) p:bitpat) t:num)) ((#=:fun(num,fun(num,bool)) s:num) ((#+:fun(num,fun(num,num)) (#val:fun(word('N),num) a:word('N))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) t:num)))))))))))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))))))
      #|CONSPAT_pat_size =  |- ((#=:fun(num,fun(num,bool)) (#pat_size:fun(bitpat,num) ((#CONSPAT:fun(bitpat,fun(word('N),bitpat)) p:bitpat) a:word('N)))) ((#+:fun(num,fun(num,num)) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))) (#pat_size:fun(bitpat,num) p:bitpat)))
      #|CONSPAT_pat_set =  |- (#forall:fun(fun(num,bool),bool) (\s:num. ((#=:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) ((#CONSPAT:fun(bitpat,fun(word('N),bitpat)) p:bitpat) a:word('N))) s:num)) (#?:fun(fun(num,bool),bool) (\t:num. ((#/\:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) p:bitpat) t:num)) ((#=:fun(num,fun(num,bool)) s:num) ((#+:fun(num,fun(num,num)) (#val:fun(word('N),num) a:word('N))) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool)))) t:num)))))))))
      #|word1 =  |- (#forall:fun(fun(bool,bool),bool) (\p:bool. ((#=:fun(word(1),fun(word(1),bool)) (#word1:fun(bool,word(1)) p:bool)) (#word:fun(num,word(1)) (#bitval:fun(bool,num) p:bool)))))
      #|BIT0_WORD1 =  |- ((#=:fun(bool,fun(bool,bool)) ((#bit:fun(num,fun(word(1),bool)) (#NUMERAL:fun(num,num) #_0:num)) (#word1:fun(bool,word(1)) b:bool))) b:bool)
      #|VAL_WORD1 =  |- ((#=:fun(num,fun(num,bool)) (#val:fun(word(1),num) (#word1:fun(bool,word(1)) b:bool))) (#bitval:fun(bool,num) b:bool))
      #|WORD1_ODD =  |- ((#=:fun(word(1),fun(word(1),bool)) (#word1:fun(bool,word(1)) (#ODD:fun(num,bool) n:num))) (#word:fun(num,word(1)) n:num))
      #|MATCH_SEQPATTERN =  |- ((#=:fun('B,fun('B,bool)) ((#_MATCH:fun('A,fun(fun('A,fun('B,bool)),'B)) e:'A) ((#_SEQPATTERN:fun(fun('A,fun('B,bool)),fun(fun('A,fun('B,bool)),fun('A,fun('B,bool)))) c:fun('A,fun('B,bool))) cs:fun('A,fun('B,bool))))) (((#COND:fun(bool,fun('B,fun('B,'B))) (#?:fun(fun('B,bool),bool) (\y:'B. ((c:fun('A,fun('B,bool)) e:'A) y:'B)))) ((#_MATCH:fun('A,fun(fun('A,fun('B,bool)),'B)) e:'A) c:fun('A,fun('B,bool)))) ((#_MATCH:fun('A,fun(fun('A,fun('B,bool)),'B)) e:'A) cs:fun('A,fun('B,bool)))))
      #|BITMATCH_SEQPATTERN =  |- ((#=:fun('B,fun('B,bool)) ((#_BITMATCH:fun(word('N),fun(fun(num,fun('B,bool)),'B)) e:word('N)) ((#_SEQPATTERN:fun(fun(num,fun('B,bool)),fun(fun(num,fun('B,bool)),fun(num,fun('B,bool)))) c:fun(num,fun('B,bool))) cs:fun(num,fun('B,bool))))) (((#COND:fun(bool,fun('B,fun('B,'B))) (#?:fun(fun('B,bool),bool) (\y:'B. ((c:fun(num,fun('B,bool)) (#val:fun(word('N),num) e:word('N))) y:'B)))) ((#_BITMATCH:fun(word('N),fun(fun(num,fun('B,bool)),'B)) e:word('N)) c:fun(num,fun('B,bool)))) ((#_BITMATCH:fun(word('N),fun(fun(num,fun('B,bool)),'B)) e:word('N)) cs:fun(num,fun('B,bool)))))
      #|BITMATCH_SEQPATTERN2 =  |- ((#=:fun('B,fun('B,bool)) ((#_BITMATCH:fun(word('N),fun(fun(num,fun('B,bool)),'B)) e:word('N)) ((#_SEQPATTERN:fun(fun(num,fun('B,bool)),fun(fun(num,fun('B,bool)),fun(num,fun('B,bool)))) c:fun(num,fun('B,bool))) cs:fun(num,fun('B,bool))))) (((#COND:fun(bool,fun('B,fun('B,'B))) (#?:fun(fun('B,bool),bool) (\y:'B. ((c:fun(num,fun('B,bool)) (#val:fun(word('N),num) e:word('N))) y:'B)))) ((#_BITMATCH:fun(word('N),fun(fun(num,fun('B,bool)),'B)) e:word('N)) ((#_SEQPATTERN:fun(fun(num,fun('B,bool)),fun(fun(num,fun('B,bool)),fun(num,fun('B,bool)))) c:fun(num,fun('B,bool))) (#_ELSEPATTERN:fun('B,fun(num,fun('B,bool))) #ARB:'B)))) ((#_BITMATCH:fun(word('N),fun(fun(num,fun('B,bool)),'B)) e:word('N)) cs:fun(num,fun('B,bool)))))
      #|MATCH_ELSEPATTERN =  |- ((#=:fun('A,fun('A,bool)) ((#_MATCH:fun('B,fun(fun('B,fun('A,bool)),'A)) e:'B) (#_ELSEPATTERN:fun('A,fun('B,fun('A,bool))) a:'A))) a:'A)
      #|BITMATCH_ELSEPATTERN =  |- ((#=:fun('A,fun('A,bool)) ((#_BITMATCH:fun(word('N),fun(fun(num,fun('A,bool)),'A)) e:word('N)) (#_ELSEPATTERN:fun('A,fun(num,fun('A,bool))) a:'A))) a:'A)
      #|pat_extract =  |- (#forall:fun(fun(bitpat,bool),bool) (\p:bitpat. (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(bool,bool),bool) (\b:bool. ((#=:fun(bool,fun(bool,bool)) (((#pat_extract:fun(bitpat,fun(num,fun(bool,bool))) p:bitpat) i:num) b:bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) p:bitpat) n:num)) ((#=:fun(bool,fun(bool,bool)) ((#numbit:fun(num,fun(num,bool)) i:num) n:num)) b:bool)))))))))))
      #|MATCH_EQ =  |- ((#==>:fun(bool,fun(bool,bool)) ((#=:fun(fun('B,bool),fun(fun('B,bool),bool)) (r:fun('A,fun('B,bool)) e:'A)) (\y:'B. ((#=:fun('B,fun('B,bool)) x:'B) y:'B)))) ((#=:fun('B,fun('B,bool)) ((#_MATCH:fun('A,fun(fun('A,fun('B,bool)),'B)) e:'A) r:fun('A,fun('B,bool)))) x:'B))
      #|bitpat_inverts =  |- (#forall:fun(fun(bitpat,bool),bool) (\p:bitpat. (#forall:fun(fun(fun(num,'A),bool),bool) (\f:fun(num,'A). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) (((#bitpat_inverts:fun(bitpat,fun(fun(num,'A),fun('A,bool))) p:bitpat) f:fun(num,'A)) x:'A)) (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) p:bitpat) y:num)) ((#=:fun('A,fun('A,bool)) (f:fun(num,'A) y:num)) x:'A)))))))))))
      #|bitpat_down =  |- (#forall:fun(fun(fun(num,'A),bool),bool) (\f:fun(num,'A). (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun('A,fun('A,bool)) (((#bitpat_down:fun(fun('N,bool),fun(fun(num,'A),fun(num,'A))) #UNIV:fun('N,bool)) f:fun(num,'A)) n:num)) (f:fun(num,'A) ((#DIV:fun(num,fun(num,num)) n:num) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#dimindex:fun(fun('N,bool),num) #UNIV:fun('N,bool))))))))))
      #|CONSPAT_down_inverts =  |- ((#==>:fun(bool,fun(bool,bool)) (((#bitpat_inverts:fun(bitpat,fun(fun(num,'A),fun('A,bool))) p:bitpat) f:fun(num,'A)) x:'A)) (((#bitpat_inverts:fun(bitpat,fun(fun(num,'A),fun('A,bool))) ((#CONSPAT:fun(bitpat,fun(word('N),bitpat)) p:bitpat) a:word('N))) ((#bitpat_down:fun(fun('N,bool),fun(fun(num,'A),fun(num,'A))) #UNIV:fun('N,bool)) f:fun(num,'A))) x:'A))
      #|CONSPAT_word_inverts =  |- (((#bitpat_inverts:fun(bitpat,fun(fun(num,word('N)),fun(word('N),bool))) ((#CONSPAT:fun(bitpat,fun(word('N),bitpat)) p:bitpat) a:word('N))) #word:fun(num,word('N))) a:word('N))
      #|bitpat_inverts_comp =  |- ((#==>:fun(bool,fun(bool,bool)) (((#bitpat_inverts:fun(bitpat,fun(fun(num,'A),fun('A,bool))) p:bitpat) f:fun(num,'A)) x:'A)) (((#bitpat_inverts:fun(bitpat,fun(fun(num,'B),fun('B,bool))) p:bitpat) ((#o:fun(fun('A,'B),fun(fun(num,'A),fun(num,'B))) g:fun('A,'B)) f:fun(num,'A))) (g:fun('A,'B) x:'A)))
      #|CONSPAT_word1_inverts =  |- (((#bitpat_inverts:fun(bitpat,fun(fun(num,bool),fun(bool,bool))) ((#CONSPAT:fun(bitpat,fun(word(1),bitpat)) p:bitpat) (#word1:fun(bool,word(1)) b:bool))) ((#o:fun(fun(word(1),bool),fun(fun(num,word(1)),fun(num,bool))) (#bit:fun(num,fun(word(1),bool)) (#NUMERAL:fun(num,num) #_0:num))) #word:fun(num,word(1)))) b:bool)
      #|types = bitpat/0 word/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = bitpat_down bitpat_inverts pat_extract word1 CONSPAT NILPAT pat_set pat_size dest_bitpat mk_bitpat _ELSEPATTERN _BITMATCH simd16 usimd16 simd8 usimd8 simd4 usimd4 simd2 usimd2 word_jrol word_jror word_jrem word_jdiv word_jushr word_jshr word_jshl aligned word_pmul word_bytereverse word_reversefields word_clz word_ctz word_duplicate word_insert word_subword word_join word_cor word_cand word_sxfrom word_sx word_zx word_igt word_ilt word_ige word_ile word_ugt word_ult word_uge word_ule word_rol word_ror word_ishr word_ushr word_shl word_imin word_umin word_imax word_umax word_umod word_udiv word_mul word_neg word_sub word_add word_xor word_or word_and word_not bitwise2 bitwise1 irelational2 relational2 imodular modular word_oddparity word_evenparity word_popcount iword_saturate word_saturate word_INT_MAX word_INT_MIN word_UINT_MAX num_shift_add bits_of_num numbit word_sgn iword ival word val word_of_bits bits_of_word bit bitvector mk_word bitval superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 356
      #|bitmatch_conv_2^31 =  |- ((#=:fun(word(tybit1(tybit1(tybit1(tybit1(1))))),fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bool)) ((#_BITMATCH:fun(word(tybit0(tybit0(tybit0(tybit0(tybit0(1)))))),fun(fun(num,fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bool)),word(tybit1(tybit1(tybit1(tybit1(1))))))) (#word:fun(num,word(tybit0(tybit0(tybit0(tybit0(tybit0(1))))))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))))))))))))))))) ((#_SEQPATTERN:fun(fun(num,fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bool)),fun(fun(num,fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bool)),fun(num,fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bool)))) (\bm_input:num. (\bm_result:word(tybit1(tybit1(tybit1(tybit1(1))))). (#?:fun(fun(word(1),bool),bool) (\a:word(1). (#?:fun(fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bool),bool) (\b:word(tybit1(tybit1(tybit1(tybit1(1))))). ((#_UNGUARDED_PATTERN:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) ((#CONSPAT:fun(bitpat,fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bitpat)) ((#CONSPAT:fun(bitpat,fun(word(1),bitpat)) #NILPAT:bitpat) a:word(1))) b:word(tybit1(tybit1(tybit1(tybit1(1))))))) bm_input:num)) ((#=:fun(word(tybit1(tybit1(tybit1(tybit1(1))))),fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bool)) b:word(tybit1(tybit1(tybit1(tybit1(1)))))) bm_result:word(tybit1(tybit1(tybit1(tybit1(1)))))))))))))) (#_ELSEPATTERN:fun(word(tybit1(tybit1(tybit1(tybit1(1))))),fun(num,fun(word(tybit1(tybit1(tybit1(tybit1(1))))),bool))) #ARB:word(tybit1(tybit1(tybit1(tybit1(1))))))))) (#word:fun(num,word(tybit1(tybit1(tybit1(tybit1(1)))))) (#NUMERAL:fun(num,num) #_0:num)))
      #|bitmatch_conv_2^32-1 =  |- ((#=:fun(word(tybit0(tybit0(tybit0(tybit0(1))))),fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool)) ((#_BITMATCH:fun(word(tybit0(tybit0(tybit0(tybit0(tybit0(1)))))),fun(fun(num,fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool)),word(tybit0(tybit0(tybit0(tybit0(1))))))) (#word:fun(num,word(tybit0(tybit0(tybit0(tybit0(tybit0(1))))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))))))))))))))))))))))) ((#_SEQPATTERN:fun(fun(num,fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool)),fun(fun(num,fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool)),fun(num,fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool)))) (\bm_input:num. (\bm_result:word(tybit0(tybit0(tybit0(tybit0(1))))). (#?:fun(fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool),bool) (\a:word(tybit0(tybit0(tybit0(tybit0(1))))). (#?:fun(fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool),bool) (\b:word(tybit0(tybit0(tybit0(tybit0(1))))). ((#_UNGUARDED_PATTERN:fun(bool,fun(bool,bool)) ((#pat_set:fun(bitpat,fun(num,bool)) ((#CONSPAT:fun(bitpat,fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bitpat)) ((#CONSPAT:fun(bitpat,fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bitpat)) #NILPAT:bitpat) a:word(tybit0(tybit0(tybit0(tybit0(1))))))) b:word(tybit0(tybit0(tybit0(tybit0(1))))))) bm_input:num)) ((#=:fun(word(tybit0(tybit0(tybit0(tybit0(1))))),fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool)) a:word(tybit0(tybit0(tybit0(tybit0(1)))))) bm_result:word(tybit0(tybit0(tybit0(tybit0(1)))))))))))))) (#_ELSEPATTERN:fun(word(tybit0(tybit0(tybit0(tybit0(1))))),fun(num,fun(word(tybit0(tybit0(tybit0(tybit0(1))))),bool))) #ARB:word(tybit0(tybit0(tybit0(tybit0(1))))))))) (#word:fun(num,word(tybit0(tybit0(tybit0(tybit0(1)))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))))
      #|
    ),
  )
  // Keep additional parsing after the upstream counter snapshot.
  check_bitmatch_terms()
}

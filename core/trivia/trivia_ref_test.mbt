// Load-fidelity test for trivia.ml.

///|
using @testkit {sthm}

///|
test "trivia matches trivia.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  // BEGIN generated theorem list
  log.attempt("o_DEF", () => sthm(@trivia.thm("o_DEF")))
  log.attempt("I_DEF", () => sthm(@trivia.thm("I_DEF")))
  log.attempt("o_THM", () => sthm(@trivia.thm("o_THM")))
  log.attempt("o_ASSOC", () => sthm(@trivia.thm("o_ASSOC")))
  log.attempt("I_THM", () => sthm(@trivia.thm("I_THM")))
  log.attempt("I_O_ID", () => sthm(@trivia.thm("I_O_ID")))
  log.attempt("EXISTS_ONE_REP", () => sthm(@trivia.thm("EXISTS_ONE_REP")))
  log.attempt("one_tydef", () => sthm(@trivia.thm("one_tydef")))
  log.attempt("one_DEF", () => sthm(@trivia.thm("one_DEF")))
  log.attempt("one", () => sthm(@trivia.thm("one")))
  log.attempt("one_axiom", () => sthm(@trivia.thm("one_axiom")))
  log.attempt("one_INDUCT", () => sthm(@trivia.thm("one_INDUCT")))
  log.attempt("one_RECURSION", () => sthm(@trivia.thm("one_RECURSION")))
  log.attempt("one_Axiom", () => sthm(@trivia.thm("one_Axiom")))
  log.attempt("FORALL_ONE_THM", () => sthm(@trivia.thm("FORALL_ONE_THM")))
  log.attempt("EXISTS_ONE_THM", () => sthm(@trivia.thm("EXISTS_ONE_THM")))
  log.attempt("ETA_ONE", () => sthm(@trivia.thm("ETA_ONE")))
  // END generated theorem list
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).join(" ")
  })
  log.attempt("constants", () => @kernel.constants().map(c => c.0).join(" "))
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  log.attempt("inductive_type_store", () => {
    @class.inductive_type_store().val.map(p => p.0).to_array().join(" ")
  })
  inspect(
    log.contents_theory(),
    content=(
      #|o_DEF =  |- (#forall:fun(fun(fun('B,'C),bool),bool) (\f:fun('B,'C). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). ((#=:fun(fun('A,'C),fun(fun('A,'C),bool)) ((#o:fun(fun('B,'C),fun(fun('A,'B),fun('A,'C))) f:fun('B,'C)) g:fun('A,'B))) (\x:'A. (f:fun('B,'C) (g:fun('A,'B) x:'A))))))))
      #|I_DEF =  |- ((#=:fun(fun('A,'A),fun(fun('A,'A),bool)) #I:fun('A,'A)) (\x:'A. x:'A))
      #|o_THM =  |- (#forall:fun(fun(fun('B,'C),bool),bool) (\f:fun('B,'C). (#forall:fun(fun(fun('A,'B),bool),bool) (\g:fun('A,'B). (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('C,fun('C,bool)) (((#o:fun(fun('B,'C),fun(fun('A,'B),fun('A,'C))) f:fun('B,'C)) g:fun('A,'B)) x:'A)) (f:fun('B,'C) (g:fun('A,'B) x:'A)))))))))
      #|o_ASSOC =  |- (#forall:fun(fun(fun('C,'D),bool),bool) (\f:fun('C,'D). (#forall:fun(fun(fun('B,'C),bool),bool) (\g:fun('B,'C). (#forall:fun(fun(fun('A,'B),bool),bool) (\h:fun('A,'B). ((#=:fun(fun('A,'D),fun(fun('A,'D),bool)) ((#o:fun(fun('C,'D),fun(fun('A,'C),fun('A,'D))) f:fun('C,'D)) ((#o:fun(fun('B,'C),fun(fun('A,'B),fun('A,'C))) g:fun('B,'C)) h:fun('A,'B)))) ((#o:fun(fun('B,'D),fun(fun('A,'B),fun('A,'D))) ((#o:fun(fun('C,'D),fun(fun('B,'C),fun('B,'D))) f:fun('C,'D)) g:fun('B,'C))) h:fun('A,'B)))))))))
      #|I_THM =  |- (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('A,fun('A,bool)) (#I:fun('A,'A) x:'A)) x:'A)))
      #|I_O_ID =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('A,'B),fun(fun('A,'B),bool)) ((#o:fun(fun('B,'B),fun(fun('A,'B),fun('A,'B))) #I:fun('B,'B)) f:fun('A,'B))) f:fun('A,'B))) ((#=:fun(fun('A,'B),fun(fun('A,'B),bool)) ((#o:fun(fun('A,'B),fun(fun('A,'A),fun('A,'B))) f:fun('A,'B)) #I:fun('A,'A))) f:fun('A,'B)))))
      #|EXISTS_ONE_REP =  |- (#?:fun(fun(bool,bool),bool) (\b:bool. b:bool))
      #|one_tydef =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(1,bool),bool) (\a:1. ((#=:fun(1,fun(1,bool)) (#one_ABS:fun(bool,1) (#one_REP:fun(1,bool) a:1))) a:1)))) (#forall:fun(fun(bool,bool),bool) (\r:bool. ((#=:fun(bool,fun(bool,bool)) r:bool) ((#=:fun(bool,fun(bool,bool)) (#one_REP:fun(1,bool) (#one_ABS:fun(bool,1) r:bool))) r:bool)))))
      #|one_DEF =  |- ((#=:fun(1,fun(1,bool)) #one:1) (#@:fun(fun(1,bool),1) (\x:1. #T:bool)))
      #|one =  |- (#forall:fun(fun(1,bool),bool) (\v:1. ((#=:fun(1,fun(1,bool)) v:1) #one:1)))
      #|one_axiom =  |- (#forall:fun(fun(fun('A,1),bool),bool) (\f:fun('A,1). (#forall:fun(fun(fun('A,1),bool),bool) (\g:fun('A,1). ((#=:fun(fun('A,1),fun(fun('A,1),bool)) f:fun('A,1)) g:fun('A,1))))))
      #|one_INDUCT =  |- (#forall:fun(fun(fun(1,bool),bool),bool) (\P:fun(1,bool). ((#==>:fun(bool,fun(bool,bool)) (P:fun(1,bool) #one:1)) (#forall:fun(fun(1,bool),bool) (\x:1. (P:fun(1,bool) x:1))))))
      #|one_RECURSION =  |- (#forall:fun(fun('A,bool),bool) (\e:'A. (#?:fun(fun(fun(1,'A),bool),bool) (\fn_:fun(1,'A). ((#=:fun('A,fun('A,bool)) (fn_:fun(1,'A) #one:1)) e:'A)))))
      #|one_Axiom =  |- (#forall:fun(fun('A,bool),bool) (\e:'A. (#?!:fun(fun(fun(1,'A),bool),bool) (\fn_:fun(1,'A). ((#=:fun('A,fun('A,bool)) (fn_:fun(1,'A) #one:1)) e:'A)))))
      #|FORALL_ONE_THM =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(1,bool),bool) (\x:1. (P:fun(1,bool) x:1)))) (P:fun(1,bool) #one:1))
      #|EXISTS_ONE_THM =  |- ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(1,bool),bool) (\x:1. (P:fun(1,bool) x:1)))) (P:fun(1,bool) #one:1))
      #|ETA_ONE =  |- (#forall:fun(fun(fun(1,'A),bool),bool) (\f:fun(1,'A). ((#=:fun(fun(1,'A),fun(fun(1,'A),bool)) (\x:1. (f:fun(1,'A) #one:1))) f:fun(1,'A))))
      #|types = 1/0 bool/0 fun/2
      #|constants = one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 14
      #|inductive_type_store = 1 bool
      #|
    ),
  )
}

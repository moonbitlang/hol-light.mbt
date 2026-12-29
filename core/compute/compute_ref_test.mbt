// Load-fidelity and behaviour test for compute.ml.

///|
using @testkit {sthm}

///|
test "compute matches compute.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  let tm = @term_syntax.parse_term
  let ev = (name : String, s : String) => {
    log.attempt(name, () => sthm(@compute.eval_conv(tm(s))))
  }
  ev("eval_bool", "true && false || !false")
  ev("eval_cond", "if true && true { (a : A) } else { (b : A) }")
  ev("eval_let", "LET((x : Bool) => LET_END(x && !x), true)")
  ev("eval_beta", "((x : Bool) => x || false)(true)")
  ev("eval_pair", "FST((true, false)) && SND((false, true))")
  log.attempt("eval_weak", () => {
    sthm(
      @compute.weak_cbv_conv(@compute.bool_compset(()))(
        tm("((x : Bool) => x && true)(false)"),
      ),
    )
  })
  ev("eval_fail", "(p : Bool)")
  try {
    let d = @pair.new_definition(
      tm(
        "(myneg : (Bool) -> Bool)((b : Bool)) == (if b { false } else { true })",
      ),
    )
    log.attempt("add_funs", () => {
      @compute.add_funs(@list.singleton(d))
      sthm(@compute.eval_conv(tm("myneg(myneg(true))")))
    })
  } catch {
    e => fail("setup: \{e}")
  }
  log.attempt("restr", () => {
    sthm(
      @compute.restr_eval_conv(@list.singleton(tm("myneg")))(
        tm("myneg(true && false)"),
      ),
    )
  })
  inspect(
    log.contents_theory(),
    content=(
      #|eval_bool =  |- ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) #T:bool) #F:bool)) (#~:fun(bool,bool) #F:bool))) #T:bool)
      #|eval_cond =  |- ((#=:fun('A,fun('A,bool)) (((#COND:fun(bool,fun('A,fun('A,'A))) ((#/\:fun(bool,fun(bool,bool)) #T:bool) #T:bool)) a:'A) b:'A)) a:'A)
      #|eval_let =  |- ((#=:fun(bool,fun(bool,bool)) ((#LET:fun(fun(bool,bool),fun(bool,bool)) (\x:bool. (#LET_END:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) x:bool) (#~:fun(bool,bool) x:bool))))) #T:bool)) (#LET_END:fun(bool,bool) #F:bool))
      #|eval_beta =  |- ((#=:fun(bool,fun(bool,bool)) ((\x:bool. ((#\/:fun(bool,fun(bool,bool)) x:bool) #F:bool)) #T:bool)) #T:bool)
      #|eval_pair =  |- ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FST:fun(prod(bool,bool),bool) ((#,:fun(bool,fun(bool,prod(bool,bool))) #T:bool) #F:bool))) (#SND:fun(prod(bool,bool),bool) ((#,:fun(bool,fun(bool,prod(bool,bool))) #F:bool) #T:bool)))) ((#/\:fun(bool,fun(bool,bool)) (#FST:fun(prod(bool,bool),bool) ((#,:fun(bool,fun(bool,prod(bool,bool))) #T:bool) #F:bool))) (#SND:fun(prod(bool,bool),bool) ((#,:fun(bool,fun(bool,prod(bool,bool))) #F:bool) #T:bool))))
      #|eval_weak =  |- ((#=:fun(bool,fun(bool,bool)) ((\x:bool. ((#/\:fun(bool,fun(bool,bool)) x:bool) #T:bool)) #F:bool)) #F:bool)
      #|eval_fail =  |- ((#=:fun(bool,fun(bool,bool)) p:bool) p:bool)
      #|add_funs =  |- ((#=:fun(bool,fun(bool,bool)) (#myneg:fun(bool,bool) (#myneg:fun(bool,bool) #T:bool))) #T:bool)
      #|restr =  |- ((#=:fun(bool,fun(bool,bool)) (#myneg:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) #T:bool) #F:bool))) (#myneg:fun(bool,bool) #F:bool))
      #|
    ),
  )
}

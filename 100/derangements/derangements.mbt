// Translated from upstream 100/derangements.ml; edit this file directly.

///|
/// PAIR_BETA_THM
fn step_1() -> Unit raise {
  pair_beta_thm_c.set(@pair.gen_beta_conv(@term_syntax.parse_term("GABS((f : ((_, _)) -> _) => ∀ x : _, ∀ y : _, GEQ(f((x, y)), (P : (_, _) -> _)(x, y)), ((a : _), (b : _)))")))
}

///|
let pair_beta_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIR_BETA_THM")

///|
/// `PAIR_BETA_THM`
pub fn pair_beta_thm() -> @kernel.Thm {
  pair_beta_thm_c.get()
}

///|
/// domain
fn step_2() -> Unit raise {
  domain_c.set(@pair.new_definition(@term_syntax.parse_term("(domain : (((_, _)) -> Bool, _) -> Bool)((r : ((_, _)) -> Bool)) == {(x : _) | ∃ y : _, r((x, y))}")))
}

///|
let domain_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("domain")

///|
/// `domain`
pub fn domain() -> @kernel.Thm {
  domain_c.get()
}

///|
/// range
fn step_3() -> Unit raise {
  range_c.set(@pair.new_definition(@term_syntax.parse_term("(range : (((_, _)) -> Bool, _) -> Bool)((r : ((_, _)) -> Bool)) == {(y : _) | ∃ x : _, r((x, y))}")))
}

///|
let range_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("range")

///|
/// `range`
pub fn range() -> @kernel.Thm {
  range_c.get()
}

///|
/// 100/derangements.ml:25
fn step_4() -> Unit raise {
  @printer.parse_as_infix("%", (26L, "right"))
}

///|
/// compose
fn step_5() -> Unit raise {
  compose_c.set(@pair.new_definition(@term_syntax.parse_term("(op_pct : (((_, _)) -> Bool, ((_, _)) -> Bool, (_, _)) -> Bool)((r : ((_, _)) -> Bool), (s : ((_, _)) -> Bool), ((x : _), (y : _))) == (∃ z : _, r((x, z)) && s((z, y)))")))
}

///|
let compose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("compose")

///|
/// `compose`
pub fn compose() -> @kernel.Thm {
  compose_c.get()
}

///|
/// id
fn step_6() -> Unit raise {
  id_c.set(@pair.new_definition(@term_syntax.parse_term("(id : ((_) -> Bool, (_, _)) -> Bool)((s : (_) -> Bool), ((x : _), (y : _))) == (IN(x, s) && x == y)")))
}

///|
let id_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("id")

///|
/// `id`
pub fn id() -> @kernel.Thm {
  id_c.get()
}

///|
/// converse
fn step_7() -> Unit raise {
  converse_c.set(@pair.new_definition(@term_syntax.parse_term("(converse : (((_, _)) -> _, (_, _)) -> _)((r : ((_, _)) -> _), ((x : _), (y : _))) == r((y, x))")))
}

///|
let converse_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("converse")

///|
/// `converse`
pub fn converse() -> @kernel.Thm {
  converse_c.get()
}

///|
/// swap
fn step_8() -> Unit raise {
  swap_c.set(@pair.new_definition(@term_syntax.parse_term("(swap : ((_, _), (_, _)) -> Bool)(((a : _), (b : _)), ((x : _), (y : _))) == (x == a && y == b || x == b && y == a)")))
}

///|
let swap_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("swap")

///|
/// `swap`
pub fn swap() -> @kernel.Thm {
  swap_c.get()
}

///|
/// 100/derangements.ml:55
fn step_9() -> Unit raise {
  @printer.parse_as_infix("pairsup", (12L, "right"))
}

///|
/// pairsup
fn step_10() -> Unit raise {
  pairsup_c.set(@pair.new_definition(@term_syntax.parse_term("(pairsup : (((_, _)) -> Bool, ((_) -> Bool, (_) -> Bool)) -> Bool)((r : ((_, _)) -> Bool), ((s : (_) -> Bool), (t : (_) -> Bool))) == (op_pct(r, converse(r)) == id(s) && op_pct(converse(r), r) == id(t))")))
}

///|
let pairsup_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pairsup")

///|
/// `pairsup`
pub fn pairsup() -> @kernel.Thm {
  pairsup_c.get()
}

///|
/// 100/derangements.ml:64
fn step_11() -> Unit raise {
  @printer.parse_as_infix("permutes", (12L, "right"))
}

///|
/// permutes
fn step_12() -> Unit raise {
  permutes_c.set(@pair.new_definition(@term_syntax.parse_term("(permutes : (((_, _)) -> Bool, (_) -> Bool) -> Bool)((r : ((_, _)) -> Bool), (s : (_) -> Bool)) == pairsup(r, (s, s))")))
}

///|
let permutes_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("permutes")

///|
/// `permutes`
pub fn permutes() -> @kernel.Thm {
  permutes_c.get()
}

///|
/// 100/derangements.ml:73
fn step_13() -> Unit raise {
  @printer.parse_as_infix("deranges", (12L, "right"))
}

///|
/// deranges
fn step_14() -> Unit raise {
  deranges_c.set(@pair.new_definition(@term_syntax.parse_term("(deranges : (((_, _)) -> Bool, (_) -> Bool) -> Bool)((r : ((_, _)) -> Bool), (s : (_) -> Bool)) == (permutes(r, s) && (∀ x : _, !r((x, x))))")))
}

///|
let deranges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("deranges")

///|
/// `deranges`
pub fn deranges() -> @kernel.Thm {
  deranges_c.get()
}

///|
/// REL_TAC
fn step_15() -> Unit raise {
  let t26 = @meson.asm_meson_tac(@list.List([]))
  let t25 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x24 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s16 = @tactics.subst_all_tac(x15)
        fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s16(x17)
        }
      })(@equal.sym(x18))
    })(((x23 : @kernel.Thm) => @lib.check(fn(x22 : @kernel.Thm) -> Bool raise {
      (fn(x20 : @kernel.Term) -> Bool raise {
        (fn(x19 : @kernel.Term) -> Bool raise {
          @kernel.is_var(x19)
        })(@equal.rhs(x20))
      })((fn(x21 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x21)
      })(x22))
    }, x23))(x24))
  }))
  let t14 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s6 = @tactics.subst_all_tac(x5)
      fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s6(x7)
      }
    })(((x12 : @kernel.Thm) => @lib.check(fn(x11 : @kernel.Thm) -> Bool raise {
      (fn(x9 : @kernel.Term) -> Bool raise {
        (fn(x8 : @kernel.Term) -> Bool raise {
          @kernel.is_var(x8)
        })(@equal.lhs(x9))
      })((fn(x10 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x10)
      })(x11))
    }, x12))(x13))
  }))
  let t4 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.strip_tac, @tactics.eq_tac))
  let t3 = @simp.rewrite_tac(@list.List([@sets.in_(), @sets.empty(), @sets.insert(), @sets.delete(), @sets.union(), @sets.in_elim_thm(), @pair.pair_eq(), id(), converse(), swap()]))
  let t2 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @pair.forall_pair_thm(), @pair.exists_pair_thm(), pair_beta_thm(), permutes(), pairsup(), domain(), range(), compose(), id(), converse(), swap(), deranges(), @sets.in_insert(), @sets.in_delete(), @sets.not_in_empty(), @sets.in_elim_thm()]))
  rel_tac_c.set(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }), t2), t3), t4), t14), t25), t26))
}

///|
let rel_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("REL_TAC")

///|
/// `REL_TAC`
pub fn rel_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (rel_tac_c.get())(x)
}

///|
/// `REL_RULE`
pub fn rel_rule(x27 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x27
  @tactics.prove(tm, rel_tac)
}

///|
/// CONVERSE_COMPOSE
fn step_16() -> Unit raise {
  converse_compose_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : ((_, _)) -> Bool, ∀ s : ((_, _)) -> Bool, converse(op_pct(r, s)) == op_pct(converse(s), converse(r))"), rel_tac))
}

///|
let converse_compose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONVERSE_COMPOSE")

///|
/// `CONVERSE_COMPOSE`
pub fn converse_compose() -> @kernel.Thm {
  converse_compose_c.get()
}

///|
/// CONVERSE_CONVERSE
fn step_17() -> Unit raise {
  converse_converse_c.set(@tactics.prove(@term_syntax.parse_term("∀ r : ((_, _)) -> _, converse(converse(r)) == r"), rel_tac))
}

///|
let converse_converse_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONVERSE_CONVERSE")

///|
/// `CONVERSE_CONVERSE`
pub fn converse_converse() -> @kernel.Thm {
  converse_converse_c.get()
}

///|
/// PAIRSUP_EXPLICIT
fn step_18() -> Unit raise {
  pairsup_explicit_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, pairsup(p, (s, t)) == ((∀ x : _, ∀ y : _, p((x, y)) → IN(x, s) && IN(y, t)) && (∀ x : _, IN(x, s) → existsunique((y : _) => IN(y, t) && p((x, y)))) && (∀ y : _, IN(y, t) → existsunique((x : _) => IN(x, s) && p((x, y)))))"), rel_tac))
}

///|
let pairsup_explicit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_EXPLICIT")

///|
/// `PAIRSUP_EXPLICIT`
pub fn pairsup_explicit() -> @kernel.Thm {
  pairsup_explicit_c.get()
}

///|
/// PERMUTES_EXPLICIT
fn step_19() -> Unit raise {
  permutes_explicit_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, permutes(p, s) == ((∀ x : _, ∀ y : _, p((x, y)) → IN(x, s) && IN(y, s)) && (∀ x : _, IN(x, s) → existsunique((y : _) => IN(y, s) && p((x, y)))) && (∀ y : _, IN(y, s) → existsunique((x : _) => IN(x, s) && p((x, y)))))"), rel_tac))
}

///|
let permutes_explicit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_EXPLICIT")

///|
/// `PERMUTES_EXPLICIT`
pub fn permutes_explicit() -> @kernel.Thm {
  permutes_explicit_c.get()
}

///|
/// PAIRSUP_DOMRAN
fn step_20() -> Unit raise {
  pairsup_domran_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, pairsup(p, (s, t)) → domain(p) == s && range(p) == t"), rel_tac))
}

///|
let pairsup_domran_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_DOMRAN")

///|
/// `PAIRSUP_DOMRAN`
pub fn pairsup_domran() -> @kernel.Thm {
  pairsup_domran_c.get()
}

///|
/// PERMUTES_DOMRAN
fn step_21() -> Unit raise {
  permutes_domran_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, permutes(p, s) → domain(p) == s && range(p) == s"), rel_tac))
}

///|
let permutes_domran_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_DOMRAN")

///|
/// `PERMUTES_DOMRAN`
pub fn permutes_domran() -> @kernel.Thm {
  permutes_domran_c.get()
}

///|
/// PAIRSUP_FUNCTIONAL
fn step_22() -> Unit raise {
  pairsup_functional_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, pairsup(p, (s, t)) → (∀ x : _, ∀ y : _, ∀ y' : _, p((x, y)) && p((x, y')) → y == y')"), rel_tac))
}

///|
let pairsup_functional_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_FUNCTIONAL")

///|
/// `PAIRSUP_FUNCTIONAL`
pub fn pairsup_functional() -> @kernel.Thm {
  pairsup_functional_c.get()
}

///|
/// PERMUTES_FUNCTIONAL
fn step_23() -> Unit raise {
  permutes_functional_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, permutes(p, s) → (∀ x : _, ∀ y : _, ∀ y' : _, p((x, y)) && p((x, y')) → y == y')"), rel_tac))
}

///|
let permutes_functional_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_FUNCTIONAL")

///|
/// `PERMUTES_FUNCTIONAL`
pub fn permutes_functional() -> @kernel.Thm {
  permutes_functional_c.get()
}

///|
/// PAIRSUP_COFUNCTIONAL
fn step_24() -> Unit raise {
  pairsup_cofunctional_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, pairsup(p, (s, t)) → (∀ x : _, ∀ x' : _, ∀ y : _, p((x, y)) && p((x', y)) → x == x')"), rel_tac))
}

///|
let pairsup_cofunctional_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_COFUNCTIONAL")

///|
/// `PAIRSUP_COFUNCTIONAL`
pub fn pairsup_cofunctional() -> @kernel.Thm {
  pairsup_cofunctional_c.get()
}

///|
/// PERMUTES_COFUNCTIONAL
fn step_25() -> Unit raise {
  permutes_cofunctional_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, permutes(p, s) → (∀ x : _, ∀ x' : _, ∀ y : _, p((x, y)) && p((x', y)) → x == x')"), rel_tac))
}

///|
let permutes_cofunctional_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_COFUNCTIONAL")

///|
/// `PERMUTES_COFUNCTIONAL`
pub fn permutes_cofunctional() -> @kernel.Thm {
  permutes_cofunctional_c.get()
}

///|
/// PAIRSUP_ID
fn step_26() -> Unit raise {
  pairsup_id_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, pairsup(id(s), (s, s))"), rel_tac))
}

///|
let pairsup_id_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_ID")

///|
/// `PAIRSUP_ID`
pub fn pairsup_id() -> @kernel.Thm {
  pairsup_id_c.get()
}

///|
/// PERMUTES_ID
fn step_27() -> Unit raise {
  permutes_id_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, permutes(id(s), s)"), rel_tac))
}

///|
let permutes_id_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_ID")

///|
/// `PERMUTES_ID`
pub fn permutes_id() -> @kernel.Thm {
  permutes_id_c.get()
}

///|
/// PAIRSUP_CONVERSE
fn step_28() -> Unit raise {
  pairsup_converse_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, pairsup(p, (s, t)) → pairsup(converse(p), (t, s))"), rel_tac))
}

///|
let pairsup_converse_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_CONVERSE")

///|
/// `PAIRSUP_CONVERSE`
pub fn pairsup_converse() -> @kernel.Thm {
  pairsup_converse_c.get()
}

///|
/// PERMUTES_CONVERSE
fn step_29() -> Unit raise {
  permutes_converse_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, permutes(p, s) → permutes(converse(p), s)"), rel_tac))
}

///|
let permutes_converse_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_CONVERSE")

///|
/// `PERMUTES_CONVERSE`
pub fn permutes_converse() -> @kernel.Thm {
  permutes_converse_c.get()
}

///|
/// PAIRSUP_COMPOSE
fn step_30() -> Unit raise {
  pairsup_compose_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ p' : ((_, _)) -> Bool, ∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ u : (_) -> Bool, pairsup(p, (s, t)) && pairsup(p', (t, u)) → pairsup(op_pct(p, p'), (s, u))"), rel_tac))
}

///|
let pairsup_compose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_COMPOSE")

///|
/// `PAIRSUP_COMPOSE`
pub fn pairsup_compose() -> @kernel.Thm {
  pairsup_compose_c.get()
}

///|
/// PERMUTES_COMPOSE
fn step_31() -> Unit raise {
  permutes_compose_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ p' : ((_, _)) -> Bool, ∀ s : (_) -> Bool, permutes(p, s) && permutes(p', s) → permutes(op_pct(p, p'), s)"), rel_tac))
}

///|
let permutes_compose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_COMPOSE")

///|
/// `PERMUTES_COMPOSE`
pub fn permutes_compose() -> @kernel.Thm {
  permutes_compose_c.get()
}

///|
/// PERMUTES_SWAP
fn step_32() -> Unit raise {
  permutes_swap_c.set(@tactics.prove(@term_syntax.parse_term("permutes(swap(((a : _), (b : _))), {a, b})"), rel_tac))
}

///|
let permutes_swap_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PERMUTES_SWAP")

///|
/// `PERMUTES_SWAP`
pub fn permutes_swap() -> @kernel.Thm {
  permutes_swap_c.get()
}

///|
/// PAIRSUP_EMPTY
fn step_33() -> Unit raise {
  pairsup_empty_c.set(@tactics.prove(@term_syntax.parse_term("pairsup((p : ((_, _)) -> Bool), ({}, {})) == (p == {})"), rel_tac))
}

///|
let pairsup_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_EMPTY")

///|
/// `PAIRSUP_EMPTY`
pub fn pairsup_empty() -> @kernel.Thm {
  pairsup_empty_c.get()
}

///|
/// PAIRSUP_INSERT
fn step_34() -> Unit raise {
  let t56 = @tactics.pop_assum_list(fn(x55 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x51 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s52 = @tactics.mp_tac(x51)
      fn(x53 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s52(x53)
      }
    })(((x54 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x54))(x55))
  })
  let t50 = @tactics.exists_tac(@term_syntax.parse_term("DELETE((p : ((A, B)) -> Bool), ((x : A), (y : B)))"))
  let t49 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : B)"))
  let t48 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t47 = @list.List([@tactics.then_tac(@tactics.pop_assum_list(fn(x46 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s43 = @tactics.mp_tac(x42)
      fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s43(x44)
      }
    })(((x45 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x45))(x46))
  }), rel_tac), @tactics.all_tac])
  let t41 = @tactics.subgoal_then(@term_syntax.parse_term("∃ y : B, IN(y, (t : (B) -> Bool)) && (p : ((A, B)) -> Bool)(((x : A), y))"), fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s39 = @tactics.mp_tac(x38)
    fn(x40 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s39(x40)
    }
  })
  let t36 = @tactics.repeat_tac(@tactics.pop_assum(fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s34 = @tactics.mp_tac(x33)
    fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s34(x35)
    }
  }))
  let t32 = @tactics.first_x_assum(fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s30 = @tactics.subst_all_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })
  let t37 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t32), t36), rel_tac)])
  let t28 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("IN((x : _), (s : (_) -> Bool)) → INSERT(x, s) == s"))]))
  let t57 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @class.cond_cases_tac), t28), @tactics.eq_tac), t37), @tactics.disch_tac), t41), t47), t48), t49), @tactics.strip_tac), t50), t56), rel_tac)
  pairsup_insert_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : A, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ p : ((A, B)) -> Bool, pairsup(p, (INSERT(x, s), t)) == (if IN(x, s) { pairsup(p, (s, t)) } else { ∃ y : B, ∃ q : ((A, B)) -> Bool, IN(y, t) && p == INSERT((x, y), q) && pairsup(q, (s, DELETE(t, y))) })"), t57))
}

///|
let pairsup_insert_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PAIRSUP_INSERT")

///|
/// `PAIRSUP_INSERT`
pub fn pairsup_insert() -> @kernel.Thm {
  pairsup_insert_c.get()
}

///|
/// NUMBER_OF_PAIRINGS
fn step_35() -> Unit raise {
  let t60 = @sets.set_tac(@list.List([]))
  let t59 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @sets.in_unions(), @sets.in_image()]))
  let t61 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @simp.gen_rewrite_tac(fn(x58 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x58
  }, @list.List([@sets.extension()]))), t59), t60)
  let lemma = @tactics.prove(@term_syntax.parse_term("{(p : ((_, _)) -> Bool) | ∃ y : _, IN(y, (t : (_) -> Bool)) && (A : (_, ((_, _)) -> Bool) -> Bool)(y, p)} == UNIONS({{(p : ((_, _)) -> Bool) | A((y : _), p)} | IN(y, t)}) && {(p : ((_, _)) -> Bool) | ∃ q : ((_, _)) -> Bool, p == INSERT(((a : _), (y : _)), q) && A(y, q)} == IMAGE((q : ((_, _)) -> Bool) => INSERT((a, y), q), {(q : ((_, _)) -> Bool) | A(y, q)})"), t61)
  let t96 = @tactics.repeat_tac(@tactics.pop_assum(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s94 = @tactics.mp_tac(x93)
    fn(x95 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s94(x95)
    }
  }))
  let t92 = @simp.rewrite_tac(@list.List([@sets.in_inter(), @sets.in_image(), @sets.not_in_empty()]))
  let t91 = @simp.gen_rewrite_tac(fn(x90 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x90
  }, @list.List([@sets.extension()]))
  let t89 = @simp.rewrite_tac(@list.List([@sets.disjoint()]))
  let t97 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t89), t91), t92), t96), rel_tac)
  let t88 = @tactics.repeat_tac(@tactics.pop_assum(fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s86 = @tactics.mp_tac(x85)
    fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s86(x87)
    }
  }))
  let t84 = @simp.asm_simp_tac(@list.List([]))
  let t83 = @tactics.match_mp_tac(@sets.has_size_image_inj())
  let t98 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t83), t84), t88), rel_tac)
  let t99 = @list.List([@simp.asm_rewrite_tac(@list.List([@sets.has_size_suc()])), t98, t97])
  let t82 = @tactics.repeat_tac(@tactics.conj_tac)
  let t81 = @tactics.match_mp_tac(@sets.has_size_unions())
  let t80 = @simp.asm_rewrite_tac(@list.List([pairsup_insert(), @theorems.right_exists_and_thm(), lemma, @arith.fact()]))
  let t79 = @tactics.first_x_assum(fn(x76 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s77 = @tactics.subst_all_tac(x76)
    fn(x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s77(x78)
    }
  })
  let t75 = @tactics.repeat_tac(@tactics.strip_tac)
  let t74 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s72 = @tactics.mp_tac(x71)
    fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s72(x73)
    }
  }, @tactics.strip_assume_tac))
  let t70 = @simp.rewrite_tac(@list.List([@sets.has_size_suc()]))
  let t69 = @simp.gen_rewrite_tac((x68 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x65 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s66 = @equal.land_conv(x65)
    fn(x67 : @kernel.Term) -> @kernel.Thm raise {
      s66(x67)
    }
  }, x68), @list.List([@sets.has_size_clauses()]))
  let t63 = @simp.simp_tac(@list.List([@sets.has_size(), @sets.card_clauses(), @sets.finite_rules(), @sets.not_in_empty(), @calc_num.arith(), @arith.fact()]))
  let t62 = @simp.simp_tac(@list.List([pairsup_empty(), @sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _)} == {a}"))]))
  let t64 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size_clauses()])), t62), t63), @tactics.all_tac])
  let t100 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@nums.induct_tac, @tactics.repeat_tac(@tactics.gen_tac)), t64), t69), t70), t74), t75), t79), t80), t81), t82), t99)
  number_of_pairings_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, HAS_SIZE(s, n) && HAS_SIZE(t, n) → HAS_SIZE({(p : ((A, B)) -> Bool) | pairsup(p, (s, t))}, FACT(n))"), t100))
}

///|
let number_of_pairings_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUMBER_OF_PAIRINGS")

///|
/// `NUMBER_OF_PAIRINGS`
pub fn number_of_pairings() -> @kernel.Thm {
  number_of_pairings_c.get()
}

///|
/// NUMBER_OF_PERMUTATIONS
fn step_36() -> Unit raise {
  let t101 = @simp.simp_tac(@list.List([permutes(), number_of_pairings()]))
  number_of_permutations_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, ∀ n : Num, HAS_SIZE(s, n) → HAS_SIZE({(p : ((_, _)) -> Bool) | permutes(p, s)}, FACT(n))"), t101))
}

///|
let number_of_permutations_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUMBER_OF_PERMUTATIONS")

///|
/// `NUMBER_OF_PERMUTATIONS`
pub fn number_of_permutations() -> @kernel.Thm {
  number_of_permutations_c.get()
}

///|
/// derangements
fn step_37() -> Unit raise {
  derangements_c.set(@define.define_(@term_syntax.parse_term("(derangements : (Num) -> Num)(0) == 1 && derangements(1) == 0 && derangements((n : Num) + 2) == (n + 1) * (derangements(n) + derangements(n + 1))")))
}

///|
let derangements_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("derangements")

///|
/// `derangements`
pub fn derangements() -> @kernel.Thm {
  derangements_c.get()
}

///|
/// DERANGEMENT_INDUCT
fn step_38() -> Unit raise {
  let t106 = @simp.asm_simp_tac(@list.List([@calc_num.arith()]))
  let t105 = @simp.asm_simp_tac(@list.List([@arith.add1(), @equal.gsym(@arith.add_assoc())]))
  let t104 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (P : (Num) -> Bool)(n) && P(n + 1)"), fn(x102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x102
    @meson.meson_tac(@list.List([th]))
  })
  let t107 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t104), @nums.induct_tac), t105), t106)
  derangement_induct_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, P(0) && P(1) && (∀ n : Num, P(n) && P(n + 1) → P(n + 2)) → (∀ n : Num, P(n))"), t107))
}

///|
let derangement_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERANGEMENT_INDUCT")

///|
/// `DERANGEMENT_INDUCT`
pub fn derangement_induct() -> @kernel.Thm {
  derangement_induct_c.get()
}

///|
/// DERANGEMENT_ADD2
fn step_39() -> Unit raise {
  derangement_add2_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, ∀ x : _, ∀ y : _, deranges(p, s) && !IN(x, s) && !IN(y, s) && !(x == y) → deranges(INSERT((x, y), INSERT((y, x), p)), INSERT(x, INSERT(y, s)))"), rel_tac))
}

///|
let derangement_add2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERANGEMENT_ADD2")

///|
/// `DERANGEMENT_ADD2`
pub fn derangement_add2() -> @kernel.Thm {
  derangement_add2_c.get()
}

///|
/// DERANGEMENT_ADD1
fn step_40() -> Unit raise {
  derangement_add1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, ∀ s : (_) -> Bool, ∀ y : _, ∀ x : _, deranges(p, s) && !IN(y, s) && p((x, (z : _))) → deranges(INSERT((x, y), INSERT((y, z), DELETE(p, (x, z)))), INSERT(y, s))"), rel_tac))
}

///|
let derangement_add1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERANGEMENT_ADD1")

///|
/// `DERANGEMENT_ADD1`
pub fn derangement_add1() -> @kernel.Thm {
  derangement_add1_c.get()
}

///|
/// DERANGEMENT_EMPTY
fn step_41() -> Unit raise {
  derangement_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : ((_, _)) -> Bool, deranges(p, {}) == (p == {})"), rel_tac))
}

///|
let derangement_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERANGEMENT_EMPTY")

///|
/// `DERANGEMENT_EMPTY`
pub fn derangement_empty() -> @kernel.Thm {
  derangement_empty_c.get()
}

///|
/// DERANGEMENT_SING
fn step_42() -> Unit raise {
  derangement_sing_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ p : ((_, _)) -> Bool, !deranges(p, {x})"), rel_tac))
}

///|
let derangement_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERANGEMENT_SING")

///|
/// `DERANGEMENT_SING`
pub fn derangement_sing() -> @kernel.Thm {
  derangement_sing_c.get()
}

///|
/// NUMBER_OF_DERANGEMENTS
fn step_43() -> Unit raise {
  let t440 = @tactics.repeat_tac(@tactics.pop_assum(fn(x437 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s438 = @tactics.mp_tac(x437)
    fn(x439 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s438(x439)
    }
  }))
  let t436 = @list.List([@tactics.first_x_assum(fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s434 = @tactics.subst_all_tac(x433)
    fn(x435 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s434(x435)
    }
  }), @tactics.all_tac])
  let t432 = @class.asm_cases_tac(@term_syntax.parse_term("(y : A) == (z : A)"))
  let t430 = @tactics.repeat_tac(@tactics.pop_assum(fn(x427 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s428 = @tactics.mp_tac(x427)
    fn(x429 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s428(x429)
    }
  }))
  let t431 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x424 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s425 = @tactics.subst_all_tac(x424)
    fn(x426 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s425(x426)
    }
  }), t430), rel_tac), @tactics.all_tac])
  let t423 = @simp.asm_rewrite_tac(@list.List([]))
  let t422 = @class.asm_cases_tac(@term_syntax.parse_term("(w : A) == (y : A)"))
  let t421 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s419 = @tactics.mp_tac(x418)
    fn(x420 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s419(x420)
    }
  })), rel_tac), @tactics.all_tac])
  let t417 = @simp.asm_rewrite_tac(@list.List([]))
  let t416 = @class.asm_cases_tac(@term_syntax.parse_term("(w : A) == (z : A)"))
  let t415 = @tactics.first_x_assum(fn(x414 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(@equal.sym(x414))
  })
  let t412 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t411 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x408 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s409 = @tactics.mp_tac(x408)
    fn(x410 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s409(x410)
    }
  })), rel_tac), @tactics.all_tac])
  let t407 = @tactics.subgoal_then(@term_syntax.parse_term("IN((w : A), (s : (A) -> Bool))"), @tactics.strip_assume_tac)
  let t405 = @tactics.repeat_tac(@tactics.pop_assum(fn(x402 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s403 = @tactics.mp_tac(x402)
    fn(x404 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s403(x404)
    }
  }))
  let t401 = @tactics.conv_tac(@class.select_conv)
  let t406 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x400 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x397 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s398 = @tactics.subst1_tac(x397)
      fn(x399 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s398(x399)
      }
    })(@equal.sym(x400))
  })), t401), t405), rel_tac), @tactics.all_tac])
  let t396 = @tactics.subgoal_then(@term_syntax.parse_term("(q : ((A, A)) -> Bool)(((x : A), (w : A)))"), @tactics.strip_assume_tac)
  let t395 = @simp.abbrev_tac(@term_syntax.parse_term("(w : A) == select((w : A) => (q : ((A, A)) -> Bool)(((x : A), w)))"))
  let t394 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s392 = @tactics.mp_tac(x391)
    fn(x393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s392(x393)
    }
  }, @tactics.strip_assume_tac))
  let t390 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t389 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (c && d && a && b)"))]))
  let t388 = @simp.rewrite_tac(@list.List([pair_beta_thm(), @sets.in_elim_thm(), @pair.pair_eq()]))
  let t386 = @term_syntax.parse_term("(q : ((A, A)) -> Bool)")
  let t387 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(z : A)"), t386]))
  let t385 = @simp.rewrite_tac(@list.List([@sets.in_image(), @pair.exists_pair_thm(), @class.not_exists_thm()]))
  let t384 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t383 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (c && d && a && b)"))]))
  let t382 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), pair_beta_thm(), @pair.pair_eq()]))
  let t380 = @term_syntax.parse_term("(p : ((A, A)) -> Bool)")
  let t381 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : A)"), t380]))
  let t379 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm()]))
  let t378 = @simp.rewrite_tac(@list.List([@sets.forall_in_image()]))
  let t377 = @simp.rewrite_tac(@list.List([@sets.not_in_empty(), @sets.in_inter(), @class.taut(@term_syntax.parse_term("!((a : Bool) && (b : Bool)) == (a → !b)"))]))
  let t376 = @simp.gen_rewrite_tac(fn(x375 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x375
  }, @list.List([@sets.extension()]))
  let t441 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.disjoint()])), t376), t377), t378), t379), t381), t382), t383), t384), @tactics.strip_tac), t385), t387), t388), t389), t390), t394), t395), t396), t406), t407), t411), t412), t415), t416), t417), t421), t422), t423), t431), t432), t436), t440), rel_tac)
  let t374 = @simp.asm_rewrite_tac(@list.List([@sets.in_delete()]))
  let t373 = @simp.asm_simp_tac(@list.List([@sets.card_delete(), @sets.card_clauses(), @sets.finite_delete()]))
  let t372 = @simp.asm_simp_tac(@list.List([@sets.has_size(), @sets.finite_insert(), @sets.finite_delete()]))
  let t371 = @tactics.undisch_tac(@term_syntax.parse_term("HAS_SIZE((s : (A) -> Bool), (n : Num) + 1)"))
  let t370 = @simp.asm_rewrite_tac(@list.List([]))
  let t369 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t368 = @tactics.repeat_tac(@tactics.strip_tac)
  let t367 = @simp.asm_rewrite_tac(@list.List([]))
  let t366 = @tactics.match_mp_tac(@sets.has_size_product_dependent())
  let t364 = @tactics.repeat_tac(@tactics.pop_assum(fn(x361 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s362 = @tactics.mp_tac(x361)
    fn(x363 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s362(x363)
    }
  }))
  let t358 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("INSERT((a : _), INSERT((b : _), (s : (_) -> Bool))) == INSERT(a, INSERT(b, (t : (_) -> Bool))) → !IN(a, s) && !IN(a, t) && !IN(b, s) && !IN(b, t) → s == t")))
  let t360 = @tactics.disch_then(fn(x359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s356 = @tactics.mp_tac(x355)
      fn(x357 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s356(x357)
      }
    })(t358(x359))
  })
  let t352 = @tactics.repeat_tac(@tactics.pop_assum(fn(x349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s350 = @tactics.mp_tac(x349)
    fn(x351 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s350(x351)
    }
  }))
  let t348 = @simp.rewrite_tac(@list.List([@sets.insert(), @sets.delete(), @sets.in_elim_thm(), pair_beta_thm(), @pair.pair_eq()]))
  let t345 = @term_syntax.parse_term("((y : A), (z : A))")
  let t353 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x347 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s341 = @tactics.mp_tac(x340)
      fn(x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s341(x342)
      }
    })((fn(x346 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x343 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x344 : @kernel.Term) -> @kernel.Thm raise {
          @equal.ap_thm(x343, x344)
        }
      })(x346)(t345)
    })(x347))
  }), t348), t352), rel_tac)
  let t354 = @list.List([@tactics.first_x_assum(fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s338 = @tactics.subst_all_tac(x337)
    fn(x339 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s338(x339)
    }
  }), t353])
  let t336 = @simp.asm_rewrite_tac(@list.List([]))
  let t335 = @class.asm_cases_tac(@term_syntax.parse_term("(z' : A) == (z : A)"))
  let t334 = @tactics.disch_then(fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s331 = @tactics.subst_all_tac(x330)
      fn(x332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s331(x332)
      }
    })(@equal.sym(x333))
  })
  let t329 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b → a → c)"))]))
  let t327 = @tactics.repeat_tac(@tactics.pop_assum(fn(x324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s325 = @tactics.mp_tac(x324)
    fn(x326 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s325(x326)
    }
  }))
  let t323 = @simp.rewrite_tac(@list.List([@sets.insert(), @sets.delete(), @sets.in_elim_thm(), pair_beta_thm(), @pair.pair_eq()]))
  let t320 = @term_syntax.parse_term("((x : A), (y : A))")
  let t328 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x315 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s316 = @tactics.mp_tac(x315)
      fn(x317 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s316(x317)
      }
    })((fn(x321 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x318 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x319 : @kernel.Term) -> @kernel.Thm raise {
          @equal.ap_thm(x318, x319)
        }
      })(x321)(t320)
    })(x322))
  }), t323), t327), rel_tac), @tactics.all_tac])
  let t314 = @tactics.disch_then(fn(x311 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x311
    let t313 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b"))), @tactics.conj_tac), t313)
  })
  let t310 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s308 = @tactics.mp_tac(x307)
    fn(x309 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s308(x309)
    }
  })), rel_tac), @tactics.all_tac])
  let t306 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : A), (s : (A) -> Bool)) && IN((z' : A), s)"), @tactics.strip_assume_tac)
  let t305 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x304 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.all_tac
    })(@equal.sym(x304))
  }))
  let t301 = @tactics.repeat_tac(@tactics.pop_assum(fn(x298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s299 = @tactics.mp_tac(x298)
    fn(x300 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s299(x300)
    }
  }))
  let t297 = @tactics.conv_tac(@class.select_conv)
  let t302 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s294 = @tactics.subst1_tac(x293)
      fn(x295 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s294(x295)
      }
    })(@equal.sym(x296))
  })), @tactics.conj_tac), t297), t301), rel_tac), @tactics.all_tac])
  let t292 = @tactics.subgoal_then(@term_syntax.parse_term("(p : ((A, A)) -> Bool)(((x : A), (z : A))) && (p' : ((A, A)) -> Bool)((x, (z' : A)))"), @tactics.strip_assume_tac)
  let t291 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t289 = @term_syntax.parse_term("(z' : A) == select((z : A) => (p' : ((A, A)) -> Bool)(((x : A), z)))")
  let t290 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(z : A) == select((z : A) => (p : ((A, A)) -> Bool)(((x : A), z)))"), t289]))
  let t288 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x285 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s286 = @tactics.mp_tac(x285)
    fn(x287 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s286(x287)
    }
  }))
  let t284 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s282 = @tactics.mp_tac(x281)
    fn(x283 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s282(x283)
    }
  }))
  let t277 = @term_syntax.parse_term("(p' : ((A, A)) -> Bool)")
  let t278 = @term_syntax.parse_term("(y' : A)")
  let t279 = @term_syntax.parse_term("(p : ((A, A)) -> Bool)")
  let t280 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : A)"), t279, t278, t277]))
  let t276 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t275 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (c && d && a && b)"))]))
  let t365 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_elim_thm(), pair_beta_thm(), @pair.pair_eq()])), t275), t276), t280), t284), t288), t290), t291), t292), t302), t305), t306), t310), t314), t328), t329), t334), t335), t336), t354), t360), t364), rel_tac), @tactics.all_tac])
  let t442 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.has_size_image_inj()), @tactics.conj_tac), t365), t366), t367), t368), t369), t370), t371), t372), t373), t374), @int.arith_tac)
  let t274 = @simp.asm_rewrite_tac(@list.List([@arith.add_sub()]))
  let t273 = @simp.simp_tac(@list.List([@sets.has_size(), @sets.finite_delete(), @sets.card_delete()]))
  let t272 = @tactics.undisch_tac(@term_syntax.parse_term("HAS_SIZE((s : (A) -> Bool), (n : Num) + 1)"))
  let t271 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t270 = @tactics.repeat_tac(@tactics.strip_tac)
  let t269 = @simp.asm_rewrite_tac(@list.List([]))
  let t268 = @tactics.match_mp_tac(@sets.has_size_product_dependent())
  let t266 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : A), (s : (A) -> Bool))"))
  let t265 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @sets.insert(), @sets.in_elim_thm(), @pair.forall_pair_thm(), @pair.pair_eq()]))
  let t264 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t263 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (c && d && a && b)"))]))
  let t267 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), @sets.in_elim_thm(), pair_beta_thm(), @pair.pair_eq()])), t263), t264), t265), t266), rel_tac), @tactics.all_tac])
  let t443 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.has_size_image_inj()), @tactics.conj_tac), t267), t268), t269), t270), t271), t272), t273), t274), t442, t441])
  let t262 = @tactics.repeat_tac(@tactics.conj_tac)
  let t261 = @tactics.match_mp_tac(@sets.has_size_union())
  let t260 = @simp.rewrite_tac(@list.List([@arith.left_add_distrib()]))
  let t258 = @tactics.repeat_tac(@tactics.pop_assum(fn(x255 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s256 = @tactics.mp_tac(x255)
    fn(x257 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s256(x257)
    }
  }))
  let t254 = @simp.asm_rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t253 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (c && d && a && b)"))]))
  let t252 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @pair.pair_eq()]))
  let t250 = @tactics.repeat_tac(@tactics.pop_assum(fn(x247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s248 = @tactics.mp_tac(x247)
    fn(x249 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s248(x249)
    }
  }))
  let t246 = @tactics.first_x_assum(fn(x243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s244 = @tactics.subst_all_tac(x243)
    fn(x245 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s244(x245)
    }
  })
  let t242 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s240 = @tactics.mp_tac(x239)
    fn(x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s240(x241)
    }
  })), rel_tac)])
  let t238 = @simp.asm_rewrite_tac(@list.List([]))
  let t237 = @class.asm_cases_tac(@term_syntax.parse_term("(u : A) == (x : A)"))
  let t235 = @term_syntax.parse_term("(v : A)")
  let t236 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : A)"), t235]))
  let t234 = @simp.rewrite_tac(@list.List([@sets.in_(), @sets.insert(), @sets.delete(), pair_beta_thm(), @sets.in_elim_thm(), @pair.pair_eq()]))
  let t251 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @pair.forall_pair_thm(), pair_beta_thm()])), t234), t236), t237), t238), t242), t246), t250), rel_tac), @tactics.all_tac])
  let t233 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t231 = @tactics.repeat_tac(@tactics.pop_assum(fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s229 = @tactics.mp_tac(x228)
    fn(x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s229(x230)
    }
  }))
  let t232 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.select_unique()), t231), rel_tac), @tactics.all_tac])
  let t227 = @tactics.subgoal_then(@term_syntax.parse_term("select((w : A) => INSERT(((x : A), (z : A)), DELETE(DELETE((p : ((A, A)) -> Bool), (x, (y : A))), (y, z)), (x, w))) == z"), fn(x224 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s225 = @tactics.subst1_tac(x224)
    fn(x226 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s225(x226)
    }
  })
  let t223 = @tactics.exists_tac(@term_syntax.parse_term("INSERT(((x : A), (z : A)), DELETE(DELETE((p : ((A, A)) -> Bool), (x, (y : A))), (y, z)))"))
  let t222 = @tactics.exists_tac(@term_syntax.parse_term("(y : A)"))
  let t221 = @simp.rewrite_tac(@list.List([@sets.in_image(), @pair.exists_pair_thm(), pair_beta_thm()]))
  let t220 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x217 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s218 = @tactics.mp_tac(x217)
    fn(x219 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s218(x219)
    }
  })), rel_tac), @tactics.all_tac])
  let t216 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : A), (s : (A) -> Bool))"), fn(x213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s214 = @tactics.assume_tac(x213)
    fn(x215 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s214(x215)
    }
  })
  let t212 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s210 = @tactics.mp_tac(x209)
    fn(x211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s210(x211)
    }
  })), rel_tac), @tactics.all_tac])
  let t208 = @tactics.subgoal_then(@term_syntax.parse_term("∃ z : A, (p : ((A, A)) -> Bool)(((y : A), z))"), @tactics.strip_assume_tac)
  let t206 = @tactics.repeat_tac(@tactics.pop_assum(fn(x203 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s204 = @tactics.mp_tac(x203)
    fn(x205 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s204(x205)
    }
  }))
  let t202 = @simp.asm_rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t201 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (c && d && a && b)"))]))
  let t200 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @pair.pair_eq()]))
  let t198 = @sets.set_tac(@list.List([]))
  let t196 = @term_syntax.parse_term("(p : ((A, A)) -> Bool)(((y : A), (x : A)))")
  let t197 = @tactics.map_every(fn(x193 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s194 = @tactics.undisch_tac(x193)
    fn(x195 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s194(x195)
    }
  }, @list.List([@term_syntax.parse_term("(p : ((A, A)) -> Bool)(((x : A), (y : A)))"), t196]))
  let t199 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([pair_beta_thm()])), t197), t198), @tactics.all_tac])
  let t192 = @tactics.exists_tac(@term_syntax.parse_term("((y : A), DELETE(DELETE((p : ((A, A)) -> Bool), (y, (x : A))), (x, y)))"))
  let t207 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @simp.rewrite_tac(@list.List([@sets.in_image()]))), t192), @tactics.conj_tac), t199), t200), t201), t202), t206), rel_tac), @tactics.all_tac])
  let t191 = @class.asm_cases_tac(@term_syntax.parse_term("(p : ((A, A)) -> Bool)(((y : A), (x : A)))"))
  let t190 = @simp.rewrite_tac(@list.List([@sets.in_union()]))
  let t189 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x186 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s187 = @tactics.mp_tac(x186)
    fn(x188 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s187(x188)
    }
  })), rel_tac), @tactics.all_tac])
  let t185 = @tactics.subgoal_then(@term_syntax.parse_term("∃ y : A, IN(y, (s : (A) -> Bool)) && (p : ((A, A)) -> Bool)(((x : A), y))"), @tactics.strip_assume_tac)
  let t184 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t183 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : ((A, A)) -> Bool)"))
  let t181 = @meson.asm_meson_tac(@list.List([]))
  let t180 = @simp.asm_rewrite_tac(@list.List([@sets.in_delete(), @sets.in_insert()]))
  let t179 = @simp.asm_rewrite_tac(@list.List([]))
  let t178 = @tactics.match_mp_tac(derangement_add1())
  let t176 = @sets.set_tac(@list.List([]))
  let t177 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s174 = @tactics.mp_tac(x173)
    fn(x175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s174(x175)
    }
  })), t176), @tactics.all_tac])
  let t172 = @tactics.subgoal_then(@term_syntax.parse_term("INSERT((x : A), (s : (A) -> Bool)) == INSERT((y : A), INSERT(x, DELETE(s, y)))"), fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s170 = @tactics.subst1_tac(x169)
    fn(x171 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s170(x171)
    }
  })
  let t168 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t167 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s165 = @tactics.mp_tac(x164)
    fn(x166 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s165(x166)
    }
  })), rel_tac), @tactics.all_tac])
  let t163 = @tactics.subgoal_then(@term_syntax.parse_term("IN((z : A), (s : (A) -> Bool))"), @tactics.strip_assume_tac)
  let t161 = @tactics.repeat_tac(@tactics.pop_assum(fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s159 = @tactics.mp_tac(x158)
    fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s159(x160)
    }
  }))
  let t157 = @tactics.conv_tac(@class.select_conv)
  let t162 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.first_x_assum(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s154 = @tactics.subst1_tac(x153)
      fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s154(x155)
      }
    })(@equal.sym(x156))
  })), t157), t161), rel_tac), @tactics.all_tac])
  let t152 = @tactics.subgoal_then(@term_syntax.parse_term("(p : ((A, A)) -> Bool)(((x : A), (z : A)))"), @tactics.strip_assume_tac)
  let t151 = @simp.abbrev_tac(@term_syntax.parse_term("(z : A) == select((z : A) => (p : ((A, A)) -> Bool)(((x : A), z)))"))
  let t149 = @meson.asm_meson_tac(@list.List([]))
  let t148 = @simp.asm_rewrite_tac(@list.List([@sets.in_delete()]))
  let t147 = @tactics.match_mp_tac(derangement_add2())
  let t145 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("IN((y : _), (s : (_) -> Bool)) → s == INSERT(y, DELETE(s, y))")))
  let t150 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s143 = @tactics.subst1_tac(x142)
      fn(x144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s143(x144)
      }
    })(t145(x146))
  }), t147), t148), t149), @tactics.all_tac])
  let t140 = @term_syntax.parse_term("(p : ((A, A)) -> Bool)")
  let t141 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : A)"), t140]))
  let t139 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t138 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool)) == (c && d && a && b)"))]))
  let t137 = @simp.rewrite_tac(@list.List([@pair.forall_pair_thm(), pair_beta_thm(), @sets.in_elim_thm(), @pair.pair_eq()]))
  let t182 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_union(), @class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) → (c : Bool)) == ((a → c) && (b → c))")), @theorems.forall_and_thm(), @sets.forall_in_image()])), t137), t138), t139), @tactics.conj_tac), t141), @tactics.strip_tac), t150), t151), t152), t162), t163), t167), t168), t172), t177), t178), t179), t180), t181), @tactics.all_tac])
  let t136 = @simp.rewrite_tac(@list.List([@theorems.forall_and_thm()]))
  let t135 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) == (b : Bool)) == ((b → a) && (a → b))"))]))
  let t259 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x134 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x134
  }, @list.List([@sets.extension()])), t135), t136), @tactics.conj_tac), t182), t183), t184), @tactics.disch_tac), t185), t189), t190), t191), t207), t208), t212), t216), t220), @tactics.disj2_tac), t221), t222), t223), t227), t232), t233), @tactics.conj_tac), t251), t252), t253), t254), t258), rel_tac), @tactics.all_tac])
  let t133 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : ((A, A)) -> Bool) | deranges(p, INSERT((x : A), (s : (A) -> Bool)))} == UNION(IMAGE(GABS((f : ((A, ((A, A)) -> Bool), (A, A)) -> Bool) => ∀ y : A, ∀ p : ((A, A)) -> Bool, GEQ(f((y, p)), INSERT((x, y), INSERT((y, x), p)))), {((y : A), (p : ((A, A)) -> Bool)) | IN(y, s) && IN(p, {(p : ((A, A)) -> Bool) | deranges(p, DELETE(s, y))})}), IMAGE(GABS((f : ((A, ((A, A)) -> Bool), (A, A)) -> Bool) => ∀ y : A, ∀ p : ((A, A)) -> Bool, GEQ(f((y, p)), LET((z : A) => LET_END(INSERT((x, y), INSERT((y, z), DELETE(p, (x, z))))), select((z : A) => p((x, z)))))), {((y : A), (p : ((A, A)) -> Bool)) | IN(y, s) && IN(p, {(p : ((A, A)) -> Bool) | deranges(p, INSERT(x, DELETE(s, y)))})}))"), fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s131 = @tactics.subst1_tac(x130)
    fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s131(x132)
    }
  })
  let t129 = @tactics.first_x_assum(fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s127 = @tactics.subst_all_tac(x126)
    fn(x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s127(x128)
    }
  })
  let t124 = @term_syntax.parse_term("(s : (A) -> Bool)")
  let t125 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : A)"), t124]))
  let t123 = @simp.rewrite_tac(@list.List([@theorems.left_imp_exists_thm()]))
  let t122 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 2 == SUC(n + 1)")), @sets.has_size_clauses()]))
  let t121 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : (A) -> Bool)"))
  let t120 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t117 = @sets.set_tac(@list.List([]))
  let t116 = @simp.asm_rewrite_tac(@list.List([derangement_sing()]))
  let t115 = @tactics.repeat_tac(@tactics.strip_tac)
  let t118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.once_depth_conv(@sets.has_size_conv)), t115), t116), t117)
  let t114 = @meson.meson_tac(@list.List([@sets.member_not_empty()]))
  let t113 = @simp.rewrite_tac(@list.List([@sets.not_in_empty(), @sets.in_sing()]))
  let t112 = @simp.asm_rewrite_tac(@list.List([derangement_empty(), @sets.extension(), @sets.in_elim_thm()]))
  let t111 = @tactics.exists_tac(@term_syntax.parse_term("({} : ((A, A)) -> Bool)"))
  let t110 = @tactics.repeat_tac(@tactics.strip_tac)
  let t119 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.once_depth_conv(@sets.has_size_conv)), t110), t111), t112), t113), t114), t118, @tactics.all_tac])
  let t109 = @tactics.repeat_tac(@tactics.conj_tac)
  let t108 = @simp.rewrite_tac(@list.List([derangements()]))
  let t444 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(derangement_induct()), t108), t109), t119), t120), @tactics.strip_tac), t121), t122), t123), t125), @tactics.strip_tac), t129), t133), t259), t260), t261), t262), t443)
  number_of_derangements_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : (A) -> Bool, HAS_SIZE(s, n) → HAS_SIZE({(p : ((A, A)) -> Bool) | deranges(p, s)}, derangements(n))"), t444))
}

///|
let number_of_derangements_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NUMBER_OF_DERANGEMENTS")

///|
/// `NUMBER_OF_DERANGEMENTS`
pub fn number_of_derangements() -> @kernel.Thm {
  number_of_derangements_c.get()
}

///|
/// SUM_1
fn step_44() -> Unit raise {
  let t445 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @iterate.sum_clauses_numseg(), @arith.le_0()]))
  sum_1_c.set(@tactics.prove(@term_syntax.parse_term("sum(op_dot_dot(0, 1), (f : (Num) -> Real)) == f(0) + f(1)"), t445))
}

///|
let sum_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_1")

///|
/// `SUM_1`
pub fn sum_1() -> @kernel.Thm {
  sum_1_c.get()
}

///|
/// SUM_2
fn step_45() -> Unit raise {
  let t446 = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let t447 = @simp.simp_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), t446, @iterate.sum_clauses_numseg(), @arith.le_0(), @calc_int.real_add_ac()]))
  sum_2_c.set(@tactics.prove(@term_syntax.parse_term("sum(op_dot_dot(0, 2), (f : (Num) -> Real)) == f(0) + (f(1) + f(2))"), t447))
}

///|
let sum_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SUM_2")

///|
/// `SUM_2`
pub fn sum_2() -> @kernel.Thm {
  sum_2_c.get()
}

///|
/// DERANGEMENTS
fn step_46() -> Unit raise {
  let t475 = @tactics.conv_tac(@calc_rat.real_field)
  let t473 = @equal.gsym(@real.real_of_num_lt())
  let t474 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.lt_nz()), @calc_int.real_pow_neg(), t473, @real.real_pow_one()]))
  let t472 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)"))
  let t471 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), @arith.fact_lt()))
  let t469 = @equal.gsym(@realax.real_of_num_add())
  let t470 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_suc()), t469]))
  let t468 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(SUC((n : Num))) == n + 2"))]))
  let t467 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t465 = @equal.gsym(@realax.real_of_num_mul())
  let t466 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.fact(), t465]))
  let t464 = @simp.simp_tac(@list.List([@iterate.sum_add_split(), @arith.le_0(), @iterate.sum_sing_numseg()]))
  let t463 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 2 == n + 1 + 1"))]))
  let t462 = @tactics.disch_then(fn(x460 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x460
    @simp.rewrite_tac(@list.List([th]))
  })
  let t458 = @equal.gsym(@realax.real_of_num_add())
  let t459 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_mul()), t458]))
  let t456 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t455 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t457 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([derangements(), @calc_num.arith(), sum_2(), sum_1()])), t455), t456), @tactics.all_tac])
  let t454 = @simp.asm_rewrite_tac(@list.List([]))
  let t453 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t452 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t451 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t450 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t449 = @simp.rewrite_tac(@list.List([derangements(), sum_1()]))
  let t448 = @simp.rewrite_tac(@list.List([@arith.add_eq_0(), @calc_num.arith_eq()]))
  let t476 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(derangement_induct()), t448), t449), t450), t451), t452), t453), t454), t457), t459), t462), t463), t464), t466), t467), t468), t470), t471), t472), t474), t475)
  derangements_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → real_of_num(derangements(n)) == real_of_num(FACT(n)) * sum(op_dot_dot(0, n), (k : Num) => pow(-real_of_num(1), k) / real_of_num(FACT(k)))"), t476))
}

///|
let derangements_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERANGEMENTS")

///|
/// `DERANGEMENTS`
pub fn derangements_v1() -> @kernel.Thm {
  derangements_v1_c.get()
}

///|
/// DERANGEMENTS_EXP
fn step_47() -> Unit raise {
  let t523 = @simp.rewrite_tac(@list.List([@arith.not_lt(), @equal.gsym(@realax.real_of_num_le())]))
  let t522 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) < 5)"))
  let t521 = @list.List([@tactics.conv_tac(@calc_real.realcalc_rel_conv_v1), @tactics.all_tac])
  let t520 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(3)"))
  let t519 = @tactics.match_mp_tac(@analysis.real_lte_trans())
  let t517 = @tactics.undisch_tac(@term_syntax.parse_term("abs((u : Real)) <= abs(-real_of_num(1))"))
  let t518 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@transc.real_exp_mono_le()])), t517), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t516 = @tactics.exists_tac(@term_syntax.parse_term("exp(real_of_num(1))"))
  let t515 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t514 = @simp.rewrite_tac(@list.List([@realax.real_abs(), @transc.real_exp_pos_le()]))
  let t513 = @simp.simp_tac(@list.List([@real.real_lt_ldiv_eq(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(1)"))]))
  let t512 = @simp.simp_tac(@list.List([@real.real_of_num_lt(), @arith.fact_lt(), @calc_rat.real_field(@term_syntax.parse_term("real_of_num(0) < (a : Real) → a * ((b : Real) / ((real_of_num((n : Num)) + real_of_num(1)) * a)) == b / (real_of_num(n) + real_of_num(1))"))]))
  let t511 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_of_num_suc())]))
  let t509 = @equal.gsym(@realax.real_of_num_mul())
  let t510 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), @arith.fact(), t509]))
  let t508 = @simp.rewrite_tac(@list.List([@calc_int.real_abs_num(), @real.real_pow_one(), @analysis.real_mul_rid()]))
  let t507 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_div(), @real.real_abs_pow(), @calc_int.real_abs_neg()]))
  let t506 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((a : Real) * (b : Real) - a * (b + (c : Real))) == abs(a * c)"))]))
  let t505 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(u : Real)"))(@tactics.strip_assume_tac))
  let t503 = @equal.gsym(@realax.real_div())
  let t504 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 + ((n : Num) + 1) - 1 == n")), t503]))
  let t502 = @simp.simp_tac(@list.List([@analysis.psum_sum_numseg(), @arith.add_eq_0(), @calc_num.arith_eq()]))
  let t500 = @term_syntax.parse_term("(n : Num) + 1")
  let t501 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("-real_of_num(1)"), t500]), @transc.mclaurin_exp_le()))
  let t498 = @tactics.conv_tac(@calc_real.realcalc_rel_conv_v1)
  let t497 = @simp.rewrite_tac(@list.List([@realax.real_sub()]))
  let t496 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real)) < (a : Real)) == (-a < x && x < a)"))]))
  let t495 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t494 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t493 = @simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg()]))
  let t492 = @simp.rewrite_tac(@lib.map(fn(x491 : Int64) -> @kernel.Thm raise {
    @calc_num.num_conv(@nums.mk_small_numeral(x491))
  }, @lib.range(1L, 5L)))
  let t490 = @simp.rewrite_tac(@list.List([@calc_num.arith()]))
  let t489 = @tactics.pop_assum(fn(x486 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s487 = @tactics.mp_tac(x486)
    fn(x488 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s487(x488)
    }
  })
  let t483 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(n : Num) < 5 → n == 0 || n == 1 || n == 2 || n == 3 || n == 4")))
  let t484 = @tactics.repeat_tcl(@tactics.disj_cases_then)(fn(x480 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s481 = @tactics.subst_all_tac(x480)
    fn(x482 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s481(x482)
    }
  })
  let t499 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t484(t483(x485))
  }), t489), t490), t492), t493), t494), t495), t496), t497), @tactics.conj_tac), t498), @tactics.all_tac])
  let t479 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) < 5"))
  let t478 = @simp.rewrite_tac(@list.List([@realax.real_div(), @equal.gsym(@transc.real_exp_neg())]))
  let t477 = @simp.asm_simp_tac(@list.List([derangements_v1(), @pair.let_def(), @pair.let_end_def()]))
  let t524 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t477), t478), t479), t499), t501), t502), t504), t505), t506), t507), t508), t510), t511), t512), t513), t514), t515), t516), @tactics.conj_tac), t518), t519), t520), @tactics.conj_tac), t521), t522), t523), @calc_rat.real_arith_tac)
  derangements_exp_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → LET((e : Real) => LET_END(abs(real_of_num(derangements(n)) - real_of_num(FACT(n)) / e) < real_of_num(1) / real_of_num(2)), exp(real_of_num(1)))"), t524))
}

///|
let derangements_exp_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERANGEMENTS_EXP")

///|
/// `DERANGEMENTS_EXP`
pub fn derangements_exp_v1() -> @kernel.Thm {
  derangements_exp_v1_c.get()
}

///|
/// round
fn step_48() -> Unit raise {
  round_c.set(@pair.new_definition(@term_syntax.parse_term("(round : (Real) -> Real)((x : Real)) == select((n : Real) => integer(n) && n - real_of_num(1) / real_of_num(2) <= x && x < n + real_of_num(1) / real_of_num(2))")))
}

///|
let round_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("round")

///|
/// `round`
pub fn round() -> @kernel.Thm {
  round_c.get()
}

///|
/// ROUND_WORKS
fn step_49() -> Unit raise {
  let t528 = @simp.simp_tac(@list.List([@floor.integer_closed()]))
  let t527 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) + real_of_num(1) / real_of_num(2)"), @floor.floor()))
  let t526 = @tactics.exists_tac(@term_syntax.parse_term("floor((x : Real) + real_of_num(1) / real_of_num(2))"))
  let t525 = @tactics.conv_tac(@class.select_conv)
  let t529 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([round()]))), t525), t526), t527), t528), @calc_rat.real_arith_tac)
  round_works_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, integer(round(x)) && round(x) - real_of_num(1) / real_of_num(2) <= x && x < round(x) + real_of_num(1) / real_of_num(2)"), t529))
}

///|
let round_works_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ROUND_WORKS")

///|
/// `ROUND_WORKS`
pub fn round_works() -> @kernel.Thm {
  round_works_c.get()
}

///|
/// DERANGEMENTS_EXP
fn step_50() -> Unit raise {
  let t539 = @simp.asm_rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t536 = @drule.match_mp(derangements_exp_v1())
  let t538 = @tactics.first_x_assum(fn(x537 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x533 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s534 = @tactics.mp_tac(x533)
      fn(x535 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s534(x535)
      }
    })(t536(x537))
  })
  let t532 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(FACT((n : Num))) / (e : Real)"), round_works()))
  let t531 = @simp.rewrite_tac(@list.List([@floor.integer_closed(), round_works()]))
  let t530 = @tactics.match_mp_tac(@floor.real_eq_integers_imp())
  let t540 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @pair.let_tac), t530), t531), t532), t538), t539), @calc_rat.real_arith_tac)
  derangements_exp_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, !(n == 0) → LET((e : Real) => LET_END(real_of_num(derangements(n)) == round(real_of_num(FACT(n)) / e)), exp(real_of_num(1)))"), t540))
}

///|
let derangements_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DERANGEMENTS_EXP")

///|
/// `DERANGEMENTS_EXP`
pub fn derangements_exp() -> @kernel.Thm {
  derangements_exp_c.get()
}

///|
/// THE_DERANGEMENTS_FORMULA
fn step_51() -> Unit raise {
  let t547 = @simp.asm_simp_tac(@list.List([@sets.has_size(), derangements_exp()]))
  let t544 = @drule.match_mp(number_of_derangements())
  let t546 = @tactics.first_x_assum(fn(x545 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x541 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s542 = @tactics.mp_tac(x541)
      fn(x543 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s542(x543)
      }
    })(t544(x545))
  })
  let t548 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t546), t547)
  the_derangements_formula_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : (_) -> Bool, HAS_SIZE(s, n) && !(n == 0) → FINITE({(p : ((_, _)) -> Bool) | deranges(p, s)}) && LET((e : Real) => LET_END(real_of_num(CARD({(p : ((_, _)) -> Bool) | deranges(p, s)})) == round(real_of_num(FACT(n)) / e)), exp(real_of_num(1)))"), t548))
}

///|
let the_derangements_formula_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("THE_DERANGEMENTS_FORMULA")

///|
/// `THE_DERANGEMENTS_FORMULA`
pub fn the_derangements_formula() -> @kernel.Thm {
  the_derangements_formula_c.get()
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
  step_15()
  step_16()
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
}

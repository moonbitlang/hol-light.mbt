// ===========================================================================
// Term nets: reasonably fast lookup based on term matchability (port of
// nets.ml).
//
// A net is a persistent tree; at each node there are branches (by label)
// and a sorted list of "tips" (the stored values). Linearization is from
// the left of a combination: the head is looked at first, and if it is a
// variable the whole term is treated as a variable.
// ===========================================================================

///|
using @kernel {type Term}

///|
using @list {type List}

///|
/// How net tips are ordered: OCaml's polymorphic `compare`, which raises
/// `Invalid_argument` when it reaches a closure. `None` stands for that
/// exception (upstream treats it as "neither equal nor less").
pub(open) trait NetCompare {
  fn net_compare(Self, Self) -> Int32?
}

///|
pub impl NetCompare for Int32 with fn net_compare(self, other) {
  Some(Compare::compare(self, other))
}

///|
pub impl NetCompare for String with fn net_compare(self, other) {
  Some(@kernel.compare_string(self, other))
}

///|
pub impl NetCompare for Term with fn net_compare(self, other) {
  Some(Compare::compare(self, other))
}

///|
pub impl NetCompare for @kernel.Thm with fn net_compare(self, other) {
  Some(Compare::compare(self, other))
}

///|
pub impl[A : NetCompare, B : NetCompare] NetCompare for (A, B) with fn net_compare(
  self,
  other,
) {
  match self.0.net_compare(other.0) {
    Some(0) => self.1.net_compare(other.1)
    c => c
  }
}

///|
#valtype
#derive(Eq, Hash)
priv struct NetKey {
  name : String
  arity : Int32
}

///|
/// A persistent term net.
pub struct Net[A] {
  priv vnet : Net[A]?
  priv cnets : @hashmap.HashMap[NetKey, Net[A]]
  priv lcnets : @hashmap.HashMap[NetKey, Net[A]]
  priv lnets : @hashmap.HashMap[Int32, Net[A]]
  priv tips : List[A]
}

///|
priv enum Label {
  Vnet
  Lcnet(String, Int32)
  Cnet(String, Int32)
  Lnet(Int32)
}

///|
/// The empty net.
pub fn[A] empty_net() -> Net[A] {
  {
    vnet: None,
    cnets: @hashmap.HashMap::empty(),
    lcnets: @hashmap.HashMap::empty(),
    lnets: @hashmap.HashMap::empty(),
    tips: Default::default(),
  }
}

///|
/// The values stored at the root of the net.
pub fn[A] Net::tips(self : Net[A]) -> List[A] {
  self.tips
}

///|
fn label_to_store(lconsts : List[Term], tm : Term) -> (Label, List[Term]) {
  let (op, args) = @basics.strip_comb(tm)
  match op {
    Const(name, _) => (Cnet(name, args.length()), args)
    Abs(bv, bod) => {
      let bod1 = if @lib.mem(bv, lconsts) {
        // `vsubst` cannot fail: `genvar` has the type of `bv`.
        @kernel.vsubst(
          @list.singleton((@basics.genvar(@kernel.type_of(bv)), bv)),
          bod,
        ) catch {
          _ => abort("nets: vsubst with a well-typed substitution failed")
        }
      } else {
        bod
      }
      (Lnet(args.length()), args.prepend(bod1))
    }
    Var(name, _) if @lib.mem(op, lconsts) => (Lcnet(name, args.length()), args)
    _ => (Vnet, Default::default())
  }
}

///|
/// Insert into a sorted tip list; equal elements are not duplicated.
fn[A] set_insert(cmp : (A, A) -> Int32?, x : A, l : List[A]) -> List[A] {
  let prefix = []
  let rest = for rest = l; rest is More(h, tail=t); rest = t {
    match cmp(h, x) {
      Some(0) => return l
      _ => ()
    }
    match cmp(x, h) {
      Some(c) if c < 0 => break rest
      _ => ()
    }
    prefix.push(h)
  } nobreak {
    rest
  }
  for i in (prefix.length() - 1)>=..0; acc = rest.prepend(x) {
    continue acc.prepend(prefix[i])
  } nobreak {
    acc
  }
}

///|
fn[A] net_update(
  cmp : (A, A) -> Int32?,
  lconsts : List[Term],
  elem : A,
  tms : List[Term],
  net : Net[A],
) -> Net[A] {
  match tms {
    Empty => { ..net, tips: set_insert(cmp, elem, net.tips), }
    More(tm, tail=rtms) => {
      let (label, ntms) = label_to_store(lconsts, tm)
      let upd = (child : Net[A]) => {
        net_update(cmp, lconsts, elem, ntms.concat(rtms), child)
      }
      match label {
        Vnet => {
          let child0 = match net.vnet {
            Some(c) => c
            None => empty_net()
          }
          { ..net, vnet: Some(upd(child0)), }
        }
        Cnet(s, n) => {
          let key : NetKey = { name: s, arity: n, }
          let child0 = match net.cnets.get(key) {
            Some(c) => c
            None => empty_net()
          }
          { ..net, cnets: net.cnets.insert(key, upd(child0)), }
        }
        Lcnet(s, n) => {
          let key : NetKey = { name: s, arity: n, }
          let child0 = match net.lcnets.get(key) {
            Some(c) => c
            None => empty_net()
          }
          { ..net, lcnets: net.lcnets.insert(key, upd(child0)), }
        }
        Lnet(n) => {
          let child0 = match net.lnets.get(n) {
            Some(c) => c
            None => empty_net()
          }
          { ..net, lnets: net.lnets.insert(n, upd(child0)), }
        }
      }
    }
  }
}

///|
/// `enter lconsts (tm, elem) net`: store `elem` under the pattern `tm`;
/// variables in `lconsts` are treated as local constants.
pub fn[A : NetCompare] enter(
  lconsts : List[Term],
  tm : Term,
  elem : A,
  net : Net[A],
) -> Net[A] {
  net_update(
    (a : A, b : A) => a.net_compare(b),
    lconsts,
    elem,
    @list.singleton(tm),
    net,
  )
}

///|
/// OCaml's `compare` on closures: equal when physically equal, else it
/// raises (`None`, see `NetCompare`).
fn[A] closure_compare(a : A, b : A) -> Int32? {
  if physical_equal(a, b) {
    Some(0)
  } else {
    None
  }
}

///|
/// `enter` for a net of functions (MoonBit closures cannot implement
/// `NetCompare`).
pub fn[A] enter_fn(
  lconsts : List[Term],
  tm : Term,
  elem : A,
  net : Net[A],
) -> Net[A] {
  net_update(closure_compare, lconsts, elem, @list.singleton(tm), net)
}

///|
fn[A] follow_one(tm : Term, rtms : List[Term], net : Net[A]) -> List[A] {
  let (head, arity) = for head = tm, arity = 0; head is Comb(f, _); {
    continue f, arity + 1
  } nobreak {
    (head, arity)
  }
  let child = match head {
    Const(s, _) => net.cnets.get({ name: s, arity, })
    Var(s, _) => net.lcnets.get({ name: s, arity, })
    Abs(_, _) => net.lnets.get(arity)
    Comb(_) => None
  }
  let collection = match child {
    Some(c) =>
      if arity == 0 {
        match head {
          Abs(_, bod) => follow_one(bod, rtms, c)
          _ => follow(rtms, c)
        }
      } else {
        for cur = tm, next_tms = rtms; cur is Comb(f, x); {
          continue f, @list.cons(x, next_tms)
        } nobreak {
          if cur is Abs(_, bod) {
            follow(@list.cons(bod, next_tms), c)
          } else {
            follow(next_tms, c)
          }
        }
      }
    None => Default::default()
  }
  match net.vnet {
    None => collection
    Some(vchild) =>
      match collection {
        Empty => follow(rtms, vchild)
        _ => collection.concat(follow(rtms, vchild))
      }
  }
}

///|
fn[A] follow(tms : List[Term], net : Net[A]) -> List[A] {
  match tms {
    Empty => net.tips
    More(tm, tail=rtms) => follow_one(tm, rtms, net)
  }
}

///|
/// The values whose patterns might match `tm`.
pub fn[A] lookup(tm : Term, net : Net[A]) -> List[A] {
  follow_one(tm, Default::default(), net)
}

///|
fn[A] set_merge(cmp : (A, A) -> Int32?, l1 : List[A], l2 : List[A]) -> List[A] {
  let out = []
  let rest = for a = l1, b = l2 {
    match (a, b) {
      (Empty, rest) | (rest, Empty) => break rest
      (More(h1, tail=t1), More(h2, tail=t2)) =>
        match cmp(h1, h2) {
          Some(0) => {
            out.push(h1)
            continue t1, t2
          }
          Some(c) if c < 0 => {
            out.push(h1)
            continue t1, b
          }
          _ => {
            out.push(h2)
            continue a, t2
          }
        }
    }
  }
  for i in (out.length() - 1)>=..0; acc = rest {
    continue acc.prepend(out[i])
  } nobreak {
    acc
  }
}

///|
fn[A] merge_nets_by(cmp : (A, A) -> Int32?, n1 : Net[A], n2 : Net[A]) -> Net[A] {
  let vnet = match (n1.vnet, n2.vnet) {
    (Some(x), Some(y)) => Some(merge_nets_by(cmp, x, y))
    (Some(_), None) => n1.vnet
    (None, _) => n2.vnet
  }
  {
    vnet,
    cnets: n1.cnets.merge_with(n2.cnets, (_, a, b) => merge_nets_by(cmp, a, b)),
    lcnets: n1.lcnets.merge_with(n2.lcnets, (_, a, b) => {
      merge_nets_by(cmp, a, b)
    }),
    lnets: n1.lnets.merge_with(n2.lnets, (_, a, b) => merge_nets_by(cmp, a, b)),
    tips: set_merge(cmp, n1.tips, n2.tips),
  }
}

///|
/// Merge two nets (code from Don Syme's hol-lite).
pub fn[A : NetCompare] merge_nets(n1 : Net[A], n2 : Net[A]) -> Net[A] {
  merge_nets_by((a : A, b : A) => a.net_compare(b), n1, n2)
}

///|
/// `merge_nets` for nets of functions.
pub fn[A] merge_nets_fn(n1 : Net[A], n2 : Net[A]) -> Net[A] {
  merge_nets_by(closure_compare, n1, n2)
}

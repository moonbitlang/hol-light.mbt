// Adapters bridging Metis's translated OCaml Map/Set operations to
// moonbitlang/core/immut/sorted_map and moonbitlang/core/immut/sorted_set.

///|
pub impl Compare for Term with fn compare(self, other) {
  if physical_equal(self, other) {
    return 0
  }
  match (self, other) {
    (Var(v1), Var(v2)) => v1.compare(v2)
    (Var(_), Fn(_)) => -1
    (Fn(_), Var(_)) => 1
    (Fn((f1, a1)), Fn((f2, a2))) => {
      let c = f1.compare(f2)
      if c != 0 {
        return c
      }
      let c = a1.length().compare(a2.length())
      if c != 0 {
        return c
      }
      a1.compare(a2)
    }
  }
}

// ===========================================================================
// SortedMap adapters (OCaml Map.S semantics)
// ===========================================================================

///|
fn[K, V] smap_empty() -> @sorted_map.SortedMap[K, V] {
  @sorted_map.SortedMap::empty()
}

///|
fn[K, V] smap_is_empty(m : @sorted_map.SortedMap[K, V]) -> Bool {
  m.is_empty()
}

///|
fn[K : Compare, V] smap_mem(x : K, m : @sorted_map.SortedMap[K, V]) -> Bool {
  m.contains(x)
}

///|
fn[K : Compare, V] smap_add(
  x : K,
  data : V,
  m : @sorted_map.SortedMap[K, V],
) -> @sorted_map.SortedMap[K, V] {
  m.insert(x, data)
}

///|
fn[K : Compare, V] smap_update(
  x : K,
  f : (V?) -> V? raise,
  m : @sorted_map.SortedMap[K, V],
) -> @sorted_map.SortedMap[K, V] raise {
  m.update(x, f)
}

///|
fn[K, V] smap_singleton(x : K, d : V) -> @sorted_map.SortedMap[K, V] {
  @sorted_map.SortedMap::singleton(x, d)
}

///|
fn[K : Compare, V] smap_remove(
  x : K,
  m : @sorted_map.SortedMap[K, V],
) -> @sorted_map.SortedMap[K, V] {
  m.remove(x)
}

///|
fn[K : Compare, A, B, C] smap_merge(
  f : (K) -> ((A?) -> ((B?) -> C? raise) raise) raise,
  m1 : @sorted_map.SortedMap[K, A],
  m2 : @sorted_map.SortedMap[K, B],
) -> @sorted_map.SortedMap[K, C] raise {
  let it1 = m1.iter()
  let it2 = m2.iter()
  let mut cur1 = it1.next()
  let mut cur2 = it2.next()
  let out : Array[(K, C)] = []
  while true {
    match (cur1, cur2) {
      (None, None) => break
      (Some((k1, v1)), None) => {
        match f(k1)(Some(v1))(None) {
          Some(v) => out.push((k1, v))
          None => ()
        }
        cur1 = it1.next()
      }
      (None, Some((k2, v2))) => {
        match f(k2)(None)(Some(v2)) {
          Some(v) => out.push((k2, v))
          None => ()
        }
        cur2 = it2.next()
      }
      (Some((k1, v1)), Some((k2, v2))) => {
        let c = k1.compare(k2)
        if c < 0 {
          match f(k1)(Some(v1))(None) {
            Some(v) => out.push((k1, v))
            None => ()
          }
          cur1 = it1.next()
        } else if c > 0 {
          match f(k2)(None)(Some(v2)) {
            Some(v) => out.push((k2, v))
            None => ()
          }
          cur2 = it2.next()
        } else {
          match f(k1)(Some(v1))(Some(v2)) {
            Some(v) => out.push((k1, v))
            None => ()
          }
          cur1 = it1.next()
          cur2 = it2.next()
        }
      }
    }
  }
  @sorted_map.SortedMap(out)
}

///|
fn[K : Compare, V] smap_union(
  f : (K) -> ((V) -> ((V) -> V? raise) raise) raise,
  m1 : @sorted_map.SortedMap[K, V],
  m2 : @sorted_map.SortedMap[K, V],
) -> @sorted_map.SortedMap[K, V] raise {
  let it1 = m1.iter()
  let it2 = m2.iter()
  let mut cur1 = it1.next()
  let mut cur2 = it2.next()
  let out : Array[(K, V)] = []
  while true {
    match (cur1, cur2) {
      (None, None) => break
      (Some((k1, v1)), None) => {
        out.push((k1, v1))
        cur1 = it1.next()
      }
      (None, Some((k2, v2))) => {
        out.push((k2, v2))
        cur2 = it2.next()
      }
      (Some((k1, v1)), Some((k2, v2))) => {
        let c = k1.compare(k2)
        if c < 0 {
          out.push((k1, v1))
          cur1 = it1.next()
        } else if c > 0 {
          out.push((k2, v2))
          cur2 = it2.next()
        } else {
          match f(k1)(v1)(v2) {
            Some(v) => out.push((k1, v))
            None => ()
          }
          cur1 = it1.next()
          cur2 = it2.next()
        }
      }
    }
  }
  @sorted_map.SortedMap(out)
}

///|
fn[K : Compare, A, B] smap_compare(
  cmp : (A) -> ((B) -> Int64 raise) raise,
  m1 : @sorted_map.SortedMap[K, A],
  m2 : @sorted_map.SortedMap[K, B],
) -> Int64 raise {
  let it1 = m1.iter()
  let it2 = m2.iter()
  while true {
    match (it1.next(), it2.next()) {
      (None, None) => return 0L
      (None, Some(_)) => return -1L
      (Some(_), None) => return 1L
      (Some((k1, v1)), Some((k2, v2))) => {
        let ck = k1.compare(k2)
        if ck != 0 {
          return Int32::to_int64(ck)
        }
        let cv = cmp(v1)(v2)
        if cv != 0L {
          return cv
        }
      }
    }
  }
  0L
}

///|
fn[K : Compare, A, B] smap_equal(
  eq : (A) -> ((B) -> Bool raise) raise,
  m1 : @sorted_map.SortedMap[K, A],
  m2 : @sorted_map.SortedMap[K, B],
) -> Bool raise {
  if m1.length() != m2.length() {
    return false
  }
  let it1 = m1.iter()
  let it2 = m2.iter()
  while true {
    match (it1.next(), it2.next()) {
      (None, None) => return true
      (Some((k1, v1)), Some((k2, v2))) =>
        if k1.compare(k2) != 0 || !eq(v1)(v2) {
          return false
        }
      _ => return false
    }
  }
  true
}

///|
fn[K, V, R] smap_iter(
  f : (K) -> ((V) -> R raise) raise,
  m : @sorted_map.SortedMap[K, V],
) -> Unit raise {
  m.each((k, v) => {
    let _ = f(k)(v)
  })
}

///|
fn[K, V, A] smap_fold(
  f : (K) -> ((V) -> ((A) -> A raise) raise) raise,
  m : @sorted_map.SortedMap[K, V],
  accu : A,
) -> A raise {
  m.fold(init=accu, (acc, k, v) => f(k)(v)(acc))
}

///|
fn[K, V] smap_for_all(
  p : (K) -> ((V) -> Bool raise) raise,
  m : @sorted_map.SortedMap[K, V],
) -> Bool raise {
  for kv in m {
    if !p(kv.0)(kv.1) {
      return false
    }
  }
  true
}

///|
fn[K, V] smap_exists(
  p : (K) -> ((V) -> Bool raise) raise,
  m : @sorted_map.SortedMap[K, V],
) -> Bool raise {
  for kv in m {
    if p(kv.0)(kv.1) {
      return true
    }
  }
  false
}

///|
fn[K, V] smap_filter(
  p : (K) -> ((V) -> Bool raise) raise,
  m : @sorted_map.SortedMap[K, V],
) -> @sorted_map.SortedMap[K, V] raise {
  m.filter((k, v) => p(k)(v))
}

///|
fn[K, A, B] smap_filter_map(
  f : (K) -> ((A) -> B? raise) raise,
  m : @sorted_map.SortedMap[K, A],
) -> @sorted_map.SortedMap[K, B] raise {
  m
  .map((k, v) => f(k)(v))
  .filter((_, opt) => opt is Some(_))
  .map((_, opt) => opt.unwrap())
}

///|
fn[K, V] smap_partition(
  p : (K) -> ((V) -> Bool raise) raise,
  m : @sorted_map.SortedMap[K, V],
) -> (@sorted_map.SortedMap[K, V], @sorted_map.SortedMap[K, V]) raise {
  let tagged = m.map((k, v) => (p(k)(v), v))
  (
    tagged.filter((_, b) => b.0).map((_, b) => b.1),
    tagged.filter((_, b) => !b.0).map((_, b) => b.1),
  )
}

///|
fn[K, V] smap_cardinal(m : @sorted_map.SortedMap[K, V]) -> Int64 {
  Int32::to_int64(m.length())
}

///|
fn[K, V] smap_bindings(m : @sorted_map.SortedMap[K, V]) -> @list.List[(K, V)] {
  @list.List(m.to_array())
}

///|
fn[K, V] smap_min_binding_opt(m : @sorted_map.SortedMap[K, V]) -> (K, V)? {
  m.iter().next()
}

///|
fn[K, V] smap_min_binding(m : @sorted_map.SortedMap[K, V]) -> (K, V) raise {
  match smap_min_binding_opt(m) {
    Some(kv) => kv
    None => raise @lib.NotFound
  }
}

///|
fn[K, V] smap_max_binding_opt(m : @sorted_map.SortedMap[K, V]) -> (K, V)? {
  match (m.rev_keys().next(), m.rev_values().next()) {
    (Some(k), Some(v)) => Some((k, v))
    _ => None
  }
}

///|
fn[K, V] smap_max_binding(m : @sorted_map.SortedMap[K, V]) -> (K, V) raise {
  match smap_max_binding_opt(m) {
    Some(kv) => kv
    None => raise @lib.NotFound
  }
}

///|
fn[K, V] smap_choose_opt(m : @sorted_map.SortedMap[K, V]) -> (K, V)? {
  smap_min_binding_opt(m)
}

///|
fn[K, V] smap_choose(m : @sorted_map.SortedMap[K, V]) -> (K, V) raise {
  smap_min_binding(m)
}

///|
fn[K : Compare, V] smap_split(
  x : K,
  m : @sorted_map.SortedMap[K, V],
) -> (@sorted_map.SortedMap[K, V], V?, @sorted_map.SortedMap[K, V]) {
  let l : Array[(K, V)] = []
  let mut present : V? = None
  let r : Array[(K, V)] = []
  for kv in m {
    let c = kv.0.compare(x)
    if c < 0 {
      l.push(kv)
    } else if c == 0 {
      present = Some(kv.1)
    } else {
      r.push(kv)
    }
  }
  (@sorted_map.SortedMap(l), present, @sorted_map.SortedMap(r))
}

///|
fn[K : Compare, V] smap_find_opt(x : K, m : @sorted_map.SortedMap[K, V]) -> V? {
  m.get(x)
}

///|
fn[K : Compare, V] smap_find(x : K, m : @sorted_map.SortedMap[K, V]) -> V raise {
  match m.get(x) {
    Some(v) => v
    None => raise @lib.NotFound
  }
}

///|
fn[K, V] smap_find_first_opt(
  f : (K) -> Bool raise,
  m : @sorted_map.SortedMap[K, V],
) -> (K, V)? raise {
  for kv in m {
    if f(kv.0) {
      return Some(kv)
    }
  }
  None
}

///|
fn[K, V] smap_find_first(
  f : (K) -> Bool raise,
  m : @sorted_map.SortedMap[K, V],
) -> (K, V) raise {
  match smap_find_first_opt(f, m) {
    Some(kv) => kv
    None => raise @lib.NotFound
  }
}

///|
fn[K, V] smap_find_last_opt(
  f : (K) -> Bool raise,
  m : @sorted_map.SortedMap[K, V],
) -> (K, V)? raise {
  let ks = m.rev_keys()
  let vs = m.rev_values()
  while true {
    match (ks.next(), vs.next()) {
      (Some(k), Some(v)) => if f(k) { return Some((k, v)) }
      _ => break
    }
  }
  None
}

///|
fn[K, V] smap_find_last(
  f : (K) -> Bool raise,
  m : @sorted_map.SortedMap[K, V],
) -> (K, V) raise {
  match smap_find_last_opt(f, m) {
    Some(kv) => kv
    None => raise @lib.NotFound
  }
}

///|
fn[K, A, B] smap_map(
  f : (A) -> B raise,
  m : @sorted_map.SortedMap[K, A],
) -> @sorted_map.SortedMap[K, B] raise {
  m.map((_, v) => f(v))
}

///|
fn[K, A, B] smap_mapi(
  f : (K) -> ((A) -> B raise) raise,
  m : @sorted_map.SortedMap[K, A],
) -> @sorted_map.SortedMap[K, B] raise {
  m.map((k, v) => f(k)(v))
}

// ===========================================================================
// SortedSet adapters (OCaml Set.S semantics)
// ===========================================================================

///|
fn[A] sset_empty() -> @sorted_set.SortedSet[A] {
  @sorted_set.SortedSet::empty()
}

///|
fn[A] sset_is_empty(s : @sorted_set.SortedSet[A]) -> Bool {
  s.is_empty()
}

///|
fn[A : Compare] sset_mem(x : A, s : @sorted_set.SortedSet[A]) -> Bool {
  s.contains(x)
}

///|
fn[A : Compare] sset_add(
  x : A,
  s : @sorted_set.SortedSet[A],
) -> @sorted_set.SortedSet[A] {
  s.insert(x)
}

///|
fn[A] sset_singleton(x : A) -> @sorted_set.SortedSet[A] {
  @sorted_set.SortedSet::singleton(x)
}

///|
fn[A : Compare] sset_remove(
  x : A,
  s : @sorted_set.SortedSet[A],
) -> @sorted_set.SortedSet[A] {
  s.remove(x)
}

///|
fn[A : Compare] sset_union(
  s1 : @sorted_set.SortedSet[A],
  s2 : @sorted_set.SortedSet[A],
) -> @sorted_set.SortedSet[A] {
  s1.union(s2)
}

///|
fn[A : Compare] sset_inter(
  s1 : @sorted_set.SortedSet[A],
  s2 : @sorted_set.SortedSet[A],
) -> @sorted_set.SortedSet[A] {
  s1.intersection(s2)
}

///|
fn[A : Compare] sset_disjoint(
  s1 : @sorted_set.SortedSet[A],
  s2 : @sorted_set.SortedSet[A],
) -> Bool {
  s1.is_disjoint(s2)
}

///|
fn[A : Compare] sset_diff(
  s1 : @sorted_set.SortedSet[A],
  s2 : @sorted_set.SortedSet[A],
) -> @sorted_set.SortedSet[A] {
  s1.difference(s2)
}

///|
fn[A : Compare] sset_compare(
  s1 : @sorted_set.SortedSet[A],
  s2 : @sorted_set.SortedSet[A],
) -> Int64 {
  let it1 = s1.iter()
  let it2 = s2.iter()
  while true {
    match (it1.next(), it2.next()) {
      (None, None) => return 0L
      (None, Some(_)) => return -1L
      (Some(_), None) => return 1L
      (Some(a), Some(b)) => {
        let c = a.compare(b)
        if c != 0 {
          return Int32::to_int64(c)
        }
      }
    }
  }
  0L
}

///|
fn[A : Compare] sset_equal(
  s1 : @sorted_set.SortedSet[A],
  s2 : @sorted_set.SortedSet[A],
) -> Bool {
  s1.length() == s2.length() && sset_compare(s1, s2) == 0L
}

///|
fn[A : Compare] sset_subset(
  s1 : @sorted_set.SortedSet[A],
  s2 : @sorted_set.SortedSet[A],
) -> Bool {
  s1.is_subset(s2)
}

///|
fn[A, R] sset_iter(
  f : (A) -> R raise,
  s : @sorted_set.SortedSet[A],
) -> Unit raise {
  s.each(x => {
    let _ = f(x)
  })
}

///|
fn[A, B : Compare] sset_map(
  f : (A) -> B raise,
  s : @sorted_set.SortedSet[A],
) -> @sorted_set.SortedSet[B] raise {
  s.map(f)
}

///|
fn[A, B] sset_fold(
  f : (A) -> ((B) -> B raise) raise,
  s : @sorted_set.SortedSet[A],
  accu : B,
) -> B raise {
  s.fold(init=accu, (acc, x) => f(x)(acc))
}

///|
fn[A] sset_for_all(
  p : (A) -> Bool raise,
  s : @sorted_set.SortedSet[A],
) -> Bool raise {
  for x in s {
    if !p(x) {
      return false
    }
  }
  true
}

///|
fn[A] sset_exists(
  p : (A) -> Bool raise,
  s : @sorted_set.SortedSet[A],
) -> Bool raise {
  for x in s {
    if p(x) {
      return true
    }
  }
  false
}

///|
fn[A] sset_filter(
  p : (A) -> Bool raise,
  s : @sorted_set.SortedSet[A],
) -> @sorted_set.SortedSet[A] raise {
  s.filter(p)
}

///|
fn[A, B : Compare] sset_filter_map(
  f : (A) -> B? raise,
  s : @sorted_set.SortedSet[A],
) -> @sorted_set.SortedSet[B] raise {
  let out : Array[B] = []
  for x in s {
    match f(x) {
      Some(y) => out.push(y)
      None => ()
    }
  }
  @sorted_set.SortedSet(out)
}

///|
fn[A] sset_partition(
  p : (A) -> Bool raise,
  s : @sorted_set.SortedSet[A],
) -> (@sorted_set.SortedSet[A], @sorted_set.SortedSet[A]) raise {
  let flags : Array[Bool] = []
  for x in s {
    flags.push(p(x))
  }
  let mut i = 0
  let yes = s.filter(_ => {
    let keep = flags[i]
    i += 1
    keep
  })
  let mut j = 0
  let no = s.filter(_ => {
    let keep = !flags[j]
    j += 1
    keep
  })
  (yes, no)
}

///|
fn[A] sset_cardinal(s : @sorted_set.SortedSet[A]) -> Int64 {
  Int32::to_int64(s.length())
}

///|
fn[A] sset_elements(s : @sorted_set.SortedSet[A]) -> @list.List[A] {
  @list.List(s.to_array())
}

///|
fn[A] sset_min_elt_opt(s : @sorted_set.SortedSet[A]) -> A? {
  s.min_option()
}

///|
fn[A] sset_min_elt(s : @sorted_set.SortedSet[A]) -> A raise {
  match s.min_option() {
    Some(x) => x
    None => raise @lib.NotFound
  }
}

///|
fn[A] sset_max_elt_opt(s : @sorted_set.SortedSet[A]) -> A? {
  s.max_option()
}

///|
fn[A] sset_max_elt(s : @sorted_set.SortedSet[A]) -> A raise {
  match s.max_option() {
    Some(x) => x
    None => raise @lib.NotFound
  }
}

///|
fn[A] sset_choose_opt(s : @sorted_set.SortedSet[A]) -> A? {
  s.min_option()
}

///|
fn[A] sset_choose(s : @sorted_set.SortedSet[A]) -> A raise {
  sset_min_elt(s)
}

///|
fn[A : Compare] sset_split(
  x : A,
  s : @sorted_set.SortedSet[A],
) -> (@sorted_set.SortedSet[A], Bool, @sorted_set.SortedSet[A]) {
  s.split(x)
}

///|
fn[A : Compare] sset_find_opt(x : A, s : @sorted_set.SortedSet[A]) -> A? {
  s.range(low=x, high=x).next()
}

///|
fn[A : Compare] sset_find(x : A, s : @sorted_set.SortedSet[A]) -> A raise {
  match sset_find_opt(x, s) {
    Some(y) => y
    None => raise @lib.NotFound
  }
}

///|
fn[A] sset_find_first_opt(
  f : (A) -> Bool raise,
  s : @sorted_set.SortedSet[A],
) -> A? raise {
  for x in s {
    if f(x) {
      return Some(x)
    }
  }
  None
}

///|
fn[A] sset_find_first(
  f : (A) -> Bool raise,
  s : @sorted_set.SortedSet[A],
) -> A raise {
  match sset_find_first_opt(f, s) {
    Some(x) => x
    None => raise @lib.NotFound
  }
}

///|
fn[A] sset_find_last_opt(
  f : (A) -> Bool raise,
  s : @sorted_set.SortedSet[A],
) -> A? raise {
  let it = s.rev_iter()
  while it.next() is Some(x) {
    if f(x) {
      return Some(x)
    }
  }
  None
}

///|
fn[A] sset_find_last(
  f : (A) -> Bool raise,
  s : @sorted_set.SortedSet[A],
) -> A raise {
  match sset_find_last_opt(f, s) {
    Some(x) => x
    None => raise @lib.NotFound
  }
}

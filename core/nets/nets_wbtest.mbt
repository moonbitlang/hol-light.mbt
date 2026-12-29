// Unit tests for BranchMap small-node fast paths, promotion to HashMap,
// persistence, and cross-representation merging.

///|
test "BranchMap handles Empty, Single, Small, Large transitions and persistence" {
  let mut m : BranchMap[NetKey, Int32] = Empty
  assert_eq(m.get({ arity: 0, name: "a", }), None)
  let m1 = m.insert({ arity: 0, name: "k0", }, 0)
  assert_eq(m.get({ arity: 0, name: "k0", }), None)
  assert_eq(m1.get({ arity: 0, name: "k0", }), Some(0))
  // Overwrite single entry
  let m1b = m1.insert({ arity: 0, name: "k0", }, 10)
  assert_eq(m1.get({ arity: 0, name: "k0", }), Some(0))
  assert_eq(m1b.get({ arity: 0, name: "k0", }), Some(10))
  // Grow through Small into Large (> SMALL_BRANCH_LIMIT)
  let mut prev = m1
  m = m1
  for i in 1..<(SMALL_BRANCH_LIMIT + 4) {
    let k : NetKey = { arity: i % 3, name: "k" + i.to_string(), }
    m = m.insert(k, i)
    if i == 4 {
      prev = m
    }
  }
  assert_true(m is Large(_))
  // Persistence check on intermediate Small snapshot
  assert_true(prev is Small(_))
  assert_eq(prev.get({ arity: 1, name: "k4", }), Some(4))
  assert_eq(prev.get({ arity: 2, name: "k5", }), None)
  // All entries present after promotion
  for i in 0..<(SMALL_BRANCH_LIMIT + 4) {
    let k : NetKey = { arity: i % 3, name: "k" + i.to_string(), }
    assert_eq(m.get(k), Some(i))
  }
  // Overwrite existing entry inside Small without mutating original
  let prev2 = prev.insert({ arity: 2, name: "k2", }, 200)
  assert_eq(prev.get({ arity: 2, name: "k2", }), Some(2))
  assert_eq(prev2.get({ arity: 2, name: "k2", }), Some(200))
}

///|
test "BranchMap merge_with preserves left-to-right operand order across all variants" {
  let combine = (_k : Int32, a : String, b : String) => a + "+" + b
  let empty : BranchMap[Int32, String] = Empty
  let single : BranchMap[Int32, String] = empty.insert(1, "s1")
  let mut small : BranchMap[Int32, String] = Empty
  for i in 0..<4 {
    small = small.insert(i, "m" + i.to_string())
  }
  let mut large : BranchMap[Int32, String] = Empty
  for i in 0..<(SMALL_BRANCH_LIMIT + 3) {
    large = large.insert(i, "l" + i.to_string())
  }
  // Single + Large and Large + Single
  let sl = single.merge_with(large, combine)
  assert_eq(sl.get(1), Some("s1+l1"))
  assert_eq(sl.get(0), Some("l0"))
  let ls = large.merge_with(single, combine)
  assert_eq(ls.get(1), Some("l1+s1"))
  // Small + Large and Large + Small
  let ml = small.merge_with(large, combine)
  assert_eq(ml.get(2), Some("m2+l2"))
  assert_eq(ml.get(SMALL_BRANCH_LIMIT + 2), Some("l10"))
  let lm = large.merge_with(small, combine)
  assert_eq(lm.get(2), Some("l2+m2"))
  // Small + Small promotion to Large
  let mut small2 : BranchMap[Int32, String] = Empty
  for i in 3..<(3 + SMALL_BRANCH_LIMIT) {
    small2 = small2.insert(i, "b" + i.to_string())
  }
  let mm = small.merge_with(small2, combine)
  assert_eq(mm.get(3), Some("m3+b3"))
  assert_eq(mm.get(0), Some("m0"))
  assert_eq(mm.get(3 + SMALL_BRANCH_LIMIT - 1), Some("b10"))
}

// Regression tests for short-list fast paths and suffix-sharing in
// filter, partition, uniq, itlist, and end_itlist.

///|
test "filter preserves right-to-left order and suffix sharing across lengths 0..6" {
  for len in 0..<=6 {
    let base = Array::makei(len, i => i)
    let l = @list.List(base)
    // Test all bitmasks of kept elements for small lengths.
    let masks = 1 << len
    for mask in 0..<masks {
      let seen : Array[Int32] = []
      let res = filter(
        x => {
          seen.push(x)
          ((mask >> x) & 1) == 1
        },
        l,
      )
      // Right-to-left evaluation order
      let expected_order = Array::makei(len, i => len - 1 - i)
      assert_eq(seen, expected_order)
      // Exact kept elements
      let expected : Array[Int32] = []
      for i in 0..<len {
        if ((mask >> i) & 1) == 1 {
          expected.push(i)
        }
      }
      assert_eq(res.to_array(), expected)
      // Physical sharing when all elements kept
      if mask == masks - 1 {
        assert_true(physical_equal(res, l))
      }
    }
  }
}

///|
test "partition preserves right-to-left order and suffix sharing across lengths 0..5" {
  for len in 0..<=5 {
    let l = @list.List(Array::makei(len, i => i))
    let masks = 1 << len
    for mask in 0..<masks {
      let seen : Array[Int32] = []
      let (yes, no) = partition(
        x => {
          seen.push(x)
          ((mask >> x) & 1) == 1
        },
        l,
      )
      assert_eq(seen, Array::makei(len, i => len - 1 - i))
      let ey : Array[Int32] = []
      let en : Array[Int32] = []
      for i in 0..<len {
        if ((mask >> i) & 1) == 1 {
          ey.push(i)
        } else {
          en.push(i)
        }
      }
      assert_eq(yes.to_array(), ey)
      assert_eq(no.to_array(), en)
      if mask == masks - 1 {
        assert_true(physical_equal(yes, l))
      }
      if mask == 0 {
        assert_true(physical_equal(no, l))
      }
    }
  }
}

///|
test "uniq preserves deduplication and physical sharing across lengths 0..6" {
  let cases : Array[(Array[Int32], Array[Int32], Bool)] = [
    ([], [], true),
    ([1], [1], true),
    ([1, 2], [1, 2], true),
    ([1, 1], [1], false),
    ([1, 2, 3], [1, 2, 3], true),
    ([1, 1, 2], [1, 2], false),
    ([1, 2, 2], [1, 2], false),
    ([1, 1, 1], [1], false),
    ([1, 2, 3, 4], [1, 2, 3, 4], true),
    ([1, 1, 2, 2, 3, 3], [1, 2, 3], false),
    ([1, 2, 2, 3, 4, 4], [1, 2, 3, 4], false),
  ]
  for c in cases {
    let l = @list.List(c.0)
    let r = uniq(l)
    assert_eq(r.to_array(), c.1)
    if c.2 {
      assert_true(physical_equal(r, l))
    }
  }
}

///|
test "itlist and end_itlist preserve right-to-left evaluation across lengths 1..6" {
  for len in 1..<=6 {
    let l = @list.List(Array::makei(len, i => i))
    let r1 = itlist(
      (x : Int32, acc : String) => x.to_string() + "," + acc,
      l,
      "end",
    )
    let mut want1 = "end"
    for i = len - 1; i >= 0; i = i - 1 {
      want1 = i.to_string() + "," + want1
    }
    assert_eq(r1, want1)
    let l2 = @list.List(Array::makei(len, i => i.to_string()))
    let r2 = end_itlist((x, y) => "(" + x + "+" + y + ")", l2)
    let mut want2 = (len - 1).to_string()
    for i = len - 2; i >= 0; i = i - 1 {
      want2 = "(" + i.to_string() + "+" + want2 + ")"
    }
    assert_eq(r2, want2)
  }
}

///|
test "@xunyoyo/NyaSearch.search/basic_functionality_auto" {
  inspect(@xunyoyo/NyaSearch.search("hello world", "world"), content="6")
  inspect(@xunyoyo/NyaSearch.search("abra cadabra", "cad"), content="5")
  inspect(@xunyoyo/NyaSearch.search("moonbit language", "bit"), content="4")
}

///|
test "@xunyoyo/NyaSearch.search/boundary_cases" {
  inspect(@xunyoyo/NyaSearch.search("abcd", "abcd"), content="0") // exact match
  inspect(@xunyoyo/NyaSearch.search("abcd", "bcd"), content="1") // starting from index 1
  inspect(@xunyoyo/NyaSearch.search("abcd", "d"), content="3") // last character match
  inspect(@xunyoyo/NyaSearch.search("aaaaa", "aaa"), content="0") // repeating characters
}

///|
test "@xunyoyo/NyaSearch.search/empty_text" {
  // 空文本情况
  inspect(@xunyoyo/NyaSearch.search("", "a"), content="-1")
}

///|
test "@xunyoyo/NyaSearch.search/invalid_case_1" {
  // empty pattern
  debug_inspect(
    Ok(@xunyoyo/NyaSearch.search("hello", "")) catch {
      err => Err(err)
    },
    content="Err(EmptyPatternError(\"Empty search pattern is not allowed\"))",
  )
}

///|
test "@xunyoyo/NyaSearch.search/invalid_case_2" {
  // invalid option
  debug_inspect(
    Ok(@xunyoyo/NyaSearch.search("hello", "world", option="invalid")) catch {
      err => Err(err)
    },
    content="Err(OptionChooseError(\"Invalid search algorithm option. Available options: 'auto', 'kmp', 'rabin_karp', 'boyer_moore'\"))",
  )
}

///|
test "@xunyoyo/NyaSearch.search/invalid_case_3" {
  // invalid range
  debug_inspect(
    Ok(@xunyoyo/NyaSearch.search("hello", "h", start=5, end=3)) catch {
      err => Err(err)
    },
    content="Err(InvalidRangeError(\"Invalid search range: ensure start <= end and both are within text bounds\"))",
  )
}

///|
test "@xunyoyo/NyaSearch.search/invalid_case_4" {
  // start negative
  debug_inspect(
    Ok(@xunyoyo/NyaSearch.search("hello", "h", start=-1, end=5)) catch {
      err => Err(err)
    },
    content="Err(InvalidRangeError(\"Invalid search range: ensure start <= end and both are within text bounds\"))",
  )
}

///|
test "@xunyoyo/NyaSearch.search/invalid_case_5" {
  // end exceeds length
  debug_inspect(
    Ok(@xunyoyo/NyaSearch.search("hello", "h", start=0, end=6)) catch {
      err => Err(err)
    },
    content="Err(InvalidRangeError(\"Invalid search range: ensure start <= end and both are within text bounds\"))",
  )
}

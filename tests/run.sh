#!/bin/bash
# tests/run.sh: run summarize.sh on the fixtures and compare with the expected results.
# Prints one line per test, then a summary. Exits 1 if any test failed.
cd "$(dirname "$0")/.."
passed=0
failed=0

check() {
  local name="$1" expected_out="$2" expected_code="$3"
  shift 3
  local out code
  out=$(bash summarize.sh "$@" 2>&1)
  code=$?
  if [ "$out" == "$expected_out" ] && [ "$code" -eq "$expected_code" ]; then
    echo "PASS $name"
    passed=$((passed + 1))
  else
    echo "FAIL $name (exit $code)"
    echo "  expected: $(echo "$expected_out" | tr '\n' '|') exit $expected_code"
    echo "  got:      $(echo "$out" | tr '\n' '|') exit $code"
    failed=$((failed + 1))
  fi
}

check "one file" $'tests/fixtures/a.csv: 7\nALL: 7' 0 tests/fixtures/a.csv
check "two files" $'tests/fixtures/a.csv: 7\ntests/fixtures/b.csv: 12\nALL: 19' 0 \
  tests/fixtures/a.csv tests/fixtures/b.csv
check "no arguments" "usage: summarize.sh FILE..." 2
check "missing file" $'missing: nope.csv\nALL: 0' 3 nope.csv

echo "$passed passed, $failed failed"
[ "$failed" -eq 0 ]

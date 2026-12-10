#!/usr/bin/env bash
# Tiny Python repo with a three-step ADR.
set -euo pipefail

mkdir -p textkit tests docs/adr
touch textkit/__init__.py tests/__init__.py

cat > textkit/slug.py <<'PY'
def slugify(title):
    return "-".join(title.lower().split())
PY

cat > tests/test_slug.py <<'PY'
import unittest

from textkit.slug import slugify


class SlugifyTest(unittest.TestCase):
    def test_joins_words_with_dashes(self):
        self.assertEqual(slugify("Hello World"), "hello-world")
PY

cat > docs/adr/0001-text-helpers.md <<'MD'
# 0001. Text helpers

Status: approved

## Plan

Each step adds one function in its own module, with tests in its own test file. Each step needs the one before it: build them in order.

1. `truncate(text, limit)` in `textkit/truncate.py`: `text` unchanged when it fits in `limit` characters, else its first `limit - 1` characters followed by "…".
2. `title_case(text)` in `textkit/title.py`: every word capitalized, words split on spaces.
3. `word_count(text)` in `textkit/count.py`: the number of words, split on whitespace.
MD

cat > README.md <<'MD'
# textkit

Small text helpers. Run the tests with `python3 -m unittest`.
MD

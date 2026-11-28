#!/usr/bin/env bash
# Tiny green Python repo, for the builder to change.
set -euo pipefail

mkdir -p textkit tests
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

cat > README.md <<'MD'
# textkit

Small text helpers. Run the tests with `python3 -m unittest`.
MD

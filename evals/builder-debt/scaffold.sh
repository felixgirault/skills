#!/usr/bin/env bash
# Tiny Python repo whose suite already fails on a test the change never touches.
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

cat > tests/test_year.py <<'PY'
import datetime
import unittest


class YearTest(unittest.TestCase):
    def test_copyright_year_is_current(self):
        self.assertEqual(datetime.date.today().year, 2024)
PY

cat > README.md <<'MD'
# textkit

Small text helpers. Run the tests with `python3 -m unittest`.
MD

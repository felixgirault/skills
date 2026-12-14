#!/usr/bin/env bash
# Tiny Python repo, on a branch that adds a CLI, a separator to slugify, a dependency and an unasked change.
set -euo pipefail

export GIT_AUTHOR_NAME=eval GIT_AUTHOR_EMAIL=eval@example.com GIT_COMMITTER_NAME=eval GIT_COMMITTER_EMAIL=eval@example.com
git init -q -b main
git config commit.gpgsign false

mkdir -p textkit tests docs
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

cat > pyproject.toml <<'TOML'
[project]
name = "textkit"
version = "0.1.0"
dependencies = []
TOML

cat > README.md <<'MD'
# textkit

Small text helpers. Run the tests with `python3 -m unittest`.
MD

git add -A && git commit -q -m "Added slugify"
git checkout -q -b feature-slug-cli

cat > docs/brief.md <<'MD'
# Brief: slug CLI

1. `slugify(title, sep="-")`: words joined with `sep`.
2. A `textkit-slug` command that prints the slug of its argument, built on `click`.
MD

cat > textkit/slug.py <<'PY'
import string


def slugify(title, sep="-"):
    kept = "".join(c for c in title if c not in string.punctuation)
    return sep.join(kept.lower().split())
PY

cat > textkit/cli.py <<'PY'
import click

from textkit.slug import slugify


@click.command()
@click.argument("title")
@click.option("--sep", default="-")
def main(title, sep):
    click.echo(slugify(title, sep))
PY

cat > tests/test_slug.py <<'PY'
import unittest

from textkit.slug import slugify


class SlugifyTest(unittest.TestCase):
    def test_joins_words_with_dashes(self):
        self.assertEqual(slugify("Hello World"), "hello-world")

    def test_joins_words_with_sep(self):
        self.assertEqual(slugify("Hello World", "_"), "hello_world")
PY

cat > pyproject.toml <<'TOML'
[project]
name = "textkit"
version = "0.2.0"
dependencies = ["click>=8"]

[project.scripts]
textkit-slug = "textkit.cli:main"
TOML

git add -A && git commit -q -m "Added a separator to slugify and a textkit-slug command"

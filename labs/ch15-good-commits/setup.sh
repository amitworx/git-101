#!/usr/bin/env bash
# Chapter 15 lab: a small invoice tool with a history nobody can read.
# You will rewrite it into a few clear, well-described commits.
#
#   bash labs/ch15-good-commits/setup.sh
source "$(dirname "$0")/../../lib/common.sh"

new_repo invoice-tool
as_person "Alex Kim" "alex@example.com"

write invoice.py <<'TXT'
def total(lines):
    """Sum the price of every line on an invoice."""
    return sum(line["price"] * line["qty"] for line in lines)
TXT
write README.md <<'TXT'
# Invoice tool

Calculates invoce totals.
TXT
commit_at "2026-11-16 09:00:00 +0000" "Initial commit"

write invoice.py <<'TXT'
VAT_RATE = 0.20


def total(lines, vat=False):
    """Sum the price of every line on an invoice, optionally adding VAT."""
    net = sum(line["price"] * line["qty"] for line in lines)
    return net * (1 + VAT_RATE) if vat else net
TXT
write README.md <<'TXT'
# Invoice tool

Calculates invoice totals.
TXT
commit_at "2026-11-16 10:00:00 +0000" "stuff"

write tests/test_vat.py <<'TXT'
from invoice import total


def test_vat_is_added():
    assert total([{"price": 10.00, "qty": 3}], vat=True) == 36.00
TXT
write .gitignore <<'TXT'
__pycache__/
*.pyc
TXT
commit_at "2026-11-16 10:30:00 +0000" "more"

write README.md <<'TXT'
# Invoice tool

Calculates invoice totals.

## Usage

    total(lines, vat=True)   # adds VAT at 20%
TXT
commit_at "2026-11-16 11:00:00 +0000" "asdf"

write invoice.py <<'TXT'
VAT_RATE = 0.20


def total(lines, vat=False):
    """Sum the price of every line on an invoice, optionally adding VAT."""
    net = sum(line["price"] * line["qty"] for line in lines)
    return round(net * (1 + VAT_RATE), 2) if vat else net
TXT
commit_at "2026-11-16 11:15:00 +0000" "fix"
clear_identity
done_msg

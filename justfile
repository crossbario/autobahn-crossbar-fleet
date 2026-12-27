set shell := ["bash", "-uc"]
import '.cicd/workflow.just'

# List the recipes
default:
    @just --list

# Check fleet.toml against the inventory contract of the pinned tools (.cicd)
check-inventory:
    python3 .cicd/fleet/lib/check-inventory.py fleet.toml

# Move the six packages in head-is-gold/uv.lock to the newest commits of master
head-is-gold-update: && head-is-gold-check
    cd head-is-gold && uv lock --upgrade-package txaio --upgrade-package autobahn --upgrade-package zlmdb --upgrade-package xbr --upgrade-package cfxdb --upgrade-package crossbar

# Check that head-is-gold/uv.lock fits its pyproject.toml, and list the commits
head-is-gold-check:
    cd head-is-gold && uv lock --check
    @grep -oE 'crossbario/[a-z-]+\.git\?branch=master#[0-9a-f]{40}' head-is-gold/uv.lock | sort -u | sed -E 's|crossbario/(.*)\.git.*#(.*)|\2  \1|'

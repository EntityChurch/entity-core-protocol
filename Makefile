# This repository is a specification: there is nothing to build and no test suite.
# `make check` runs the specification checks (version headers, section citations,
# change provenance) over the working tree before a commit. Those checks live in a
# separate tool, `entity-system-arch-tools`, which this Makefile expects as a sibling
# checkout; point TOOLS at it if yours is elsewhere. Without it, `check` refuses.
PYTHON ?= python3
TOOLS  ?= ../entity-system-arch-tools/spec-tool/cli.py

.PHONY: help preflight check replay require-tools

help:                      ## list the targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | sed -E 's/:.*## /\t/'

preflight: require-tools   ## the specification checks: the working tree against HEAD
	@$(PYTHON) $(TOOLS) preflight

check: preflight           ## the same as preflight

replay: require-tools      ## make replay C=<commit>: one commit against its parent
	@test -n "$(C)" || { echo "replay: set C=<commit>" >&2; exit 2; }
	@$(PYTHON) $(TOOLS) preflight --commit $(C)

require-tools:
	@test -f "$(TOOLS)" || { echo "check: the specification tool is not at $(TOOLS)." >&2; \
	  echo "  Check out entity-system-arch-tools beside this repository, or run make TOOLS=<path>/spec-tool/cli.py." >&2; \
	  echo "  Nothing was checked." >&2; exit 2; }

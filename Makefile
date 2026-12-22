SHELL := /bin/sh
.DEFAULT_GOAL := help

# Location of stow --target
STOW_TARGET ?= $(HOME)

# Use --no-folding to keep target dirs real (link files, not whole dirs); keeps runtime cache/state files out of repo.
STOW_FLAGS ?= --verbose --no-folding

# Non-package directories at repo root to exclude from auto-discovery.
STOW_EXCLUDE_DIRS := config install windows .config .github

# Auto-discovered package directories (override via STOW_PKGS="git lazygit").
STOW_ALL_PKGS := $(filter-out $(STOW_EXCLUDE_DIRS),$(patsubst %/,%,$(wildcard */)))
STOW_PKGS ?= $(STOW_ALL_PKGS)

# Links listing common filters to avoid filtering hardcoded paths
STOW_DIR_NAME := $(notdir $(CURDIR))
PRUNE_DIRS := $(CURDIR) $(STOW_TARGET)/.cache $(STOW_TARGET)/.local/state
PRUNE_EXPR := $(addprefix -o -path ,$(PRUNE_DIRS))
PRUNE_EXPR := \( $(wordlist 2,$(words $(PRUNE_EXPR)),$(PRUNE_EXPR)) \)

.PHONY: help stow unstow restow dry-run list show-links show-broken-links

## help: Show this help message.
help:
	@awk -F'## ' '/^## / { split($$2, a, ": "); printf "  %-12s %s\n", a[1], a[2] }' $(MAKEFILE_LIST)

## list: List detected (or overridden) packages.
list:
	@printf '%s\n' $(STOW_PKGS)

## stow: Stow all packages, or selected ones via STOW_PKGS="a b".
stow:
	stow $(STOW_FLAGS) -t "$(STOW_TARGET)" $(STOW_PKGS)

## unstow: Unstow all packages, or selected ones via STOW_PKGS="a b".
unstow:
	stow $(STOW_FLAGS) -D -t "$(STOW_TARGET)" $(STOW_PKGS)

## restow: Re-stow (prune stale links & re-link) selected or all packages.
restow:
	stow $(STOW_FLAGS) -R -t "$(STOW_TARGET)" $(STOW_PKGS)

## dry-run: Simulate stowing selected or all packages without modifying STOW_TARGET.
dry-run:
	stow $(STOW_FLAGS) -n -t "$(STOW_TARGET)" $(STOW_PKGS)

## show-links: List all symlinks in STOW_TARGET pointing into this stow repo.
show-links:
	@find "$(STOW_TARGET)" $(PRUNE_EXPR) -prune -o \
		-type l -lname "*/$(STOW_DIR_NAME)/*" -printf '%p -> %l\n' | sort

## show-broken-links: List broken symlinks in STOW_TARGET pointing into this stow repo.
show-broken-links:
	@find "$(STOW_TARGET)" $(PRUNE_EXPR) -prune -o \
		-xtype l -lname "*/$(STOW_DIR_NAME)/*" -printf '%p -> %l\n' | sort


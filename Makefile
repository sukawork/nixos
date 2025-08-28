.PHONY: help switch boot test update clean gc format check

HOSTNAME := t480
FLAKE := .#$(HOSTNAME)

help: ## Show this help
	@echo "NixOS Configuration Commands:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

switch: ## Build and switch to new configuration
	sudo nixos-rebuild switch --flake $(FLAKE)

boot: ## Build and switch on next boot
	sudo nixos-rebuild boot --flake $(FLAKE)

test: ## Build and test without switching
	sudo nixos-rebuild test --flake $(FLAKE)

update: ## Update flake inputs
	nix flake update

clean: ## Clean old generations (keep 7 days)
	sudo nix-collect-garbage --delete-older-than 7d

gc: ## Aggressive garbage collection
	sudo nix-collect-garbage -d
	sudo nix-store --optimise

format: ## Format Nix files
	nixpkgs-fmt .

check: ## Check flake
	nix flake check

show: ## Show flake info
	nix flake show

history: ## Show generation history
	sudo nix-env --list-generations --profile /nix/var/nix/profiles/system

rollback: ## Rollback to previous generation
	sudo nixos-rebuild switch --rollback
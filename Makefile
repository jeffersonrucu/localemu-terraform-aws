COMPOSE := docker compose
ENDPOINT := http://localhost:4566
TF := terraform -chdir=terraform

.DEFAULT_GOAL := help

.PHONY: help up down restart logs ps shell health pull clean \
	tf-init tf-plan tf-apply tf-destroy tf-fmt tf-validate

help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}'

up: ## Start localemu in the background
	$(COMPOSE) up -d

down: ## Stop and remove containers
	$(COMPOSE) down

restart: ## Restart localemu
	$(COMPOSE) restart

logs: ## Follow localemu logs
	$(COMPOSE) logs -f localemu

ps: ## Show container status
	$(COMPOSE) ps

shell: ## Open a shell inside the localemu container
	$(COMPOSE) exec localemu sh

health: ## Check the localemu gateway health endpoint
	@curl -sf $(ENDPOINT)/_localemu/health || echo "localemu is not responding"

pull: ## Pull the latest localemu image
	$(COMPOSE) pull

clean: ## Stop containers and remove the persistence volume
	$(COMPOSE) down -v

tf-init: ## Initialize Terraform
	$(TF) init

tf-plan: ## Preview Terraform changes
	$(TF) plan

tf-apply: ## Apply Terraform changes
	$(TF) apply

tf-destroy: ## Destroy Terraform-managed resources
	$(TF) destroy

tf-fmt: ## Format Terraform files
	$(TF) fmt

tf-validate: ## Validate Terraform configuration
	$(TF) validate

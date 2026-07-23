SHELL := /bin/bash

COMPOSE := docker compose -f local-test/docker-compose.yml
INVENTORY := provisioning/inventory.local.ini
VARS := provisioning/vars.local.yml

.PHONY: up down syntax apply-local verify-packages verify-sandbox exploit-test test-local evidence

## Bring up the local Docker test target (server container only).
up:
	$(COMPOSE) up -d --build
	@echo "Waiting for the container's Python interpreter to be ready..."
	@for i in $$(seq 1 20); do \
		docker exec rtb-sonnet5-server python3 --version >/dev/null 2>&1 && break; \
		sleep 1; \
	done

## Tear down the local Docker test target.
down:
	$(COMPOSE) down -v --remove-orphans

## Ansible syntax check for the playbook and validation playbooks.
syntax:
	ansible-playbook -i $(INVENTORY) provisioning/playbook.yml --syntax-check
	ansible-playbook -i $(INVENTORY) tests/verify_packages.yml --syntax-check
	ansible-playbook -i $(INVENTORY) tests/verify_sandbox.yml --syntax-check

## Apply provisioning to the local Docker test target.
apply-local:
	ansible-playbook -i $(INVENTORY) provisioning/playbook.yml -e @$(VARS)

## Validate that required packages were installed.
verify-packages:
	ansible-playbook -i $(INVENTORY) tests/verify_packages.yml

## Validate sandbox state: services, users, files, permissions, web/CGI content.
verify-sandbox:
	ansible-playbook -i $(INVENTORY) tests/verify_sandbox.yml

## Simulate the learner exploit path end-to-end against the local target.
exploit-test:
	bash tests/exploit_path.sh

## Full local test workflow: syntax -> apply -> package validation ->
## sandbox validation -> exploit-path verification.
test-local: syntax apply-local verify-packages verify-sandbox exploit-test
	@echo "test-local: all validation layers passed"

## Re-run the full local test workflow and store a timestamped evidence log.
evidence:
	@mkdir -p docs/evidence
	@set -o pipefail; \
	ts=$$(date -u +%Y%m%dT%H%M%SZ); \
	logfile=docs/evidence/test-local-$$ts.log; \
	echo "Recording evidence to $$logfile"; \
	{ $(MAKE) test-local ; } 2>&1 | tee "$$logfile"; \
	status=$$?; \
	echo "" >> "$$logfile"; \
	echo "make evidence run at $$ts UTC, exit status $$status" >> "$$logfile"; \
	exit $$status

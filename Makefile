# Hard-coded: the checkout folder differs in worktrees and other clones.
PROJECT := fallback-pages
REVISION := $(shell git rev-parse --short HEAD)
IMAGE ?= ghcr.io/nuclearredeye/$(PROJECT)
CHANNEL ?= main
PLATFORMS ?= linux/amd64,linux/arm64
PORT ?= 8080

# Runs with the same restrictions the cluster will impose.
DOCKER_RUN := docker run --rm --read-only --tmpfs /tmp --cap-drop ALL --security-opt no-new-privileges --publish $(PORT):8080

# Targets that don't result in output of the same name.
.PHONY: build \
        test \
        start \
        publish

# When no target is specified, the default target to run.
.DEFAULT_GOAL := start

# Target that builds the image for this machine.
build:
	@echo "Building $(PROJECT):local..."
	@docker buildx build --load --tag $(PROJECT):local .

# Target that checks the image serves its pages.
test: build
	@echo "Testing $(PROJECT):local..."
	@$(DOCKER_RUN) --detach --name $(PROJECT)-test $(PROJECT):local > /dev/null
	@trap 'docker stop $(PROJECT)-test > /dev/null' EXIT; set -e; \
	curl --silent --show-error --fail --retry 5 --retry-all-errors --retry-delay 1 \
		--output /dev/null http://localhost:$(PORT)/under-construction/; \
	curl --silent --show-error --fail --retry 5 --retry-all-errors --retry-delay 1 \
		--output /dev/null http://localhost:$(PORT)/errors/5xx.html

# Target that builds and serves the pages locally.
start: build
	@echo "Starting '$(PROJECT)' on 'http://localhost:$(PORT)'..."
	@$(DOCKER_RUN) $(PROJECT):local

# Target that builds the image for every platform and pushes it, after a docker login.
publish:
	@echo "Publishing $(IMAGE):$(CHANNEL) and $(IMAGE):sha-$(REVISION)..."
	@docker buildx build --platform $(PLATFORMS) --push \
		--tag $(IMAGE):$(CHANNEL) --tag $(IMAGE):sha-$(REVISION) \
		--label org.opencontainers.image.source=https://github.com/NuclearRedeye/$(PROJECT) .

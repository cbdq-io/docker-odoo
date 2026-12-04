YEAR := 2026
MONTH := 12
INCREMENT := 1

TAG := $(YEAR)$(MONTH)-$(INCREMENT)

all: lint build test

build:
	docker build \
          --tag odoo:latest \
	  --tag ghcr.io/cbdq-io/odoo:latest \
	  --tag ghcr.io/cbdq-io/odoo:$(TAG) \
	  .

changelog:
	docker run --quiet --rm --volume "${PWD}:/mnt/source" --workdir /mnt/source ghcr.io/cbdq-io/gitchangelog > CHANGELOG.md

clean:
	docker compose down -t 0

cleanall: clean
	docker system prune --all --force
	docker volume prune --all --force

lint:
	docker run --rm -i hadolint/hadolint < Dockerfile

pushLatest:
	docker push ghcr.io/cbdq-io/odoo:latest

pushTag:
	docker push ghcr.io/cbdq-io/odoo:$(TAG)

releaseBranch:
	git flow release start $(TAG)

tag:
	@echo $(TAG)
test:
	docker compose up -d --wait odoo
	pytest -v

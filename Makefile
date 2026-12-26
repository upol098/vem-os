SHELL := /bin/bash
.PHONY: check build clean
check:
	bash tests/check-source.sh
build:
	sudo ./scripts/build-iso.sh
clean:
	sudo lb clean --purge || true
	rm -f ./*.iso ./*.iso.sha256

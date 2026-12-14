PY_COMPILE := upgrade.py bin/claude.py

.PHONY: all
all:
	@$(MAKE) debian-base
	@$(MAKE) -j2 debian claude
	@$(MAKE) claude-devel

.PHONY: debian-base
debian-base:
	@cd ./debian/forky && ./build.sh

.PHONY: debian-all
debian-all:
	@$(MAKE) debian-base
	@$(MAKE) debian

.PHONY: debian
debian:
	@cd ./debian/devel && ./build.sh

.PHONY: claude
claude:
	@cd ./claude && ./build.sh

.PHONY: claude-devel
claude-devel:
	@cd ./claude-devel && ./build.sh

.PHONY: check
check:
	@shellcheck -s bash -e SC1091 etc/bashrc etc/bash_aliases
	@git ls-files '*.sh' | xargs shellcheck
	@python3 -m py_compile $(PY_COMPILE) \
		&& rm -rf __pycache__ bin/__pycache__

.PHONY: clean
clean:
	@rm -rf __pycache__ bin/__pycache__

.PHONY: prune
prune: clean
	@podman system prune --force
	@podman ps --external -q | xargs -I{} podman rm {}

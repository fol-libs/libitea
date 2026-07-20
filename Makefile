FOL ?= ../fol/target/debug/fol
STORE ?= ../fol/lang/library
EXAMPLE ?= hello

EXAMPLES := hello counter timer

.PHONY: check run clean

check:
	@for e in $(EXAMPLES); do \
		echo "== $$e"; \
		(cd examples/$$e && $(abspath $(FOL)) code check --package-store-root $(abspath $(STORE))) || exit 1; \
	done

run:
	cd examples/$(EXAMPLE) && $(abspath $(FOL)) code run --package-store-root $(abspath $(STORE))

clean:
	rm -rf examples/*/.fol

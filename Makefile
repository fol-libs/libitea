FOL ?= ../fol/target/debug/fol
STORE ?= ../fol/lang/library
E ?= hello

.PHONY: check run clean

check:
	$(abspath $(FOL)) code check --package-store-root $(abspath $(STORE))

run:
	$(abspath $(FOL)) code run --step $(E) --package-store-root $(abspath $(STORE))

clean:
	rm -rf .fol

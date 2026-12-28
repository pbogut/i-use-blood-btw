BLOOD ?= blood
PREFIX ?= $(HOME)/.local
TOOLS = git-new git-clone-bare

.PHONY: all test check install clean $(TOOLS)
all: $(TOOLS)

$(TOOLS):
	@mkdir -p bin
	$(BLOOD) build tools.$(subst -,_,$@).main -o bin/$@

test:
	$(BLOOD) test

check:
	$(BLOOD) check
	$(BLOOD) lint

install: all
	install -Dm755 -t "$(DESTDIR)$(PREFIX)/bin" $(addprefix bin/,$(TOOLS))

clean:
	rm -f $(addprefix bin/,$(TOOLS))

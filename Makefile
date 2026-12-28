BLOOD ?= blood
PREFIX ?= $(HOME)/.local
TOOLS = git-new git-clone-bare nvru nvim-lsp-log hypr-prop hypr-focus \
        niri-prop niri-focus niri-named-workspace niri-layout-czar

# Blood synchronizes the workspace store at the start of each build.
.NOTPARALLEL:
.PHONY: all deps test check install clean $(TOOLS)
all: $(TOOLS)

deps:
	$(BLOOD) pkg fetch

$(TOOLS): deps
	@mkdir -p bin
	$(BLOOD) build tools.$(subst -,_,$@).main -o bin/$@

test: deps
	$(BLOOD) test

check: deps
	$(BLOOD) check
	$(BLOOD) lint

install: all
	install -Dm755 -t "$(DESTDIR)$(PREFIX)/bin" $(addprefix bin/,$(TOOLS))

clean:
	rm -f $(addprefix bin/,$(TOOLS))

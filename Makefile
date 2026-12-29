CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5988-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5988 demo
grafico:
	./bin/ara5988 grafico assets/grafico.svg
serve:
	./bin/ara5988 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5988 demo
	./bin/ara5988 grafico /tmp/ara5988-grafico.svg
	diff assets/grafico.svg /tmp/ara5988-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5988-bin
clean:
	rm -f bin/ara5988-bin

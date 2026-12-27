CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5660-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5660 demo
grafico:
	./bin/ara5660 grafico assets/grafico.svg
serve:
	./bin/ara5660 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5660 demo
	./bin/ara5660 grafico /tmp/ara5660-grafico.svg
	diff assets/grafico.svg /tmp/ara5660-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5660-bin
clean:
	rm -f bin/ara5660-bin

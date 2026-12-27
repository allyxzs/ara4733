CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4733-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4733 demo
grafico:
	./bin/ara4733 grafico assets/grafico.svg
serve:
	./bin/ara4733 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4733 demo
	./bin/ara4733 grafico /tmp/ara4733-grafico.svg
	diff assets/grafico.svg /tmp/ara4733-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4733-bin
clean:
	rm -f bin/ara4733-bin

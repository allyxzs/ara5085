CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5085-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5085 demo
grafico:
	./bin/ara5085 grafico assets/grafico.svg
serve:
	./bin/ara5085 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5085 demo
	./bin/ara5085 grafico /tmp/ara5085-grafico.svg
	diff assets/grafico.svg /tmp/ara5085-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5085-bin
clean:
	rm -f bin/ara5085-bin

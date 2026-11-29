PLANTUML_IMAGE := plantuml/plantuml:1.2026.10
PUML := $(shell find . -name '*.puml' -not -path './.git/*')

.PHONY: render preview stop clean

render:
	docker run --rm -v "$(CURDIR)":/data -w /data $(PLANTUML_IMAGE) -charset UTF-8 -tpng $(PUML)

preview:
	docker compose up -d

stop:
	docker compose down

clean:
	find . -name '*.png' -not -path './.git/*' -delete

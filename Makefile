LATEX=pdflatex

YEARS := $(patsubst books-%.toml,%,$(wildcard books-*.toml))

.PHONY: all clean $(YEARS)

all: $(YEARS)

$(YEARS): %: books-%.pdf books-list-%.pdf

clean:
	rm -f *.pdf

books-list-%.pdf: books-%.toml books.py
	./books.py --list -o books-list-$*.tex $<
	$(LATEX) -halt-on-error books-list-$*.tex

books-%.pdf: books-%.toml books.py
	./books.py -o $@ $<

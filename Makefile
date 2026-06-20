STYLE=resume.css

SRCS = $(wildcard *.md)
PDFS = $(SRCS:.md=.pdf)
HTMLS = $(SRCS:.md=.html)

all: $(PDFS) $(HTMLS)

%.pdf: %.md $(STYLE)
	pandoc $< -o $@ --pdf-engine=weasyprint --css $(STYLE)

%.html: %.md $(STYLE)
	pandoc $< -o $@ --standalone --embed-resources --css $(STYLE)

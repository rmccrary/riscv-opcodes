# Makefile for AMD G & E Manuals
#
# This work is licensed under the Creative Commons Attribution-ShareAlike 4.0
# International License. To view a copy of this license, visit
# http://creativecommons.org/licenses/by-sa/4.0/ or send a letter to
# Creative Commons, PO Box 1866, Mountain View, CA 94042, USA.
#
# Description:
#
# This Makefile is designed to automate the process of building and packaging
# the documentation for AMD G & E Manuals. It supports multiple build targets
# for generating documentation in various formats (PDF, HTML).

PDF_LIST = mi450-prog-guide.pdf
HTML_LIST = mi450-prog-guide.html

# Build Targets
TARGETS :=  pdf html

# Declare phony targets
.PHONY: all $(TARGETS) clean clean_pdf clean_html

# Default target builds all
all: $(TARGETS)

clean: clean_pdf clean_html

pdf: $(PDF_LIST)

html: $(HTML_LIST)

# Asciidoctor options
ASCIIDOCTOR-OPTS := --attribute mathematical-format=svg \
					--failure-level=ERROR \
					--require=asciidoctor-diagram \
					--require=text-hyphen \
					--require=asciidoctor-diagram/wavedrom \
					--require=asciimath \
					--require=latexmath \
					--require=mathematical \
					--require=asciidoctor-mathematical \
					--trace \
					-q \
					-a pdf-theme=./spec-theme.yml

# FOR ETX:
					#--require=latexmath \
					#--require=asciidoctor-mathematical \
					#--require=mathematical \
# Antora params
NPX := /usr/bin/npx
ANTORA := $(NPX) antora
SITE := ../build/site

# Temporary files to clean up for LaTeX build
JUNK := *.pdf *.aux *.log *.bbl *.blg *.toc *.out *.fdb-latexmk *.fls *.synctex.gz

mi450-prog-guide.pdf: mi450-internal-index.adoc
	@echo "Starting Programming Guide PDF generation"
	rm -f $@
	asciidoctor-pdf $(ASCIIDOCTOR-OPTS) --out-file=$@ $<

mi450-prog-guide.html:
	@if [ -f $(NPX) ]; then \
		echo "Starting Programming Guide HTML generation" ; \
		rm -rf $(SITE)/* ; \
		( cd .. && $(ANTORA) --fetch antora-playbook.yml ) ; \
		touch $@ ; \
	else \
		echo "NPX not found: Skipping Programming Guide HTML generation" ; \
	fi

clean_pdf:
	echo "Removing $(PDF_LIST)"
	rm -f $(PDF_LIST)

clean_html:
	@if [ -f $(SITE)/index.html ]; then \
		echo "Removing the HTML site files"; \
		rm -rf $(SITE)/* ; \
	fi
	@if [ -f mi450-prog-guide.html ]; then \
		echo "Removing mi450-prog-guide.html"; \
		rm -f mi450-prog-guide.html ; \
	fi


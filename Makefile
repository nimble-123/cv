# Build the CV with XeLaTeX (two runs for page references).
PDF := Nils_Lutz_CV.pdf

.PHONY: pdf clean

pdf:
	mkdir -p build
	xelatex -interaction=nonstopmode -halt-on-error -output-directory=build resume.tex
	xelatex -interaction=nonstopmode -halt-on-error -output-directory=build resume.tex
	cp build/resume.pdf $(PDF)

clean:
	rm -rf build $(PDF)

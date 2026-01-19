.PHONY: build show

build:
	python3 src/rate_constant.py
	mv *.svg report/figures
	./report/build.sh

show: build
	xdg-open report/summary.pdf
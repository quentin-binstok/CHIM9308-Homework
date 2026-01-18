.PHONY: build show

build:
	./report/build.sh

show: build
	xdg-open report/summary.pdf
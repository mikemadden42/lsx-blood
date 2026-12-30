.PHONY: all test check lint clean

all: lsx

lsx: main.blood package.blood
	blood build -o lsx

test: lsx
	blood test
	sh tests/run_tests.sh ./lsx

check:
	blood check
	blood lint

clean:
	rm -f lsx

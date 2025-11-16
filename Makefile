all: clean compile build ld

ld:
	@ld main.o rpn_interpretator.o asmlib/bin/*.o -o main

build:
	@fasm main.asm 
	@fasm rpn_interpretator.asm

compile:
	@cd asmlib && make

clean:
	@rm -f main
	@rm -f main.o
	@rm -f rpn_interpretator.o
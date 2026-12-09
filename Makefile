all: 2010_Street_Fighter_JP.nes

2010_Street_Fighter_JP.nes: main.asm constants.inc prg*.asm chr.bin nes.cfg
	ca65 main.asm -o main.o
	ld65 -C nes.cfg main.o -o 2010_Street_Fighter_JP.nes

# no cc65? the bundled Python assembler builds the same ROM
pybuild:
	python3 tools/asm.py . 2010_Street_Fighter_JP.nes

clean:
	rm -f main.o 2010_Street_Fighter_JP.nes

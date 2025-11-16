CC = fasm
SRC_DIR = ./src/

all: clean build 

build: 
	@mkdir -p ./bin
	@$(CC) $(SRC_DIR)str.asm  
	@$(CC) $(SRC_DIR)sys.asm 
	@$(CC) $(SRC_DIR)printf.asm
	@$(CC) $(SRC_DIR)io.asm

	@mv $(SRC_DIR)str.o ./bin
	@mv $(SRC_DIR)sys.o ./bin
	@mv $(SRC_DIR)printf.o ./bin
	@mv $(SRC_DIR)io.o ./bin
clean:
	@rm -rf ./bin



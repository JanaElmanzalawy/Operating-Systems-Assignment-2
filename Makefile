CC = gcc
CFLAGS = -Wall -Wextra

all: process_creation output_program simple_program

process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

output_program: file1.c file2.c
	$(CC) $(CFLAGS) file1.c file2.c -o output_program

simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

run: all
	@echo "--- process_creation ---"
	./process_creation
	@echo "--- output_program (linker demo) ---"
	./output_program
	@echo "--- simple_program ---"
	./simple_program
	@echo "--- ldd simple_program ---"
	ldd simple_program

clean:
	rm -f process_creation output_program simple_program

.PHONY: all run clean

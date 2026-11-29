CC = gcc
CFLAGS ?= -Wall -Wextra -std=c11

.PHONY: all run run-loader clean

all: process_creation output_program simple_program

process_creation: process_creation.c
	$(CC) $(CFLAGS) $< -o $@

output_program: file1.c file2.c
	$(CC) $(CFLAGS) $^ -o $@

simple_program: simple_program.c
	$(CC) $(CFLAGS) $< -o $@

run: all
	./process_creation
	./output_program
	./simple_program

run-loader: simple_program
	./simple_program
	ldd ./simple_program

clean:
	rm -f process_creation output_program simple_program

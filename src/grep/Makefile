CC = gcc
CFLAGS = -std=c11 -Wall -Werror -Wextra -D_GNU_SOURCE
CFLAGS = -Wall -Werror -Wextra
CC = gcc

all: s21_grep

s21_greb: s21_grep.c
	$(CC) s21_grep.c $(CFLAGS) -o s21_grep

test : $(TARGET)
	bash testsgrep.sh

style:
	clang-format -n *.c *.h




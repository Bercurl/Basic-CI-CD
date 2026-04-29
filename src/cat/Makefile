CC = gcc
CFLAGS = -std=c11 -Wall -Werror -Wextra -D_GNU_SOURCE
CFLAGS = -Wall -Werror -Wextra
CC = gcc

all: s21_cat

s21_cat: s21_cat.c
	$(CC) s21_cat.c $(CFLAGS) -o s21_cat

clean:
	/bin/rm -rf s21_cat check*

checks: style leaks cppcheck

style:
	clang-format -n *.c *.h

leaks: s21_cat
	leaks --atExit -- ./s21_cat -bents /test_files/*

cppcheck:
	cppcheck --enable=all --suppress=missingIncludeSystem . *.c

test : $(TARGET)
	bash testscat.sh
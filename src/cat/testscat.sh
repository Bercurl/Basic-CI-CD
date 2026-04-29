#!/bin/bash

SUCCESS=0
FAIL=0
COUNTER=0
DIFF=""



./s21_cat test.txt > s21_cat.log
cat test.txt > cat.log
    DIFF="$(diff -s s21_cat.log cat.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_cat.log and cat.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS cat"
    else
        let "FAIL++"
        echo "FAIL  cat flag"
    fi
rm -f s21_cat.log cat.log
./s21_cat -b test.txt > s21_cat_b.log
cat -b test.txt > cat_b.log
    DIFF="$(diff -s s21_cat_b.log cat_b.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_cat_b.log and cat_b.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS cat flag -b"
    else
        let "FAIL++"
        echo "FAIL  cat flag -b"
    fi
rm -f s21_cat_b.log cat_b.log
./s21_cat -e test.txt > s21_cat_e.log
cat -e test.txt > cat_e.log
    DIFF="$(diff -s s21_cat_e.log cat_e.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_cat_e.log and cat_e.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS cat flag -e"
    else
        let "FAIL++"
        echo "FAIL  cat flag -e"
    fi
rm -f s21_cat_e.log cat_e.log

./s21_cat -n test.txt > s21_cat_n.log
cat -n test.txt > cat_n.log
    DIFF="$(diff -s s21_cat_n.log cat_n.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_cat_n.log and cat_n.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS cat flag -n"
    else
        let "FAIL++"
        echo "FAIL  cat flag -n"
    fi
rm -f s21_cat_n.log cat_n.log
./s21_cat -s test.txt > s21_cat_s.log
cat -s test.txt > cat_s.log
    DIFF="$(diff -s s21_cat_s.log cat_s.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_cat_s.log and cat_s.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS cat flag -s"
    else
        let "FAIL++"
        echo "FAIL cat flag -s"
    fi
# rm -f s21_cat_s.log cat_s.log
./s21_cat -t test.txt > s21_cat_t.log
cat -t test.txt > cat_t.log
    DIFF="$(diff -s s21_cat_t.log cat_t.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_cat_t.log and cat_t.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS cat flag -t"
    else
        let "FAIL++"
        echo "FAIL cat flag -t"
    fi
# rm -f s21_cat_t.log cat_t.log
./s21_cat -v test.txt > s21_cat_v.log
cat -v test.txt > cat_v.log
    DIFF="$(diff -s s21_cat_v.log cat_v.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_cat_v.log and cat_v.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS cat flag -v"
    else
        let "FAIL++"
        echo "FAIL cat flag -v"
    fi
# rm -f s21_cat_v.log cat_v.log

echo
echo "FAILED: $FAIL"
echo "SUCCESS: $SUCCESS"
echo "ALL: $COUNTER"




#!/bin/bash

SUCCESS=0
FAIL=0
COUNTER=0
DIFF=""



./s21_grep lol test.txt > s21_grep.log
grep lol test.txt > grep.log
    DIFF="$(diff -s s21_grep.log grep.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep.log and grep.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep"
    else
        let "FAIL++"
        echo "FAIL  grep flag"
    fi
rm -f s21_grep.log grep.log
./s21_grep -e lol test.txt > s21_grep_e.log
grep -e lol test.txt > grep_e.log
    DIFF="$(diff -s s21_grep_e.log grep_e.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_e.log and grep_e.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -e"
    else
        let "FAIL++"
        echo "FAIL  grep flag -e"
    fi
rm -f s21_grep_e.log grep_e.log

./s21_grep -i LoL test.txt > s21_grep_i.log
grep -i LoL test.txt > grep_i.log
    DIFF="$(diff -s s21_grep_i.log grep_i.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_i.log and grep_i.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -i"
    else
        let "FAIL++"
        echo "FAIL  grep flag -i"
    fi
rm -f s21_grep_i.log grep_i.log

./s21_grep -v lol test.txt test1.txt > s21_grep_v.log
grep -v lol test.txt test1.txt > grep_v.log
    DIFF="$(diff -s s21_grep_v.log grep_v.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_v.log and grep_v.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -v"
    else
        let "FAIL++"
        echo "FAIL grep flag -v"
    fi
rm -f s21_grep_v.log grep_v.log

./s21_grep -c lol test.txt > s21_grep_c.log
grep -c lol test.txt > grep_c.log
    DIFF="$(diff -s s21_grep_c.log grep_c.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_c.log and grep_c.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -c"
    else
        let "FAIL++"
        echo "FAIL grep flag -c"
    fi
rm -f s21_grep_c.log grep_c.log

./s21_grep -l lol test.txt > s21_grep_l.log
grep -l lol test.txt > grep_l.log
    DIFF="$(diff -s s21_grep_l.log grep_l.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_l.log and grep_l.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -l"
    else
        let "FAIL++"
        echo "FAIL grep flag -l"
    fi
rm -f s21_grep_l.log grep_l.log

./s21_grep -n lol test.txt > s21_grep_n.log
grep -n lol test.txt > grep_n.log
    DIFF="$(diff -s s21_grep_n.log grep_n.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_n.log and grep_n.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -n"
    else
        let "FAIL++"
        echo "FAIL grep flag -n"
    fi
rm -f s21_grep_n.log grep_n.log

./s21_grep -h lol test.txt test1.txt > s21_grep_h.log
grep -h lol test.txt test1.txt > grep_h.log
    DIFF="$(diff -s s21_grep_h.log grep_h.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_h.log and grep_h.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -h"
    else
        let "FAIL++"
        echo "FAIL grep flag -h"
    fi
rm -f s21_grep_h.log grep_h.log

./s21_grep -s lol test.txt file.net > s21_grep_s.log
grep -s lol test.txt file.net > grep_s.log
    DIFF="$(diff -s s21_grep_s.log grep_s.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_s.log and grep_s.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -s"
    else
        let "FAIL++"
        echo "FAIL grep flag -s"
    fi
rm -f s21_grep_s.log grep_s.log

./s21_grep -f pars.txt test.txt > s21_grep_f.log
grep -f pars.txt test.txt > grep_f.log
    DIFF="$(diff -s s21_grep_f.log grep_f.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_f.log and grep_f.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -f"
    else
        let "FAIL++"
        echo "FAIL grep flag -f"
    fi
rm -f s21_grep_f.log grep_f.log

./s21_grep -o lol test.txt > s21_grep_o.log
grep -o lol test.txt > grep_o.log
    DIFF="$(diff -s s21_grep_o.log grep_o.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_o.log and grep_o.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -o"
    else
        let "FAIL++"
        echo "FAIL grep flag -o"
    fi
rm -f s21_grep_o.log grep_o.log

./s21_grep -oe l.l test.txt > s21_grep_oe.log
grep -o l.l test.txt > grep_oe.log
    DIFF="$(diff -s s21_grep_oe.log grep_oe.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_oe.log and grep_oe.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -oe"
    else
        let "FAIL++"
        echo "FAIL grep flag -o"
    fi
rm -f s21_grep_oe.log grep_oe.log

./s21_grep -iv lol test.txt > s21_grep_iv.log
grep -iv lol test.txt > grep_iv.log
    DIFF="$(diff -s s21_grep_iv.log grep_iv.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_iv.log and grep_iv.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -iv"
    else
        let "FAIL++"
        echo "FAIL grep flag -iv"
    fi
rm -f s21_grep_iv.log grep_iv.log

./s21_grep -vf pars.txt test.txt > s21_grep_vf.log
grep -vf pars.txt test.txt > grep_vf.log
    DIFF="$(diff -s s21_grep_vf.log grep_vf.log)"
    let "COUNTER++"
  if [ "$DIFF" == "Files s21_grep_vf.log and grep_vf.log are identical" ]
  then
        let "SUCCESS++"
        echo "SUCCESS grep flag -vf"
    else
        let "FAIL++"
        echo "FAIL grep flag -vf"
    fi
rm -f s21_grep_vf.log grep_vf.log

echo
echo "FAILED: $FAIL"
echo "SUCCESS: $SUCCESS"
echo "ALL: $COUNTER"




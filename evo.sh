#!/bin/bash
for((i=1;1<=i;i++));do
mkdir folder$i
cd folder$i
touch x1.txt
echo -e "Line 1 of x1\n"
done
for((i=1;1<=i;i++));do
cd folder$i
echo "list files"
ls -l
echo "content of x$i.txt"
cat x$i.txt
done
mv x1.txt x1.f.txt
mv x2.txt x2.f.txt
for((i=1;1<=i;i++));do
cd folder$i
echo "list files"
ls -l
done

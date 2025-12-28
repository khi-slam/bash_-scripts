#!/bin/bash
read -p "enter two numbers" a b
sum=0
for ((i=0 ;i<10;i++));do
c=$((a+b))
sum=$((sum+c))
done
echo "$sum"


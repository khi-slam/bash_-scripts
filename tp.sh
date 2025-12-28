#!/bin/bash
clear
echo "chose a command make_folder, make_file, rename_file"
read -p "enter a command" command
if (($command=make_folder))
    make_folder(){    
read -p "enter folder name " folder
mkdir $folder
ls -l}
elif (($command=make_file))
    make_file(){
echo "enter names of files" file1 file2    
touch $file1.txt $file2.txt
echo -e "Line 1 of $file1\nLine 2 of $file1" > $file1.txt
echo -e "Line 1 of $file2\nLine 2 of $file2" > $file2.txt
ls -l
cat $file1.txt
cat $file2.txt}
elif (($command=rename_file))
    rename_file(){
read -p "enter names of file ,"  file1 file2
read -p "enter the alter names" file3 file4
mv $file1 $file3
mv $file2 $file4
ls -l}
fi 




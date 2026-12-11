#!/bin/bash
echo "delete a file [(Nf) for cancel]: "
read -f fxq
if [ -f $fxq ]
then
 echo "files founded: $fxq"
 rm -f $fxq
elif [ $fxq = "Nf" ] then
    break
else
 echo "$fxq"
fi
ls
read -d dir
if [ -d $dir ]
then
 echo "directories: $dir"
 rm $dir
else
 echo "no such directory"
fi
ls
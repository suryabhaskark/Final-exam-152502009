#! /bin/bash

touch temp.txt
sed 's/_1//g' makefile.txt | cat > temp.txt
cat temp.txt > makefile.txt
rm temp.txt
echo "io.o: io.c io.h" >> makefile.txt

sed 's/label/mylabel/g' io.c io.h logger.c logger.h main.c io.c

touch temp1.txt
cat makefile.txt > temp1.txt
sed 's/$(CC) $(CFLAGS) -o program $(OBJ)/$(CC) $(CFLAGS) $^ -o program/' makefile.txt | cat > temp1.txt
cat temp1.txt > makefile.txt
rm temp1.txt
echo "#All bugs are fixed" >> makefile.txt

mv makefile.txt Makefile


#!/bin/bash
set -e

bison -d -y -v -Wcounterexamples parser.y

g++ -std=c++17 -Wno-free-nonheap-object -c y.tab.c -o y.o

flex lexer.l

g++ -std=c++17 -c lex.yy.c -o l.o

g++ y.o l.o -o compiler_lab1

./compiler_lab1 input.txt

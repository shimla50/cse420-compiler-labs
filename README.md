# CSE420 Compiler Design Labs

A small compiler front end for a subset of C, built step by step over four labs with Flex, Bison and C++. Lab work for CSE420 (Compiler Design) at BRAC University.

```text
source code -> tokens -> grammar check -> symbol table -> semantic checks -> syntax tree -> three-address code
               Lab 1     Lab 1            Lab 2           Lab 3              Lab 4          Lab 4
```

| Lab | Folder | What it adds |
| --- | --- | --- |
| 1 | [`lab1-lexer-parser`](lab1-lexer-parser) | Lexical analysis and syntax analysis |
| 2 | [`lab2-symbol-table`](lab2-symbol-table) | Symbol table with nested scopes |
| 3 | [`lab3-semantic-analysis`](lab3-semantic-analysis) | Type checking and semantic error reports |
| 4 | [`lab4-three-address-code`](lab4-three-address-code) | Abstract syntax tree and three-address code |

## Supported language

- Types: `int`, `float`, `char`, `void`, and one-dimensional arrays
- Functions with parameters, function calls and `return`
- `if` / `else`, `for`, `while`
- Arithmetic, relational and logical operators, `++` and `--`
- `printf(x);` with a single variable

## Build and run

Needs Linux (or WSL on Windows) with Bison, Flex and g++ (C++17).

```bash
sudo apt install bison flex g++
```

Each lab has a script that builds the compiler and runs it on the sample input. Run it from inside the lab folder:

```bash
cd lab4-three-address-code
bash script.sh
```

| Lab | Sample input | Output files |
| --- | --- | --- |
| 1 | `input.txt` | `log.txt` |
| 2 | `input.c` | `log.txt` |
| 3 | `input.c` | `log.txt`, `error.txt` |
| 4 | `input.c` | `log.txt`, `error.txt`, `code.txt` |

In each folder, `lexer.l` holds the token rules and `parser.y` holds the grammar and its actions.

## Lab details

### Lab 1: Lexer and parser

Recognises tokens and checks the program against the grammar. The log lists every token and grammar rule with its line number.

### Lab 2: Symbol table

Stores variables, arrays and functions in hash tables, one table per scope. A new scope opens at each `{` and closes at the matching `}`. Lookup starts in the current scope and moves outward.

### Lab 3: Semantic analysis

Reports errors such as undeclared variables, repeated declarations, wrong use of arrays, and wrong number of function arguments.

The lab has two modes:

- **Default:** follows the format of the course's reference output, which reports a type mismatch for every function argument and an error for every array index. The sample input therefore shows 4 errors, although it is valid.
- **Extended:** compares the actual types. It also checks assignment types, modulus operands, division by zero, and `void` functions used in expressions. The sample input shows 0 errors.

```bash
LAB3_EXTENDED_CHECKS=1 bash script.sh
```

### Lab 4: Three-address code

Works in two passes. The first pass parses the input, checks it and builds a syntax tree. If there are no errors, the second pass walks the tree and writes three-address code.

Input:

```c
n = 3;
while (n >= 1) {
    n--;
}
```

Output:

```text
t55 = 3
n = t55
L9:
t56 = n
t57 = 1
t58 = t56 >= t57
if t58 goto L10
goto L11
L10:
t60 = 1
t61 = t56 - t60
n = t61
goto L9
L11:
```

## Known limitations

- Lab 4 reuses the temporary that already holds a variable, and does not reset it at loops and branches. If a variable is read before a loop and changed inside it, the loop condition can use the old value. The same can happen after an `if` / `else` that assigns the variable in both branches.
- In Lab 4, `printf(x)` only loads the variable. No print instruction is generated.
- `&&` and `||` evaluate both sides (no short-circuit).

## Authors

Completed as group work by two students of CSE, BRAC University:

- **Shimla Aktar** ([GitHub](https://github.com/shimla50), [LinkedIn](https://www.linkedin.com/in/shimla-aktar))
- - **Fouzia Ahmed Reya** ([GitHub](https://github.com/FouziaAhmedReya))

*Shared for learning and reference. If you are taking this course, please do your own work.*

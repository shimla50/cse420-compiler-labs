%{
#include <bits/stdc++.h>
#include"symbol_info.h"

using namespace std;

#define YYSTYPE symbol_info*

int yyparse(void);
int yylex(void);
void yyerror(const char *s);

extern FILE *yyin;


ofstream outlog;

int line_num = 1;

// declare any other variables or functions needed here

%}


%token IF ELSE VOID FOR WHILE SWITCH
%token DO BREAK DEFAULT INT CHAR GOTO
%token FLOAT DOUBLE RETURN CONTINUE CASE PRINTLN

%token ID CONST_INT CONST_FLOAT

%token ADDOP MULOP INCOP DECOP
%token RELOP ASSIGNOP LOGICOP NOT

%token LPAREN RPAREN LCURL RCURL
%token LTHIRD RTHIRD COMMA COLON SEMICOLON

%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%


start : program
    {
        outlog << "At line no: " << line_num
               << " start : program " << endl << endl;
    }
    ;



program : program unit
    {
        outlog << "At line no: " << line_num
               << " program : program unit " << endl << endl;

        string code = $1->getnameofsymbol() + "\n"
                    + $2->getnameofsymbol();

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "program");
    }
    | unit
    {
        outlog << "At line no: " << line_num
               << " program : unit " << endl << endl;

        outlog << $1->getnameofsymbol() << endl << endl;

        $$ = new symbol_info($1->getnameofsymbol(), "program");
    }
    ;


unit : variable_decl
    {
        outlog << "At line no: " << line_num
               << " unit : variable_decl " << endl << endl;

        outlog << $1->getnameofsymbol() << endl << endl;

        $$ = new symbol_info($1->getnameofsymbol(), "unit");
    }
    | func_definition
    {
        outlog << "At line no: " << line_num
               << " unit : func_definition " << endl << endl;

        outlog << $1->getnameofsymbol() << endl << endl;

        $$ = new symbol_info($1->getnameofsymbol(), "unit");
    }
    ;



variable_decl : type_specifier declaration_list SEMICOLON
    {
        string code = $1->getnameofsymbol() + " "
                    + $2->getnameofsymbol() + ";";

        outlog << "At line no: " << line_num
               << " variable_decl : type_specifier declaration_list SEMICOLON "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "variable_decl");
    }
    ;



type_specifier : INT
    {
        outlog << "At line no: " << line_num
               << " type_specifier : INT " << endl << endl;

        outlog << "int" << endl << endl;
        $$ = new symbol_info("int", "type_specifier");
    }
    | FLOAT
    {
        outlog << "At line no: " << line_num
               << " type_specifier : FLOAT " << endl << endl;

        outlog << "float" << endl << endl;
        $$ = new symbol_info("float", "type_specifier");
    }
    | VOID
    {
        outlog << "At line no: " << line_num
               << " type_specifier : VOID " << endl << endl;

        outlog << "void" << endl << endl;
        $$ = new symbol_info("void", "type_specifier");
    }
    | CHAR
    {
        outlog << "At line no: " << line_num
               << " type_specifier : CHAR " << endl << endl;

        outlog << "char" << endl << endl;
        $$ = new symbol_info("char", "type_specifier");
    }
    ;


declaration_list : declaration_list COMMA ID
    {
        string code = $1->getnameofsymbol() + ","
                    + $3->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " declaration_list : declaration_list COMMA ID "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "declaration_list");
    }
    | declaration_list COMMA ID LTHIRD CONST_INT RTHIRD
    {
        string code = $1->getnameofsymbol() + ","
                    + $3->getnameofsymbol() + "["
                    + $5->getnameofsymbol() + "]";

        outlog << "At line no: " << line_num
               << " declaration_list : declaration_list COMMA ID LTHIRD CONST_INT RTHIRD "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "declaration_list");
    }
    | ID
    {
        outlog << "At line no: " << line_num
               << " declaration_list : ID " << endl << endl;

        outlog << $1->getnameofsymbol() << endl << endl;

        $$ = new symbol_info($1->getnameofsymbol(), "declaration_list");
    }
    | ID LTHIRD CONST_INT RTHIRD
    {
        string code = $1->getnameofsymbol() + "["
                    + $3->getnameofsymbol() + "]";

        outlog << "At line no: " << line_num
               << " declaration_list : ID LTHIRD CONST_INT RTHIRD "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "declaration_list");
    }
    ;



func_definition : type_specifier ID LPAREN param_list RPAREN compound_statement
    {
        string code = $1->getnameofsymbol() + " "
                    + $2->getnameofsymbol() + "("
                    + $4->getnameofsymbol() + ")\n"
                    + $6->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " func_definition : type_specifier ID LPAREN param_list RPAREN compound_statement "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "func_def");
    }
    | type_specifier ID LPAREN RPAREN compound_statement
    {
        string code = $1->getnameofsymbol() + " "
                    + $2->getnameofsymbol() + "()\n"
                    + $5->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " func_definition : type_specifier ID LPAREN RPAREN compound_statement "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "func_def");
    }
    ;


param_list : param_list COMMA type_specifier ID
    {
        string code = $1->getnameofsymbol() + ","
                    + $3->getnameofsymbol() + " "
                    + $4->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " param_list : param_list COMMA type_specifier ID "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "param_list");
    }
    | param_list COMMA type_specifier
    {
        string code = $1->getnameofsymbol() + ","
                    + $3->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " param_list : param_list COMMA type_specifier "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "param_list");
    }
    | type_specifier ID
    {
        string code = $1->getnameofsymbol() + " "
                    + $2->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " param_list : type_specifier ID "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "param_list");
    }
    | type_specifier
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " param_list : type_specifier "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "param_list");
    }
    ;



compound_statement : LCURL statements RCURL
    {
        string code = "{\n"
                    + $2->getnameofsymbol() + "\n}";

        outlog << "At line no: " << line_num
               << " compound_statement : LCURL statements RCURL "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "compound_statement");
    }
    | LCURL RCURL
    {
        string code = "{\n}";

        outlog << "At line no: " << line_num
               << " compound_statement : LCURL RCURL "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "compound_statement");
    }
    ;


statements : statement
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " statements : statement "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "statements");
    }
    | statements statement
    {
        string code = $1->getnameofsymbol() + "\n"
                    + $2->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " statements : statements statement "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "statements");
    }
    ;


statement : variable_decl
    {
        string code = $1->getnameofsymbol();
        outlog << "At line no: " << line_num
               << " statement : variable_decl " << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    | expression_statement
    {
        string code = $1->getnameofsymbol();
        outlog << "At line no: " << line_num
               << " statement : expression_statement " << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    | compound_statement
    {
        string code = $1->getnameofsymbol();
        outlog << "At line no: " << line_num
               << " statement : compound_statement " << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    | FOR LPAREN expression_statement expression_statement expression RPAREN statement
    {
        string code = "for(" + $3->getnameofsymbol()
                    + $4->getnameofsymbol()
                    + $5->getnameofsymbol() + ")\n"
                    + $7->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " statement : FOR LPAREN expression_statement expression_statement expression RPAREN statement "
               << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    | IF LPAREN expression RPAREN statement %prec LOWER_THAN_ELSE
    {
        string code = "if(" + $3->getnameofsymbol() + ")\n"
                    + $5->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " statement : IF LPAREN expression RPAREN statement "
               << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    | IF LPAREN expression RPAREN statement ELSE statement
    {
        string code = "if(" + $3->getnameofsymbol() + ")\n"
                    + $5->getnameofsymbol() + "\nelse\n"
                    + $7->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " statement : IF LPAREN expression RPAREN statement ELSE statement "
               << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    | WHILE LPAREN expression RPAREN statement
    {
        string code = "while(" + $3->getnameofsymbol() + ")\n"
                    + $5->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " statement : WHILE LPAREN expression RPAREN statement "
               << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    | PRINTLN LPAREN ID RPAREN SEMICOLON
    {
        string code = "printf(" + $3->getnameofsymbol() + ");";

        outlog << "At line no: " << line_num
               << " statement : PRINTLN LPAREN ID RPAREN SEMICOLON "
               << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    | RETURN expression SEMICOLON
    {
        string code = "return " + $2->getnameofsymbol() + ";";

        outlog << "At line no: " << line_num
               << " statement : RETURN expression SEMICOLON "
               << endl << endl;
        outlog << code << endl << endl;
        $$ = new symbol_info(code, "statement");
    }
    ;



expression_statement : SEMICOLON
    {
        string code = ";";

        outlog << "At line no: " << line_num
               << " expression_statement : SEMICOLON "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "expression_statement");
    }
    | expression SEMICOLON
    {
        string code = $1->getnameofsymbol() + ";";

        outlog << "At line no: " << line_num
               << " expression_statement : expression SEMICOLON "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "expression_statement");
    }
    ;


variable : ID
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " variable : ID "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "variable");
    }
    | ID LTHIRD expression RTHIRD
    {
        string code = $1->getnameofsymbol() + "["
                    + $3->getnameofsymbol() + "]";

        outlog << "At line no: " << line_num
               << " variable : ID LTHIRD expression RTHIRD "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "variable");
    }
    ;



expression : logic_expression
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " expression : logic_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "expression");
    }
    | variable ASSIGNOP logic_expression
    {
        string code = $1->getnameofsymbol() + "="
                    + $3->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " expression : variable ASSIGNOP logic_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "expression");
    }
    ;


logic_expression : rel_expression
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " logic_expression : rel_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "logic_expression");
    }
    | rel_expression LOGICOP rel_expression
    {
        string code = $1->getnameofsymbol()
                    + $2->getnameofsymbol()
                    + $3->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " logic_expression : rel_expression LOGICOP rel_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "logic_expression");
    }
    ;


rel_expression : simple_expression
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " rel_expression : simple_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "rel_expression");
    }
    | simple_expression RELOP simple_expression
    {
        string code = $1->getnameofsymbol()
                    + $2->getnameofsymbol()
                    + $3->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " rel_expression : simple_expression RELOP simple_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "rel_expression");
    }
    ;


simple_expression : term
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " simple_expression : term "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "simple_expression");
    }
    | simple_expression ADDOP term
    {
        string code = $1->getnameofsymbol()
                    + $2->getnameofsymbol()
                    + $3->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " simple_expression : simple_expression ADDOP term "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "simple_expression");
    }
    ;


term : unary_expression
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " term : unary_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "term");
    }
    | term MULOP unary_expression
    {
        string code = $1->getnameofsymbol()
                    + $2->getnameofsymbol()
                    + $3->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " term : term MULOP unary_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "term");
    }
    ;


unary_expression : ADDOP unary_expression
    {
        string code = $1->getnameofsymbol()
                    + $2->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " unary_expression : ADDOP unary_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "unary_expression");
    }
    | NOT unary_expression
    {
        string code = "!" + $2->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " unary_expression : NOT unary_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "unary_expression");
    }

    | factor_info
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " unary_expression : factor_info "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "unary_expression");
    }
    ;

	
factor_info : factor
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " factor_info : factor "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "factor_info");
    }
    ;



factor : variable
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " factor : variable "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "factor");
    }
    | ID LPAREN argument_list RPAREN
    {
        string code = $1->getnameofsymbol() + "("
                    + $3->getnameofsymbol() + ")";

        outlog << "At line no: " << line_num
               << " factor : ID LPAREN argument_list RPAREN "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "factor");
    }
    | LPAREN expression RPAREN
    {
        string code = "(" + $2->getnameofsymbol() + ")";

        outlog << "At line no: " << line_num
               << " factor : LPAREN expression RPAREN "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "factor");
    }
    | CONST_INT
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " factor : CONST_INT "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "factor");
    }
    | CONST_FLOAT
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " factor : CONST_FLOAT "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "factor");
    }
    | variable INCOP
    {
        string code = $1->getnameofsymbol() + "++";

        outlog << "At line no: " << line_num
               << " factor : variable INCOP "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "factor");
    }
    | variable DECOP
    {
        string code = $1->getnameofsymbol() + "--";

        outlog << "At line no: " << line_num
               << " factor : variable DECOP "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "factor");
    }
    ;


argument_list : arguments
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " argument_list : arguments "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "argument_list");
    }
    |
    {
        outlog << "At line no: " << line_num
               << " argument_list : "
               << endl << endl;

        $$ = new symbol_info("", "argument_list");
    }
    ;

arguments : arguments COMMA logic_expression
    {
        string code = $1->getnameofsymbol() + ","
                    + $3->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " arguments : arguments COMMA logic_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "arguments");
    }
    | logic_expression
    {
        string code = $1->getnameofsymbol();

        outlog << "At line no: " << line_num
               << " arguments : logic_expression "
               << endl << endl;

        outlog << code << endl << endl;

        $$ = new symbol_info(code, "arguments");
    }
    ;


%%


int main(int argc, char *argv[])
{
    if (argc != 2)
    {
        cerr << "Usage: ./a.out <input_file>" << endl;
        return 1;
    }

    yyin = fopen(argv[1], "r");

    if (yyin == nullptr)
    {
        cerr << "Couldn't open input file" << endl;
        return 1;
    }

    outlog.open("log.txt", ios::trunc);

    if (!outlog.is_open())
    {
        cerr << "Couldn't create output log" << endl;
        fclose(yyin);
        return 1;
    }

    int result = yyparse();

    outlog << endl << "Total lines: " << line_num << endl;

    outlog.close();
    fclose(yyin);

    if (result == 0)
    {
        cout << "Syntax analysis completed successfully." << endl;
    }
    else
    {
        cerr << "Syntax analysis failed." << endl;
    }

    return result == 0 ? 0 : 1;
}

void yyerror(const char *s)
{
    cerr << "Syntax error at line " << line_num
         << ": " << s << endl;
}

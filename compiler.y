%{
#include <stdio.h>

extern int yylex(void);
extern int yylineno;
extern FILE *yyin;
extern FILE *yyout;

void yyerror(const char *s);

double sym[26];
int visited[26];
int skip = 0;

void declare_var(int idx, double val) {
    if (skip) return;
    if (visited[idx]) {
        fprintf(stderr, "Semantic Error: Variable '%c' already declared\n", 'a' + idx);
        return;
    }
    visited[idx] = 1;
    sym[idx] = val;
}
%}

%union {
    int ival;
    double dval;
    char cval;
}

%token START
%token T_INT T_FLOAT T_DOUBLE T_CHAR T_BOOL
%token ASSIGN SHOW
%token IF ELIF ELSE
%token FOR_LOOP PERFORM WHEN
%token LT LE GT GE EQ NEQ
%token ADD SUB MUL DIV END_STMT
%token <ival> ID INT_LITERAL BOOL_LITERAL
%token <dval> FLOAT_LITERAL
%token <cval> CHAR_LITERAL
%token INVALID

%type <dval> expr

%left LT LE GT GE EQ NEQ
%left ADD SUB
%left MUL DIV
%nonassoc UMINUS

%%

program:
      stmt_list
    | stmt_list START '(' ')' block
    ;

block:
    '{' stmt_list '}'
    ;

stmt_list:

    | stmt_list stmt
    ;

stmt:
      simple_stmt
    | block
    | if_stmt
    | loop_stmt
    ;

simple_stmt:
      declaration
    | assignment
    | output_stmt
    | expr END_STMT
    ;

simple_stmt_list:

    | simple_stmt_list simple_stmt
    ;

if_body:
      simple_stmt
    | '{' simple_stmt_list '}'
    ;

declaration:
    type_spec declarator_list END_STMT
    ;

type_spec:
      T_INT
    | T_FLOAT
    | T_DOUBLE
    | T_CHAR
    | T_BOOL
    ;

declarator_list:
      declarator
    | declarator_list ',' declarator
    ;

declarator:
      ID                    { declare_var($1, 0.0); }
    | ID ASSIGN expr        { declare_var($1, $3); }
    ;

assignment:
    ID ASSIGN expr END_STMT
    {
        if (!skip) {
            if (!visited[$1]) {
                fprintf(stderr, "Semantic Error: Undeclared variable '%c'\n", 'a' + $1);
            } else {
                sym[$1] = $3;
            }
        }
    }
    ;

output_stmt:
    SHOW '(' arg_list ')' END_STMT
    {
        if (!skip) fprintf(yyout, "\n");
    }
    ;

arg_list:
      expr
      {
          if (!skip) fprintf(yyout, "%g", $1);
      }
    | arg_list ',' expr
      {
          if (!skip) fprintf(yyout, " %g", $3);
      }
    ;

if_stmt:
    if_kw '(' expr ')' if_body elif_list opt_else
    {
        skip--;
        if (!skip) fprintf(yyout, "if else statement is detected\n");
    }
    ;

if_kw:
    IF                      { skip++; }
    ;

elif_list:

    | elif_list ELIF '(' expr ')' if_body
    ;

opt_else:

    | ELSE if_body
    ;

loop_stmt:
      for_kw '(' for_init ';' for_cond ';' for_step ')' stmt
      {
          skip--;
          if (!skip) fprintf(yyout, "for loop is detected\n");
      }
    | perform_kw block WHEN '(' expr ')' opt_end_stmt
      {
          skip--;
          if (!skip) fprintf(yyout, "do_while loop is detected\n");
      }
    ;

for_kw:
    FOR_LOOP                { skip++; }
    ;

perform_kw:
    PERFORM                 { skip++; }
    ;

for_init:

    | type_spec declarator_list
    | ID ASSIGN expr
    | expr
    ;

for_cond:

    | expr
    ;

for_step:

    | ID ASSIGN expr
    | expr
    ;

opt_end_stmt:

    | END_STMT
    ;

expr:
      INT_LITERAL           { $$ = (double)$1; }
    | FLOAT_LITERAL         { $$ = $1; }
    | CHAR_LITERAL          { $$ = (double)$1; }
    | BOOL_LITERAL          { $$ = (double)$1; }
    | ID
      {
          if (!visited[$1]) {
              if (!skip) fprintf(stderr, "Semantic Error: Undeclared variable '%c'\n", 'a' + $1);
              $$ = 0.0;
          } else {
              $$ = sym[$1];
          }
      }
    | expr ADD expr         { $$ = $1 + $3; }
    | expr SUB expr         { $$ = $1 - $3; }
    | expr MUL expr         { $$ = $1 * $3; }
    | expr DIV expr
      {
          if ($3 == 0.0) {
              if (!skip) fprintf(stderr, "Runtime Error: Division by zero\n");
              $$ = 0.0;
          } else {
              $$ = $1 / $3;
          }
      }
    | expr LT expr          { $$ = ($1 < $3)  ? 1.0 : 0.0; }
    | expr LE expr          { $$ = ($1 <= $3) ? 1.0 : 0.0; }
    | expr GT expr          { $$ = ($1 > $3)  ? 1.0 : 0.0; }
    | expr GE expr          { $$ = ($1 >= $3) ? 1.0 : 0.0; }
    | expr EQ expr          { $$ = ($1 == $3) ? 1.0 : 0.0; }
    | expr NEQ expr         { $$ = ($1 != $3) ? 1.0 : 0.0; }
    | '-' expr %prec UMINUS { $$ = -$2; }
    | '(' expr ')'          { $$ = $2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "line %d: %s\n", yylineno, s);
}

int main(void) {
    yyin = fopen("input.txt", "r");
    if (!yyin) {
        perror("input.txt");
        return 1;
    }

    yyout = fopen("output.txt", "w");
    if (!yyout) {
        perror("output.txt");
        fclose(yyin);
        return 1;
    }

    yyparse();

    fclose(yyin);
    fclose(yyout);
    return 0;
}

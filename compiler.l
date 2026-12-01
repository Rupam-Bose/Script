%{
#include <stdio.h>
#include <stdlib.h>
#include "compiler.tab.h"

void yyerror(const char *s);
%}

%option noyywrap

%x COMMENT

digit   [0-9]

%%

"//*"                   { BEGIN COMMENT; }
<COMMENT>"*//"          { BEGIN 0; }
<COMMENT>\n             { yylineno++; }
<COMMENT>.              { }

"##".*                  { }

"start"                 { return START; }

"int"                   { return T_INT; }
"s_decimal"             { return T_FLOAT; }
"d_decimal"             { return T_DOUBLE; }
"char"                  { return T_CHAR; }
"bin_flag"              { return T_BOOL; }

"is"                    { return ASSIGN; }
"show"                  { return SHOW; }

"In_case"               { return IF; }
"In_another_case"       { return ELIF; }
"otherwise"             { return ELSE; }

"f_loop"                { return FOR_LOOP; }
"perform"               { return PERFORM; }
"when"                  { return WHEN; }

"LT"                    { return LT; }
"LE"                    { return LE; }
"GT"                    { return GT; }
"GE"                    { return GE; }
"EQ"                    { return EQ; }
"NEQ"                   { return NEQ; }

"tr"                    { yylval.ival = 1; return BOOL_LITERAL; }
"fl"                    { yylval.ival = 0; return BOOL_LITERAL; }

"++"                    { return ADD; }
"--"                    { return SUB; }
"**"                    { return MUL; }
"//"                    { return DIV; }
".."                    { return END_STMT; }

{digit}+"."{digit}+     { yylval.dval = atof(yytext); return FLOAT_LITERAL; }
{digit}+                { yylval.ival = atoi(yytext); return INT_LITERAL; }

\'([^\\\n']|\\.)\'      {
                            if (yytext[1] == '\\') {
                                switch (yytext[2]) {
                                    case 'n':  yylval.cval = '\n'; break;
                                    case 't':  yylval.cval = '\t'; break;
                                    case '\\': yylval.cval = '\\'; break;
                                    case '\'': yylval.cval = '\''; break;
                                    default:   yylval.cval = yytext[2]; break;
                                }
                            } else {
                                yylval.cval = yytext[1];
                            }
                            return CHAR_LITERAL;
                        }

[a-z]                   { yylval.ival = yytext[0] - 'a'; return ID; }

[ \t\r]+                { }
\n                      { yylineno++; }

[(){},;-]               { return *yytext; }

.                       { yyerror("Unknown character"); return INVALID; }

%%

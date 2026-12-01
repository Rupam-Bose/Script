/* A Bison parser, made by GNU Bison 2.3.  */

/* Skeleton interface for Bison's Yacc-like parsers in C

   Copyright (C) 1984, 1989, 1990, 2000, 2001, 2002, 2003, 2004, 2005, 2006
   Free Software Foundation, Inc.

   This program is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 2, or (at your option)
   any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program; if not, write to the Free Software
   Foundation, Inc., 51 Franklin Street, Fifth Floor,
   Boston, MA 02110-1301, USA.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* Tokens.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
   /* Put the tokens into the symbol table, so that GDB and other debuggers
      know about them.  */
   enum yytokentype {
     START = 258,
     T_INT = 259,
     T_FLOAT = 260,
     T_DOUBLE = 261,
     T_CHAR = 262,
     T_BOOL = 263,
     ASSIGN = 264,
     SHOW = 265,
     IF = 266,
     ELIF = 267,
     ELSE = 268,
     FOR_LOOP = 269,
     PERFORM = 270,
     WHEN = 271,
     LT = 272,
     LE = 273,
     GT = 274,
     GE = 275,
     EQ = 276,
     NEQ = 277,
     ADD = 278,
     SUB = 279,
     MUL = 280,
     DIV = 281,
     END_STMT = 282,
     ID = 283,
     INT_LITERAL = 284,
     BOOL_LITERAL = 285,
     FLOAT_LITERAL = 286,
     CHAR_LITERAL = 287,
     INVALID = 288,
     UMINUS = 289
   };
#endif
/* Tokens.  */
#define START 258
#define T_INT 259
#define T_FLOAT 260
#define T_DOUBLE 261
#define T_CHAR 262
#define T_BOOL 263
#define ASSIGN 264
#define SHOW 265
#define IF 266
#define ELIF 267
#define ELSE 268
#define FOR_LOOP 269
#define PERFORM 270
#define WHEN 271
#define LT 272
#define LE 273
#define GT 274
#define GE 275
#define EQ 276
#define NEQ 277
#define ADD 278
#define SUB 279
#define MUL 280
#define DIV 281
#define END_STMT 282
#define ID 283
#define INT_LITERAL 284
#define BOOL_LITERAL 285
#define FLOAT_LITERAL 286
#define CHAR_LITERAL 287
#define INVALID 288
#define UMINUS 289




#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef union YYSTYPE
#line 26 "compiler.y"
{
    int ival;
    double dval;
    char cval;
}
/* Line 1529 of yacc.c.  */
#line 123 "compiler.tab.h"
	YYSTYPE;
# define yystype YYSTYPE /* obsolescent; will be withdrawn */
# define YYSTYPE_IS_DECLARED 1
# define YYSTYPE_IS_TRIVIAL 1
#endif

extern YYSTYPE yylval;


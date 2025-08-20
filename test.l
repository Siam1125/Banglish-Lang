%{
#include "test.tab.h"
#include <string.h>
%}

%%

mytype              { return MYTYPE; }
show                { return SHOW; }
swap                { return SWAP; }
function            { return FUNCTION; }
return              { return RETURN; }
if                  { return IF; }
else                { return ELSE; }
while               { return WHILE; } /* <<< ADDED */
"++"                { return CONCAT; }

strlen              { return STRLEN; }

int                 { return INTTYPE; }
float               { return FLOATTYPE; }
char                { return CHARTYPE; }
string              { return STRINGTYPE; }

"/\*"([^*]|\*+[^*/])*"\*/"   { /* Ignore C-style comments */ }

[a-zA-Z_][a-zA-Z0-9_]* { yylval.str = strdup(yytext); return IDENTIFIER; }
[0-9]+              { yylval.num = atoi(yytext); return NUMBER; }

"&&"                { return AND; }
"=="                { return EQ; }
"!="                { return NE; }
">="                { return GE; }
"<="                { return LE; }
">"                 { return '>'; }
"<"                 { return '<'; }
"||"                { return OR; }
"!"                 { return NOT; }
"<<"                { return LSHIFT; }
">>"                { return RSHIFT; }
"&"                 { return BAND; }
"|"                 { return BOR; }
"^"                 { return BXOR; }
"~"                 { return BNOT; }
"+"                 { return PLUS; }
"-"                 { return MINUS; }
"*"                 { return TIMES; }
"/"                 { return DIVIDE; }
"="                 { return '='; }
","                 { return ','; }
";"                 { return ';'; }
"("                 { return '('; }
")"                 { return ')'; }
"{"                 { return '{'; }
"}"                 { return '}'; }

\"([^\\\"]|\\.)*\"     { yylval.str = strdup(yytext); return STRING_LITERAL; }
\'([^\\\']|\\.)\'     { yylval.str = strdup(yytext); return CHAR_LITERAL; }

[ \t\n]+            { /* Ignore whitespace */ }
.                   { return yytext[0]; }

%%

int yywrap(void) { return 1; }
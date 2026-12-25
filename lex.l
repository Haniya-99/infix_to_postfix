%option noyywrap
%{
#include "y.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
[0-9]+          { yylval.str = strdup(yytext); return NUM; }
[a-zA-Z]+       { yylval.str = strdup(yytext); return ID; }
[ \t]+          { /* Ignore spaces and tabs */ }
\n              { return '\n'; }
.               { return yytext[0]; }
%%

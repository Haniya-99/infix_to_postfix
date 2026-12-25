%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex(void);
void yyerror(const char *s);


char* make_postfix(char* left, char* right, char* op) {
    char* res = (char*)malloc(strlen(left) + strlen(right) + strlen(op) + 4);
    sprintf(res, "%s %s %s", left, right, op);
    free(left);
    free(right);
    return res;
}
%}

%union {
    char* str;
}

%token <str> NUM ID
%type <str> expr


%left '+' '-'
%left '*' '/'
%right '^'

%%
input:
    /* empty */
    | input line
    ;

line:
    '\n'
    | expr '\n'   { printf("Postfix Expression: %s\n\nEnter infix expression: ", $1); free($1); }
    | error '\n'  { yyerrok; printf("Enter infix expression: "); }
    ;

expr:
    expr '+' expr   { $$ = make_postfix($1, $3, "+"); }
    | expr '-' expr { $$ = make_postfix($1, $3, "-"); }
    | expr '*' expr { $$ = make_postfix($1, $3, "*"); }
    | expr '/' expr { $$ = make_postfix($1, $3, "/"); }
    | expr '^' expr { $$ = make_postfix($1, $3, "^"); }
    | '(' expr ')'  { $$ = $2; }
    | NUM           { $$ = $1; }
    | ID            { $$ = $1; }
    ;
%%

void yyerror(const char *s) {
    printf("Invalid Expression! (%s)\n", s);
}

int main() {
    printf("Enter infix expression: ");
    yyparse();
    return 0;
}

%{
#include <stdio.h>
#include <string.h>

static void print_replaced(const char *text) {
    size_t i = 0;
    size_t n = strlen(text);

    while (i < n) {
        if (i + 2 < n &&
            text[i] == 'a' &&
            text[i + 1] == 'b' &&
            text[i + 2] == 'c') {
            fputs("ABC", stdout);
            i += 3;
        } else {
            putchar(text[i]);
            i += 1;
        }
    }
}
%}

WORD    [A-Za-z]+

%%
{WORD}  { print_replaced(yytext); }
.|\n    { ECHO; }
%%

int yywrap(void) {
    return 1;
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (yyin == NULL) {
            perror(argv[1]);
            return 1;
        }
    }

    yylex();

    if (argc > 1) {
        fclose(yyin);
    }
    return 0;
}
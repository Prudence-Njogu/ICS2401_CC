%{
#include <stdio.h>

int word_count = 0;
int total_size = 0;
%}

%%
[A-Za-z]+    { word_count++; total_size += yyleng; }
.|\n         { /* ignore spaces, digits, punctuation and newlines */ }
%%

int yywrap(void) {
    return 1;
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror(argv[1]);
            return 1;
        }
    }

    yylex();

    printf("Number of words: %d\n", word_count);
    printf("Total size of words: %d characters\n", total_size);

    if (argc > 1 && yyin != stdin) {
        fclose(yyin);
    }

    return 0;
}
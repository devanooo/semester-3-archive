#include <stdio.h>
#include "stack.c"
#include "stack.h"
#include <string.h>

int main(){
    // Kamus Lokal
    bool valid;
    int i;
    char kata[100];
    Tstack SS;
    char c;
    // Algoritma
    valid = true;
    i = 0;
    createStack(&SS);

    printf("Masukkan string: \n");
    scanf("%s", kata);

    while (valid && i < strlen(kata)){
        if((kata[i] == '{') || (kata[i] == '[') || (kata[i] == '(')){
            push((&SS), kata[i]);
        }
        else if ((kata[i] == '}') || (kata[i] == ']') || (kata[i] == ')')){
            if(isEmptyStack(SS)){  
                valid = false;
            } else{
                pop((&SS),&c);
                if(((c == '{') && kata[i] != '}') || ((c == '[') && kata[i] != ']') || ((c == '(') && kata[i] != ')')){
                    valid = false;
                }
            }
        }
        i++;
    }
    if (!isEmptyStack(SS)){
        valid = false;
    }

    printf("Apakah kurung valid?\n");
    if(valid){
        printf("Ya, kurung valid\n");
    }
    else{
        printf("Tidak, kurung tidak valid\n");
    }
}
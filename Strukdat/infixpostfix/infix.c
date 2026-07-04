#include <stdio.h>
#include "stack.h"
#include "stack.c"
#include <string.h>
#include "boolean.h"

int opt(char x){
    if(x == '+' || x == '-'){
        return 1;
    }
    if (x == '*' || x == '/') {
        return 2;
    }
    return 0;
}

bool isoperand(char x){
    return (x >= '0' && x <= '9');
}


int main(){
    //Kamus Lokal
    char infix[100] = "3+(4*5)-2";
    char output[100];
    char buang;
    
    Tstack S;
    createStack(&S);

    int j = 0;
    for(int i = 0; i < strlen(infix); i++){
        
        if(isoperand(infix[i])){
            output[j] = infix[i];
            j++;
        }
        else if(infix[i] == '('){
            push(&S, infix[i]);
        }
        else if(infix[i] == ')'){
            while(!isEmptyStack(S) && infotop(S) != '('){
                pop(&S, &output[j]); 
                j++;
            }
            if(!isEmptyStack(S) && infotop(S) == '('){
                char buang; pop(&S, &buang);
            }
        }

        else{
            while(!isEmptyStack(S) && infotop(S)!= '('  && opt(infotop(S)) >= opt(infix[i])){
                if(opt(infotop(S))>= opt(infix[i])){
                    pop(&S, &output[j]);
                    j++;
                }
            }
            push(&S,infix[i]);
        }
    }

    while(!isEmptyStack(S)){
        char x;
        pop(&S, &x);
        output[j++] = x;
    }
    
    for(int k = 0; k <= j;k++){
        infix[k] = output[k];
    }

    printf("Postfix: %s\n", infix);

    
}
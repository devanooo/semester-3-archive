#include "stack.h"
#include "boolean.h" 
#include <stdio.h>
#include <string.h>

/*procedure createStack( output T: Tstack)
	{I.S.: -}
	{F.S.: T terdefinisi, semua nilai elemen T.wadah = '#' }
	{Proses: menginisialisasi T} */
void createStack (Tstack *T){
    /*Kamus Lokal*/
    int i;
    /*Algoritma*/
    for(i=1;i<=10;i++){
        (*T).wadah[i] = '#';
    }
    (*T).top = 0;
}

/*function isEmptyStack( T: Tstack) -> boolean
	{mengembalikan True jika T kosong } */
boolean isEmptyStack (Tstack T){
    /*Kamus Lokal*/
    /*Algortima*/
    return top(T)==0;
}

/*function isFullStack( T: Tstack) -> boolean
	{mengembalikan True jika T penuh } */
boolean isFullStack (Tstack T){
    return top(T)==10;
}

/*procedure push ( input/output T:Tstack, input E: character )
	{I.S.: T,E terdefinisi}
	{F.S.: infotop tetap, atau berisi nilai E }
	{Proses: mengisi elemen top baru, bila belum penuh }*/
void push (Tstack *T, char E){
    /*Kamus Lokal*/
    /*Algortima*/
    if(!isFullStack(*T)){
        (*T).top = top(*T)+1;
        (*T).wadah[top(*T)] = E;
    }
}

/*procedure pop ( input/output T:Tstack, output X: character )
	{I.S.: T terdefinisi}
	{F.S.: X= infotop stack lama, atau '#' }
	{Proses: mengambil elemen top, bila belum kosong }*/
void pop (Tstack *T, char *X){
    /*Kamus Lokal*/
    /*Algoritma*/
    if(!isEmptyStack(*T)){
        (*X) = infotop(*T);
        (*T).wadah[top(*T)]='#';
        (*T).top = top(*T)-1;
    }
}

/*procedure printStack ( input T:Tstack )
	{I.S.: T terdefinisi}
	{F.S.: -}
	{Proses: menampilkan kondisi wadah T ke layar} 
	{setiap elemen dipisah tanda titik koma } */
void printStack (Tstack T){
    /*Kamus Lokal*/
    int i;
    /*Algoritma*/
    for(i=1;i<=10;i++){
        printf("%c",T.wadah[i]);
    }
}

/*procedure viewStack ( input T:Tstack )
	{I.S.: T terdefinisi}
	{F.S.: -}
	{Proses: menampilkan elemen tak kosong T ke layar}  
	{setiap elemen dipisah tanda titik koma } */
void viewStack (Tstack T){
    /*Kamus Lokal*/
    int i;
    /*Algoritma*/
    for(i=1;i<=top(T);i++){
        printf("%c",T.wadah[i]);
    }
}
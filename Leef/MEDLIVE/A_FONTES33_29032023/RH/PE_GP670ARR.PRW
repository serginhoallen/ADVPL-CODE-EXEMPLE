#INCLUDE "PROTHEUS.CH"
/*
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Descrição:
Esse Ponto de entrada deve ser utilizado para adicionar, na integração do titulo, campos criados pelo usuario. 
Ele somente será executado quando estiver sendo efetuada a integraçcao do titulo, se isso não ocorrer 
sera apresentado log com os titulos não integrado.

Programa Fonte
GPEM670.PRX
Sintaxe
GP670ARR - Integração de Título ( ) --> aCposUsr

Retorno
aCposUsr(array_of_record)
Array com os campos criados pelo usuario.
Observações
Retorno: Deve retornar um array com a seguinte estrutura :

aCposUsr: = { {"Campo" , Conteudo,   Nil};

Ex.:  aCposUsr: = {{'E2_VALOR1' , RC1->RC1_VALOR * 0.10 ,Nil}, {'E2_VALOR2' , 100.00 ,   Nil}} 
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
*/
// Leef - Chamado 63497 - Edson/Machado - 20/12/2022
//******************************************************
User Function GP670ARR()
    Local aDados := {}
    If !EMPTY(RC1->RC1_CC)
       AADD( aDados, { "E2_CCD"   , AllTrim( RC1->RC1_CC ),NIL } )
	   AADD( aDados, { "E2_CCUSTO", AllTrim( RC1->RC1_CC ),NIL } )
	Endif
Return( aDados )
//******************************************************

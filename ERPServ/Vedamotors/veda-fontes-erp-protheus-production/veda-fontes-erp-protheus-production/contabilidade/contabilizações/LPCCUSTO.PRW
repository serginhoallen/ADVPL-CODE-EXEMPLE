#include "Protheus.ch"

/*
MMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMM
CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC
SSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSS
-----Programa: TITICMST   Autor: MCS-THAIS          Data: 27/10/2025 --------
-----------------------------------------------------------------------------
----- Desc.    Alterar o centro de Custo do clientes de acordo         ------
-----          com a conta de Receita amarrada no cadastro             ------
MMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMM
CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC
SSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSS
*/

User Function LPCCUSTO(cCodigo,cCloja)
    Local aArea := GetArea()
    Local cCC   := ""     // centro de custo que o LP vai receber

    SA1->(dbSetOrder(1))
	If SA1->(MsSeek(xFilial("SA1") + cCodigo+cCloja,.F.))    

        Do Case
        Case AllTrim(SA1->A1_CTAREC) == "3101300001" 
         cCC := "1201"
        Case AllTrim(SA1->A1_CTAREC) == "3101300004" 
         cCC := "1203"
        Case AllTrim(SA1->A1_CTAREC) == "3101300003" 
         cCC := "1204"
        Case AllTrim(SA1->A1_CTAREC) == "3101300006" 
         cCC := "1205"
        Case AllTrim(SA1->A1_CTAREC) == "3101300005" 
         cCC := "1206"
        Case AllTrim(SA1->A1_CTAREC) == "3101300002" 
         cCC := "1207"
        Otherwise 
         cCC := ""   
        EndCase
    EndIf

    RestArea(aArea)
Return cCC

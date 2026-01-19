#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*******************************************************************************
PE M440SC9I - Caso o pedido tenha o contrato preenchido, levar a informação do 
              contrato para a tabela SC9 no campo customizado.
EOB - Logithink - 31/01/2021
********************************************************************************/
User Function M440SC9I

If !EMPTY(SC5->C5_MDCONTR) .AND. SC9->(FieldPos("C9_XCONTRA")) > 0
   SC9->C9_XCONTRA := SC5->C5_MDCONTR
EndIf
Return Nil

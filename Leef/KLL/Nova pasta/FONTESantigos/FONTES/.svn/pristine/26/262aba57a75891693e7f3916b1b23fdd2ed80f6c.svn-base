#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLG04
Função para validar o campo B1_CTADESP para não iniciar com 1150
Preenche apenas o B1_CONTA

@type function
@author Edson Deluca
@since 07/12/2021
@version P12.1.27

@return B1_CTADESP
/*/

User Function KLLG04()

Local cTrue  := M->B1_CTBDESP
Local cFalse := space(20)

If Substr(M->B1_CTBDESP,1,4)=="1150"
   MsgStop("Conta de despesa não pode ter conta de estoque, Verifique!")
   Return cFalse
EndIf

Return cTrue

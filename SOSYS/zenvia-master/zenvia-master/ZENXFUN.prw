#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} ZXFDIGVER
Função para retirar digito verificador do numero do banco (E1_NUMBCO)
*/
//-------------------------------------------------------------------
User Function ZXFDIGVER(cNumBco, nTam)
Local aArea	:= GetArea()
Local cRet	:= ""

Default cNumBco	:= ""
Default nTam	:= 0

If !Empty(cNumBco) .And. nTam > 0
	cRet	:= StrZero(Val(LEFT(Alltrim(cNumBco),Len(Alltrim(cNumBco))-1)),nTam)
EndIf

RestArea(aArea)

Return cRet
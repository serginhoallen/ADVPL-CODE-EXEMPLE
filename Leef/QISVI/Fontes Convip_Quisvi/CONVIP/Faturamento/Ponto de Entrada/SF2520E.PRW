
#include "rwmake.ch" 

User Function SF2520E()


//---------------------------------------------------------------------------------//
// SF2460I - Programa para controle de titulos do tip DUP no contas a receber.     //
//           da Srta. Marli.                                                       //
//---------------------------------------------------------------------------------//

_aArea := GetArea()

DbSelectArea("SF2")

_cNFisc := SF2->F2_DOC
_cSerie := SF2->F2_SERIE
_dEmissao:=SF2->F2_EMISSAO
_cTipo:= ""
dbSelectArea("SD2")
dbSetOrder(3)      
dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)

If !Eof()
	If SD2->D2_TES $ "501,502,505,508,513,514,518,527,528,531,535,609,613"
			_cTIPO:="000001"
	EndIf
	If SD2->D2_TES $ "503,504,506,507,510,512,515,517,519,523,524,529,532,610,611,614,615,616"
			_cTIPO:="000002"
	EndIf
	If SD2->D2_TES $ "509,520,522,526,533,534,595,598,599,612"
			_cTIPO:="000003"
	EndIf
	If SD2->D2_TES $ "511"
			_cTIPO:="000004"
	EndIf
	If SD2->D2_TES $ "521"
			_cTIPO:="000005"
	EndIf
	If SD2->D2_TES $ "525,536"
			_cTIPO:="000006"
	EndIf
	If SD2->D2_TES $ "530"
			_cTIPO:="000007"
	EndIf
EndIf

DbSelectArea("SZ3")
DbSeek(xFilial("SZ3")+_cTipo+Dtos(_dEmissao)+_cNFisc)

If !Eof()
	RecLock("SZ3",.F.)
		Delete
	MsUnLock()
EndIf

DbSelectArea("SF3")
dbsetOrder(5)
DbSeek(xFilial("SF3")+SF2->F2_SERIE+SF2->F2_DOC+SF2->F2_CLIENTE+SF2->F2_LOJA)

If !Eof()
	RecLock("SF3",.F.)
		SF3->F3_VALCONT := 0
		SF3->F3_BASEICM := 0
		SF3->F3_VALICM  := 0
		SF3->F3_BASEIPI := 0
		SF3->F3_VALIPI  := 0
	MsUnLock()
EndIf

RestArea(_aArea)

Return()
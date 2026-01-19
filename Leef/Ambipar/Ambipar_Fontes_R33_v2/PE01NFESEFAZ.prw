/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³ PE01NFESEFAZ ºAutor ³Ricardo Rey          º Data ³ 15/12/16 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc. ³ PONTO DE ENTRADA PARA ADICIONAR MENSAGEM NA NOTA               º±±
±±º ³                                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso ³ AP º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
#include "protheus.ch"

#define _aPROD 		1 		//-> aProd
#define _cMENSCLI 	2 	//-> cMensCli
#define _cMENSFIS 	3 	//-> cMensFis
#define _aDEST 		4 		//-> aDest
#define _aNOTA 		5 		//-> aNota
#define _aINFOITEM 	6 	//-> aInfoItem
#define _aDUPL 		7 		//-> aDupl
#define _aTRANSP 	8 	//-> aTransp
#define _aENTREGA 	9 	//-> aEntrega
#define _aRETIRADA 	10 //-> aRetirada
#define _aVEICULO 	11 	//-> aVeiculo
#define _aREBOQUE 	12 	//-> aReboque
#define _aNfVincRur 13 	//-> aNfVincRur

// aRetorno[1] -> aProd
// aRetorno[2] -> cMensCli
// aRetorno[3] -> cMensFis
// aRetorno[4] -> aDest
// aRetorno[5] -> aNota
// aRetorno[6] -> aInfoItem
// aRetorno[7] -> aDupl
// aRetorno[8] -> aTransp
// aRetorno[9] -> aEntrega
// aRetorno[10] -> aRetirada
// aRetorno[11] -> aVeiculo
// aRetorno[11] -> aReboque

// PROCEDIMENTO DE IMPLANTACAO: CRIAR CAMPO C5_XMEN  MEMO
//								COMPILAR ESTE FONTE

USER FUNCTION PE01NFESEFAZ()
	Local aArea := GetArea()
	LOCAL aNfe := PARAMIXB
	//Local cMsg := ""
	LOCAL cMensCli:=""
	Local nI := 0
	//LOCAL aAreaSe4 :={}
	//LOCAL aAreaSa2 :={}
	//LOCAL bAux
	LOCAL lNfEntrada:=.F.
	LOCAL lNfSaida:=.F.
	//LOCAL cCtrlPed:=.T.
	//LOCAL cEmailAdic:=""
	LOCAL cONU := ""
	//LOCAL cEof := chr(13)+chr(10)
	Local aInfoItem := Aclone(aNfe[6])
	
	lNfEntrada:=(aNfe[_aNOTA,4]=="0")
	lNfSaida:=(aNfe[_aNOTA,4]=="1")

	cMensCli:=Alltrim(aNfe[_cMENSCLI])

	IF lNfSaida               
		//cONU := Posicione("SC5",1,xFilial("SC5")+SD2->D2_PEDIDO,"SC5->C5_XMEN")
		if !Empty(cONU)
			cMensCli += cOnu
		endif

		//Manipula mensagens
		For nI := 1 To Len(aInfoItem)
			//Posiciona no cabecalho do pedido
			If SC5->(dbSeek(xFilial("SC5")+aInfoItem[nI,1])) .AND. !Empty(SC5->C5_ZZMENN3)
				If !(AllTrim(SC5->C5_ZZMENN3) $ cMensCli)
					cMensCli += IIF(Empty(cMensCli),"",", ")+AllTrim(SC5->C5_ZZMENN3)
				EndIf
				If !(AllTrim(SC5->C5_MENNOTA) $ cMensCli)
					cMensCli += IIF(Empty(cMensCli),"",", ")+AllTrim(SC5->C5_MENNOTA)
				EndIf
			EndIf
		Next nI
	ENDIF

	If lNfEntrada
		If SF1->(FieldPos("F1_MENNOT2"))>0
			If !(AllTrim(SF1->F1_MENNOT2) $ cMensCli)
				If Len(cMensCli) > 0 .And. SubStr(cMensCli, Len(cMensCli), 1) <> " "
					cMensCli += " "
				EndIf
				cMensCli += AllTrim(SF1->F1_MENNOT2)
			EndIf
		EndIf
	EndIf

	aNfe[_cMENSCLI] := If(FindFunction('CleanSpecChar'),CleanSpecChar(AllTrim(cMenscli)),AllTrim(cMenscli)) 

	RestArea( aArea )


RETURN aNfe 

#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE 'TOPCONN.CH'
#include "TBICONN.CH"
user function fGCOM001(cC8_PRODUTO,cC8_NUM,cC8_FORNECE,cC8_LOJA,cC8_ITEM,cC8_QUANT)
	Local bRet := .F.
	Local cQuery :=""
	Local cContra:= PADR(CCONTATO,TamSX3("C8_NUMPED")[1]," ")
	Local B1_UTCCONT:=POSICIONE("SB1",1,XFILIAL("SB1") + cC8_PRODUTO,"B1_UTCCONT")
	Local cQuery:=""
	If Alltrim(cContra)="" //1

		If B1_UTCCONT="1" // 1.1
			MsgInfo( "Informe o numero do contratro para usear este produto" ,"PRODUTO CONTRATO")
		EndIf // 1.1

	Else // 1

		If B1_UTCCONT<>"1" //2
			MsgInfo("Existem itens que não estão cadatrado para como contrato.Verifique o cadatro do produto")
			cContra:=""
		Else //2
			cQuery := "SELECT * FROM SC7010 WHERE D_E_L_E_T_ <> '*' AND "
			cQuery += "C7_FILIAL='"+ xFilial('SC7')+ "' AND C7_NUM='"+ cContra + "'"
			TcQuery cQuery New Alias "QRY"
			dbSelectArea('QRY')
			//C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN
			While !QRY->(EOF())
				bRet := .T.
				//3
				If AllTrim(xFilial('SC7') + cC8_PRODUTO + cContra) == AllTrim(cValToChar(QRY->C7_FILIAL)+cValToChar(QRY->C7_PRODUTO)+cValToChar(QRY->C7_NUM))
					//4
					If (QRY->C7_QUJE==0 .And. QRY->C7_QTDACLA==0.AND. QRY->C7_CONAPRO<>"B") .OR. (QRY->C7_QUJE<>0.And.QRY->C7_QUJE<C7_QUANT.AND. QRY->C7_CONAPRO<>"B")
						// qUANTIDADE ok
					Else //4

						If (cC8_QUANT>QRY->C7_QUANT) .OR. (QRY->C7_QUJE>=QRY->C7_QUANT) //5
							MsgInfo( "Este pedido não pode ser usado como contrato: - VERIFIQUE O SALDO DO PEDIDO DE COMPRA CONTRATRO- . " ,"CONTRATO")
						Else //5
							MsgInfo( "Este pedido não pode ser usado como contrato. " ,"CONTRATO")

							EndIf//5
					EndIf //4
				EndIf //3
				QRY->(DbSkip())
			EndDo

			IF bRet == .F.
				MsgInfo( "Este pedido não pode ser usado como contrato. " ,"CONTRATO")
			EndIf

		EndIf //2
		MsgInfo( "O contrato não foi encontrado nos pedidos de compra. " ,"CONTRATO")

	EndIf //1

return cContra
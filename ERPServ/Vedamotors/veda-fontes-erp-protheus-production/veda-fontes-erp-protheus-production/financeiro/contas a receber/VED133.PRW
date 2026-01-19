/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Programa:		VED133
Autor:          Carlos Eduardo Reinert
Data:           27/04/10
Descricao:     	Rotina de Consistência de pendências financeiras do cliente 
Responsavel:    Fabiano
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#INCLUDE "rwmake.ch"

//User Function VED133()

User Function VED133(cCli, cLoja)
    
	aArea := GetArea()
	bRet := .T.
	
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SA1")+cCli+cLoja)
	
		cMsgCli := ""
		
		cMsg := ""           
		nTotTit := 0
		nTotQtd := 0

		dbSelectArea("SE1")
		dbSetOrder(2)
		dbGoTop()
		dbSeek(xFilial("SE1")+cCli,.T.)
		While !Eof() .And. SE1->E1_CLIENTE == cCli
			
			If DTOS(SE1->E1_VENCTO) < DTOS(dDataBase) .And. SE1->E1_STATUS == "A" .And. SE1->E1_SALDO > 0 .And. !(AllTrim(SE1->E1_TIPO) $ "RA#NCC")
				cMsg += "Loja:[" + SE1->E1_LOJA   + "]  Vencimento:[" + DTOC(SE1->E1_VENCTO) + "]  Valor:[" + Transform(SE1->E1_SALDO,"@E 999,999,999.99") + "]" + Chr(13)+Chr(10)
				nTotTit += SE1->E1_SALDO
				nTotQtd ++
			Endif
			
			dbSelectArea("SE1")
			dbSkip()
		End        
		
		If !Empty(cMsg)                                      
			cMsg2 := "Cliente possui pendências financeiras: " + Chr(13)+Chr(10) + Chr(13)+Chr(10) 
			cMsg2 += "Quantidade de títulos em atraso:[" + Transform(nTotQtd,"@E 999,999") + "]  Total:[" + Transform(nTotTit,"@E 999,999,999.99") + "]" + Chr(13)+Chr(10) + Chr(13)+Chr(10) 
			cMsgCli += cMsg2 + cMsg
		Endif
		
		If !Empty(cMsgCli)
			bRet := (Aviso("Posição do cliente",cMsgCli,{"Yes","No"},3,"Atenção as mensagens abaixo: ") == 1)
		EndIf
	
	EndIf
	                  
	RestArea(aArea)
	
Return bRet

/*
if empty(len(__numPedC2)) .or. (!empty(len(__numPedC2)) .and. MA460PROC->C9_PEDIDO <> __numPedC2[1][1])

		cMsgCli := ""
		
		cMsg := ""           
		nTotTit := 0
		nTotQtd := 0

		dbSelectArea("SE1")
		dbSetOrder(2)
		dbGoTop()
		dbSeek(xFilial("SE1")+MA460PROC->C9_CLIENTE,.T.)
		While !Eof() .And. SE1->E1_CLIENTE == MA460PROC->C9_CLIENTE
			
			If DTOS(SE1->E1_VENCTO) < DTOS(dDataBase) .And. SE1->E1_STATUS == "A" .And. SE1->E1_SALDO > 0 .And. !(AllTrim(SE1->E1_TIPO) $ "RA#NCC")
				cMsg += "Loja:[" + SE1->E1_LOJA   + "]  Vencimento:[" + DTOC(SE1->E1_VENCTO) + "]  Valor:[" + Transform(SE1->E1_SALDO,"@E 999,999,999.99") + "]" + Chr(13)+Chr(10)
				nTotTit += SE1->E1_SALDO
				nTotQtd ++
			Endif
			
			dbSelectArea("SE1")
			dbSkip()
		End        
		
		If !Empty(cMsg)                                      
			cMsg2 := "Cliente "+Posicione('SA1',1,xFilial('SA1')+MA460PROC->C9_CLIENTE+MA460PROC->C9_LOJA,'A1_NREDUZ')+" possui pendências financeiras: " + Chr(13)+Chr(10) + Chr(13)+Chr(10) 
			cMsg2 += "Quantidade de títulos em atraso:[" + Transform(nTotQtd,"@E 999,999") + "]  Total:[" + Transform(nTotTit,"@E 999,999,999.99") + "]" + Chr(13)+Chr(10) + Chr(13)+Chr(10) 
			cMsgCli += cMsg2 + cMsg
		Endif
		
		If !Empty(cMsgCli)
			if Aviso("Posição do cliente",cMsgCli,{"Sim","Nao"},3,"Atenção as mensagens abaixo: ") == 1
				//lRet := .T.
				__numPedC2[1] := {MA460PROC->C9_PEDIDO, .T.}
			else 
				//lRet := .F.
				__numPedC2[1] := {MA460PROC->C9_PEDIDO, .F.}
			endif
		else
			__numPedC2[1] := {MA460PROC->C9_PEDIDO, .T.}
		EndIf

		dbSelectArea('MA460PROC')

endif

return( __numPedC2[1][2] )
*/

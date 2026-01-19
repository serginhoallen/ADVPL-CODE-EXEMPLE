#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBMsgCp  ºAutor  ³ Experfite          º Data ³  18/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retornar mensagens complementares da Nota Fiscal           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBMsgCp(cCliente,cLoja,cNFiscal,cSerie)

Local cMsg     := ''
Local cSeekSE1 := '' 
Local cSeekSD2 := '' 
Local nTotRet  := 0
Local aVencto  := {}
Local nTotBru  := Posicione('SF2',1,xFilial('SF2')+cNFiscal+cSerie+cCliente+cLoja,'F2_VALBRUT')
Local nTotLiq  := 0
Local nTotSal  := 0
Local nDifSal  := 0
Local nRetPar  := 0
Local aAreaAtu := GetArea()
Local aAreaSE1 := SE1->(GetArea())
Local aAreaSD2 := SD2->(GetArea())
Local cFilMsg  := SuperGetMv('ES_MSGNFE',,'')
Local cFilRet  := SuperGetMv('ES_MSGRET',,'') 
Local aImpRet  := {}
Local nI       := 0   
Local nPos     := 0   
Local nIrRet,nCsllRet,nPisRet,nCofRet,nInssRet := 0

Aadd(aImpRet,{ "IS-", "ISS"   , 0 })
Aadd(aImpRet,{ "IR-", "IR"    , 0 })
Aadd(aImpRet,{ "IN-", "INSS"  , 0 })
Aadd(aImpRet,{ "PI-", "PIS"   , 0 })
Aadd(aImpRet,{ "CF-", "COFINS", 0 })
Aadd(aImpRet,{ "CS-", "CSLL"  , 0 })

If cFilAnt $ cFilMsg
	SE1->(dbSetOrder(2))
	SE1->(dbSeek(cSeekSE1 := xFilial("SE1")+cCliente+cLoja+cSerie+cNFiscal))
	While SE1->(!Eof()) .And.SE1->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM) == cSeekSE1
		If 'NF' $ SE1->E1_TIPO
			nRetPar := SumAbatRec(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_MOEDA,"V",SE1->E1_BAIXA,,@nIrRet,@nCsllRet,@nPisRet,@nCofRet,@nInssRet)
			nTotRet += nRetPar
			nTotSal += SE1->E1_VALOR
			Aadd(aVencto,{ SE1->E1_VENCREA, (SE1->E1_VALOR - nRetPar) })
		Else
			nPos := Ascan( aImpRet, { | e | e[1] == SE1->E1_TIPO } )
			If nPos > 0
				aImpRet[nPos,3] := SE1->E1_VALOR
			EndIf					
		EndIf
		SE1->(dbSkip())
	EndDo 
	
	If nTotBru > 0 
		nDifSal := nTotBru - nTotSal
		nTotLiq := nTotBru - nTotRet - nDifSal
		
		//-- Tratamento para o ISS
		If nDifSal > 0
			nPos := Ascan( aImpRet, { | e | e[1] == 'IS-' } )
			If nPos > 0
				aImpRet[nPos,3] := nDifSal      
			EndIf					
		EndIf
		 
		cMsg += Chr(13)+Chr(10)
		cMsg += Chr(13)+Chr(10)
		cMsg += 'TOTAL R$ '+AllTrim(Transform(nTotBru,'@E 999,999,999.99'))+Chr(13)+Chr(10)
		If cFilAnt $ cFilRet .And. Ascan(aImpRet, { | e | !Empty(e[3]) } ) > 0 //-- Imprimir os impostos retidos
			cMsg += 'IMPOSTOS RETIDOS    '+Chr(13)+Chr(10)
			cMsg += '--------------------'+Chr(13)+Chr(10)
			For nI := 1 To Len(aImpRet)
				If !Empty(aImpRet[nI,3])
					cMsg += Padr(aImpRet[nI,2],7)+" R$ "+Transform(aImpRet[nI,3],'@E 99,999.99')+Chr(13)+Chr(10)
				EndIf					
			Next nI
		EndIf
		cMsg += 'LIQUIDO R$ '+AllTrim(Transform(nTotLiq,'@E 999,999,999.99'))+Chr(13)+Chr(10)
		If Len(aVencto) == 1
	   	cMsg += 'VENCTO '+Dtoc(aVencto[1,1])+Chr(13)+Chr(10)
		Else
			cMsg += 'VENCTOS'+Chr(13)+Chr(10)
			For nI := 1 To Len(aVencto)    
				cMsg += Dtoc(aVencto[nI,1])+' '+AllTrim(Transform(aVencto[nI,2],'@E 999,999,999.99'))+Chr(13)+Chr(10) 
			Next nI
		EndIf
	EndIf
	
	RestArea(aAreaSE1)
	RestArea(aAreaSD2)
EndIf

RestArea(aAreaAtu)
 	
Return cMsg

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AMBXMLSl  ³ Autor ³ Experfite            ³ Data ³19.Dez.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Rotina exibir lista de diretorios para selecao do XML       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AMBIPAR                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function AMBXMLSl()

Var_IXB := cGetFile( '*.*' , 'XML File', 1, '', .F., GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_NETWORKDRIVE + GETF_RETDIRECTORY)

Return .T. 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AMBXMLSl  ³ Autor ³ Experfite            ³ Data ³19.Dez.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Rotina exibir lista de diretorios para selecao do XML       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AMBIPAR                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function AMBGetFl()

Var_IXB := cGetFile( '*.*' , 'Arquivo', 1, '', .F., GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_NETWORKDRIVE )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBNumFt  ºAutor  ³ Experfite          º Data ³  18/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retornar o numero da fatura a partir do documento da viagemº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBNumFt(cFilOri,cViagem,cRetorno)

Local cSeekDUD := ''
Local cRet     := ''
Local cFilDoc  := ''
Local cDoc     := ''
Local cSerie   := ''    
Local aAreaAtu := GetArea() 
Local aAreaDTQ := DTQ->(GetArea())
Local aAreaDUD := DUD->(GetArea())
Local aAreaDT5 := DT5->(GetArea())
Local aAreaDTC := DTC->(GetArea())

Default cRetorno := 'DT6_NUM'          

DUD->(dbSetOrder(2))
DUD->(dbSeek(cSeekDUD := xFilial('DUD')+cFilOri+cViagem))
While DUD->(!Eof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == cSeekDUD
	If DUD->DUD_STATUS != '9'
		DTQ->(dbSetOrder(2))
		DTQ->(dbSeek(xFilial('DTQ')+cFilOri+cViagem))
		If DTQ->DTQ_SERTMS == '1' //-- Coleta
			DT5->(dbSetOrder(4))
			If DT5->(dbSeek(xFilial('DT5')+DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)))
				DTC->(dbSetOrder(8))
				If DTC->(dbSeek(xFilial('DTC')+DT5->(DT5_FILORI+DT5_NUMSOL)))
					cFilDoc := DTC->DTC_FILDOC
					cDoc    := DTC->DTC_DOC
					cSerie  := DTC->DTC_SERIE
				Else					
					cFilDoc := "14144"
					If DTC->(dbSeek(xFilial('DTC')+cFilDoc+DT5->DT5_NUMSOL))
						cFilDoc := DTC->DTC_FILDOC
						cDoc    := DTC->DTC_DOC
						cSerie  := DTC->DTC_SERIE
					EndIf	
				EndIf
			EndIf
		ElseIf DTQ->DTQ_SERTMS == '3' //-- Entrega
			DTA->(dbSetOrder(1))
			If DTA->(dbSeek(xFilial('DTA')+DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)))
				cFilDoc := DTA->DTA_FILDOC
				cDoc    := DTA->DTA_DOC
				cSerie  := DTA->DTA_SERIE
			EndIf
		EndIf                              
		
		If !Empty(cDoc)
			cRet := Posicione('DT6',1,xFilial('DT6')+cFilDoc+cDoc+cSerie,cRetorno)
			If !Empty(cRet)
				Exit
			EndIf
		EndIf
		
	EndIf										
	DUD->(dbSkip())
EndDo
         
RestArea(aAreaDTQ)
RestArea(aAreaDTC)
RestArea(aAreaDT5)
RestArea(aAreaDUD)
RestArea(aAreaAtu)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AMBRtFor ºAutor  ³ Experfite          º Data ³  03/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorno o nome do fornecedor a partir do pedido de compra  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBRtFor(cNum)

Local   cRet := ''
Default cNum := ''                                                                   

If !Empty(cNum)
	cNum := Padr(cNum,Len(SC7->C7_NUM))
	SC7->(dbSetOrder(1))
	If SC7->(dbSeek(xFilial('SC7')+cNum))
		cRet := Posicione('SA2',1,xFilial('SA2')+SC7->(C7_FORNECE+C7_LOJA),'A2_NREDUZ')
	EndIf                              
EndIf

Return cRet 
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AMBRMail ºAutor  ³ Experfite          º Data ³  11/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o e-mail dos contatos do cliente                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBRMail(cCliente,cLoja)

Local cRet     := ''
Local cMail    := ''
Local cSeekAC8 := ''
Local aAreaAtu := GetArea()
Local aAreaSU5 := SU5->(GetArea())
Local aAreaAC8 := AC8->(GetArea())

SU5->(dbSetOrder(1))
AC8->(dbSetOrder(2))
AC8->(dbSeek(cSeekAC8 := xFilial('AC8')+'SA1'+xFilial('SA1')+Padr(cCliente+cLoja,Len(AC8->AC8_CODENT))))
While AC8->(!Eof()) .And. AC8->(AC8_FILIAL+AC8_ENTIDA+AC8_FILENT+AC8_CODENT) == cSeekAC8
	cMail := AllTrim(Posicione('SU5',1,xFilial('SU5')+AC8->AC8_CODCON,'U5_EMAIL'))
	If !Empty(cMail)
		If !Empty(cRet)
			cRet += ';'
		EndIf
		cRet += cMail
	EndIf
	AC8->(dbSkip())
EndDo

RestArea(aAreaSU5)
RestArea(aAreaAC8)
RestArea(aAreaAtu)																					

Return cRet


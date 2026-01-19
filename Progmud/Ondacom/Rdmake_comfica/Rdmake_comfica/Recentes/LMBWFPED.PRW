#INCLUDE 'APWEBEX.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TBICONN.CH'

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma³ LMBWFPED   ºAutor  ³Elizabete O. Brito  º Data ³  20/12/19   º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.   ³ Rotina para executar o Envio\Retorno do Workflow do Pedido deº±±
±±º          Compras via ADVPL ASP                                        º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso     ³                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
* Obs: A chamada no navegador deverá ser Http://servidor:porta/u_lmbwfped.apw?cNumPed=xxxxxx&cEmp=xx&cFil=xx&cRegSCR==xxxxxx
*/
User Function LMBWFPED
Local cHtml := ''

Web Extended Init cHtml

ConOut( '*** Executando processo de workflow de Pedido de Compras ***' )
ConOut( '***Abrindo empresa ' + HttpGet->cEmp + ' Filial ' + HttpGet->cFil + ' , conforme parâmetros passados. ***' )

u_StartWebEx(  HttpGet->cEmp ,  HttpGet->cFil , .T. )

If HttpGet->C7NUM <> Nil
	ConOut( '*** Executando o retorno do WF do Pedido: ' + HttpGet->C7NUM + ', Filial: ' + cFilAnt + ' . ***' )
	If !EMPTY( (cMsgErro := U_RegAprov(HttpGet->CRREG)) )
		cHtml := U_RespServ(cMsgErro)
	Else
		cHtml := LMBRetPC()
	EndIf
EndIf

Web Extended End

Return cHtml

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma³ LMBRetPC   ºAutor  ³Elizabete O. Brito  º Data ³  23/12/19   º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.   ³ Rotina para executar o Retorno do Workflow do Pedido de      º±±
±±º          Compras via ADVPL ASP                                        º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso     ³                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LMBRetPC
Local cRet := "", cAprov := "", cGrupo := "", cNivel := ""
Local cNumPC := Substr( HttpGet->C7NUM, 1, Len( SC7->C7_NUM ) )
Local nRegSCR := VAL(HttpGet->CRREG)
Local lAprova := HttpGet->OpcWF == "A"
Local cFilSCR := xFilial("SCR")
Local aItensWF := {}

dbSelectArea("SCR")
DBM->( DbSetOrder(1))  
SCR->(dbSetOrder(1))
SCR->( dbGoto(nRegSCR))

cAprov := SCR->CR_APROV
cGrupo := SCR->CR_GRUPO
cNivel := SCR->CR_NIVEL

ConOut( '*** WF Recebido: SCR: ' + HttpGet->CRREG + ' PC: ' +	AllTrim(  cNumPC )+ ' Grupo: ' + cGrupo + ' Aprov: ' + cAprov + ' Nivel: ' + cNivel + ' foi ' + IIF(lAprova, 'aprovado','reprovado') + ' ***' )          
DO While !SCR->(eof()) .AND. SCR->(CR_FILIAL + CR_TIPO + CR_NUM ) == cFilSCR + "IP" + PADR(cNumPC,LEN(SCR->CR_NUM)) 
	If SCR->CR_APROV == cAprov .AND. SCR->CR_GRUPO == cGrupo .AND. SCR->CR_NIVEL == cNivel
		Conout("*** Realizando processo de " + IIF(lAprova, "aprovação", "recusa")+ ' do PC. ***')
		aRetSaldo := MaSalAlc( SCR->CR_APROV , Date() )
		nTotal    := xMoeda( SCR->CR_TOTAL , SCR->CR_MOEDA , aRetSaldo[ 2 ] , SCR->CR_EMISSAO ,, SCR->CR_TXMOEDA )
		cRet := 'Resposta enviada ao servidor.'  
//		cRet := 'Response sent to server.'  

		If lAprova
			lLiberou := MaAlcDoc( {SCR->CR_NUM, SCR->CR_TIPO, nTotal, cAprov,, cGrupo ,,,,, AllTrim(HttpGet->Observ) }, Date(), 4 )
			If lLiberou .And. MtGLastSCR(SCR->CR_TIPO, SCR->CR_NUM)
				cItemPed  := ""
				DBM->( DbSeek( xFilial("DBM") + SCR->(CR_TIPO + CR_NUM + CR_GRUPO) ) ) 
				While !DBM->(Eof()) .And. DBM->(DBM_FILIAL + DBM_TIPO + DBM_NUM + DBM_GRUPO) == xFilial("DBM") + SCR->(CR_TIPO + CR_NUM + CR_GRUPO) 
					If DBM->DBM_USAPRO == SCR->CR_APROV .AND. SC7->( DbSeek( xFilial("SC7") + cNumPC + DBM->DBM_ITEM ) )
						lRateio  := !Empty(DBM->DBM_ITEMRA)
						If lRateio
							If cItemPed <> DBM->DBM_ITEM
								cItemPed  := DBM->DBM_ITEM
								AADD( aItensWF, SC7->(recno()) )
							Else
								DBM->(DbSkip())
								Loop
							EndIf
						Else
							AADD( aItensWF, SC7->(recno()) )
						EndIf
						SC7->( Reclock( "SC7" , .F. ) )
						SC7->C7_CONAPRO := "L"
						SC7->( MsUnlock() )
					EndIf
					DBM->( DbSkip() )
				EndDo
				If Len(aItensWF) > 0
					U_MRetWFPC("L", aItensWF)
				Endif	
			EndIf
		Else
			lRej := MaAlcDoc( {SCR->CR_NUM, SCR->CR_TIPO, nTotal, cAprov,, cGrupo ,,,,, AllTrim(HttpGet->Observ) }, Date(), 6 )
			cItemPed := ""
			DBM->( DbSeek( xFilial("DBM") + SCR->(CR_TIPO + CR_NUM + CR_GRUPO) ) ) 
			While !DBM->(Eof()) .And. DBM->(DBM_FILIAL + DBM_TIPO + DBM_NUM + DBM_GRUPO) == xFilial("DBM") + SCR->(CR_TIPO + CR_NUM + CR_GRUPO) 
				If DBM->DBM_USAPRO == SCR->CR_APROV .AND. SC7->( DbSeek( xFilial("SC7") + cNumPC + DBM->DBM_ITEM ) )
					If SC7->C7_CONAPRO == "B"
						lRateio  := !Empty(DBM->DBM_ITEMRA)
						If lRateio
							If cItemPed <> DBM->DBM_ITEM
								cItemPed  := DBM->DBM_ITEM
								AADD( aItensWF, SC7->(recno()) )
							Else
								DBM->(DbSkip())
								Loop
							EndIf
						Else
							AADD( aItensWF, SC7->(recno()) )
						EndIf
					Endif
				EndIf
				DBM->(dbSkip())
			EndDo
			If Len(aItensWF) > 0 
				U_MRetWFPC("B", aItensWF)
			Endif
		EndIf
		Conout("*** Processo de " + IIF(lAprova, "aprovação", "recusa")+ ' do PC realizado. ***')
	EndIf
	SCR->(dbSkip())
EndDo
SCR->(dbGoto(nRegSCR))
//Chama a funcao para ver se tem mais algum nivel
SC7->( DbSeek( xFilial("SC7") + cNumPC ) )
u_WFW120P()
If !Empty(cRet)
	cHtml := U_RespServ(cRet)
Endif
Return( cHtml )


/*****************************************************************************************************
/ MRetWFPC - Rotina que monta o e-mail de retorno ao comprador, seja do pedido aprovado ou rejeitado /
 ****************************************************************************************************/
User Function MRetWFPC(cResp, aItensWF)
LOCAL cBody := "", cMailApr := ""
Local nI := ""
Local cMailBcc := AllTrim(SuperGetMv("LMB_EMLBCC", .F., ""))
Local xEmail   := SuperGetMv("MV_WFEMAIL", .F., "")  

SC7->(dbGoto(aItensWF[1]))
 
cOrigem  := ALLTRIM(SC7->C7_ORIGEM)
cNumPC   := SC7->C7_NUM


if !empty(xEmail)   ////  Desvio de e-mail para efetuar testes 
	cMailApr := xEmail
else	 
    cMailApr := UsrRetMail(SC7->C7_USER)	    
Endif		 



cBody := '<html>'
cBody += '<body>'
cBody += '<style type="text/css">'
cBody += '.table  {border-bottom:1px solid #999; border-right:1px solid #999; border-left:1px solid #999; border-top:1px solid #999; margin:1em auto}'
cBody += '.grid_par { font-family: Arial; font-size: 10pt; color: #000000; background-color: #F0FFF0; border: 1px solid #F0FFF0; padding-right: 2px; padding-left: 2px }'
cBody += '.grid_titulo { padding-right: 5px; padding-left: 5px; font-size: 12pt; color: #000000; font-family: Arial; background-color: #9ACD32; border: 1px solid #2F4F4F; }'
cBody += '</style>'
cBody += '<table width="100%"'
cBody += '<tr><td align="left" height="30px"><b>  Prezado(a) </b></td></tr>'
cBody += '<tr><td align="left" height="30px">Informo que ' + IIF(SC7->C7_TIPO == 1, 'o Pedido de Compras ', 'a Autoriza&ccedil;&atilde;o de Entrega ') + SC7->C7_NUM + ' teve os seguintes itens <b>' + IIF(cResp = 'L', 'aprovados', 'rejeitados') + ' pela alçada: </b></td></tr>'
cBody += '</table>'
cBody += '<table width="100%" class="table" bgcolor="#DCDCDC">'
cBody += '<tr>'
cBody += '<td width="03%" class="grid_titulo"><b>Item</b></td>'
cBody += '<td width="10%" class="grid_titulo"><b>Produto</b></td>'
cBody += '<td width="35%" class="grid_titulo"><b>Descri&ccedil;&atilde;o</b></td>'
cBody += '<td width="07%" class="grid_titulo"><b>Quantidade</b></td>'
cBody += '<td width="08%" class="grid_titulo"><b>Pre&ccedil;o Unit.</b></td>'
cBody += '<td width="10%" class="grid_titulo"><b>Valor Total</b></td>'
cBody += '<td width="27%" class="grid_titulo"><b>C.Custo</b></td>'
cBody += '</tr>'

For nI:=1 TO LEN(aItensWF)
	SC7->(dbGoto(aItensWF[nI]))
	cDscPrd := IIf(SB1->( DbSeek( xFilial("SB1") + SC7->C7_PRODUTO ) ), ALLTRIM(SB1->B1_DESC)," ") 
   	cDscCC  := IIf(CTT->( DbSeek( xFilial("CTT") + SC7->C7_CC ) ), ALLTRIM(CTT->CTT_DESC01)," ")  
	cBody += '<tr>'
	cBody += '<td class="grid_par">' + SC7->C7_ITEM + '</td>'
	cBody += '<td class="grid_par"> ' + SC7->C7_PRODUTO + '</td>'
	cBody += '<td class="grid_par">' + cDscPrd + '</td>'
    cBody += '<td class="grid_par">' + TRANSFORM(SC7->C7_QUANT,PesqPict("SC7","C7_QUANT")) + '</td>'
    cBody += '<td class="grid_par">' + TRANSFORM(SC7->C7_PRECO,PesqPict("SC7","C7_PRECO")) + '</td>'
	cBody += '<td class="grid_par">' + TRANSFORM(SC7->C7_TOTAL,PesqPict("SC7","C7_TOTAL")) + '</td>'
	cBody += '<td class="grid_par">' + ALLTRIM(SC7->C7_CC) + ' ' + cDscCC + '</td>'								
	cBody += '</tr>'
Next
cBody += '</table>'
cBody += '<br>'
cBody += '<table width="100%"'
If cResp == 'B'
	cObserv := ALLTRIM(SCR->CR_OBS)
	cBody += '<tr><td align="left" width="15%">Observa&ccedil;&atilde;o</td></tr>'
	cBody += '<tr><td align="left" width="80%">' + cObserv + '</td></tr>'
EndIf
cBody += '<br>'	
cBody += '<br>'	
cBody += '<br>'	
cBody += '<tr><td align="left" height="30px">( Mensagem autom&aacute;tica - Favor n&atilde;o responder )</td></tr>'
cBody += '<tr><td align="left" ><em>*** WorkFlow Enviado por Totvs Protheus ***</em></td></tr>'
cBody += '</table>'
cBody += '</body>'
cBody += '</html>'

//Só envia email se for liberação 
//Anderson Fernandes - LogIThink - 22/05/2020
aRet := U_LMBNIVEL(cNumPC)
VARINFO("aRet: ",aRet,,.F.,.T.)
If Len(aRet) = 0
	U_LMBEnvMail( cMailApr , 'Protheus - Retorno WorkFlow ' + IIF(SC7->C7_TIPO == 1, 'do Pedido de Compras ', 'da Autoriza&ccedil;&atilde;o de Entrega ') + cNumPC , cBody,, cMailBcc)
EndIf	
RETURN .T. 


User Function LMBNIVEL(cNumPC)
Local cQuery := ""
Local aArea := GetArea()
Local aRet := {}

cQuery := "SELECT TOP(1) CR_NUM,CR_NIVEL,CR_USER,CR_APROV,CR_TOTAL,CR_STATUS,CR_TIPO"+Chr(13)+Chr(10)
cQuery += " FROM "+RetSqlName("SCR")+Chr(13)+Chr(10)
cQuery += " WHERE"+Chr(13)+Chr(10)
cQuery += " CR_FILIAL = '"+xFilial("SCR")+"' AND"+Chr(13)+Chr(10)
cQuery += " CR_NUM = '"+cNumPC+"' AND"+Chr(13)+Chr(10)
cQuery += " CR_STATUS = '02' AND"+Chr(13)+Chr(10)
cQuery += " D_E_L_E_T_ = ' '"+Chr(13)+Chr(10)
cQuery += " ORDER BY CR_NUM,CR_NIVEL,CR_APROV"
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.T.,.T.)
If !QRY->(Eof())
	aRet := {QRY->CR_NUM,QRY->CR_NIVEL,QRY->CR_USER,QRY->CR_APROV,QRY->CR_TOTAL,QRY->CR_STATUS,QRY->CR_TIPO}
EndIf

QRY->(dbCloseArea())

RestArea(aArea)

Return(aRet)


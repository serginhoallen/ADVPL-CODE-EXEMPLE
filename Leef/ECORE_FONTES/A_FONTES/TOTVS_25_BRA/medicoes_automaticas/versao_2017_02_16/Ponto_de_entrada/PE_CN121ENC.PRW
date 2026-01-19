#Include 'Totvs.ch'
#INCLUDE "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"
/*{Protheus.doc} CN121ENC()
    Possibilita ao desenvolvedor realizar opera��es ap�s o encerramento da medi��o.
Importante
Esse ponto de entrada ser� acionado exclusivamente para medi��es que foram inclu�das pelo CNTA121.
Medi��es que tenham sido inclu�das pelo CNTA120, mesmo que sejam encerradas pela nova rotina(CNTA121), internamente 
o sistema identifica a origem da medi��o e a encerra utilizando a rotina antiga, nesse cen�rio o ponto de 
entrada CN121ENC n�o ser� acionado, e sim o antigo CN120ENCMD.
*/
User Function CN121ENC()
	Local lInTrans:= PARAMIXB[1] //Verdadeiro caso seja dentro da transa��o, Falso fora da transa��o
	Local lResult := PARAMIXB[2] //Verdadeiro caso encerramento tenha ocorrido com sucesso, falso caso tenha falhado por algum motivo.

	If lInTrans
		//MsgInfo("Chamada dentro da transa��o."  ,"U_CN121ENC")
	Else
	EndIf
	If lResult
		//        MsgInfo("Encerramento OK."      ,"U_CN121ENC")
	Else
		//        MsgInfo("Encerramento Falhou."  ,"U_CN121ENC")
	EndIf

Return

USer Function ENCMDECO(_DtaIni,_DtaFim,cNumMedica,cNumPlan,cContrCN9,cRevisCN9,aWorkMArc)
	Local lRet 		:= .F.
	Local aRetPV 	:= {}
	local aTemPV	:= {.F.,''}
	Local lTemPv	:= .F.
	Local cNumPV	:= ''
	local aareaCN9:= CN9->(getarea())
	lRet := CN121Encerr(.T.) //Realiza o encerramento da medi��o
	restarea(aareaCN9)
	If lRet
		aTemPV:=U_C5TemMD(cNumMedica)
		lTemPv:=aTemPV[1]
		cNumPV:=aTemPV[2]
		aRetPV:=U_ECOPOSENC(_DtaIni,_DtaFim,cNumMedica,cContrCN9,cRevisCN9,cNumPlan,lTemPv,cNumPV,aWorkMArc)
		restarea(aareaCN9)
	else
		aReturn[1]:=.F.
		aReturn[2]:= "Pedido de Venda NAO GERADO - Erro no encerramento da Medicao. "
		aReturn[3]:= ''
	endif
return({lRet,aRetPV[1],aRetPV[2],aRetPV[3]})

User Function ECOPOSENC(_DtaIni,_DtaFim,cNumMedica,cContrCN9,cRevisCN9,cNumPlan,lTemPv,cNumPV,aWorkMArc)
	local aAreaGer:= getarea()
	Local cAliasTMP  := GetNextAlias()
	//Local nTamCN9_CO := TamSx3("CN9_NUMERO")[1] 	// Tamanho do campo Contrato da tabela CN9
	//Local nTamCN9_RE := TamSx3("CN9_REVISA")[1] 	// Tamanho do campo Revisao  da tabela CN9
	Local nItem      := 0
	Local cCondPgto
	Local nMoeda
	local aReturn:={}
	local arrayRecno:={}
	Local cMedTp:=Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_MEDTP")
	Local nJ
	Local aLogPV:={}
	Local lTemCrg := .T.
	CN9->(DbsetOrder(1))
	CN9->(DbSeek(xFilial("CN9")+cContrCN9+cRevisCN9))
	CNA->(dbSetOrder(1)) //-- CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO
	CNA->(MsSeek(xFilial("CNA")+cContrCN9+cRevisCN9))
	CNF->(dbSetOrder(2))
	CNF->(DbGotop())
	CNF->(dbSeek(xFilial("CNF")+ cContrCN9+cRevisCN9))
	cCondPgto  := CN9->CN9_CONDPG
	nMoeda     := CN9->CN9_MOEDA//	Aadd(aLogPV,"Funcao que chamou: ")
	Aadd(aLogPV,"Contrato: "+CN9->CN9_NUMERO)
	Aadd(aLogPV,"Work Period: "+DTOC(CNF->CNF_DTAINI)+" e "+DTOc(CNF->CNF_DTAFIM))
	Aadd(aLogPV,"Tp Med: " +cMedTp)
	lTemCrg:= U_eCtCNF(CN9->CN9_NUMERO,CN9->CN9_REVISA)
	CNA->(dbSetOrder(1)) //CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO
	CNA->( DbSeek( FWxFilial("CNA",CN9->CN9_FILCTR) + CN9->(CN9_NUMERO + CN9_REVISA)))
	// CONSULTA QUE IRA VERIFICAR OS WORKLOGS DOS PERIODOS REFERENTE A MEDI��O PARA MONTAR O PEDIDO DE VENDA.
	cQuery := " SELECT Z2_WORKLOG, Z2_PRODUTO, Z2_ROLE, Z2_HORAS, Z2_CC, Z2_CLASSE, Z2_ITEM, Z2_CATCODE, Z2_REVISA, " + CRLF
	cQuery += "    Z2_EC05, Z2_EC06, Z2_EC07, Z2_EC08, Z2_EC09, Z2_EC10, Z2_DATA, Z2_DTINI, Z2_DTFIM, Z2_CONTRAT, Z2_ONCALL, Z2_MASTER, R_E_C_N_O_, " + CRLF
	cQuery += "    Z2_CLIENTE, Z2_LOJA, Z2_PROMED, Z2_HRSMED, " + CRLF
	cQuery += "    Z2_CLORCD, Z2_CLORCC, Z2_OPERD, Z2_OPERC, Z2_UNIDORC, Z2_HRSOVER, Z2_MEDICAO,R_E_C_N_O_ " + CRLF // NEWS
	cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 " + CRLF
	cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "' " + CRLF
	cQuery += "   AND SZ2.Z2_CLIENTE = '" + CNA->CNA_CLIENT + "' " + CRLF
	cQuery += "   AND SZ2.Z2_LOJA    = '" + CNA->CNA_LOJACL + "' " + CRLF
	//cQuery += "   AND SZ2.Z2_EC10    = '" + _cAccoutID + "' " + CRLF
	cQuery += "   AND SZ2.Z2_MEDICAO = ' ' " + CRLF		// SOMENTE WORKLOG QUE NAO GEROU MEDICAO
	cQuery += "   AND SZ2.Z2_PEDIDO  = ' ' " + CRLF		// SOMENTE WORKLOG QUE NAO GEROU PEDIDO DE VENDA
	cQuery += "   AND SZ2.Z2_GERAME ='1' " + CRLF		// SOMENTE WORKLOG QUE FORAM LIBERADOS PARA MEDICAO
	cQuery += "   AND SZ2.Z2_PROMED <> ' ' " + CRLF		// SOMENTE CAMPO DO PRODUTO DE MEDICAO PREENCHIDO
	cQuery += "   AND Z2_CONTRAT ='"+CN9->CN9_NUMERO+"' " + CRLF  		// MANOEL 10/10
	cQuery += "   AND Z2_REVISA ='"+CN9->CN9_REVISA+"' " + CRLF  		// MANOEL 10/10
	cQuery += "   AND Z2_DATA BETWEEN '"+DTOS(_DtaIni)+"' AND '"+DTOS(_DtaFim)+"' "  // assis em 23/05/24
	cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' " + CRLF
	MemoWrite("\logs\CN120ENCMD.SQL", cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )

	TcSetField(cAliasTMP,"Z2_DATA","D",8,0)
	TcSetField(cAliasTMP,"Z2_DTINI","D",8,0)
	TcSetField(cAliasTMP,"Z2_DTFIM","D",8,0)

	(cAliasTMP)->(dbGoTop())

	// POSICIONA NA SB1 PARA VERIFICAR O ARMAZEM DO PRODUTO
	SB1->( DbSetOrder(1)) // B1_FILIAL + B1_COD
	SB1->( MsSeek(xFilial("SB1")+(cAliasTMP)->Z2_PROMED))
	nItem:=0
	// LA�O DE REPETI��O DA CONSULTA ACIMA QUE IRA TRAZER TODOS OS ITENS NA SZ2 QUE SER�O GRAVADOS NA SC5/SC6 PEDIDO DE VENDAS
	While (cAliasTMP)->(!EOF())
		If (nScan := aScan(aWorkMArc, { |x| alltrim(x[1]) == alltrim((cAliasTMP)->Z2_WORKLOG) } )) > 0
			aAdd ( aRRayRecno,	{ (cAliasTMP)->R_E_C_N_O_} )
		EndIf
		(cAliasTMP)->(DbSkip())
	ENDDO
	if (lTemPv)
		aReturn:=array(3)
		aReturn[1]:=.T.
		aReturn[2]:= "Pedido de Venda Gerado Numero: " + cNumPV
		aReturn[3]:=cNumPV
	endif
	If aReturn[1] // Sucesso
		Aadd(aLogPV,aReturn[2])
		Begin Transaction
			For nJ := 1 to Len(aRRayRecno)
				// Se eh valido Recno e eh o contrato e revisao que esta sendo gerado, atualiza o numero do pedido de venda
				If aRRayRecno[nJ][01] > 0
					DbSelectArea("SZ2")
					DbGoTo(aRRayRecno[nJ][01])
					RecLock("SZ2",.f.)
					SZ2->Z2_PEDIDO 	:= aReturn[3]
					SZ2->Z2_MEDICAO := cNumMedica
					SZ2->(MsUnLock())
					//  Atualiza o Comparador com o Numero da Medi��o
					M2Z->(DbSetOrder(1))
					if M2Z->(DbSeek(SZ2->Z2_WORKLOG))
						if Reclock("M2Z",.F.)
							M2Z->M2Z_PEDIDO := aReturn[3]
							M2Z->M2Z_MEDICA:= cNumMedica
							M2Z->(MSUNLOCK())
						endif
					endif
					//  Atualiza o Comparador com o Numero da Medi��o
				EndIf
			Next nJ
		End Transaction
	Else // Erro
		Aadd(aLogPV,"Erro na geracao do pedido de venda.")
		Aadd(aLogPV,aReturn[2]           )
	EndIf
//	If Len( aLogPV ) > 0
//		aEval( aLogPV, {|x| AutoGrLog( x ) } )
//		MostraErro()
//	EndIf
	restarea(aAreaGer)
Return(aReturn)

Static Function fTpWork(cTp)
	cDescTp:=""
	If cTp=="1"
		cDescTp:="Vacation"
	ElseiF cTp=="2"
		cDescTp:="Oncall"
	ElseiF cTp=="3"
		cDescTp:="Domingo"
	ElseiF cTp=="4"
		cDescTp:="Feriado"
	ElseiF cTp=="5"
		cDescTp:="Overtime"
	ElseiF cTp=="6"
		cDescTp:="Recur+Hourly"
	ElseiF cTp=="7"
		cDescTp:="Bucket H With Cap"
	ElseiF cTp=="8"
		cDescTp:="Non-Ref Retain"
	ElseiF cTp=="9"
		cDescTp:="Saturday"
	End
Return cDescTp




USer Function C5TemMD(cNumMed)
	Local cQuery := " SELECT C5_NUM "
	Local cAliasTM2 := GetNextAlias()
	local lTemPV:=.F.
	Local cNumC5:= ""
	Local aGetAr:= getarea()
	cQuery += " FROM " + RetSqlName("SC5") + " SC5 "
	cQuery += " WHERE C5_FILIAL = '" + xFilial("SC5") + "' "
	cQuery += " AND C5_MDNUMED = '" + cNumMed + "' "
	cQuery += " AND SC5.D_E_L_E_T_ = ' ' "
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTM2,.F.,.T. )
	(cAliasTM2)->(dbGoTop())
	if !((cAliasTM2)->(eof()))
		If !Empty( (cAliasTM2)->C5_NUM )
			lTemPV:=.T.
			cNumC5 := (cAliasTM2)->C5_NUM
		endif
	endif
	(cAliasTM2)->(dbCloseArea())
	restarea(aGetAr)
return({lTemPV,cNumC5})

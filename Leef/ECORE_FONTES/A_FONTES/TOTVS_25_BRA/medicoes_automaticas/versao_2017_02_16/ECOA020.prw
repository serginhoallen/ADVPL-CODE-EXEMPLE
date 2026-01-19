#Include 'Totvs.ch'
#Include 'rwmake.ch'

// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ³ ECOA020  ³ Autor ³ Joao Mattos           ³ Data ³23/06/2016³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³ Selecao das Medicoes                                       ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³ ECOA020()                                                  ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ Nenhum                                                     ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³ Nenhum                                                     ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Cliente   ³ ECore                                                      ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³                          ULTIMAS ALTERACOES                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³            ³        ³                                                 ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
User Function ECOA020()

	Local aArea    := GetArea()
	Local aAreaSX3 := SX3->(GetArea())
	Local cPerg    := "ECOA020"
	Local lOk      := .T.
	Local oBrowse  := Nil
	Local aColunas := {}
	Local dDtRef   := Ctod('  /  /  ')
	Local nJ       := 0
	Private _cAliasCNF := GetNextAlias()
	Private _cArqTrab  := Nil
	Private _aCampos   := {}
	Private aRotina    := MenuDef()
	pRIVATE aStruct2   :={}
	// CUIDADO !!!!
	// OMG !!! Ax em  10/01/24  - Variavel pública, subs por parametro ou passar variavel por referencia "@"
	Public _a_WorkLog := {}
	// ESSA VARIAVEL é UTILIZADA SEM DECLARAÇÂO pelos fontes  : ECOA020, ECOA021, ECOA022
	A020SX1( cPerg )

	If Pergunte( cPerg, .T. )

		If __LANGUAGE=='PORTUGUESE'
			cPergunta:="Deseja trazer somente as worklogs do periodo selecionado?"
			cAtencao:="Periodo das Worklogs"
		Else
			cPergunta:="Consider only worklogs within period defined on the select installment?"
			cAtencao:="Worklog Period"
		End
		dDtRef := MV_PAR01
		MsgRun( OemToAnsi("Aguarde. Selecionando Medições..."),"Processando",{ || lOk := A020MEDIC( cPerg,dDtRef )  })

		If lOk

			cMesCompet := Substr(DToS(dDtRef),5,2)
			cAnoCompet := Substr(DToS(dDtRef),1,4)

			oBrowse := FWMBrowse():New()

			//descrição do browse
			oBrowse:SetDescription('Medições não realizadas - Período: ' + cMesCompet + '/'+cAnoCompet ) // Dtoc(dDtRef))

			//tabela temporaria
			oBrowse:SetAlias(_cAliasCNF)

			//define as colunas para o browse
			For nJ := 1 to Len(_aCampos)

				DbSelectArea("SX3")
				DbSetOrder(2)
				If MsSeek( _aCampos[nJ][1] )
					IF _aCampos[nJ][1]=='CNF_FILIAL'
						cTitulo:='Needs Approval'
					Elseif _aCampos[nJ][1]=='CNF_TXTAPR'
						LOOP
					ELSE
						cTitulo:=SX3->X3_TITULO
					eNDif
					aAdd( aColunas, { cTitulo, _aCampos[nJ][1], _aCampos[nJ][2], _aCampos[nJ][3], _aCampos[nJ][4], SX3->X3_PICTURE } )
				EndIf
			Next nJ

			//seta as colunas para o browse
			oBrowse:SetFields(aColunas)

			//define as legendas
			oBrowse:AddLegend('CNC_CLIENT <> " " ',"BR_VERDE" ,"Legenda Verde")

			//abre o browse
			oBrowse:Activate()

			CloseBrowse()

			DbSelectArea(_cAliasCNF)
			DbCloseArea()
			FErase(_cArqTrab + GetDbExtension())  // Deletando o arquivo
			FErase(_cArqTrab + OrdBagExt())       // Deletando índice

		Else

			Aviso(	"Atenção", "Nenhuma Medição prevista para esta data.", {"Ok"}, 3 )
		EndIf
	EndIf

	RestArea ( aAreaSX3 )
	RestArea ( aArea )

Return ( Nil )


//  ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//  ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//  ±±³Funcao    ³A020MEDIC ³ Autor ³ Joao Mattos           ³ Data ³23/06/2016³±± 
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Descricao ³Localiza Medicoes                                           ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Sintaxe   ³A020MEDIC( perguntas )                                      ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Parametros³ExpC01 = perguntas                                          ³±±
//  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//  ±±³Retorno   ³ExpL01 = Verdadeiro ou Falso                                ³±±
//  ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//  ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function A020MEDIC( cPerg,dDtRef )


	Local cQuery     := ""
	Local aTamSX3    := {}
	Local aStruct    := { "CNC_CLIENT", "CNC_LOJACL", "A1_NOME", "CN9_ACNID", "Z3_DESCRIC", "CNF_PRUMED","CNF_TXTAPR","CNF_FILIAL","CNF_DTAINI","CNF_DTAFIM" }
	Local aInd       := {}
	Local nX         := 0
	Local cAliasTMP  := GetNextAlias()
	Local _dDtRef    := dDtRef
	Local aAreaSA1   := SA1->( GetArea() )
	Local aAreaSZ3   := SZ3->( GetArea() )
	Private lReturn  := .f. //Substitui de Local para Private Leef - Douglas
	//Local aWorkLog   := {}
	aStruct2   :={{"CNF_TXTAPR","C",150,0,"Approval Text" },;
		{"CNF_FILIAL" ,"C",1 ,0,'Needs Approval'},;
		}
	SA1->( DbSetOrder( 1 ) ) // A1_FILIAL + A1_COD + A1_LOJA
	SZ3->( DbSetOrder( 1 ) ) // Z3_FILIAL + Z3_CODIGO + Z3_CC + Z3_CLVL + Z3_ITEMCT

	// Pergunte( cPerg, .f. )
	// _dDtRef := MV_PAR01

	For nX := 1 to Len(aStruct)

		aTamSX3 := TamSX3(aStruct[nX])

		If Len(aTamSX3)==0
			nScan := aScan(aStruct2, { |x| x[1] ==aStruct[nX] } )

			IF  nScan <> 0

				aAdd(_aCampos,{aStruct[nX],aStruct2[nScan,2],aStruct2[nScan,3],aStruct2[nScan,4]})
			End

		else
			aAdd(_aCampos,{aStruct[nX],aTamSX3[3],aTamSX3[1],aTamSX3[2]})
		end
	Next nX

	_cArqTrab := CriaTrab(_aCampos,.T.)

	aAdd( aInd, { CriaTrab(Nil,.F.),"CNC_CLIENT+CNC_LOJACL+CN9_ACNID+Dtos(CNF_PRUMED)","Cliente+Loja+AccountID+Dt.Prev.Medicao"})

	//Seleciona o arquivo temporário como uma área de trabalho válida e atribui o Alias "ARQTMP"
	dbUseArea(.T.,"DBFCDX",_cArqTrab,_cAliasCNF,.T.,.F.)

	For nX	:= 1 to Len(aInd)

		//Cria os índices utiliando o comando IndRegua
		IndRegua(_cAliasCNF,aInd[nX,1],aInd[nX,2],,,OemToAnsi("Criando Índice Temporário..."))
	Next nX
	cDtaCompt :=  STRZERO(month(_dDtRef),2)+"/"+STRZERO(year(_dDtRef),4)
	// Assis desvio para validar de CNF as DTAINI e DTAFIM
	// U_VLDDTCNF(_dDtRef,cDtaCompt)
	cQuery := " SELECT CNC_CLIENT, CNC_LOJACL, CN9_ACNID, CNF_PRUMED, CNF_TXTAPR, CNF_DTAINI, CNF_DTAFIM " + CRLF
	cQuery += " FROM " + RetSqlName("CNF") + " CNF, " + RetSqlName("CN9") + " CN9, " + RetSqlName("CNC") + " CNC " +CRLF
	cQuery += " WHERE CNF.CNF_FILIAL = '" + xFilial("CNF") + "' " + CRLF
//	cQuery += "   AND LEFT(CNF.CNF_PRUMED,6) = '" + LEFT(DTOS(_dDtRef),6) + "' AND CNF.CNF_COMPET = '" +cDtaCompt  + "' " + CRLF
	cQuery += "   AND CNF.CNF_PRUMED = '" + DTOS(_dDtRef) +"' "  //  + "' AND CNF.CNF_COMPET = '" +cDtaCompt  + "' " + CRLF
	//cQuery += "   AND CNF.CNF_SALDO > 0 " + CRLF     //manoel
	cQuery += "   AND CN9.CN9_FILIAL = '" + xFilial("CN9") + "' " + CRLF
	cQuery += "   AND CN9.CN9_NUMERO = CNF.CNF_CONTRA " + CRLF
	cQuery += "   AND CN9.CN9_REVISA = CNF.CNF_REVISA " + CRLF
	cQuery += "	  AND CN9.CN9_SITUAC = '05' " + CRLF
	cQuery += "   AND CN9.CN9_ECOMED = '1'" + CRLF	// SOMENTE CONTRATOS COM MEDICAO AUTOMATICA
	cQuery += "   AND CNC.CNC_FILIAL = '" + xFilial("CNC") + "' " + CRLF
	cQuery += "   AND CNC.CNC_NUMERO = CNF.CNF_CONTRA " + CRLF
	cQuery += "   AND CNC.CNC_REVISA = CNF.CNF_REVISA " + CRLF
	cQuery += "   AND CNF.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   AND CN9.D_E_L_E_T_ = ' '  " + CRLF
	cQuery += "   AND CNC.D_E_L_E_T_ = ' ' " + CRLF
	//JP alteração para buscar da View VW_SZ2
//	cQuery += "   AND EXISTS (SELECT Z2_WORKLOG FROM VW_SZ2  SZ2 "    //assiss em 110423
	cQuery += "   AND EXISTS (SELECT Z2_WORKLOG FROM  "+RETSQLNAME("SZ2")+" SZ2 "
	cQuery += "   	WHERE Z2_CONTRAT=CN9_NUMERO " + CRLF
//	cQuery += "   	AND  Z2_CONTRAT=CN9_NUMERO " + CRLF		
	cQuery += "   	AND  Z2_MEDICAO='' " + CRLF
	cQuery += "   	AND  Z2_PEDIDO='' " + CRLF
	cQuery += "   	AND  Z2_GERAME='1' " + CRLF
	cQuery += "     AND  Z2_CLIENTE = CNC_CLIENT "
	cQuery += "     AND  Z2_LOJA    = CNC_LOJACL  "
	cQuery += "   	AND  Z2_FILIAL = '"+XFiLIAL('CN9')+"') " + CRLF
	cQuery += " GROUP BY CNC_CLIENT, CNC_LOJACL, CN9_ACNID, CNF_PRUMED, CNF_TXTAPR, CNF_DTAINI, CNF_DTAFIM  " + CRLF
	cQuery += " ORDER BY CNC_CLIENT, CNC_LOJACL, CN9_ACNID, CNF_PRUMED, CNF_TXTAPR, CNF_DTAINI, CNF_DTAFIM " + CRLF
	MEMOWRITE("\ECOA020.SQL", cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )
	TcSetField(cAliasTMP,"CNF_PRUMED","D",8,0)
	TcSetField(cAliasTMP,"CNF_DTAINI","D",8,0)
	TcSetField(cAliasTMP,"CNF_DTAFIM","D",8,0)
	dbGoTop()
	While !Eof()

		// Pesquisa Cliente
		SA1->( MsSeek( xFilial("SA1") + (cAliasTMP)->CNC_CLIENT + (cAliasTMP)->CNC_LOJACL ) )

		// Pesquisa CountID
		SZ3->( MsSeek( xFilial("SZ3") + (cAliasTMP)->CN9_ACNID ) )

		//JP tirando o worklog

		// Somente registros de cliente e account para worklogs existentes
		//aWorkLog := U_ECOA20WL ( (cAliasTMP)->CNC_CLIENT, (cAliasTMP)->CNC_LOJACL, (cAliasTMP)->CN9_ACNID, (cAliasTMP)->CNF_PRUMED, lPeriodo )

		//If Len(aWorkLog) > 0
		If !Empty((cAliasTMP)->CN9_ACNID)
			//grava arq temp
			dbSelectArea(_cAliasCNF)
			RecLock(_cAliasCNF,.T.)
			(_cAliasCNF)->CNC_CLIENT	:= (cAliasTMP)->CNC_CLIENT
			(_cAliasCNF)->CNC_LOJACL	:= (cAliasTMP)->CNC_LOJACL
			(_cAliasCNF)->CN9_ACNID		:= (cAliasTMP)->CN9_ACNID
			(_cAliasCNF)->Z3_DESCRIC	:= SZ3->Z3_DESCRIC
			(_cAliasCNF)->CNF_PRUMED	:= (cAliasTMP)->CNF_PRUMED
			(_cAliasCNF)->A1_NOME		:= SA1->A1_NOME
			(_cAliasCNF)->CNF_TXTAPR	:= (cAliasTMP)->CNF_TXTAPR
			(_cAliasCNF)->CNF_DTAINI	:= (cAliasTMP)->CNF_DTAINI
			(_cAliasCNF)->CNF_DTAFIM 	:= (cAliasTMP)->CNF_DTAFIM
			If Empty((cAliasTMP)->CNF_TXTAPR)
				If __LANGUAGE=='PORTUGUESE'
					cTxt:='Não'
				Else
					cTxt='No'
				End

			else
				if __LANGUAGE=='ENGLISH'
					cTxt:='Yes'
				Else
					cTxt='Sim'
				End
			end
			(_cAliasCNF)->CNF_FILIAL	:= cTxt
			MsUnlock()
		EndIf

		lReturn   := .t.

		dbSelectArea(cAliasTMP)
		dbSkip()
	EndDo
	dbSelectArea(cAliasTMP)
	dbCloseArea()
	//cn9SCNF(_DDTREF)
	RestArea( aAreaSZ3 )
	RestArea( aAreaSA1 )

Return ( lReturn )

static function CN9SCNF(_DDTREF)
	Local aAreaGet:=Getarea()
	Local cQuery := ''
	Local dIni := ctod('01/'+strzero(month(MonthSub(_dDtRef,1)),2)+'/'+strzero(year(MonthSub(_dDtRef,1)),4))
	Local dFim := LastDate(dIni)
	Local cAliasTMP  := GetNextAlias()
	cQuery := " SELECT CNC_CLIENT, CNC_LOJACL, CN9_ACNID  " + CRLF
	cQuery += " FROM " + RetSqlName("CN9") + " CN9, " + RetSqlName("CNC") + " CNC " +CRLF
	cQuery += " WHERE  CN9.CN9_FILIAL = '" + xFilial("CN9") + "' " + CRLF
	cQuery += "	  AND CN9.CN9_SITUAC = '05' " + CRLF
	cQuery += "   AND CN9.CN9_ECOMED = '1'" + CRLF	// SOMENTE CONTRATOS COM MEDICAO AUTOMATICA
	cQuery += "   AND CNC.CNC_FILIAL = '" + xFilial("CNC") + "' " + CRLF
	cQuery += "   AND CNC.CNC_NUMERO = CN9.CN9_NUMERO " + CRLF
	cQuery += "   AND CNC.CNC_REVISA = CN9.CN9_REVISA " + CRLF
	cQuery += "   AND CN9.D_E_L_E_T_ = ' '  " + CRLF
	cQuery += "   AND CNC.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   AND EXISTS (SELECT Z2_WORKLOG FROM  "+RETSQLNAME("SZ2")+" SZ2 "
	cQuery += "   	WHERE Z2_CONTRAT=CN9_NUMERO " + CRLF
	cQuery += "   	AND  Z2_MEDICAO='' " + CRLF
	cQuery += "   	AND  Z2_PEDIDO='' " + CRLF
	cQuery += "   	AND  Z2_GERAME='1' " + CRLF
	cQuery += "     AND  Z2_CLIENTE = CNC_CLIENT "
	cQuery += "     AND  Z2_LOJA    = CNC_LOJACL  "
	cQuery += " AND  Z2_DATA BETWEEN "+dtos(dIni)+" AND "+dtos(dFim) + CRLF
	cQuery += "   	AND  Z2_FILIAL = '"+XFiLIAL('CN9')+"') " + CRLF

	cQuery += "   AND NOT EXISTS (SELECT CNF_CONTRA FROM "+RETSQLNAME("CNF")+" CNF "
	cQuery += "   	WHERE CNF.D_E_L_E_T_='' " + CRLF
	cQuery += "   AND CNF.CNF_CONTRA = CN9.CN9_NUMERO" + CRLF
	cQuery += "   AND CNF.CNF_REVISA = CN9.CN9_REVISA " + CRLF
	cQuery += "   AND CNF.CNF_FILIAL = '"+XFiLIAL('CN9')+"') " + CRLF
	cQuery += " GROUP BY CNC_CLIENT, CNC_LOJACL, CN9_ACNID " + CRLF
	cQuery += " ORDER BY CNC_CLIENT, CNC_LOJACL, CN9_ACNID " + CRLF
	MEMOWRITE("\ECOA020_LF.SQL", cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )
	dbGoTop()
	While !Eof()
		dbSelectArea(_cAliasCNF)
		RecLock(_cAliasCNF,.T.)
		(_cAliasCNF)->CNC_CLIENT	:= (cAliasTMP)->CNC_CLIENT
		(_cAliasCNF)->CNC_LOJACL	:= (cAliasTMP)->CNC_LOJACL
		(_cAliasCNF)->CN9_ACNID		:= (cAliasTMP)->CN9_ACNID
		(_cAliasCNF)->Z3_DESCRIC	:= SZ3->Z3_DESCRIC
		(_cAliasCNF)->CNF_PRUMED	:= _dDtRef
		(_cAliasCNF)->A1_NOME		:= SA1->A1_NOME
		//(_cAliasCNF)->CNF_TXTAPR	:= (cAliasTMP)->CNF_TXTAPR
		(_cAliasCNF)->CNF_DTAINI	:= dIni
		(_cAliasCNF)->CNF_DTAFIM 	:= dFim
		MsUnlock()
		//lReturn   := .t.
		dbSelectArea(cAliasTMP)
		dbSkip()
	EndDo
	dbSelectArea(cAliasTMP)
	dbCloseArea()
	Restarea(aAreaGet)
	lReturn   := .t.
return



// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Programa  ³MenuDef   ³ Autor ³ Joao Mattos           ³ Data ³24/06/2016³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³ Utilizacao de menu Funcional                               ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³Parametros do array a Rotina:                               ³±±
// ±±³          ³1. Nome a aparecer no cabecalho                             ³±±
// ±±³          ³2. Nome da Rotina associada                                 ³±±
// ±±³          ³3. Reservado                                                ³±±
// ±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
// ±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
// ±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
// ±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
// ±±³          ³    4 - Altera o registro corrente                          ³±±
// ±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
// ±±³          ³5. Nivel de acesso                                          ³±±
// ±±³          ³6. Habilita Menu Funcional                                  ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³          ³               ³                                            ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function MenuDef()

	Local aRotina := {}

	aAdd( aRotina, { 		OemToAnsi("Preparar Medição")	, "U_ECOA021( (_cAliasCNF)->CNC_CLIENT, (_cAliasCNF)->CNC_LOJACL, (_cAliasCNF)->CN9_ACNID, (_cAliasCNF)->CNF_PRUMED, (_cAliasCNF)->CNF_TXTAPR, (_cAliasCNF)->CNF_DTAINI,(_cAliasCNF)->CNF_DTAFIM )"	, 0 , 2	} )
	if u_Leefer()
		aAdd( aRotina, { 		OemToAnsi("Ajuste SN3")	, "U_AJSN3()"	, 0 , 2	} )
		aAdd( aRotina, { 		OemToAnsi("ECOC400")	, "U_ECOC400()",0,2})
	endif



Return(aRotina)


// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ³A020SX1   ³ Autor ³ Joao Mattos           ³ Data ³23/06/2016³±± 
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³Criacao do grupo de perguntas                               ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³A020SX1 (CPERG )                                            ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ExpC1: Grupo de perguntas                                   ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³Nenhum                                                      ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function A020SX1( cPerg )

	Local aP      := {}
	Local aHelp   := {}
	Local nI      := 0
	Local cSeq    := ""
	Local cMvCh   := ""
	Local cMvPar  := ""

	//			Texto Pergunta	       	Tipo 	Tam 	  Dec  	G=get ou C=Choice  	Val   	F3		Def01 	  Def02 	 Def03   Def04   Def05
	aAdd( aP,{	"Dt. Referência Medições?",	"D",	 08,		0,		"G",	       		"",	  "   ",   "",		"",			"",		"",		""})

	//           012345678912345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//                    1         2         3         4         5         6         7         8         9        10        11        12
	aAdd( aHelp,{ "Informe a Data de Referência das Medições" , "", "" })

	For nI := 1 To Len( aP )

		cSeq	:= StrZero( nI,2,0 )
		cMvPar	:= "mv_par" + cSeq
		cMvCh	:= "mv_ch" + IiF( nI<=9,Chr(nI+48),Chr(nI+87) )

		PutSx1(cPerg,;
			cSeq,;
			aP[nI,1],aP[nI,1],aP[nI,1],;
			cMvCh,;
			aP[nI,2],;
			aP[nI,3],;
			aP[nI,4],;
			1,;
			aP[nI,5],;
			aP[nI,6],;
			aP[nI,7],;
			"",;
			"",;
			cMvPar,;
			aP[nI,8],aP[nI,8],aP[nI,8],;
			"",;
			aP[nI,9],aP[nI,9],aP[nI,9],;
			aP[nI,10],aP[nI,10],aP[nI,10],;
			aP[nI,11],aP[nI,11],aP[nI,11],;
			aP[nI,12],aP[nI,12],aP[nI,12],;
			aHelp[nI],;
			{},;
			{},;
			"")

	Next nI
Return ( Nil )

// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ³ ECOA20WL ³ Autor ³ Joao Mattos           ³ Data ³08/09/2016³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³ Verifica se existe worklog para este cliente,account id ,dt³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³ U_ECOA20WL( codigo do cliente, loja do cliente, account id)³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ ExpC01 = Codigo do cliente                                 ³±±
// ±±³          ³ ExpC02 = loja do cliente                                   ³±±
// ±±³          ³ ExpC03 = account id                                        ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³ ExpL01 - Verdadeiro ou Falso                               ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Cliente   ³ ECore                                                      ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³                          ULTIMAS ALTERACOES                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³            ³        ³                                                 ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
User Function ECOA20WL( _cClient, _cLoja, _cAccoutID, _dDtRef)

	Local aArea      := GetArea()
	Local aAreaSX5   := SX5->( GetArea() )
	Local cAliasCNF  := GetNextAlias()
	Local cAliasSZ2  := GetNextAlias()
	Local cAliasCNS  := GetNextAlias()
	Local cAliasCN9  := GetNextAlias()
	Local cQuer		 := ""
	Local cQuery     := ""
	Local cQueryCNS  := ""
	Local aReturn    := {}
	Local nScan      := 0
	Local aCenario   := {} // Cenarios conforme o campo CN1_TPMED
	Local cCenario   := ""
	Local cDescrCena := ""
	Local dDataIni   := Ctod('')
	Local dDataFim   := Ctod('')
	Local cContrato	 := ""
	Local cRevisao	 := ""
	Local dStartWork := ""
	Local dEndWork	 := ""
	Local cValor	 := ""
	Local aPARCSCNF 	 := {}
	Private lTemCnf := .F.

	aCenario := {	"1",; // Cenario 1 = CN1_TPMED == "1"
	"3",; // Cenario 2 = CN1_TPMED == "3"
	"5",; // Cenario 3 = CN1_TPMED == "5"
	"6",; // Cenario 4 = CN1_TPMED == "6"
	"4",; // Cenario 5 = CN1_TPMED == "4"
	"8",; // Cenario 6 = CN1_TPMED == "8"
	"9";  // Cenario 7 = CN1_TPMED == "9"
	}
	//----Leef - Douglas

	cQuer := "SELECT CN9_NUMERO, CN9_REVISA, CN9_DTINIC, CN9_DTFIM, CN9_VLATU, CN9_ACNID "
	cQuer += " FROM " + RetSqlName("CN9") +" CN9 "
	cQuer += " WHERE    CN9.CN9_FILIAL = '" + xFilial("CN9") + "' "
	cQuer += " AND CN9.CN9_ACNID  = '" + _cAccoutID + "' "
	cQuer += " AND CN9.CN9_SITUAC = '05'  "
	cQuer += " AND CN9.D_E_L_E_T_ = ' '   "
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuer),cAliasCN9,.F.,.T. )
	While !Eof()
		cContrato	 := (cAliasCN9)-> CN9_NUMERO
		cRevisao	 := (cAliasCN9)-> CN9_REVISA
		dStartWork   := stod((cAliasCN9)-> CN9_DTINIC)
		dEndWork	 := stod((cAliasCN9)-> CN9_DTFIM)
		cValor	     := (cAliasCN9)-> CN9_VLATU
		dbSkip()
	Enddo
	dbSelectArea(cAliasCN9)
	dbCloseArea()

// Assis em 05/01/24   TEsta se existe cronograma Financeiro para tipo de contrato de medição eventual.
	lTemCnf:=U_TEMCNF(cContrato,cRevisao)  // Função no NEWJIRA.PRW
	if !(lTemCnf)
		aRetCNA:=U_EJ_CNA(cContrato,cRevisao) // Função no NEWJIRA.PRW
		dStartWork	:=aRetCNA[1]
		dEndWork	:=aRetCNA[2]
		cValor      :=aRetCNA[3]
	endif
	if lTemCnf
		cCampos 	:= "CNF_CONTRA, CNF_REVISA, CNF_NUMERO, CNF_PARCEL, CNF_PRUMED, CNF_DTAINI, CNF_DTAFIM, CNC_CLIENT, CNC_LOJACL, CN9_ACNID, CN9_TPCTO, CNF_PARCEL, CNF_NUMPLA, CN1_MEDTP "
		cTabelas 	:= " FROM " + RetSqlName("CNF") + " CNF, " + RetSqlName("CNC") + " CNC, " + RetSqlName("CN9") + " CN9, " + RetSqlName("CN1") + " CN1 "
		cWhere 		:= " WHERE CNF.CNF_FILIAL = '" + xFilial("CNF") + "' "
		cWhere 		+= "   AND CNF.CNF_PRUMED = '" + DTOS(_dDtRef) + "' " 
		cWhere 		+= "   AND CNC.CNC_FILIAL = '" + xFilial("CNC") + "' "
		cWhere 		+= "   AND CNC.CNC_NUMERO = CNF_CONTRA "
		cWhere 		+= "   AND CNC.CNC_REVISA = CNF_REVISA "
		cWhere 		+= "   AND CNC.CNC_CLIENT = '" + _cClient + "' "
		cWhere 		+= "   AND CNC.CNC_LOJACL = '" + _cLoja + "' "
		cWhere 		+= "   AND CN9.CN9_FILIAL = '" + xFilial("CN9") + "' "
		cWhere 		+= "   AND CN9.CN9_NUMERO = CNF_CONTRA "
		cWhere 		+= "   AND CN9.CN9_REVISA = CNF_REVISA "
		cWhere 		+= "   AND CN9.CN9_ACNID  = '" + _cAccoutID + "' "
		cWhere 		+= "   AND CN9.CN9_SITUAC = '05' "
		cWhere 		+= "   AND CN1.CN1_FILIAL = '" + xFilial("CN1") + "' "
		cWhere 		+= "   AND CN1.CN1_CODIGO = CN9.CN9_TPCTO "
		cWhere 		+= "   AND CNF.D_E_L_E_T_ = ' ' "
		cWhere 		+= "   AND CNC.D_E_L_E_T_ = ' ' "
		cWhere 		+= "   AND CN9.D_E_L_E_T_ = ' ' "
		cWhere 		+= "   AND CN1.D_E_L_E_T_ = ' ' "
	else
		//------------------
		aPARCSCNF := U_PARCSCNF(cContrato,cRevisao,dStartWork,dEndWork,cValor)// retorno -> {cContrato, cRevisao, cTpCto, CVALTOCHAR(nParc), ValParc, cCompet })
		cDtaCompt := STRZERO(month(_dDtRef),2)+"/"+STRZERO(year(_dDtRef),4)
		nPos := ascan(aPARCSCNF,{|x| x[6] ==  cDtaCompt  })
		if empty(dDataIni)
			dDataIni := ctod(strzero(day(dStartWork),2)+'/'+strzero(month(MonthSub(_dDtRef,1)),2)+'/'+strzero(year(MonthSub(_dDtRef,1)),4))
			dDataFim := LastDate(dDataIni)
		endif

		// " CNF.CNA_CONTRA AS CNF_CONTRA, CNF.CNA_REVISA AS CNF_REVISA, CNF.CNA_NUMERO AS CNF_NUMPLA, '"+ aPARCSCNF[nPos,4] + "' AS CNF_PARCEL, '" +dtos(_dDtRef)+ "'  AS CNF_PRUMED,'" +dtos(dStartWork)+ "' AS  CNA_DTINI, '" +dtos(dEndWork)+ "' AS CNA_DTFIM"   CNF_DTAINI, CNF_DTAFIM
		cCampos 	:= " CNA.CNA_CONTRA AS CNF_CONTRA, ' ' AS CNF_NUMERO, CNA.CNA_REVISA AS CNF_REVISA , CNA.CNA_NUMERO AS CNF_NUMPLA, '"+ aPARCSCNF[nPos,4] + "' AS CNF_PARCEL, '" +dtos(_dDtRef)+ "'  AS CNF_PRUMED,'" +dtos(dDataIni)+ "' AS  CNF_DTAINI, '" +dtos(dDataFIM)+ "' AS CNF_DTAFIM, CNC_CLIENT, CNC_LOJACL, CN9_ACNID, CN9_TPCTO, CN1_MEDTP "
		cTabelas 	:= " FROM " + RetSqlName("CNA") + " CNA, " + RetSqlName("CNC") + " CNC, " + RetSqlName("CN9") + " CN9, " + RetSqlName("CN1") + " CN1 "
		cWhere 		:= " WHERE CNA.CNA_FILIAL = '" + xFilial("CNA") + "' "
		cWhere 		+= "   AND CNC.CNC_FILIAL = '" + xFilial("CNC") + "' "
		cWhere 		+= "   AND CNC.CNC_NUMERO = CNA.CNA_CONTRA "
		cWhere 		+= "   AND CNC.CNC_REVISA = CNA.CNA_REVISA "
		cWhere 		+= "   AND CNC.CNC_CLIENT = '" + _cClient + "' "
		cWhere 		+= "   AND CNC.CNC_LOJACL = '" + _cLoja + "' "
		cWhere 		+= "   AND CN9.CN9_FILIAL = '" + xFilial("CN9") + "' "
		cWhere 		+= "   AND CN9.CN9_NUMERO = CNA.CNA_CONTRA "
		cWhere 		+= "   AND CN9.CN9_REVISA = CNA.CNA_REVISA "
		cWhere 		+= "   AND CN9.CN9_ACNID  = '" + _cAccoutID + "' "
		cWhere 		+= "   AND CN9.CN9_SITUAC = '05' "
		cWhere 		+= "   AND CN1.CN1_FILIAL = '" + xFilial("CN1") + "' "
		cWhere 		+= "   AND CN1.CN1_CODIGO = CN9.CN9_TPCTO "
		cWhere 		+= "   AND CNA.D_E_L_E_T_ = ' ' "
		cWhere 		+= "   AND CNC.D_E_L_E_T_ = ' ' "
		cWhere 		+= "   AND CN9.D_E_L_E_T_ = ' ' "
		cWhere 		+= "   AND CN1.D_E_L_E_T_ = ' ' "
	endif
	cQuery 		:= " SELECT " + cCampos + cTabelas + cWhere
	MEMOWRITE("QUERY.TXT",CQUERY)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasCNF,.F.,.T. )
	TcSetField(cAliasCNF,"CNF_DTAINI","D",8,0)
	TcSetField(cAliasCNF,"CNF_DTAFIM","D",8,0)
	While !((cAliasCNF)->(Eof()))
		dDataIni:=(cAliasCNF)->CNF_DTAINI
		dDataFim:=(cAliasCNF)->CNF_DTAFIM
		If (cAliasCNF)->CN1_MEDTP $  aCenario[1] + "|" + aCenario[2] + "|" + aCenario[3] + "|" + aCenario[4] + "|" + aCenario[6] + "| "

			cCenario := Str(AsCan(aCenario,(cAliasCNF)->CN1_MEDTP),1)
			cDescrCena := ""
			If SX5->( dbSeek( xFilial("SX5") + "ZY" + (cAliasCNF)->CN1_MEDTP ) )
				cDescrCena := X5DESCRI()
			EndIf
			cQuery := " SELECT Z2_WORKLOG, Z2_PRODUTO "
			cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 "
			cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "' "
			cQuery += "   AND SZ2.Z2_CLIENTE = '" + (cAliasCNF)->CNC_CLIENT + "' "
			cQuery += "   AND SZ2.Z2_LOJA    = '" + (cAliasCNF)->CNC_LOJACL + "' "
			cQuery += "   AND SZ2.Z2_EC10    = '" + (cAliasCNF)->CN9_ACNID  + "' "
			cQuery += "   AND SZ2.Z2_CONTRAT = '" + (cAliasCNF)->CNF_CONTRA + "' "
			cQuery += "   AND SZ2.Z2_REVISA = '" + (cAliasCNF)->CNF_REVISA + "' "
			cQuery += "   AND SZ2.Z2_DATA BETWEEN '" + dtos((cAliasCNF)->CNF_DTAINI) + "' AND '" + dtos((cAliasCNF)->CNF_DTAFIM) + "' " + CRLF
			If (cAliasCNF)->CN1_MEDTP $ aCenario[1] + "|" + aCenario[3] + "|" + aCenario[4] + "|"
				if (lTemCrg:= U_eCtCNF((cAliasCNF)->CNF_CONTRA, (cAliasCNF)->CNF_REVISA))

					cQueryCNS := " SELECT CNS_DTINIT, CNS_DTFIMT "
					cQueryCNS += " FROM " + RetSqlName("CNS") + " CNS "
					cQueryCNS += " WHERE CNS_FILIAL = '" + xFilial("CNS") + "'"
					cQueryCNS += "   AND CNS_CONTRA = '" + (cAliasCNF)->CNF_CONTRA + "'"
					cQueryCNS += "   AND CNS_REVISA = '" + (cAliasCNF)->CNF_REVISA + "'"
					cQueryCNS += "   AND CNS_CRONOG = '" + (cAliasCNF)->CNF_NUMERO + "'"
					cQueryCNS += "   AND CNS_PARCEL = '" + (cAliasCNF)->CNF_PARCEL + "'"
					cQueryCNS += "   AND CNS.CNS_DTFIMT <> ' ' "
					cQueryCNS += "   AND CNS.D_E_L_E_T_='' "
					dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQueryCNS),cAliasCNS,.F.,.T. )
					TcSetField(cAliasCNS,"CNS_DTINIT","D",8,0)
					TcSetField(cAliasCNS,"CNS_DTFIMT","D",8,0)
					If !Eof()
					EndIf
					dbCloseArea()
				endif
			EndIf
			cQuery += "   AND SZ2.Z2_HRSMED > 0 " //Leef - Douglas
			cQuery += "   AND SZ2.Z2_MEDICAO = ' ' " + CRLF	// SOMENTE WORKLOG QUE NAO GEROU MEDICAO
			cQuery += "   AND SZ2.Z2_PEDIDO  = ' ' " + CRLF	// SOMENTE WORKLOG QUE NAO GEROU PEDIDO DE VENDA
			cQuery += "   AND SZ2.Z2_GERAME ='1' " + CRLF	// SOMENTE WORKLOG QUE FORAM LIBERADOS PARA MEDICAO
			cQuery += "   AND SZ2.Z2_PROMED <> ' ' " + CRLF	// SOMENTE CAMPO DO PRODUTO DE MEDICAO PREENCHIDO
			cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' " + CRLF
			dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasSZ2,.F.,.T. )
			While !Eof()
				aAdd ( aReturn, { (cAliasSZ2)->Z2_WORKLOG } )
				If (nScan := aScan(_a_WorkLog, { |x| x[1] == (cAliasSZ2)->Z2_WORKLOG } )) == 0
					aAdd( _a_WorkLog, { (cAliasSZ2)->Z2_WORKLOG,;
						dDataIni,;
						dDataFim,;
						(cAliasCNF)->CNF_PARCEL,;
						(cAliasCNF)->CNF_NUMPLA,;
						(cAliasSZ2)->Z2_PRODUTO,;
						cDescrCena,;
						cCenario;
						} )
				EndIf
				dbSelectArea(cAliasSZ2)
				dbSkip()
			EndDo
			dbSelectArea(cAliasSZ2)
			dbCloseArea()
		EndIf
		dbSelectArea(cAliasCNF)
		dbSkip()
	EndDo
	dbSelectArea(cAliasCNF)
	dbCloseArea()
	// COMENTADO POR ASSIS EM 05/12/24 18:07 - DESNECESSÁRIO, RESOLVI COM O CODIGO ACIMA
	//dStartWork := STOD(dStartWork)
	//dEndWork := STOD(dEndWork)
	//	aParc := U_PARCSCNF(cContrato,cRevisao,dStartWork,dEndWork,cValor)	//Leef - Douglas
	//	cQuery := " SELECT Z2_WORKLOG, Z2_PRODUTO "
	//	cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 "
	//	cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "' "
	//	cQuery += "   AND SZ2.Z2_CLIENTE = '" + _cClient + "' "
	//	cQuery += "   AND SZ2.Z2_LOJA    = '" +  _cLoja + "' "
	//	cQuery += "   AND SZ2.Z2_EC10    = '" + _cAccoutID + "' "
	//	cQuery += "   AND SZ2.Z2_CONTRAT = '" + cContrato + "' "
	//	cQuery += "   AND SZ2.Z2_DATA   >= '" + DTOS(dStartWork) + "' "
	//	cQuery += "   AND SZ2.Z2_DATA   <= '" +  DTOS(dEndWork) + "' "
	//	cQuery += "   AND SZ2.Z2_HRSMED > 0 "
	//	cQuery += "   AND SZ2.Z2_MEDICAO = ' ' " + CRLF	// SOMENTE WORKLOG QUE NAO GEROU MEDICAO
	//	cQuery += "   AND SZ2.Z2_PEDIDO  = ' ' " + CRLF	// SOMENTE WORKLOG QUE NAO GEROU PEDIDO DE VENDA
	//	cQuery += "   AND SZ2.Z2_GERAME ='1' " + CRLF	// SOMENTE WORKLOG QUE FORAM LIBERADOS PARA MEDICAO
	//	cQuery += "   AND SZ2.Z2_PROMED <> ' ' " + CRLF	// SOMENTE CAMPO DO PRODUTO DE MEDICAO PREENCHIDO
	//	cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' " + CRLF
	//	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasSZ2,.F.,.T. )
	//	While !Eof()
	//		aAdd ( aReturn, { (cAliasSZ2)->Z2_WORKLOG } )
	//		If (nScan := aScan(_a_WorkLog, { |x| x[1] == (cAliasSZ2)->Z2_WORKLOG } )) == 0
	//
	//			aAdd( _a_WorkLog, { (cAliasSZ2)->Z2_WORKLOG,;
		//				dStartWork,;
		//				dEndWork,;
		//				aParc[1][4],;
		//				'',;
		//				(cAliasSZ2)->Z2_PRODUTO;
		//				} )
	//		EndIf
	//		dbSelectArea(cAliasSZ2)
	//		dbSkip()
	//	EndDo
	RestArea( aAreaSX5 )
	RestArea( aArea )

Return ( aReturn )

#Include 'Totvs.ch'
#Include 'rwmake.ch'
// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ³ ECOA021  ³ Autor ³ Joao Mattos           ³ Data ³24/06/2016³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³ Preparacao das Medicoes                                    ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³ ECOA021()                                                  ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ExpC01 = Codigo do Cliente                                  ³±±
// ±±³          ³ExpC02 = Loja do Cliente                                    ³±±
// ±±³          ³ExpC03 = Account ID                                         ³±±
// ±±³          ³ExpD04 = Data de Previsao da Medicao                        ³±±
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
User Function ECOA021( _cClient, _cLoja, _cAccoutID, _dPrUMed,_cTxtApr,dDtaIni,dDtaFim)

	Local aArea      := GetArea()
	Local aAreaSX3   := SX3->(GetArea())
	Local lOk        := .f.
	Local aColunas   := {}
	Local nScan      := 0
	Local nJ         := 0
	Local cTitulo    := ""
	Local nTamanho   := 0
	Local cFunBkp := FunName()   // adicionado por Assis en  20/04/23 - 21:10,  para ter um totalizador no segundo browse, após a escolha do AccountID.

	Private oFWMark    := Nil
	Private _cAliasSZ2 := GetNextAlias()
	Private _cArqTrab  := Nil
	Private _aCampos   := {}
	Private aRotina    := MenuDef()
	Private _aNoFields := {}
	Private _cMarca    := GetMark(.f.)
	Private aCmpCNF := {_dPrUMed,dDtaIni,dDtaFim}


	If !u_fTxtApr(_cTxtApr)
		return
	End
	//JP incluindo worklog aqui
	aWorkLog := U_ECOA20WL ( _cClient, _cLoja, _cAccoutID, _dPrUMed )

	If Len(aWorkLog) > 0

		Posicione("SA1",1,xFilial("SA1")+_cClient+ _cLoja,'A1_EST')

		MsgRun( OemToAnsi("Aguarde. Preparando Medições..."),"Processando",{ || lOk := A021MEDIC( _cClient, _cLoja, _cAccoutID, _dPrUMed,dDtaIni,dDtaFim ) })

	ENDIF

	If lOk

		//instancia a classe
		oFWMark := FWMarkBrowse():New()

		//tabela temporaria
		oFWMark:SetAlias(_cAliasSZ2)


		// oFWMark:oBrowse:SetDBFFilter(.T.)
		// oFWMark:oBrowse:SetUseFilter(.F.) //Habilita a utilização do filtro no Browse
		// oFWMark:oBrowse:SetFixedBrowse(.T.)
		// oFWMark:SetTemporary() //Indica que o Browse utiliza tabela temporária
		// oFWMark:oBrowse:SetFilterDefault("") //Indica o filtro padrão do Browse


		oFWMark:DisableReport()

		//descrição do browse
		oFWMark:SetDescription('Medições não realizadas')

		oFWMark:SetFieldMark( '_OK' )	//Setando campo de marcação
		//define as colunas para o browse
		For nJ := 1 to Len(_aCampos)

			If ( nScan := AsCan( _aNoFields, { |x| x[1] == _aCampos[nJ][1] } )) == 0

				DbSelectArea("SX3")
				DbSetOrder(2)
				If MsSeek( _aCampos[nJ][1] )

					If AllTrim(_aCampos[nJ][1]) == "B1_MODELO"

						cTitulo := "Cenário"
						nTamanho := 30
					Else

						cTitulo  := SX3->X3_TITULO
						nTamanho := _aCampos[nJ][3]
					EndIf

					aAdd( aColunas, { cTitulo, _aCampos[nJ][1], _aCampos[nJ][2], _aCampos[nJ][3], _aCampos[nJ][4], SX3->X3_PICTURE } )

				EndIf
			EndIf
		Next nJ

		//seta as colunas para o browse
		oFWMark:SetFields(aColunas) //Setando campos da estrutura temporária

		//define as legendas
		oFWMark:AddLegend('Z2_WORKLOG <> " " ',"BR_VERDE" ,"Legenda Verde")

		oFWMark:cMark := _cMarca



		oFWMark:Refresh()

		//abre o browse
		oFWMark:Activate()

		// Assis em 29/04/22 11:18
		// CloseBrowse()

		DbSelectArea(_cAliasSZ2)
		DbCloseArea()
		FErase(_cArqTrab + GetDbExtension())  // Deletando o arquivo
		FErase(_cArqTrab + OrdBagExt())       // Deletando índice
		SETFUNNAME(cFunBkp)
	Else

		Aviso(	"Atenção", "Não foi localizado Worklog.", {"Ok"}, 3 )
	EndIf

	RestArea( aAreaSX3 )
	RestArea( aArea )

Return ( Nil )


// ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Funcao    ³A021MEDIC ³ Autor ³ Joao Mattos           ³ Data ³24/06/2016³±± 
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descricao ³Localiza Medicoes                                           ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³A020MEDIC( data de referencia )                             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ExpC01 = Codigo do Cliente                                  ³±±
// ±±³          ³ExpC02 = Loja do Cliente                                    ³±±
// ±±³          ³ExpC03 = Account ID                                         ³±±
// ±±³          ³ExpD04 = Data de Previsao da Medicao                        ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³ExpL01 = Verdadeiro ou Falso                                ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function A021MEDIC( _cClient, _cLoja, _cAccoutID, _dPrUMed,dDtaIni,dDtaFim )

	Local aArea      := GetArea()
	Local lReturn    := .f.
	Local cQuery     := ""
	Local aTamSX3    := {}
	Local aStruct    := {}
	Local aInd       := {}
	Local nX         := 0
	Local cAliasTMP  := GetNextAlias()
	//Local cAliasCNF  := GetNextAlias()
	Local cMesCompet := Substr(DToS(_dPrUMed),5,2)
	Local cAnoCompet := Substr(DToS(_dPrUMed),1,4)
	Local cDescPro1  := ""
	Local cDescPro2  := ""

	SB1->( DbSetOrder(1) )

	aAdd ( _aNoFields, { "R_E_C_N_O_" } )	// RECNO
	aAdd ( _aNoFields, { "-CLIENTE" } )	// CLIENTE
	aAdd ( _aNoFields, { "Z2_LOJA" } )		// LOJA DO CLIENTE
	aAdd ( _aNoFields, { "_OK" } )			// MARCACAO DO BROWSE
	aAdd ( _aNoFields, { "COMPETENC" } )	// COMPETENCIA
	aAdd ( _aNoFields, { "Z2_PROMED" } )	// PRODUTO MEDICAO
	aAdd ( _aNoFields, { "CENARIO" } )		// CENARIO

	// -- NEWS
	aAdd ( _aNoFields, { "Z2_CLORCD" } )	// Class Orc DB
	aAdd ( _aNoFields, { "Z2_CLORCC" } )	// Class Orc CR
	aAdd ( _aNoFields, { "Z2_OPERD" } )		// Operac Orc D
	aAdd ( _aNoFields, { "Z2_OPERC" } )		// Operac Orc C
	aAdd ( _aNoFields, { "Z2_UNIDORC" } )	// Unidade Orc.
	aAdd ( _aNoFields, { "Z2_HRSOVER" } )	// Horas de Overtime ja calculadas
	// -- NEWS

	aAdd ( aStruct, "Z2_WORKLOG" )	// WORKLOG
	aAdd ( aStruct, "Z2_PRODUTO" )	// PRODUTO
	aAdd ( aStruct, "B1_DESC" )	// DESCRICAO DO PRODUTO
	aAdd ( aStruct, "Z2_DATA" )		// DATA
	aAdd ( aStruct, "Z2_HORAS" )	// HORAS
	aAdd ( aStruct, "Z2_HRSMED" )	// HORAS A MEDIR
	aAdd ( aStruct, "Z2_DTINI" )	// DATA INICIAL
	aAdd ( aStruct, "Z2_DTFIM" )	// DATA FINAL
	aAdd ( aStruct, "Z2_CONTRAT" )	// CONTRATO
	aAdd ( aStruct, "Z2_REVISA" )	// REVISAO
	aAdd ( aStruct, "B1_MODELO" )	// USAR O CAMPO MODELO DO PRODUTO PARA EXIBIR O CENARIO
	aAdd ( aStruct, "Z2_ROLE" )		// ROLE
	aAdd ( aStruct, "O7_DESCRI" )	// DESCRICAO DO PRODUTO
	aAdd ( aStruct, "Z2_CC" )		// CENTRO DE CUSTO
	aAdd ( aStruct, "Z2_CLASSE" )	// CLASSE
	aAdd ( aStruct, "Z2_ITEM" )		// ITEM
	aAdd ( aStruct, "Z2_EC05" )		// BASE PROTHEUS
	aAdd ( aStruct, "Z2_EC06" )		// REGION
	aAdd ( aStruct, "Z2_EC07" )		// ROLE DB
	aAdd ( aStruct, "Z2_EC08" )		// EMPLOYEE
	aAdd ( aStruct, "Z2_EC09" )		// ACCOUNT ID
	aAdd ( aStruct, "Z2_EC10" )		// CATEGORY
	aAdd ( aStruct, "Z2_CLIENTE" )	// CLIENTE
	aAdd ( aStruct, "Z2_LOJA" )		// LOJA DO CLIENTE
	aAdd ( aStruct, "CNF_NUMERO" )	// NUMERO DA PLANILHA
	aAdd ( aStruct, "CNF_PARCEL" )	// PARCELA
	aAdd ( aStruct, "Z2_PROMED" )	// PRODUTO MEDICAO

	// -- NEWS
	aAdd ( aStruct, "Z2_CLORCD" )	// Class Orc DB
	aAdd ( aStruct, "Z2_CLORCC" )	// Class Orc CR
	aAdd ( aStruct, "Z2_OPERD" )	// Operac Orc D
	aAdd ( aStruct, "Z2_OPERC" )	// Operac Orc C
	aAdd ( aStruct, "Z2_UNIDORC" )	// Unidade Orc.
	aAdd ( aStruct, "Z2_HRSOVER" )	// Horas de Overtime ja calculadas
	// -- NEWS

	aAdd(_aCampos,{"_OK","C",2,0}) // OK
	aAdd(_aCampos,{"R_E_C_N_O_","N",14,0}) // RECNO
	aAdd(_aCampos,{"COMPETENC","C",7,0}) // Competencia - Mes + Ano

	For nX := 1 to Len(aStruct)

		aTamSX3 := TamSX3(aStruct[nX])
		aAdd(_aCampos,{aStruct[nX],aTamSX3[3],aTamSX3[1],aTamSX3[2]})
	Next nX
	aAdd(_aCampos,{"Z2_ONCALL","C",3,0}) // ONCALL
	aAdd(_aCampos,{"Z2_CATCODE","C",3,0}) // CATECODE = VACATION
	aAdd(_aCampos,{"CENARIO","C",1,0}) // CENARIO

	_cArqTrab := CriaTrab(_aCampos,.T.)
	cArqIDX:=CriaTrab(Nil,.F.)

	aAdd( aInd, { cArqIDX,"Z2_WORKLOG","WorkLog"})
	aAdd( aInd, { cArqIDX,"DTOS(Z2_DATA)","Data"})

	//Seleciona o arquivo temporário como uma área de trabalho válida e atribui o Alias "ARQTMP"
	dbUseArea(.T.,"DBFCDX",_cArqTrab,_cAliasSZ2,.T.,.F.)

	For nX	:= 1 to Len(aInd)

		//Cria os índices utiliando o comando IndRegua
		IndRegua(_cAliasSZ2,aInd[nX,1],aInd[nX,2],,,OemToAnsi("Criando Índice Temporário..."))

	Next nX

//	cQuery := " SELECT Z2_WORKLOG, Z2_PRODUTO, Z2_ROLE, ROUND(Z2_HORAS,2) Z2_HORAS, Z2_CC, Z2_CLASSE, Z2_ITEM, Z2_CATCODE, Z2_REVISA, " + CRLF
	cQuery := " SELECT Z2_WORKLOG, Z2_PRODUTO, Z2_ROLE, Z2_HORAS, Z2_CC, Z2_CLASSE, Z2_ITEM, Z2_CATCODE, Z2_REVISA, " + CRLF
	cQuery += "        Z2_EC05, Z2_EC06, Z2_EC07, Z2_EC08, Z2_EC09, Z2_EC10, Z2_DATA, Z2_DTINI, Z2_DTFIM, Z2_CONTRAT, Z2_ONCALL, R_E_C_N_O_, " + CRLF
	cQuery += "        Z2_CLIENTE, Z2_LOJA, Z2_PROMED, Z2_HRSMED, " + CRLF
	cQuery += "        Z2_CLORCD, Z2_CLORCC, Z2_OPERD, Z2_OPERC, Z2_UNIDORC, Z2_HRSOVER " + CRLF // NEWS
	cQuery += " FROM " + RetSqlName("SZ2") + " SZ2 " + CRLF
	cQuery += " WHERE SZ2.Z2_FILIAL  = '" + xFilial("SZ2") + "' " + CRLF
	cQuery += "   AND SZ2.Z2_CLIENTE = '" + _cClient + "' " + CRLF
	cQuery += "   AND SZ2.Z2_LOJA    = '" + _cLoja + "' " + CRLF
	cQuery += "   AND SZ2.Z2_EC10    = '" + _cAccoutID + "' " + CRLF
	cQuery += "   AND SZ2.Z2_MEDICAO = '' " + CRLF	// SOMENTE WORKLOG QUE NAO GEROU MEDICAO
	cQuery += "   AND SZ2.Z2_PEDIDO  = '' " + CRLF	// SOMENTE WORKLOG QUE NAO GEROU PEDIDO DE VENDA
	cQuery += "   AND SZ2.Z2_GERAME ='1' " + CRLF	// SOMENTE WORKLOG QUE FORAM LIBERADOS PARA MEDICAO
	cQuery += "   AND SZ2.Z2_PROMED <> '' " + CRLF	// SOMENTE CAMPO DO PRODUTO DE MEDICAO PREENCHIDO
	cQuery += "   AND Z2_CONTRAT<>''" + CRLF	// MANOEL 10/10
	cQuery += "   AND Z2_DATA BETWEEN '"+dTos(dDtaIni)+"' AND '"+Dtos(dDtaFim)+"'" + CRLF

	cQuery += "   AND SZ2.D_E_L_E_T_ = ' ' " + CRLF
	MemoWrite("\ECOA021.SQL", cQuery)
	//MemoWrite("\ECOA021.SQL", cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasTMP,.F.,.T. )
	TcSetField(cAliasTMP,"Z2_DATA","D",8,0)
	TcSetField(cAliasTMP,"Z2_DTINI","D",8,0)
	TcSetField(cAliasTMP,"Z2_DTFIM","D",8,0)
	dbGoTop()
	While !Eof()

		SB1->( MsSeek( xFilial("SB1") + (cAliasTMP)->Z2_PRODUTO ) )
		cDescPro1 := SB1->B1_DESC

		SB1->( MsSeek( xFilial("SB1") + (cAliasTMP)->Z2_ROLE ) )
		cDescPro2 := SB1->B1_DESC

		If (nScan := aScan(_a_WorkLog, { |x| x[1] == (cAliasTMP)->Z2_WORKLOG } )) > 0

			//grava arq temp
			dbSelectArea(_cAliasSZ2)
			RecLock(_cAliasSZ2,.T.)

			(_cAliasSZ2)->_OK        := _cMarca
			(_cAliasSZ2)->Z2_WORKLOG := (cAliasTMP)->Z2_WORKLOG
			(_cAliasSZ2)->Z2_PRODUTO := (cAliasTMP)->Z2_PRODUTO
			(_cAliasSZ2)->B1_DESC    := cDescPro1
			(_cAliasSZ2)->Z2_CONTRAT := (cAliasTMP)->Z2_CONTRAT
			(_cAliasSZ2)->Z2_REVISA  := (cAliasTMP)->Z2_REVISA
			(_cAliasSZ2)->Z2_ROLE    := (cAliasTMP)->Z2_ROLE
			(_cAliasSZ2)->O7_DESCRI  := cDescPro2
			(_cAliasSZ2)->Z2_HORAS   := (cAliasTMP)->Z2_HORAS
//				(_cAliasSZ2)->Z2_HORAS   := Round((cAliasTMP)->Z2_HORAS,2)
			(_cAliasSZ2)->Z2_CC      := (cAliasTMP)->Z2_CC
			(_cAliasSZ2)->Z2_CLASSE  := (cAliasTMP)->Z2_CLASSE
			(_cAliasSZ2)->Z2_ITEM    := (cAliasTMP)->Z2_ITEM
			(_cAliasSZ2)->Z2_EC05    := (cAliasTMP)->Z2_EC05
			(_cAliasSZ2)->Z2_EC06    := (cAliasTMP)->Z2_EC06
			(_cAliasSZ2)->Z2_EC07    := (cAliasTMP)->Z2_EC07
			(_cAliasSZ2)->Z2_EC08    := (cAliasTMP)->Z2_EC08
			(_cAliasSZ2)->Z2_EC09    := (cAliasTMP)->Z2_EC09
			(_cAliasSZ2)->Z2_EC10    := (cAliasTMP)->Z2_EC10
			(_cAliasSZ2)->Z2_DATA    := (cAliasTMP)->Z2_DATA
			(_cAliasSZ2)->Z2_DTINI   := _a_WorkLog[nScan][2]
			(_cAliasSZ2)->Z2_DTFIM   := _a_WorkLog[nScan][3]
			(_cAliasSZ2)->Z2_CATCODE := Iif(AllTrim((cAliasTMP)->Z2_CATCODE)=="1","Sim","Não")
			(_cAliasSZ2)->Z2_ONCALL  := Iif(AllTrim((cAliasTMP)->Z2_ONCALL)=="1","Sim","Não")
			(_cAliasSZ2)->R_E_C_N_O_ := (cAliasTMP)->R_E_C_N_O_
			(_cAliasSZ2)->Z2_CLIENTE := (cAliasTMP)->Z2_CLIENTE
			(_cAliasSZ2)->Z2_LOJA    := (cAliasTMP)->Z2_LOJA
			(_cAliasSZ2)->CNF_NUMERO := _a_WorkLog[nScan][5]
			(_cAliasSZ2)->CNF_PARCEL := _a_WorkLog[nScan][4]
			(_cAliasSZ2)->COMPETENC  := cMesCompet + "/" + cAnoCompet
			(_cAliasSZ2)->Z2_PROMED  := (cAliasTMP)->Z2_PROMED
			If len(_a_WorkLog[nScan]) > 6
				(_cAliasSZ2)->B1_MODELO  := AllTrim(_a_WorkLog[nScan][8]) + "-" + _a_WorkLog[nScan][7] // Descricao - Cenario
				(_cAliasSZ2)->CENARIO    := _a_WorkLog[nScan][8] // Numero do Cenario
			Endif
			(_cAliasSZ2)->Z2_HRSMED  := (cAliasTMP)->Z2_HRSMED
			(_cAliasSZ2)->Z2_CLORCD  := (cAliasTMP)->Z2_CLORCD
			(_cAliasSZ2)->Z2_CLORCC  := (cAliasTMP)->Z2_CLORCC
			(_cAliasSZ2)->Z2_OPERD   := (cAliasTMP)->Z2_OPERD
			(_cAliasSZ2)->Z2_OPERC   := (cAliasTMP)->Z2_OPERC
			(_cAliasSZ2)->Z2_UNIDORC := (cAliasTMP)->Z2_UNIDORC
			(_cAliasSZ2)->Z2_HRSOVER := (cAliasTMP)->Z2_HRSOVER
			MsUnlock()
		End

		lReturn   := .t.

		dbSelectArea(cAliasTMP)
		dbSkip()
	EndDo
	dbSelectArea(cAliasTMP)
	dbCloseArea()

	RestArea( aArea )

Return ( lReturn )

Static Function MenuDef()
	Local aRotina := {}
	aAdd( aRotina, { 		OemToAnsi("Gerar Medição")	, "U_ECSumHr(1)"	, 0 , 2	} )
	aAdd( aRotina, { 		OemToAnsi("Soma das Horas")	, "U_ECSumHr(0)"	, 0 , 2	} )
Return( aRotina )

User Function fTxtApr(_cTxtApr)
	Local lRet:=.T.
	If __LANGUAGE=='PORTUGUESE'.and.!empty(_cTxtApr)
		IF ! MSGBOX(_cTxtApr,"Prosseguir ?","YESNO")
			lRet:=.F.
		end
	elseif __LANGUAGE=='ENGLISH'.and.!empty(_cTxtApr)
		IF ! MSGBOX(_cTxtApr,"Proceed ?","YESNO")
			lRet:=.F.
		end
	end
Return lRet

User Function lfGtPrvM(cCntr,cRev,cParc)
	Local aProd := {}
	Local cContrCN9	:=(_cAliasSZ2)->Z2_CONTRAT
	Local cRevisCN9	:=(_cAliasSZ2)->Z2_REVISA
	Local cParcel	:=(_cAliasSZ2)->CNF_PARCEL
	CN9->(DbsetOrder(1))
	CN9->(DbSeek(xFilial("CN9")+cContrCN9+cRevisCN9))
	CNA->(dbsetORder(1))
	CNA->(dbSeek(xFilial("CNA")+CN9->CN9_NUMERO+CN9->CN9_REVISA))
	Do While (CNA->(CNA_FILIAL+CNA_CONTRA+CNA_REVISA) == (xFilial("CNA")+CN9->CN9_NUMERO+CN9->CN9_REVISA)) .AND. !(CNA->(EOF()))
		CNF->(dbSetOrder(3))
		CNF->(dbSeek(xFilial("CNF")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+cParcel))
		DO WHILE !(CNF->(EOF())) .AND. CNF->(CNF_FILIAL+CNF_CONTRA+CNF_REVISA+CNF_NUMERO+CNF_PARCEL) == (xFilial("CNF")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+cParcel)
			CNB->(dbSetOrder(1))
			CNB->(dbSeek(xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO)) //CONTRATO+REVISA+NUMERO PLANILHA
			DO While !(CNB->(eof())) .and. ((xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO) == (CNB->(CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO)))
				cProd:=CNB->CNB_PRODUT
				cDesc:=alltrim(CNB->CNB_DESCRI)
				CNS->(dbSetOrder(1))
				CNS->(dbSeek(xFilial("CNS")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+CNF->CNF_PARCEL+CNB->CNB_ITEM))
				Do While !(CNS->(EOF())) .AND. CNS->(CNS_FILIAL+CNS_CONTRA+CNS_REVISA+CNS_CRONOG+CNS_PARCEL+CNS_ITEM) == (xFilial("CNS")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+CNF->CNF_PARCEL+CNB->CNB_ITEM)
					aadd(aProd,{cProd,cDesc,0,CNS->CNS_PRVQTD})
					CNS->(dbSkip())
				ENDDO
				CNB->(dbskip())
			Enddo
			CNF->(DbSkip())
		Enddo
		CNA->(DbSkip())
	enddo
return(aProd)

User Function ECSumHr(nOpM)
	local aSHArea	:=GetArea()
	Local nVarHrM 	:= 0
	Local nVarHrA 	:= 0
	Local nDif		:= 0
	Local nQtdWrl	:= 0
	local cDifWL	:= ''
	local cMarca 	:= oFWMark:Mark()
	Local aProd		:={}
	Local nKK
	default nOpM :=0
	aProd:=u_lfGtPrvM((_cAliasSZ2)->Z2_CONTRAT,(_cAliasSZ2)->Z2_REVISA,(_cAliasSZ2)->CNF_PARCEL)

	DbSelectArea(_cAliasSZ2)
	DbGoTop()
	cAccID := (_cAliasSZ2)->Z2_EC10
	cCopet := (_cAliasSZ2)->COMPETENC
	While !Eof()
		If oFWMark:IsMark(cMarca) //para cada marcado
			cProd:= (_cAliasSZ2)->Z2_ROLE
			nTemPrd:=  AsCan( aProd, { |x| x[1] == cProd } )
			if nTemPrd == 0
				aAdd(aProd,{cProd,'',(_cAliasSZ2)->Z2_HORAS,0})
			else
				aProd[nTemPrd,3]+=(_cAliasSZ2)->Z2_HORAS
			endif
			nVarHrM += (_cAliasSZ2)->Z2_HORAS
			nVarHrA += (_cAliasSZ2)->Z2_HRSMED
			nDif    := (nVarHrM - nVarHrA)
			nQtdWrl++
			if nDif <> 0
				IF Empty(cDifWL)
					cDifWL+= CRLF + "Diferença : "
				endif
				cDifWL+= CRLF + 'WorkLog -> ' + (_cAliasSZ2)->Z2_WORKLOG + ' ' + iif (nDif < 0 , '<','>')
			endif

		endif
		DbSelectArea(_cAliasSZ2)
		DbSkip()
	EndDo
	cTxMsg:= CRLF + "AccountID          : "  + cAccId+CRLF+;
		"Competência        : "  + cCopet +CRLF +;
		"Qtd. Worklogs      : "  + transform(nQtdWrl, "@ 999,999")+CRLF +;
		"Prev. Medição      : "  + transform(nVarHrA, "@ 999,999.999999")+CRLF +;
		"Em Worklogs        : "  + transform(nVarHrM, "@ 999,999.999999")+cDifWL
	if len(aProd) > 0
		cTxMsg += CRLF
		cTxMsg += "Real  Prev (Hrs) Produto"+CRLF
		For nKK := 1 to len(aProd)
			if Empty(aPRod[nKK,2])
				aPRod[nKK,2] := alltrim(Posicione("SB1",1,xFilial("SB1")+alltrim(aProd[nKK,1]),"B1_DESC"))
			endif	
			cTxMsg += transform(aProd[nKK,3], "@E 9,999") + ' ' + transform(aProd[nKK,4], "@E 9,999")+'      ' + alltrim(aProd[nKK,1])+' '+ aProd[nKK,2]  + CRLF
		Next
	endif
	aBtAvs:=	 {"Ok"}
	if nOpM == 1 .and. (Empty(cDifWL))
		cTxMsg += CRLF + "Medições OK ! Pronto para Executar."
		aBtAvs:= {"Executar Medição"}
	elseif nOpM == 1 .and. !(Empty(cDifWL))
		cTxMsg += CRLF + "Medições com Divergências!"
	endif
	Aviso("Soma de Horas WorkLogs [Marcados]",cTxMsg, aBtAvs, 3 )
	restarea(aSHArea)
	if nOpM == 1
		lRExec:= .T.
		if !(Empty(cDifWL))
			If !(FwAlertNoYes(alltrim(UsrRetName( RetCodUsr() )) +","+ CRLF+"Confirma a medição mesmo com diferenças?","Medição de Contratos"))
				lRExec := .F.
			EndIf
		endif
		if lRExec
			(_cAliasSZ2)->(DbGoTop())
			U_ECOA022()
		endif
	endif
return



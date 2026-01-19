#INCLUDE "protheus.ch"

// ##################################################################################
// SOLUTIO IT SOLUÇÕES CORPORATIVAS                                                ##
// ------------------------------------------------------------------------------- ##
// Referencia: SOLTAPON.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                             ##
// Data......: 29/11/2018                                                          ##
// Objetivo..: Programa que gera automaticamente o apontamento de ordem de produ-  ##
//             ção caso o campo D1_OP tenha sido informando na linha do  produto   ##
//             do documento de entrada.                                            ##
//             Este programa é chamado pelo ponto de entrada PE_MT103FIM.          ##
// ##################################################################################

User Function SOLTAPON()

	Local aVetor      := {}
	Local nContar     := 0
	Local nQuantidade := 0
	Local cAliasPRD   := ""
	Local cCodProd    := ""
	Local cLocal      := ""
	Local xCodigoTM   := Space(03)
	Local nPosNOP     := aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_OP"     } )
	Local nPosQTD     := aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_QUANT"  } )
	Local nPosCFT     := aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_CF"     } )
	Local nPosPRD     := aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_COD"    } )
    Local aLerrot     := {}
	Local n           := 0     
	Private aArea := GetArea()
	Private lMsErroAuto  := .F.

	// ################################################################
	// Somente executará em caso de Inclusão de documento de entrada ##
	// ################################################################
	If ( ( INCLUI .OR. ALTERA ) .AND. SF1->F1_STATUS == "A" )

		// #############################################################################################
		// Verifica o conteúdo do parâmetro SOL_CDTM que contém o tipo de movimentação do apontamento ##
		// #############################################################################################
		xCodigoTM := SubStr( SuperGetMv("SOL_CDTM", .F., Space(03) ), 01, 03 )

		// ############################################################################################################################
		// Se código do tipo de movimentação = a vazio ou não existe, envia para a função que abre janela para solicitar o código TM ##
		// ############################################################################################################################
		If Empty( Alltrim( xCodigoTM ) )
			xCodigoTM := CadastroTM()
		Endif

		If Empty( Alltrim( xCodigoTM ) )
			MsgAlert("Tipo de movimentação não definido no parâmetro SOL_CDTM")
			Return
		Endif

		// #########################################################################################
		// Percorre a aCols para realizar Apontamento automático das OP's do documento de Entrada ##
		// #########################################################################################
		For nContar := 1 to Len(aCols)

			// #######################################################
			// Verificando de a linha do produto lido está deletada ##
			// #######################################################
			If aCols[ nContar, Len( aHeader ) + 1 ]
				Loop
			Endif

			// ######################################
			// Se CFOP diferente de 1124 ou 2124   ##
			// ######################################
			If !SubStr( Alltrim( aCols[ nContar, nPosCFT ] ), 2, 3 ) $ "124"
				// Jean Rehermann - Solutio IT - 23/04/2020 - Referente tarefa #26963
				// Loop
			Endif

			// ###########################################
			// Apenas para produtos que começam com 9   ##
			// ###########################################
			If !( Left( Alltrim( aCols[ nContar, nPosPRD ] ), 1 ) == "9" )
				Loop
			Endif

			// #########################################################
			// Se Ordem de Produção estiver vazio, lê proximo produto ##
			// #########################################################
			If Empty( Alltrim( aCols[ nContar, nPosNOP ] ) )
				Loop
			Endif

			// ##############################################
			// Captura os dados para utilizar nas pesquisas ##
			// ##############################################
			kOrdemProd := aCols[ nContar, nPosNOP ]
			kOproducao := Substr( kOrdemProd, 01, 06 )
			kItem      := Substr( kOrdemProd, 07, 02 )
			kSequencia := Substr( kOrdemProd, 09, 03 )

			cSql := ""
			cSql := "SELECT C2_FILIAL, C2_NUM, C2_ITEM, C2_SEQUEN, C2_PRODUTO, C2_UM, C2_CC, C2_QUANT, C2_QUJE, (C2_QUANT - C2_QUJE) AS SALDO "
			cSql += " FROM " + RetSqlName("SC2")
			cSql += " WHERE C2_FILIAL  = '" + xFilial("SC2")        + "'"
			cSql += "   AND C2_NUM     = '" + Alltrim( kOproducao ) + "'"
			cSql += "   AND C2_ITEM    = '" + Alltrim( kItem )      + "'"
			cSql += "   AND C2_SEQUEN  = '" + Alltrim( kSequencia ) + "'"
			cSql += " AND D_E_L_E_T_ <> '*' "

			cSql := ChangeQuery( cSql )
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), cAliasPRD := GetNextAlias(), .T., .T. )

			If !(cAliasPRD)->( EOF() )

				cCodProd := (cAliasPRD)->C2_PRODUTO
				cLocal   := "10" // Deve produzir no 10 pois deverá cair para conferência

				// ##############################################################
				// Prepara a quantidade a ser utilizada para apontamento da OP ##
				// ##############################################################
				Do Case
				Case aCols[nContar,nPosQTD] == (cAliasPRD)->SALDO
					nQuantidade := aCols[nContar,nPosQTD]
					_cPrdTot := "T"
				Case aCols[nContar,nPosQTD] < (cAliasPRD)->SALDO
					nQuantidade := aCols[nContar,nPosQTD]
					_cPrdTot := "P"
				Case aCols[nContar,nPosQTD] >  (cAliasPRD)->SALDO
					nQuantidade := (cAliasPRD)->SALDO
					_cPrdTot := "T"
				EndCase

				// ######################################################################################
				// Carrega o array aVetor que será utilizado na rotina automática de apontamento da OP ##
				// ######################################################################################
				aLerrot:=LGgtRet(cCodProd)
				For n:=1 to len(aLerrot)
					cOper:=aLerrot[n,1]
					cRecu:='900.05'//aLerrot[n,2]
					aVetor := { {"H6_FILIAL" , xFilial("SH6"), NIL },;
						{"H6_OP"     , kOrdemProd    , NIL },;
						{"H6_PRODUTO", cCodProd      , NIL },;
						{"H6_OPERAC" , cOper         , NIL },;
						{"H6_RECURSO", cRecu         , NIL },;
						{"H6_DTAPONT", dDataBase     , NIL },;
						{"H6_DATAINI", dDataBase     , NIL },;
						{"H6_HORAINI", Left(Time(),5), NIL },;
						{"H6_DATAFIN", dDataBase     , NIL },;
						{"H6_HORAFIN", Left(Time(),5), NIL },;
						{"H6_PT"     , _cPrdTot      , NIL },;
						{"H6_LOCAL"  , cLocal        , NIL },;
						{"H6_QTDPROD", nQuantidade   , NIL },;
						{"AUTCONSUMO", {}            , NIL },;
						{"AUTASKULT" , .T.           , NIL } }

					MSExecAuto( { |x| MATA681(x) }, aVetor )

					If lMsErroAuto
						MostraErro()
					EndIf
				Next
				(cAliasPRD)->( dbCloseArea() )

			EndIf

		Next nContar

	Endif

	RestArea( aArea )

Return (NIL)

// ###################################################################
// Função que abre janela para informar o código TM a ser utilizado ##
// ###################################################################
Static Function CadastroTM()

	Local cSql     := ""
	Local cRetorno := Space(03)
	Local aTiposMV := {}
	Local cAliasTM := ""
	Local cTiposMV

	Private oDlgTM

	cSql := ""
	cSql := "SELECT F5_CODIGO,"
	cSql += "       F5_TEXTO  "
	cSql += "  FROM " + RetSqlName("SF5")
	cSql += " WHERE F5_FILIAL  = '" + Alltrim(cFilAnt) + "'"
	cSql += "   AND F5_TIPO IN ('P','D')"
	cSql += "   AND D_E_L_E_T_ = ''"

	cSql := ChangeQuery( cSql )
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), cAliasTM := GetNextAlias(), .T., .T. )

	(cAliasTM)->( DbGoTop() )

	aAdd( aTiposMV, "000 - Selecione o Tipo de Movimentação a ser utilizada.")

	WHILE !(cAliasTM)->( EOF() )
		aAdd( aTiposMV, (cAliasTM)->F5_CODIGO + " - " + Alltrim( (cAliasTM)->F5_TEXTO) )
		(cAliasTM)->( DbSkip() )
	ENDDO

	(cAliasTM)->( dbCloseArea() )

	If Len(aTiposMV) == 1
		Return(cRetorno)
	Endif

	DEFINE MSDIALOG oDlgTM TITLE "Cadastro Tipos de Movimentos" FROM C(178),C(181) TO C(274),C(571) PIXEL

	@ C(003),C(005) Say "Selecione o tipo de movimentação a ser utilizada para o apontamento das OPs" Size C(188),C(008) COLOR CLR_BLACK PIXEL OF oDlgTM

	@ C(013),C(005) ComboBox cTiposMV Items aTiposMV Size C(186),C(010) PIXEL OF oDlgTM

	@ C(028),C(079) Button "Continuar" Size C(037),C(012) PIXEL OF oDlgTM ACTION( FechaTipoTm(cTiposMV) )

	ACTIVATE MSDIALOG oDlgTM CENTERED

Return(cRetorno)

// ################################################################
// Função que fecha a tela de selecção do tipos de movimentações ##
// ################################################################
Static Function FechaTipoTm(kTipoTm)

	Local kRetorno := ""

	If Substr(kTipoTm,01,03) == "000"
		MsgAlert("Tipo de movimentação a ser utilizada não selecionada. Verifique!")
		Return(kRetorno)
	Endif

	kRetorno := SubStr(GETMV("SOL_CDTM"),01,03)

	oDlgTM:End()

Return(kRetorno)

// ################################################################
// Função retorna a operação - Leef - CH63167 08/11/22   Douglas ##
// ################################################################
Static Function LGgtRet(cPai)
    Local lRet      :=.T.
    Local aRetuR := {}
    Local aAreFc    := GETAREA()
    Local cRoteiro  := ''
    SB1->(dbSetOrder(1))
    IF SB1->(dbSeek(xFilial('SB1')+cPai))
        cRoteiro := SB1->B1_OPERPAD
    EndIf
    SG2->(dbSetOrder(1))
    IF !SG2->(dbSeek(xFilial('SG2')+cPai+cRoteiro)) .Or. Empty(cRoteiro)
        lRet := .F.
    EndIf
    if lRet
        While SG2->(!Eof()) .And. SG2->(G2_FILIAL) == xFilial("SG2") .And. SG2->G2_PRODUTO == cPai .And. SG2->G2_CODIGO == cRoteiro
            // VERIFICAR o G2_ATIVADO
            aadd(aRetuR,{ alltrim(cvaltochar(SG2->G2_OPERAC)), SG2->G2_RECURSO })
            SG2->(DbSkip())
        EndDo
    Endif
    restarea(aAreFc)
return(aRetuR)

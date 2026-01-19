#Include "Protheus.ch"
#Include 'FWMVCDEF.CH'
#Define  _CDFILENT    "01"
#Define  _CDEMPENT    "01"

/*/{Protheus.doc} User Function F0100601
    Gravação de Títulos a pagar
    @type  Function
    @author Gianluca Moreira
    @since 21/12/2020
    /*/
User Function F0100601(oDados)

    Local aAreaSE2  := {}
    Local aAreas    := {}
    Local aAuto     := {}
    Local cInteg    := ''
    Local cFilInt   := ''
    Local cEmpBkp   := ''
    Local cRet      := ''    
    Local cChave    := ''
    Local cPrefixo := ''
    Local cNum     := ''
    Local cParcela := ''
    Local cTipo    := ''
    Local cFornece := ''
    Local cLoja    := ''
    Local nOpc      := 0
    Local lSucesso  := .F.
	Local bBlock  		
	Local cTabela := "SE2"
	Local cId     
	Local nRecLog 
	Local nfor 		
    Local nOrdKey := 0
	Local cIndKey := "'"

    Private aRotina        := {}
	Private lMsErroAuto	   := .F.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private cErrorL 	:= ""
	
	bBlock  		:= ErrorBlock({|e|ChkErr(e)})
	Begin Sequence		
		cEmpBkp := oDados:Empresa
		If Empty(cEmpBkp)
			cEmpBkp := _CDEMPENT
		EndIf

		cFilInt := oDados:Cpo:E2_FILIAL
		If Empty(cFilInt)
			cFilInt := _CDFILENT
		EndIf


		If !RpcSetEnv(cEmpBkp, cFilInt,,,'FIN', 'FINA050')
			cId     := U_GetIntegID()
			nRecLog := U_F07Log19(cId, {oDados} )
			cRet := 'ERRO|Não foi possível conectar à empresa solicitada para fazer a importação. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			Return cRet        
		EndIf
		cId     := U_GetIntegID()
		nRecLog := U_F07Log19(cId, {oDados} )

		If !FWFilExist(cEmpBkp, cFilInt)
			cRet := 'ERRO|Filial informada não existe. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			Return cRet   
		EndIf
		cEmpAnt := cEmpBkp
		cFilAnt	:= cFilInt
		
		pergunte("FIN050",.F.)
		
		aAreaSE2  := SE2->(GetArea())
		aAreas    := {aAreaSE2, GetArea()}

		If oDados:Opcao == 'I'
			nOpc := MODEL_OPERATION_INSERT
		ElseIf oDados:Opcao == 'A'
			nOpc := MODEL_OPERATION_UPDATE
		ElseIf oDados:Opcao == 'E'
			nOpc := MODEL_OPERATION_DELETE
		Else
			cRet := 'ERRO|Opção inválida. Somente são aceitas opções I, A e E para '
			cRet += 'inclusão, alteração e exclusão, respectivamente'
			AEval(aAreas, {|x| RestArea(x)})
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			Return cRet
		EndIf

		cPrefixo := PADR(oDados:Cpo:E2_PREFIXO	, GetSx3Cache("E2_PREFIXO"	, "X3_TAMANHO"))
		cNum     := PADR(oDados:Cpo:E2_NUM		, GetSx3Cache("E2_NUM"		, "X3_TAMANHO"))
		cParcela := PADR(oDados:Cpo:E2_PARCELA	, GetSx3Cache("E2_PARCELA"	, "X3_TAMANHO"))
		cTipo    := PADR(oDados:Cpo:E2_TIPO		, GetSx3Cache("E2_TIPO"		, "X3_TAMANHO"))
		cFornece := PADR(oDados:Cpo:E2_FORNECE	, GetSx3Cache("E2_FORNECE"	, "X3_TAMANHO"))
		cLoja    := PADR(oDados:Cpo:E2_LOJA		, GetSx3Cache("E2_LOJA"		, "X3_TAMANHO"))

		cChave := FWXFilial('SE2')
		cChave += cPrefixo
		cChave += cNum
		cChave += cParcela
		cChave += cTipo
		cChave += cFornece
		cChave += cLoja
		SE2->(DbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

		If nOpc == MODEL_OPERATION_INSERT
			If SE2->(DbSeek(cChave))
				cRet := 'ERRO|Título '+oDados:Cpo:E2_PREFIXO+' '+oDados:Cpo:E2_NUM+' '
				cRet += oDados:Cpo:E2_PARCELA+' '+oDados:Cpo:E2_TIPO+' já incluso. '
				cRet += 'Não será possível incluir novamente.'
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
			EndIf
		EndIf

		If nOpc == MODEL_OPERATION_UPDATE .Or. nOpc == MODEL_OPERATION_DELETE
			If !SE2->(DbSeek(cChave))
				cRet := 'ERRO|Título '+oDados:Cpo:E2_PREFIXO+' '+oDados:Cpo:E2_NUM+' '
				cRet += oDados:Cpo:E2_PARCELA+' '+oDados:Cpo:E2_TIPO+' não encontrado no cadastro. '
				cRet += 'Não será possível '+IIf(nOpc == MODEL_OPERATION_UPDATE, 'alterar', 'excluir')+' o registro.'
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
			Else
				DbSelectarea("SE2")
				nOrdKey := GetArea()[2]
				cIndKey := &(IndexKey(nOrdKey))								
			EndIf			
		EndIf

		If nOpc == MODEL_OPERATION_INSERT
			cInteg := DToC(Date())+' '+Time()+' via WebService'
		EndIf

		AAdd(aAuto, {'E2_FILIAL',  FWXFilial('SE2'),  Nil})
		AAdd(aAuto, {'E2_PREFIXO', cPrefixo, Nil})
		AAdd(aAuto, {'E2_NUM',     cNum,     Nil})
		AAdd(aAuto, {'E2_PARCELA', cParcela, Nil})
		AAdd(aAuto, {'E2_TIPO',    cTipo,    Nil})
		AAdd(aAuto, {'E2_NATUREZ', oDados:Cpo:E2_NATUREZ, Nil})
		AAdd(aAuto, {'E2_FORNECE', cFornece, Nil})
		AAdd(aAuto, {'E2_LOJA',    cLoja,    Nil})
		AAdd(aAuto, {'E2_EMISSAO', SToD(oDados:Cpo:E2_EMISSAO), Nil})
		AAdd(aAuto, {'E2_VENCTO',  SToD(oDados:Cpo:E2_VENCTO),  Nil})
		AAdd(aAuto, {'E2_VENCREA', SToD(oDados:Cpo:E2_VENCREA), Nil})
		AAdd(aAuto, {'E2_VALOR',   oDados:Cpo:E2_VALOR,   Nil})
		If nOpc == MODEL_OPERATION_INSERT
			AAdd(aAuto, {'E2_XINTEG', cInteg, Nil})
		EndIf

		If valtype(oDados:CPO:campos) == "A"
			For nfor := 1 to Len(oDados:CPO:campos)
				If GetSX3Cache(AllTrim(oDados:CPO:campos[nfor]:CAMPO), 'X3_TIPO') == 'C'
					AAdd(aAuto, { Alltrim(oDados:CPO:campos[nfor]:CAMPO),    Alltrim(oDados:CPO:campos[nfor]:VALOR),    Nil})
				ElseIf GetSX3Cache(AllTrim(oDados:CPO:campos[nfor]:CAMPO), 'X3_TIPO') == 'N'
					AAdd(aAuto, { Alltrim(oDados:CPO:campos[nfor]:CAMPO),    VAL(oDados:CPO:campos[nfor]:VALOR),    Nil})
				ElseIf GetSX3Cache(AllTrim(oDados:CPO:campos[nfor]:CAMPO), 'X3_TIPO') == 'D'
					AAdd(aAuto, { Alltrim(oDados:CPO:campos[nfor]:CAMPO),    SToD(oDados:CPO:campos[nfor]:VALOR),    Nil})					
				EndIf
			Next nfor
		EndIf

		aAuto := FWVetByDic(aAuto, "SE2", .F. , )
		If AllTrim(oDados:Cpo:E2_TIPO) $ MVPAGANT
			AAdd(aAuto, {'AUTBANCO',   oDados:Cpo:AUTBANCO,   Nil})
			AAdd(aAuto, {'AUTAGENCIA', oDados:Cpo:AUTAGENCIA, Nil})
			AAdd(aAuto, {'AUTCONTA',   oDados:Cpo:AUTCONTA,   Nil})
		EndIf

		If nOpc == MODEL_OPERATION_DELETE 
			MSExecAuto({|x,y,z| FINA050(x, y,z)}, aAuto, 5, 5)
		ElseIf nOpc == MODEL_OPERATION_UPDATE
			MSExecAuto({|x,y,z| FINA050(x, y,z)}, aAuto, 4, 4)
		Else
			MSExecAuto({|x,y| FINA050(x, y)}, aAuto, nOpc)
		EndIf 

		If lMsErroAuto
			cRet := 'ERRO|Falha na operação:'
			cRet += CRLF + cMontaErr(GetAutoGRLog())
		Else
			DbSelectarea("SE2")
			nOrdKey := GetArea()[2]
			cIndKey := &(IndexKey(nOrdKey))							
			cRet := 'OK|Operação Executada com Sucesso'
			lSucesso := .T.
		EndIf

		U_F07Log02(nRecLog, cRet, lSucesso, cTabela, nOrdKey, cIndKey)

		AEval(aAreas, {|x| RestArea(x)})
	End Sequence
	ErrorBlock(bBlock)
	If !Empty(cErrorL) .and. !lSucesso		
		U_F07Log02(nRecLog, "ERRO|"+cErrorL+" "+cRet, .F., cTabela,nOrdKey, cIndKey)
		Return "ERRO|"+cErrorL+" "+cRet
	EndIf	
Return cRet

Static Function cMontaErr(aErro)
	Local cErro := ''
	Local nI    := 0

	If !Empty(aErro)
		For nI := 1 To Len(aErro)
			cErro += aErro[nI] + CRLF
		Next nI
	EndIf
    
Return cErro

/*/{Protheus.doc} User Function F0100602
    Consulta de Títulos a Pagar
    @type  Function
    @author Gianluca Moreira
    @since 21/12/2020
    /*/
User Function F0100602(oDados, oRet)
    Local cQuery   := ''
    Local cAlSE2   := ''
    Local cRet     := ''
    Local cFilInt  := ''
    Local cPrefixo := ''
    Local cNum     := ''
    Local cParcela := ''
    Local cTipo    := ''
    Local cFornece := ''
    Local cLoja    := ''
    Local dDataDe  
    Local dDataAte 
    Local nUlt     := 0
	Local bBlock  
	Local cTabela := "SE1"
	Local cId     
	Local nRecLog 	
    Local nOrdKey := 0
	Local cIndKey := "'"	

	Local aCpoRet := {}
	Local nX
	Local cCampo
	Local cConteudo
	Local nCpo	
	Local cRetCons
	
	Private cErrorL 	:= ""

	bBlock  		:= ErrorBlock({|e|ChkErr(e)})
	Begin Sequence
		dDataDe  := CToD('')
		dDataAte := CToD('')

		cEmpBkp := oDados:Empresa
		If Empty(cEmpBkp)
			cEmpBkp := _CDEMPENT
		EndIf

		cFilInt := oDados:E2_FILIAL
		If Empty(cFilInt)
			cFilInt := _CDFILENT
		EndIf


		If !RpcSetEnv(cEmpBkp, cFilInt,,,'FIN', 'F0100602')
			cId     := U_GetIntegID()
			nRecLog := U_F07Log19(cId, {oDados} )	
			cRet := 'ERRO|Não foi possível conectar à empresa solicitada para fazer a importação. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			oRet:cRetorno := cRet
			Return       
		EndIf
		
		cEmpAnt := cEmpBkp
		cFilAnt := cFilInt
		
		cId     := U_GetIntegID()
		nRecLog := U_F07Log19(cId, {oDados} )	

		If !FWFilExist(cEmpBkp, cFilInt)
			cRet := 'ERRO|Filial informada não existe. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			oRet:cRetorno := cRet
			Return   
		EndIf

		cPrefixo := oDados:E2_PREFIXO
		cNum     := oDados:E2_NUM
		cParcela := oDados:E2_PARCELA
		cTipo    := oDados:E2_TIPO
		cFornece := oDados:E2_FORNECE
		cLoja    := oDados:E2_LOJA
		dDataDe  := IIf(!Empty(oDados:EMISSAOINI), CToD(oDados:EMISSAOINI), dDataDe)
		dDataAte := IIf(!Empty(oDados:EMISSAOFIM), CToD(oDados:EMISSAOFIM), dDataAte)

		If Empty(cPrefixo) .And. Empty(cNum) .And. Empty(cParcela) .And. ;
		Empty(cTipo) .And. Empty(cFornece) .And. Empty(cLoja) .And.;
		Empty(dDataDe) .And. Empty(dDataAte) 
			cRet := 'ERRO|Informe ao menos um dos filtros para procurar pelos títulos'
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			oRet:cRetorno := cRet
			Return 
		EndIf

		cQuery := " Select E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, "
		cQuery += " E2_TIPO, E2_NATUREZ, E2_FORNECE, E2_LOJA, E2_EMISSAO, "
		cQuery += " E2_VENCTO, E2_VENCREA, E2_VALOR, E2_PORTADO, "
		cQuery += " Coalesce(EF_BANCO, '') EF_BANCO, "
		cQUery += " Coalesce(EF_AGENCIA, '') EF_AGENCIA, Coalesce(EF_CONTA, '') EF_CONTA, SE2.R_E_C_N_O_ NREGSE2 "
		cQuery += " From "+RetSqlName('SE2')+" SE2 "
		cQuery += " Left Join "+RetSqlName('SEF')+" SEF On "
		cQuery += " EF_FILIAL  = '"+FWXFilial('SEF')+"' And "
		cQuery += " EF_PREFIXO = E2_PREFIXO And "
		cQuery += " EF_TITULO  = E2_NUM     And "
		cQuery += " EF_PARCELA = E2_PARCELA And "
		cQuery += " EF_TIPO    = E2_TIPO    And "
		cQuery += " EF_FORNECE = E2_FORNECE And "
		cQuery += " EF_LOJA    = E2_LOJA    And "
		cQuery += " SEF.D_E_L_E_T_ = '' "
		cQuery += " Where E2_FILIAL = '"+FWXFilial('SE2')+"' "
		If !Empty(cPrefixo)
			cQuery += "   And E2_PREFIXO = '"+cPrefixo+"' "
		EndIf
		If !Empty(cNum)
			cQuery += "   And E2_NUM = '"+cNum+"' "
		EndIf
		If !Empty(cParcela)
			cQuery += "   And E2_PARCELA = '"+cParcela+"' "
		EndIf
		If !Empty(cTipo)
			cQuery += "   And E2_TIPO = '"+cTipo+"' "
		EndIf
		If !Empty(cFornece)
			cQuery += "   And E2_FORNECE = '"+cFornece+"' "
		EndIf
		If !Empty(cFornece) .And. !Empty(cLoja)
			cQuery += "   And E2_LOJA = '"+cLoja+"' "
		EndIf
		If !Empty(dDataDe) .And. !Empty(dDataAte)
			cQuery += "   And E2_EMISSAO Between '"+DToS(dDataDe)+"' And '"+DToS(dDataAte)+"' "
		EndIf
		cQuery += "   And SE2.D_E_L_E_T_ = '' "
		
		cQuery := ChangeQuery(cQuery)

		cAlSE2 := MPSysOpenQuery(cQuery)

		If (cAlSE2)->(EoF())
			(cAlSE2)->(DbCloseArea())
			cRet := 'ERRO|Não foi encontrado nenhum titulo com o filtro informado.'
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			oRet:cRetorno := cRet
			Return 
		EndIf

		// campos a retornar na array 
		For nX := 1 To Len(oDados:campos)
			cCampo := Alltrim(oDados:campos[nX]:CAMPO)
			If SE2->( FieldPos(cCampo) ) > 0
				Aadd(aCpoRet, cCampo)
			Endif
		Next nX

		While !(cAlSE2)->(EoF())
			SE2->( DbGoTo((cAlSE2)->NREGSE2) )

			AAdd(oRet:Titulos, WSClassNew('SE2CAMPOS'))
			nUlt := Len(oRet:Titulos)

			oRet:Titulos[nUlt]:E2_FILIAL  := (cAlSE2)->E2_FILIAL
			oRet:Titulos[nUlt]:E2_PREFIXO := (cAlSE2)->E2_PREFIXO
			oRet:Titulos[nUlt]:E2_NUM     := (cAlSE2)->E2_NUM
			oRet:Titulos[nUlt]:E2_PARCELA := (cAlSE2)->E2_PARCELA
			oRet:Titulos[nUlt]:E2_TIPO    := (cAlSE2)->E2_TIPO
			oRet:Titulos[nUlt]:E2_NATUREZ := (cAlSE2)->E2_NATUREZ
			oRet:Titulos[nUlt]:E2_FORNECE := (cAlSE2)->E2_FORNECE
			oRet:Titulos[nUlt]:E2_LOJA    := (cAlSE2)->E2_LOJA
			oRet:Titulos[nUlt]:E2_EMISSAO := (cAlSE2)->E2_EMISSAO
			oRet:Titulos[nUlt]:E2_VENCTO  := (cAlSE2)->E2_VENCTO
			oRet:Titulos[nUlt]:E2_VENCREA := (cAlSE2)->E2_VENCREA
			oRet:Titulos[nUlt]:E2_VALOR   := (cAlSE2)->E2_VALOR
			oRet:Titulos[nUlt]:AUTBANCO   := (cAlSE2)->EF_BANCO 
			oRet:Titulos[nUlt]:AUTAGENCIA := (cAlSE2)->EF_AGENCIA 
			oRet:Titulos[nUlt]:AUTCONTA   := (cAlSE2)->EF_CONTA 

			If Len(aCpoRet) > 0
				cRetCons := "<CONSULTA>"
				For nCpo := 1 To Len(aCpoRet)
					cCampo 		:= aCpoRet[nCpo]
					cConteudo 	:= ""

					If GetSX3Cache(cCampo, 'X3_TIPO') == 'C'
						cConteudo := U_FsStrXML(SE2->( Alltrim(&cCampo) ))
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'N'
						cConteudo := SE2->( cValToChar(&cCampo) )
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'D'
						cConteudo := SE2->( DToS(&cCampo) )
					EndIf

					cRetCons += "<TITULOCR>"
					cRetCons += "<CAMPO>" + cCampo + "</CAMPO>"
					cRetCons += "<CONTEUDO>" + cConteudo + "</CONTEUDO>"
					cRetCons += "</TITULOCR>"
				Next nCpo
				cRetCons += "</CONSULTA>"

				oRet:Titulos[nUlt]:CONSULTA := cRetCons
			Endif

			(cAlSE2)->(DbSkip())
		EndDo

		(cAlSE2)->(DbCloseArea())

		cRet := 'OK|Pesquisa realizada com sucesso.'
		U_F07Log02(nRecLog, cRet, .T., cTabela, nOrdKey, cIndKey)
		oRet:cRetorno := cRet
	End Sequence
	ErrorBlock(bBlock)
	If !Empty(cErrorL)
		U_F07Log02(nRecLog, "ERRO|"+cErrorL+" "+cRet, .F., cTabela,nOrdKey, cIndKey)
		oRet:cRetorno := "ERRO|"+cErrorL+" "+cRet
	EndIf		
Return

//Função para tratamento de erros criticos (Error.log) 
Static Function ChkErr(oErroArq)

	Local nI:= 0
	 
	If oErroArq:GenCode > 0
		cErrorL := '(' + Alltrim(Str(oErroArq:GenCode)) + ') : ' + AllTrim(oErroArq:Description)
	EndIf  
	 
	nI := 2
	While (!Empty(ProcName(ni)))
		cErrorL += Trim(ProcName(ni)) + "(" + Alltrim(Str(ProcLine(ni))) + ") "
		ni ++
	End                
	If Intransact()
		cErrorL += "Transação Aberta Desarmada"
		DisarmTransaction()		
	EndIf
	Break
Return nil

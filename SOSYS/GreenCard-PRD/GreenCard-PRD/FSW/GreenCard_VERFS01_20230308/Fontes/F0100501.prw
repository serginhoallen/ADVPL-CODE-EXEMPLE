#Include "Protheus.ch"
#Include 'FWMVCDEF.CH'
#Define  _CDFILENT    "01"
#Define  _CDEMPENT    "01"

/*/{Protheus.doc} User Function F0100501
    Gravação de Títulos a receber
    @type  Function
    @author Gianluca Moreira
    @since 21/12/2020
	@History 09/11/2021 - AJUSTES - Tiago Dantas da Cruz
    /*/
User Function F0100501(oDados)
    Local aAreaSE1  := {}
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
    Local nOpc      := 0
    Local lSucesso  := .F.
	Local bBlock
	Local cTabela := "SE1"
	Local cId     
	Local nRecLog 
	Local nfor 		
    Local nOrdKey := 0
	Local cIndKey := "'"

	Local cCampo		:= ""
	Local lRecLock		:= .F.
	Local aRecLock		:= {}
	Local nY			:= 0
	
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

		cFilInt := oDados:Cpo:E1_FILIAL
		If Empty(cFilInt)
			cFilInt := _CDFILENT
		EndIf

		If !RpcSetEnv(cEmpBkp, cFilInt,,,'FIN', 'FINA040')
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
			cRet := 'ERRO|Empresa/Filial informada não existe. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			Return cRet   
		EndIf
		cEmpAnt := cEmpBkp
		cFilAnt	:= cFilInt
		
		pergunte("FIN040",.F.)

		aAreaSE1  := SE1->(GetArea())
		aAreas    := {aAreaSE1, GetArea()}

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
		
		cPrefixo := PADR(oDados:Cpo:E1_PREFIXO	, GetSx3Cache("E1_PREFIXO"	, "X3_TAMANHO"))
		cNum     := PADR(oDados:Cpo:E1_NUM		, GetSx3Cache("E1_NUM"		, "X3_TAMANHO"))
		cParcela := PADR(oDados:Cpo:E1_PARCELA	, GetSx3Cache("E1_PARCELA"	, "X3_TAMANHO"))
		cTipo    := PADR(oDados:Cpo:E1_TIPO		, GetSx3Cache("E1_TIPO"		, "X3_TAMANHO"))

		cChave := FWXFilial('SE1')
		cChave += cPrefixo
		cChave += cNum
		cChave += cParcela
		cChave += cTipo
		SE1->(DbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

		If nOpc == MODEL_OPERATION_INSERT
			If SE1->(DbSeek(cChave))
				cRet := 'ERRO|Título '+oDados:Cpo:E1_PREFIXO+' '+oDados:Cpo:E1_NUM+' '
				cRet += oDados:Cpo:E1_PARCELA+' '+oDados:Cpo:E1_TIPO+' já incluso. '
				cRet += 'Não será possível incluir novamente.'
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
			EndIf
		EndIf

		If nOpc == MODEL_OPERATION_UPDATE .Or. nOpc == MODEL_OPERATION_DELETE
			If !SE1->(DbSeek(cChave))
				cRet := 'ERRO|Título '+oDados:Cpo:E1_PREFIXO+' '+oDados:Cpo:E1_NUM+' '
				cRet += oDados:Cpo:E1_PARCELA+' '+oDados:Cpo:E1_TIPO+' não encontrado no cadastro. '
				cRet += 'Não será possível '+IIf(nOpc == MODEL_OPERATION_UPDATE, 'alterar', 'excluir')+' o registro.'
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
			Else
				DbSelectarea("SE1")
				nOrdKey := GetArea()[2]
				cIndKey := &(IndexKey(nOrdKey))				
			EndIf
		EndIf

		If nOpc == MODEL_OPERATION_INSERT
			cInteg := DToC(Date())+' '+Time()+' via WebService'
		EndIf

		AAdd(aAuto, {'E1_FILIAL',  FWXFilial('SE1'),      Nil})
		AAdd(aAuto, {'E1_PREFIXO', cPrefixo,              Nil})
		AAdd(aAuto, {'E1_NUM',     cNum,                  Nil})
		AAdd(aAuto, {'E1_PARCELA', cParcela,              Nil})
		AAdd(aAuto, {'E1_TIPO',    cTipo,                 Nil})
		AAdd(aAuto, {'E1_NATUREZ', oDados:Cpo:E1_NATUREZ, Nil})
		AAdd(aAuto, {'E1_CLIENTE', oDados:Cpo:E1_CLIENTE, Nil})
		AAdd(aAuto, {'E1_LOJA',    oDados:Cpo:E1_LOJA,    Nil})
		AAdd(aAuto, {'E1_EMISSAO', SToD(oDados:Cpo:E1_EMISSAO), Nil})
		AAdd(aAuto, {'E1_VENCTO',  SToD(oDados:Cpo:E1_VENCTO),  Nil})
		AAdd(aAuto, {'E1_VENCREA', SToD(oDados:Cpo:E1_VENCREA), Nil})
		AAdd(aAuto, {'E1_VALOR',   oDados:Cpo:E1_VALOR,   Nil})
		If nOpc == MODEL_OPERATION_INSERT
			AAdd(aAuto, {'E1_XINTEG', cInteg, Nil})
		EndIf
		
		If valtype(oDados:CPO:campos) == "A"
			For nfor := 1 to Len(oDados:CPO:campos)
				cCampo 		:= AllTrim(oDados:CPO:campos[nfor]:CAMPO)
				If Left(cCampo,3) == "RL_" // campos que não devem entrar no execauto e devem ser atualizados via reclock
					cCampo 		:= Alltrim(SubStr(cCampo, 4, Len(cCampo)))
					lRecLock 	:= .T.
				Else
					lRecLock 	:= .F.
				EndIf
				
				If !lRecLock
					If GetSX3Cache(cCampo, 'X3_TIPO') == 'C'
						AAdd(aAuto, { cCampo, Alltrim(oDados:CPO:campos[nfor]:VALOR),    Nil})
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'N'
						AAdd(aAuto, { cCampo, VAL(oDados:CPO:campos[nfor]:VALOR),    Nil})
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'D'
						AAdd(aAuto, { cCampo, SToD(oDados:CPO:campos[nfor]:VALOR),    Nil})					
					EndIf
				Else
					If GetSX3Cache(cCampo, 'X3_TIPO') == 'C'
						AAdd(aRecLock, { cCampo, Alltrim(oDados:CPO:campos[nfor]:VALOR)})
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'N'
						AAdd(aRecLock, { cCampo, VAL(oDados:CPO:campos[nfor]:VALOR)})
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'D'
						AAdd(aRecLock, { cCampo, SToD(oDados:CPO:campos[nfor]:VALOR)})					
					EndIf
				Endif
			Next nfor
		EndIf
		
		aAuto := FWVetByDic(aAuto, "SE1", .F. , )
		If AllTrim(oDados:Cpo:E1_TIPO) $ MVRECANT
			AAdd(aAuto, {'CBCOAUTO', oDados:Cpo:CBCOAUTO, Nil})
			AAdd(aAuto, {'CAGEAUTO', oDados:Cpo:CAGEAUTO, Nil})
			AAdd(aAuto, {'CCTAAUTO', oDados:Cpo:CCTAAUTO, Nil})

			AAdd(aAuto, {'E1_PORTADO', oDados:Cpo:CBCOAUTO, Nil})
			AAdd(aAuto, {'E1_AGEDEP', oDados:Cpo:CAGEAUTO, Nil})
			AAdd(aAuto, {'E1_CONTA', oDados:Cpo:CCTAAUTO, Nil})
		EndIf

		MSExecAuto({|x,y| FINA040(x, y)}, aAuto, nOpc)

		If lMsErroAuto
			cRet := 'ERRO|Falha na operação:'
			cRet += CRLF + cMontaErr(GetAutoGRLog())
		Else
			DbSelectarea("SE1")
			nOrdKey := GetArea()[2]
			cIndKey := &(IndexKey(nOrdKey))							
			cRet := 'OK|Operação Executada com Sucesso'
			lSucesso := .T.
			
			// Gravação dos campos que não entraram no ExecAuto. Exemplo: E1_PORTADO, E1_AGEDEP, E1_CONTA, E1_NUMBCO, E1_SITUACA e E1_IDCNAB
			If nOpc == MODEL_OPERATION_INSERT .Or. MODEL_OPERATION_UPDATE
				If Len(aRecLock) > 0
					SE1->(DbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
					If SE1->(DbSeek(cChave))
						SE1->( RecLock( "SE1", .F. ) )
							For nY := 1 To Len( aRecLock )
								SE1->&(aRecLock[nY][1]) := aRecLock[nY][2]
							Next nY
						SE1->( MsUnlock() )
					EndIf
				Endif
			Endif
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

/*/{Protheus.doc} User Function F0100502
    Consulta de Títulos a Receber
    @type  Function
    @author Gianluca Moreira
    @since 21/12/2020
    /*/
User Function F0100502(oDados, oRet)

    Local cQuery   := ''
    Local cAlSE1   := ''
    Local cRet     := ''
    Local cFilInt  := ''
    Local cPrefixo := ''
    Local cNum     := ''
    Local cParcela := ''
    Local cTipo    := ''
    Local cCliente := ''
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

		cFilInt := oDados:E1_FILIAL
		If Empty(cFilInt)
			cFilInt := _CDFILENT
		EndIf

		If !RpcSetEnv(cEmpBkp, cFilInt,,,'FIN', 'F0100502')
			cId     := U_GetIntegID()
			nRecLog := U_F07Log19(cId, {oDados} )	
			cRet := 'ERRO|Não foi possível conectar à empresa solicitada para fazer a importação. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			U_F07Log02(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
			oRet:cRetorno := cRet
			Return       
		EndIf
		cId     := U_GetIntegID()
		nRecLog := U_F07Log19(cId, {oDados} )	

		If !FWFilExist(cEmpBkp, cFilInt)
			cRet := 'ERRO|Filial informada não existe. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			U_F07Log02(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
			oRet:cRetorno := cRet
			Return   
		EndIf

		cPrefixo := oDados:E1_PREFIXO
		cNum     := oDados:E1_NUM
		cParcela := oDados:E1_PARCELA
		cTipo    := oDados:E1_TIPO
		cCliente := oDados:E1_CLIENTE
		cLoja    := oDados:E1_LOJA
		dDataDe  := IIf(!Empty(oDados:EMISSAOINI), CToD(oDados:EMISSAOINI), dDataDe)
		dDataAte := IIf(!Empty(oDados:EMISSAOFIM), CToD(oDados:EMISSAOFIM), dDataAte)

		If Empty(cPrefixo) .And. Empty(cNum) .And. Empty(cParcela) .And. ;
			Empty(cTipo) .And. Empty(cCliente) .And. Empty(cLoja) .And.;
			Empty(dDataDe) .And. Empty(dDataAte) 
			
			cRet := 'ERRO|Informe ao menos um dos filtros para procurar pelos títulos'
			U_F07Log02(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
			oRet:cRetorno := cRet
			Return 
		EndIf

		cQuery := " Select E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, "
		cQuery += " E1_TIPO, E1_NATUREZ, E1_CLIENTE, E1_LOJA, E1_EMISSAO, "
		cQuery += " E1_VENCTO, E1_VENCREA, E1_VALOR, E1_PORTADO, E1_AGEDEP, "
		cQuery += " E1_CONTA, SE1.R_E_C_N_O_ NREGSE1 "
		cQuery += " From "+RetSqlName('SE1')+" SE1 "
		cQuery += " Where E1_FILIAL = '"+FWXFilial('SE1')+"' "
		If !Empty(cPrefixo)
			cQuery += "   And E1_PREFIXO = '"+cPrefixo+"' "
		EndIf
		If !Empty(cNum)
			cQuery += "   And E1_NUM = '"+cNum+"' "
		EndIf
		If !Empty(cParcela)
			cQuery += "   And E1_PARCELA = '"+cParcela+"' "
		EndIf
		If !Empty(cTipo)
			cQuery += "   And E1_TIPO = '"+cTipo+"' "
		EndIf
		If !Empty(cCliente)
			cQuery += "   And E1_CLIENTE = '"+cCliente+"' "
		EndIf
		If !Empty(cCliente) .And. !Empty(cLoja)
			cQuery += "   And E1_LOJA = '"+cLoja+"' "
		EndIf
		If !Empty(dDataDe) .And. !Empty(dDataAte)
			cQuery += "   And E1_EMISSAO Between '"+DToS(dDataDe)+"' And '"+DToS(dDataAte)+"' "
		EndIf
		cQuery += "   And D_E_L_E_T_ = '' "
		cQuery := ChangeQuery(cQuery)

		cAlSE1 := MPSysOpenQuery(cQuery)

		If (cAlSE1)->(EoF())
			(cAlSE1)->(DbCloseArea())
			cRet := 'ERRO|Não foi encontrado nenhum titulo com o filtro informado.'
			U_F07Log02(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
			oRet:cRetorno := cRet
			Return 
		EndIf

		// campos a retornar na array 
		For nX := 1 To Len(oDados:campos)
			cCampo := Alltrim(oDados:campos[nX]:CAMPO)
			If SE1->( FieldPos(cCampo)) > 0
				Aadd(aCpoRet, cCampo)
			Endif
		Next nX
		
		While !(cAlSE1)->(EoF())
			SE1->( DbGoTo((cAlSE1)->NREGSE1) )

			AAdd(oRet:Titulos, WSClassNew('SE1CAMPOS'))
			nUlt := Len(oRet:Titulos)

			oRet:Titulos[nUlt]:E1_FILIAL  := (cAlSE1)->E1_FILIAL
			oRet:Titulos[nUlt]:E1_PREFIXO := (cAlSE1)->E1_PREFIXO
			oRet:Titulos[nUlt]:E1_NUM     := (cAlSE1)->E1_NUM
			oRet:Titulos[nUlt]:E1_PARCELA := (cAlSE1)->E1_PARCELA
			oRet:Titulos[nUlt]:E1_TIPO    := (cAlSE1)->E1_TIPO
			oRet:Titulos[nUlt]:E1_NATUREZ := (cAlSE1)->E1_NATUREZ
			oRet:Titulos[nUlt]:E1_CLIENTE := (cAlSE1)->E1_CLIENTE
			oRet:Titulos[nUlt]:E1_LOJA    := (cAlSE1)->E1_LOJA
			oRet:Titulos[nUlt]:E1_EMISSAO := (cAlSE1)->E1_EMISSAO
			oRet:Titulos[nUlt]:E1_VENCTO  := (cAlSE1)->E1_VENCTO
			oRet:Titulos[nUlt]:E1_VENCREA := (cAlSE1)->E1_VENCREA
			oRet:Titulos[nUlt]:E1_VALOR   := (cAlSE1)->E1_VALOR
			oRet:Titulos[nUlt]:CBCOAUTO   := (cAlSE1)->E1_PORTADO 
			oRet:Titulos[nUlt]:CAGEAUTO   := (cAlSE1)->E1_AGEDEP 
			oRet:Titulos[nUlt]:CCTAAUTO   := (cAlSE1)->E1_CONTA 

			If Len(aCpoRet) > 0
				cRetCons := "<CONSULTA>"
				For nCpo := 1 To Len(aCpoRet)
					cCampo 		:= aCpoRet[nCpo]
					cConteudo 	:= ""

					If GetSX3Cache(cCampo, 'X3_TIPO') == 'C'
						cConteudo := U_FsStrXML(SE1->( Alltrim(&cCampo) ))
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'N'
						cConteudo := SE1->( cValToChar(&cCampo) )
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'D'
						cConteudo := SE1->( DToS(&cCampo) )
					EndIf

					cRetCons += "<TITULOCR>"
					cRetCons += "<CAMPO>" + cCampo + "</CAMPO>"
					cRetCons += "<CONTEUDO>" + cConteudo + "</CONTEUDO>"
					cRetCons += "</TITULOCR>"
				Next nCpo
				cRetCons += "</CONSULTA>"

				oRet:Titulos[nUlt]:CONSULTA := cRetCons
			Endif

			(cAlSE1)->(DbSkip())
		EndDo

		(cAlSE1)->(DbCloseArea())

		cRet := 'OK|Pesquisa realizada com sucesso.'
		U_F07Log02(nRecLog, cRet, .T., cTabela,nOrdKey, cIndKey)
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


/*/{Protheus.doc} FsStrXML

Converte o texto num formato aceitável pelo XML

@type function
@version  
@author fabio.cazarini
@since 22/11/2022
@param cString, character, param_description
@return cString, character, string formatada
/*/
User function FsStrXML( cString )
	cString := strtran(fwnoaccent(cString),"&","&amp;")
	cString := strtran(cString,">","&gt;")
	cString := strtran(cString,"<","&lt;")
	cString := strtran(cString,"'","&apos;")
	cString := strtran(cString,'"',"&quot;")  
Return cString

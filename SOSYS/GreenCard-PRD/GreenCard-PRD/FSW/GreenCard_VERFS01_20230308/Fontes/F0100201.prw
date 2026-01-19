#Include "Protheus.ch"
#Include 'FWMVCDEF.CH'
#Define  _CDFILENT    "01"
#Define  _CDEMPENT    "01"

/*/{Protheus.doc} User Function F0100201
    Gravação do cadastro de Fornecedores
    @type  Function
    @author Gianluca Moreira
    @since 04/12/2020
    @History 09/11/2021 - AJUSTES - Tiago Dantas da Cruz
	/*/
User Function F0100201(oDados)
    Local aAreaSA2  := {}
    Local aAreas    := {}
    Local aAuto     := {}
    Local cInteg    := ''
    Local cFilInt   := ''
    Local cEmpBkp   := ''
    Local cRet      := ''
    Local cMsgExc   := ''
    Local nOpc      := 0
    Local nPos      := 0
    Local lSucesso  := .F.
	Local bBlock  
	Local cTabela := "SA2"
	Local cId     
	Local nRecLog 
	Local nfor 		
    Local nOrdKey := 0
	Local cIndKey := "'"	
	Local cCNPJ := ""
	Local cCodigo := ""
	Local cLoja := ""
	Local cCampo := ""
	
    Private aRotina        := {}
	Private lMsErroAuto	   := .F.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private cErrorL 	:= ""
	
	bBlock  		:= ErrorBlock({|e|ChkErr(e)})
	Begin Sequence
		cEmpBkp := oDados:EMPRESA
		If Empty(cEmpBkp)
			cEmpBkp := _CDEMPENT
		EndIf

		cFilInt := oDados:A2_FILIAL
		If Empty(cFilInt)
			cFilInt := _CDFILENT
		EndIf
		
		
		If !RpcSetEnv(cEmpBkp, cFilInt,,,'FAT', 'MATA020')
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

		aAreaSA2:= SA2->(GetArea())
		aAreas	:= {aAreaSA2, GetArea()}		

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

		cCNPJ	:= PADR(oDados:A2_CGC, GetSx3Cache("A2_CGC", "X3_TAMANHO"))
		cCodigo := PADR(oDados:A2_COD, GetSx3Cache("A2_COD", "X3_TAMANHO"))
		cLoja	:= PADR(oDados:A2_LOJA, GetSx3Cache("A2_LOJA", "X3_TAMANHO"))

		If nOpc == MODEL_OPERATION_INSERT
			SA2->(DbSetOrder(1)) //A2_FILIAL+A2_COD+A2_LOJA
			If SA2->(DbSeek(FWXFilial('SA2')+cCodigo+cLoja))
				cRet := 'ERRO|Fornecedor com codigo+loja: '+cCodigo+cLoja
				cRet += +' já incluso. '
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
			EndIf
			SA2->(DbSetOrder(3)) //A2_FILIAL+A2_CGC
			If SA2->(DbSeek(FWXFilial('SA2')+cCNPJ)) .AND. Alltrim(oDados:A2_TIPO) <> "X" 
				cRet := 'ERRO|Fornecedor com CNPJ/CPF: '+cCNPJ
				cRet += +' já incluso. '
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet			
			EndIf			
		EndIf

		If nOpc == MODEL_OPERATION_UPDATE .Or. nOpc == MODEL_OPERATION_DELETE
			SA2->(DbSetOrder(3)) //A2_FILIAL+A2_CGC
			If !SA2->(DbSeek(FWXFilial('SA2')+cCNPJ))
				cRet := 'ERRO|Fornecedor de CNPJ '+cCNPJ+' não encontrado no cadastro. '
				cRet += 'Não será possível '+IIf(nOpc == MODEL_OPERATION_UPDATE, 'alterar', 'excluir')+' o registro.'
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
			Else
				DbSelectarea("SA2")
				nOrdKey := GetArea()[2]
				cIndKey := &(IndexKey(nOrdKey))				
				cCNPJ	:= SA2->A2_CGC
				cCodigo := SA2->A2_COD
				cLoja	:= SA2->A2_LOJA								
			EndIf
		EndIf

		If nOpc == MODEL_OPERATION_INSERT
			cInteg := DToC(Date())+' '+Time()+' via WebService'
		EndIf

		AAdd(aAuto, {'A2_FILIAL',  FWXFilial('SA2'),  Nil})
		AAdd(aAuto, {'A2_COD',     cCodigo,     	  Nil})
		AAdd(aAuto, {'A2_LOJA',    cLoja,             Nil})
		AAdd(aAuto, {'A2_NOME',    oDados:A2_NOME,    Nil})
		AAdd(aAuto, {'A2_NREDUZ',  oDados:A2_NREDUZ,  Nil})		
		AAdd(aAuto, {'A2_END',     oDados:A2_END,     Nil})
		AAdd(aAuto, {'A2_NR_END',  oDados:A2_NR_END,  Nil})
		AAdd(aAuto, {'A2_BAIRRO',  oDados:A2_BAIRRO,  Nil})
		AAdd(aAuto, {'A2_EST',     oDados:A2_EST,     Nil})
		AAdd(aAuto, {'A2_ESTADO',  oDados:A2_ESTADO,  Nil})
		AAdd(aAuto, {'A2_COD_MUN', oDados:A2_COD_MUN, Nil})
		AAdd(aAuto, {'A2_MUN',     oDados:A2_MUN,     Nil})
		AAdd(aAuto, {'A2_CEP',     oDados:A2_CEP,     Nil})
		AAdd(aAuto, {'A2_TIPO',    oDados:A2_TIPO,    Nil})
		AAdd(aAuto, {'A2_PFISICA', oDados:A2_PFISICA, Nil})
		AAdd(aAuto, {'A2_CGC',     cCNPJ		,     Nil})
		AAdd(aAuto, {'A2_DDI',     oDados:A2_DDI,     Nil})
		AAdd(aAuto, {'A2_DDD',     oDados:A2_DDD,     Nil})
		AAdd(aAuto, {'A2_TEL',     oDados:A2_TEL,     Nil})
		AAdd(aAuto, {'A2_INSCR',   oDados:A2_INSCR,   Nil})
		AAdd(aAuto, {'A2_INSCRM',  oDados:A2_INSCRM,  Nil})
		AAdd(aAuto, {'A2_CONTATO', oDados:A2_CONTATO, Nil})
		AAdd(aAuto, {'A2_BANCO',   oDados:A2_BANCO,   Nil})
		AAdd(aAuto, {'A2_AGENCIA', oDados:A2_AGENCIA, Nil})
		AAdd(aAuto, {'A2_NUMCON',  oDados:A2_NUMCON,  Nil})
		AAdd(aAuto, {'A2_NATUREZ', oDados:A2_NATUREZ, Nil})
		AAdd(aAuto, {'A2_COND',    oDados:A2_COND,    Nil})
		AAdd(aAuto, {'A2_CONTA',   oDados:A2_CONTA,   Nil})
		AAdd(aAuto, {'A2_PAIS',    oDados:A2_PAIS,    Nil})
		AAdd(aAuto, {'A2_CODPAIS', oDados:A2_CODPAIS, Nil})
		AAdd(aAuto, {'A2_EMAIL',   oDados:A2_EMAIL,   Nil})
		AAdd(aAuto, {'A2_TPESSOA', oDados:A2_TPESSOA, Nil})
		If !Empty(oDados:A2_TIPCTA)
			AAdd(aAuto, {'A2_TIPCTA',  oDados:A2_TIPCTA,  Nil})
		EndIf
		AAdd(aAuto, {'A2_TPJ',     oDados:A2_TPJ,     Nil})
		AAdd(aAuto, {'A2_DVAGE',   oDados:A2_DVAGE,   Nil})
		AAdd(aAuto, {'A2_DVCTA',   oDados:A2_DVCTA,   Nil})
		AAdd(aAuto, {'A2_COMPLEM', oDados:A2_COMPLEM, Nil})
		AAdd(aAuto, {'A2_RECINSS', oDados:A2_RECINSS, Nil})
		AAdd(aAuto, {'A2_CALCIRF', oDados:A2_CALCIRF, Nil})
		AAdd(aAuto, {'A2_SIMPNAC', oDados:A2_SIMPNAC, Nil})
		If !Empty(oDados:A2_RECPIS)
			AAdd(aAuto, {'A2_RECPIS',  oDados:A2_RECPIS,  Nil})
		EndIf
		If !Empty(oDados:A2_RECCOFI)
			AAdd(aAuto, {'A2_RECCOFI', oDados:A2_RECCOFI, Nil})
		EndIf
		If !Empty(oDados:A2_RECCSLL)
			AAdd(aAuto, {'A2_RECCSLL', oDados:A2_RECCSLL, Nil})
		EndIf
		If !Empty(oDados:A2_RECISS)
			AAdd(aAuto, {'A2_RECISS',  oDados:A2_RECISS,  Nil})
		EndIf
		If !Empty(oDados:A2_MSBLQL)
			AAdd(aAuto, {'A2_MSBLQL',  oDados:A2_MSBLQL,  Nil})
		EndIf
		AAdd(aAuto, {'A2_TIPORUR', oDados:A2_TIPORUR, Nil})
		If !Empty(oDados:A2_MINIRF)
			AAdd(aAuto, {'A2_MINIRF',  oDados:A2_MINIRF,  Nil})
		EndIf
		If nOpc == MODEL_OPERATION_INSERT
			AAdd(aAuto, {'A2_XINTEG',  cInteg,            Nil}) 
		EndIf
		
		If valtype(oDados:campos) == "A"
			For nfor := 1 to Len(oDados:campos)
				cCampo := Alltrim(oDados:campos[nfor]:CAMPO)
				If GetSX3Cache(cCampo, 'X3_TIPO') == 'C'
					AAdd(aAuto, { Alltrim(oDados:campos[nfor]:CAMPO),    Alltrim(oDados:campos[nfor]:VALOR),    Nil})
				ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'N'
					AAdd(aAuto, { Alltrim(oDados:campos[nfor]:CAMPO),    VAL(oDados:campos[nfor]:VALOR),    Nil})
				ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'D'
					AAdd(aAuto, { Alltrim(oDados:campos[nfor]:CAMPO),    SToD(oDados:campos[nfor]:VALOR),    Nil})
				ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'M'
					AAdd(aAuto, { Alltrim(oDados:campos[nfor]:CAMPO),    Alltrim(oDados:campos[nfor]:VALOR),    Nil})
				EndIf
			Next nfor
		EndIf
		
		aAuto := FWVetByDic(aAuto, "SA2", .F. , )

		MSExecAuto({|x,y| Mata020(x, y)}, aAuto, nOpc)

		If lMsErroAuto
			If nOpc == MODEL_OPERATION_DELETE
				cMsgExc := cMontaErr(GetAutoGRLog())

				lMsErroAuto	   := .F.
				lMsHelpAuto    := .T.
				lAutoErrNoFile := .T.

				nPos := AScan(aAuto, {|x| x[1] == 'A2_MSBLQL'})
				If nPos > 0
					aAuto[nPos, 2] := '1' //Bloqueia
				Else
					AAdd(aAuto, {'A2_MSBLQL', '1',  Nil})
				EndIf
				nOpc := MODEL_OPERATION_UPDATE
				MSExecAuto({|x,y| Mata020(x, y)}, aAuto, nOpc)

				If lMsErroAuto 
					cRet := 'ERRO|Operação de Exclusão e Bloqueio falharam. '
					cRet += 'Erro ao Excluir: '+CRLF
					cRet += cMsgExc
					cRet += 'Erro ao Bloquear: '+CRLF
					cRet += cMontaErr(GetAutoGRLog())
					U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Else
					cRet := 'OK|Operação de Exclusão falhou. Tentativa de Bloqueio executada com sucesso.'
					cRet += 'Erro ao Excluir: '+CRLF
					cRet += cMsgExc
					lSucesso := .T.
					U_F07Log02(nRecLog, cRet, .T., cTabela, nOrdKey, cIndKey)
				EndIf
			Else 
				cRet := 'ERRO|Falha na operação:'
				cRet += CRLF + cMontaErr(GetAutoGRLog())
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			EndIf
		Else
			DbSelectarea("SA2")
			nOrdKey := GetArea()[2]
			cIndKey := &(IndexKey(nOrdKey))
			cRet := 'OK|Operação Executada com Sucesso'
			lSucesso := .T.
			U_F07Log02(nRecLog, cRet, .T., cTabela, nOrdKey, cIndKey)
		EndIf
		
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

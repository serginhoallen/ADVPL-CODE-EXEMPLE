#Include "Protheus.ch"
#Include 'FWMVCDEF.CH'
#Define  _CDFILENT    "01"
#Define  _CDEMPENT    "01"

/*/{Protheus.doc} User Function F0100101

Gravação do cadastro de clientes

@type  Function
@author Gianluca Moreira
@since 03/12/2020
@History 09/11/2021 - AJUSTES - Tiago Dantas da Cruz
/*/
User Function F0100101(oDados)
    
	Local aAreaSA1  := {}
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
	Local cTabela := "SA1"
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
		
		cFilInt := oDados:A1_FILIAL
		If Empty(cFilInt)
			cFilInt := _CDFILENT
		EndIf
		
		If !RpcSetEnv(cEmpBkp, cFilInt,,,'FAT', 'MATA030')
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

		aAreaSA1  := SA1->(GetArea())
		aAreas    := {aAreaSA1, GetArea()}
		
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
		
		cCNPJ	:= PADR(oDados:A1_CGC, GetSx3Cache("A2_CGC", "X3_TAMANHO"))
		cCodigo := PADR(oDados:A1_COD, GetSx3Cache("A1_COD", "X3_TAMANHO"))
		cLoja	:= PADR(oDados:A1_LOJA, GetSx3Cache("A1_LOJA", "X3_TAMANHO"))
		
		If nOpc == MODEL_OPERATION_INSERT
			SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD+A1_LOJA
			If SA1->(DbSeek(FWXFilial('SA1')+cCodigo+cLoja))
				cRet := 'ERRO|Cliente com codigo+loja: '+cCodigo+cLoja
				cRet += +' já incluso. '
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
			EndIf
		EndIf

		If nOpc == MODEL_OPERATION_UPDATE .Or. nOpc == MODEL_OPERATION_DELETE
			SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD+A1_LOJA
			If !SA1->(DbSeek(FWXFilial('SA1')+cCodigo+cLoja))
				cRet := 'ERRO|Cliente código '+cCodigo+cLoja+' não encontrado no cadastro. '
				cRet += 'Não será possível '+IIf(nOpc == MODEL_OPERATION_UPDATE, 'alterar', 'excluir')+' o registro.'
				AEval(aAreas, {|x| RestArea(x)})
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
			EndIf
		EndIf

		If nOpc == MODEL_OPERATION_INSERT
			cInteg := DToC(Date())+' '+Time()+' via WebService'
		EndIf

		AAdd(aAuto, {'A1_FILIAL',  FWXFilial('SA1'),  	Nil})
		AAdd(aAuto, {'A1_COD',     cCodigo,     		Nil})
		AAdd(aAuto, {'A1_LOJA',    cLoja,    			Nil})
		AAdd(aAuto, {'A1_NOME',    oDados:A1_NOME,    Nil})
		AAdd(aAuto, {'A1_NREDUZ',  oDados:A1_NREDUZ,  Nil})
		AAdd(aAuto, {'A1_END',     oDados:A1_END,     Nil})				
		AAdd(aAuto, {'A1_BAIRRO',  oDados:A1_BAIRRO,  Nil})
		AAdd(aAuto, {'A1_TIPO',    oDados:A1_TIPO,    Nil})
		AAdd(aAuto, {'A1_EST',     oDados:A1_EST,     Nil})
		AAdd(aAuto, {'A1_COD_MUN', oDados:A1_COD_MUN, Nil})
		AAdd(aAuto, {'A1_MUN',     oDados:A1_MUN,     Nil})
		AAdd(aAuto, {'A1_CEP',     oDados:A1_CEP,     Nil})
		AAdd(aAuto, {'A1_INSCRM',  oDados:A1_INSCRM,  Nil})
		AAdd(aAuto, {'A1_INSCR',   oDados:A1_INSCR,   Nil})
		AAdd(aAuto, {'A1_CGC',     cCNPJ,     			Nil})
		AAdd(aAuto, {'A1_PAIS',    oDados:A1_PAIS,    Nil})
		AAdd(aAuto, {'A1_CODPAIS', oDados:A1_CODPAIS, Nil})
		AAdd(aAuto, {'A1_EMAIL',   oDados:A1_EMAIL,   Nil})
		AAdd(aAuto, {'A1_DDD',     oDados:A1_DDD,     Nil})
		AAdd(aAuto, {'A1_TEL',     oDados:A1_TEL,     Nil})
		AAdd(aAuto, {'A1_PESSOA',  oDados:A1_PESSOA,  Nil})		
		AAdd(aAuto, {'A1_VEND',    oDados:A1_VEND,    Nil})
		If !Empty(oDados:A1_MSBLQL)
			AAdd(aAuto, {'A1_MSBLQL',  oDados:A1_MSBLQL,  Nil})
		EndIf
		If nOpc == MODEL_OPERATION_INSERT
			AAdd(aAuto, {'A1_XINTEG',  cInteg,            Nil})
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

		aAuto := FWVetByDic(aAuto, "SA1", .F. , )

		If MA030IsMVC()
			SetFunName('CRMA980')
			MSExecAuto( { |x, y| CRMA980( x, y ) }, aAuto, nOpc )
		Else
			SetFunName('MATA030')
			MSExecAuto({|x,y| Mata030(x, y)}, aAuto, nOpc)
		EndIf

		If lMsErroAuto
			If nOpc == MODEL_OPERATION_DELETE
				cMsgExc := cMontaErr(GetAutoGRLog())

				lMsErroAuto	   := .F.
				lMsHelpAuto    := .T.
				lAutoErrNoFile := .T.

				nPos := AScan(aAuto, {|x| x[1] == 'A1_MSBLQL'})
				If nPos > 0
					aAuto[nPos, 2] := '1' //Bloqueia
				Else
					AAdd(aAuto, {'A1_MSBLQL', '1',  Nil})
				EndIf
				nOpc := MODEL_OPERATION_UPDATE
				If MA030IsMVC()
					SetFunName('CRMA980')
					MSExecAuto( { |x, y| CRMA980( x, y ) }, aAuto, nOpc )
				Else
					SetFunName('MATA030')
					MSExecAuto({|x,y| Mata030(x, y)}, aAuto, nOpc)
				EndIf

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
		U_F07Log02(nRecLog, "ERRO|"+cErrorL, .F., cTabela,nOrdKey, cIndKey)
		Return "ERRO|"+cErrorL
	EndIf

Return cRet

//Função para tratamento de erros MsExecAuto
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

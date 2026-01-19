#include "Totvs.ch"
#include "FwMvcDef.ch"
#Include "XmlXFun.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'RWMAKE.CH'
#include "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
//  Colunas Array itens da NF (aItem) utilizado na funcao LFNfeImp */
#Define 	P_D1_PEDIDO	12
#Define 	P_D1_ITEMPC 13
//  Versoes suportada por esse importador */
#Define 	CNFVERSAO		"4.00"	//-- Maior versão compatibilizada em 05/04/2018
#Define 	CCTVERSAO		"3.00"	//-- Maior versão compatibilizada
//  Indices do Array de dados a serem gravados na SA5 - GRV006 */
#Define CABEC 1
#Define ITENS 2
//  Posições Campos no aHeader */
#Define P_X3_TITULO  01 //-- Título
#Define P_X3_CAMPO   02 //-- Campo
#Define P_X3_PICTURE 03 //-- Picture
#Define P_X3_TAMANHO 04 //-- Tamanho
#Define P_X3_DECIMAL 05 //-- Decimal
#Define P_X3_VALID   06 //-- Validação
#Define P_X3_USADO   07 //-- Usado
#Define P_X3_TIPO    08 //-- Tipo
#Define P_X3_F3      09 //-- Consulta Padrão - F3
#Define P_X3_CONTEXT 10 //-- Contexto


User Function LeefXML(_aParametros)
	Local _cEmpresa := _aParametros[1] // Usar o paramixb
	Local _cFilial  := _aParametros[2]
	Local cXml     	:= _aParametros[3]

	Local lAuto 	:= _aParametros[4]
	local aLog	:= {}
	//local aTab	:= {"SA2","SA5","SB1","SF1","SD1","SC7"}
	local nX		:= 0
	local nI		:= 0
	local aNfe	:= {}
//	local aCte	:= {}
	Local oFile
	local oXML
	//  Local oEstXml
	local lOk			:= .F.
	//local lBaixaMail	:= .f. //SuperGetMV( aMvParam[AMVP_04], .F., .F. ) //-- Desativado na Implantação CorpEm
	//local nXml		:= 0
//	local nIt			:= 0
	Local cBsFldXML := '\xml'
	local cErro		:= ""
	Local cDrive, cDir, cNome, cExt
	local cImportar := ""
	local cImportado:= ""
	local cRejeitado:= ""
	local cTipo		:= ""
	local cVersao	:= ""
	local aArq		:= {}
//	local aObj_Xml	:= {}
//	local aMail		:= {}
	local aTag		:= {}
	private lProcessa   := .t.
	private cAccIDRet	:= ""
	private aProduto    := {}
	private aDiret		:= {}	// Diretorios utilizado na importacao por schedule
	private aCpoEsp		:= {}	// Campos tabela especifica
	private aXml		:= {}	// Arquivos xml
	private cURL		:= ""	// Url para conexão com a SEFAZ
	private cAliasEsp	:= ""	// Alias da tabela especifica
	private cAliasCte	:= ""	// Alias da tabela de amarração - Cte de venda x NF de saida
	private cForLoj		:= ""
	private cProduto	:= ""
	private cTesVenda	:= ""
	private cTesCompra  := ""
	private cOper		:= ""
	private cCondPgto	:= ""
	private c_cXml		:= ''
	private nTipoTES	:= 0
	private nBuscaPC	:= 0
	private lConChv 	:= .F.	// Se consulta a chave na SEFAZ
	private lNFeNat		:= .F.	// Se .T. o preenchimento do campo A2_NATUREZ sera obrigatorio
	private nPosD1_QUANT	:= 0
	private nPosD1_VUNIT	:= 0
	private nPosD1_TOTAL	:= 0
	private nPosQtde		:= 0
	private aSM0      := {}
	private cIdProc   := ''
	private cMsgMT := ''
	Private aRRet := {}
//	PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial
	//RPCSetType(3)
	//If RpcSetEnv( _cEmpresa,_cFilial,,,"COM","MATA140",aTab,,,,)
	aSM0Data1 := FWSM0Util():GetSM0Data( _cEmpresa ,_cFilial , { "M0_CGC" } ) //Retorna o M0_CODFIL do grupo 99 e filial 01
	aSM0 :={ aSM0Data1[1][2], _cEmpresa, _cFilial }
	cImportar  := cBsFldXML+'\01-importar\'	//-- Pasta para leitura dos XMLs - Fixado na Implantação CorpEm
	cImportado := cBsFldXML+'\02-importado\'	//-- Pasta para guarda dos XMLs importados
	cRejeitado := cBsFldXML+'\03-rejeitado\'	//-- Pasta para armazenar XMLs rejeitados na importação
	//-- Cria a estrutura de pastas principal no rootpath
	if !(file(cBsFldXML + "."))
		makeDir(cBsFldXML)
	endIf
	//-- Pasta para leitura dos XMLs - Fixado na Implantação CorpEm
	if !(file(cImportar + "."))
		makeDir(cImportar)
	endIf
	//-- Pasta para guarda dos XMLs importados
	if !(file(cImportado + "."))
		makeDir(cImportado)
	endIf
	//-- Pasta para armazenar XMLs rejeitados na importação
	if !(file(cRejeitado + "."))
		makeDir(cRejeitado)
	endIf
	aAdd( aDiret, cImportar )
	aAdd( aDiret, cImportado )
	aAdd( aDiret, cRejeitado )
	cArquivo:=cXml
	if Empty(cXml)
		c_cXml := cImportar + "*.XML"
	else
		SplitPath( cXml, @cDrive, @cDir, @cNome, @cExt )
		c_cXml := cImportar + cNome + cExt
	endif
	aArq := directory( lower(c_cXml) )
	If !lAuto
		ProcRegua( Len( aArq ) )
	EndIf
	For nX := 1 To Len( aArq )
		If !lAuto
			IncProc()
		EndIf
		lOk := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//  Verifica se ha XML a processar    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		c_cXml :=''
		oFile := FWFileReader():New(cImportar+aArq[nX,1])
		if (oFile:Open())
			while (oFile:hasLine())
				c_cXml+=oFile:GetLine()
			end
		else
			aAdd(aLog, "Arquivo: " + cImportar + aArq[nX,1] )
			aAdd(aLog, "Nao foi possivel abrir o arquivo." )
			aAdd(aLog, "Erro: "+ cValToChar( FError() ) )
			lOk := .F.
		endif
		oFile:Close()
		aRRet:= LerXML03(c_cXml)
		ojRet:=aRRet[2]

		if ojRet['NFe']['ide']:HasProperty('nNF')
			cDoc:= ojRet['NFe']['ide']['nNF']
			cDoc	:= StrZero(Val(cDoc), Len(SF1->F1_DOC))
		endif
		if ojRet['NFe']['ide']:HasProperty('serie')
			cSerie :=ojRet['NFe']['ide']['serie']
			cSerie	:= StrZero(Val(cSerie), Len(SF1->F1_SERIE))
		endif
		if 	ojRet['NFe']['emit']:HasProperty('CPF')
			cCnpj := ojRet['NFe']['emit']['CPF']
		elseif ojRet['NFe']['emit']:HasProperty('CNPJ')
			cCnpj := ojRet['NFe']['emit']['CNPJ']
		endif
		if 	ojRet['NFe']:HasProperty('versao')
			cVersao := ojRet['NFe']['versao']
		endif
		aRetFor:=GetSupl(cCnpj)
		cCodFor:=aRetFor[1]
		cLojFor:=aRetFor[2]
		lJaTemNF := eDocExist(cDoc,cSerie,cCodFor,cLojFor)
		lOk := !(lJaTemNF)
		if lJaTemNF
			aAdd(aMsg, "Nota Fiscal ja existente.")
			aAdd(aMsg, "Numero: " + cDoc)
			aAdd(aMsg, "Serie: " + cSerie)
			aAdd(aMsg, "Fornecedor: " + cCodFor)
			aAdd(aMsg, "Loja: " + cLojFor)
			aLog[Len(aLog),1] := .T. //Gera Log
			aLog[Len(aLog),2] := .F. // Tudo ok
			aLog[Len(aLog),4] := aMsg
			// f006GrvLog( 'D', cDoc, cSerie, cCodFor, cLojFor, 'NFE', cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
		endif
		if !(lJaTemNF)
			oXML := xmlParser(c_cXml, "_", @cErro, "")
			aTag := {}
			aAdd( aTag, "_CTEPROC" )
			LFTagVld( oXml, aTag, @lOk, "AND")
			cTipo := ""
			If lOk
				cTipo := "CTE"
			Else
				aTag := {}
				aAdd( aTag, "_NFEPROC" )
				LFTagVld( oXml, aTag, @lOk, "AND")
				If lOk
					cTipo := "NFE"
				EndIf
			EndIf
			If lOk
				If cTipo = "CTE"
					GetCTE(oXml,@lOk)
				ElseIf cTipo = "NFE"
					//	aTag := {}
					//	aAdd( aTag, "_NFE" )
					//	aAdd( aTag, "_PROTNFE" )
					//	LFTagVld( oXml:_NFEPROC, aTag, @lOk, "AND")
					//	If lOk
					//		aTag := {}
					//		aAdd( aTag, "_INFNFE" )
					//		LFTagVld( oXml:_NFEPROC:_NFE, aTag, @lOk, "AND")
					//		If lOk
					//			aTag := {}
					//			aAdd( aTag, "_IDE" )
					//			aAdd( aTag, "_EMIT" )
					//			aAdd( aTag, "_DEST" )
					//			aAdd( aTag, "_DET" )
					//			aAdd( aTag, "_VERSAO" )
					//			LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE, aTag, @lOk, "AND")
					//		EndIf
					//		If lOk
					//			aTag := {}
					//			aAdd( aTag, "_INFPROT" )
					//			LFTagVld( oXml:_NFEPROC:_PROTNFE, aTag, @lOk, "AND")
					//		EndIf
					//	EndIf
					//	If lOk
					//		cVersao := oXml:_NFEPROC:_NFE:_INFNFE:_VERSAO:TEXT
					//		If cVersao > CNFVERSAO // 4.00 -- 06/04/2018
					//			lOk := .F.
					//		EndIf
					//		If lOk
					//			aTag := {}
					//			aAdd( aTag, "_NNF" )
					//			aAdd( aTag, "_SERIE" )
					//			aAdd( aTag, "_CUF" )
					//			aAdd( aTag, IIf( cVersao < '2.00', "_DEMI", "_DHEMI" ) )	//-- 4.00 05/04/2018
//				//			aAdd( aTag, IIf( cVersao < CNFVERSAO, "_DEMI", "_DHEMI" ) )
					//			LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_IDE, aTag, @lOk, "AND")
					//		EndIf
					//		If lOk
					//			aTag := {}
					//			aAdd( aTag, "_CNPJ" )
					//			LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DEST, aTag, @lOk, "AND")
					//		EndIf
					//		If lOk
					//			aTag := {}
					//			aAdd( aTag, "_CNPJ" )
					//			aAdd( aTag, "_CPF" )
					//			LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_EMIT, aTag, @lOk, "OR")
					//		EndIf
					//		If lOk
					//			If ( lOk := ValType( XmlChildEx( oXml:_NFEPROC:_NFE:_INFNFE, "_DET") ) == "O" )
					//				aTag := {}
					//				aAdd( aTag, "_PROD" )
					//				LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DET, aTag, @lOk, "AND")
					//				If lOk
					//					aTag := {}
					//					aAdd( aTag, "_QCOM"	)
					//					aAdd( aTag, "_VUNCOM"	)
					//					aAdd( aTag, "_CPROD"	)
					//					aAdd( aTag, "_XPROD"	)
					//					LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DET:_PROD, aTag, @lOk, "AND")
					//				EndIf
					//			ElseIf	 ( lOk := ValType( XmlChildEx( oXml:_NFEPROC:_NFE:_INFNFE, "_DET") ) == "A" )
					//				For nIt := 1 To Len( oXml:_NFEPROC:_NFE:_INFNFE:_DET )
					//					aTag := {}
					//					aAdd( aTag, "_PROD" )
					//					LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DET[nIt], aTag, @lOk, "AND")
					//					If lOk
					//						aTag := {}
					//						aAdd( aTag, "_QCOM" )
					//						aAdd( aTag, "_VUNCOM" )
					//						aAdd( aTag, "_CPROD" )
					//						aAdd( aTag, "_XPROD" )
					//						LFTagVld( oXml:_NFEPROC:_NFE:_INFNFE:_DET[nIt]:_PROD, aTag, @lOk, "AND")
					//					EndIf
					//					If !lOk
					//						Exit
					//					EndIf
					//				Next nIt
					//			EndIf
					//		EndIf
					//	EndIf
				EndIf
			EndIf
			If lOk
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//  Array private com os xmls
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd(aXml, { 	cImportar + aArq[nX,1],; 	// 1 Pasta + Arquivo
				oXml,;					// 2 Objeto XML
				c_cXml,;					// 3 String XML
				cTipo,; 				// 4 Tipo de arquivo (CTE ou NFE)
				cVersao;
					} )				// 5 Versao do arquivo XML
			Else
				aAdd(aLog, "Arquivo: " + aArq[nX,1])
				aAdd(aLog, "Problema com o arquivo XML. Verifique:")
				aAdd(aLog, "- Estrutura do arquivo XML.")
				aAdd(aLog, "- Documento cancelado ou inutilizado.")
				aAdd(aLog, "- Versao do arquivo nao suportada por esse importador. Suporte CT-e/NF-e até: " + CCTVERSAO +"/"+ CNFVERSAO)
				aAdd(aLog, "- ID:13001")
				f006GrvLog( 'A', '', '', '', '', cTipo, '', c_cXml, aArq[nX,1], aLog )
			EndIf
		EndIf
	Next
	if Len(aXml) > 0
		// Incluir
		if aScan( aXml, {|x| x[4] = "CTE"} ) == 0 //CTE Ausente na lista
			LFNfeImp(aXml,lAuto)
		elseIf aScan( aXml, {|x| x[4] = "NFE"} ) == 0 //NFE Ausente na lista
			//	LFCteImp(aXml)
		else//Há NFE e CTE na lista
			//------------------------------
			// Separa os arquivos NFE e CTE
			//------------------------------
			for nI := 1 to len(aXml)
				if upper(aXml[nI,4]) == "NFE"
					aAdd( aNfe, aXml[nI] )
				endIf
				//if aXml[nI,4] == "CTE"
				//	aAdd( aCte, aXml[nI] )
				//endIf
			next nI
			//--------------------------------------------
			// Armazena os Logs para cada um dos arquivos
			//--------------------------------------------
			//LFCteImp(aCte)
		endIf
	endIf
Return(cMsgMT)


Static Function GetSupl(_cCnpj)
	local aArea		:= GetArea()
	Local aRet:= array(0,4)
	SA2->( dbSetOrder(3) ) // A2_FILIAL + A2_CGC
	If SA2->( dbSeek(xFilial("SA2") + _cCnpj ))
		aRet:={SA2->A2_COD,SA2->A2_LOJA,SA2->A2_EST}
	endif
	restarea(aArea)
return(aRet)

Static Function eDocExist(_cDoc,_cSerie,_cCodFor,_cLojFor,lOutInvc)
	local aArea		:= GetArea()
	Local lRet 			:= .F.
	Local cVarSeek 		:= ''
	Default _cDoc		:= ''
	Default _cSerie		:= ''
	Default _cCodFor	:= ''
	Default _cLojFor	:= ''
	Default lIn_Doc 	:= .T.

	cVarSeek 			:= _cDoc + _cSerie + _cCodFor + _cLojFor
	IF lIn_Doc .and. !(Empty(cVarSeek))
		SF1->( dbSetOrder(1) ) // F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO
		lRet:=(SF1->( dbSeek(xFilial("SF1") + cVarSeek )))
	endif
	restarea(aArea)
Return(lRet)


Static Function LFNfeImp(aXml,lAuto)
	local _aBrowse := {} as Array
	local oInfP
	local oIden
	local oEmit
	local oDest
	local oItNf
	local oDestPfPj
	local oTrans
	local oTransporta
	local nI			:= 0
	local nIt			:= 0
	local nDoc			:= 0
	local nQtdVol		:= 0
	local nPICM			:= 0
	local nMostraTela	:= 0
	local nPesoL		:= 0
	local nPesoB		:= 0
	local aCab		:= {}
	local aItem		:= {}
	local aItens	:= {}
	//local aPedido	:= {}
	//local aItemAux	:= {}
	local aLog		:= {}
//	local aIdxLog	:= {}
	local aNotFMsg	:= {}
	local aMsg		:= {}
	local aConChv	:= {}
	local aVolumes	:= {}
	local cTipoNf	:= "N"
	local cTesOri	:= ""
	local cTesDev	:= ""
	//local cNfOri	:= ""
	//local cNfSerOri := ""
	//local cNfIteOri := ""
	local cQuery    := ""
	//	local cQryTmp	:= GetNextAlias()
	//local cTab		:= ""
	//local cTexto		:= ""
	local cCodFor 	:= ""
	local cLojFor 	:= ""
	local cEstFor	:= ""
	local cDoc		:= ""
	local cSerie		:= ""
	local cChvNfe	:= ""
	local cUmNfe		:= ""
	local cCnpj		:= ""
	//local cPedido	:= ""
	//	local cItem		:= ""
	local cModFrete	:= ""
	local cEspXML	:= ""
	local cPesoL	:= ""
	local cPesoB	:= ""
	local cTransPfPj:= ""
	local cTranspCod:= ""
//	local lNfe		:= .F.
	local lFornec	:= .F.
//	local lIncEsp 	:= .T.
	local lSimula	:= .F.   // ASSIS TROCA AQUI (era .f.)
	local lOk,lInverte := .F. as logical
	local lIncluiPC		:= .F.	// Determina se ira incluir os dados do PC no MATA140
	//local lOld			:= .F.  // Retorna os PC mais antigos
//	local lExistBlock	:= ExistBlock("F006NXML") 				// Ponto entrada para gravar o documento utilizando reclock
	//local lPcNotFound	:= .F. //Gregory A. 2017-01-13 - Verifica se o pedido a buscado foi encontrado.
	local dDtEmis	:= CToD("//")
	local xVols	   //-- Gregory 2016-10-25 - Array de volumes no frete da transportadora
	local nNfRef
	Local bOk       := {|| _nOpca:=1, _lRetorno := SXSF_036(), oDlgF:End() } as Array
	Local bCancel   := {|| _nOpca:=0, oDlgF:End() } as Array
	Local aBotoes   := {} as Array
	Local _cArqEmp  := "" as String
	Private aA2CGC  := {}
// 
// //-- Verifica se o servidor esta ativo responsavel pela consulta na SEFAZ
// If lConChv
// 	lConChv := F006IsRead()
// EndIf
// 		
	If !lAuto
		ProcRegua( Len(aXml) )
	EndIf
	For nDoc := 1 To Len( aXml )
		If !lAuto
			IncProc()
		EndIf
		lOk 	:= .F.
		aMsg 	:= {}
		aNotFMsg := {}
		aCab 	:= {}
		aItens	:= {}
		//aIdxLog	:=	{}
		aAdd(aLog, { 	.F.	,;							// 1 Gera Log
		.T.	,;							// 1 TudoOk
		aXml[nDoc,01],;	    // 2 Arquivo
		{}	})							// 3 Array --> Mensagens de erro
		//-------------------------------
		//  Dados documento
		//-------------------------------
		lObjOk := .t.
		if	valType(aXml[nDoc,02]) == "O"
			if	valType(aXml[nDoc,02]:_NFEPROC:_PROTNFE:_INFPROT) == "O"
				oInfP := aXml[nDoc,02]:_NFEPROC:_PROTNFE:_INFPROT
				oIden := aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_IDE
				oDest := aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_DEST
				oEmit := aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_EMIT
				oItNf := IIf( ValType(aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_DET) == "O", {aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_DET}, aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_DET )
				oTrans:= aXml[nDoc,02]:_NFEPROC:_NFE:_INFNFE:_TRANSP  // -- Gregory 08/04/2016
			else
				lObjOk := .f.
			endIf
		else
			lObjOk := .f.
		endIf
		if !lObjOk
			aLog := {}
			aAdd(aLog, "Arquivo: " + aXml[nDoc,01])
			aAdd(aLog, "Problema com o arquivo XML. Verifique:")
			aAdd(aLog, "- Estrutura do arquivo XML.")
			aAdd(aLog, "- ID:14001")
			f006GrvLog( 'J', '', '', '', '', aXml[nDoc,4], '', aXml[nDoc,03], aXml[nDoc,01], aLog )
			loop
		endIf
		//-- Armazena o Destinatário como PF ou PJ
		LFTagVld( oDest, {"_CNPJ"}, @lOk, "AND")
		oDestPfPj := Iif( lOk, oDest:_CNPJ, oDest:_CPF )
		cDoc	:= StrZero(Val(oIden:_NNF:TEXT), Len(SF1->F1_DOC))
		cSerie	:= StrZero(Val(oIden:_SERIE:TEXT), Len(SF1->F1_SERIE))
		cChvNfe	:= PadR(oInfP:_CHNFE:TEXT, Len(SF1->F1_CHVNFE))
		//----------------------------------------------------------
		// Validar a chave da NFe
		//----------------------------------------------------------
		If Len(AllTrim(cChvNfe)) > 0 .And. Len(AllTrim(cChvNfe)) < 44
			aAdd(aMsg, "A chave informada e menor que o permitido e impossibilita a consulta na Sefaz.")
			aLog[Len(aLog),1] := .T. //Gera Log
			aLog[Len(aLog),2] := .F. // Tudo ok
			aLog[Len(aLog),4] := aMsg
			f006GrvLog( 'B', cDoc, cSerie, '', '', aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
			Loop
		Else
			If lConChv
				aConChv := F006NfeSef(cChvNfe)
				If !aConChv[1] //Se falso, gera log
					aLog[Len(aLog),1] := !aConChv[1] // Gera Log
					aLog[Len(aLog),2] := aConChv[1] // Tudo ok
					aLog[Len(aLog),4] := aConChv[2] //Array msg
					aMsg := aConChv[2] //Array msg
					f006GrvLog( 'B', cDoc, cSerie, '', '', aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
					Loop
				EndIf
			EndIf
		EndIf

//			|------------------------------------------|
//			| Validacao de NF-e Devolucao              |
//			|------------------------------------------|
		If ( lOk := oIden:_FINNFE:TEXT == "4" )
			LFTagVld( oIden, {"_NFREF"}, @lOk, "AND")
			lFornec   := .T.
			cTipoNf   := "D"
		EndIf
		//-- Array Notas referenciadas
		aNfRef  := {}
		aPrdDev := {}
		If lOk
			if	ValType( oIden:_NFREF ) = 'O'
				oNfRef := { oIden:_NFREF }
			elseIf ValType( oIden:_NFREF ) = 'A'
				oNfRef := oIden:_NFREF
			endIf
			If lOk
				cMsgRef := ''
				cQueryC := ''
				for nNfRef := 1 to len(oNfRef)
					LFTagVld( oNfRef[nNfRef], {"_REFNFE"}, @lOk, "AND")
					if	lOk
						cQueryC := "    AND F2_CHVNFE  =  '" + oNfRef[nNfRef]:_REFNFE:TEXT + "' "
						cMsgRef := "A Chave " + oNfRef[nNfRef]:_REFNFE:TEXT + " de NF de Origem não foi encontrada."
					else
						LFTagVld( oNfRef[nNfRef], {"_REFNF"}, @lOk, "AND")
						if	lOk
							oRefNf := oNfRef[nNfRef]:_REFNF
							aTag := {}
							aAdd( aTag , '_CUF' )
							aAdd( aTag , '_AAMM' )
							aAdd( aTag , '_CNPJ' )
							aAdd( aTag , '_MOD' )
							aAdd( aTag , '_SERIE' )
							aAdd( aTag , '_NNF' )
							LFTagVld( oRefNf, aTag, @lOk, "AND")
							if	lOk
								cSerOrig := strZero(val(oRefNf:_SERIE:TEXT),3)
								cDocOrig := strZero(val(oRefNf:_NNF:TEXT),9)
								cQueryC  := "    AND F2_DOC    =  '" + cDocOrig + "' "
								cQueryC  += "    AND F2_SERIE  =  '" + cSerOrig + "' "
								cMsgRef  := "O Documento: " + cDocOrig+'/'+cSerOrig + " de NF de Origem não foi encontrada."
							endIf
						endIf
						if	!lOk
							aAdd(aMsg, "Sem NF-e Origem Referenciadas")
							aLog[Len(aLog),1] := .T. //Gera Log
							aLog[Len(aLog),2] := .F. //Tudo Ok
							aLog[Len(aLog),4] := aMsg
							f006GrvLog( 'B', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
							Loop
						endIf
					endIf
					if	lOk
						cQuery := " SELECT F2_CHVNFE, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, F2_EST "
						cQuery += "   FROM " + RetSqlName("SF2")
						cQuery += "  WHERE F2_FILIAL  =  '" + xFilial("SF2") + "' "
						if	!empty(cCodFor) .and. !empty(cLojFor)
							cQuery += "    AND F2_CLIENTE =  '" + cCodFor + "' "
							cQuery += "    AND F2_LOJA    =  '" + cLojFor + "' "
						endIf
						cQuery += cQueryC	//-- Query Complementar, conforme XML
						cQuery += "	   AND D_E_L_E_T_ <> '*'"
						cQuery := ChangeQuery( cQuery )
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPF2",.F.,.T.)
						TMPF2->( dbGoTop() )
						If TMPF2->( !Eof() )
							aAdd( aNfRef, { TMPF2->F2_DOC, TMPF2->F2_SERIE, TMPF2->F2_CLIENTE, TMPF2->F2_LOJA, TMPF2->F2_EST, TMPF2->F2_CHVNFE } )
						Else
							aAdd(aMsg, cMsgRef)
							aLog[Len(aLog),1] := .T. //Gera Log
							aLog[Len(aLog),2] := .F. //Tudo Ok
							aLog[Len(aLog),4] := aMsg
							TMPF2->( dbCloseArea() )
							f006GrvLog( 'B', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
							Loop
						EndIf
						TMPF2->( dbCloseArea() )
					endIf	//-- lOk
				next nNfRef
			EndIf
		EndIf
		//----------------------------------------------------------
		// Verifica o destinatario
		//----------------------------------------------------------
		If AllTrim(oDestPfPj:TEXT) <> AllTrim(aSM0[1])
			If LFGrpEmp( {oDestPfPj:TEXT} )
				aAdd(aMsg, "Verifique, se esta logado na filial correta.")
				aAdd(aMsg, "CNPJ Documento: " + oDestPfPj:TEXT)
				aAdd(aMsg, "CNPJ Posicionado: " + AllTrim(aSM0[1]))
//		    		MsgAlert(aMsg[1] + CRLF + aMsg[2] + CRLF + aMsg[3] , "Comparação CNPJ XML com da Empresa do AccountID")	
				aLog[Len(aLog),1] := .T. //Gera Log
				aLog[Len(aLog),2] := .F. // Tudo ok
				aLog[Len(aLog),4] := aMsg
				f006GrvLog( 'A', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
				Loop
			Else
				aAdd(aMsg, "Destinatário inválido! Este documento não pertence a você.")
				aAdd(aMsg, "CNPJ: " + oDestPfPj:TEXT)
				aLog[Len(aLog),1] := .T. //Gera Log
				aLog[Len(aLog),2] := .F. // Tudo ok
				aLog[Len(aLog),4] := aMsg
				f006GrvLog( 'A', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
				Loop
			EndIf
		EndIf
		//---------------------------------
		//  Verifica o Fornecedor
		//---------------------------------
		LFTagVld( oEmit, {"_CNPJ"}, @lOk, "AND")
		oEmitPfPj := Iif( lOk, oEmit:_CNPJ, oEmit:_CPF )
		cCnpj := oEmitPfPj:TEXT
		aA2CGC:= oEmitPfPj:TEXT
		//-- Preenche os dados do fornecedor para NF tipo Normal
		If cTipoNf == "N"
			SA2->( dbSetOrder(3) ) // A2_FILIAL + A2_CGC
			If SA2->( dbSeek(xFilial("SA2") + cCnpj ))
				If !Empty(cForLoj)
					If (SA2->A2_COD + SA2->A2_LOJA) != cForLoj
						Loop
					EndIf
				EndIf
				cCodFor := SA2->A2_COD
				cLojFor := SA2->A2_LOJA
				cEstFor := SA2->A2_EST
				lFornec := .T.
			Else
				aAdd(aMsg, "Fornecedor nao Cadastrado.")
				aAdd(aMsg, "CNPJ: " + cCnpj)
				aAdd(aMsg, "Nome: " + oEmit:_xNOME:TEXT)
				aLog[Len(aLog),1] := .T. //Gera Log
				aLog[Len(aLog),2] := .F. // Tudo ok
				aLog[Len(aLog),4] := aMsg
				f006GrvLog( 'C', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
				Loop
			EndIf
		ElseIf cTipoNf = "D"
			SA1->( dbSetOrder(3) ) // A1_FILIAL + A1_CGC
			If SA1->( dbSeek(xFilial("SA1") + cCnpj ))
				cCodFor := SA1->A1_COD
				cLojFor := SA1->A1_LOJA
				cEstFor := SA1->A1_EST
				lFornec := .T.
			Else
				aAdd(aMsg, "Cliente nao Cadastrado.")
				aAdd(aMsg, "CNPJ: " + cCnpj)
				aAdd(aMsg, "Nome: " + oEmit:_xNOME:TEXT)
				aLog[Len(aLog),1] := .T. //Gera Log
				aLog[Len(aLog),2] := .F. // Tudo ok
				aLog[Len(aLog),4] := aMsg
				f006GrvLog( 'C', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
				Loop
			EndIf
		EndIf
		//----------------------------------------------------------
		// Verifica a tabela IBGE qual o estado correspondente
		//----------------------------------------------------------
		If Empty( Estado( Val(oIden:_CUF:TEXT) )[1] )
			aAdd(aMsg, "Codigo Estado invalido.")
			aAdd(aMsg, "Codigo: " + oIden:_CUF:TEXT)
			aLog[Len(aLog),1] := .T. //Gera Log
			aLog[Len(aLog),2] := .F. // Tudo ok
			aLog[Len(aLog),4] := aMsg
			f006GrvLog( 'J', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
			Loop
		EndIf
		//-------------------------------------------------------------------------------
		// Pesquisa a Nota no sistema afim de verificar se ja esta cadastrada.
		//-------------------------------------------------------------------------------
		SF1->( dbSetOrder(1) ) // F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO
		If SF1->( dbSeek(xFilial("SF1") + cDoc + cSerie + cCodFor + cLojFor ))
			aAdd(aMsg, "Nota Fiscal ja existente.")
			aAdd(aMsg, "Numero: " + cDoc)
			aAdd(aMsg, "Serie: " + cSerie)
			aAdd(aMsg, "Fornecedor: " + cCodFor)
			aAdd(aMsg, "Loja: " + cLojFor)
			aLog[Len(aLog),1] := .T. //Gera Log
			aLog[Len(aLog),2] := .F. // Tudo ok
			aLog[Len(aLog),4] := aMsg
			f006GrvLog( 'D', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
			Loop
		EndIf
		//-----------------------------------------------------------
		// Data de Emissão da Nota Fiscal.  Formato:AAAA-MM-DD.
		//                                          1234567890
		//                                                   1
		//-----------------------------------------------------------
		If aXml[nDoc,05] < '3.10' //"3.10"
			dDtEmis := CtoD( Substr(oIden:_DEMI:TEXT,9,2) + "/" + Substr(oIden:_DEMI:TEXT,6,2) + "/" + Substr(oIden:_DEMI:TEXT,1,4) )
		Else
			dDtEmis := CtoD( Substr(oIden:_DHEMI:TEXT,9,2) + "/" + Substr(oIden:_DHEMI:TEXT,6,2) + "/" + Substr(oIden:_DHEMI:TEXT,1,4) )
		EndIf
		//------------------------------------------------------------
		// Verificação Mod. de Transp. - Gregory Araujo - 08/04/2016
		//------------------------------------------------------------
		Do Case
		Case Val(oTrans:_MODFRETE:TEXT) = 0
			cModFrete := "C"
		Case Val(oTrans:_MODFRETE:TEXT) = 1
			cModFrete := "F"
		Case Val(oTrans:_MODFRETE:TEXT) = 2
			cModFrete := "S"
		Case Val(oTrans:_MODFRETE:TEXT) = 9
			cModFrete := "T"
		Otherwise
		EndCase
		//------------------------------------------------------------
		// Verificação de Volume   -- Gregory Araujo -- 25/10/2016
		//------------------------------------------------------------
		LFTagVld( oTrans, {"_VOL"}, @lOk, "AND")
		If lOk
			aVolumes	:= {}
			xVols := XmlChildEx(oTrans, "_VOL")
			If Valtype(xVols) == "A"
				For nI := 1 To Len(xVols)
					If nI < 5 //Popula camo de quantidade e espécie apenas até 4 (padrão prothues)
						LFTagVld( xVols[NI], {"_QVOL"}, @lOk, "AND")
						If lOK
							nQtdVol := Val(xVols[nI]:_QVOL:TEXT)
						Else
							nQtdVol := 0
						Endif
						LFTagVld( xVols[NI], {"_ESP"}, @lOk, "AND")
						If lOK
							cEspXML := xVols[nI]:_ESP:TEXT
						Else
							cEspXML := ""
						EndIf
						if	!(empty(cEspXML)) .and. !(empty(nQtdVol))
							aAdd(aVolumes, {nQtdVol, cEspXML})
						endIf
					EndIf //nI < 5
					LFTagVld( xVols[NI], {"_PESOL"}, @lOk, "AND")
					If lOK
						nPesoL += Val(xVols[nI]:_PESOL:TEXT)
					Else
						nPesoL += 0
					EndIf
					LFTagVld( xVols[NI], {"_PESOB"}, @lOk, "AND")
					If lOK
						nPesoB += Val(xVols[nI]:_PESOB:TEXT)
					Else
						nPesoB += 0
					EndIf
				Next nI
			Else
				LFTagVld( xVols, {"_QVOL"}, @lOk, "AND")
				If lOK
					nQtdVol	:= Val(xVols:_QVOL:TEXT)
				Else
					nQtdVol := 0
				EndIf
				LFTagVld( xVols, {"_ESP"}, @lOk, "AND")
				If lOK
					cEspXML	:= xVols:_ESP:TEXT
				Else
					cEspXML := ""
				Endif
				if	!(empty(cEspXML)) .and. !(empty(nQtdVol))
					aAdd(aVolumes, {nQtdVol, cEspXML})
				endIf
				LFTagVld( xVols, {"_PESOL"}, @lOk, "AND")
				If lOK
					nPesoL += Val(xVols:_PESOL:TEXT)
				Else
					nPesoL += 0
				EndIf
				LFTagVld( xVols, {"_PESOB"}, @lOk, "AND")
				If lOK
					nPesoB += Val(xVols:_PESOB:TEXT)
				Else
					nPesoB += 0
				EndIf
			Endif
			cPesoL := cValToChar(nPesoL)
			cPesoB := cValToChar(nPesoB)
		EndIf // lOk
		//-------------------------------------------------------------
		// Verificação de Transportadora - Gregory A. - 08/04/2016
		//-------------------------------------------------------------
		LFTagVld( oTrans, {"_TRANSPORTA"}, @lOk, "AND")
		If lOk
			oTransporta := oTrans:_TRANSPORTA
			//-- Gregry A. 25/10/2016
			//------------------------------------------------------------------------------
			// Aqui ira verificar se o transportador possui cpf ou cnpj informado no XML.
			//------------------------------------------------------------------------------
			LFTagVld( oTransporta, {"_CPF"}, @lOk, "AND")
			If lOk
				cTransPfPj := oTransporta:_CPF:TEXT
			Else
				LFTagVld( oTransporta, {"_CNPJ"}, @lOk, "AND")
				If lOk
					cTransPfPj := oTransporta:_CNPJ:TEXT
				EndIf
			EndIf
			If lOk
				dbSelectArea("SA4")
				dbSetOrder(3)
				dbSeek(xFilial("SA4") + cTransPfPj )
				cTranspCod := SA4->A4_COD
			EndIf
		EndIf //Contém transportadora

		aItOrigem := {}
		aItensNF  := {}
		for nIt := 1 to len(oItNf)
			aTag := {}
			aAdd( aTag, "_ICMS" )
			LFTagVld( oItNf[nIt]:_IMPOSTO, aTag, @lOk, "AND")
			nPICM    := 0 // Aliquota ICMS
			cOrigem  := '' // Origem Produto - XML
			cProdXml := padR( oItNf[nIt]:_PROD:_CPROD:TEXT , TamSX3("A5_CODPRF")[1] )
			if lOk
				//----------------------------------------------------------------------
				// Verifica as tags de ICMS e adiciona o valor conforme o cód. correto
				//----------------------------------------------------------------------
				aTag := {}
				aAdd( aTag, "_ICMS00" )
				aAdd( aTag, "_ICMS10" )
				aAdd( aTag, "_ICMS20" )
				aAdd( aTag, "_ICMS30" )
				aAdd( aTag, "_ICMS40" )
				aAdd( aTag, "_ICMS51" )
				aAdd( aTag, "_ICMS60" )
				aAdd( aTag, "_ICMS70" )
				aAdd( aTag, "_ICMS90" )
				LFTagVld( oItNf[nIt]:_IMPOSTO:_ICMS, aTag, @lOk, "OR")
				if lOk
					if		valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS00") )      == "O" .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS00,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS00:_ORIG:TEXT
					elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS10") ) == "O" .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS10,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS10:_ORIG:TEXT
					elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS20") ) == "O"  .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS20,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS20:_ORIG:TEXT
					elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS30") ) == "O"   .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS30,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS30:_ORIG:TEXT
					elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS40") ) == "O"  .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS40,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS40:_ORIG:TEXT
					elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS51") ) == "O"  .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS51,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS51:_ORIG:TEXT
					elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS60" ) ) == "O"  .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS60,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS60:_ORIG:TEXT
					elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS70") ) == "O"  .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS70,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS70:_ORIG:TEXT
					elseIf	valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS90") ) == "O" .and.;
							valType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS90,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS90:_ORIG:TEXT
					endIf
				endIf
				aAdd( aItOrigem, {cProdXml, cOrigem} )
			else
				aAdd( aItOrigem, {cProdXml, ''} )
			endIf
			aadd(aItensNF,cProdXml)
		next nIt

		//Apresenta tela para confirmar a vinculação referencia x produto (Carlos Galimberti - 26/06/23)
		//Tag,@_aBrowse,cFornece,cProd
		SA5FIL(aTag,@_aBrowse,cCodFor,cForLoj,aItensNF,@_cArqEmp,aA2CGC,cCnpj)

		cMarca := GetMark( .F., "TRBENT", "A5_OK" ) // Define a marca para o campo
		cEnt   := "Vinculo de Referencia (Fornecedor) x Produto "
		cFProd := SPACE(15)
		Aadd(aBotoes,{"altera",{|| IncSA5(TRBENT->A5_CODPRF,cCodFor,cLojFor) },"","Vincular"})

		Define MsDialog oDlgF Title cEnt + " ( NF: "+ cDoc +"/" + cSerie +" )" From C(001),C(001) To C(300),C(600) Pixel

		//@ 2.5,002 SAY OemToAnsi("Selecione o "+ cEnt +" que deseja utilizar")

		oSayV:= TSay():New(042,002,{||"Fornecedor: "+Posicione("SA2",1,xFilial("SA2")+cCodFor+cLojFor,"A2_NREDUZ") },oDlgF,,,,,,.T.,,,200,20)
		//oGetV:= TGet():New(042,200, { | u | If( PCount() == 0, cFProd, cFProd := u ) },oDlgF,060, 010, "@!",{|u| SB1FIL(cFProd),oBrwTrb:oBrowse:Refresh()  }, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,"SB1","cFProd",,,,.T.,.F.)


		oBrwTrb := MsSelect():New("TRBENT", "A5_OK" ,"",_aBrowse,@lInverte,@cMarca,{062,001,190,380})
		oBrwTrb:bMark := { || /*SXSF_036( cMarca )*/ }
		Eval(oBrwTrb:oBrowse:bGoTop)
		oBrwTrb:oBrowse:Refresh()

		Activate MsDialog oDlgF On Init ( EnchoiceBar( oDlgF, bOk, bCancel,,aBotoes) ) Centered Valid _lRetorno

		TRBENT->( DbGotop() )



		//-------------------------------------------------------------
		// Programa Pre-Nota = MATA140.
		// Montagem Cabecalho Nota Fiscal de Entrada a Classificar.
		//-------------------------------------------------------------
		aAdd(aCab,{"F1_TIPO"		,cTipoNf	,NIL})
		aAdd(aCab,{"F1_DOC"			,cDoc		,NIL})
		aAdd(aCab,{"F1_SERIE"		,cSerie		,NIL})
		aAdd(aCab,{"F1_EMISSAO"		,dDtEmis	,NIL})
		aAdd(aCab,{"F1_FORNECE"		,cCodFor	,NIL})
		aAdd(aCab,{"F1_LOJA"		,cLojFor	,NIL})
		aAdd(aCab,{"F1_ESPECIE"		,"SPED"		,NIL})
		aAdd(aCab,{"F1_DTDIGIT"		,dDataBase	,NIL})
		aAdd(aCab,{"F1_EST"			,cEstFor	,NIL})
		aAdd(aCab,{"F1_NFELETR"		,cDoc		,NIL})
		aAdd(aCab,{"F1_EMINFE"		,dDtEmis	,NIL})
		aAdd(aCab,{"F1_CHVNFE"		,cChvNfe	,NIL})
		aAdd(aCab,{"F1_TPFRETE"		,cModFrete	,NIL}) //-- Gregory A. - Atualização 08/04/2016
		aAdd(aCab,{"F1_TRANSP"		,cTranspCod	,NIL}) //-- Gregory A. - Atualização 08/04/2016
		// -- Gregory A. - 26/10/2016 - Atualização para contemplar diversos volumes
		if	!(empty(aVolumes))
			For nI := 1 To Len(aVolumes)
				aAdd(aCab,{"F1_VOLUME"+cValToChar(nI)		,aVolumes[nI][1]		,NIL}) //-- Gregory A. - Atualização 08/04/2016
				aAdd(aCab,{"F1_ESPECI"+cValToChar(nI)		,aVolumes[nI][2]	    ,NIL}) //-- Gregory A. - Atualização 08/04/2016
			Next nI
		endIf
		aAdd(aCab,{"F1_PESOL"		,Val(cPesoL)		,NIL}) //-- Gregory A. - Atualização 08/04/2016
		aAdd(aCab,{"F1_PLIQUI"		,Val(cPesoL)		,NIL}) //-- Gregory A. - Atualização 08/04/2016
		aAdd(aCab,{"F1_PBRUTO"		,Val(cPesoB)		,NIL}) //-- Gregory A. - Atualização 08/04/2016
		aUsado	:= {}
		aMsgAmarr := {}
		For nIt := 1 To Len(oItNf)
			aItem	:= {}
			aTag := {}
			aAdd( aTag, "_ICMS" )
			LFTagVld( oItNf[nIt]:_IMPOSTO, aTag, @lOk, "AND")
			cOrigem := '' // Origem Produto - XML
			if lOk
				//----------------------------------------------------------------------
				// Verifica as tags de ICMS e adiciona o valor conforme o cód. correto
				//----------------------------------------------------------------------
				aTag := {}
				aAdd( aTag, "_ICMS00" )
				aAdd( aTag, "_ICMS10" )
				aAdd( aTag, "_ICMS20" )
				aAdd( aTag, "_ICMS30" )
				aAdd( aTag, "_ICMS40" )
				aAdd( aTag, "_ICMS51" )
				aAdd( aTag, "_ICMS60" )
				aAdd( aTag, "_ICMS70" )
				aAdd( aTag, "_ICMS90" )
				LFTagVld( oItNf[nIt]:_IMPOSTO:_ICMS, aTag, @lOk, "OR")
				nPICM   := 0 // Aliquota ICMS
				cOrigem := '' // Origem Produto - XML
				If lOk
					If		ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS00") )      == "O" .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS00,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS00:_ORIG:TEXT
					ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS10") ) == "O" .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS10,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS10:_ORIG:TEXT
					ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS20") ) == "O"  .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS20,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS20:_ORIG:TEXT
					ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS30") ) == "O"   .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS30,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS30:_ORIG:TEXT
					ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS40") ) == "O"  .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS40,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS40:_ORIG:TEXT
					ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS51") ) == "O"  .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS51,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS51:_ORIG:TEXT
					ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS60" ) ) == "O"  .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS60,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS60:_ORIG:TEXT
					ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS70") ) == "O"  .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS70,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS70:_ORIG:TEXT
					ElseIf	ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS, "_ICMS90") ) == "O" .And.;
							ValType( XmlChildEx( oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS90,"_ORIG") ) == "O"
						cOrigem := oItNf[nIt]:_IMPOSTO:_ICMS:_ICMS90:_ORIG:TEXT
					EndIf
				EndIf
			EndIf
			nPICM:=0 // Aliquota ICMS //-- Em 04/2018 - Lucas informou que para a Afec não é necessário
			aTag := {}
			LFTagVld( oItNf[nIt]:_PROD, {"_CEAN"}, @lOk, "AND" )
			if	lOk
				cCodEan := padR( oItNf[nIt]:_PROD:_CEAN:TEXT , TamSX3("B1_CODBAR")[1] )
			else
				cCodEan := ''
			endIf
			nQuant	:= Val(oItNf[nIt]:_PROD:_QCOM:TEXT)
			nVUnit	:= Val(oItNf[nIt]:_PROD:_VUNCOM:TEXT)
			cProduto := padR( oItNf[nIt]:_PROD:_CPROD:TEXT , tamSX3("A5_CODPRF")[1] )

			DBSelectArea("SA5")
			DBSetOrder(13)
			IF dbSeek( xFilial("SA5") + cProduto )
				cProduto := SA5->A5_PRODUTO
			ELSE
				cProduto := "N/A"
			ENDIF
			cPrdDes:=oItNf[nIt]:_PROD:_XPROD:TEXT
			cAccIDRet:= U_GetAcnID('It:'+strzero(nIt,2)+'-'+cPrdDes,cAccIDRet)
// 			aProduto := PegaAcID('It:'+strzero(nIt,2)+'-'+oItNf[nIt]:_PROD:_XPROD:TEXT,cAccIDRet,cProduto) /// chamar rotina para informar o produto e o ID  JA VOLTO ESTOU AQUI
// 			cAccIDRet:= aProduto[6]
			cUmNfe	 := '1'
			//-- Verifica se Produto está Bloqueado
			SB1->( dbSeek(xFilial("SB1") + cProduto ) )
			if	SB1->B1_MSBLQL = '1'
				aAdd(aMsg, "Produto Bloqueado para uso!.")
				aAdd(aMsg, "Produto " + cProduto+'-'+cPrdDes)
				aLog[Len(aLog),1] := .T.
				aLog[Len(aLog),2] := .F.
				aLog[Len(aLog),4] := aMsg
				f006GrvLog( 'G', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
				Loop
			endIf
			SB1->( dbSeek(xFilial("SB1") + cProduto ) )
			//-- Se não for devolução de Vendas
			if	empty(SB1->B1_CODBAR) .and. !empty(cCodEan) .and. cTipoNf = 'N'
				recLock('SB1',.f.)
				SB1->B1_CODBAR := cCodEan
				msUnLock()
			endIf
			if	!empty(cTesOri)
				cTesDev := posicione('SF4',1,xFilial('SF4')+cTesOri,'F4_TESDV')
			endIf
			//----------------------------------------------------------------------
			//                           ATENCAO
			// Ao incluir mais itens no array aItem, eh. necessario alterar
			// os DEFINE no inicio do fonte referente aos campos D1_PEDIDO,
			// D1_ITEMPC, D1_QUANT,  D1_VUNIT.
			//----------------------------------------------------------------------
			aAdd(aItem,{"D1_COD"		,SB1->B1_COD		,NIL})
			aAdd(aItem,{"D1_UM"			,SB1->B1_UM			,NIL})
			aAdd(aItem,{"D1_FORNECE"	,cCodFor			,NIL})
			aAdd(aItem,{"D1_LOJA"	   	,cLojFor			,NIL})
			aAdd(aItem,{"D1_DOC"		,cDoc				,NIL})
			aAdd(aItem,{"D1_SERIE"		,cSerie				,NIL})
			aAdd(aItem,{"D1_EMISSAO"	,dDtEmis			,NIL})
			aAdd(aItem,{"D1_DTDIGIT"	,dDataBase			,NIL})
			aAdd(aItem,{"D1_TIPO"    	,cTipoNf			,NIL})
			aadd(aItem,{"D1_EC10D"		,cAccIDRet			,Nil})
			// aAdd(aItem,{"D1_NFORI"   	,cNfOri				,NIL})
			// aAdd(aItem,{"D1_SERIORI" 	,cNfSerOri			,NIL})
//				aAdd(aItem,{"D1_ITEMORI" 	,cNfIteOri			,NIL})				
			if	!empty(cTesDev)
//					aAdd(aItem,{"D1_TESACLA"   	,cTesDev			,NIL})	
			endIf
			//aAdd(aItem,{"D1_PEDIDO"		,""					,NIL})
			//aAdd(aItem,{"D1_ITEMPC"		,""					,NIL})
			//----------------------------------------------------------------------
			// Aqui ira considerar o campo D1_QUANT quando o campo A5_UMNFE nao
			// considerar os campos D1_SEGUM e D1_QTSEGUM para conversao de qtd
			//----------------------------------------------------------------------
			If cUmNfe <> "2"
				aAdd(aItem,{"D1_QUANT"	,0		   		 	,NIL})
				nPosQtde 	:= aScan( aItem, {|x| x[1] = "D1_QUANT"} )
			Else
				aAdd(aItem,{"D1_SEGUM"	,SB1->B1_SEGUM		,NIL})
				aAdd(aItem,{"D1_QTSEGUM",0		   		 	,NIL})
				nPosQtde 	:= aScan( aItem, {|x| x[1] = "D1_QTSEGUM"} )
			EndIf
//				aAdd(aItem,{"D1_PICM"		,nPICM	 			,NIL})
			aAdd(aItem,{"D1_VUNIT"		,0		         	,NIL})
			aAdd(aItem,{"D1_TOTAL"		,0		         	,NIL})
			nPosD1_VUNIT	:= aScan( aItem, {|x| x[1] = "D1_VUNIT"} )
			nPosD1_TOTAL	:= aScan( aItem, {|x| x[1] = "D1_TOTAL"} )
			LFTagVld( oItNf[nIt]:_PROD, {"_XPED"}, @lOk, "AND" )

			lIncluiPC := .F.
			aItem[( nPosQtde)][2] 	 := nQuant
			aItem[( nPosD1_VUNIT)][2] := nVUnit
			aItem[( nPosD1_TOTAL)][2] := ( nQuant * nVUnit )
			aAdd(aItens, aClone( aItem ) )
		Next nIt
		if	len(aMsgAmarr) > 0
			f006GrvLog( 'H', cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsgAmarr )
		endIf
		aMsgAmarr := {}
		If !Empty(aNotFMsg)
//		aAdd(aIdxLog, {Len(aLog), aNotFMsg})
		EndIf
//--------------------------------------
// Inclusao pre documento de entrada
//--------------------------------------
		If aLog[Len(aLog),2] //Tudo Ok
			lAutoErrNoFile := .T.
			lMsErroAuto := .F.
			//lMsHelpAuto	:= .F.

			msExecAuto({|a,b,c,d,e,f| MATA140(a,b,c,d,e,f)}, aCab, aItens, 3, lSimula, nMostraTela )
//				msExecAuto({|a,b,c,d,e,f| MATA140(a,b,c,d,e,f)}, aCab, aItens, 3, lSimula, 1 )
			If lMSErroAuto
				MostraErro()
				cMsgErr:=''
				aMsgTmp := getAutoGRLog()
				aEval(aMsgTmp,{|x| cMsgErr += x + CRLF,cMsgErr+=iif("< --"$x,x,'')})
				aMsgTmp := GetAutoGRLog()
				aLog[Len(aLog),1] := .T. //Gera Log
				aLog[Len(aLog),2] := .F. // Tudo ok
				aLog[Len(aLog),4] := aMsgTmp
				aMsg := {}
//					aAdd(aMsg,'Documento Incluido com sucesso:')
				aAdd(aMsg,'Numero/Serie: ' + cDoc + '/' + cSerie)
				aAdd(aMsg,'Fornecedor/Loja: ' + cCodFor + '/' + cLojFor)
				aAdd(aMsg,'Chave: ' + cChvNfe)
				aAdd(aMsg,'')
				aAdd(aMsg,'Mensagem Rejeição:')
				aAdd(aMsg,cMsgErr)
				//for nX := 1 to len(aMsgTmp)
				//	aAdd(aMsg,aMsgTmp[nX])
				//next nX
			else
				aMsg := {}
				aAdd(aMsg,'Documento Incluido com sucesso:')
				aAdd(aMsg,'Numero/Serie: ' + cDoc + '/' + cSerie)
				aAdd(aMsg,'Fornecedor/Loja: ' + cCodFor + '/' + cLojFor)
				aAdd(aMsg,'Chave: ' + cChvNfe)
			EndIf
			If Empty(SF1->F1_DOC) .And. nMostraTela == 1 .And. !lMSErroAuto
				aAdd( aMsg, "Operacao cancelada pelo usuario." )
				aLog[Len(aLog),1] := .T. //Gera Log
				aLog[Len(aLog),2] := .F. // Tudo ok
				aLog[Len(aLog),4] := aMsg
				lMSErroAuto := .T.
			EndIf
			//--
			f006GrvLog( iif( lMSErroAuto,'Z','1'), cDoc, cSerie, cCodFor, cLojFor, aXml[nDoc,4], cChvNfe, aXml[nDoc,03], aXml[nDoc,01], aMsg )
		EndIf
	Next nDoc
	If !lFornec .And. Len(aXml) > 0
		aAdd( aMsg, "Nenhum XML foi importado. Verifique os parâmetros informados." )
		aAdd( aLog, { .T., .F., "", aMsg	} )
	EndIf
//	If lPcNotFound
//		For nI := 1 to Len(aIdxLog)
//			aLog[aIdxLog[nI, 1],1] := .T.
//			aLog[aIdxLog[nI, 1],2] := .T.
//			aLog[aIdxLog[nI, 1],4] := aIdxLog[nI,2]
//		Next nI
//	EndIf
	if	lAuto
		aLog := {}
	endIf
Return( aLog )

/*/{Protheus.doc} LFTagVld
Executa a Validação das Tag dos XML para importar, Verifica se NF-e Ct-e.
@type function
@version 1.0
@author Daniel Assis
@since 05/05/2022
@param oObj, object, Objeto XML para a analise 
@param aTag, array, Array com as Tags para analisar no XML 
@param lOk, logical, Variavel Lógical para retorno se analise ficou OK ou não.
@param cTipo, Character, Variavel de comparação para ver o tipo de XML
/*/

Static Function LFTagVld(oObj, aTag, lOk, cTipo)
	local nInd
	if	valType(oObj) = 'O'
		If cTipo = 'AND'
			lOk := .T.
			for nInd := 1 to len(aTag)
				if	!( valType( xmlChildEx( oObj, aTag[nInd] ) ) $ 'OA' )
					lOk := .f.
					exit
				endIf
			next nInd
		ElseIf cTipo = 'OR'
			lOk := .F.
			for nInd := 1 to len(aTag)
				if	( valType( xmlChildEx( oObj, aTag[nInd] ) ) $ 'OA' )
					lOk := .t.
					exit
				endIf
			next nInd
		EndIf
	else
		lOk := .f.
	endIf
Return Nil

static function f006GrvLog( cStatus, cDoc, cSerie, cCodFor, cLojFor, cTipoDoc, cChave, cStringXml, cArquivo, aMsg )
	local nZ   := 0
	local cMsg := ''
	local cArq := subStr( cArquivo, rAt("\", cArquivo)+1)
	for nZ := 1 to len(aMsg)
		cMsg += iif(valtype(aMsg[nZ]) == "C" ,cValToChar(aMsg[nZ]),'') + CRLF
	next nZ
	cMsgMT+=cMsg
	if	!(cStatus $ '1DA')
	endIf
	if	(cStatus $ 'DA')
		//-- D - Já Existente
		//-- A - Estrutura Inválida
		//-- Apaga o arquivo da pasta definida no parametro a importar
		fErase( cArquivo )
	else
		if	(cStatus = '1')
			//-- Copia o arquivo XML da pasta definida no parametro para pasta de importados
			cArqDestino := allTrim(aDiret[2]) + allTrim(cArq)
			alert("Documento importado com sucesso")
		else
			//-- Copia o arquivo XML da pasta definida no parametro para pasta de rejeitados
			cArqDestino := allTrim(aDiret[3]) + allTrim(cArq)
			alert(cMsg)
		endIf
		//-- Copia o arquivo XML da pasta destino conforme Status
		copy file cArquivo to cArqDestino
		if	file(cArqDestino)
			//-- Apaga o arquivo da pasta definida no parametro a importar
			fErase( cArquivo )
		else
			__CopyFile( cArquivo, cArqDestino )
			if	file(cArqDestino)
				//-- Apaga o arquivo da pasta definida no parametro a importar
				fErase( cArquivo )
			endIf
		endIf
	endIf
return()


Static Function LFGrpEmp(aCnpj)

	local aArea		:= GetArea()
	local aAreaSM0	:= SM0->( GetArea() )
	local lRet		:= .F.
	local nH			:= 0

	For nH := 1 To Len(aCnpj)

		dbSelectArea("SM0")
		dbSetOrder(1)

		SM0->( dbGoTop() )

		While !SM0->( Eof() )

			If SM0->M0_CGC = AllTrim( aCnpj[nH] )
				lRet := .T.
				Exit
			EndIf

			SM0->( dbSkip() )

		EndDo

		If lRet
			Exit
		EndIf

	Next nH
	RestArea( aAreaSM0 )
	RestArea( aArea )

Return( lRet )


Static Function Estado( nEstado )

	local aEstados	:= {}
	local aRetorno	:= {}
	local nScan		:= 0

	// Estado Default ( Rio Grande do Sul )
	Default nEstado := 43

	//Estados conforme IBGE
	aAdd ( aEstados, { 11, "RO" , "RONDONIA"		} ) //01
	aAdd ( aEstados, { 12, "AC" , "ACRE"			} ) //02
	aAdd ( aEstados, { 13, "AM" , "AMAZONAS"		} ) //03
	aAdd ( aEstados, { 14, "RR" , "RORAIMA"		} ) //04
	aAdd ( aEstados, { 15, "PA" , "PARA"			} ) //05
	aAdd ( aEstados, { 16, "AP" , "AMAPA"			} ) //06
	aAdd ( aEstados, { 17, "TO" , "TOCANTINS"	} ) //07
	aAdd ( aEstados, { 21, "MA" , "MARANHAO"		} ) //08
	aAdd ( aEstados, { 22, "PI" , "PIAUI"			} ) //09
	aAdd ( aEstados, { 23, "CE" , "CEARA"			} ) //10
	aAdd ( aEstados, { 24, "RN" , "RONDONIA"		} ) //11
	aAdd ( aEstados, { 25, "PB" , "PARAIBA"		} ) //12
	aAdd ( aEstados, { 26, "PE" , "PERNAMBUCO"	} ) //13
	aAdd ( aEstados, { 27, "AL" , "ALAGOAS"		} ) //14
	aAdd ( aEstados, { 28, "SE" , "SERGIPE"		} ) //15
	aAdd ( aEstados, { 29, "BA" , "BAHIA"			} ) //16
	aAdd ( aEstados, { 31, "MG" , "MINAS GERAIS"	} ) //17
	aAdd ( aEstados, { 32, "ES" , "ESPIRITO SANTO"} ) //18
	aAdd ( aEstados, { 33, "RJ" , "RIO DE JANEIRO"} ) //19
	aAdd ( aEstados, { 35, "SP" , "SAO PAULO"		} ) //20
	aAdd ( aEstados, { 41, "PR" , "PARANA"			} ) //21
	aAdd ( aEstados, { 42, "SC" , "SANTA CATARINA"} ) //22
	aAdd ( aEstados, { 43, "RS" , "RIO GRANDE DO SUL"	} ) //23
	aAdd ( aEstados, { 50, "MS" , "MATO GROSSO DO SUL"} ) //24
	aAdd ( aEstados, { 51, "MT" , "MATO GROSSO"		} ) //25
	aAdd ( aEstados, { 52, "GO" , "GOIAS"				} ) //26
	aAdd ( aEstados, { 53, "DF" , "DISTRITO FEDERAL"	} ) //27

	If ( nScan := aScan ( aEstados, { |X| X[1] == nEstado } ) ) > 0
		aAdd( aRetorno, { aEstados[nScan][2], aEstados[nScan][3] } )
	Else
		aAdd( aRetorno, { "", "" } )
	EndIf

Return( aRetorno )



static Function FillTmp(aCampos)  // Funçao para preencher Tabela temporario com os dados da Query
	Local nPosProduto := 0
	Local CProduto    :=""
	Local ccCampos    :={"B1_COD","B1_DESC"}
	local nx :=1
	TSB1->(DbGoTop())
	While TSB1->(!Eof())
		nPosProduto :=ascan(aCampos,{|x| x[1]=="B1_COD"})
		CProduto:="TSB1->("+aCampos[nPosProduto,1]+")"
		CProduto := &CProduto
		DbSelectArea(PcAlias)
		DbSetOrder(1)
		if !(Dbseek(CProduto) )
			(PcAlias)->(DBAppend())
			(PcAlias)->(OK):= "  "
			For nx:=1 to Len(ccCampos)
				OCampo:="TSB1->("+ccCampos[nx]+")"
				DCampo:="(PcAlias)->("+ccCampos[nx]+")"
				&DCampo:=iif(Alltrim(ccCampos[nx])="B1_DESC",left(&OCampo,15),&OCampo)
			Next nx
			(PcAlias)->(DBCommit())
		endif
		TSB1->(dBskip())
	EndDo
	(PcAlias)->(DbGoTop())
Return Nil


Static function LfNwTb(_LfaCmp,_LfaInd) // Função para criar Tabela temporaria
// _LfaCmp - Parametro array com os Array mutlidimensinal de 4 posições - NOM_CAMPO,TIPO,TAMANHO,DECIMAL
// _LfaInd - Parametro array com os ccampos para indices 
// Esse bloco efetua a conexo com o DBAccess caso a mesma ainda no exista
	Local TmpAlias as char
	Local x:= 0
	Default _LfaInd :={}
	if TCIsConnected()
		nConnect := TCGetConn()
		lCloseConnect := .F.
	else
		nConnect := TCLink()
		lCloseConnect := .T.
	endif
	if nConnect >= 0
		oTable := FWTemporaryTable():New( /*cAlias*/, /*aFields*/)
		aIndices := _LfaInd
		aFields := _LfaCmp
		oTable:SetFields(aFields)
		if Len(aIndices)>0  //Criao dos ndices
			for x:= 1 to  Len(aIndices)
				cIndice:= aIndices[x]
				oTable:AddIndex(strzero(x,2),cIndice )
			Next x
		endif
		oTable:Create()
		TmpAlias := oTable:GetAlias()
	endif
return(TmpAlias)


Static Function fTabTem(xxcAlias,xxoTable)
	(&xxcAlias)->(DBCloseArea())
	xxoTable:Delete()
	if lCloseConnect
		TCUnLink()
	endif
return nil


Static Function fGetMkA()
//	Local lChecado:= .F.
//	Local lFalhou := .F.
	RecLock(PcAlias,.F.)
	If Marked("OK")
		(PcAlias)->(OK) := cMarca
	Else
		(PcAlias)->(OK) := ""
	Endif
	(PcAlias)->(MsUnlock())
Return

static Function lfRefresh()
	DbSelectArea(PcAlias)
	DbGoTop()
	oBrw2:oBrowse:Refresh()
Return(NIL)

Static Function TaNaLista()
	Local cAreaTNL := GetArea()
	Local lTNL     := .F.
	DbSelectArea(PcAlias)
	(PcAlias)->(DbGotop())
	While (PcAlias)->(!Eof())
		if (PcAlias)->(OK)<>space(2)
			lTNL:=.T.
		endif
		(PcAlias)->(DbSkip())
	enddo
	restArea(cAreaTNL )
Return(lTNL)


Static Function SA5FIL(aTag,_aBrowse,cFornece,cLoja,aProd,_cArqEmp,cLojFor,cCNPJ)
	Local  i1          := 0 as numeric
	Local  l1          := 0 as numeric
	Local  x1          := 0 as numeric
	Local  cProdu      := ""
	Local  aA5Prod     := {}
	Local  aB1Desc     := {}
	Local  cAliasNew   := GetNextAlias()
	Local  cQuery      := ""
	Static aCProd      := {}
	Static aLoja       := {}
	Static cProd       := ""
	Static cFornece    := cFornece
	Static cNewAlias

	_aBrowse 	:= {}
	_aStruTrb 	:= {}

	cCNPJ := cLojFor
	cProd := ""
	cLoja := POSICIONE("SA2",3,xFilial("SA2")+cCNPJ,"A2_LOJA")

	aAdd( _aStruTrb, { "A5_PRODUTO" , "C", TamSX3("B1_COD" )[1] } )
	aAdd( _aStruTrb, { "A5_NOMPROD", "C", TamSX3("B1_DESC")[1] } )
	aAdd( _aStruTrb, { "A5_OK"  , "C", 02 } )
	aAdd( _aStruTrb, { "A5_CODPRF"  , "C", TamSX3("B1_COD" )[1] } )

	aAdd( _aBrowse, { "A5_OK"  , "", ""      } )
	aAdd( _aBrowse, { "A5_PRODUTO" , "", "Código"} )
	aAdd( _aBrowse, { "A5_NOMPROD", "", "Desc. Produto"} )
	aAdd( _aBrowse, { "A5_CODPRF" , "", "Referência"} )

	If Select("TRBENT") > 0
		TRBENT->( DbCloseArea() )
	Endif

	_cArqEmp := CriaTrab( _aStruTrb )

	dbUseArea( .T., __LocalDriver, _cArqEmp, "TRBENT" )

	//(TRBENT)->(DBCreateIndex('TRBENT_1', 'A5_CODPRF', { || 'A5_CODPRF' }))

	CFILIAL := cFilAnt

	CFILIAL := RIGHT(CFILIAL , len(CFILIAL) -2)

	For l1 := 1 to Len(aProd)

		if l1 > 1
			cAliasnew := Getnextalias()
		endif

		cQuery:=   "SELECT A5_FILIAL,A5_FORNECE,A5_NOMEFOR,A5_LOJA, A5_CODPRF, A5_PRODUTO, A5_NOMPROD"
		cQuery+=   " FROM "+Retsqlname("SA5")+""
		cQuery+=   " WHERE A5_FORNECE = '"+alltrim(cFornece)+"'"
		cQuery+=   " AND A5_CODPRF = '"+alltrim(aProd[l1])+"'"
		cQuery+=   " AND D_E_L_E_T_ <> '*'"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)  //Verificando se o produto do fornecedor esta amarrado ao protheus

		if Empty((cAliasNew)->A5_CODPRF )   //Se não existir, ele armazena o produto do fornecedor na array
			aadd(aCProd ,aProd[l1])
			cProd += alltrim(aProd[l1]) + ","
		else
			aadd(aA5Prod,(cAliasNew)->A5_PRODUTO) //Se existir, ele armazena o produto na array junto da descrição
			aadd(aB1Desc,Posicione("SB1",1,xFilial("SB1") + Alltrim(aA5Prod[l1]),"B1_DESC"))
		endif
	Next

	cProdu := left(cProd,len(cProd)-1)
	aadd(aLoja,cLoja)

	if !EMPTY(alltrim(cProdu))
		alert("Deve ser incluido os produtos na rotina Produto X Fornecedor")
		IF FWAlertYesNo("Deseja incluir o produto "+alltrim(cProdu)+" para o fornecedor " +cFornece+"?", "Produto X Fornecedor")
			U_TPRODUTO(aProd,aCProd,cFornece,cLoja,aA5Prod,aB1Desc,aLoja,cNewAlias) //função que acrescenta o produto do protheus ao do fornecedor no MATA061
		else
			Return .F.
		endif
	endif

	If Empty(aA5Prod) //se a array tiver vazia pois não buscou os produtos la em cima, ele procura agora que criou
		cNewAlias := Getnextalias()
		For x1 := 1 to Len(aCProd)

			If x1 > 1
				cNewAlias := Getnextalias()
			endif

			cQuery:=   "SELECT A5_FILIAL,A5_FORNECE,A5_NOMEFOR,A5_LOJA, A5_CODPRF, A5_PRODUTO, A5_NOMPROD"
			cQuery+=   " FROM "+Retsqlname("SA5")+""
			cQuery+=   " WHERE A5_FORNECE = '"+alltrim(cFornece)+"'"
			cQuery+=   " AND A5_CODPRF = '"+alltrim(aProd[x1])+"'"
			cQuery+=   " AND D_E_L_E_T_ <> '*'"
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cNewAlias,.T.,.T.)

			aadd(aA5Prod,(cNewAlias)->A5_PRODUTO)
			aadd(aB1Desc,Posicione("SB1",1,xFilial("SB1") + Alltrim(aA5Prod[x1]),"B1_DESC"))

		Next

	Endif

	For i1 := 1 to Len(aProd)

		DbSelectArea("TRBENT")
		dbGoTop()
		RecLock("TRBENT",.T.)
		//Mostra em tela os produtos
		TRBENT->A5_OK   := " "
		TRBENT->A5_PRODUTO := alltrim(aA5Prod[i1])
		TRBENT->A5_NOMPROD := alltrim(aB1Desc[i1])
		TRBENT->A5_CODPRF  := alltrim(aProd[i1])

		MsUnlock()

	Next

Return

//--------------------------------------------------------------------
// Função para validar que exista somente um fornecedor marcado
//--------------------------------------------------------------------
Static Function SXSF_036()

	Local _lOk  := .F.
	Local _nReg := TRBENT->( Recno() )
	Local _nSel := 0

	DbSelectArea("TRBENT")
	dbGoTop()

	While !TRBENT->( Eof() )
		If Empty( TRBENT->A5_PRODUTO )
			_nSel++
		EndIf
		TRBENT->( dbSkip() )
	End

	If _nSel != 0
		MsgAlert("Há produto não preenchido para referencia do XML")
	Else
		_lOk := ( _nSel == 0 )
	EndIf

	TRBENT->( dbGoTo( _nReg ) )

	oBrwTrb:oBrowse:Refresh()

Return _lOk

Static Function IncSA5(cProduto,cFornece,cLoja)

	cFornece := Padr(cFornece,Tamsx3("A5_FORNECE")[1])
	cLoja    := Padr(cLoja,Tamsx3("A5_LOJA")[1])
	cProduto := Padr(cProduto,Tamsx3("A5_CODPRF")[1])
	DBSelectArea("SA5")
	DBSetOrder(14)  //Fornecedor+Loja+Referencia
	IF DBSeek(xFilial("SA5")+ cFornece+cLoja+cProduto)

		FWExecView('Vinculo Produtos x Fornecedor ( '+TRBENT->A5_CODPRF +') - Alterar', 'MATA061', MODEL_OPERATION_UPDATE)
	ELSE
		FWExecView('Vincular Produtos x Fornecedor( '+TRBENT->A5_CODPRF +')', 'MATA061', MODEL_OPERATION_INSERT)
	ENDIF

	Reclock("TRBENT",.F.)
	TRBENT->A5_PRODUTO := SA5->A5_PRODUTO
	MsUnlock()
	oBrwTrb:oBrowse:Refresh()

Return

//Static





//#INCLUDE "Protheus.CH"
//
//
//
//Programa	: FIRSTNFSE
//Funcao		: PE FIRSTNFSE
//Data		: 16/01/2017
//Autor		: André Costa
//Descricao	: Este ponto de entrada tem a finalidade de executar a manipulação do array aRotina utilizado
//				pelo menu da Nota Fiscal de Serviço Eletrônica.
//Chamada	: FISA022
//
//
//User Function FIRSTNFSE
//
//	Local aArea := GetArea()
//
//	aadd( aRotina , { "Impressao NFS-e"  ,"StaticCall( FIRSTNFSE , fLnkNFSe )" , 0 , 10 } )
//
//	RestArea( aArea )
//
//Return( aRotina )
//
//
//Programa	: FIRSTNFSE
//Funcao		: fLnkNFSe
//Data		: 16/01/2017
//Autor		: André Costa
//Descricao	: Faz a impressao via Link do Internet Explore da NFSe
//Chamada	: Via Menu - StaticCall( FIRSTNFSE , fLnkNFSe )
//
//
//
//Static Function fLnkNFSe
//	Local aArea		:= GetArea()
//	Local xMVNFSELNK	:= AllTrim( GetMV("MV_NFSELNK") )
//	Begin Sequence
//
//		If Empty( AllTrim( xMVNFSELNK ) )
//			MsgAlert("Endereco para consulta NFS-e desta Filial nao configurado no sistema!")
//			Break
//		EndIf
//
//		If Empty( AllTrim( SF2->F2_CODNFE ) )
//			MsgAlert("Nota ainda nao autorizada. Selecione uma nota com codigo de verificacao.")
//			Break
//		EndIf
//
//		xMVNFSELNK := StrTran( xMVNFSELNK , "xF2NFELETR"	, AllTrim(SF2->F2_NFELETR	)	)
//		xMVNFSELNK := StrTran( xMVNFSELNK , "xM0INSCM"	, AllTrim(SM0->M0_INSCM		)	)
//		xMVNFSELNK := StrTran( xMVNFSELNK , "xF2CODNFE"	, StrTran( AllTrim(SF2->F2_CODNFE), "-","" )	)
//		ShellExecute( "Open", "iexplore.exe", xMVNFSELNK, "C:\", 1 )
//		MsgAlert("Nota localizada! Por favor, verifique a janela do I.E. que foi aberta.")
//	End Sequence
//RestArea(aArea)
//Return
//



Static Function GetCTE(oXml,lOk,cversao)
	Local aTag := {}
	aAdd( aTag, "_CTE" )
	aAdd( aTag, "_PROTCTE" )
	LFTagVld( oXml:_CTEPROC, aTag, @lOk, "AND")
	If lOk
		aTag := {}
		aAdd( aTag, "_INFCTE" )
		LFTagVld( oXml:_CTEPROC:_CTE, aTag, @lOk, "AND")
		If lOk
			aTag := {}
			aAdd( aTag, "_IDE" )
			aAdd( aTag, "_EMIT" )
			aAdd( aTag, "_REM" )
			aAdd( aTag, "_DEST" )
			aAdd( aTag, "_VPREST" )
			aAdd( aTag, "_VERSAO" )
			LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE, aTag, @lOk, "AND")
		EndIf
		If lOk
			aTag := {}
			aAdd( aTag, "_INFPROT" )
			LFTagVld( oXml:_CTEPROC:_PROTCTE, aTag, @lOk, "AND")
		EndIf
	EndIf
	If lOk
		cVersao := oXml:_CTEPROC:_CTE:_INFCTE:_VERSAO:TEXT
		If cVersao > CCTVERSAO // 2.00
			lOk := .F.
		EndIf
		If lOk
			aTag := {}
			aAdd( aTag, "_NCT" )
			aAdd( aTag, "_SERIE" )
			aAdd( aTag, "_DHEMI" )
			LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_IDE, aTag, @lOk, "AND")
			if lOk
				aTag := {}
				aAdd( aTag, "_TOMA03" )
				aAdd( aTag, "_TOMA3" )
				aAdd( aTag, "_TOMA4" )
				LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_IDE, aTag, @lOk, "OR")
			endIf
		EndIf
		If lOk
			aTag := {}
			aAdd( aTag, "_CNPJ" )
			aAdd( aTag, "_CPF" )
			LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_EMIT, aTag, @lOk, "OR")
			If lOk
				aTag := {}
				aAdd( aTag, "_XNOME" )
				LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_EMIT, aTag, @lOk, "AND")
			EndIf
		EndIf
		If lOk
			aTag := {}
			aAdd( aTag, "_CNPJ" )
			aAdd( aTag, "_CPF"  )
			LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_REM, aTag, @lOk, "OR")
		EndIf
		If lOk
			aTag := {}
			aAdd( aTag, "_CNPJ" )
			aAdd( aTag, "_CPF" )
			LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_DEST, aTag, @lOk, "OR")
		EndIf
		If lOk
			aTag := {}
			aAdd( aTag, "_VTPREST" )
			LFTagVld( oXml:_CTEPROC:_CTE:_INFCTE:_VPREST, aTag, @lOk, "AND")
		EndIf
	EndIf
return

Static function LerXML03(cXML)
	Private oXMLNew     := TXMLManager():New()
	Private aArrXML     := {}
	Private aNodesCTe   := {}
	Private aNodesNFe   := {}
	Private oNFEJson    := JsonObject():New()
	Private cTp_eDoc    := ''
	Private cVersao		:= ''
	oXMLNew:Parse(cXml)
	if oXMLNew:CNAME == 'nfeProc'
		oXMLNew:DOMChildNode() // entra no <NFe>
		if oXMLNew:CNAME == 'NFe'
			cTp_eDoc := oXMLNew:CNAME
			oXMLNew:DOMChildNode()    // entra <infNFe>
			if oXMLNew:CNAME == 'infNFe'
				aAtt := oXMLNew:DOMGetAttArray()
				if len(aAtt) > 0
					if aAtt[1,1] == 'Id'
						cChvNFe:= aAtt[1,2]
					endif
					if aAtt[2,1] == 'versao'
						cVersao := aAtt[2,2]
					endif
				endif
				aNodesNFe:= oXMLNew:DOMGetChildArray()
				LfMStRec(@aNodesNFe,@oXMLNew,@aArrXML,@oNFEJson,cTp_eDoc,cChvNFe,cVersao)
			endif
		endif
	elseif oXMLNew:CNAME == 'cteProc'
		oXMLNew:DOMChildNode() // entra no <NFe>
		if oXMLNew:CNAME == 'CTe'
			cTp_eDoc := oXMLNew:CNAME
			oXMLNew:DOMChildNode()    // entra <infNFe>
			if upper(oXMLNew:CNAME) == 'INFCTE'
				aAtt := oXMLNew:DOMGetAttArray()
				if len(aAtt) > 1
					if aAtt[1] == 'Id'
						cChvCTe:= aAtt[2]
					endif
					if aAtt[2,1] == 'versao'
						cVersao := aAtt[2,2]
					endif
				endif
				aNodesCTe:= oXMLNew:DOMGetChildArray()
				LfMStRec(@aNodesCTe,@oXMLNew,@aArrXML,@oNFEJson,cTp_eDoc,cChvCte,cVersao)
			endif
		endif
	endif
	FreeObj(oXMLNew)
Return({aArrXML,oNFEJson})


Static Function lfMStRec(aNodesNFe,oXMLNew,aArrXML,oNFEJson,cTp_eDoc,cId,cVersao)
	Local nKK  		:= 0
	Local aArrtmp	:= {}
	Local bObject 	:= {|| JsonObject():New()}
	Local jBase1 	:= eVAL(bObject)  //   JsonObject():New()
	Local aObjRcrs	:= {}
	Local lNdWithAtr:= .F.
//	Local lNFe:=(upper(cTp_eDoc) == 'NFE')
//	Local lCTe:=(upper(cTp_eDoc) == 'CTE')
	jBase1['chave'] := cId
	jBase1['versao'] := cVersao
	oXMLNew:DOMChildNode()
	For nKK := 1 to  len(aNodesNFe)
		if  oXMLNew:DOMHasChildNode()
			aObjRcrs := {}
			aArrtmp:={}
			cVlrAtr := ''
			cNomAtr := ''
			cNomeNod := oXMLNew:CNAME
			cNomeItNd := ''
			nQtChild:= oXMLNew:DOMChildCount()
			aArTmp := oXMLNew:DOMGetChildArray()
			aAtt := oXMLNew:DOMGetAttArray()
			cNomeItNd:=''
			lNdWithAtr:=.F.
			if len(aAtt) > 0 .and. nQtChild > 0
				lNdWithAtr:=.T.
				if valtype(aAtt[1]) == 'A' .and. len(aAtt[1]) == 2
					cNomAtr:=aAtt[1,1]
					cVlrAtr:=aAtt[1,2]
					cNomeItNd := cNomAtr+'_'+cVlrAtr
					if !(jBase1:HasProperty(cNomeNod))
						jBase1[cNomeNod] := Eval(bObject)
					endif
					if !(jBase1:HasProperty(cNomeItNd))
						jBase1[cNomeNod][cNomeItNd] := Eval(bObject)
					endif
				endif
			endif
			aArrtmp:=NodRecur(@oXMLNew,nQtChild,aArTmp,@aObjRcrs,cVlrAtr)
			if lNdWithAtr .and. cNomeItNd <> ''
				jBase1[cNomeNod][cNomeItNd] := aArrtmp[2]
				if (npos:=ascan(aArrXML,{|X| X[1] == cNomeNod })) > 0
					aArrXML[nPos,2] := {aArrtmp[1][1],aArrtmp[1][2]}
				else
					aadd(aArrXML,{cNomeNod,{aArrtmp[1][1],aArrtmp[1][2]}})
				endif
			else
				jBase1[cNomeNod] := aArrtmp[2]
				aadd(aArrXML,{cNomeNod,aArrtmp[1]})
			endif
		else
			aadd(aArrXML,{oXMLNew:CNAME,oXMLNew:CTEXT})
			jBase1[oXMLNew:CNAME] := oXMLNew:CTEXT
		endif
		//aadd(aRetNFE,jBase1)
		if !(oXMLNew:DOMNextNode())
			Exit
		endif
	Next
	oNFEJson[cTp_eDoc] := jBase1
Return(aArrXML)


static function NodRecur(oXMLNew,nQtChild,aArTmp,aObjRcrs,cVlrAtr)
	Local nKK
	Local aArray 		:= {}
	Local nQtdChld		:=0
	Local aArrNdRcrs 	:= {}
	Local aArrtmp		:= {}
	Local aObjNodRcrs	:= {}
	Local bObject 		:= {|| JsonObject():New()}
	Local jBase2 		:= Eval(bObject)
	Local aAtt 			:= oXMLNew:DOMGetAttArray()
	Local lArray := .F.
	Local cVlrAtrR := ''
	Default cVlrAtr := ''
	if cVlrAtr <> ''
		lArray := .T.
	endif
	oXMLNew:DOMChildNode()
	For nkk:= 1 to nQtChild
		if oXMLNew:DOMHasChildNode()
			aAdd( aObjNodRcrs,  Eval(bObject) )
			cVlrAtrR := ''
			aAtt := oXMLNew:DOMGetAttArray()
			if len(aAtt) > 0
				if aAtt[1,1] == 'nItem'
					cVlrAtrR=aAtt[1,2]
				endif
			endif
			if cVlrAtr <> '' .and. cVlrAtrR == ''
				cVlrAtrR := cVlrAtr
			endif
			aObjRcrsND := {}
			nQtdChld   := oXMLNew:DOMChildCount()
			aArrNdRcrs := oXMLNew:DOMGetChildArray()
			aArrtmp:= {}
			aArrtmp:= NodRecur(@oXMLNew,nQtdChld,aArrNdRcrs,@aObjRcrsND,cVlrAtrR)
			//aadd(aArray,{oXMLNew:CNAME,aArrtmp[1]})
			if cVlrAtrR <> ''
				jBase2[oXMLNew:CNAME] :=  aArrtmp[2]
				if (npos:=ascan(aArray,{|X| X[1] == oXMLNew:CNAME })) > 0
					aArray[nPos,2] := aArrtmp[1]
				else
					aadd(aArray,{oXMLNew:CNAME,aArrtmp[1]})
				endif
//				if aArrtmp[2]:HasProperty('cProd')  
//					jBase2[oXMLNew:CNAME]:= aArrtmp[2]
//				elseif aArrtmp[2]:HasProperty('ICMS') .or. aArrtmp[2]:HasProperty('vTotTrib')
//					jBase2[oXMLNew:CNAME]['imposto']   := aArrtmp[2]
//				endif
			ELSE
				jBase2[oXMLNew:CNAME] := aArrtmp[2]
				aadd(aArray,{oXMLNew:CNAME,aArrtmp[1]})
			ENDIF
		else
			aadd(aArray,{oXMLNew:CNAME,oXMLNew:CTEXT})
			jBase2[oXMLNew:CNAME] := oXMLNew:CTEXT
		endif
		if !(oXMLNew:DOMNextNode())
			Exit
		endif
	Next
	aObjRcrs := jBase2
	oXMLNew:DOMParentNode()
return({aArray,jBase2})



/*/{Protheus.doc} GetACNID
Funcção para busca a Account ID da tabela SZ3
@type function
@version 1.0
@author Daniel Assis
@since 6/28/2024
@return variant, Retorna o numero da Account 
/*/
User Function GetACNID(cDesc,_cAccKey)
	Local lSaiOk := .F.
	Private cAccKey := Space(TamSX3('Z3_CODIGO')[1])
	default _cAccKey := ''
	Default cDesc := "Busca Account ID"
	if !(empty(_cAccKey))
		cAccKey:=_cAccKey
	endif
	SetPrvt("oDlg2","oSay1","oGet1")
	oDlg2      := MSDialog():New( 100,229,221,656,cDesc,,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 004,004,{||"Informe o Account ID:"},oDlg2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
	oGet1      := TGet():New( 016,004,{|u| If(PCount()>0,cAccKey:=u,cAccKey)},oDlg2,060,008,X3Picture('Z3_CODIGO'),/*{|| MsgRun( OemToAnsi("Validando AccountID"),"Validando... " +cAccKey ,{ || u_vldACCID(cAccKey) })}*/,,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SZ3","cAccKey",,,,)
	oBtn1      := TButton():New( 032,004,"OK",oDlg2,{|| lSaiOk:=.T., oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 032,044,"Sair ",oDlg2,{|| cAccKey:='',lSaiOk:=.F., oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
	oDlg2:Activate(,,,.T.)
Return(iif(lSaiOk,cAccKey,Space(TamSX3('Z3_CODIGO')[1])))

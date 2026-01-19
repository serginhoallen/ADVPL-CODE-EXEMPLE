#Include 'Totvs.ch'

#Define NFELETR		01
#Define EMINFE	 	02
#Define HORNFE		03
#Define CODNFE		04

#DEFINE  POS_PAGO  "1"
#DEFINE  PRE_PAGO  "2"

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | ZENA070 | Autor | Giovanni Melo          | Data  28/09/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Geracao de Informações Complementares NFS Substituição     |||
|||------------------------------------------------------------------------|||
||| Sintaxe   | u_ZenA070()                                                |||
|||------------------------------------------------------------------------|||
||| Parametros| Nenhum                                                     |||
|||------------------------------------------------------------------------|||
||| Retorno   | Nenhum                                                     |||
|||------------------------------------------------------------------------|||
|||  Uso      | Especifico Zenvia                                          |||
|||------------------------------------------------------------------------|||
|||                           ULTIMAS ALTERACOES                           |||
|||------------------------------------------------------------------------|||
||| Programador | Data   | Motivo da Alteracao                             |||
|||------------------------------------------------------------------------|||
|||Joao Mattos  |22/02/17| Revisao das funções de gravaçao.                |||
|||             |        |                                                 |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
User Function ZENA070()

	Local oProcess
	Local cCadastro	 	:= "- Grava Informações Complementares NFS Substituicao"
	Local cDescRot	 	:= ""
	Local cPerg			:= PadR("ZENA170", Len(SX1->X1_GRUPO), "")
	Local bProcess 	 	:= {||}
	Local aInfoCustom	:= {}

	A70CriaSx1(cPerg)
	Pergunte(cPerg,.F.)
	
	aAdd( aInfoCustom, { "Cancelar", { |oPanelCenter| oPanelCenter:oWnd:End() }, "CANCEL" })

	cDescRot := " Este programa tem o objetivo, gerar informacoes complementares,"
	cDescRot += " a partir de arquivo XML de NFS substituicao"

	MV_PAR01 := MV_PAR02 := MV_PAR03 := " "

	bProcess := {|oProcess| A70Exec(oProcess, MV_PAR01, MV_PAR02, MV_PAR03) }
	oProcess := tNewProcess():New("ZENA170",cCadastro,bProcess,cDescRot,cPerg,aInfoCustom, .T.,5, "", .T. )

Return

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70Exec  | Autor | Giovanni Melo         | Data |28/09/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Execucao do processamento da rotina                        |||
|||------------------------------------------------------------------------|||
||| Sintaxe   | A70Exec(ExpO1, ExpC2, ExpC3, ExpC4)                        |||
|||------------------------------------------------------------------------|||
||| Parametros| ExpO1 : Regua de processamento                             |||
|||           | ExpC2 : Arquivo XML                                        |||
|||           | ExpC3 : Numero Nota Fiscal substituicao                    |||
|||           | ExpC4 : Serie Nota Fiscal substituicao                     |||
|||------------------------------------------------------------------------|||
||| Retorno   | Nenhum                                                     |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
Static Function A70Exec(oProcess, cArq, cDoc, cSerie)

	Local cMsg		:= ""
	Local cLog		:= ""
	Local aLog		:= {}
	Local aArq		:= {}
	Local aInfo		:= {}
	Local aDateEmis	:= {}
	Local lOk		:= .T.

	Local cNFSeQueFoiSubstituida := "XX:XX:XX:"
		
	Private cPrefixo	:= ""
	
	If !Empty(cArq)  .And. !Empty(cDoc) .And. !Empty(cSerie)
		
		aArq := Directory( cArq )[1]
	 	If !( lOk := "XML" $ Upper(aArq[1]) ) // eh um arquivo XML
			aAdd( aLog, "O arquivo " + Trim(cArq) + " deve estar no formato XML." )
		EndIf
		
	else

		aAdd( aLog, "Os parametros 'Arquivo XML' nao foram preenchidos" )
		lOk := .F.
		
	EndIf

	If lOk
	
		oProcess:SaveLog("Inicio da Execucao")
		
		//Processamento....
		oXml := A70GetXml(oProcess, cArq, aArq[2],@aLog, @lOk)
		
		If oXml <> Nil .Or. ValType(oXml) == "O"
		
			oProcess:SetRegua1(0)
			
			cLog := "Processando... Arquivo " + cArq
			oProcess:IncRegua1(cLog)		
			aAdd( aLog, cLog )				
		
			aDateEmis := Separa(oXml:_COMPNFSE:_NFSE:_INFNFSE:_DATAEMISSAO:TEXT, "T")
		
			aAdd( aInfo, Right(oXml:_COMPNFSE:_NFSE:_INFNFSE:_NUMERO:TEXT, TamSx3("F2_NFELETR")[1] ) ) // NFELETR
			aAdd( aInfo, StoD( StrTran(aDateEmis[1],"-","") ))					// EMINFE
			aAdd( aInfo, Left(aDateEmis[2], 5))									// HORNFE
			aAdd( aInfo, oXml:_COMPNFSE:_NFSE:_INFNFSE:_CODIGOVERIFICACAO:TEXT)	// CODNFE

			aAdd( aInfo, oXml:_COMPNFSE:_NFSE:_INFNFSE:_NFSESUBSTITUIDA:TEXT)	// <NfseSubstituida>			
		EndIf		

		Valida( @lOk, @cDoc, @cSerie, aInfo, @cNFSeQueFoiSubstituida )		
		
		If lOk
			
			A70AtuSF2(oProcess, cDoc, cSerie, aLog, @lOk, aInfo)
		EndIf
		
		If lOk 
			
			A70AtuSF3(oProcess, cDoc, cSerie, aLog, @lOk, aInfo)
		EndIf
		
		If lOk
			
			A70AtuSE1(oProcess, cDoc, cPrefixo, aLog, @lOk, aInfo, cSerie, cNFSeQueFoiSubstituida)
		EndIf
		
		If lOk
			
			A70AtuSFT(oProcess, cDoc, cSerie, aLog, @lOk, aInfo)
		EndIf		
		
		If lOk
			cLog := "Importacao do arquivo " + Trim(cArq) + " realizada com sucesso!"
			oProcess:SaveLog(cLog)
			aAdd( aLog, cLog )
		EndIf
		
		cLog := "Fim da Execucao"
		oProcess:SaveLog(cLog)
		aAdd( aLog, cLog )
		
	EndIf
	
	A70GrvLog( @aLog )
	
	cMsg := "Processamento concluido." + CRLF
	cMsg += "Verifique os arquivos de log no diretorio '\logsnfse' "
	Aviso( "ZENA170", cMsg, {"Ok"}, 2 )	
	
Return

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70GetXml | Autor | Giovanni Melo        | Data |03/10/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Retorna um objeto xml valido                               |||
|||------------------------------------------------------------------------|||
||| Sintaxe   | A70GetXml(ExpC1, ExpN2, ExpA3, ExpL4)                      |||
|||------------------------------------------------------------------------|||
||| Parametros| ExpC1 : Arquivo xml a ser lido                             |||
|||           | ExpN2 : Tamanho do arquivo em bytes                        |||
|||           | ExpA3 : Array de logs com mensagens de execução            |||
|||           | ExpL4 : O objeto foi criado?                               |||
|||------------------------------------------------------------------------|||
||| Retorno   | ExpO1 : Objeto xml valido                                  |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
Static Function A70GetXml(oProcess, cArq, nBytes, aLog, lOk)

	Local oXml	:= Nil
	Local aTag	:= {}
	Local nXml	:= 0
	Local cErro	:= ""
	Local cXml	:= ""		
	
	If ( nXml := FOpen( cArq, 0 ) ) < 0
	
		oProcess:SaveLog("Nao foi possivel abrir o arquivo " + Trim(cArq) + ". Erro: " + cValToChar(FError()))
	
		aAdd(aLog, "Arquivo: " + cArq )
		aAdd(aLog, "Nao foi possivel abrir o arquivo." )
		aAdd(aLog, "Erro: "+ cValToChar( FError() ) )
		
		lOk := .F.		
	
	Else
	
		cXml := FReadStr(nXml,nBytes)
		oXML := XmlParser(cXml, "_", @cErro, "")
		
		FClose(nXml)
		
		If !Empty(cErro)
		
			oProcess:SaveLog("Erro ao converter o arquivo " + Trim(cArq) + ": " + cErro)
			
			aAdd(aLog, "Arquivo: " + cArq)
			aAdd(aLog, cErro)

			lOk := .F.
			
		EndIf		
	
	EndIf
	
	If lOk
	
		aTag := {}
		aAdd( aTag, "_COMPNFSE" )
		
		A70TagVal( oXml, aTag, @lOk, "AND")
		
		If !lOk
		
			oProcess:SaveLog("O arquivo " + Trim(cArq) + " não corresponde a uma NFS complementar")
		
			aAdd(aLog, "Arquivo: " + cArq)
			aAdd(aLog, "Este arquivo nao corresponde a uma NFS complementar.")
		
		Else
		
			aTag := {}
			aAdd( aTag, "_NUMERO" )
			aAdd( aTag, "_CODIGOVERIFICACAO" )
			aAdd( aTag, "_DATAEMISSAO" )
			aAdd( aTag, "_SERVICO" )
			
			A70TagVal( oXml:_COMPNFSE:_NFSE:_INFNFSE, aTag, @lOk, "AND")
			
			If !lOk
			
				oProcess:SaveLog("O arquivo " + Trim(cArq) + " não contém uma estrutura válida.")
			
				aAdd(aLog, "Arquivo: " + cArq)
				aAdd(aLog, "A estrutura deste arquivo nao e valida.")
				aAdd(aLog, "Verifique a existencia dos elementos 'Numero', 'CodigoVerificacao', 'DataEmissao' e 'Servico'.")			
			
			Else
			
				aTag := {}
				aAdd( aTag, "_DISCRIMINACAO" )
				
				A70TagVal( oXml:_COMPNFSE:_NFSE:_INFNFSE:_SERVICO, aTag, @lOk, "AND")
				
				If !lOk
					
					oProcess:SaveLog("O arquivo " + Trim(cArq) + " não contém uma estrutura válida.")
					
					aAdd(aLog, "Arquivo: " + cArq)
					aAdd(aLog, "A estrutura deste arquivo nao e valida.")
					aAdd(aLog, "Verifique a existencia do elemento 'Servico/Discriminacao'.")				
					
				EndIf
			
			EndIf
		
		EndIf
	
	EndIf
	
Return( oXml )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70TagVal | Autor | Giovanni Melo        | Data |03/10/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Validacao de elemento do xml                               |||
|||------------------------------------------------------------------------|||
||| Sintaxe   | A70TagVal(ExpO1, ExpA2, ExpL3, ExpC4)                      |||
|||------------------------------------------------------------------------|||
||| Parametros| ExpO1 : Elemento Parent do xml                             |||
|||           | ExpA2 : Array com elementos child a serem verificados      |||
|||           | ExpL3 : O elemento é válido?                               |||
|||           | ExpC4 : Tipo de validação (AND, OR)                        |||
|||------------------------------------------------------------------------|||
||| Retorno   | Nenhum                                                     |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
Static Function A70TagVal(oObj, aTag, lOk, cTipo)

	Local bTag := {||}
	
	If cTipo = "AND"
	
		lOk := .T.
	
		bTag := { |oObj, aTag, lOk, cTipo| aEval( aTag, ;
		{ |x| IIf( !( ValType( XmlChildEx( oObj, x ) ) $ "OA" ), lOk := .F., Nil ) } ) }
				 
	ElseIf cTipo = "OR"
	
		lOk := .F.
	
		bTag := { |oObj, aTag, lOk, cTipo| aEval( aTag, ;
		{ |x| IIf( ValType( XmlChildEx( oObj, x ) ) $ "OA", lOk := .T., Nil ) } ) }
	
	EndIf
	
	Eval( bTag, oObj, aTag, lOk, cTipo )

Return

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70AtuSF2 | Autor | Giovanni Melo        | Data |05/10/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Grava informacoes adicionais na tabela SF2                 |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
Static Function A70AtuSF2(oProcess, cDoc, cSerie, aLog, lOk, aInfo)

	Local aArea    := GetArea()
	Local aAreaSF2 := SF2->( GetArea() )
	
	dbSelectArea("SF2")
	dbSetOrder(1) // F2_FILIAL + F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA + F2_FORMUL + F2_TIPO 
	If MsSeek( xFilial("SF2") + PadR(cDoc, TamSx3("F2_DOC")[1]) + PadR(cSerie, TamSx3("F2_SERIE")[1]) )

		oProcess:SaveLog("Gravando informacoes na tabela SF2")
		
		aAdd( aLog, ">-- Tabela SF2 --<" )
		aAdd( aLog, "Gravando informacoes NFS " + Trim(SF2->F2_DOC) + " Serie " + Trim(SF2->F2_SERIE) )

		RecLock( "SF2", .F. )                
			
			SF2->F2_FIMP 	:= "S"
			SF2->F2_NFELETR	:= aInfo[NFELETR]
			SF2->F2_EMINFE	:= aInfo[EMINFE]
			SF2->F2_HORNFE	:= aInfo[HORNFE]
			SF2->F2_CODNFE	:= aInfo[CODNFE]
		SF2->( MsUnLock() )
		
		cPrefixo := SF2->F2_PREFIXO
	Else
	
		oProcess:SaveLog("NFS " + Trim(cDoc) + " Serie " + Trim(cSerie) + " nao encontrada.")
	
		aAdd( aLog, ">-- Tabela SF2 --<" )
		aAdd( aLog, "A NFS " + Trim(cDoc) + " Serie " + Trim(cSerie) + " nao foi encontrada." )
		lOk := .F.
	EndIf

	RestArea( aAreaSF2 )
	RestArea( aArea )

return ( nil )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70AtuSF3 | Autor | Giovanni Melo        | Data |05/10/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Grava informacoes adicionais na tabela SF3                 |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
Static Function A70AtuSF3(oProcess, cDoc, cSerie, aLog, lOk, aInfo)

	Local cQuery := ""
	
	cQuery := " SELECT F3_NFISCAL, F3_SERIE, R_E_C_N_O_ RECNO"
	cQuery += "   FROM " + RetSqlName("SF3")
	cQuery += "  WHERE F3_FILIAL  = '" + xFilial("SF3") + "'"
	cQuery += "    AND F3_NFISCAL = '" + cDoc           + "'"
	cQuery += "    AND F3_SERIE   = '" + cSerie         + "'"
	cQuery += "    AND D_E_L_E_T_ <> '*'"
  	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"QRYSF3",.F.,.T. )
	
	QRYSF3->( dbGoTop() )	 
	If QRYSF3->( !Eof() )
	
		oProcess:SaveLog("Gravando informacoes na tabela SF3")
	
		aAdd( aLog, ">-- Tabela SF3 --<" )
		
		While QRYSF3->( !Eof() )

			aAdd( aLog, "Gravando informacoes NFS " + Trim(QRYSF3->F3_NFISCAL) + " Serie " + Trim(QRYSF3->F3_SERIE) )
		
			SF3->( dbGoTo(QRYSF3->RECNO) )
			RecLock( "SF3", .F. )                

				SF3->F3_CODRET 	:= "111"
				SF3->F3_DESCRET	:= "Emissao de Nota Autorizada"
				SF3->F3_NFELETR	:= aInfo[NFELETR]
				SF3->F3_EMINFE	:= aInfo[EMINFE]
				SF3->F3_HORNFE	:= aInfo[HORNFE]
				SF3->F3_CODNFE	:= aInfo[CODNFE]
				SF3->( MsUnLock() )	
		
			QRYSF3->( dbSkip() )
		EndDo
	Else
	
		oProcess:SaveLog("NFS " + Trim(cDoc) + " Serie " + Trim(cSerie) + " nao encontrada.")
	
		aAdd( aLog, ">-- Tabela SF3 --<" )
		aAdd( aLog, "A NFS " + Trim(cDoc) + " Serie " + Trim(cSerie) + " nao foi encontrada." )
		lOk := .F.
	EndIf
	
	QRYSF3->( dbCloseArea() )

return ( nil )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70AtuSE1 | Autor | Giovanni Melo        | Data |05/10/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Grava informacoes adicionais na tabela SE1                 |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
Static Function A70AtuSE1(oProcess, cDoc, cPrefixo, aLog, lOk, aInfo, cSerie, cNFSeQueFoiSubstituida)

	Local cQuery    := ""
	Local cTpContra := POS_PAGO
	Local cContrato := ""
	Local cChavUnic := ""
	
	// Traz o tipo do contrato do cliente,  se  é   PRE  ou  POS
	// TipoContrato( @cTpContra, @cContrato, cDoc, cSerie, @cChavUnic, cNFSeQueFoiSubstituida )
	TipoContrato( @cTpContra, @cContrato, cDoc, cSerie, cNFSeQueFoiSubstituida, @cContrato, @cChavUnic )
	 			
	If cTpContra == POS_PAGO

		cQuery := "  SELECT E1_NUM, E1_PREFIXO, E1_PARCELA, R_E_C_N_O_ RECNO"
		cQuery += "  FROM " + RetSqlName("SE1")
		cQuery += "  WHERE E1_FILIAL  = '" + xFilial("SE1")  + "'"
		cQuery += "    AND E1_NUM     = '" + cDoc            + "'"
		cQuery += "    AND E1_PREFIXO = '" + cPrefixo        + "'"
		cQuery += "    AND D_E_L_E_T_ <> '*'"
	  	cQuery := ChangeQuery( cQuery )	
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"QRYSE1",.F.,.T. )
	Else
	
		cQuery := "  SELECT E1_NUM, E1_PREFIXO, E1_PARCELA, E1_ZENCTRO, E1_ZENINTE, R_E_C_N_O_ RECNO"
		cQuery += "  FROM " + RetSqlName("SE1")
		cQuery += "  WHERE E1_FILIAL  = '" + xFilial("SE1")  + "'"
		cQuery += "    AND E1_NUM     = '" + cValToChar( cChavUnic )  + "'"
		cQuery += "    AND E1_PREFIXO = '" + "BOL"                    + "'"
		// cQuery += "    AND E1_PREFIXO = '" + cPrefixo        + "'"
		cQuery += "    AND D_E_L_E_T_ <> '*'"
	  	cQuery := ChangeQuery( cQuery )	
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"QRYSE1",.F.,.T. ) 
	Endif
			
	QRYSE1->( dbGoTop() )	 
	If QRYSE1->( !Eof() )
	
		oProcess:SaveLog("Gravando informacoes na tabela SE1")
	
		aAdd( aLog, ">-- Tabela SE1 --<" )
		
		While QRYSE1->( !Eof() )
		
			aAdd( aLog, "Gravando informacoes NFS " + Trim(QRYSE1->E1_NUM) + " Prefixo " + Trim(QRYSE1->E1_PREFIXO) + " Parcela " + Trim(QRYSE1->E1_PARCELA) )

			SE1->( dbGoTo(QRYSE1->RECNO) )
			RecLock( "SE1", .F. )                

				SE1->E1_NFELETR	:= aInfo[NFELETR]
			SE1->( MsUnLock() )
		
			QRYSE1->( dbSkip() )
		EndDo
	Else
	
		oProcess:SaveLog("NFS " + Trim(cDoc) + " Serie " + Trim(cPrefixo) + " nao encontrada.")
	
		aAdd( aLog, ">-- Tabela SE1 --<" )
		aAdd( aLog, "A NFS " + Trim(cDoc) + " Serie " + Trim(cPrefixo) + " nao foi encontrada." )
		lOk := .F.
	EndIf

	QRYSE1->( dbCloseArea() )
return ( nil )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70AtuSFT | Autor | Giovanni Melo        | Data |05/10/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Grava informacoes adicionais na tabela SFT                 |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
Static Function A70AtuSFT(oProcess, cDoc, cSerie, aLog, lOk, aInfo)

	Local cQuery := ""
	
	cQuery := " SELECT FT_NFISCAL, FT_SERIE, R_E_C_N_O_ RECNO "
	cQuery += "   FROM " + RetSqlName("SFT")
	cQuery += "  WHERE FT_FILIAL  = '" + xFilial("SFT") + "'"
	cQuery += "    AND FT_NFISCAL = '" + cDoc           + "'"
	cQuery += "    AND FT_SERIE   = '" + cSerie         + "'"
	cQuery += "    AND FT_TIPOMOV = 'S'"
	cQuery += "    AND D_E_L_E_T_ <> '*'"
  	cQuery := ChangeQuery( cQuery )	
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"QRYSFT",.F.,.T. )
	
	QRYSFT->( dbGoTop() )	 
	If QRYSFT->( !Eof() )
	
		oProcess:SaveLog("Gravando informacoes na tabela SFT")
	
		aAdd( aLog, ">-- Tabela SFT --<" )
		aAdd( aLog, "Gravando informacoes NFS " + Trim(QRYSFT->FT_NFISCAL) + " Serie " + Trim(QRYSFT->FT_SERIE) )
		
		While QRYSFT->( !Eof() )
		
			SFT->( dbGoTo(QRYSFT->RECNO) )
			RecLock( "SFT", .F. )                

				SFT->FT_NFELETR	:= aInfo[NFELETR]
				SFT->FT_EMINFE	:= aInfo[EMINFE]
				SFT->FT_HORNFE	:= aInfo[HORNFE]
				SFT->FT_CODNFE	:= aInfo[CODNFE]
			SFT->( MsUnLock() )
		
			QRYSFT->( dbSkip() )	 
		EndDo	
	Else
	
		oProcess:SaveLog("NFS " + Trim(cDoc) + " Serie " + Trim(cSerie) + " nao encontrada.")
	
		aAdd( aLog, ">-- Tabela SFT --<" )
		aAdd( aLog, "A NFS " + Trim(cDoc) + " Serie " + Trim(cSerie) + " nao foi encontrada." )
		lOk := .F.
	EndIf

	QRYSFT->( dbCloseArea() )
return ( nil )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70GrvLog | Autor | Giovanni Melo        | Data |28/09/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Grava registros de logs da rotina                          |||
|||------------------------------------------------------------------------|||
||| Sintaxe   | A70GrvLog(ExpA1)                                           |||
|||------------------------------------------------------------------------|||
||| Parametros| ExpA1 : Array de logs                                      |||
|||------------------------------------------------------------------------|||
||| Retorno   | Nenhum                                                     |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
Static Function A70GrvLog(aLog)

	Local cDirLogs 	:= "\logsnfse"
	Local lDir		:= .F.
	Local cMsg		:= ""	
	
	If !File( cDirLogs + "\." )
	
		If !( lDir := ( MakeDir( cDirLogs ) == 0 ) )
			cMensagem := "Nao foi possivel criar a pasta logsnfse, no diretorio " + GetSrvProfString("RootPath","")
			Conout("----------------- ZENA170 - Geração de NFS Substituicao -------------------- " )
			Conout( "ZENA170 - " + DToC(Date()) + " " + Time() + " - " + cMsg )
		Else
			cDirLogs += "\"
		EndIf
		
	Else
	
		cDirLogs += "\"
		
	EndIf
	
	If Len( aLog ) > 0
	
		aEval( aLog, {|x| AutoGrLog( x ) } )
		MostraErro( cDirLogs, NomeAutoLog() )

	EndIf	
	
Return

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | A70CriaSx1 | Autor | Giovanni Melo       | Data |28/09/2016|||
|||------------------------------------------------------------------------|||
||| Descricao | Cria o grupo de perguntas                                  |||
|||------------------------------------------------------------------------|||
||| Sintaxe   | A70CriaSx1(ExpC1)                                          |||
|||------------------------------------------------------------------------|||
||| Parametros| EcpC1 : Grupo de perguntas                                 |||
|||------------------------------------------------------------------------|||
||| Retorno   | Nenhum                                                     |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
Static Function A70CriaSx1(cPerg)

	Local aP	:= {}
	Local aHelp	:= {}
	Local cSeq	:= ""
	Local cMvCh	:= ""
	Local cMvPar:= ""
	Local nI	:= 0
	Local nTm1	:= TamSX3("F2_DOC")[1]
	Local nTm2	:= TamSX3("F2_SERIE")[1]

	//			Texto Pergunta	             	Tipo Tam  Dec G=get ou C=Choice Val  		F3	 	Def01 	Def02  	Def03  Def04  	Def05
	// aAdd(aP,{ "Arquivo XML?"					,"C", 99,	0,	"G"           	,"!Vazio()"	,"DIR"	,""		, ""	,""   	,""		,"", 2})	
	// aAdd(aP,{ "Nota Fiscal Substituicao?"		,"C", nTm1,	0,	"G"           	,"!Vazio()"	,""		,"Sim"	,"Não"	,""   	,""		,"", 2})
	// aAdd(aP,{ "Serie NF Substituicao?"			,"C", nTm2,	0,	"G"           	,"!Vazio()"	,""		,"Sim"	,"Não"	,""   	,""		,"", 2})	
	aAdd(aP,{ "Arquivo XML da Prefeitua?"			,"C", 99,	0,	"G"           	,"!Vazio()"	,"DIR"	,""		, ""	,""   	,""		,"", 2})	
	aAdd(aP,{ "Numero NF Substituida (RPS)"		,"C", nTm1,	0,	"G"           	,"!Vazio()"	,""		,"Sim"	,"Não"	,""   	,""		,"", 2, , , , , , , "LLL" })
	aAdd(aP,{ "Serie da NF Substituida?"			,"C", nTm2,	0,	"G"           	,"!Vazio()"	,""		,"Sim"	,"Não"	,""   	,""		,"", 2})

	aAdd(aHelp,{"Caminho do arquivo XML				"})
	aAdd(aHelp,{"Numero da NFS substituida  		"})
	aAdd(aHelp,{"Serie da NFS						"})

	For nI := 1 To Len(aP)

		cSeq	:= StrZero(nI,2,0)
		cMvPar	:= "mv_par"+cSeq
		cMvCh	:= "mv_ch"+IIF(nI<=9,Chr(nI+48),Chr(nI+87))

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

		// 
		SX1->( dbSelectArea("SX1") )
		SX1->( dbSetOrder(1) )
		If SX1->( dbSeek( cPerg + cSeq ) )
			SX1-> ( RecLock( "SX1", .F. ) )
			SX1->X1_CNT01 := " "
			SX1->( MsUnlock() )
		endif

	Next nI	

	
Return


Static Function Valida( lOk, cDoc, cSerie, aInfo, cNFSeQueFoiSubstituida )
Local cQuery                 := ""
Local cNFSeSubst             := subs( aInfo[ 5 ], 7, 9 )   // "201600 000007578"

	SF3->( dbSelectArea("SF3") )
	SF3->( dbSetOrder(8) )  // F3_FILIAL+F3_NFELETR+DTOS(F3_EMINFE)+F3_CLIEFOR+F3_LOJA                                                                                                         
	If SF3->( dbSeek( xFilial("SF3") + cNFSeSubst + "2018" ) )    // Luciano Souza - 12/04 - 12:00 - Mudei pra achar notas de 2018, lembrando que vamos ter o WS de SUB em POA na 12.1.17

		cNFSeQueFoiSubstituida := SF3->( F3_NFISCAL + F3_SERIE )  // RPS

	
		cQuery := "  SELECT C5_NOTA, C5_SERIE, R_E_C_N_O_ RECNO"
		cQuery += "  FROM " + RetSqlName("SC5")
		cQuery += "  WHERE C5_FILIAL  = '" + xFilial("SC5")  + "'"
		cQuery += "    AND C5_NFSUBST = '" + SF3->F3_NFISCAL + "'"
		cQuery += "    AND C5_SERSUBS = '" + SF3->F3_SERIE   + "'"
		cQuery += "    AND D_E_L_E_T_ <> '*'"
	  	cQuery := ChangeQuery( cQuery )	
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"QRYSC5",.F.,.T. )
		
		QRYSC5->( dbGoTop() )	 
		If QRYSC5->( !Eof() )
		
			cDoc   := QRYSC5->C5_NOTA
			cSerie := QRYSC5->C5_SERIE
		
	
		/*		
		SC5->( dbSelectArea("SC5") )
		SC5->( dbSetOrder(10) )  // C5_FILIAL+C5_NFSUBST+C5_SERSUBST                                                                                                                                      
		If SC5->( dbSeek( xFilial("SC5") + cNFSeQueFoiSubstituida )
		
			cNroPDV := SC5->C5_NUM
			cNFeSub := SC5->( C5_NOTA + C5_SERIE )  // Validar se estiver preenchido
			
			cDoc   := SC5->C5_NOTA
			cSerie := SC5->C5_SERIE
		*/
		
		Else
			Alert( "Não achei a  RPS que foi substituida (copia da original / primeira)" )
			lOk := .F.	
		Endif
			
		QRYSC5->( dbCloseArea() ) 
		

	Else
		Alert( "Não achei a  NFSe que foi substituida (a original / primeira) com o criterio de autorizada" )
		lOk := .F.	
	Endif

Return lOk


Static Function TipoContrato( cTpContra, cContrato, cDoc, cSerie, cNFSeQueFoiSubstituida, cContrato, cChavUnic )	            
	            
	Local cQuerySC5 := ""
	Local cQuerySZ1 := ""	
	Local cContrato := ""
	Local cChavUnic := ""
	Local cCliente  := ""


	// Só pra pegar o Contrato 	
	cQuerySC5 := "  SELECT C5_ZENCTRO, C5_ZENINTE, C5_CLIENTE, C5_LOJACLI, C5_NOTA, C5_SERIE, R_E_C_N_O_ RECNO"
	cQuerySC5 += "    FROM " + RetSqlName("SC5")
	cQuerySC5 += "   WHERE C5_FILIAL  = '" + xFilial("SC5")  + "'"
	cQuerySC5 += "     AND C5_NFSUBST = '" + subs( cNFSeQueFoiSubstituida,   1, 9 )  + "'"
	cQuerySC5 += "     AND C5_SERSUBS = '" + subs( cNFSeQueFoiSubstituida , 10, 3 ) + "'"
	cQuerySC5 += "     AND D_E_L_E_T_ <> '*'"
  	cQuerySC5 := ChangeQuery( cQuerySC5 )	
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuerySC5),"cQuerySC5",.F.,.T. )
	
	cQuerySC5->( dbGoTop() )	 
	If cQuerySC5->( !Eof() )
	
		cContrato := cQuerySC5->C5_ZENCTRO
		cChavUnic := cQuerySC5->C5_ZENINTE
		cCliente  := cQuerySC5->C5_CLIENTE
	Endif
	cQuerySC5->( dbCloseArea( cQuerySC5 ) )  // Pra garantir...	


	//
	cQuerySZ1 := " SELECT Z1_MODALID "
	cQuerySZ1 += "   FROM " + RetSQLName("SZ1") + " SZ1 "
	cQuerySZ1 += "  WHERE Rtrim( Z1_CODIGO  ) = '" + Rtrim( cContrato ) + "'"
	cQuerySZ1 += "    AND Rtrim( Z1_CLIENTE ) = '" + Rtrim( cCliente ) + "'"
	cQuerySZ1 += "    AND SZ1.D_E_L_E_T_ <> '*' "
  	cQuerySZ1 := ChangeQuery( cQuerySZ1 )	
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuerySZ1),"cQuerySZ1",.F.,.T. )
	
	cQuerySZ1->( dbGoTop() )	 
	If cQuerySZ1->( !Eof() )
		
		cTpContra := cQuerySZ1->Z1_MODALID  // 0=Sem Plano;1=Pos Pago;2=Pre Pago;3=Plano; 
	Endif
	cQuerySZ1->( dbCloseArea( cQuerySZ1 ) )  // Pra garantir...	
	

Return  .T.


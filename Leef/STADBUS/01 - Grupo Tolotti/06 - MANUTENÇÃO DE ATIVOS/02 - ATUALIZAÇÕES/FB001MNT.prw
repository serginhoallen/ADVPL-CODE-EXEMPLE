#Include "Rwmake.ch"
#Include "Protheus.ch"
#Include "TbiConn.ch"
#Include "FileIo.ch"
#Include 'FWMVCDef.ch'


//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB001MNT 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Importação de XML de abastecimentos para a tabela TR6
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA:  08/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|    Dario Jr			|29/05/2017|Automação do processo                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

User Function FB002MNT()
	Local aPergs	:= {}
	Local cDiret 	:= "\XmlAbast\"
	
	Private _aRet	:= {}
	Private cArqLog	:= "\XmlAbast\"
	//Alert(lAuto)
		//aAdd(aPergs,{ 6, "Pasta dos XML" , cDiret, , ,"AllwaysTrue()",95,.T.,"",cDiret, GETF_LOCALHARD + GETF_RETDIRECTORY })
	
	//	If ParamBox(aPergs , "Parametros ", _aRet, , , , , , , , .F. , )
	//		Processa({|| fImpXMLgas(AllTrim(_aRet[1]) ) }, "Importando arquivos Abastecimento")
	//		MsgInfo("Importações finalizadas!")
	//	Else
	//		MsgInfo("Operação cancelada!")
	//	EndIf
	If	Substr(cFilAnt,1,4)	=	'0101'	
		Conout( "U_FB002MNT" + " - " + DtoC( Date() ) + " - " + Time() + " - Dentro da função U_FB002MNT, para a Filial: " + '0101' + StrZero(n,2))
	Else
		Conout( "U_FB002MNT" + " - " + DtoC( Date() ) + " - " + Time() + " - Dentro da função U_FB002MNT, para a Filial: " + '0201' + StrZero(n,2))
	EndIf
	Conout( "U_FB002MNT" + " - " + DtoC( Date() ) + " - " + Time() + " - Filial logada: " + cFilAnt)
	Processa({|| fImpXMLgas(AllTrim(cArqLog) ) }, "Importando arquivos Abastecimento")
Return
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
Static Function fImpXMLgas(cPathPad)	
	Local aDados	:= {}	//	{CNPJ FORNECEDOR,DATA EMISSAO,HORA EMISSAO,NOME FORNECEDOR,SERIE DOCUMENTO, NUMERO DOCUMENTO}
	Local aFiles 	:= {}
	Local aInfo		:= {}
	Local aProd		:= {}
	Local aLog		:= {}
	Local aTR6 		:= {}
	Local cRazaoSo	:= ""
	
	Local cAviso 	:= ""
	Local cBuffer	:= ""
	Local cErro  	:= ""
	Local cFile		:= ""
	Local cLinha	:= ""
	Local cHoraEmi	:= ""
	Local cQuery 	:= ""
	Local cMotorista:= ""
	Local cMat		:= ""
	Local cPlaca	:= ""
	Local cFrota	:= ""
	Local cKm		:= ""
	Local cEnter	:= CHR(13) + CHR(10)
	Local cDestino	:= GetMv("MV_XMLABA")
	Local dDataEmi	:=	STOD("        ")
	Local _i		:= 0
	Local nX		:= 0
	Local nHdl
	
	Local nIniTFor	:=	0
	Local nFimTFor	:=	0
	Local cTelForn	:=	''
	
	Private oXml
	Private oDet
	
	dbSelectArea("TR6")
	TR6->(dbSetOrder(2))
	
	dbSelectArea("DA4")
	DA4->(dbSetOrder(1))
	
	dbSelectArea("TQH")
	TQH->(dbSetOrder(6))	
	dbSelectArea("TQF")
	TQF->(dbSetOrder(2))
	aFiles := Directory(cPathPad + "*.*")
	aAdd( aLog, {'TIPO','ID'," DESCRICAO_LOG ","POSTO","LOJA","RAZAO SOCIAL","ENDEREÇO E TELEFONE","DATA EMISSAO","HORA EMISSAO","SERIE","NUMERO DOCUMENTO","COD. PROD. POSTO","DESCRICAO PROD. POSTO","QUANTIDADE","VLR. UNIT.","VLR. TOTAL","PLACA","FROTA","KM","MOTORISTA","INF.ADIC","OBSERVACOES"})
	
	For _i := 1 to Len(aFiles)
		//	Alterado por Dario Jr em: 13/11/2019
		//	Move arquivos que não são xml
		If	SUBSTRING(aFiles[_i,01],1+RAT('.',aFiles[_i,01]),3)	<>	'XML'
			If	FRename( cPathPad+Alltrim(aFiles[_i,01]), cPathPad + 'Arquivos\rejeitados\Danfe_pdf\' + Alltrim(aFiles[_i,01]))	<>	0
				aAdd( aLog, {'Erro','001'," Erro (" + AllTrim( STR( FERROR() ) ) + ") ao mover arquivo: " + cFile,"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","Pasta destino: " + cPathPad + 'Arquivos\rejeitados\Danfe_pdf\'})
				LOOP
			Else
				aAdd( aLog, {'Erro','002'," O arquivo: " + cFile + " não é XML, formato: " + SUBSTR( aFiles[_i,01],1+RAT('.',aFiles[_i,01]),3),"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","Pasta destino: " + cPathPad + 'Arquivos\rejeitados\Danfe_pdf\' })
				LOOP
			EndIf
		EndIf
		//	Fim da alteração por Dario Jr em: 13/11/2019
		// Abertura do XML
		cFile := cPathPad+Alltrim(aFiles[_i,01])
		aAdd( aLog, {'Processo','001',"Inicio do processo de leitura do arquivo: " + cFile,"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D"})
		nHdl :=	fOpen(cFile,FO_READWRITE+FO_SHARED)
		// Erro na abertura do arquivo
		If nHdl == -1
			aAdd( aLog, {'Erro','001'," Erro (" + AllTrim( STR( FERROR() ) ) + ") ao abrir arquivo: " + cFile,"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","FB001MNT() - Linha 096"})
			LOOP
		EndIf
		nTamFile := fSeek(nHdl,0,FS_END)
		fSeek(nHdl,0,FS_SET)
		cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
		nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
		
		fClose(nHdl)
		cAviso := ""
		cErro  := ""
		oXml   := XmlParser(cBuffer,"_",@cAviso,@cErro)

		If oXml == nil
			cAviso := ""
			cErro  := ""
			oXml   := XmlParserFile(cBuffer,"_",@cAviso,@cErro)
		EndIf

		//	Alterado por Dario Jr em: 03/12/2019
		//	Move arquivos xml Antigos
		If	SubsTr( oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:TEXT,1,7 )	<	"2019-11"
			If	FRename( cFile, cPathPad + 'Arquivos\rejeitados\old\' + Alltrim(aFiles[_i,01]))	<>	0
				aAdd( aLog, {'Erro','001'," Erro (" + AllTrim( STR( FERROR() ) ) + ") ao mover arquivo: " + cFile,"N/D","N/D","N/D","N/D",SubsTr( oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:TEXT,1,7 ),SubsTr( oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:TEXT,12,5 ),"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","Pasta destino: " + cPathPad + 'Arquivos\rejeitados\old\'})
			Else
				aAdd( aLog, {'Erro','003'," O arquivo: " + cFile + "é um arquivo antigo","N/D","N/D","N/D","N/D",SubsTr( oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:TEXT,1,7 ),SubsTr( oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:TEXT,12,5 ),"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","Movido para a pasta: " + cPathPad + 'Arquivos\rejeitados\old\'})
			EndIf
			Loop
		EndIf		
		//	Fim da alteração por Dario Jr em: 03/12/2019

		//	Alterado por Dario Jr em: 13/11/2019
		//	Move arquivos xml que não são do modelo 65 (NFCe)
		If	oXml:_nfeProc:_NFe:_infNFe:_ide:_mod:TEXT	<>	"65"
			If	FRename( cFile, cPathPad + 'Arquivos\rejeitados\NFe_MOD-55\' + Alltrim(aFiles[_i,01]))	<>	0
				aAdd( aLog, {'Erro','001'," Erro (" + AllTrim( STR( FERROR() ) ) + ") ao mover arquivo: " + cFile,"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","pasta destino: " + cPathPad + 'Arquivos\rejeitados\NFe_MOD-55\'})
			Else
				aAdd( aLog, {'Erro','004'," O arquivo: " + cFile + "não é um xml de NFCe","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","Movido para a pasta: " + cPathPad + 'Arquivos\rejeitados\NFe_MOD-55\'})
			EndIf
			Loop
		EndIf		
		//	Fim da alteração por Dario Jr em: 13/11/2019
		
		
		oDet := oXml:_nfeProc:_NFe:_InfNfe:_Det

		oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
		//---- Fim abertura XML
		
		// Trata data e hora 
		cDataHora := oXml:_nfeProc:_NFe:_infNFe:_ide:_dhEmi:TEXT 		
		dDataEmi := SubStr(cDataHora, 01, 04) + SubStr(cDataHora, 06, 02) + SubStr(cDataHora, 09, 02)		
		cHoraEmi := SubStr(cDataHora, 12, 05)
		//----
		
		// Pega os dados
		aDados := { oXml:_nfeProc:_NFe:_infNFe:_emit:_CNPJ:TEXT }  // 01- CNPJ
		aAdd( aDados, dDataEmi) // 02- Data
		aAdd( aDados, cHoraEmi) // 03- Hora
		//	Alterado por Dario Jr em: 04/12/19
		//	OBJ: Identificar nome do Fornecedor, Série e Número do Documento (para log)
		aAdd( aDados, oXml:_nfeProc:_NFe:_infNFe:_emit:_xNome:TEXT )	// 04 - Nome Fornecedor
		aAdd( aDados, oXml:_nfeProc:_NFe:_infNFe:_ide:_serie:TEXT )		// 05 - Série do Documento
		aAdd( aDados, oXml:_nfeProc:_NFe:_infNFe:_ide:_nNF:TEXT )		// 06 - Número do Documento
		cTelForn	:=	oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:TEXT
		nIniTFor	:=	At('<fone>',cTelForn)
		If	nIniTFor	=	0
			cTelForn	:=	''
		Else
			nFimTFor	:=	Rat('</fone>',cTelForn)
			cTelForn	:=	SubsTr(cTelForn,cIniTFor,nFimTFor - cIniTFor)
		EndIf
		aAdd( aDados,	oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_xLgr:TEXT		+ ' - ' +	oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_nro:TEXT	+ ' - ' +	;
						oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_xBairro:TEXT	+ ' - ' +	oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_xMun:TEXT	+ ' - ' +	;
						oXml:_nfeProc:_NFe:_infNFe:_emit:_enderEmit:_UF:TEXT		+ ' - ' +	cTelForn	)			//  07 - Endereço e Telefone do Fornecedor
	
		//	Fim da alteração por Dario Jr em: 04/12/19
		
		//	Alterado por Dario Jr em: 27/04/2017
		//	OBJ: Utilizar apenas arquivos da filial  corrente
		If		"93273860" $ aDados[1]	.Or.;
				"93966828" $ aDados[1]		// Postos Internos
			If	aDados[1]	<>	SM0->M0_CGC
				aAdd( aLog, {'Erro','005'," O arquivo: "+ cFile + " não pertence à Filial Corrente: " + SM0->M0_CGC,SubStr( aDados[1], 1, 8 ),SubStr( aDados[1], 9, Len( aDados[1] ) - 10 ),Alltrim( aDados[4] ),aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D"})
				Loop
			EndIf
		Else
			//	Busca o posto na filial corrente
			dbSelectArea("TQF")
			dbSetOrder(2)
			dbGoTop()
			If !dbSeek(xFilial("TQF") +  Substr(aDados[1],1,12))
				aAdd( aLog, {'Erro','005'," O arquivo: "+ cFile + " não pertence à Filial Corrente: " + SM0->M0_CGC,SubStr( aDados[1], 1, 8 ),SubStr( aDados[1], 9, Len( aDados[1] ) - 10 ),Alltrim( aDados[4] ),aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D"})
				Loop
			Else
				//	Verifica se o Destinatário é a Filial corrente
				If	oXml:_nfeProc:_NFe:_infNFe:_dest:_CNPJ:TEXT	<>	SM0->M0_CGC
					aAdd( aLog, {'Erro','005'," O arquivo: "+ cFile + " não pertence à Filial Corrente: " + SM0->M0_CGC,SubStr( aDados[1], 1, 8 ),SubStr( aDados[1], 9, Len( aDados[1] ) - 10 ),Alltrim( aDados[4] ),aDados[7],aDados[7],aDados[3],aDados[5],aDados[6],"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D"})
					Loop
				EndIf
			EndIf
		EndIf
		//	Fim da alteração por Dario Jr em: 27/04/2017
		
		cLinha := oXml:_nfeProc:_NFe:_infNFe:_infAdic:_infCpl:TEXT
		
		
		// 1- Vazio 2- Cod Motorista 3- Placa 4- Hodometro 5- Vazio		"PLACA","FROTA","KM","MOTORISTA",
		aInfo	:= Separa(cLinha, "/", .T.)
		cFrota	:=	""
		cPlaca	:=	""
		cMat	:=	""
		cKm		:=	""
		//	Alterado por Dario Jr em: 27/11/2019
		//	Move arquivos xml que não possuem as informações de placa e km no padrão '/Matricula/Placa/Km/' solicitado
		Do Case
			Case	Substring(aDados[1],1,8)	=	'00121811'			//	Tratamento exclusivo para Posto Shopping Car - aderiu ao padrão solicitado, porém com alguns detalhes divergentes
				cFrota	:=	Posicione("ST9",14,aInfo[3] + 'A',"T9_CODBEM")
				cPlaca	:=	aInfo[3]
				cMat	:=	aInfo[2]
				cKm		:=	aInfo[4]
			Case	SubStr( aDados[1],1,8 )	=	'93489243'			//	Tratamento exclusivo para Posto Buffon por não aderir ao padrão solicitado
				nIniStr	:=	Rat("||Placa  :",cLinha)
				nIniStr	:=	nIniStr + 10
				nFimStr	:=	9
				cPlaca	:=	AllTrim(SubStr( cLinha , nIniStr , nFimStr ))
				nIniStr	:=	0
				cFrota	:=	Posicione("ST9",14, cPlaca,"T9_CODBEM")
				nIniStr	:=	Rat("||Motorista:",cLinha)
				nIniStr	:=	nIniStr + 11
				nFimStr	:=	Rat("Ve&",cLinha)
				If	nFimStr	>	0
					nFimStr	:=	nFimStr - 1
				EndIf
				cNomeMot:=	AllTrim(SubStr( cLinha , nIniStr , nFimStr - nIniStr ))
				nIniStr	:=	0
				nFimStr	:=	0
				cMat	:=	Posicione("DA4",2, cNomeMot,"DA4_MAT")
				nIniStr	:=	Rat("KM:",cLinha) + 3
				nFimStr	:=	8
				cKm		:=	AllTrim(SubStr( cLinha , nIniStr , nFimStr ))
				nIniStr	:=	0
				nFimStr	:=	0
				Aadd(aInfo,{cMat,cPlaca,cKm})
			Case	aDados[1]	=	'00520090000141'			//	Tratamento exclusivo para Posto São Cristóvão - aderiu ao padrão solicitado, mas existem outras barras '/' da string, que resultam em problemas.
				cFrota	:=	Posicione("ST9",14,aInfo[3] + 'A',"T9_CODBEM")
				cPlaca	:=	aInfo[3]
				cMat	:=	aInfo[2]
				cKm		:=	aInfo[4]
			Case	Len( aInfo )	<	3
				If	FRename( cFile, cPathPad + 'Arquivos\Rejeitados\' + Alltrim(aFiles[_i,01]))	<>	0
					aAdd( aLog, {'Erro','001'," Erro (" + AllTrim( STR( FERROR() ) ) + ") ao mover arquivo: " + cFile,SubStr( aDados[1], 1, 8 ),SubStr( aDados[1], 9, Len( aDados[1] ) - 10 ),Alltrim( aDados[4] ),aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","pasta destino: " + cPathPad + 'Arquivos\Rejeitados\' })
				Else
					aAdd( aLog, {'Erro','006'," O arquivo: "+ cFile + " não possui as informações no padrão solicitado '/Matricula/Placa/Km/'",SubStr( aDados[1], 1, 8 ),SubStr( aDados[1], 9, Len( aDados[1] ) - 10 ),Alltrim( aDados[4] ),aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],"N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","N/D","pasta destino: " + cPathPad + 'Arquivos\Rejeitados\' + " - " + "Observacoes do Documento: " + AllTrim(cLinha)})
				EndIf
				Loop
			Case	Len( aInfo )	=	3
				cFrota	:=	Posicione("ST9",14,aInfo[2] + 'A',"T9_CODBEM")
				cPlaca	:=	aInfo[2]
				cMat	:=	aInfo[1]
				cKm		:=	aInfo[3]
			Case	Len( aInfo )	=	5	.And.	Empty( aInfo[1] )
				cFrota	:=	Posicione("ST9",14,aInfo[3] + 'A',"T9_CODBEM")
				cPlaca	:=	aInfo[3]
				cMat	:=	aInfo[2]
				cKm		:=	aInfo[4]
		EndCase
		
				
		//	Fim da alteração por Dario Jr em: 27/11/2019
		//u_ShowArray(aInfo)
		
		For nX := 1 To Len(oDet)
			cPostLoj	:=	""
			cTanque		:=	""
			cComb		:=	""
			cProdPos	:=	""
			nCm1Prod	:=	""
			nQtdProd	:=	""
			cMotorista	:=	""
			cQtd		:=	""
			
			aProd :={AllTrim( oDet[nX]:_prod:_xProd:TEXT  )} // 01- Combustível
			//	Alterado por Dario Jr em: 19/06/2017
			//	OBJ:	Preencher corretamente o campo de Quantidade 'TR6_QTDCOM' 
			cQtd	:=	oDet[nX]:_prod:_qCom:TEXT
			If	At(",",cQtd) > 0
				cQtd	:=	Stuff(cQtd,At(",",cQtd),1,".")
			EndIf
			//aAdd( aProd, Val( oDet[nX]:_prod:_qCom:TEXT   )) // 02- Qtd Litros
			aAdd( aProd, Val(cQtd)) // 02- Qtd Litros
			//	Fim da alteração por Dario Jr em: 19/06/2017
			//	Alterado por Dario Jr em: 28/04/2017
			//	OBJ:	Preencher valor unitário e total com referência ao custo médio do produto,
			//			quando é posto interno 
			If	"93273860" $ aDados[1]	.Or.;
				"93966828" $ aDados[1]	// Postos Internos
				cPostLoj:=	SubStr(aDados[1],1,12)
				cTanque	:=	oDet[nX]:_prod:_comb:_encerrante:_nTanque:TEXT
				cComb	:=	Alltrim(oDet[nX]:_prod:_cProd:TEXT)
				cProdPos:=	Posicione("TQI",1,xFilial("TQI") + cPostLoj + cTanque + cComb,"TQI_PRODUT")
				nCm1Prod:=	Posicione("SB2",1,xFilial("SB2") + cProdPos + cTanque,"B2_CM1")
				nQtdProd:=	Val( oDet[nX]:_prod:_qCom:TEXT)
				aAdd( aProd,nCm1Prod) 				// 03- Valor Unitário (Postos Internos)
				aAdd( aProd,(nCm1Prod * nQtdProd) ) // 04- Valor Total	(Postos Internos)
			Else	//	Postos Externos
				aAdd( aProd, Val( oDet[nX]:_prod:_vUnCom:TEXT )) // 03- Valor Unitário
				aAdd( aProd, Val( oDet[nX]:_prod:_vProd:TEXT  )) // 04- Valor Total
			EndIf
			//	Fim da alteração por Dario Jr em: 27/04/2017
			aAdd( aProd, 	  oDet[nX]:_prod:_cProd:TEXT   ) // 05- Cod Prod
			//	Alterado por Dario Jr em: 28/04/2017
			//	OBJ:	Preencher Bomba e Tanque, quando é posto interno 
			If	"93273860" $ aDados[1]	.Or.;
				"93966828" $ aDados[1]	// Postos Internos
				aAdd( aProd, Val( oDet[nX]:_prod:_comb:_encerrante:_nBomba:TEXT   )) // 06- Nro Bomba
				aAdd( aProd, Val( oDet[nX]:_prod:_comb:_encerrante:_nTanque:TEXT  )) // 07- Nro Tanque
			Else	//	Postos Externos
				aAdd( aProd, 0	) // 06- Nro Bomba
				aAdd( aProd, 0	) // 07- Nro Tanque
			EndIF
			//	Fim da alteração por Dario Jr em: 27/04/2017
			If(XmlChildEx ( oDet[nX]:_prod ,"_VDESC")<>Nil)
				aAdd( aProd, Val( oDet[nX]:_prod:_vDesc:TEXT  )) // 08- Desconto
			Else
				aAdd( aProd, 0) // 08- Desconto
			EndIf
			// Ajusta Valores
			//aProd[5] := cValToChar(aProd[5])
			
			//U_showARRAY(aProd)
			
			// Ja existe registro com Placa + Data + Hora
			cQuery := "SELECT * " + cEnter
			cQuery += "FROM TR6010 TR6 " + cEnter
			cQuery += "WHERE D_E_L_E_T_ <> '*' " + cEnter 
			cQuery += "  AND TR6_FILIAL = '" + xFilial("TR6") + "' " + cEnter
			cQuery += "  AND TR6_PLACA  = '" +Upper(AllTrim(cPlaca)) + "' " + cEnter
			cQuery += "  AND TR6_DTABAS = '" + aDados[2] + "' " + cEnter
			cQuery += "  AND TR6_HRABAS = '" + aDados[3] + "' " + cEnter
			
			//MemoWrite("\XmlAbast\Logs\FB001MNT.txt", cQuery )
			
			aTR6 := {}
			aTR6 := U_Qry2Array(cQuery)
			
			If Empty(aTR6)    
					           // TQH_FILIAL + TQH_CODPOS + TQH_LOJA + TQH_SCODFR
				If TQH->(MsSeek( xFilial("TQH") + SubStr(aDados[1], 1, Len(aDados[1]) - 2 ) + AllTrim(aProd[5]) ) ) 

					cNum := GetSXENum("TR6", "TR6_NUMABA")
					
					cNumAnt := cValToChar(Val(cNum)-1)
					cNumAnt := PadL( cNumAnt , TamSX3( "TR6_NUMABA")[1] , "0")
					
					// Procura o motorista
					//	Alterado em 27/04/2017 por Dario Jr.
					//	OBJ: Se é posto interno e o motorista não informado, utilizar matrícula do Frentista
					//	Essa matrícula deve constar no parâmetro 'ZGT_MATABA'
					//	O conteúdo do parâmetro 'ZGT_MATABA' deve ser:
					//	'CODIGO GTF/MATRICULA PROTHEUS' exemplo: 001/100354
					If	"93273860" $ aDados[1]	.Or.	;
						"93966828" $ aDados[1]				// Postos Internos
						If !Empty(AllTrim(cMat))
							If AllTrim(cMat)	=	Substr(Supergetmv("ZGT_MATABA"),1,;
																AT('/',Supergetmv("ZGT_MATABA"))-1)
								cMotorista :=	Posicione("SRA",1,xFilial("SRA") +;
												Alltrim(Substr(Supergetmv("ZGT_MATABA"),;
														AT('/',Supergetmv("ZGT_MATABA"))+1,;
														10)),;
												"RA_CIC")
							Else
								cMotorista := StrZero(Val(cMat),6)
							EndIf
						Else
							//cMotorista := ""
							cMotorista := Posicione("SRA",1,xFilial("SRA") +;
												Alltrim(Substr(Supergetmv("ZGT_MATABA"),;
														AT('/',Supergetmv("ZGT_MATABA"))+1,;
														10)),;
												"RA_CIC")
						EndIf
					Else
						cMotorista := StrZero(Val(cMat),6)
					EndIf
					//	Fim da alteração em 27/04/2017 por Dario Jr.
					cMotorista := Posicione("DA4",1,xFilial("DA4") + cMotorista,"DA4->DA4_CGC")
					If	Empty( cMotorista )
						aAdd( aLog, {'Erro','007',"Motorista não encontrado",SubStr( aDados[1],1,8 ),SubStr( aDados[1],9,4 ),aDados[4],aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],aProd[5],aProd[1],aProd[2],aProd[3],aProd[4],cPlaca,cFrota,cKm,cMat ,cLinha,""})
					EndIf

					RecLock("TR6", .T.)
					TR6->TR6_FILIAL := xFilial("TR6")
					TR6->TR6_NUMABA := cNum
					TR6->TR6_PLACA  := Upper(AllTrim(cPlaca))
					TR6->TR6_CNPJ   := aDados[1]					
					
					// Alterado para o campo TQH_SCODFR - Bruno Silva TRS - 27/09/2016
					TR6->TR6_TIPCOM := fTipComb(TQH->TQH_CODCOM,TQH->TQH_SCODFR)  //TQH->TQH_CODCOM  // Tipo do Combustivel
					TR6->TR6_CPFMOT := cMotorista    	// CPF DO MOTORISTA CADASTRADO
					TR6->TR6_KMABAS := Val(cKm)
					TR6->TR6_QTDCOM := aProd[2]
					TR6->TR6_VLCOMB := (aProd[4] - aProd[8]) / aProd[2] //aProd[3]
					TR6->TR6_VLTOT  := aProd[4] - aProd[8]
					TR6->TR6_DTABAS := SToD(aDados[2])
					TR6->TR6_HRABAS := aDados[3]
					TR6->TR6_NABANT := cNumAnt
					
					TR6->TR6_CONVEN := fConven(TQH->TQH_CODCOM,AllTrim(aProd[5])) //Posicione("TQM",1,xFilial("TQM") + TQH->TQH_CODCOM + TQH->TQH_SCODFR, "TQM_CONVEN"  )
					
					If TQF->(dbSeek(xFilial("TQF") + aDados[1]))
						If TQF->TQF_TIPPOS == "2"
							TR6->TR6_BOMBA	:= StrZero(aProd[6],2)
							TR6->TR6_TANQUE := StrZero(aProd[7],2)
						EndIf					
					Else
						aAdd( aLog, {'Erro','008',"Posto não encontrado",SubStr( aDados[1],1,8 ),SubStr( aDados[1],9,4 ),aDados[4],aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],aProd[5],aProd[1],aProd[2],aProd[3],aProd[4],cPlaca,cFrota,cKm,cMat ,cLinha,""})
					EndIf				
					
					TR6->TR6_POSTO  := SubStr(aDados[1], 1, 8 ) 
					TR6->TR6_LOJA   := SubStr(aDados[1], 9, Len(aDados[1]) - 10 )
					
					TR6->TR6_ZCHVNF	:= oXml:_nfeProc:_protNFe :_infProt:_chNFe:TEXT				
					TR6->TR6_ZARQUI	:= Alltrim(aFiles[_i,01])
					MsUnlock()
					ConfirmSX8()

					//	Alterado por Dario Jr em: 27/11/2019
					//	Move arquivos processados para a pasta definida no parâmetro MV_XMLABA
					If	FRename( cFile, cDestino + '\Processados\' + Alltrim(aFiles[_i,01]))	<>	0
						aAdd( aLog, {'Erro','001'," Erro (" + AllTrim( STR( FERROR() ) ) + ") ao mover arquivo: " + cFile,SubStr( aDados[1],1,8 ),SubStr( aDados[1],9,4 ),aDados[4],aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],aProd[5],aProd[1],aProd[2],aProd[3],aProd[4],cPlaca,cFrota,cKm,cMat ,cLinha,"Pasta destino: " + cDestino + '\Processados\'})
					EndIf
					//	Fim da alteração por Dario Jr em: 27/11/2019
					aAdd( aLog, {'Processo','007'," Arquivo - " + cFile + " - importado com sucesso!",SubStr( aDados[1],1,8 ),SubStr( aDados[1],9,4 ),aDados[4],aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],aProd[5],aProd[1],aProd[2],aProd[3],aProd[4],cPlaca,cFrota,cKm,cMat ,cLinha,"Pasta destino: " + cDestino + '\Processados\'})
				Else
					If	FRename( cFile, cDestino + '\rejeitados\problema_produto\' + Alltrim(aFiles[_i,01]))	<>	0
						aAdd( aLog, {'Erro','001',"Erro (" + AllTrim( STR( FERROR() ) ) + ") ao mover arquivo: " + cFile,SubStr( aDados[1],1,8 ),SubStr( aDados[1],9,4 ),aDados[4],aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],aProd[5],aProd[1],aProd[2],aProd[3],aProd[4],cPlaca,cFrota,cKm,cMat,cLinha,"Pasta destino: " + cDestino + '\rejeitados\problema_produto\'})
					EndIf
						aAdd( aLog, {'Erro','009',"Código de produto/combustivel não encontrado",SubStr( aDados[1],1,8 ),SubStr( aDados[1],9,4 ),aDados[4],aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],aProd[5],aProd[1],aProd[2],aProd[3],aProd[4],cPlaca,cFrota,cKm,cMat,cLinha,"Pasta destino: " + cDestino + '\rejeitados\problema_produto\'})
				EndIf
			Else
				//	Alterado por Dario Jr em: 27/11/2019
				//	Move arquivos processados para a pasta definida no parâmetro MV_XMLABA
				If	FRename( cFile, cDestino + '\rejeitados\Ja_Existentes\' + Alltrim(aFiles[_i,01]))	<>	0
					aAdd( aLog, {'Erro','001'," Erro (" + AllTrim( STR( FERROR() ) ) + ") ao mover arquivo: " + cFile,SubStr( aDados[1],1,8 ),SubStr( aDados[1],9,4 ),aDados[4],aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],aProd[5],aProd[1],aProd[2],aProd[3],aProd[4],cPlaca,cFrota,cKm,cMat,cLinha,"Pasta destino: " + cDestino + "\rejeitados\Ja_Existentes\"})
				EndIf		
				//	Fim da alteração por Dario Jr em: 27/11/2019
				aAdd( aLog, {'Erro','001',"Registro já existente",SubStr( aDados[1],1,8 ),SubStr( aDados[1],9,4 ),aDados[4],aDados[7],aDados[2],aDados[3],aDados[5],aDados[6],aProd[5],aProd[1],aProd[2],aProd[3],aProd[4],cPlaca,cFrota,cKm,cMat,cLinha,"Pasta destino: " + cDestino + "\rejeitados\Ja_Existentes\"})
			EndIf
		Next nX	
	Next _i

	fCriaLog(aLog)

Return 


//-- Busca Convenio na tabela TQM
Static Function fTipComb(cCodComb,cConv)
	Local cCodCon := "4"
	Local cQry
	Local aRet := {}	
	Local nI	
	cQry := " SELECT TQM_CODCON "
	cQry += " FROM "+ RetSQLName("TQM") +" TQM "
	cQry += " WHERE TQM.D_E_L_E_T_ = '' "
	cQry += " AND TQM_FILIAL = '"+ xFilial("TQM") +"' "
	cQry += " AND TQM_CODCOM = '"+ cCodComb +"' "
	cQry += " AND TQM_CONVEN = '2' "		
	//MemoWrite("\XmlAbast\Logs\fTipComb.txt",cQry)		
	aRet := U_Qry2Array(cQry)
	If Len(aRet) > 0
		cCodCon := aRet[1,1]
		For nI := 1 To Len(aRet)
			If aRet[nI,1] == cConv
				cCodCon := aRet[1,1]
			EndIf	
		Next nI
	EndIf
Return cCodCon


//-- Busca Convenio na tabela TQM
Static Function fConven(cCodComb,cConv)
		Local cConven := "2"
		Local cQry
		Local aRet := {}		
		cQry := " SELECT TQM_CONVEN "
		cQry += " FROM "+ RetSQLName("TQM") +" TQM "
		cQry += " WHERE TQM.D_E_L_E_T_ = '' "
		cQry += " AND TQM_FILIAL = '"+ xFilial("TQM") +"' "
		cQry += " AND TQM_CODCOM = '"+ cCodComb +"' "
		cQry += " AND TQM_CODCON = '"+ cConv +"' "		
		//MemoWrite("\XmlAbast\Logs\aa.txt",cQry)		
		aRet := U_Qry2Array(cQry)
		If Len(aRet) > 0
			cConven := aRet[1,1]
		EndIf
Return cConven


Static Function fCriaLog(aVet)
	Local nI
	Local cDestino	:= GetMv("MV_XMLABA")
	Local cEnter 	:= CHR(13) + CHR(10)
	Local cLog	 	:= ""
	Local aInfWf	:=	{}
	
	cLog := "*************************************************************" + cEnter
	cLog += "          Log da Importação dos XMLs de abastecimentos       " + cEnter
	cLog += "*************************************************************" + cEnter
	cLog += "   Data: " + DToC(MsDate()) + "       Hora: " + Time()         + cEnter
	cLog += "*************************************************************" + cEnter
	cLog += " Pasta escolhida: " + cArqLog                                 + cEnter
	cLog += " Pasta destino: " + cDestino                                   + cEnter
	cLog += "*************************************************************" + cEnter

	Asort(aVet,,,{|x,y| x[4] > y[4] .and. x[2] > y[2] })

	For nI := 1 to Len(aVet)
		//cLog += AllTrim( aVet[nI]) + cEnter
		cLog	+=	'|'
		For nJ	:=	1	to	Len( aVet[ nI ] )
			cLog	+=	AllTrim( aVet[ nI,nJ ] ) + '|'		
		Next nJ
		cLog += cEnter
		//	Informações para e-mail
		If	( Upper(aVet[ nI,1 ])	=	'ERRO' )	.And.	( aVet[ nI,2 ]	$	'006|007|008|009' )	
			Aadd(aInfWf,aVet[ nI])
		EndIf
	Next nI
	
	If Len( aInfWf ) > 0
		//U_GTMNWF02('01',aInfWf)
		U_GnExXML1(aInfWf)
	EndIf
	
	MemoWrite("\XmlAbast\Logs\ProtheusImportacaoXmlAbastecimentos" + DToS(MsDate()) + Substr(Time(),1,2) + "-" + Substr(Time(),4,2) + ".log", cLog)
Return




//////////////////////////////////////////////////////////////////////

 
//-------------------------------------------------------------------
/*/{Protheus.doc} ExportaXML
Exportação XML
@author David
@since 27/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
User Function GnExXML1(aInf)
Local cArqLocal := ""
Local cXML      := ""
Local nHdl      := 0
 
//Nome do Arquivo
cArqLocal := "Arquivo.XML"//
 
//Cria uma arquivo vazio em disco
nHdl := Fcreate("\Data\"+cArqLocal)

//	Estrutura inicial de um arquivo xml
cXML += '<?xml version="1.0" encoding="UTF-8" ?>'

//	Definições para pacote office
cXML += '<?mso-application progid="Excel.Sheet"?>'										+ CRLF
cXML += '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" xmlns:c="urn:'	+ ;
		'schemas-microsoft-com:office:component:spreadsheet" xmlns:html="http://'		+ ;
		'www.w3.org/TR/REC-html40" xmlns:o="urn:schemas-microsoft-com:office:office"'	+ ;
		' xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet" xmlns:x2="http:'		+ ;
		'//schemas.microsoft.com/office/excel/2003/xml" xmlns:x="urn:schemas-microsoft'	+ ;
		'-com:office:excel" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">'		+ CRLF
cXML += '	<OfficeDocumentSettings xmlns="urn:schemas-microsoft-com:office:office">'	+ CRLF
cXML += '		<Colors>'																+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>3</Index>'												+ CRLF
cXML += '				<RGB>#000000</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>4</Index>'												+ CRLF
cXML += '				<RGB>#0000ee</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>5</Index>'												+ CRLF
cXML += '				<RGB>#006600</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>6</Index>'												+ CRLF
cXML += '				<RGB>#333333</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>7</Index>'												+ CRLF
cXML += '				<RGB>#808080</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>8</Index>'												+ CRLF
cXML += '				<RGB>#996600</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>9</Index>'												+ CRLF
cXML += '				<RGB>#c0c0c0</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>10</Index>'												+ CRLF
cXML += '				<RGB>#cc0000</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>11</Index>'												+ CRLF
cXML += '				<RGB>#ccffcc</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>12</Index>'												+ CRLF
cXML += '				<RGB>#dddddd</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>13</Index>'												+ CRLF
cXML += '				<RGB>#ffcccc</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>14</Index>'												+ CRLF
cXML += '				<RGB>#ffffcc</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '			<Color>'															+ CRLF
cXML += '				<Index>15</Index>'												+ CRLF
cXML += '				<RGB>#ffffff</RGB>'												+ CRLF
cXML += '			</Color>'															+ CRLF
cXML += '		</Colors>'																+ CRLF
cXML += '	</OfficeDocumentSettings>'													+ CRLF
//	Definições para o Excel ou LibreOffice	
cXML += '	<ExcelWorkbook xmlns="urn:schemas-microsoft-com:office:excel">'				+ CRLF
cXML += '		<WindowHeight>9000</WindowHeight>'										+ CRLF
cXML += '		<WindowWidth>13860</WindowWidth>'										+ CRLF
cXML += '		<WindowTopX>240</WindowTopX>'											+ CRLF
cXML += '		<WindowTopY>75</WindowTopY>'											+ CRLF
cXML += '		<ProtectStructure>False</ProtectStructure>'								+ CRLF
cXML += '		<ProtectWindows>False</ProtectWindows>'									+ CRLF
cXML += '	</ExcelWorkbook>'															+ CRLF
cXML += '	<Styles>'																	+ CRLF
cXML += '		<Style ss:ID="Default" ss:Name="Default"/>'								+ CRLF
cXML += '		<Style ss:ID="Heading_20__28_user_29_" ss:Name="Heading (user)">'		+ CRLF
cXML += '			<Font ss:Bold="1" ss:Color="#000000" ss:Size="24"/>'				+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Heading_20_1" ss:Name="Heading 1">'						+ CRLF
cXML += '			<Font ss:Bold="1" ss:Color="#000000" ss:Size="18"/>'				+ CRLF
cXML += '		</Style>'																+ CRLF 
cXML += '		<Style ss:ID="Heading_20_2" ss:Name="Heading 2">">'						+ CRLF
cXML += '			<Font ss:Bold="1" ss:Color="#000000" ss:Size="12"/>'				+ CRLF
cXML += '		</Style>'																+ CRLF 
cXML += '		<Style ss:ID="Text" ss:Name="Text"/>'									+ CRLF
cXML += '		<Style ss:ID="Note" ss:Name="Note">'									+ CRLF
cXML += '			<Borders>'															+ CRLF
cXML += '				<Border ss:Position="Bottom" ss:LineStyle="Continuous" '		+ ;
												'ss:Weight="1" ss:Color="#808080"/>'	+ CRLF
cXML += '				<Border ss:Position="Left" ss:LineStyle="Continuous" '			+ ;
												'ss:Weight="1" ss:Color="#808080"/>'	+ CRLF
cXML += '				<Border ss:Position="Right" ss:LineStyle="Continuous" '			+ ;
												'ss:Weight="1" ss:Color="#808080"/>'	+ CRLF
cXML += '				<Border ss:Position="Top" ss:LineStyle="Continuous" '			+ ;
											'ss:Weight="1" ss:Color="#808080"/>'		+ CRLF 
cXML += '			</Borders>'															+ CRLF
cXML += '			<Font ss:Color="#333333" ss:Size="10"/>'							+ CRLF
cXML += '			<Interior ss:Color="#ffffcc" ss:Pattern="Solid"/>'					+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Footnote" ss:Name="Footnote">'							+ CRLF
cXML += '			<Font ss:Color="#808080" ss:Italic="1" ss:Size="10"/>'				+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Hyperlink" ss:Name="Hyperlink">'							+ CRLF
cXML += '			<Font ss:Color="#0000ee" ss:Size="10" ss:Underline="Single"/>'		+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Status" ss:Name="Status"/>'								+ CRLF
cXML += '		<Style ss:ID="Good" ss:Name="Good">'									+ CRLF
cXML += '			<Font ss:Color="#006600" ss:Size="10"/>'							+ CRLF
cXML += '			<Interior ss:Color="#ccffcc" ss:Pattern="Solid"/>'					+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Neutral" ss:Name="Neutral">'								+ CRLF
cXML += '			<Font ss:Color="#996600" ss:Size="10"/>'							+ CRLF
cXML += '			<Interior ss:Color="#ffffcc" ss:Pattern="Solid"/>'					+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Bad" ss:Name="Bad">'										+ CRLF
cXML += '			<Font ss:Color="#cc0000" ss:Size="10"/>'							+ CRLF
cXML += '			<Interior ss:Color="#ffcccc" ss:Pattern="Solid"/>'					+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Warning" ss:Name="Warning">'								+ CRLF
cXML += '			<Font ss:Color="#cc0000" ss:Size="10"/>'							+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Error" ss:Name="Error">'									+ CRLF
cXML += '			<Font ss:Bold="1" ss:Color="#ffffff" ss:Size="10"/>'				+ CRLF
cXML += '			<Interior ss:Color="#cc0000" ss:Pattern="Solid"/>'					+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Accent" ss:Name="Accent">'								+ CRLF
cXML += '			<Font ss:Bold="1" ss:Color="#000000" ss:Size="10"/>'				+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Accent_20_1" ss:Name="Accent 1">'							+ CRLF
cXML += '			<Font ss:Bold="1" ss:Color="#ffffff" ss:Size="10"/>'				+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Accent_20_2" ss:Name="Accent 2">'							+ CRLF
cXML += '			<Font ss:Bold="1" ss:Color="#ffffff" ss:Size="10"/>'				+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="Accent_20_3" ss:Name="Accent 3">'							+ CRLF
cXML += '			<Font ss:Bold="1" ss:Color="#000000" ss:Size="10"/>'				+ CRLF
cXML += '		</Style>'																+ CRLF
cXML += '		<Style ss:ID="co1"/>'													+ CRLF
cXML += '		<Style ss:ID="ta1"/>'													+ CRLF
cXML += '	</Styles>'																	+ CRLF
//	Identificação da Planilha
cXML += '	<ss:Worksheet ss:Name="' + 'REGISTROS_REJEITADOS' + '">'					+ CRLF
//	Montagem da Tabela
cXML += '		<Table ss:StyleID="ta1">'												+ CRLF
cXML += '			<Column ss:Span="2" ss:Width="64.0063"/>'							+ CRLF
//	Cabeçalho da Tabela
cXML += '			<Row ss:Height="12.8126">'											+ CRLF
For nx = 1	To	Len( aInf[ 1 ] )
	cXML += '				<Cell>'														+ CRLF
	If !empty(aInf[1,nx])
		cXML += '					<Data ss:Type="String">' + aInf[1,nx] + '</Data>'	+ CRLF
	Else
		cXML += '					<Data ss:Type="String">' + aInf[1] + '</Data>'		+ CRLF
	EndIf
	cXML += '				</Cell>'													+ CRLF
Next nx
cXML += '			</Row>'																+ CRLF
//	Itens da Tabela
For nx = 2	To	Len( aInf )
	cXML += '			<Row ss:Height="12.8126">'										+ CRLF
	For ny = 1	To	Len( aInf[ nx ] )
		cXML += '				<Cell>'													+ CRLF
		cXML += '					<Data ss:Type="String">' + aInf[nx,ny] + '</Data>'	+ CRLF
		cXML += '				</Cell>'												+ CRLF
	next ny
	cXML += '			</Row>'															+ CRLF
Next nx
cXML += '		</Table">'																+ CRLF
cXML += '		<x:WorksheetOptions/>'													+ CRLF
cXML += '	</ss:Worksheet>'															+ CRLF
cXML += '	</Workbook>'																+ CRLF

//Função escreve no arquivo TXT
FWRITE(nHdl,cXML)               
//Fecha o arquivo em disco
FCLOSE(nHdl)
 
//Copia o arquivo da pasta \DATA\ do protheus para a maquina local.
If CpyS2T( "\Data\"+cArqLocal, "C:\temp\", .F. )
    //Excluir arquivo em disco da pasta \DATA\ para não ocupar espaço do servidor
    If FERASE("\Data\"+cArqLocal) == -1
        MsgStop('Falha na deleção do Arquivo')
    Else
        //Apresenta mensagem informando que foi exportado
        MSGALERT("Arquivos exportados com sucesso.", "Exportação")//"Arquivos exportados com sucesso." - "Exportação"
    EndIf
Else
    MsgStop('Não foi possível copiar o arquivo do servidor para computador local.')
EndIf  
             
Return
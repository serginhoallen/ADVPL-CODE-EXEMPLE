#INCLUDE 'Protheus.ch'
#INCLUDE 'TOPConn.ch'
#INCLUDE "FWMVCDEF.CH"         
#INCLUDE "FWCOMMAND.CH"         
#INCLUDE "FILEIO.CH"

#DEFINE DC_NUMNFC 01
#DEFINE DC_SERNFC 02
#DEFINE DC_CODEMB 03
#DEFINE DC_EMINFC 04
#DEFINE DC_PESO   05
#DEFINE DC_VALMER 06
#DEFINE DC_CF     07

Static lTMSCPDOC   := ExistBlock("TMSCPDOC")  //-- Permite manipular o array de campos nao obrigatorios na gravacao automatica do documento de transporte.
Static a_Posicion  := {}

                                                                                                                  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | AMBA015 	  ³Autor ³ Experfite		               |Data ³ 18/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Importacao de XML de CT-e                                        ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ AMBIPAR                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
User Function AMBA015( aParam )
//-- FormBatch
Local cPerg     := "AMBA015"
Local aSays		 := {}
Local aButtons	 := {}
Local nOpca     := 0
Local cPathR    := ''
Private DIRXML  := ""
Private DIRALER := "NEW\"
Private DIRLIDO := "OLD\"
Private DIRERRO := "ERR\" 
Private cCadastro := 'Importação de CT-e'
Private nAtuChv   := 0

AjustaSX1( cPerg )

Pergunte( cPerg, .F. )

Aadd( aSays, "Este programa tem como objetivo, realizar a importação de ")   
Aadd( aSays, "CT-es através de XMLs." )                             
	
Aadd( aButtons, { 5, .T., {|| Pergunte(cPerg) } } )
Aadd( aButtons, { 1, .T., {|o| nOpca := 1, o:oWnd:End() } } )
Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )
	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1	
	cPathR := AllTrim(mv_par01)
	nAtuChv:= mv_par02
	If Substr(cPathR,Len(cPathR),1) <> '\'
		cPathR += '\'
	EndIf		
	DIRXML := cPathR    
	If !ExistDir(DIRXML)
		MakeDir(DIRXML)
		MakeDir(DIRXML+DIRALER)
		MakeDir(DIRXML+DIRLIDO)
		MakeDir(DIRXML+DIRERRO)
	EndIf
	Processa( { | lEnd | U_AMA15Prc( @lEnd ) }, cCadastro, 'Processando', .T. ) 
EndIf	
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AMA15Prc ºAutor  ³ Experfite      	 º Data ³  20/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Processamento da leitura dos XML´s                         º±±
±±º			 ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR 			                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMA15Prc( lEnd )

Local aFiles  := {}
Local nX      := 0
Local aMsgErr := {}
Local aVisErr := {} 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa importacao dos arquivos baixados		      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFiles := Directory(DIRXML+DIRALER+"*cte.xml")
If Empty(aFiles)
	AAdd(aMsgErr,{' Não existem arquivos para processar','00',''}) 
	lProces := .F.
Else	
	ProcRegua( Len(aFiles) )
	For nX := 1 To Len(aFiles)
		IncProc()
		//-- Cancelado pelo operador.
		If lEnd
			Exit
		EndIf
		ImpXML_Cte(aFiles[nX,1],@aMsgErr)
	Next nX
EndIf
If	!Empty( aMsgErr )
	AaddMsgErr( aMsgErr, @aVisErr)
	TmsMsgErr( aMsgErr )
Else
	MsgAlert('Importação CT-e realizada com sucesso')
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpXML_CteºAutor  ³Demetrio Fontes 	 º Data ³  14/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para leitura de XMLs de NFe no diretorio de downloadº±±
±±º			 ³ e geracao da pre-nota de entrada.						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpXML_Cte(cFile,aMsgErr)
Local cXML       := ""
Local cError     := ""
Local cWarning   := ""
Local cTabEmit   := ""
Local cCGCEmit   := ""
Local lFound     := .F.
Local lProces    := .T.
Local lDelFile   := .T.
Local nX		     := 0
Local nY		     := 0
Local nI         := 0
Local oAuxXML    := NIL
Local oXML	     := NIL
Local cXMLOri	  := ""
Local cStrXML	  := ""
Local nHandle	  := 0
Local nLength	  := 0
Local aSm0		  := FWLoadSM0() 
Local aItContrat := {}
Local nPosRet    := 0
Local nElem      := 0
Local cDocTms    := ''
Local cPrdTms    := ''
Local	cCusto     := ''
Local cItCta     := ''
Local cClVl      := ''
Local lTemSA7    := .F.
Local xy

Private cCliRem  := ''
Private cLojRem  := ''
Private cCliDes  := ''
Private cLojDes  := ''
Private cCliDev  := ''
Private cLojDev  := ''
Private dDatEmi  := ''
Private cDevFre  := ''
Private cDoc     := ''
Private cChvCte  := ''  //-- 22/Mai/2014: Daniel Leme
Private cSerie   := ''
Private cCdrOri  := ''
Private cCdrDes  := ''
Private cMunIni  := ''
Private cUfIni   := ''
Private cMunFim  := '' 
Private cUfFim   := ''  
Private cTomador := ''   
Private cCodPro  := Padr(SuperGetMv('MV_PROGEN',,''),Len(DTC->DTC_CODPRO))
Private cCodEmb  := ''        
Private nValMer  := 0
Private cCodEmb  := ''
Private nPeso    := 0
Private nValFre  := 0
Private nValImp  := 0
Private nValTot  := 0
Private cCodPas  := '01'
Private cTabFre  := '0001'
Private cTipTab  := '01'
Private cServic  := ''
Private cTipFre  := ''
Private cSerTms  := '3'
Private cTipTra  := '1'
Private cNumNFC  := ''
Private cSerNFC  := Space(Len(DTC->DTC_SERNFC))
Private dEmiNFC  := CTod('')
Private cCF      := '000'
Private aDocNFC  := {}

If !File(DIRXML+DIRALER+cFile)
	AAdd(aMsgErr,{cFile+' Arquivo inexistente.','00',''}) 
	lProces := .F.
Else
	nHandle := FOpen(DIRXML +DIRALER +cFile)
	nLength := FSeek(nHandle,0,FS_END)
	FSeek(nHandle,0)
	If nHandle > 0
		FRead(nHandle, cXMLOri, nLength)
		FClose(nHandle)
		If !Empty(cXMLOri)
			If SubStr(cXMLOri,1,1) != "<"
				nPosPesq := At("<",cXMLOri)
				cXMLOri  := SubStr(cXMLOri,nPosPesq,Len(cXMLOri))		// Remove caracteres estranhos antes da abertura da tag inicial do arquivo
			EndIf
		EndIf
		cXML := EncodeUtf8(cXMLOri)

		// Verifica se o encode ocorreu com sucesso, pois alguns caracteres especiais provocam erro na funcao de encode, neste caso e feito o tratamento pela funcao A140IRemASC
		If Empty(cXML)
			cStrXML := cXMLOri
			cXMLOri := A140IRemASC(cStrXML)
			cXML    := EncodeUtf8(cXMLOri)  
		EndIf
		If Empty(cXML)
			cXML := cXMLOri
		EndIf
	Else
		AAdd(aMsgErr,{cFile+' Arquivo inexistente.','00',''}) 
		lProces := .F.
	EndIf
	//-- Nao processa conhecimentos de transporte
	If !("</CTE>" $ Upper(cXML))
		lProces := .F.
	EndIf
	If lProces
		oFullXML := XmlParser(cXML,"_",@cError,@cWarning)
		//-- Erro na sintaxe do XML
		If Empty(oFullXML) .Or. !Empty(cError)
			AAdd(aMsgErr,{cFile+' Erro de sintaxe no arquivo XML: '+cError,'00',''}) 
			lProces := .F.
		Else			
			oXML    := oFullXML
			oAuxXML := oXML			
			While !lFound
				oAuxXML := XmlChildEx(oAuxXML,"_CTE")
				If !(lFound := oAuxXML # NIL)
					For nX := 1 To XmlChildCount(oXML)
						oAuxXML  := XmlChildEx(XmlGetchild(oXML,nX),"_CTE")
						lFound := oAuxXML:_InfCte# Nil
						If lFound
							oXML := oAuxXML
							Exit
						EndIf
					Next nX
				EndIf				
				If lFound
					oXML := oAuxXML
					Exit
				EndIf
			EndDo			
			oAuxXml := XmlChildEx(oXml,"_INFCTE")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Emitente				   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			If XmlChildEx(oAuxXml:_EMIT,"_CNPJ") # NIL
				cCGCEmit := oAuxXml:_EMIT:_CNPJ:TEXT
			Else
				cCGCEmit := oAuxXml:_EMIT:_CPF:TEXT
			EndIf	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Remetente  			   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If XmlChildEx(oAuxXml:_REM,"_CNPJ") # NIL
				cCGCRem := oAuxXml:_REM:_CNPJ:TEXT
			Else
				cCGCRem := oAuxXml:_REM:_CPF:TEXT
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Destinatario			   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If XmlChildEx(oAuxXml:_DEST,"_CNPJ") # NIL
				cCGCDes := oAuxXml:_DEST:_CNPJ:TEXT
			Else
				cCGCDes := oAuxXml:_DEST:_CPF:TEXT
			EndIf
			SA1->(dbSetOrder(3))
			If SA1->(!dbSeek(xFilial('SA1')+cCGCRem))
				AAdd(aMsgErr,{cFile+' Remetente não cadastrado CNPJ: '+cCGCRem,'00',''}) 
				lProces := .F.
			Else
				cCliRem := SA1->A1_COD
				cLojRem := SA1->A1_LOJA
			EndIf
			If SA1->(!dbSeek(xFilial('SA1')+cCGCDes)) 				
				AAdd(aMsgErr,{cFile+' Destinatário não cadastrado CNPJ: '+cCGCDes,'00',''}) 
				lProces := .F.
			Else
				cCliDes := SA1->A1_COD
				cLojDes := SA1->A1_LOJA
			EndIf
			SA1->(dbSetOrder(1))
			If AllTrim(SM0->M0_CGC) <> AllTrim(cCGCEmit)
				If (nFilImp := (ASCan(aSm0,{|x| x[SM0_CGC] == AllTrim(cCGCEmit) })) )>0
					If cEmpAnt == aSm0[nFilImp,SM0_GRPEMP]						 
						cFilAnt := aSm0[nFilImp,SM0_CODFIL]
					Else
						AAdd(aMsgErr,{cFile+' Emitente não encontrado CNPJ: '+cCGCEmit,'00',''}) 
						lProces  := .F.
						lDelFile	:= .F.
					EndIf	   						                  
				Else
					AAdd(aMsgErr,{cFile+' Emitente não encontrado CNPJ: '+cCGCEmit,'00',''}) 
					lProces  := .F.
					lDelFile	:= .F.
				EndIf
			EndIf					
		EndIf			
	EndIf
EndIf
If lProces
	cDoc    := StrZero(Val(AllTrim(oXML:_InfCte:_Ide:_nCT:Text)),TamSx3("DT6_DOC")[1])
	cChvCte := PadR(Substr(oXML:_InfCte:_Id:Text,4),TamSX3("DT6_CHVCTE")[1])    //-- Daniel Leme, 22/Mai: a chave no XML é precedida pela literal "CTe"
	cSerie  := PadR(oXML:_InfCte:_Ide:_Serie:Text,TamSX3("DT6_SERIE")[1])
	cMunIni := Substr(oXML:_InfCte:_Ide:_cMunIni:Text,3,TamSX3("DUY_CODMUN")[1])
	xMunIni := oXML:_InfCte:_Ide:_xMunIni:Text 
	cUfIni  := oXML:_InfCte:_Ide:_UfIni:Text
	cMunFim := Substr(oXML:_InfCte:_Ide:_cMunFim:Text,3,TamSX3("DUY_CODMUN")[1]) 
	xMunFim := oXML:_InfCte:_Ide:_xMunFim:Text 
	cUfFim  := oXML:_InfCte:_Ide:_UfFim:Text  
	cTomador:= oXML:_InfCte:_Ide:_Toma3:_Toma:Text   
	dDatEmi := StoD(Padr(StrTran(AllTrim(oXML:_InfCte:_Ide:_dhEmi:Text),"-",""),8))
	
   If ValType(XmlChildEx(oXML:_InfCTe,"_INFCTENORM")) <> "U" .And. ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm,"_INFDOC")) <> "U" 
	   If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc,"_INFOUTROS")) == "A"     
	   	For nY := 1 To Len(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros) 
				cNumNFC := ''
				dEmiNFC := dDatEmi  
				cSerNFC := Space(Len(DTC->DTC_SERNFC))
				cCF     := '000'
				nValMer := 0
				If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY],"_NDOC")) == "O"
	   			cNumNFC := oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY]:_nDoc:Text
					nPosRet := At('/',cNumNFC) 
					If nPosRet == 0
						nPosRet := At('-',cNumNFC)
					EndIf						 
					If nPosRet > 0
						cNumNFC := Substr(cNumNFC,1,nPosRet - 1)
					EndIf											
					cNumNFC := StrTran(cNumNFC,'.','')											
					cNumNFC := StrZero(Val(cNumNFC),Len(DTC->DTC_NUMNFC))
				Else
					cNumNFC := StrZero(Val(cDoc),Len(DTC->DTC_NUMNFC)) 
				EndIf					
				If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY],"_DEMI" )) == "O"
					dEmiNFC := StoD(Padr(StrTran(AllTrim(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY]:_dEmi:Text),"-",""),8))  					
				EndIf
				If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY],"_SERIE")) == "O"
					cSerNFC := Padr(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY]:_Serie:Text,Len(DTC->DTC_SERNFC))
				EndIf
				If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY],"_NCFOP")) == "O"
					cCF     := Padr(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY]:_nCfop:Text,Len(DTC->DTC_CF))
				EndIf
				If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY],"_VDOCFISC")) == "O"
					nValMer := Val(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros[nY]:_vDocFisc:Text)
	   		EndIf
		   	Aadd(aDocNFC,Array(7))
	   		nElem := Len(aDocNFC)
   			aDocNFC[nElem,DC_NUMNFC] := cNumNFC
   			aDocNFC[nElem,DC_SERNFC] := cSerNFC
   			aDocNFC[nElem,DC_CODEMB] := ''
   			aDocNFC[nElem,DC_EMINFC] := dEmiNFC
   			aDocNFC[nElem,DC_PESO  ] := 0
   			aDocNFC[nElem,DC_VALMER] := nValMer
   			aDocNFC[nElem,DC_CF    ] := cCF
			Next nY
		ElseIf ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc,"_INFOUTROS")) == "O"
			If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros,"_NDOC")) == "O"
   			cNumNFC := oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros:_nDoc:Text
				nPosRet := At('/',cNumNFC) 
				If nPosRet == 0
					nPosRet := At('-',cNumNFC)
				EndIf						 
				If nPosRet > 0
					cNumNFC := Substr(cNumNFC,1,nPosRet - 1)
				EndIf											
				cNumNFC := StrTran(cNumNFC,'.','')											
				cNumNFC := StrZero(Val(cNumNFC),Len(DTC->DTC_NUMNFC))
			Else
				cNumNFC := StrZero(Val(cDoc),Len(DTC->DTC_NUMNFC)) 
			EndIf					
			If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros,"_DEMI" )) == "O"
				dEmiNFC := StoD(Padr(StrTran(AllTrim(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros:_dEmi:Text),"-",""),8))  					
			EndIf
			If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros,"_SERIE")) == "O"
				cSerNFC := Padr(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros:_Serie:Text,Len(DTC->DTC_SERNFC))
			EndIf
			If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros,"_NCFOP")) == "O"
				cCF     := Padr(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros:_nCfop:Text,Len(DTC->DTC_CF))
			EndIf
			If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros,"_VDOCFISC")) == "O"
				nValMer := Val(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfOutros:_vDocFisc:Text)
   			EndIf
		ElseIf ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc,"_INFNFE")) == "O"
			If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfNfe,"_CHAVE")) == "O"
   			cNumNFC := Substr(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_InfNfe:_Chave:Text,26,9)
				dEmiNFC := dDatEmi  					
			EndIf					
		ElseIf ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc,"_INFNFE")) == "A"
			For nY := 1 To Len(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_INFNFE) 
				cNumNFC := ''
				dEmiNFC := dDatEmi  
				cSerNFC := Space(Len(DTC->DTC_SERNFC))
				cCF     := '000'
				nValMer := 0
				If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_INFNFE[nY],"_CHAVE")) == "O" 
					cNumNFC := Substr(oXML:_InfCTe:_InfCTeNorm:_InfDoc:_INFNFE[nY]:_Chave:Text,26,9)			
				EndIf
				Aadd(aDocNFC,Array(7))
				nElem := Len(aDocNFC)
				aDocNFC[nElem,DC_NUMNFC] := cNumNFC
				aDocNFC[nElem,DC_SERNFC] := cSerNFC
				aDocNFC[nElem,DC_CODEMB] := ''
				aDocNFC[nElem,DC_EMINFC] := dEmiNFC
				aDocNFC[nElem,DC_PESO  ] := 0
				aDocNFC[nElem,DC_VALMER] := nValMer
				aDocNFC[nElem,DC_CF    ] := cCF				
			Next nY
		EndIf		
	ElseIf ValType(XmlChildEx(oXML:_InfCTe,"_REM")) == "O" .And. ValType(XmlChildEx(oXML:_InfCTe:_Rem,"_INFNF")) == "O"
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfNF,"_NDOC")) == "O"
   		cNumNFC := oXML:_InfCTe:_Rem:_InfNF:_nDoc:Text
			nPosRet := At('/',cNumNFC) 
			If nPosRet == 0
				nPosRet := At('-',cNumNFC)
			EndIf						 
			If nPosRet > 0
				cNumNFC := Substr(cNumNFC,1,nPosRet - 1)
			EndIf
			cNumNFC := StrTran(cNumNFC,'.','')											
			cNumNFC := StrZero(Val(cNumNFC),Len(DTC->DTC_NUMNFC))
		EndIf					
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfNF,"_DEMI" )) == "O"
			dEmiNFC := StoD(Padr(StrTran(AllTrim(oXML:_InfCTe:_Rem:_InfNF:_dEmi:Text),"-",""),8))  					
		EndIf
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfNF,"_SERIE")) == "O"
			cSerNFC := Padr(oXML:_InfCTe:_Rem:_InfNF:_Serie:Text,Len(DTC->DTC_SERNFC))
		EndIf
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfNF,"_NCFOP")) == "O"
			cCF     := Padr(oXML:_InfCTe:_Rem:_InfNF:_nCfop:Text,Len(DTC->DTC_CF))
		EndIf
	ElseIf ValType(XmlChildEx(oXML:_InfCTe,"_REM")) == "O" .And. ValType(XmlChildEx(oXML:_InfCTe:_Rem,"_INFOUTROS")) == "O"
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfOutros,"_NDOC")) == "O"
   		cNumNFC := oXML:_InfCTe:_Rem:_InfOutros:_nDoc:Text
			nPosRet := At('/',cNumNFC) 
			If nPosRet == 0
				nPosRet := At('-',cNumNFC)
			EndIf						 
			If nPosRet > 0
				cNumNFC := Substr(cNumNFC,1,nPosRet - 1)
			EndIf											
			cNumNFC := StrTran(cNumNFC,'.','')											
			cNumNFC := StrZero(Val(cNumNFC),Len(DTC->DTC_NUMNFC))
		EndIf					
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfOutros,"_DEMI" )) == "O"
			dEmiNFC := StoD(Padr(StrTran(AllTrim(oXML:_InfCTe:_Rem:_InfOutros:_dEmi:Text),"-",""),8))  					
		EndIf
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfOutros,"_SERIE")) == "O"
			cSerNFC := Padr(oXML:_InfCTe:_Rem:_InfOutros:_Serie:Text,Len(DTC->DTC_SERNFC))
		EndIf
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfOutros,"_NCFOP")) == "O"
			cCF     := Padr(oXML:_InfCTe:_Rem:_InfOutros:_nCfop:Text,Len(DTC->DTC_CF))
		EndIf
		If ValType(XmlChildEx(oXML:_InfCTe:_Rem:_InfOutros,"_VDOCFISC")) == "O"
			nValMer := Val(oXML:_InfCTe:_Rem:_InfOutros:_vDocFisc:Text)
   	EndIf
	EndIf
	If Empty(aDocNFC)
   	Aadd(aDocNFC,Array(7))
  		nElem := 1
   	aDocNFC[nElem,DC_NUMNFC] := cNumNFC
   	aDocNFC[nElem,DC_SERNFC] := cSerNFC
   	aDocNFC[nElem,DC_CODEMB] := ''
   	aDocNFC[nElem,DC_EMINFC] := dEmiNFC
   	aDocNFC[nElem,DC_PESO  ] := 0
   	aDocNFC[nElem,DC_VALMER] := nValMer
   	aDocNFC[nElem,DC_CF    ] := cCF
	EndIf		
	If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfCarga,"_INFQ")) == "A"			
		For nI := 1 To Len(aDocNFC) 
			If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ[nI],"_TPMED" )) == "O"
				aDocNFC[nI,DC_CODEMB] := oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ[nI]:_tpMed:Text
			EndIf
			If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ[nI],"_QCARGA")) == "O"
				aDocNFC[nI,DC_PESO  ] := Val(oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ[nI]:_qCarga:Text)
			EndIf
		Next nI
	ElseIf ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfCarga,"_INFQ")) == "O"
		If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ,"_TPMED" )) == "O"
			If Len(aDocNFC) > 1
				For xy := 1 to Len(aDocNFC)
					aDocNFC[xy,DC_CODEMB] := oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ:_tpMed:Text
				Next xy	
			Else
				aDocNFC[1,DC_CODEMB] := oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ:_tpMed:Text
			EndIf	
		EndIf
		If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ,"_QCARGA")) == "O"
			If Len(aDocNFC) > 1
				For xy := 1 to Len(aDocNFC)
					nPeso:= Round(Val(oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ:_qCarga:Text) / Len(aDocNFC),2)
					aDocNFC[xy,DC_PESO  ] := nPeso
				Next xy	
			Else
				aDocNFC[1,DC_PESO  ] := Val(oXML:_InfCTe:_InfCTeNorm:_InfCarga:_InfQ:_qCarga:Text)
			EndIf	
		EndIf
	EndIf
	//-- Verifica se existe valor de mercadoria. Caso não tenha, verifica sem tem valor na Tag vCarga	
	If Ascan(aDocNFC,{ | e | e[DC_VALMER] == 0 }) > 0
		If ValType(XmlChildEx(oXML:_InfCTe:_InfCTeNorm:_InfCarga,"_VCARGA")) == "O" .And. Len(aDocNFC) > 0
			aDocNFC[1,DC_VALMER] := Val(oXML:_InfCTe:_InfCTeNorm:_InfCarga:_vCarga:Text)
		EndIf
	EndIf							 
	If ValType(XmlChildEx(oXML:_InfCTe:_Imp:_ICMS,"_ICMS00")) == "O"
		nValFre := Val(oXML:_InfCTe:_Imp:_ICMS:_ICMS00:_vBC:Text)
		nValImp := Val(oXML:_InfCTe:_Imp:_ICMS:_ICMS00:_vICMS:Text)
	EndIf
	If ValType(XmlChildEx(oXML:_InfCTe:_vPrest,"_VTPREST")) == "O"
		nValTot := Val(oXML:_InfCTe:_vPrest:_vTPrest:Text)
	EndIf

	//Substituição Tributária
	If ValType(XmlChildEx(oXML:_InfCTe:_Imp:_ICMS,"_ICMS45")) == "O"
		nValFre := nValTot
		nValImp := 0
	EndIf
	
	If cTomador == '0'
		cCliDev  := cCliRem
		cLojDev  := cLojRem
		cDevFre  := '1'
		cTipFre  := '1'
	Else
		cCliDev := cCliDes
		cLojDev := cLojDes
		cDevFre := '2' 
		cTipFre := '2'
	EndIf				
	//-- Verifica se a NF foi informada	
	If Ascan(aDocNFC,{ | e | !Empty(e[DC_NUMNFC]) }) == 0
		AAdd(aMsgErr,{cFile+' No. da nota fiscal não informado: '+cCGCRem,'00',''}) 
		lProces := .F.
	EndIf
	DUY->(dbSetOrder(6))
	If DUY->(!dbSeek(xFilial('DUY')+cUfIni+cMunIni))
		AAdd(aMsgErr,{cFile+' Municipio de origem não cadastrado: '+U_AMA15Uf(cUfIni)+cMunIni+' '+xMunIni+'/'+cUfIni,'00',''})
		lProces := .F.
	Else
		cCdrOri := DUY->DUY_GRPVEN
	EndIf
	If DUY->(!dbSeek(xFilial('DUY')+cUfFim+cMunFim))
		AAdd(aMsgErr,{cFile+' Municipio de destino não cadastrado: '+U_AMA15Uf(cUfFim)+cMunFim+' '+xMunFim+'/'+cUfFim,'00',''})
		lProces := .F.
	Else
		cCdrDes := DUY->DUY_GRPVEN
	EndIf
	SX5->(dbSetOrder(1))
	If SX5->(!dbSeek(xFilial('SX5')+'MG'+cCodEmb))
		AAdd(aMsgErr,{cFile+' Código de embalagem não cadastrado: '+cCodEmb,'00',''})
		lProces := .F.
	EndIf	
	If fTMSPesqSrv('DTC', cCliDev, cLojDev, cSerTms, cTipTra, @aItContrat,.F.,	cTipFre,.F.,,,,,,,cCdrOri, cCdrDes)
	 //  cServic := "013" //aItContrat[1,3]
		If Len(aItContrat) > 0
			cServic := aItContrat[1,3]
		else
			cServic := "013"
		EndIf	
	Else

	//	AAdd(aMsgErr,{cFile+' Erro ao localizar serviço de negociação para o cliente: '+cCliDev+'/'+cLojDev,'00',''})
	//	lProces := .F.
	EndIf

	If Empty(Posicione('SA1',1,xFilial('SA1')+cCliDev+cLojDev,'A1_SATIV1'))
		AAdd(aMsgErr,{cFile+' Segmento não preenchido do cliente: '+cCliDev+'/'+cLojDev,'00',''})
		lProces := .F.
	Else
		DY5->(dbSetOrder(2))
		If DY5->(!dbSeek(xFilial('DY5')+SA1->A1_SATIV1))
			AAdd(aMsgErr,{cFile+' Não existe amarração com CFOP para o segmento '+SA1->A1_SATIV1+' do cliente: '+cCliDev+'/'+cLojDev,'00',''})
			lProces := .F.
		EndIf			
	EndIf  
	If lProces
	   //-- Verifica centro de custo do cliente	   
	   cDocTms := Posicione('DC5',1,xFilial('DC5')+cServic,'DC5_DOCTMS')
	   If Empty(cDocTms)
	   	   cServic := "999"
	   	   cDocTms := Posicione('DC5',1,xFilial('DC5')+cServic,'DC5_DOCTMS') //serviço fixo com 999 
	   EndIf	

	   cPrdTms := Posicione('DUI',1,xFilial('DUI')+cDocTms,'DUI_CODPRO')
		SA7->(dbSetOrder(1))
		If SA7->(dbSeek(xFilial('SA7')+cCliDev+cLojDev+cPrdTms))
			lTemSA7 := .T.
		Else
			cCliGen := AllTrim(SuperGetMv('MV_CLIGEN',,''))
			If !Empty(cCliGen) 
				lTemSA7 := SA7->(dbSeek(xFilial('SA7')+cCliGen+cPrdTms))
			EndIf
		EndIf
		If lTemSA7
			cCusto := SA7->A7_XCC
			cItCta := SA7->A7_XITCTA
			cClVl  := SA7->A7_XCLVL
		EndIf
		If Empty(cCusto) .Or. Empty(cItCta) .Or. Empty(cClVl)
		  	AAdd(aMsgErr,{cFile+' Centro de Custo não preenchido do cliente: '+cCliDev+'/'+cLojDev,'00',''})
			lProces := .F.
		EndIf   
	EndIf
	If lProces
		U_AMA15Imp(@lProces,aMsgErr)
		If !lProces
			AAdd(aMsgErr,{cFile+' Erro de importação','00',''})
		EndIf			
	EndIf
EndIf

If lProces
	//-- Move arquivo para pasta dos lidos
	Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRLIDO+cFile)
	FErase(DIRXML+DIRALER+cFile)
Else 
	If lDelFile
		//-- Move arquivo para pasta dos erros
		Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRERRO+cFile)
		FErase(DIRXML+DIRALER+cFile)
	EndIf		
EndIf

// ------------------------------------------------------------------------------------------ //
// Limpa o Objeto: oFullXMl Conforme orientado pelo Framework, se faz necessário a utilização //
// do DesClassIntf para que o Objeto realmente seje limpo.                                    //
// Caso contrário, em situações onde existir um grande numero de XMLS Parseados, ocorrera a   //
// mensagem: XML dynamic Nodes Overflow                                                       //
// Antes de executar o comando: DesClassIntf, coloque o objeto como NIL                       //
// ------------------------------------------------------------------------------------------ //
oXML	  :=Nil
oAuxXml :=Nil
oFullXML:=Nil
DelClassIntf()

Return lProces


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AMA15Uf  ºAutor  ³ Experfite          º Data ³  12/18/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o estado a partir do codigo do estado              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMA15Uf( cCdUF )

Local nPos := 0 
Local cRet := ''
Local aUF  := {}

Aadd(aUF,{"AC","12","1"})
Aadd(aUF,{"AL","27","2"})
Aadd(aUF,{"AM","13","3"})
Aadd(aUF,{"AP","16","4"})
Aadd(aUF,{"BA","29","5"})
Aadd(aUF,{"CE","23","6"})
Aadd(aUF,{"DF","53","7"})
Aadd(aUF,{"ES","32","8"})
Aadd(aUF,{"GO","52","9"})
Aadd(aUF,{"MA","21","A"})
Aadd(aUF,{"MG","31","B"})
Aadd(aUF,{"MS","50","C"})
Aadd(aUF,{"MT","51","D"})
Aadd(aUF,{"PA","15","E"})
Aadd(aUF,{"PB","25","F"})
Aadd(aUF,{"PE","26","G"})
Aadd(aUF,{"PI","22","H"})
Aadd(aUF,{"PR","41","I"})
Aadd(aUF,{"RJ","33","J"})
Aadd(aUF,{"RN","24","K"})
Aadd(aUF,{"RO","11","L"})
Aadd(aUF,{"RR","14","M"})
Aadd(aUF,{"RS","43","N"})
Aadd(aUF,{"SC","42","O"})
Aadd(aUF,{"SE","28","P"})
Aadd(aUF,{"SP","35","Q"})
Aadd(aUF,{"TO","17","R"})

nPos := Ascan( aUF, { | e | e[2] == cCdUF })
If nPos > 0
	cRet := aUF[nPos,1]
EndIf

Return cRet

User Function AMA15Imp(lProces,aMsgErr)

Local aVetDoc  := {}
Local aVetVlr  := {}
Local aVetNFc  := {}
Local nI       := 0

Local aItemDTC := {}
Local aCabDTC  := {}
Local aItem    := {}
Local aIte2    := {}
Local lCont    := .T.
Local cLotNfc  := ''
Local cRet     := ''
Local aCab     := {}
Local aErrMsg  := {}
Local	nAlqImp  := Int(Round((nValImp / nValTot)*100,2))		  		   	  

lMsErroAuto := .F.
nModulo     := 43
nPeso       := 0
nValMer     := 0

If nAtuChv <> 1
	AAdd(aCab,{'DTP_QTDLOT',Len(aDocNFC),NIL})
	AAdd(aCab,{'DTP_QTDDIG',0,NIL})
	AAdd(aCab,{'DTP_STATUS','1',NIL})	//-- Em aberto
	AAdd(aCab,{'DTP_TIPLOT','1',NIL})	//-- Normal
	MsExecAuto({|x,y|cRet := TmsA170(x,y)},aCab,3)
	If lMsErroAuto
		MostraErro()
		lCont   := .F.
	Else
		cLotNfc := cRet
	EndIf
	
	If lCont
		lMsErroAuto := .F.
		
		aCabDTC := { {"DTC_FILORI" ,cFilAnt, Nil},;
		 			 {"DTC_LOTNFC" ,cLotNfc, Nil},;
		             {"DTC_CLIREM" ,cCliRem, Nil},; 
		             {"DTC_LOJREM" ,cLojRem, Nil},; 
		             {"DTC_DATENT" ,dEmiNFC, Nil},; 
		             {"DTC_CLIDES" ,cCliDes, Nil},; 
		             {"DTC_LOJDES" ,cLojDes, Nil},; 
		             {"DTC_CLIDEV" ,cCliDev, Nil},; 
		             {"DTC_LOJDEV" ,cLojDev, Nil},; 
		             {"DTC_CLICAL" ,cLojDev, Nil},; 
		             {"DTC_LOJCAL" ,cLojDev, Nil},; 
		             {"DTC_DEVFRE" ,cDevFre, Nil},; 
		             {"DTC_SERTMS" ,cSerTms, Nil},; 
		             {"DTC_TIPTRA" ,cTipTra, Nil},;
					 {"DTC_SERVIC" ,cServic, Nil},;             
		             {"DTC_TIPNFC" ,"0"    , Nil},;
		             {"DTC_TIPFRE" ,cTipFre, Nil},;
		             {"DTC_SELORI" ,"1"    , Nil},;
		             {"DTC_CDRORI" ,cCdrOri, Nil},;
		             {"DTC_CDRDES" ,cCdrDes, Nil},;
		             {"DTC_CDRCAL" ,cCdrDes, Nil},;
		             {"DTC_CODNEG" ,"01"   , Nil},;
		             {"DTC_ZDTELE" ,dDatEmi, Nil},;
		             {"DTC_ZHRELE" ,"000000", Nil},;
		             {"DTC_DISTIV" ,"2"    , Nil}}
				   	 
		For nI := 1 To Len(aDocNFC)
			aItem := Array(10,3)
			aIte2 := Array(07,2)
			//-- Array aItemDTC
			aItem[01,1] := 'DTC_NUMNFC'         
			aItem[01,2] := aDocNFC[nI,DC_NUMNFC]
			aItem[01,3] := NIL                   
			
			aItem[02,1] := 'DTC_SERNFC'
			aItem[02,2] := aDocNFC[nI,DC_SERNFC]
			aItem[02,3] := NIL                   
	
			aItem[03,1] := 'DTC_CODPRO'
			aItem[03,2] := cCodPro
			aItem[03,3] := NIL     
	
			aItem[04,1] := 'DTC_CODEMB'
			aItem[04,2] := aDocNFC[nI,DC_CODEMB]
			aItem[04,3] := NIL     
	
			aItem[05,1] := 'DTC_EMINFC'
			aItem[05,2] := aDocNFC[nI,DC_EMINFC]
			aItem[05,3] := NIL     
	
			aItem[06,1] := 'DTC_PESO'  
			aItem[06,2] := aDocNFC[nI,DC_PESO  ]
			aItem[06,3] := NIL     
	
			aItem[07,1] := 'DTC_VALOR'  
			aItem[07,2] := aDocNFC[nI,DC_VALMER]
			aItem[07,3] := NIL     
	
			aItem[08,1] := 'DTC_EDI'    
			aItem[08,2] := '2'
			aItem[08,3] := NIL     
	
			aItem[09,1] := 'DTC_CF'    
			aItem[09,2] := aDocNFC[nI,DC_CF    ]
			aItem[09,3] := NIL     
	
			aItem[10,1] := 'DTC_NFENTR'
			aItem[10,2] := '1'
			aItem[10,3] := NIL
			AAdd(aItemDTC,aClone(aItem)) 
			
			//-- Array aVetNFc
			aIte2[01,1] := 'DTC_CLIREM'         
			aIte2[01,2] := cCliRem               
			
			aIte2[02,1] := 'DTC_LOJREM'         
			aIte2[02,2] := cLojRem                
	
			aIte2[03,1] := 'DTC_NUMNFC'         
			aIte2[03,2] := aDocNFC[nI,DC_NUMNFC]
			
			aIte2[04,1] := 'DTC_SERNFC'         
			aIte2[04,2] := aDocNFC[nI,DC_SERNFC]
	
			aIte2[05,1] := 'DTC_CODPRO'
			aIte2[05,2] := cCodPro
	
			aIte2[06,1] := 'DTC_PESO'  
			aIte2[06,2] := aDocNFC[nI,DC_PESO  ]
	
			aIte2[07,1] := 'DTC_VALOR'  
			aIte2[07,2] := aDocNFC[nI,DC_VALMER]
			AAdd(aVetNFc ,aClone(aIte2)) 
			
			nPeso   += aDocNFC[nI,DC_PESO  ]
			nValMer += aDocNFC[nI,DC_VALMER]      
	
		Next nI		 
		
		// Parametros da TMSA050 (notas fiscais do cliente)
		// xAutoCab - Cabecalho da nota fiscal
		// xAutoItens - Itens da nota fiscal
		// xItensPesM3 - acols de Peso Cubado
		// xItensEnder - acols de Enderecamento
		// nOpcAuto - Opcao rotina automatica 
		MSExecAuto({|u,v,x,y,z| TMSA050(u,v,x,y,z)},aCabDTC,aItemDTC,,,3)
		If lMsErroAuto
			MostraErro()
			lCont := .F.  
		Else
			DTC->(dbCommit())
		EndIf
	EndIf

	If lCont	
		AAdd(aVetDoc,{"DT6_FILORI", cFilAnt })
		AAdd(aVetDoc,{"DT6_LOTNFC", cLotNfc })
		AAdd(aVetDoc,{"DT6_FILDOC", cFilAnt })
		AAdd(aVetDoc,{"DT6_DOC"   , cDoc    })
		AAdd(aVetDoc,{"DT6_SERIE" , cSerie  })
		AAdd(aVetDoc,{"DT6_DATEMI", dDatEmi })
		AAdd(aVetDoc,{"DT6_HOREMI", Padr(StrTran(Time(),':',''),4) })
		AAdd(aVetDoc,{"DT6_PESO"  , nPeso   })
		AAdd(aVetDoc,{"DT6_VALMER", nValMer })
		AAdd(aVetDoc,{"DT6_VALFRE", nValFre })
		AAdd(aVetDoc,{"DT6_VALIMP", nValImp })
		AAdd(aVetDoc,{"DT6_VALTOT", nValTot })
		AAdd(aVetDoc,{"DT6_SERTMS", cSerTms })
		AAdd(aVetDoc,{"DT6_TIPTRA", cTipTra })
		AAdd(aVetDoc,{"DT6_DOCTMS","2"      })
		AAdd(aVetDoc,{"DT6_CDRORI",cCdrOri  })
		AAdd(aVetDoc,{"DT6_CDRDES",cCdrDes  })
		AAdd(aVetDoc,{"DT6_CDRCAL",cCdrDes  })
		AAdd(aVetDoc,{"DT6_TABFRE",cTabFre  })
		AAdd(aVetDoc,{"DT6_TIPTAB",cTipTab  })
		AAdd(aVetDoc,{"DT6_SEQTAB",Iif(!Empty(cTabFre),"00","") })
		AAdd(aVetDoc,{"DT6_TIPFRE",cTipFre  })
		AAdd(aVetDoc,{"DT6_FILDES",cFilAnt  })
		AAdd(aVetDoc,{"DT6_BLQDOC","2"      })
		AAdd(aVetDoc,{"DT6_PRIPER","2"      })
		AAdd(aVetDoc,{"DT6_CLIREM",cCliRem  })
		AAdd(aVetDoc,{"DT6_LOJREM",cLojRem  })
		AAdd(aVetDoc,{"DT6_CLIDES",cCliDes  })
		AAdd(aVetDoc,{"DT6_LOJDES",cLojDes  })
		AAdd(aVetDoc,{"DT6_CLIDEV",cCliDev  })
		AAdd(aVetDoc,{"DT6_LOJDEV",cLojDev  })
		AAdd(aVetDoc,{"DT6_CLICAL",cCliDev  })
		AAdd(aVetDoc,{"DT6_LOJCAL",cLojDev  })
		AAdd(aVetDoc,{"DT6_DEVFRE",cDevFre  })
		AAdd(aVetDoc,{"DT6_SERVIC",cServic  })
		AAdd(aVetDoc,{"DT6_STATUS","7"})
		//AAdd(aVetDoc,{"DT6_SITCTE","2"})
		AAdd(aVetDoc,{"DT6_FILDEB",cFilAnt  })
		AAdd(aVetDoc,{"DT6_PRZENT",dDatEmi  })
		AAdd(aVetDoc,{"DT6_CODNEG","01"  })
		AAdd(aVetDoc,{"DT6_FIMP"  ,"1"})
		
		AAdd(aVetVlr,{{"DT8_CODPAS", cCodPas },;
					     {"DT8_VALPAS", nValFre },;
					     {"DT8_VALIMP", nValImp },;
		              {"DT8_VALTOT", nValTot },;
						  {"DT8_FILORI", cFilAnt },;
						  {"DT8_TABFRE", cTabFre },;
						  {"DT8_TIPTAB", cTipTab },;
					     {"DT8_FILDOC", cFilAnt },;
						  {"DT8_CODPRO", cCodPro },;
					  	  {"DT8_DOC"   , cDoc    },;
					     {"DT8_SERIE" , cSerie  },;
					     {"VLR_ICMSOL",0}})
	
		AAdd(aVetVlr,{{"DT8_CODPAS","TF"     },;
					     {"DT8_VALPAS", nValFre },;
					     {"DT8_VALIMP", nValImp },;
					     {"DT8_VALTOT", nValTot },;
					     {"DT8_FILORI", cFilAnt },;
					     {"DT8_TABFRE", cTabFre },;
					     {"DT8_TIPTAB", cTipTab },;
					     {"DT8_FILDOC", cFilAnt },;
					     {"DT8_CODPRO", cCodPro },;
					     {"DT8_DOC"   , cDoc    },;
				    	  {"DT8_SERIE" , cSerie  },;
		  		   	  {"VLR_ICMSOL", 0}}) 
		  		   	  
		aErrMsg := fWTImpDoc(aVetDoc,aVetVlr,aVetNFc,cLotNfc,.F.,nAlqImp,1,.T.,.T.,.T.,.T.)
		If !Empty(aErrMsg)
			lProces  := .F.
			Aadd(aMsgErr,AClone(aErrMsg))
		EndIf			
	Else
		lProces  := .F.
	EndIf
EndIf //-- nAtuChv == 2 => "Apenas atualiza Chv? " igual a "Não"
                                                        
//-- Atualiza Chave do CT-e. Daniel Leme, 22/Mai/14
If !Empty(cChvCte) .And. lProces .And. nAtuChv <> 3
	DT6->(DbCommit())
	DT6->(DbSetOrder(1)) //-- DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE
	lChvCte := .F.
	If (lChvCte := DT6->(dbSeek(xFilial("DT6") + cFilAnt + cDoc + cSerie)))
		Begin Transaction
		
		RecLock("DT6",.F.) 
		DT6->DT6_CHVCTE := cChvCte	
		MsUnLock()
		
		SF2->(DbSetOrder(1)) //--F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
		If lChvCte .And. (lChvCte := SF2->(dbSeek(cFilAnt + cDoc + cSerie + DT6->(DT6_CLIDEV+DT6_LOJDEV))))
			RecLock("SF2",.F.) 
			SF2->F2_CHVNFE := cChvCte	
			MsUnLock()
		EndIf
		
		SF3->(DbSetOrder(4)) //--F3_FILIAL+F3_CLIEFOR+F3_LOJA+F3_NFISCAL+F3_SERIE
		If lChvCte .And. (SF3->(dbSeek(cFilAnt + DT6->(DT6_CLIDEV+DT6_LOJDEV) + cDoc + cSerie)))
			RecLock("SF3",.F.) 
			SF3->F3_CHVNFE := cChvCte	
			MsUnLock()
		EndIf

		SFT->(DbSetOrder(4)) //--FT_FILIAL+FT_TIPOMOV+FT_CLIEFOR+FT_LOJA+FT_SERIE+FT_NFISCAL+FT_CFOP
		If lChvCte .And. (SFT->(dbSeek(cFilAnt + "S" +  DT6->(DT6_CLIDEV+DT6_LOJDEV) + cSerie + cDoc )))
			RecLock("SFT",.F.) 
			SFT->FT_CHVNFE := cChvCte	
			MsUnLock()
		EndIf
		
		End Transaction
	EndIf      
	
	If !lChvCte
		AAdd(aMsgErr,{'Ct-e não encontrado para atualizar Chave (Fil/Doc/Serie): ' + cFilAnt + "/" + cDoc +"/" + cSerie,'00',''}) 
		lProces := .F.
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±	
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

cPerg := Padr(cPerg,Len(SX1->X1_GRUPO))

PutSx1(cPerg, "01", "Diretório?"           , "Directorio?"          , "Directory?"           ,"mv_ch1", "C", 60, 0, 0, "G", "", "AMBXML", "", "", "mv_par01", "", "", "", "", "", "", "" )
PutSx1(cPerg, "02", "Apenas Atualiza Chv?" , "Apenas Atualiza Chv?" , "Apenas Atualiza Chv?" ,"mv_ch2", "N", 01, 0, 2, "C", "", ""      , "","N", "mv_par02","Sim","","","","Não","","","","Nao Considera")

If SX1->(dbSeek(cPerg+"01")) .And. SX1->X1_TAMANHO <> 60
	RecLock('SX1',.F.)
	SX1->X1_TAMANHO := 60
	MsUnLock()
EndIf	

Return


/*monta Tela contendo todos os Servicos contidos no Contrato  
ExpC1 - Alias                                         
ExpC2 - Codigo do Cliente                                
ExpC3 - Loja do Cliente                                   
ExpC4 - Servico de Transporte                              
ExpC5 - Tipo de Transporte                                 
ExpA1 - Array que contera os Servicos                      
ExpL1 - Valida se Mostra ou Nao a GetDados                 
ExpC6 - Tipo do Frete                                      
ExpL2 - Verif. se esta sendo chamada por Rotina Automatica  
ExpC7 - Preenche o vetor aitcontrat com os servicos do     
?       tipo de documento de transporte contidos em ExpC7 
ExpL3 - .T. = Verifica contrato do cliente generico         
ExpC8 - Tabela de frete                                    
ExpC9 - Tipo da tabela de frete                            
ExpCA - 1 = Considera a vigencia atual do contrato        
      2 = Considera a proxima vigencia do contrato      
ExpL4 - .T. = Apresenta help                               
ExpCA - Codigo da Regiao de Origem                          
ExpCB - Codigo da Regiao de Destino                        
ExpL5 - Verificar se a funCAo ?chamada pelo portal TMS  */

Static Function fTMSPesqSrv(	cAlias,  cCodCli, cLojCli,  cSerTMS, cTipTra,    aItContrat,;
						lMostra, cTipFre, lRotAuto, cDocTms, lChkCliGen, cTabFre,;
						cTipTab, cVigCon, lHelp,    cCdrOri, cCdrDes,    lPortalTMS,;
						lRateio, cBACRAT, cCRIRAT,  cPRORAT, cTABRAT,    cTIPRAT)

Static oOk,oNo,oBr
Static lSelServ   := SuperGetMv("MV_SELSERV",.F.,.T.)

Local aArea       := GetArea()
Local cCadOld     := Iif(Type("cCadastro") <> "U",cCadastro,"")
Local nOpca       := 0
Local cQuery      := ""
Local cAliasQry   := ""
Local cItem       := ""		//-- Variavel utilizada para retorno da string
Local lAddItContr := .T.	//-- Controla se adiciona servicos no vetor aItContrat
Local aContrat    := {}
Local lRet        := .T.
Local lRetPE      := .T.
Local oDlgEsp
Local oItem

Private cTDocTms    := ""

Default cAlias      := ""
Default cCodCli     := ""
Default cLojCli     := ""
Default cSerTMS     := ""
Default cTipTra     := ""
Default aItContrat  := {}
Default lMostra     := .T.
Default cTipFre     := '3'
Default lRotAuto    := .F.
Default cDocTms     := ''
Default lChkCliGen  := .T.
Default cTabFre     := ''
Default cTipTab     := ''
Default cVigCon     := '1'
Default lHelp       := .T.
Default cCdrOri     := ''
Default cCdrDes     := ''
Default lPortalTMS  := .F.
Default lRateio		:= .F.
Default cBACRAT		:= ""
Default cCRIRAT		:= ""
Default cPRORAT		:= ""
Default cTABRAT		:= ""
Default cTIPRAT		:= ""

If lRateio .And. ( (DUX->(FieldPos("DUX_BACRAT")) == 0) .Or. (DUX->(FieldPos("DUX_CRIRAT")) == 0) .Or. (DUX->(FieldPos("DUX_PRORAT")) == 0))
	lRateio := .F.
EndIf

aItContrat := {}
//-- A variavel private cTDocTms foi criada para uso da funcao TmsValField
cTDocTms   := cDocTms
cCadastro  := "Escolha o Servico" + Iif(Empty(cDocTms),'',' p/ '+TmsValField('cTDocTms',.F.)) //
//*******************************?
//?Estrutura do array que Contem os Servicos do Contrato       ?
//******************************?
// 1 Marcado (.T. ou .F.)
// 2 Titulo("0") ou Item("1")
// 3 Codigo do Servico
// 4 Descricao do Servico

aContrat := TMSContrat(cCodCli,cLojCli,,,lHelp,cTipFre,lChkCliGen,cVigCon,,,,,cTipTra)

If Len(aContrat) > 0
	cAliasQry := GetNextAlias()
	cQuery := "   SELECT DUX_SERVIC, DUX_TABFRE, DUX_TIPTAB, DUX_TABALT, DUX_TIPALT, DUX.R_E_C_N_O_ RECDUX,"
	cQuery += "          DC5_SERTMS, DC5_TIPTRA, DC5_DOCTMS, MAX(DC5.R_E_C_N_O_) RECDC5"
	cQuery += "     FROM " + RetSqlName("DUX") + " DUX, " + RetSqlName("DC5") + " DC5 "
	cQuery += "    WHERE DUX_FILIAL = '" + xFilial("DUX") + "' "
	cQuery += "      AND DUX_NCONTR = '" + aContrat[1, 1] + "' "
	If lPortalTMS
		cQuery += "  AND DUX_PORTMS = '1'"
	EndIf

	If lRateio
		If !Empty(cTABRAT)
			cQuery += "  AND DUX_TABFRE = '" + cTABRAT + "' "
		EndIf

		If !Empty(cTIPRAT)
			cQuery += "  AND DUX_TIPTAB = '" + cTIPRAT + "' "
		EndIf

		If !Empty(cBACRAT)
			cQuery += "  AND DUX_BACRAT = '" + cBACRAT + "' "
		Else
			cQuery += "  AND DUX_BACRAT <> '1' AND DUX_BACRAT <> ''" // 1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado
		EndIf

		If !Empty(cCRIRAT)
			cQuery += "  AND DUX_CRIRAT = '" + cCRIRAT + "' "
		Else
			cQuery += "  AND DUX_CRIRAT <> '1' AND DUX_CRIRAT <> ''" // 1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3
		EndIf

		If !Empty(cPRORAT)
			cQuery += "  AND DUX_PRORAT = '" + cPRORAT + "' "
		Else
			cQuery += "  AND DUX_PRORAT <> '1' AND DUX_PRORAT <> ''" // 1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp
		EndIf
	EndIf

	cQuery += "      AND DUX.D_E_L_E_T_ = ' ' "	
	cQuery += "      AND DC5_FILIAL = '" + xFilial("DC5") + "' "
	cQuery += "      AND DC5_SERVIC = DUX_SERVIC"
	cQuery += "      AND DC5_DOCTMS <> '3'" // Tipo de documento diferente de AWB
	If !Empty(cSerTms)
		cQuery += "      AND DC5_SERTMS = '" + cSerTMS + "' "
	EndIf
	If !Empty(cTipTra)
		cQuery += "      AND DC5_TIPTRA = '" + cTipTra + "' "
	EndIf
	cQuery += "      AND DC5.D_E_L_E_T_ = ' ' "	
	cQuery += "   GROUP BY DUX_SERVIC, DUX_TABFRE, DUX_TIPTAB, DUX_TABALT, DUX_TIPALT, DUX.R_E_C_N_O_ ,"
	cQuery += "          DC5_SERTMS, DC5_TIPTRA, DC5_DOCTMS"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
	While (cAliasQry)->(!Eof())
		If	Iif(Empty(cDocTms),.T.,(cAliasQry)->DC5_DOCTMS $ cDocTms)
			//-- Obtem o codigo do servico referente a tabela de frete ou tabela de frete alternativa
			If !Empty(cTabFre) .And. !Empty(cTipTab)
				lAddItContr := .F.
				//-- Obtem servicos referente a tabela de frete desejada
				If	(cAliasQry)->(DUX_TABFRE + DUX_TIPTAB) == cTabFre + cTipTab
					lAddItContr := .T.
				//-- Obtem servicos referente a tabela de frete alternativa desejada
				ElseIf (cAliasQry)->(DUX_TABALT + DUX_TIPALT) == cTabFre + cTipTab
					//-- Verifica se a tabela de frete alternativa esta ativa ou dentro da vigencia
					lAddItContr := TmsTbAtiva( cTabFre, cTipTab, .F. )
				EndIf
			EndIf      
			lRet := TmsTbAtiva( (cAliasQry)->DUX_TABFRE , (cAliasQry)->DUX_TIPTAB , .F. )
			DUX->( DbGoto((cAliasQry)->RECDUX) )
			DC5->( DbGoto((cAliasQry)->RECDC5) )
			If	lRet
				AAdd(aItContrat,{.F.,"1",(cAliasQry)->DUX_SERVIC, Tabela("L4",(cAliasQry)->DUX_SERVIC,.F.),(cAliasQry)->DC5_DOCTMS})
			EndIf
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
	RestArea(aArea)

	//*******************************?
	//?Caso exista mais de um Servico                              ?
	//******************************?
	If Len(aItContrat) > 0  .And. !lRotAuto
		//--Somente mostra a janela de selecao de servicos quando:
		//--1o) Houver mais de um servico para selecao e o contrato esteja configurado para selecao de servicos igual a "DIGITADO"
		//--2o) Houver mais de um servico para selecao e o contrato esteja configurado para selecao de servicos igual a "AUTOMATICA", porem com o parametro "MV_SELSERV" habilitado
		//--3o) Chamada da selecao de servicos esta sendo realizada atraves do <F3> no campo de servicos
		If	lMostra .And. Len(aItContrat) > 1 .And. ;
			(aContrat[1,21] == "1" .Or.;
			(aContrat[1,21] == "2" .And. lSelServ))

			//*******************************?
			//?Le na resource os bitmaps utilizados no Listbox p/ seleo  ?
			//*****************************?
			oOk := If(oOk==Nil,LoadBitmap( GetResources(), "LBOK"),oOk)
			oNo := If(oNo==Nil,LoadBitmap( GetResources(), "LBNO"),oNo)
			oBr := If(oBr==Nil,LoadBitmap( GetResources(), "NADA"),oBr)
		
			cItem	:= M->& (cAlias+"_SERVIC") //Armazena servico selecionado anteriormente para restaurar caso clicar em cancelar a alteracao
		
			DEFINE MSDIALOG oDlgEsp TITLE cCadastro From 150,200 To 600,800 OF oMainWnd PIXEL

				@ 05,10 LISTBOX oItem VAR cOpc Fields HEADER "","Servico","Descricao" SIZE 250,215 ON DBLCLICK (aItContrat:=TrocaItCF(oItem:nAt,aItContrat),oItem:Refresh(),(If(ItTudOk(aItContrat,@cItem),(nOpca:=1,oDlgEsp:End()),))) NOSCROLL OF oDlgEsp PIXEL //"Servico"###"Descricao"
				oItem:SetArray(aItContrat)
				oItem:bLine := { || {If(aItContrat[oItem:nAt,2]=="0",oBr,If(aItContrat[oItem:nAt,1],oOk,oNo)),aItContrat[oItem:nAt,3],aItContrat[oItem:nAt,4]}}
				oItem:bHeaderClick := {|oObj,nCol|	If(nCol==2,aSort(aItContrat,,, {|x,y| x[3] < y[3]}),;
													If(nCol==3,aSort(aItContrat,,, {|x,y| x[4] < y[4]}),)),;
													oItem:SetFocus(),oItem:Refresh()}
				DEFINE SBUTTON FROM 03,265 TYPE 1 ACTION (If(ItTudOk(aItContrat,@cItem),(nOpca:=1,oDlgEsp:End()),)) ENABLE OF oDlgEsp
				If FunName() == "TMSAF05"
					DEFINE SBUTTON FROM 18,265 TYPE 2 ACTION { || GDFieldPut(cAlias+"_SERVIC",Space(Len(GDFieldGet(cAlias+"_SERVIC",n))),n) , GDFieldPut(cAlias+"_DESSER",Space(Len(GDFieldGet(cAlias+"_DESSER",n))),n) , oDlgEsp:End() } ENABLE OF oDlgEsp
				Else
					DEFINE SBUTTON FROM 18,265 TYPE 2 ACTION { || M->& (cAlias+"_SERVIC") := Space(Len(M->& (cAlias+"_SERVIC"))) , M->& (cAlias+"_DESSER") := Space(Len(M->& (cAlias+"_DESSER"))) , oDlgEsp:End() } ENABLE OF oDlgEsp
				EndIf
			
			ACTIVATE MSDIALOG oDlgEsp

			//Valida se Confirmou algum item ou se Item selecionado anteriormente participa da lista apresentada, quando altera DTC_SERTMS ou DTC_TIPTRA a lista eh modificada
			If nOpcA == 1 .OR. Ascan(aItContrat,{|x| AllTrim(x[3]) == cItem}) > 0
				M->& (cAlias+"_SERVIC") := cItem
				M->& (cAlias+"_DESSER") := Tabela("L4",cItem,.F.)
				VAR_IXB                 := cItem
			Else
				VAR_IXB := "" //Limpa valor
			EndIf

		ElseIf Len(aItContrat) == 1  //Se o Contrato tiver apenas 1 servico informado, sugerir o mesmo automatic//e
			//--Consiste o servico em relacao a regiao de origem X destino.
			//--Caso as regioes sejam identicas (Mesmo municipio), nao gatilha
			//--um servico de transporte cujo docto.
			//--de transporte seja diferente de (5) - Nota Fiscal Serv. Transp.
			If	cCdrOri == cCdrDes .And. aItContrat[1][5] == StrZero(5,Len(DC5->DC5_DOCTMS)) .OR.;
				cCdrOri <> cCdrDes .And. aItContrat[1][5] <> StrZero(5,Len(DC5->DC5_DOCTMS))
				M->&(cAlias+"_SERVIC") := aItContrat[1][3]
				VAR_IXB := aItContrat[1][3]
			Else
				VAR_IXB := ""
			EndIf
		EndIf
	EndIf
EndIf
If (Type("cCadastro") <> "U")
	cCadastro := cCadOld
EndIf
RestArea(aArea)
Return( lRet )





//********************************
// teste Wanderson
//********************************


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSImpDoc  ³ Autor ³ Valdemar R Mognon    ³ Data ³ 09/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geracao automatica do documento de transporte              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsImpDoc(Expa1,Expa2,Expa3,Expc1,Expl1,Expn1,Expn2,Expl2  ³±±
±±³          ³           Expl3,Expl4,Expl5)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Vetor com os campos do documento de transporte     ³±±
±±³          ³ ExpA2 - Vetor com os campos da composicao do frete         ³±±
±±³          ³ ExpA3 - Vetor com as notas fiscais do documento            ³±±
±±³          ³ Expc1 - Numero do lote                                     ³±±
±±³          ³ Expl1 - Indica se calcula impostos                         ³±±
±±³          ³ Expn1 - Percentual de impostos                             ³±±
±±³          ³ Expn2 - Tipo de imposto (1-ICMS,2-ISS)                     ³±±
±±³          ³ Expl2 - Indica se exibe mensagem de erros                  ³±±
±±³          ³ Expl3 - Indica se verifica integridade DT6/DTC             ³±±
±±³          ³ Expl4 - Indica se verifica integridade DT6/DT8             ³±±
±±³          ³ Expl5 - Indica se verifica integridade DT6/Demais Tabelas  ³±±
±±³          ³ ExpA4 - Array contendo dados do documento original         ³±±
±±³          ³ //-- Array aDocOri                                         ³±±
±±³          ³ //-- [1] - Filial Docto Original  (caracter)               ³±±
±±³          ³ //-- [2] - No. Docto Original     (caracter)               ³±±
±±³          ³ //-- [3] - Serie Docto Original   (caracter)               ³±±
±±³          ³ //-- [4] - % Docto. Orignal       (numerico)               ³±±
±±³          ³ //-- [5] - Complemento de Imposto (lógico)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fWTImpDoc(aVetDoc, aVetVlr, aVetNFc, cLotNFc, lCalImp, nPerImp, nTipImp, lExbHlp, lIntDTC, lIntDT8, lIntTab, aDocOri)
Local aArea      := GetArea()
Local aAreaDUI   := DUI->(GetArea())
Local aAreaDTC   := DTC->(GetArea())
Local aAreaDT6   := DT6->(GetArea())
Local aAreaSM0   := {}
Local aAreaDUY   := {}
Local aAreaSA1   := {}
Local aAreaDT3   := {}
Local aVetSol    := {}
Local aVetErr    := {}
Local aVetWrk    := {}
Local aContrt    := {}
Local aFrete     := {}
Local aMsgErr    := {}
Local aNfs       := {}
Local aCpoNOb    := {"DT6_FILIAL","DT8_FILIAL","VLR_ICMSOL"}
Local aCpoPE     := {}
Local aNfCTRC    := {}
Local aCpoInt    := {"CLIREM","LOJREM","CLIDES","LOJDES","CLICON","LOJCON","CLIDPC","LOJDPC","CLIDEV","LOJDEV","CLICAL","LOJCAL","SERVIC"}
Local nCntFor1   := 0
Local nCntFor2   := 0
Local nQtdDoc    := 0
Local cAlias     := ""
Local cFilWrk    := ""
Local cTabFre    := ""
Local cTipTab    := ""
Local cSeqTab    := ""
Local lCpoObr    := .T.
Local lCont      := .T.
Local lGrava     := .T.
Local aProdNfs   := {}
Local nProdNfs   := 0
Local nCntTF     := 0
Local cTipNfc    := '0'

Local nValPas    := 0
Local nValImp    := 0
Local nValTot    := 0
Local nUniPas    := 0
Local nUniImp    := 0
Local nUniTot    := 0
Local aTmsA500   := {}

Local cCampo     := 0
Local cTipo      := 0
Local xValor     := 0
Local cCodCli    := 0
Local cLojCli    := 0

Local nPosCliRem := 0
Local nPosLojRem := 0
Local nPosNumNFc := 0
Local nPosSerNFc := 0
Local nPosProCli := 0
Local nPosQtdVol := 0
Local nPosPeso   := 0
Local nPosPesoM3 := 0
Local nPosValMer := 0
Local nPosMetro3 := 0
Local nPosQtdUni := 0
Local nPosBasSeg := 0
Local nPosTipNfc := 0

Local nPosFilDoc := GetKeyPos("DT6_FILDOC", aVetDoc)
Local nPosDoc    := GetKeyPos("DT6_DOC"   , aVetDoc)
Local nPosSerie  := GetKeyPos("DT6_SERIE" , aVetDoc)
Local nPosCodNeg := GetKeyPos("DT6_CODNEG", aVetDoc)

Local nTotQtdVol := 0
Local nTotPeso   := 0
Local nTotPeM3   := 0
Local nTotValor  := 0
Local nTotMetro3 := 0
Local nTotBasSeg := 0
Local nTotQtdUni := 0

Local nTotValFre := 0
Local nTotValImp := 0
Local nTotValTot := 0

Local nTFValFre  := 0
Local nTFValImp  := 0
Local nTFValTot  := 0

Local dDatAnt    := dDataBase
Local cRecIss    := ""
Local cCPAGPV    := ''
Local lTM200Cpg  := ExistBlock("TM200CPG")

Private aLote    := {}
Private aDocto   := {}
Private aPedBlq  := {}
Private lTmsImpDc:= .T.

//-- Variavel requerida pela funcao TMSA200ATU
Private lTmsCFec := TmsCFec()

DEFAULT aVetDoc := {}
DEFAULT aVetVlr := {}
DEFAULT aVetNFc := {}
DEFAULT lCalImp := .T.
DEFAULT nPerImp := 0
DEFAULT nTipImp := 1
DEFAULT lExbHlp := .F.
DEFAULT lIntDTC := .T.
DEFAULT lIntDT8 := .T.
DEFAULT lIntTab := .T.
DEFAULT aDocOri := {}

If Len(aDocOri) > 0
	//-- Se os dados do documento original forem informados
	//-- não verifica DTC
	lIntDTC := .F.
	aVetDTC := {}
Else
	nPosCliRem := GetKeyPos("DTC_CLIREM", aVetNFc[1])
	nPosLojRem := GetKeyPos("DTC_LOJREM", aVetNFc[1])
	nPosNumNFc := GetKeyPos("DTC_NUMNFC", aVetNFc[1])
	nPosSerNFc := GetKeyPos("DTC_SERNFC", aVetNFc[1])
	nPosProCli := GetKeyPos("DTC_CODPRO", aVetNFc[1])
	nPosQtdVol := GetKeyPos("DTC_QTDVOL", aVetNFc[1])
	nPosPeso   := GetKeyPos("DTC_PESO"  , aVetNFc[1])
	nPosPesoM3 := GetKeyPos("DTC_PESOM3", aVetNFc[1])
	nPosValMer := GetKeyPos("DTC_VALOR" , aVetNFc[1])
	nPosMetro3 := GetKeyPos("DTC_METRO3", aVetNFc[1])
	nPosQtdUni := GetKeyPos("DTC_QTDUNI", aVetNFc[1])
	nPosBasSeg := GetKeyPos("DTC_BASSEG", aVetNFc[1])
	nPosTipNfc := GetKeyPos("DTC_TIPNFC", aVetNFc[1])
	nPosRecIss := GetKeyPos("DTC_RECISS", aVetNFc[1])

	//-- Campos chave
	If nPosCliRem == 0 .Or. nPosLojRem == 0
		AAdd(aVetErr,{"Campo remetente da nota fiscal não informado.","00",""}) //"Campo remetente da nota fiscal não informado."
		lCont := .F.
	EndIf

	If nPosNumNFc == 0
		AAdd(aVetErr,{"Campo número da nota fiscal não informado.","00",""}) //"Campo número da nota fiscal não informado."
		lCont := .F.
	EndIf

	If nPosSerNFc == 0
		AAdd(aVetErr,{"Campo série da nota fiscal não informado.","00",""}) //"Campo série da nota fiscal não informado."
		lCont := .F.
	EndIf

	If nPosProCli == 0
		AAdd(aVetErr,{"Campo produto do documento não informado.","00",""}) //"Campo produto do documento não informado."
		lCont := .F.
	EndIf
EndIf

//-- PE que permite manipular o array de campos nao obrigatorios na gravacao automatica do documento de transporte
If lTMSCPDOC
	aCpoPE := Execblock("TMSCPDOC",.F.,.F.,{aCpoNOb})
	If ValType(aCpoPE) == "A"
		aCpoNOb := Aclone(aCpoPE)
	EndIf
EndIf

//-- Verifica validade dos vetores de documentos de transporte e composicao do frete
For nCntFor1 := 1 To 2
    If nCntFor1 == 1 //-- Documentos de transporte
        cAlias  := "DT6"
        aVetWrk := AClone(aVetDoc)
    Else //-- Composicao do frete
        cAlias  := "DT8"
        aVetWrk := AClone(aVetVlr[1])
    EndIf

    If AliasIndic(cAlias)
        aFields := ApBuildHeader(cAlias)

        For nCntFor2 := 1 to Len(aFields)
            cCampo  := Rtrim(aFields[nCntFor2][2])
            cTipo   := aFields[nCntFor2][8]
            lCpoObr := x3Obrigat(cCampo) .And. AScan(aCpoNOb,{|x| AllTrim(x) == cCampo }) == 0

            If ExistKey(cCampo, aVetWrk, @xValor)
                If cTipo != ValType(xValor)
                    AAdd( aVetErr, { "Campo " + cCampo + " com conteúdo inválido.", "00", ""} ) //"Campo "###" com conteúdo inválido."
                    lCont := .F.
                EndIf
            Else
                If lCpoObr
                    AAdd( aVetErr, { "Campo obrigatório " + cCampo + " não informado.", "00", ""} ) //"Campo obrigatório "###" não informado."
                    lCont := .F.
                EndIf
            EndIf
        Next
    EndIf

Next nCntFor1

If nPosFilDoc == 0
	AAdd(aVetErr,{"Campo filial do documento não informado.","00",""}) //"Campo filial do documento não informado."
	lCont := .F.
EndIf

If nPosDoc == 0
	AAdd(aVetErr,{"Campo número do documento não informado.","00",""}) //"Campo número do documento não informado."
	lCont := .F.
EndIf

If nPosSerie == 0
	AAdd(aVetErr,{"Campo série do documento não informado.","00",""}) //"Campo série do documento não informado."
	lCont := .F.
EndIf

//-- Tipo do documento
If lCont
	If ExistKey("DT6_DOCTMS", aVetDoc, @xValor)
		DUI->(DbSetOrder(1))
		If !DUI->(MsSeek(xFilial("DUI") + xValor,.F.))
			AAdd(aVetErr,{"Campo tipo de documento inválido.","00",""}) //"Campo tipo de documento inválido."
			lCont := .F.
		EndIf
	Else
		AAdd(aVetErr,{"Campo tipo de documento não informado.","00",""}) //"Campo tipo de documento não informado."
		lCont := .F.
	EndIf
EndIf

//-- Total do documento
If lCont

	If ExistKey("DT6_VALFRE", aVetDoc, @xValor) .And. xValor == 0
		AAdd(aVetErr,{"Valor do frete do documento está zerado.","00",""}) //"Valor do frete do documento está zerado."
		lCont := .F.
	EndIf

    If ExistKey("DT6_VALTOT", aVetDoc, @xValor) .And. xValor == 0
		AAdd(aVetErr,{"Frete total do documento está zerado.","00",""}) //"Frete total do documento está zerado."
		lCont := .F.
	EndIf
EndIf

//-- Verifica se documento já existe
If lCont
	DT6->(DbSetOrder(1))
	If DT6->(MsSeek(xFilial("DT6") + aVetDoc[nPosFilDoc,2] + aVetDoc[nPosDoc,2] + aVetDoc[nPosSerie,2]))
		AAdd(aVetErr,{"Documento Já existe.","00",""}) //"Documento Já existe."
	EndIf
EndIf

If lCont
	//-- Verifica Integridade DT6/DTC
	If lIntDTC
		//-- Acumuladores
		DTC->(DbSetOrder(2))
		For nCntFor1 := 1 To Len(aVetNFc)
			If !DTC->(MsSeek(xFilial("DTC") + aVetNFc[nCntFor1,nPosNumNFc,2] + aVetNFc[nCntFor1,nPosSerNFc,2] + aVetNFc[nCntFor1,nPosCliRem,2] + aVetNFc[nCntFor1,nPosLojRem,2] + aVetNFc[nCntFor1,nPosProCli,2] ))
				AAdd(aVetErr,{"Nota fiscal " + aVetNFc[nCntFor1,nPosCliRem,2] + " " + aVetNFc[nCntFor1,nPosLojRem,2] + "/" + aVetNFc[nCntFor1,nPosNumNFc,2] + "/" + aVetNFc[nCntFor1,nPosSerNFc,2] + " " + Alltrim(aVetNFc[nCntFor1,nPosProCli,2]) + " não localizada.","00",""}) //"Nota fiscal "###" não localizada."
			ElseIf !Empty(DTC->DTC_FILDOC + DTC->DTC_DOC + DTC->DTC_SERIE)
				AAdd(aVetErr,{"Doc. Cliente " + aVetNFc[nCntFor1,nPosNumNFc,2] + " ja possui vinculo com um Documento de Transporte. ","00",""}) //"Doc. Cliente #### já possui vínculo com um Documento de Transporte."
			Else
				nTotQtdVol += DTC->DTC_QTDVOL
				nTotPeso   += DTC->DTC_PESO
				nTotPeM3   += DTC->DTC_PESOM3
				nTotValor  += DTC->DTC_VALOR
				nTotMetro3 += DTC->DTC_METRO3
				nTotBasSeg += DTC->DTC_BASSEG
				nTotQtdUni += DTC->DTC_QTDUNI
			EndIf
		Next nCntFor1

        If ExistKey("DT6_QTDVOL", aVetDoc, @xValor) .And. xValor != nTotQtdVol
			AAdd(aVetErr,{"Total de volumes das notas fiscais não confere com documento.","00",""}) //"Total de volumes das notas fiscais não confere com documento."
		EndIf

        If ExistKey("DT6_PESO", aVetDoc, @xValor) .And. xValor != nTotPeso
			AAdd(aVetErr,{"Total de peso das notas fiscais não confere com documento.","00",""}) //"Total de peso das notas fiscais não confere com documento."
		EndIf

        If ExistKey("DT6_PESOM3", aVetDoc, @xValor) .And. xValor != nTotPeM3 .And. Empty(nTotMetro3)
			AAdd(aVetErr,{"Total de peso cubado das notas fiscais não confere com documento.","00",""}) //"Total de peso cubado das notas fiscais não confere com documento."
		EndIf

        If ExistKey("DT6_VALMER", aVetDoc, @xValor) .And. xValor != nTotValor
			AAdd(aVetErr,{"Total de Valor das mercadorias das notas fiscais não confere com documento.","00",""}) //"Total de Valor das mercadorias das notas fiscais não confere com documento."
		EndIf

        If ExistKey("DT6_METRO3", aVetDoc, @xValor) .And. xValor != nTotMetro3
			AAdd(aVetErr,{"Total de metragem cubica das notas fiscais não confere com documento.","00",""}) //"Total de metragem cubica das notas fiscais não confere com documento."
		EndIf

        If ExistKey("DT6_BASSEG", aVetDoc, @xValor) .And. xValor != nTotBasSeg
			AAdd(aVetErr,{"Total da base de seguro das notas fiscais não confere com documento.","00",""}) //"Total da base de seguro das notas fiscais não confere com documento."
		EndIf

        If ExistKey("DT6_QTDUNI", aVetDoc, @xValor) .And. xValor != nTotQtdUni
			AAdd(aVetErr,{"Total de unitizadores das notas fiscais não confere com documento.","00",""}) //"Total de unitizadores das notas fiscais não confere com documento."
		EndIf

		//-- Campos documento x nota fiscal
		For nCntFor1 := 1 To Len(aCpoInt)
            If ExistKey("DT6_" + aCpoInt[nCntFor1], aVetDoc, @xValor) .And. !Empty(xValor) // linha alterada Wanderson 13/06/19 (dentro de existskey o xvalor foi trocado por @xvalor)
                If xValor != &("DTC->DTC_" + aCpoInt[nCntFor1])
                    AAdd(aVetErr,{"Campo DT6_" + aCpoInt[nCntFor1] + " incompatível com o campo DTC_" + aCpoInt[nCntFor1] + ".","00",""}) //"Campo DT6_"###" incompatível com o campo DTC_"
                EndIf
            EndIf
        Next nCntFor1
    EndIf

	//-- Composicao do frete
	If lIntDT8
		//-- Acumuladores
		For nCntFor1 := 1 To Len(aVetVlr)
            If ExistKey("DT8_CODPAS", aVetVlr[nCntFor1], @xValor)
				If xValor != "TF"
					If lIntTab
						If !DT3->(MsSeek(xFilial("DT3") + xValor))
							AAdd(aVetErr,{"Componente de frete " + xValor + " não existe.","00",""}) //"Componente de frete "###" não existe."
						EndIf
					EndIf

                    If ExistKey("DT8_VALPAS", aVetVlr[nCntFor1], @xValor)
						nTotValFre += xValor
					EndIf

                    If ExistKey("DT8_VALIMP", aVetVlr[nCntFor1], @xValor)
						nTotValImp += xValor
					EndIf

                    If ExistKey("DT8_VALTOT", aVetVlr[nCntFor1], @xValor)
						nTotValTot += xValor
					EndIf
				Else
                    If ExistKey("DT8_VALPAS", aVetVlr[nCntFor1], @xValor)
						nTFValFre := xValor
					EndIf

                    If ExistKey("DT8_VALIMP", aVetVlr[nCntFor1], @xValor)
						nTFValImp := xValor
					EndIf

                    If ExistKey("DT8_VALTOT", aVetVlr[nCntFor1], @xValor)
						nTFValTot := xValor
					EndIf
				EndIf
			EndIf
		Next nCntFor1

		If nTFValFre == 0
			AAdd(aVetErr,{"Total do frete na composição não informado.","00",""}) //"Total do frete na composição não informado."
		ElseIf nTFValFre != nTotValFre
			AAdd(aVetErr,{"Total do frete na composição não confere com sua totalização.","00",""}) //"Total do frete na composição não confere com sua totalização."
		EndIf

		If nTFValImp != nTotValImp
			AAdd(aVetErr,{"Total dos impostos na composição não confere com sua totalização.","00",""}) //"Total dos impostos na composição não confere com sua totalização."
		EndIf

		If nTFValTot == 0
			AAdd(aVetErr,{"Frete total na composição não informado.","00",""}) //"Frete total na composição não informado."
		ElseIf nTFValTot != nTotValTot
			AAdd(aVetErr,{"Frete total na composição não confere com sua totalização.","00",""}) //"Frete total na composição não confere com sua totalização."
		EndIf

        If ExistKey("DT6_VALFRE", aVetDoc, @xValor) .And. xValor != nTotValFre
			AAdd(aVetErr,{"Total da composição do frete não confere com documento.","00",""}) //"Total da composição do frete não confere com documento."
		EndIf

        If ExistKey("DT6_VALIMP", aVetDoc, @xValor) .And. xValor != nTotValImp
			AAdd(aVetErr,{"Total da composição dos impostos não confere com documento.","00",""}) //"Total da composição dos impostos não confere com documento."
		EndIf

        If ExistKey("DT6_VALTOT", aVetDoc, @xValor) .And. xValor != nTotValTot
			AAdd(aVetErr,{"Total da composição do frete total não confere com documento.","00",""}) //"Total da composição do frete total não confere com documento."
		EndIf
	EndIf

	If lIntTab
		cFilWrk  := cFilAnt
		aAreaSM0 := SM0->(GetArea())
		aAreaDUY := DUY->(GetArea())
		aAreaSA1 := SA1->(GetArea())
		aAreaDT3 := DT3->(GetArea())
		SM0->(DbSetOrder(1))
		DUY->(DbSetOrder(1))
		SA1->(DbSetOrder(1))
		DT3->(DbSetOrder(1))

        If ExistKey("DT6_FILDOC", aVetDoc, @xValor) .And. !Empty(xValor)
			If !SM0->(MsSeek(cEmpAnt + xValor))
				AAdd(aVetErr,{"Filial do documento " + xValor + " não existe.","00",""}) //"Filial do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_FILORI", aVetDoc, @xValor) .And. !Empty(xValor)
			If !SM0->(MsSeek(cEmpAnt + xValor))
				AAdd(aVetErr,{"Filial de origem do documento " + xValor + " não existe.","00",""}) //"Filial de origem do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_FILDES", aVetDoc, @xValor) .And. !Empty(xValor)
			If !SM0->(MsSeek(cEmpAnt + xValor))
				AAdd(aVetErr,{"Filial de destino do documento " + xValor + " não existe.","00",""}) //"Filial de destino do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_FILDCO", aVetDoc, @xValor) .And. !Empty(xValor)
			If !SM0->(MsSeek(cEmpAnt + xValor))
				AAdd(aVetErr,{"Filial do documento original" + xValor + " não existe.","00",""}) //"Filial do documento original"###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_FILVGA", aVetDoc, @xValor) .And. !Empty(xValor)
			If !SM0->(MsSeek(cEmpAnt + xValor))
				AAdd(aVetErr,{"Filial da viagem do documento " + xValor + " não existe.","00",""}) //"Filial da viagem do documento "###" não existe."
			EndIf
        EndIf

        If ExistKey("DT6_FILDEB", aVetDoc, @xValor) .And. !Empty(xValor)
			If !SM0->(MsSeek(cEmpAnt + xValor))
				AAdd(aVetErr,{"Filial de débito do documento " + xValor + " não existe.","00",""}) //"Filial de débito do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_FILNEG", aVetDoc, @xValor) .And. !Empty(xValor)
			If !SM0->(MsSeek(cEmpAnt + xValor))
				AAdd(aVetErr,{"Filial de negociação do documento " + xValor + " não existe.","00",""}) //"Filial de negociação do documento "###" não existe."
			EndIf
		EndIf

		If ExistKey("DT6_FLOREF", aVetDoc, @xValor) .And. !Empty(xValor)
			If !SM0->(MsSeek(cEmpAnt + xValor))
				AAdd(aVetErr,{"Filial do lote de refaturamento do documento " + xValor + " não existe.","00",""}) //"Filial do lote de refaturamento do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_CDRORI", aVetDoc, @xValor) .And. !Empty(xValor)
			If !DUY->(MsSeek(xFilial("DUY") + xValor))
				AAdd(aVetErr,{"Região de origem do documento " + xValor + " não existe.","00",""}) //"Região de origem do documento "###" não existe."
		    EndIf
		EndIf

        If ExistKey("DT6_CDRDES", aVetDoc, @xValor) .And. !Empty(xValor)
			If !DUY->(MsSeek(xFilial("DUY") + xValor))
				AAdd(aVetErr,{"Região de destino do documento " + xValor + " não existe.","00",""}) //"Região de destino do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_CDRCAL", aVetDoc, @xValor) .And. !Empty(xValor)
			If !DUY->(MsSeek(xFilial("DUY") + xValor))
				AAdd(aVetErr,{"Região de cálculo do documento " + xValor + " não existe.","00",""}) //"Região de cálculo do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_CLIREM", aVetDoc, @cCodCli) .And. ExistKey("DT6_LOJREM", aVetDoc, @cLojCli)
			If !Empty(cCodCli) .And. !Empty(cLojCli) .And. !SA1->(MsSeek(xFilial("SA1") + cCodCli + cLojCli))
				AAdd(aVetErr,{"Cliente remetente do documento " + cCodCli + "/" + cLojCli + " não existe.","00",""}) //"Cliente remetente do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_CLIDES", aVetDoc, @cCodCli) .And. ExistKey("DT6_LOJDES", aVetDoc, @cLojCli)
			If !Empty(cCodCli) .And. !Empty(cLojCli) .And. !SA1->(MsSeek(xFilial("SA1") + cCodCli + cLojCli))
				AAdd(aVetErr,{"Cliente destinatario do documento " + cCodCli + "/" + cLojCli + " não existe.","00",""}) //"Cliente destinatario do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_CLICON", aVetDoc, @cCodCli) .And. ExistKey("DT6_LOJCON", aVetDoc, @cLojCli)
			If !Empty(cCodCli) .And. !Empty(cLojCli) .And. !SA1->(MsSeek(xFilial("SA1") + cCodCli + cLojCli))
				AAdd(aVetErr,{"Cliente consignatário do documento " + cCodCli + "/" + cLojCli + " não existe.","00",""}) //"Cliente consignatário do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_CLIDPC", aVetDoc, @cCodCli) .And. ExistKey("DT6_LOJDPC", aVetDoc, @cLojCli)
			If !Empty(cCodCli) .And. !Empty(cLojCli) .And. !SA1->(MsSeek(xFilial("SA1") + cCodCli + cLojCli))
				AAdd(aVetErr,{"Cliente despachante do documento " + cCodCli + "/" + cLojCli + " não existe.","00",""}) //"Cliente despachante do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_CLIDEV", aVetDoc, @cCodCli) .And. ExistKey("DT6_LOJDEV", aVetDoc, @cLojCli)
			If !Empty(cCodCli) .And. !Empty(cLojCli) .And. !SA1->(MsSeek(xFilial("SA1") + cCodCli + cLojCli))
				AAdd(aVetErr,{"Cliente devedor do documento " + cCodCli + "/" + cLojCli + " não existe.","00",""}) //"Cliente devedor do documento "###" não existe."
			EndIf
		EndIf

        If ExistKey("DT6_CLICAL", aVetDoc, @cCodCli) .And. ExistKey("DT6_LOJCAL", aVetDoc, @cLojCli)
			If !Empty(cCodCli) .And. !Empty(cLojCli) .And. !SA1->(MsSeek(xFilial("SA1") + cCodCli + cLojCli))
				AAdd(aVetErr,{"Cliente de cálculo do documento " + cCodCli + "/" + cLojCli + " não existe.","00",""}) //"Cliente de cálculo do documento "###" não existe."
			EndIf
		EndIf

        DT3->(RestArea(aAreaDT3))
		SA1->(RestArea(aAreaSA1))
		DUY->(RestArea(aAreaDUY))
		SM0->(RestArea(aAreaSM0))
		cFilAnt := cFilWrk
	EndIf

EndIf

lGrava := Empty(aVetErr)

//-- Grava registros
If lGrava

	//-- Le contrato do cliente
	aContrt := TMSContrat(GetKeyVal("DT6_CLICAL", aVetDoc),;
						  GetKeyVal("DT6_LOJCAL", aVetDoc),;
						  ,;
						  GetKeyVal("DT6_SERVIC", aVetDoc),;
						  .F.,;
						  GetKeyVal("DT6_TIPFRE", aVetDoc),;
						  ,,,,,,,,,,,,,,,Iif((nPosCodNeg > 0) ,aVetDoc[nPosCodNeg,2],''))
	If Empty(aContrt)
		AAdd(aVetErr,{"Contrato do cliente " + GetKeyVal("DT6_CLICAL", aVetDoc) + "/" + GetKeyVal("DT6_LOJCAL", aVetDoc) + " não localizado.","00",""}) //"Contrato do cliente "###" não localizado."
	Else
		If Empty(aDocOri)
			//-- Formato do vetor aNfCTRC
			//-- [01] = Numero da nota fiscal do cliente
			//-- [02] = Serie da nota fiscal do cliente
			//-- [03] = Codigo Produto
			For nCntFor1 := 1 To Len(aVetNFc)

				nProdNfs := Ascan(aProdNfs, { | e | e[1] == aVetNFc[nCntFor1,nPosProCli,2] })

				If nProdNfs == 0 .And. Len(aProdNfs) == 0
					AAdd(aProdNfs, { aVetNFc[nCntFor1,nPosProCli,2], 0, 0, 0, 0, 0 } )
					nProdNfs := Len(aProdNfs)
				Else
					nProdNfs := 1
				EndIf

				aProdNfs[nProdNfs,2] += Iif(nPosQtdVol > 0,aVetNFc[nCntFor1,nPosQtdVol,2],0)
				aProdNfs[nProdNfs,3] += Iif(nPosValMer > 0,aVetNFc[nCntFor1,nPosValMer,2],0)
				aProdNfs[nProdNfs,4] += Iif(nPosPeso   > 0,aVetNFc[nCntFor1,nPosPeso  ,2],0)
				aProdNfs[nProdNfs,5] += Iif(nPosPesoM3 > 0,aVetNFc[nCntFor1,nPosPesoM3,2],0)
				aProdNfs[nProdNfs,6] += Iif(nPosBasSeg > 0,aVetNFc[nCntFor1,nPosBasSeg,2],0)

				cTipNfc := Iif(nPosTipNfc > 0,aVetNFc[nCntFor1,nPosTipNfc,2],'0')
				AAdd( aNfCTRC, {aVetNFc[nCntFor1,nPosNumNFc][2], aVetNFc[nCntFor1,nPosSerNFc][2], aVetNFc[nCntFor1,nPosProCli][2] })

				//-- Recolhe ISS
				If nPosRecIss > 0 .And. !Empty(aVetNFc[nCntFor1,nPosRecIss,2])
					cRecIss:= aVetNFc[nCntFor1,nPosRecIss,2]
				EndIf
				If Empty(cRecIss)
					cRecISS := Posicione('SA1',1,xFilial('SA1')+GetKeyVal("DT6_CLIDEV", aVetDoc)+GetKeyVal("DT6_LOJDEV", aVetDoc),'A1_RECISS')
				EndIf

				//-- Define tabela de frete
				If ExistKey("DT6_TABFRE", aVetDoc)
					cTabFre := GetKeyVal("DT6_TABFRE", aVetDoc)
				Else
					cTabFre := aContrt[1,3]
				EndIf
				//-- Define tipo da tabela de frete
				If ExistKey("DT6_TIPTAB", aVetDoc)
					cTipTab := GetKeyVal("DT6_TIPTAB", aVetDoc)
				Else
					cTipTab := aContrt[1,4]
				EndIf
				//-- Define sequencia da tabela de frete
				If ExistKey("DT6_SEQTAB", aVetDoc)
					cSeqTab := GetKeyVal("DT6_SEQTAB", aVetDoc)
				Else
					cSeqTab := Space(Len(DT6->DT6_SEQTAB))
				EndIf

				cCPAGPV:= ''
				cCPAGPV:= aContrt[ 1, 9 ]

				If lTM200Cpg //PE permite alterar a condicao de pagamento
					cCPAGPV:= ExecBlock("TM200CPG",.F.,.F.,{GetKeyVal("DT6_CLICAL", aVetDoc),GetKeyVal("DT6_LOJCAL", aVetDoc),cCPAGPV})
					SE4->( DbSetOrder( 1 ) )
					If ValType(cCPAGPV) <> "C" .Or. SE4->( ! MsSeek( xFilial('SE4') + cCPAGPV, .F. ) )
						cCPAGPV := aContrt[ 1, 9 ]
					Endif
				Endif
				//-- Monta vetor aLote
				TmsA200Lot(aContrt,;
							,;
							GetKeyVal("DT6_CLICAL", aVetDoc),;
							GetKeyVal("DT6_LOJCAL", aVetDoc),;
							"",;
							"",;
							GetKeyVal("DT6_DOCTMS", aVetDoc),;
							aVetDoc[nPosSerie,2],;
							GetKeyVal("DT6_SERTMS", aVetDoc),;
							GetKeyVal("DT6_TIPTRA", aVetDoc),;
							cCPAGPV,;			//-- Condicao Pagamento
							DUI->DUI_CODPRO,;
							"2",;
							,;
							9999,;				//-- nNfCTRC
							,;					//-- cAliasDTC
							cTipNfc)			//-- cTipNfc

				nQtdDoc := Len(aLote)
				aLote[nQtdDoc,01] := GetKeyVal("DT6_CLIREM", aVetDoc)
				aLote[nQtdDoc,02] := GetKeyVal("DT6_LOJREM", aVetDoc)
				aLote[nQtdDoc,03] := GetKeyVal("DT6_CLIDES", aVetDoc)
				aLote[nQtdDoc,04] := GetKeyVal("DT6_LOJDES", aVetDoc)
				aLote[nQtdDoc,05] := GetKeyVal("DT6_CLIDEV", aVetDoc)
				aLote[nQtdDoc,06] := GetKeyVal("DT6_LOJDEV", aVetDoc)
				aLote[nQtdDoc,07] := GetKeyVal("DT6_CLICAL", aVetDoc)
				aLote[nQtdDoc,08] := GetKeyVal("DT6_LOJCAL", aVetDoc)
				aLote[nQtdDoc,12] := aVetNFc[nCntFor1,nPosProCli,2]
				aLote[nQtdDoc,20] := Iif(nPosQtdVol > 0,aVetNFc[nCntFor1,nPosQtdVol,2],0)
				aLote[nQtdDoc,21] := Iif(nPosValMer > 0,aVetNFc[nCntFor1,nPosValMer,2],0)
				aLote[nQtdDoc,22] := Iif(nPosPeso   > 0,aVetNFc[nCntFor1,nPosPeso  ,2],0)
				aLote[nQtdDoc,23] := Iif(nPosPesoM3 > 0,aVetNFc[nCntFor1,nPosPesoM3,2],0)
				aLote[nQtdDoc,24] := Iif(nPosBasSeg > 0,aVetNFc[nCntFor1,nPosBasSeg,2],0)
				aLote[nQtdDoc,25] := GetKeyVal("DT6_CDRORI", aVetDoc)
				aLote[nQtdDoc,26] := GetKeyVal("DT6_CDRDES", aVetDoc)
				aLote[nQtdDoc,27] := GetKeyVal("DT6_CDRCAL", aVetDoc)
				aLote[nQtdDoc,28] := GetKeyVal("DT6_TIPFRE", aVetDoc)
				aLote[nQtdDoc,29] := GetKeyVal("DT6_SERVIC", aVetDoc)
				aLote[nQtdDoc,33] := GetKeyVal("DT6_TIPTRA", aVetDoc)
				aLote[nQtdDoc,54] := GetKeyVal("DT6_DEVFRE", aVetDoc)
				aLote[nQtdDoc,55] := Iif(nPosMetro3 > 0,aVetNFc[nCntFor1,nPosMetro3,2],0)
				aLote[nQtdDoc,56] := Iif(nPosQtdUni > 0,aVetNFc[nCntFor1,nPosQtdUni,2],0)
				If ExistKey("DT6_CLICON", aVetDoc) .And. ExistKey("DT6_LOJCON", aVetDoc)
					aLote[nQtdDoc,58] := GetKeyVal("DT6_CLICON", aVetDoc)
					aLote[nQtdDoc,59] := GetKeyVal("DT6_LOJCON", aVetDoc)
				Else
					aLote[nQtdDoc,58] := Space(Len(DT6->DT6_CLICON))
					aLote[nQtdDoc,59] := Space(Len(DT6->DT6_LOJCON))
				EndIf
				If ExistKey("DT6_CLIDPC", aVetDoc) .And. ExistKey("DT6_LOJDPC", aVetDoc)
					aLote[nQtdDoc,60] := GetKeyVal("DT6_CLIDPC", aVetDoc)
					aLote[nQtdDoc,61] := GetKeyVal("DT6_LOJDPC", aVetDoc)
				Else
					aLote[nQtdDoc,60] := Space(Len(DT6->DT6_CLIDPC))
					aLote[nQtdDoc,61] := Space(Len(DT6->DT6_LOJDPC))
				EndIf
				aLote[nQtdDoc,85] := cRecIss
			Next nCntFor1
		Else
			M_Posicione('DTC',3,xFilial('DTC')+aDocOri[1]+aDocOri[2]+aDocOri[3],'DTC_TIPNFC')
			cCPAGPV:= ''
			cCPAGPV:= aContrt[ 1, 9 ]

			If lTM200Cpg //PE permite alterar a condicao de pagamento
				cCPAGPV:= ExecBlock("TM200CPG",.F.,.F.,{GetKeyVal("DT6_CLICAL", aVetDoc),GetKeyVal("DT6_LOJCAL", aVetDoc),cCPAGPV})
				SE4->( DbSetOrder( 1 ) )
				If ValType(cCPAGPV) <> "C" .Or. SE4->( ! MsSeek( xFilial('SE4') + cCPAGPV, .F. ) )
					cCPAGPV := aContrt[ 1, 9 ]
				Endif
			Endif

			//-- Monta vetor aLote
			TmsA200Lot(aContrt,;
						,;
						GetKeyVal("DT6_CLICAL", aVetDoc),;
						GetKeyVal("DT6_LOJCAL", aVetDoc),;
						"",;
						"",;
						GetKeyVal("DT6_DOCTMS", aVetDoc),;
						aVetDoc[nPosSerie,2],;
						GetKeyVal("DT6_SERTMS", aVetDoc),;
						GetKeyVal("DT6_TIPTRA", aVetDoc),;
						cCPAGPV,;
						DUI->DUI_CODPRO,;
						"2",;
						,;
						9999,;				//-- nNfCTRC
						,;					//-- cAliasDTC
						DTC->DTC_TIPNFC)	//-- cTipNfc

			nQtdDoc := Len(aLote)
			aLote[nQtdDoc,01] := GetKeyVal("DT6_CLIREM", aVetDoc)
			aLote[nQtdDoc,02] := GetKeyVal("DT6_LOJREM", aVetDoc)
			aLote[nQtdDoc,03] := GetKeyVal("DT6_CLIDES", aVetDoc)
			aLote[nQtdDoc,04] := GetKeyVal("DT6_LOJDES", aVetDoc)
			aLote[nQtdDoc,05] := GetKeyVal("DT6_CLIDEV", aVetDoc)
			aLote[nQtdDoc,06] := GetKeyVal("DT6_LOJDEV", aVetDoc)
			aLote[nQtdDoc,07] := GetKeyVal("DT6_CLICAL", aVetDoc)
			aLote[nQtdDoc,08] := GetKeyVal("DT6_LOJCAL", aVetDoc)
			aLote[nQtdDoc,12] := DTC->DTC_CODPRO
			aLote[nQtdDoc,20] := GetKeyVal("DT6_QTDVOL", aVetDoc)
			aLote[nQtdDoc,21] := GetKeyVal("DT6_VALMER", aVetDoc)
			aLote[nQtdDoc,22] := GetKeyVal("DT6_PESO"  , aVetDoc)
			aLote[nQtdDoc,23] := GetKeyVal("DT6_PESOM3", aVetDoc)
			If ExistKey("DT6_BASSEG", aVetDoc)
				aLote[nQtdDoc,24] := GetKeyVal("DT6_BASSEG", aVetDoc)
			Else
				aLote[nQtdDoc,24] := 0
			EndIf
			aLote[nQtdDoc,25] := GetKeyVal("DT6_CDRORI", aVetDoc)
			aLote[nQtdDoc,26] := GetKeyVal("DT6_CDRDES", aVetDoc)
			aLote[nQtdDoc,27] := GetKeyVal("DT6_CDRCAL", aVetDoc)
			aLote[nQtdDoc,28] := GetKeyVal("DT6_TIPFRE", aVetDoc)
			aLote[nQtdDoc,29] := GetKeyVal("DT6_SERVIC", aVetDoc)
			aLote[nQtdDoc,33] := GetKeyVal("DT6_TIPTRA", aVetDoc)
			aLote[nQtdDoc,54] := GetKeyVal("DT6_DEVFRE", aVetDoc)
			aLote[nQtdDoc,55] := GetKeyVal("DT6_METRO3", aVetDoc)
			If ExistKey("DT6_QTDUNI", aVetDoc)
				aLote[nQtdDoc,56] := GetKeyVal("DT6_QTDUNI", aVetDoc)
			Else
				aLote[nQtdDoc,56] := 0
			EndIf
			If ExistKey("DT6_CLICON", aVetDoc) .And. ExistKey("DT6_LOJCON", aVetDoc)
				aLote[nQtdDoc,58] := GetKeyVal("DT6_CLICON", aVetDoc)
				aLote[nQtdDoc,59] := GetKeyVal("DT6_LOJCON", aVetDoc)
			Else
				aLote[nQtdDoc,58] := Space(Len(DT6->DT6_CLICON))
				aLote[nQtdDoc,59] := Space(Len(DT6->DT6_LOJCON))
			EndIf
			If ExistKey("DT6_CLIDPC", aVetDoc) .And. ExistKey("DT6_LOJDPC", aVetDoc)
				aLote[nQtdDoc,60] := GetKeyVal("DT6_CLIDPC", aVetDoc)
				aLote[nQtdDoc,61] := GetKeyVal("DT6_LOJDPC", aVetDoc)
			Else
				aLote[nQtdDoc,60] := Space(Len(DT6->DT6_CLIDPC))
				aLote[nQtdDoc,61] := Space(Len(DT6->DT6_LOJDPC))
			EndIf

			//-- Recolhe ISS
			cRecIss:= M_Posicione('DTC',3,xFilial('DTC')+aDocOri[1]+aDocOri[2]+aDocOri[3],'DTC_RECISS')
			If Empty(cRecIss)
				cRecISS := M_Posicione('SA1',1,xFilial('SA1')+GetKeyVal("DT6_CLIDEV", aVetDoc)+GetKeyVal("DT6_LOJDEV", aVetDoc),'A1_RECISS')
			EndIf
			aLote[nQtdDoc,85] := cRecISS

			nProdNfs := 1
			AAdd(aProdNfs, { DTC->DTC_CODPRO, 0, 0, 0, 0, 0 } )
			aProdNfs[nProdNfs,2] := GetKeyVal("DT6_QTDVOL", aVetDoc)
			aProdNfs[nProdNfs,3] := GetKeyVal("DT6_VALMER", aVetDoc)
			aProdNfs[nProdNfs,4] := GetKeyVal("DT6_PESO"  , aVetDoc)
			aProdNfs[nProdNfs,5] := GetKeyVal("DT6_PESOM3", aVetDoc)
			If ExistKey("DT6_BASSEG", aVetDoc)
				aProdNfs[nProdNfs,6] := GetKeyVal("DT6_BASSEG", aVetDoc)
			Else
				aProdNfs[nProdNfs,6] := 0
			EndIf
		EndIf

		If Empty(cLotNfc)
			cLotNFc := TmsA500Lot(cLotNFc)
		EndIf

		//-- Gera documento
		For nCntFor2 := 1 To Len(aVetVlr)

			If GetKeyVal("DT8_CODPAS", aVetVlr[nCntFor2]) <> "TF"

				nValPas += GetKeyVal("DT8_VALPAS", aVetVlr[nCntFor2])
				nValImp += GetKeyVal("DT8_VALIMP", aVetVlr[nCntFor2])
				nValTot += GetKeyVal("DT8_VALTOT", aVetVlr[nCntFor2])

				nUniPas := GetKeyVal("DT8_VALPAS", aVetVlr[nCntFor2])
				nUniImp := GetKeyVal("DT8_VALIMP", aVetVlr[nCntFor2])
				nUniTot := GetKeyVal("DT8_VALTOT", aVetVlr[nCntFor2])
			Else
				nCntTF := nCntFor2
				Loop
			EndIf

			AAdd(aFrete,{AllTrim(M_Posicione("DT3",1,xFilial("DT3") + GetKeyVal("DT8_CODPAS", aVetVlr[nCntFor2]),"DT3_DESCRI")),;
							 nUniPas,;
							 GetKeyVal("DT8_CODPAS", aVetVlr[nCntFor2]),;
							 "",;
							 nUniImp,;
							 nUniTot,;
							 Space(Len(DT6->DT6_CDRORI)),;
							 Space(Len(DT6->DT6_CDRDES)),;
							 "",;
							 "",;
							 "",;
							 "00",;
							 0,;
							 0,;
							 "2",;							 
							 "",;
							 "",;
							 "",;
							 ""})
			AAdd(aVetSol,{GetKeyVal("DT8_CODPAS", aVetVlr[nCntFor2]),;
							 Iif(ExistKey("VLR_ICMSOL", aVetVlr[nCntFor2]),GetKeyVal("VLR_ICMSOL", aVetVlr[nCntFor2]),0)})
		Next nCntFor2

		//-- Atualiza o registro "TF" Totalizador.
		If nCntTF > 0
			AAdd(aFrete,{AllTrim(M_Posicione("DT3",1,xFilial("DT3") + GetKeyVal("DT8_CODPAS", aVetVlr[nCntTF]),"DT3_DESCRI")),;
							 nValPas,;
							 GetKeyVal("DT8_CODPAS", aVetVlr[nCntTF]),;
							 "",;
							 nValImp,;
							 nValTot,;
							 Space(Len(DT6->DT6_CDRORI)),;
							 Space(Len(DT6->DT6_CDRDES)),;
							 "",;
							 "",;
							 "",;
							 "00",;
							 0,;
							 0,;
							 "2",;
							 "",;
							 "",;
							 "",;
							 ""})
			AAdd(aVetSol,{GetKeyVal("DT8_CODPAS", aVetVlr[nCntTF]),;
							 Iif(ExistKey("VLR_ICMSOL", aVetVlr[nCntTF]),GetKeyVal("VLR_ICMSOL", aVetVlr[nCntTF]),0)})
		EndIf

		If !Empty(aDocOri)
			Aadd(aTmsA500,'7')							 		//-- [01] = Status do documento DT6_STATUS
			Aadd(aTmsA500,dDataBase)							//-- [02] = Data de entrega
			Aadd(aTmsA500,aDocOri[4])							//-- [03] = % do documento original
			Aadd(aTmsA500,aDocOri[1])							//-- [04] = Filial do documento original
			Aadd(aTmsA500,aDocOri[2])							//-- [05] = Documento original
			Aadd(aTmsA500,aDocOri[3])							//-- [06] = Serie do documento original
			Aadd(aTmsA500,{})						 				//-- [07] = Valor informado x documento de complemento
			Aadd(aTmsA500,aContrt[1,9])						//-- [08] = Condicao de Pagamento
			Aadd(aTmsA500,IIf(aDocOri[5],'I','N'))			//-- [09] = Tipo da Nota (F2_TIPO] / Tipo do Pedido [C5_TIPO] : 'I'
			Aadd(aTmsA500,'0')    								//-- [10] = Tipo de Manutencao
			Aadd(aTmsA500,'' )       							//-- [11] = Observacao do Documento
			Aadd(aTmsA500,M_Posicione('DT6',1,xFilial('DT6')+aDocOri[1]+aDocOri[2]+aDocOri[3],'DT6_FILDEB'))	//-- [12] = Filial de Debito
		EndIf

		TmsA200Doc( aFrete,;
					aNfCTRC,;
					aTmsA500,;
					cLotNfc,;
					cTabFre,;
					cTipTab,;
					cSeqTab,;
					.F.,;
					aProdNfs[1,2],;
					aProdNfs[1,3],;
					aProdNfs[1,4],;
					aProdNfs[1,5],;
					0,;
					aProdNfs[1,6],;
					0,;
					0,;
					1,;
					Nil,;
					Nil,;
					Nil,;
					Nil,;
					Nil )

		//-- Grava documento
		If ExistKey("DT6_DATEMI", aVetDoc)
			dDataBase := GetKeyVal("DT6_DATEMI", aVetDoc)
		EndIf
		lEnd		:= .F.
		cFilLot := "02041"
		cLotCot := ""
		TmsA200Grv(@aMsgErr,,@aNfs,.F.,lCalImp,nPerImp,nTipImp,{aVetDoc[nPosDoc,2],aVetDoc[nPosSerie,2]},aVetSol)
	//	TmsA200Ctr(@lEnd, cLotNfc, @aVisErr, cFilLot, cLotCot, , .f.) 
		dDataBase := dDatAnt

		If !Empty(aMsgErr)
			AaddMsgErr(aMsgErr,@aVetErr)
		Else
			//-- Atualiza o status do lote
			TMSA200Sta( Nil, cLotNFc, "3" )
		EndIf
	EndIf
EndIf

If lExbHlp .And. !Empty(aVetErr)
	TmsMsgErr(aVetErr)
EndIf

DT6->(RestArea(aAreaDT6))
DTC->(RestArea(aAreaDTC))
DUI->(RestArea(aAreaDUI))
RestArea(aArea)

Return( aVetErr )

/*/{Protheus.doc} GetKeyPos
Retorna a posição de uma chave (posição 1) em um array

@param   cKey   - Chave pesquisada
@param   aKeys  - Array a ser pesquisado

@return  numérico - Retorna a posição da chave
@author  Izac Silvério Ciszevski
/*/
Static Function GetKeyPos(cKey, aKeys)

    Return Ascan(aKeys, {|x| AllTrim( Upper(x[1] ) ) == cKey })

/*/{Protheus.doc} GetKeyVal
Retorna o valor de uma chave (posição 1) em um array

@param   cKey   - Chave pesquisada
@param   aKeys  - Array a ser pesquisado

@return  variável - Retorna o conteúdo da chave
@author  Izac Silvério Ciszevski
/*/
Static Function GetKeyVal(cKey, aKeys)

    Return aKeys[Ascan(aKeys, {|x| AllTrim( Upper(x[1] ) ) == cKey }),2]

/*/{Protheus.doc} ExistKey
Retorna se uma chave(posição 1) existe em um array

@param   cKey     - Chave pesquisada
@param   aKeys    - Array a ser pesquisado
@param   [xValor] - [Opcional] - Se encontrar a chave, preenche seu conteúdo.
                    Deve ser passado por referência.

@return  lógico - Retorna .T. se encontrou a chave
@author  Izac Silvério Ciszevski
/*/
Static Function ExistKey(cKey, aKeys, xValor)
    Local nPos := 0

    nPos := Ascan(aKeys,{|x| AllTrim(Upper(x[1])) == cKey})

    If nPos > 0
        xValor := aKeys[nPos, 2]
    EndIf

    Return nPos > 0

    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M_Posicione  ºAutor  ³Microsiga        º Data ³  24/04/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para manter em cache os recnos utilizadas para       º±±
±±º          ³substituir a funcao posicione originalmente chamada         º±±
±±º          ³o cache sera mantido no array STATIC a_Posicion             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M_Posicione(cAlias,nOrdem,cChave,cCampoRet)
Local nPos := 0
Local cAuxFil := cEmpAnt+cFilAnt+xFilial(cAlias)
Local nOrdAux := StrZero(nOrdem,2)
Local xRetorno

(cAlias)->( dbSetOrder(nOrdem) )

If ( nPos := aScan(a_Posicion,{|x|x[1]+x[2]+x[3]+x[4]==cAuxFil+cAlias+nOrdAux+cChave}) ) > 0
    (cAlias)->( dbGoto(a_Posicion[nPos, 5]) )
    xRetorno := &(cAlias+"->("+cCampoRet+")")
Else
	If	(cAlias)->(MsSeek(cChave))
		aAdd(a_Posicion, { cAuxFil, cAlias, nOrdAux, cChave, (cAlias)->(Recno()) } )
	EndIf
	xRetorno := &(cAlias+"->("+cCampoRet+")")
EndIf

Return(xRetorno)

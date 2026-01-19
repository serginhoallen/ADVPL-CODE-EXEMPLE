
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PRENOTAº Autor ³ Luiz Alberto º Data ³ 29/10/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Leitura e Importacao Arquivo XML para geração de Pre-Nota  º±±
±±º          ³                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//-- Ponto de Entrada para incluir botão na Pré-Nota de Entrada

#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#DEFINE CRLF Chr( 13)+Chr( 10)
/* ATENCAO PARA QUE A ROTINA FUNCIONE CORRETAMENTE
EXISTE A NECESSIDADE DE CRIAÇÃO DE DOIS INDICES

TABELA SA5
CHAVE: FILIAL + FORNECEDOR + LOJA + CODIGO PRODUTO NO FORNECEDOR

A5_FILIAL + A5_FORNECE + A5_LOJA + A5_CODPRF

NICK NAME - > FORPROD

TABELA SA7
CHAVE: FILIAL + CLIENTE + LOJA + CODIGO PRODUTO CLIENTE

A7_FILIAL + A7_CLIENTE + A7_LOJA + A7_CODCLI

NICK NAME -> CLIPROD

*/
User Function PreNotaXML
Local aTipo			:={'N','B','D'}
Local cFile 		:= Space(10)
Local _FatorConv    := 1   
Local _TpFatorConv  := ' '
Local Nx := 1
Local kk := 1
Local ll := 1
Local Ni := 1
Local nItem := 1
Local nPos := 0
Private CPERG   		:="NOTAXML"
Private Caminho 		:= "K:\Notas Fiscais (XML) 2016\" //"E:\Protheus10_Teste\protheus_data\XmlNfe\  Foi alterado para \System\XmlNfe\ para funcionar de qualquer estacao Emerson Holanda 10/11/10
Private _cMarca   		:= GetMark()
Private aFields   		:= {}
Private cArq
Private aFields2  		:= {}
Private cArq2
Private lPcNfe			:= GETMV("MV_PCNFE")
Private _aDD_Peso   	:=.F.
Private _abretxt    	:=.F.
Private _lFaltaPedido 	:= .F.

Private TC8 := GetNextAlias() //Alias Tabela Temporária
Private TC9 := GetNextAlias() //Alias Tabela Temporária

PutMV("MV_PCNFE",.f.)


nTipo := 1
Do While .T.
	cCodBar := Space(100)
	cLctLF := "N"
	DEFINE MSDIALOG _oPT00005 FROM  50, 050 TO 400,500 TITLE OemToAnsi('Busca de XML de Notas Fiscais de Entrada') PIXEL	// "Movimenta‡„o Banc ria"
	
	@ 003,005 Say OemToAnsi("Cod Barra NFE") Size 040,030
	@ 030,005 Say OemToAnsi("Tipo Nota Entrada:") Size 070,030
	@ 050,005 say OemToAnsi("Lançamento LF [S/N]:") Size 070,030
	
	@ 003,060 Get cCodBar  Picture "@!S80" Valid (AchaFile(@cCodBar),If(!Empty(cCodBar),_oPT00005:End(),.t.))  Size 150,030
	@ 020,060 RADIO oTipo VAR nTipo ITEMS "Nota Normal","Nota Beneficiamento","Nota Devolução" SIZE 70,10 OF _oPT00005
	@ 050,060 Get cLctLF  Picture "@!" Valid cLctLF$("SN") Size 10,030
	
	
	@ 135,060 Button OemToAnsi("Arquivo") Size 036,016 Action (GetArq(@cCodBar),_oPT00005:End())
	@ 135,110 Button OemToAnsi("Ok")  Size 036,016 Action (_oPT00005:End())
	@ 135,160 Button OemToAnsi("Sair")   Size 036,016 Action Fecha()
	
	Activate Dialog _oPT00005 CENTERED
	
	MV_PAR01 := nTipo
	
	cFile := cCodBar
	If !File(cFile) .and. !Empty(cFile)
		MsgAlert("Arquivo Não Encontrado no Local de Origem Indicado!")
		PutMV("MV_PCNFE",lPcNfe)
		Return
	Endif
	
	Private nHdl    := fOpen(cFile,0)
	
	
	aCamposPE:={}
	
	If nHdl == -1
		If !Empty(cFile)
			MsgAlert("O arquivo de nome "+cFile+" nao pode ser aberto! Verifique os parametros.","Atencao!")
		Endif
		PutMV("MV_PCNFE",lPcNfe)
		Return
	Endif
	nTamFile := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	fClose(nHdl)
	
	cAviso := ""
	cErro  := "" 
    cTipoXML := ""
	cBuffer := StrTran(cBuffer,"nm:","") //retira o 'nm:' do cbuffer. variavel que armazena a leitura do xml - david j g paiva 01/02/16

	oNfe := XmlParser(cBuffer,"_",@cAviso,@cErro)
    If &("Type('oNFe:_procEventoNFe')<> 'U'")
        cTipoXML:=oNFe:_procEventoNFe:_evento:_InfEvento:_tpEvento:TEXT
        if alltrim(cTipoXML) = "110110"
           cTipoXML+= " Carta de Correção" 
        endif                   
        if alltrim(cTipoXML) = "110111"
           cTipoXML+= " - Cancelamento " 
        endif                   
        // 110110 = Carta de Correcao
        // 110111 = Cancelamento 
		MsgAlert("Estrutura do XML Não está ok, XML de " + cTipoXML)
		PutMV("MV_PCNFE",lPcNfe)
		Return
	endif
	Private oNF
	Private oNFChv
	  If &("Type('oNFe:_NfeProc')<> 'U'")
		oNF := oNFe:_NFeProc:_NFe
	  Else
		oNF := oNFe:_NFe
      Endif
	oNFChv := oNFe:_NFeProc:_protNFe
	
	Private oEmitente  := oNF:_InfNfe:_Emit
	Private oIdent     := oNF:_InfNfe:_IDE
	Private oDestino   := oNF:_InfNfe:_Dest
	Private oTotal     := oNF:_InfNfe:_Total
	Private oTransp    := oNF:_InfNfe:_Transp
	Private oDet       := oNF:_InfNfe:_Det
	Private cChvNfe    := oNFChv:_INFPROT:_CHNFE:TEXT
	Private oICM	   := nil
	Private oMed       := nil
	
	//	<chNFe>41101108365527000121550050000014611623309134</chNFe>
	If &("Type('oNF:_InfNfe:_ICMS')<> 'U'")
		oICM := oNF:_InfNfe:_ICMS
	Endif
	Private oFatura    := IIf(&("Type('oNF:_InfNfe:_Cobr')=='U'"),Nil,oNF:_InfNfe:_Cobr)
	Private cEdit1	   := Space(15)
	Private _DESCdigit :=space(55)
	Private _NCMdigit  :=space(8)
	
	
	oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
	// Validações -------------------------------
	// -- CNPJ da NOTA = CNPJ do CLIENTE ? oEmitente:_CNPJ
	If MV_PAR01 = 1
		cTipo := "N"
	ElseIF MV_PAR01 = 2
		cTipo := "B"
	ElseIF MV_PAR01 = 3
		cTipo := "D"
	Endif
	
	
	// CNPJ ou CPF
	
	cCgc := AllTrim(IIf(&("Type('oEmitente:_CPF')=='U'"),oEmitente:_CNPJ:TEXT,oEmitente:_CPF:TEXT))
	
	If MV_PAR01 = 1 // Nota Normal Fornecedor
		If !SA2->(dbSetOrder(3), dbSeek(xFilial("SA2")+cCgc))
			MsgAlert("CNPJ Origem Não Localizado - Verifique " + cCgc)
			PutMV("MV_PCNFE",lPcNfe)
			Return
		Endif
	Else
		If !SA1->(dbSetOrder(3), dbSeek(xFilial("SA1")+cCgc))
			MsgAlert("CNPJ Origem Não Localizado - Verifique " + cCgc)
			PutMV("MV_PCNFE",lPcNfe)
			Return
		Endif
	Endif
	
	// -- Nota Fiscal já existe na base ?
	If SF1->(DbSeek(XFilial("SF1")+Right("000000000"+Alltrim(OIdent:_nNF:TEXT),9)+Padr(OIdent:_serie:TEXT,3)+SA2->A2_COD+SA2->A2_LOJA))
		IF MV_PAR01 = 1
			MsgAlert("Nota No.: "+Right("000000000"+Alltrim(OIdent:_nNF:TEXT),9)+"/"+OIdent:_serie:TEXT+" do Fornec. "+SA2->A2_COD+"/"+SA2->A2_LOJA+" Ja Existe. A Importacao sera interrompida")
		Else
			MsgAlert("Nota No.: "+Right("000000000"+Alltrim(OIdent:_nNF:TEXT),9)+"/"+OIdent:_serie:TEXT+" do Cliente "+SA1->A1_COD+"/"+SA1->A1_LOJA+" Ja Existe. A Importacao sera interrompida")
		Endif
		PutMV("MV_PCNFE",lPcNfe)
		Return Nil
	EndIf
	
	aCabec := {}
	aItens := {}
	//If OIdent:_serie:TEXT ='0'
	//	aadd(aCabec,{"F1_SERIE"  ,"   ",Nil,Nil})
	//Else
	//Endif
	
	if &("Type('OIdent:_dhEmi')<> 'U'")
		cData:=Alltrim(OIdent:_dhEmi:TEXT)
		dData:=CTOD(Substr(cData,9,2)+'/'+Substr(cData,6,2)+'/'+left(cData,4))
		dHora:=Substr(cData,12,8)
	elseif &("Type('OIdent:_dEmi')<> 'U'")
		cData:=Alltrim(OIdent:_dEmi:TEXT)
		dData:=CTOD(Substr(cData,9,2)+'/'+Substr(cData,6,2)+'/'+left(cData,4))
		dHora:="08:00:00"
	endif
    	aadd(aCabec,{"F1_TIPO"   ,If(MV_PAR01==1,"N",If(MV_PAR01==2,'B','D')),Nil,Nil})
	    aadd(aCabec,{"F1_FORMUL" ,"N",Nil,Nil})
	    aadd(aCabec,{"F1_DOC"    ,Right("000000000"+Alltrim(OIdent:_nNF:TEXT),9),Nil,Nil})
    	aadd(aCabec,{"F1_SERIE"  ,OIdent:_serie:TEXT,Nil,Nil})
	    aadd(aCabec,{"F1_EMISSAO",dData,Nil,Nil})
    	aadd(aCabec,{"F1_FORNECE",If(MV_PAR01=1,SA2->A2_COD,SA1->A1_COD),Nil,Nil})
    	aadd(aCabec,{"F1_LOJA"   ,If(MV_PAR01=1,SA2->A2_LOJA,SA1->A1_LOJA),Nil,Nil})
     	aadd(aCabec,{"F1_ESPECIE","SPED ",Nil,Nil})
    	aadd(aCabec,{"F1_HORA",dHora,Nil,Nil})	
    	aadd(aCabec,{"F1_CHVNFE",cChvNfe,Nil,Nil})
    	aadd(aCabec,{"F1_ORIGLAN",iif(cLctLF="S","LF",""),Nil,Nil})
    	aadd(aCabec,{"F1_STATUS",iif(cLctLF="S","A"," "),Nil,Nil})
    	aadd(aCabec,{"F1_COND",iif(cLctLF="S","001","   "),Nil,Nil})
        aadd(aCabec,{"F1_BASEICM",iif(cLctLF="S",Val(oTotal:_ICMStot:_vBC:TEXT),0),Nil,Nil})
        aadd(aCabec,{"F1_VALICM",iif(cLctLF="S",Val(oTotal:_ICMStot:_vICMS:TEXT),0),Nil,Nil})
        aadd(aCabec,{"F1_VALMERC",iif(cLctLF="S",Val(oTotal:_ICMStot:_vProd:TEXT),0),Nil,Nil})
        aadd(aCabec,{"F1_VALIPI",iif(cLctLF="S",Val(oTotal:_ICMStot:_vIPI:TEXT),0),Nil,Nil})
        aadd(aCabec,{"F1_VALBRUT",iif(cLctLF="S",Val(oTotal:_ICMStot:_vNF:TEXT),0),Nil,Nil})
        aadd(aCabec,{"F1_FRETE"	,iif(cLctLF="S",Val(oTotal:_ICMStot:_vFrete:TEXT),0),Nil,Nil})//F1_FRETE
		//If cTipo == "N"
	//	aadd(aCabec,{"F1_COND" ,If(Empty(SA2->A2_COND),'007',SA2->A2_COND),Nil,Nil})
	//Else
	//	aadd(aCabec,{"F1_COND" ,If(Empty(SA1->A1_COND),'007',SA1->A1_COND),Nil,Nil})
	//Endif
	
////// ELIMINA ARQUIVO DOS PESOS
	If FERASE("C:\TEMP\B1_SEM_PESO.TXT") == -1
        MsgAlert('Problemas com a eliminacao do Arquivo C:\TEMP\B1_SEM_PESO.TXT')
    Endif
//////////////////////////////////////

	// Primeiro Processamento
	// Busca de Informações para Pedidos de Compras
	cProds := ''
	aPedIte:={}
	
	For nX := 1 To Len(oDet)
		cEdit1 := Space(15)
		_DESCdigit :=space(55)
		_NCMdigit  :=space(8)
	    cProdBar   := space(13)
	
		
		If MV_PAR01 = 1
			cProduto:=PadR(AllTrim(oDet[nX]:_Prod:_cProd:TEXT),TamSx3("A5_CODPRF")[1])
			xProduto:=cProduto
     		If &("Type('oDet[' + alltrim(str(nX,3)) + ']:_Prod:_cEAN')<> 'U'")
               cProdBar := AllTrim(oDet[nX]:_Prod:_cEAN:TEXT)
            endif
			
			cNCM :=IIF(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_NCM')=='U'"),space(12),oDet[nX]:_Prod:_NCM:TEXT)
			cCEST:=IIF(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_CEST')=='U'"),space(9),oDet[nX]:_Prod:_CEST:TEXT)
			Chkproc=.F.
			
			// SA5->(DbOrderNickName("FORPROD"))   // FILIAL + FORNECEDOR + LOJA + CODIGO PRODUTO NO FORNECEDOR
			// Protheus 12.1.17 nao encontra DbOrderNickName. Mauro - Solutio. 10/07/2018.
			DbSelectArea("SA5")
			SA5->(DbSetOrder(14))   // FILIAL + FORNECEDOR + LOJA + CODIGO PRODUTO NO FORNECEDOR
			If !SA5->(dbSeek(xFilial("SA5")+SA2->A2_COD+SA2->A2_LOJA+cProduto))
				If !MsgYesNo ("Produto Cod.: "+cProduto+" Nao Encontrado. Digita Codigo de Substituicao?")
					PutMV("MV_PCNFE",lPcNfe)
					Return Nil
				Endif
				cEdit1 := cProduto
				DEFINE MSDIALOG _oDlg TITLE "Dig.Cod.Substituicao" FROM C(177),C(192) TO C(509),C(659) PIXEL
				
				// Cria as Groups do Sistema
				@ C(002),C(003) TO C(071),C(186) LABEL "Dig.Cod.Substituicao " PIXEL OF _oDlg
				
				// Cria Componentes Padroes do Sistema
				@ C(012),C(027) Say "Produto: "+cProduto+" - NCM: "+cNCM Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(020),C(027) Say "Descricao: "+oDet[nX]:_Prod:_xProd:TEXT Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(028),C(070) MsGet oEdit1 Var cEdit1 F3 "SB1" Valid(ValProd()) Size C(060),C(009) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(040),C(027) Say "Produto digitado: "+cEdit1+" - NCM: "+_NCMdigit Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(048),C(027) Say "Descricao: "+_DESCdigit Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(004),C(194) Button "Processar" Size C(037),C(012) PIXEL OF _oDlg Action(Troca())
				@ C(025),C(194) Button "Cancelar" Size C(037),C(012) PIXEL OF _oDlg Action(_oDlg:End())
				oEdit1:SetFocus()
				
				ACTIVATE MSDIALOG _oDlg CENTERED
				If Chkproc!=.T.
					MsgAlert("Produto Cod.: "+cProduto+" Nao Encontrado. A Importacao sera interrompida")
					PutMV("MV_PCNFE",lPcNfe)
					Return Nil
				Else
					If SA5->(dbSetOrder(1), dbSeek(xFilial("SA5")+SA2->A2_COD+SA2->A2_LOJA+cEdit1))
						RecLock("SA5",.f.)
					Else
						Reclock("SA5",.t.)
					Endif
					
					SA5->A5_FILIAL := xFilial("SA5")
					SA5->A5_FORNECE := SA2->A2_COD
					SA5->A5_LOJA 	:= SA2->A2_LOJA
					SA5->A5_NOMEFOR := SA2->A2_NOME
					SA5->A5_PRODUTO := cEdit1 //SB1->B1_COD
					SA5->A5_NOMPROD := oDet[nX]:_Prod:_xProd:TEXT
					SA5->A5_CODBAR  := cProdBar
					//			 		SA5->A5_PRODDES :=
					SA5->A5_CODPRF  := xProduto
					SA5->(MsUnlock())
            		SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+SA5->A5_PRODUTO))
				EndIf
			endif
			pIPI:=0
	    	if &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_IPI:_IPITrib:_pIPI')<> 'U'")
               pIPI := Val(oDet[nX]:_Imposto:_IPI:_IPITrib:_pIPI:TEXT)
	    	endif
	    	/////////////////////////////////////////////////////////////////////////////////////////////////////////////
	    	// ******  VERIFICAR SE TEM SALDO NA SB2  ***** ////////
		    	_wl_qtd:=0
		    	if	SB2->(dbSetOrder(1), dbSeek(xFilial("SB2")+SA5->A5_PRODUTO))
					While SB2->(!Eof()) .and. (SB2->B2_COD = SA5->A5_PRODUTO)
						_wl_qtd+= SB2->B2_QATU
						SB2->(dbSkip(1))
					Enddo
		    	endif
	    	///*************************************************////
	    	//////////////////////////////////////////////////////////////////////////////////////////////////////////////
			SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+SA5->A5_PRODUTO))
			RecLock("SB1",.F.)
			if cCEST <> space(9)
					SB1->B1_CEST := cCEST
					Cconteudo:= SA5->A5_PRODUTO+" - INCLUINDO CEST  DO NCM NA NOTA "+alltrim(cNCM)+ " - ALTERADO AUTOMATICAMENTE"
					_geralog("xmlCEST",Cconteudo,"_abretxt")				
			endif
			If  SB1->B1_POSIPI <> cNCM 
			    if _wl_qtd=0
					SB1->B1_POSIPI := cNCM
					Cconteudo:= SA5->A5_PRODUTO+" - mudou NCM de "+alltrim(SB1->B1_POSIPI)+ " Para-> "+alltrim(cNCM)+ " - ALTERADO AUTOMATICAMENTE, Item com saldo ZERADO "
					_geralog("xmlNCM",Cconteudo,"_abretxt")				
				else
					Cconteudo:= SA5->A5_PRODUTO+" - mudou NCM de "+alltrim(SB1->B1_POSIPI)+ " Para-> "+alltrim(cNCM)+ " - Nao foi Alterado, Item com saldo de  " + str(_wl_qtd,6)
					_geralog("xmlNCM",Cconteudo,"_abretxt")				
				endif
			Endif
            if pIPI>0
               SB1->B1_IPI := pIPI 
            endif
			SB1->B1_CODBAR := cProdBar
			MSUnLock()
			if SB1->B1_PESO <= 0
		      If File("C:\TEMP\B1_SEM_PESO.TXT")
		         hdl := FOpen("C:\TEMP\B1_SEM_PESO.TXT", 1)
		         FSeek(hdl,0,2)
			  Else
		      	if ! ExistDir("C:\TEMP")  
		           nRet := MakeDir( "C:\TEMP")
		           if nRet != 0
		              MsgInfo( "Não foi possível criar o diretório c:\temp . Erro: " + cValToChar( FError() ) )
		              Return
		           endif
		      	endif     
		        hdl := FCreate("C:\TEMP\B1_SEM_PESO.TXT", 0)
                FWrite(hdl,"Produto "+chr(9)+"Peso Liquido"+chr(9)+"Peso Bruto"+CRLF)
		      Endif
		      FWrite(hdl,SA5->A5_PRODUTO+chr(9)+str(SB1->B1_PESO,5,2)+chr(9)+str(SB1->B1_PESO,5,2)+CRLF)
		      FClose(hdl)
              _aDD_Peso := .t.
// 03/04/17 - VERIFICAR ONDE COLOCAR ESTE CODIGO, COORDENADOR QUER QUE SOBREPONHA E NO FINAL ABRA  - NA LINHA 884
// shellExecute( "Open", "C:\Windows\System32\notepad.exe", cFile, "C:\", 1 )		      
	      
			endif
// copia da area do XML ICMS10			
//<modBCST>4</modBCST>
//<pMVAST>51.1900</pMVAST>
//<vBCST>1882.13</vBCST>
//<pICMSST>18.00</pICMSST>
//<vICMSST>189.39</vICMSST>
		Else
			
			cProduto:=PadR(AllTrim(oDet[nX]:_Prod:_cProd:TEXT),TamSx3("A7_CODCLI")[1])
     		xProduto:=cProduto
	   		If &("Type('oDet[' + alltrim(str(nX,3)) + ']:_Prod:_cEAN')<> 'U'")
               cProdBar:= AllTrim(oDet[nX]:_Prod:_cEAN:TEXT)
            endif
			cNCM:=IIF(&("Type('oDet[' + alltrim(str(nX,3)) + ']:_Prod:_NCM')=='U'"),space(12),oDet[nX]:_Prod:_NCM:TEXT)
			cCEST:=IIF(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_CEST')=='U'"),space(9),oDet[nX]:_Prod:_CEST:TEXT)
			Chkproc=.F.
			
			// Protheus 12.1.17 nao encontra DbOrderNickName. Mauro - Solutio. 27/07/2018.
			// SA7->(DbOrderNickName("CLIPROD"))   // FILIAL + FORNECEDOR + LOJA + CODIGO PRODUTO NO FORNECEDOR
			DbSelectArea("SA7")
			DbSetOrder(4)
			
			If !SA7->(dbSeek(xFilial("SA7")+SA1->A1_COD+SA1->A1_LOJA+cProduto))
				If !MsgYesNo ("Produto Cod.: "+cProduto+" Nao Encontrado. Digita Codigo de Substituicao?")
					PutMV("MV_PCNFE",lPcNfe)
					Return Nil
				Endif
				cEdit1 := cProduto
				DEFINE MSDIALOG _oDlg TITLE "Dig.Cod.Substituicao" FROM C(177),C(192) TO C(509),C(659) PIXEL
				
				// Cria as Groups do Sistema
				@ C(002),C(003) TO C(071),C(186) LABEL "Dig.Cod.Substituicao " PIXEL OF _oDlg
				
				// Cria Componentes Padroes do Sistema
				@ C(012),C(027) Say "Produto: "+cProduto+" - NCM: "+cNCM Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(020),C(027) Say "Descricao: "+oDet[nX]:_Prod:_xProd:TEXT Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(028),C(070) MsGet oEdit1 Var cEdit1 F3 "SB1" Valid(ValProd()) Size C(060),C(009) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(040),C(027) Say "Produto digitado: "+cEdit1+" - NCM: "+_NCMdigit Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(048),C(027) Say "Descricao: "+_DESCdigit Size C(150),C(008) COLOR CLR_HBLUE PIXEL OF _oDlg
				@ C(004),C(194) Button "Processar" Size C(037),C(012) PIXEL OF _oDlg Action(Troca())
				@ C(025),C(194) Button "Cancelar" Size C(037),C(012) PIXEL OF _oDlg Action(_oDlg:End())
				oEdit1:SetFocus()
				
				ACTIVATE MSDIALOG _oDlg CENTERED
				If Chkproc!=.T.
					MsgAlert("Produto Cod.: "+cProduto+" Nao Encontrado. A Importacao sera interrompida")
					PutMV("MV_PCNFE",lPcNfe)
					Return Nil
				Else
					If SA7->(dbSetOrder(1), dbSeek(xFilial("SA7")+SA1->A1_COD+SA1->A1_LOJA+cEdit1))
						RecLock("SA7",.f.)
					Else
						Reclock("SA7",.t.)
					Endif
					
					SA7->A7_FILIAL := xFilial("SA7")
					SA7->A7_CLIENTE := SA1->A1_COD
					SA7->A7_LOJA 	:= SA1->A1_LOJA
					SA7->A7_DESCCLI := oDet[nX]:_Prod:_xProd:TEXT
					SA7->A7_PRODUTO := cEdit1 //SB1->B1_COD
					SA7->A7_CODCLI  := xProduto
					SA7->(MsUnlock())
				EndIf
			Endif
			pIPI:=0
	    	if &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_IPI:_IPITrib:_pIPI')<> 'U'")
               pIPI := Val(oDet[nX]:_Imposto:_IPI:_IPITrib:_pIPI:TEXT)
	    	endif
            SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+SA7->A7_PRODUTO))
			RecLock("SB1",.F.)
			if cCEST <> space(9)
					SB1->B1_CEST := cCEST
					Cconteudo:= SA5->A5_PRODUTO+" - INCLUINDO CEST  DO NCM NA NOTA "+alltrim(cNCM)+ " - ALTERADO AUTOMATICAMENTE"
					_geralog("xmlCEST",Cconteudo,"_abretxt")				
			endif
			If  SB1->B1_POSIPI <> cNCM
		//		SB1->B1_POSIPI := cNCM
			Endif
			if pIPI>0
			   SB1->B1_IPI := pIPI 
			endif
			SB1->B1_CODBAR := cProdBar
			MSUnLock()
		Endif
		SB1->(dbSetOrder(1))
		
		cProds += ALLTRIM(SB1->B1_COD)+'/'
		
		AAdd(aPedIte,{SB1->B1_COD,Val(oDet[nX]:_Prod:_qTrib:TEXT),Round(Val(oDet[nX]:_Prod:_vProd:TEXT)/Val(oDet[nX]:_Prod:_qCom:TEXT),6),Val(oDet[nX]:_Prod:_vProd:TEXT)})
		
	Next nX
	
	// Retira a Ultima "/" da Variavel cProds
	
	cProds := Left(cProds,Len(cProds)-1)
	
	aCampos := {}
	aCampos2:= {}
	
	AADD(aCampos,{'T9_OK'			,'#','@!','2','0'})
	AADD(aCampos,{'T9_PEDIDO'		,'Pedido','@!','6','0'})
	AADD(aCampos,{'T9_ITEM'			,'Item','@!','3','0'})
	AADD(aCampos,{'T9_PRODUTO'		,'PRODUTO','@!','15','0'})
	AADD(aCampos,{'T9_DESC'			,'Descrição','@!','40','0'})
	AADD(aCampos,{'T9_UM'			,'Un','@!','02','0'})
	AADD(aCampos,{'T9_QTDE'			,'Qtde','@EZ 999,999.9999','10','4'})
	AADD(aCampos,{'T9_UNIT'			,'Unitario','@EZ 9,999,999.99','12','2'})
	AADD(aCampos,{'T9_TOTAL'		,'Total','@EZ 99,999,999.99','14','2'})
	AADD(aCampos,{'T9_DTPRV'		,'Dt.Prev','','10','0'})
	AADD(aCampos,{'T9_ALMOX'		,'Alm','','2','0'})
	AADD(aCampos,{'T9_OBSERV'		,'Observação','@!','30','0'})
	AADD(aCampos,{'T9_CCUSTO'		,'C.Custo','@!','6','0'})
	
	AADD(aCampos2,{'T8_NOTA'			,'N.Fiscal','@!','9','0'})
	AADD(aCampos2,{'T8_SERIE'		,'Serie','@!','3','0'})
	AADD(aCampos2,{'T8_PRODUTO'		,'PRODUTO','@!','15','0'})
	AADD(aCampos2,{'T8_DESC'			,'Descrição','@!','40','0'})
	AADD(aCampos2,{'T8_UM'			,'Un','@!','02','0'})
	AADD(aCampos2,{'T8_QTDE'			,'Qtde','@EZ 999,999.9999','10','4'})
	AADD(aCampos2,{'T8_UNIT'			,'Unitario','@EZ 9,999,999.99','12','2'})
	AADD(aCampos2,{'T8_TOTAL'		,'Total','@EZ 99,999,999.99','14','2'})
	
	Cria_TC9()
	
	For ni := 1 To Len(aPedIte)
		(TC8)->(DBAppend()) //RecLock("TC8",.t.)
		
		(TC8)->T8_NOTA 	:= Right("000000000"+Alltrim(OIdent:_nNF:TEXT),9)
		(TC8)->T8_SERIE 	:= OIdent:_serie:TEXT
		(TC8)->T8_PRODUTO := aPedIte[nI,1]
		(TC8)->T8_DESC	:= Posicione("SB1",1,xFilial("SB1")+aPedIte[nI,1],"B1_DESC")
		(TC8)->T8_UM		:= SB1->B1_UM
		
		(TC8)->T8_QTDE	:= aPedIte[nI,2]
		
		(TC8)->T8_UNIT	:= aPedIte[nI,3]
		(TC8)->T8_TOTAL	:= aPedIte[nI,4]
		(TC8)->(DBCommit()) //(TC8)->(msUnlock())
		
	Next
	TC8->(dbGoTop())
	
	Monta_TC9()
	
	lOk := .f.
	lOut := .f.	//POLIESTER
	If !Empty((TC9)->(RecCount())) .and. cLctLF == "N"
		
		
		DbSelectArea(TC9)
		@ 100,005 TO 500,750 DIALOG oDlgPedidos TITLE "Pedidos de Compras Associados ao XML selecionado!"	//Poliester
		
		
		@ 006,005 TO 100,325 BROWSE (TC9) MARK "T9_OK" FIELDS aCampos Object _oBrwPed
		
		@ 066,330 BUTTON "Marcar"         SIZE 40,15 ACTION MsAguarde({||MarcarTudo()},'Marcando Registros...')
		@ 086,330 BUTTON "Desmarcar"      SIZE 40,15 ACTION MsAguarde({||DesMarcaTudo()},'Desmarcando Registros...')
		@ 106,330 BUTTON "Processar"	  SIZE 40,15 ACTION MsAguarde({|| lOk := .t. , Close(oDlgPedidos)},'Gerando e Enviando Arquivo...')
		@ 183,330 BUTTON "Sair"			  SIZE 40,15 ACTION MsAguarde({|| lOut := .t., Close(oDlgPedidos)},'Saindo do Sistema')	//POLIESTER
//		@ 183,330 BUTTON "Sair"           SIZE 40,15 ACTION Close(oDlgPedidos)
		
//		Processa({||  } ,"Selecionando Informacoes de Pedidos de Compras...")
		
		DbSelectArea(TC8)
		
		@ 100,005 TO 190,325 BROWSE (TC8) FIELDS aCampos2 Object _oBrwPed2
		
		DbSelectArea(TC9)
		
		_oBrwPed:bMark := {|| Marcar()}
		
		ACTIVATE DIALOG oDlgPedidos CENTERED
		
	Endif

//Verifica se o usuário clicou no botão para sair, anteriormente se ele clicasse para sair o sistema ainda fazia a inserçao dos dados, agora não. - Poliester
	If lOut
		Return()
	Endif

	// Verifica se o usuario selecionou algum pedido de compra
	
	dbSelectArea(TC9)
	(TC9)->(dbGoTop())
	ProcRegua(Reccount())
	
	lMarcou := .f.
	
	While !Eof() .And. lOk
		IncProc()
		If (TC9)->T9_OK  <> _cMarca
			dbSelectArea(TC9)
			(TC9)->(dbSkip(1));Loop
		Else
			lMarcou := .t.
			Exit
		Endif
		(TC9)->(dbSkip(1))
	Enddo                                                 
	
	
	
	
	For nX := 1 To Len(oDet)
		
		// Validacao: Produto Existe no SB1 ?
		// Se não existir, abrir janela c/ codigo da NF e descricao para digitacao do cod. substituicao.
		// Deixar opção para cancelar o processamento //  Descricao: oDet[nX]:_Prod:_xProd:TEXT
		
		
		aLinha := {}
		cProduto:=Right(AllTrim(oDet[nX]:_Prod:_cProd:TEXT),20)
		xProduto:=cProduto
		
		cNCM:=IIF(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_NCM')=='U'"),space(12),oDet[nX]:_Prod:_NCM:TEXT)
		Chkproc=.F.
		
		If MV_PAR01 == 1
			// Protheus 12.1.17 nao encontra DbOrderNickName. Mauro - Solutio. 27/07/2018.
			// SA5->(DbOrderNickName("FORPROD"))   // FILIAL + FORNECEDOR + LOJA + CODIGO PRODUTO NO FORNECEDOR
			DbSelectArea("SA5")
			DbSetOrder(14)
			SA5->(dbSeek(xFilial("SA5")+SA2->A2_COD+SA2->A2_LOJA+cProduto))
			SB1->(dbSetOrder(1) , dbSeek(xFilial("SB1")+SA5->A5_PRODUTO))
		Else
			// Protheus 12.1.17 nao encontra DbOrderNickName. Mauro - Solutio. 27/07/2018.
			// SA7->(DbOrderNickName("CLIPROD"))
			DbSelectArea("SA7")
			DbSetOrder(4)
			SA7->(dbSeek(xFilial("SA7")+SA1->A1_COD+SA1->A1_LOJA+cProduto))
			SB1->(dbSetOrder(1) , dbSeek(xFilial("SB1")+SA7->A7_PRODUTO))
		Endif
		_cfop:=oDet[nX]:_Prod:_CFOP:TEXT
	    _retorno:=analise_cf(_cfop)
		_cfop:=_retorno[1]
		_tesW:=_retorno[2]
        _Totaliz := Val(oDet[nX]:_Prod:_vProd:TEXT)
	    If Val(oDet[nX]:_Prod:_qTrib:TEXT) != 0
	       _Qtdxml:=Val(oDet[nX]:_Prod:_qTrib:TEXT)
	       _PunXml:=Round(Val(oDet[nX]:_Prod:_vProd:TEXT)/Val(oDet[nX]:_Prod:_qTrib:TEXT),6)
        Else
	       _Qtdxml:=Val(oDet[nX]:_Prod:_qCom:TEXT)
	       _PunXml:=Round(Val(oDet[nX]:_Prod:_vProd:TEXT)/Val(oDet[nX]:_Prod:_qCom:TEXT),6)
      	Endif
      	//
      	// FATOR DE CONVERSAO   
      	//
        if SB1->B1_CONV > 0
  		   if SB1->B1_TIPCONV = "M"
              _Qtdxml := ( _Qtdxml / SB1->B1_CONV )
  		      _PunXml := (_PunXml * SB1->B1_CONV)
  		   endif
  		   if SB1->B1_TIPCONV = "D"
              _Qtdxml := ( _Qtdxml * SB1->B1_CONV )
  		      _PunXml := (_PunXml / SB1->B1_CONV)
  		   endif
        endif
        /// FIM DO FATOR DE CONVERSAO
      	Do Case
	    	Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS00')<> 'U'")
		  		oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS00
	    	Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS10')<> 'U'")
    	    	oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS10
      		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS20')<> 'U'")
        		oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS20
      		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS30')<> 'U'")
	    		oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS30
     		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS40')<> 'U'")
     			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS40
       		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS51')<> 'U'")
     			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS51
      		Case &("Type('oDet[' + alltrim(str(nX,3)) + ']:_Imposto:_ICMS:_ICMS60')<> 'U'")
       			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS60
       		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS70')<> 'U'")
      			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS70
      		Case &("Type('oDet[' + alltrim(str(nX,3)) +']:_Imposto:_ICMS:_ICMS90')<> 'U'")
      			oICM:=oDet[nX]:_Imposto:_ICMS:_ICMS90
       	EndCase
       	oMed := IIf(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_Med')<>'U'"),oDet[nX]:_Prod:_Med,oMed)
		if !(ValType(oMed)=="O")
			oMed := IIf(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_rastro')<>'U'"),oDet[nX]:_Prod:_rastro,oMed)
		endif
  		oMed := IIf(&("ValType(oMed)=='O'"),{oMed},oMed)
//       	oMed1 :=IIF(Type("oDet[" + alltrim(str(nX,3)) +"]:_Prod:_Med[1]")=="U",nil,oDet[nX]:_Prod:_Med[1])
//       	oMed2 :=IIF(Type("oDet[" + alltrim(str(nX,3)) +"]:_Prod:_Med[2]")=="U",nil,oDet[nX]:_Prod:_Med[2])
//       	oMed3 :=IIF(Type("oDet[" + alltrim(str(nX,3)) +"]:_Prod:_Med[3]")=="U",nil,oDet[nX]:_Prod:_Med[3])
      	_pICM := 12
      	_vDesc:= 0
      	CST_Aux := "000"
       	If &("Type('oICM:_pICMS:TEXT')<> 'U'")
         	_pICM := Val(oICM:_pICMS:TEXT)
     	Endif
    	If &("Type('oDet[' + alltrim(str(nX,3)) + ']:_Prod:_vDesc')<> 'U'")
            _vDesc:=Val(oDet[nX]:_Prod:_vDesc:TEXT)
        Endif
     	If &("Type('oICM:_orig:TEXT')<> 'U'") .And. &("Type('oICM:_CST:TEXT')<> 'U'")
      		CST_Aux:=Alltrim(oICM:_orig:TEXT)+Alltrim(oICM:_CST:TEXT)
       	Endif
     	aadd(aLinha,{"D1_COD",SB1->B1_COD,Nil,Nil}) //Emerson Holanda -POSCAO 1
        aadd(aLinha,{"D1_QUANT",_Qtdxml,Nil,Nil}) // POSCAO 2
        if Val(oTotal:_ICMStot:_vIPI:TEXT)>0
           if Val(oTotal:_ICMStot:_vBC:TEXT) = Val(oTotal:_ICMStot:_vNF:TEXT)
              _tesW := "027"
           endif
        endif   
        aadd(aLinha,{"D1_TES",_tesW,Nil,Nil}) // POSCAO 3
		aadd(aLinha,{"D1_CF",_cfop,Nil,Nil}) // POSCAO 4
		aadd(aLinha,{"D1_VUNIT",_PunXml,Nil,Nil}) // POSCAO 5
      	aadd(aLinha,{"D1_TOTAL",_Totaliz,Nil,Nil}) // POSCAO 6
   		aadd(aLinha,{"D1_PICM",_pICM,Nil,Nil}) // POSCAO 7
        aadd(aLinha,{"D1_VALDESC",_vDesc,Nil,Nil})  // POSCAO 8
   		aadd(aLinha,{"D1_CLASFIS",CST_Aux,Nil,Nil})  // POSCAO 9

		//		If cTipo=='D' // Nota Fiscal de Devolucao
		//			aadd(aLinha,{"D1_NFORI",'',Nil,Nil})
		//			aadd(aLinha,{"D1_ITEMORI",'',Nil,Nil})
		//			aadd(aLinha,{"D1_SERIORI",'',Nil,Nil})
		//		Endif

       	if lMarcou
            aadd(aLinha,{"D1_PEDIDO",'',Nil,Nil}) // POSCAO 10
      	    aadd(aLinha,{"D1_ITEMPC",'',Nil,Nil}) // POSCAO 11
      	Endif
        if cLctLF="S"    			
      		aadd(aLinha,{"D1_VALICM",Val(oICM:_vICMS:TEXT),Nil,Nil}) 
      		aadd(aLinha,{"D1_BASEICM",Val(oICM:_vBC:TEXT),Nil,Nil}) 
  		endif
//************************** LEITURA AREA MED
//-<med>
//<nLote>71KG29ES</nLote>
//<qLote>12.000</qLote>
//<dFab>2016-07-29</dFab>
//<dVal>2016-08-26</dVal>
//<vPMC>567.00</vPMC>
//</med>
        If &("Type('oMed')<>'U'") 

           For kk:= 1 to len(oMed)
           
              	//
            	// FATOR DE CONVERSAO   
            	//
               if SB1->B1_CONV > 0
                 _FatorConv   := SB1->B1_CONV  
                 _TpFatorConv := SB1->B1_TIPCONV
               else
 		         _FatorConv := 1   
                 _TpFatorConv := ' '
               endif
               /// FIM DO FATOR DE CONVERSAO


               // CONVERSAO 
               if _FatorConv >1
                 if _TpFatorConv = "M"
                    aLinha[2,2]:= (Val(oMed[kk]:_qLote:TEXT) / _FatorConv) 
                 endif
  	             if _TpFatorConv = "D"
                    aLinha[2,2]:= (Val(oMed[kk]:_qLote:TEXT) * _FatorConv) 
                 endif
                 aLinha[6,2]:= (Val(oMed[kk]:_qLote:TEXT) * _PunXml)
               else  
                  aLinha[2,2]:= Val(oMed[kk]:_qLote:TEXT)
                  aLinha[6,2]:= (Val(oMed[kk]:_qLote:TEXT) * _PunXml)
               endif
               // FIM CONVERSAO 15/12/16
               if SB1->B1_RASTRO <>"N"
	               aadd(aLinha,{"D1_LOTECTL",oMed[kk]:_nLote:TEXT,Nil,Nil}) // POSICAO 12
    	           aadd(aLinha,{"D1_DTVALID",ctod(right(oMed[kk]:_dVal:TEXT,2)+"/"+subs(oMed[kk]:_dVal:TEXT,6,2)+"/"+left(oMed[kk]:_dVal:TEXT,4)),Nil,Nil})  // POSICAO 13
	               aadd(aLinha,{"D1_DFABRIC",ctod(right(oMed[kk]:_dFab:TEXT,2)+"/"+subs(oMed[kk]:_dFab:TEXT,6,2)+"/"+left(oMed[kk]:_dFab:TEXT,4)),Nil,Nil}) // POSICAO 14
               endif
               if len(oMed)>1
                  confe_ST()
                  aadd(aItens,aLinha)
                  if kk<=len(oMed)
                     aLinha:={}
                     aadd(aLinha,{"D1_COD",SB1->B1_COD,Nil,Nil}) // -POSCAO 1
                     if _FatorConv >1
                       if _TpFatorConv = "M"
                        aadd(aLinha,{"D1_QUANT",(Val(oMed[kk]:_qLote:TEXT) / _FatorConv),Nil,Nil}) // POSCAO 2
                       endif
  	                   if _TpFatorConv = "D"
                          aadd(aLinha,{"D1_QUANT",(Val(oMed[kk]:_qLote:TEXT) * _FatorConv),Nil,Nil}) // POSCAO 2
                       endif
                     else  
                       aadd(aLinha,{"D1_QUANT",Val(oMed[kk]:_qLote:TEXT),Nil,Nil}) // POSCAO 2
			         endif
			         aadd(aLinha,{"D1_TES",_TesW,Nil,Nil}) // POSCAO 3
				     aadd(aLinha,{"D1_CF",_cfop,Nil,Nil}) // POSCAO 4
				     aadd(aLinha,{"D1_VUNIT",_PunXml,Nil,Nil}) // POSCAO 5
			         aadd(aLinha,{"D1_TOTAL",(Val(oMed[kk]:_qLote:TEXT) * _PunXml),Nil,Nil}) // POSCAO 6
			   	     aadd(aLinha,{"D1_PICM",_pICM,Nil,Nil}) // POSCAO 7
			         aadd(aLinha,{"D1_VALDESC",_vDesc,Nil,Nil})  // POSCAO 8
			   	     aadd(aLinha,{"D1_CLASFIS",CST_Aux,Nil,Nil})  // POSCAO 9
			         if lMarcou
			            aadd(aLinha,{"D1_PEDIDO",'',Nil,Nil}) // POSCAO 10
			            aadd(aLinha,{"D1_ITEMPC",'',Nil,Nil}) // POSCAO 11
			         Endif
			         if cLctLF="S"    			
			          	aadd(aLinha,{"D1_VALICM",Val(oICM:_vICMS:TEXT),Nil,Nil}) 
			       	  	aadd(aLinha,{"D1_BASEICM",Val(oICM:_vBC:TEXT),Nil,Nil}) 
			  	     endif
//                     aadd(aLinha,{"D1_LOTECTL",oMed[kk]:_nLote:TEXT,Nil,Nil})
//                     aadd(aLinha,{"D1_DTVALID",ctod(right(oMed[kk]:_dVal:TEXT,2)+"/"+subs(oMed[kk]:_dVal:TEXT,6,2)+"/"+left(oMed[kk]:_dVal:TEXT,4)),Nil,Nil})
//                     aadd(aLinha,{"D1_DFABRIC",ctod(right(oMed[kk]:_dFab:TEXT,2)+"/"+subs(oMed[kk]:_dFab:TEXT,6,2)+"/"+left(oMed[kk]:_dFab:TEXT,4)),Nil,Nil})
		  	      endif
			   else
                  confe_ST()
                  aadd(aItens,aLinha)
               endif
           next kk 
        else
         confe_ST()
         aadd(aItens,aLinha)
        Endif
	Next nX
	
	If lMarcou
		
		dbSelectArea("TC9")
		dbGoTop()
		ProcRegua(Reccount())
		
		While !Eof() .And. lOk
			IncProc()
			If TC9->T9_OK  <> _cMarca
				dbSelectArea("TC9")
				TC9->(dbSkip(1));Loop
			Endif
			
			For nItem := 1 To Len(aItens)
				If AllTrim(aItens[nItem,1,2]) == AllTrim(TC9->T9_PRODUTO) .And. Empty(aItens[nItem,10,2])
					If !Empty(TC9->T9_QTDE)
						aItens[nItem,10,2] := TC9->T9_PEDIDO
						aItens[nItem,11,2] := TC9->T9_ITEM
						If RecLock('TC9',.f.)
							If (TC9->T9_QTDE-aItens[nItem,2,2]) < 0
								TC9->T9_QTDE := 0
							Else
								TC9->T9_QTDE := (TC9->T9_QTDE - aItens[nItem,2,2])
							Endif
							TC9->(MsUnlock())
						Endif
					Endif
				Endif
			Next
			TC9->(dbSkip(1))
		Enddo
		
		
		TC8->(dbCloseArea())
		TC9->(dbCloseArea())
	Endif
//    u_zArrToTxt(aItens, .T., "G:\XML_TESTE_aitens.txt")


	// TESTA SE TEM PEDIDO 
	_lFaltaPedido := .F.
	if lMarcou
		If Len(aItens) > 0 
			For nItem := 1 To Len(aItens)
				if len(aItens[nItem])>9
					If Empty(aItens[nItem,10,2])
						_lFaltaPedido := .T.
						MSGALERT("Falta Numero do Pedido no Item " + str(nItem,3) + " Cod.Prod: " + AllTrim(aItens[nItem,1,2]) + CRLF + ;
								 " XML/Nota não será importado " )
					Endif
				else
						MSGALERT("SEM PEDIDO -  no Item " + str(nItem,3) + " Cod.Prod: " + AllTrim(aItens[nItem,1,2]) + CRLF + ;
								 " XML/Nota não será importado " )
					_lFaltaPedido := .T.
				endif
			Next
		endif
	else	
		_lFaltaPedido := .T.
	endif

	//////////////////////////////////////
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Teste de Inclusao                                            |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cx=1
	If Len(aItens) > 0 
	    //   .and.  (!_lFaltaPedido)
		Private lMsErroAuto := .f.
		Private lMsHelpAuto := .T.
		
		SB1->( dbSetOrder(1) )
		SA2->( dbSetOrder(1) )
		////
//		u_zArrToTxt(aItens, .T., "E:\aItens_impxml.txt")
		/////
		nModulo := 4  //ESTOQUE
        MSExecAuto({|x,y,z|Mata140(x,y,z)},aCabec,aItens,3)
		IF lMsErroAuto
			
			xFile := STRTRAN(Upper(cFile),"XML\", "XML\ERRO\")
			
			COPY FILE &cFile TO &xFile
			
//			FErase(cFile)
			
			MSGALERT("ERRO NO PROCESSO")
			MostraErro()
		Else
			If SF1->F1_DOC == Right("000000000"+Alltrim(OIdent:_nNF:TEXT),9)
				ConfirmSX8()
				xFile := STRTRAN(Upper(cFile),"XML\", "XML\PROCESSADOS\")
				
				COPY FILE &cFile TO &xFile
				
//				FErase(cFile)
				
				// Grava Chave da Nota Fiscal Eletronica
				
				If RecLock("SF1",.f.)
					SF1->F1_CHVNFE := cChvNfe
					MsUnlock()
				Endif
			
				MSGALERT(Alltrim(aCabec[3,2])+' / '+Alltrim(aCabec[4,2])+" - Pré Nota Gerada Com Sucesso!")
//                u_zArrToTxt(aItens, .T., "G:\teste_aux.txt")
                
                if cLctLF="S"    			
                  aAreasd1 := Getarea() // Armazena o ambiente do arquivo SD1
                  Dbselectarea("SD1") 
                  SD1->(dbsetorder(1)) 
                  SD1->(dbseek(xfilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE, .T.))
                  Do While ! Eof() .And. D1_FILIAL == xfilial("SD1") .And. D1_DOC=SF1->F1_DOC .and. D1_SERIE=SF1->F1_SERIE .and. D1_FORNECE=SF1->F1_FORNECE .and. D1_LOJA=SF1->F1_LOJA
	  			    If RecLock("SD1",.f.)
	   				   SD1->D1_TES := "026"
	   				   SD1->D1_ORIGLAN := "LF"
			    	   MsUnlock()
              		Endif
                    Dbskip() 
                  Enddo 
                  Restarea(aAreasd1) // Restaura o ambiente do arquivo SD1 
			      Dbselectarea("SF1") 
			    else
			    
                  aAreasd1 := Getarea() // Armazena o ambiente do arquivo SD1
                  Dbselectarea("SD1") 
                  SD1->(dbsetorder(1)) 
                  SD1->(dbseek(xfilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE, .T.))
                  Do While ! Eof() .And. D1_FILIAL == xfilial("SD1") .And. D1_DOC=SF1->F1_DOC .and. D1_SERIE=SF1->F1_SERIE .and. D1_FORNECE=SF1->F1_FORNECE .and. D1_LOJA=SF1->F1_LOJA
                    SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+SD1->D1_COD))
                    For nItem := 1 To Len(aItens)
	    			  If AllTrim(aItens[nItem,1,2]) == AllTrim(SD1->D1_COD) 
	    			   If RecLock("SD1",.f.)
	    			   // ASSIS em 05/07/17  - Procura pelo Nome do Campo 
	   				     for nPos:= 1 to len(aItens[nItem])
	   				         if aItens[nItem,nPos,1]="D1_DFABRIC"
	          	   	    	     SD1->D1_DFABRIC := aItens[nItem,nPos,2]
	                         endif  
	                         if aItens[nItem,nPos,1]="D1_PICM"
			   				     SD1->D1_PICM := aItens[nItem,nPos,2]
			   				 endif    
                         next nPos
	    			   // ASSIS em 05/07/17  - Procura pelo Nome do Campo - Fim 
			    	     MsUnlock()
					   Endif
       				  Endif
                    Next nItem
                    Dbskip() 
                  Enddo 
                  Restarea(aAreasd1) // Restaura o ambiente do arquivo SD1 
			      Dbselectarea("SF1") 
				endif
				
				//				If SF1->F1_PLUSER <> __cUserId
				//					If Reclock("SF1",.F.)
				//						SF1->F1_PLUSER := __cUserId
				//					EndIf
				//				EndIf
				//				Desabilitado pois a Solange e Luciene serão as unicas que poderão classificar notas
			    /*	IF Msgyesno("Deseja Efetuar a Classificação da Nota " + Alltrim(aCabec[3,2])+' / '+Alltrim(aCabec[4,2]) + " Agora ?")
				 _aArea := GetArea()
				 A103NFiscal("SF1",SF1->(Recno()),4,.f.,.f.)
 				dbSelectArea("SF1")
				SET FILTER TO AllTrim(F1_DOC) = Alltrim(aCabec[3,2]) .AND. AllTrim(F1_SERIE) == aCabec[4,2]
				MATA103()
				dbSelectArea("SF1")
				SET FILTER TO
				RetArea(_aArea)
				Endif
				*/
				PswOrder(1)
				PswSeek(__cUserId,.T.)
				aInfo := PswRet(1)
				cAssunto := 'Geração da pre nota '+Alltrim(aCabec[3,2])+' Serie '+Alltrim(aCabec[4,2])
				cTexto   := 'A pre nota '+Alltrim(aCabec[3,2])+' Serie: '+Alltrim(aCabec[4,2]) +' do tipo '+Alltrim(aCabec[1,2]) + ' do fornecedor '+ Alltrim(aCabec[6,2])+' loja ' + Alltrim(aCabec[7,2]) + ' foi gerada com sucesso. Por gentileza Classifique a Pré-Nota na rotina DOC.ENTRADA.'
				if alltrim(GetEnvServer()) == 'TESTE'
					cPara    := 'assis@sullab.com.br'    
				else
					cPara    := 'roger@sullab.com.br'    
				endif
				cCC      := ''
				cArquivo := ''
                U_EnvMail(cAssunto,cTexto,cPara,cCC,cArquivo) //para que seja enviado um arquivo em anexo o arquivo deve estar dentro da pasta protheus_data
			Else
				MSGALERT(Alltrim(aCabec[3,2])+' / '+Alltrim(aCabec[4,2])+" - Pré Nota Não Gerada - Tente Novamente !")
			EndIf
		EndIf
		if _aDD_Peso
        	// 03/04/17 - VERIFICAR ONDE COLOCAR ESTE CODIGO, COORDENADOR QUER QUE SOBREPONHA E NO FINAL ABRA 
	    	// "C:\TEMP\B1_SEM_PESO.TXT"
            shellExecute( "Open", "C:\Windows\System32\notepad.exe", "B1_SEM_PESO.TXT", "C:\TEMP\", 1 )
            ////  
        endif
        if _abretxt
            shellExecute( "Open", "C:\Windows\System32\notepad.exe", "xmlNCM.TXT", "C:\TEMP\", 1 )
        endif
	Endif
Enddo
PutMV("MV_PCNFE",lPcNfe)
Return




Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTam *= 0.8
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
	nTam *= 1
Else	// Resolucao 1024x768 e acima
	nTam *= 1.28
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "MP8" $ oApp:cVersion
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
		nTam *= 0.90
	EndIf
EndIf
Return Int(nTam)

Static Function ValProd()
_DESCdigit=Alltrim(GetAdvFVal("SB1","B1_DESC",XFilial("SB1")+cEdit1,1,""))
_NCMdigit=GetAdvFVal("SB1","B1_POSIPI",XFilial("SB1")+cEdit1,1,"")
Return 	ExistCpo("SB1")

Static Function Troca()
Chkproc=.T.
cProduto=cEdit1
//If SB1->B1_POSIPI<>cNCM 
//	RecLock("SB1",.F.)
//	Replace B1_POSIPI with cNCM
//	MSUnLock()
//Endif
_oDlg:End()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Chk_File  ºAutor  ³                    º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamado pelo grupo de perguntas EESTR1			          º±±
±±º          ³Verifica se o arquivo em &cVar_MV (MV_PAR06..NN) existe.    º±±
±±º          ³Se não existir abre janela de busca e atribui valor a       º±±
±±º          ³variavel Retorna .T.										  º±±
±±º          ³Se usuário cancelar retorna .F.							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Texto da Janela		                                      º±±
±±º          ³Variavel entre aspas.                                       º±±
±±º          ³Ex.: Chk_File("Arquivo Destino","mv_par06")                 º±±
±±º          ³VerificaSeExiste? Logico - Verifica se arquivo existe ou    º±±
±±º          ³nao - Indicado para utilizar quando o arquivo eh novo.      º±±
±±º          ³Ex. Arqs. Saida.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Chk_F(cTxt, cVar_MV, lChkExiste)
Local lExiste := File(&cVar_MV)
Local cTipo := "Arquivos XML   (*.XML)  | *.XML | Todos os Arquivos (*.*)    | *.* "
Local cArquivo := ""

//Verifica se arquivo não existe
If lExiste == .F. .or. !lChkExiste
	cArquivo := cGetFile( cTipo,OemToAnsi(cTxt))
	If !Empty(cArquivo)
		lExiste := .T.
		&cVar_Mv := cArquivo
	Endif
Endif
Return (lExiste .or. !lChkExiste)

******************************************
Static Function MarcarTudo()
DbSelectArea('TC9')
dbGoTop()
While !Eof()
	MsProcTxt('Aguarde...')
	RecLock('TC9',.F.)
	TC9->T9_OK := _cMarca
	MsUnlock()
	DbSkip()
EndDo
DbGoTop()
DlgRefresh(oDlgPedidos)
SysRefresh()
Return(.T.)

******************************************
Static Function DesmarcaTudo()
DbSelectArea('TC9')
dbGoTop()
While !Eof()
	MsProcTxt('Aguarde...')
	RecLock('TC9',.F.)
	TC9->T9_OK := ThisMark()
	MsUnlock()
	DbSkip()
EndDo
DbGoTop()
DlgRefresh(oDlgPedidos)
SysRefresh()
Return(.T.)


******************************************
Static Function Marcar()
DbSelectArea('TC9')
RecLock('TC9',.F.)
If Empty(TC9->T9_OK)
	TC9->T9_OK := _cMarca
Endif
MsUnlock()
SysRefresh()
Return(.T.)

******************************************************
Static FUNCTION Cria_TC9()

If Select("TC9") <> 0
	TC9->(dbCloseArea())
Endif
If Select("TC8") <> 0
	TC8->(dbCloseArea())
Endif


aFields   := {}
AADD(aFields,{"T9_OK"     ,"C",02,0})
AADD(aFields,{"T9_PEDIDO" ,"C",06,0})
AADD(aFields,{"T9_ITEM"   ,"C",04,0})
AADD(aFields,{"T9_PRODUTO","C",15,0})
AADD(aFields,{"T9_DESC"   ,"C",40,0})
AADD(aFields,{"T9_UM"     ,"C",02,0})
AADD(aFields,{"T9_QTDE"   ,"N",6,0})
AADD(aFields,{"T9_UNIT"   ,"N",12,2})
AADD(aFields,{"T9_TOTAL"  ,"N",14,2})
AADD(aFields,{"T9_DTPRV"  ,"D",08,0})
AADD(aFields,{"T9_ALMOX"  ,"C",02,0})
AADD(aFields,{"T9_OBSERV" ,"C",30,0})
AADD(aFields,{"T9_CCUSTO" ,"C",06,0})
AADD(aFields,{"T9_REG" ,"N",10,0})

//cArq:=Criatrab(aFields,.T.)
//DBUSEAREA(.t.,,cArq,"TC9")

//-------------------
//Criação do objeto
//-------------------
If (Select(TC9) > 0)
    oTC9:Delete()
EndIf
oTC9 := FWTemporaryTable():New( TC9, aFields )
oTC9:AddIndex("01", { "T9_PEDIDO" } )	
oTC9:Create()	



aFields2   := {}
AADD(aFields2,{"T8_NOTA" ,"C",09,0})
AADD(aFields2,{"T8_SERIE"   ,"C",03,0})
AADD(aFields2,{"T8_PRODUTO","C",15,0})
AADD(aFields2,{"T8_DESC"   ,"C",40,0})
AADD(aFields2,{"T8_UM"     ,"C",02,0})
AADD(aFields2,{"T8_QTDE"   ,"N",6,0})
AADD(aFields2,{"T8_UNIT"   ,"N",12,2})
AADD(aFields2,{"T8_TOTAL"  ,"N",14,2})

//cArq2:=Criatrab(aFields2,.T.)
//DBUSEAREA(.t.,,cArq2,"TC8")

//-------------------
//Criação do objeto
//-------------------
If (Select(TC8) > 0)
    oTC8:Delete()
EndIf
oTC8 := FWTemporaryTable():New( TC8, aFields2 )
oTC8:AddIndex("01", { "T8_NOTA" } )	
oTC8:Create()	


Return


********************************************
Static Function Monta_TC9()
Local _nX := 1
// Irá efetuar a checagem de pedidos de compras
// em aberto para este fornecedor e os itens desta nota fiscal a ser importa
// será demonstrado ao usuário se o pedido de compra deverá ser associado
// a entrada desta nota fiscal

cQuery := ""
cQuery += " SELECT  C7_NUM T9_PEDIDO,     "
cQuery += " 		C7_ITEM T9_ITEM,    "
cQuery += " 	    C7_PRODUTO T9_PRODUTO, "
cQuery += " 		B1_DESC T9_DESC,    "
cQuery += " 		B1_UM T9_UM,		"
cQuery += " 		C7_QUANT T9_QTDE,   "
cQuery += " 		C7_PRECO T9_UNIT,   "
cQuery += " 		C7_TOTAL T9_TOTAL,   "
cQuery += " 		C7_DATPRF T9_DTPRV,  "
cQuery += " 		C7_LOCAL T9_ALMOX, "
cQuery += " 		C7_OBS T9_OBSERV, "
cQuery += " 		C7_CC T9_CCUSTO, "
cQuery += " 		SC7.R_E_C_N_O_ T9_REG "
cQuery += " FROM " + RetSqlName("SC7") + " SC7, " + RetSqlName("SB1") + " SB1 "
cQuery += " WHERE C7_FILIAL = '" + xFilial("SC7") + "' "
cQuery += " AND B1_FILIAL = '" + xFilial("SB1") + "' "
cQuery += " AND SC7.D_E_L_E_T_ = ' ' "
cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
cQuery += " AND C7_QUANT > C7_QUJE  "
cQuery += " AND C7_RESIDUO = ''  "
//	cQuery += " AND C7_TPOP <> 'P'  "
cQuery += " AND C7_CONAPRO <> 'B'  "
cQuery += " AND C7_ENCER = '' "
//	cQuery += " AND C7_CONTRA = '' "
//	cQuery += " AND C7_MEDICAO = '' "
cQuery += " AND C7_PRODUTO = B1_COD "
cQuery += " AND C7_FORNECE = '" + SA2->A2_COD + "' "
cQuery += " AND C7_LOJA = '" + SA2->A2_LOJA + "' "
cQuery += " AND C7_PRODUTO IN" + FormatIn( cProds, "/")
If MV_PAR01 <> 1
	cQuery += " AND 1 > 1 "
Endif
cQuery += " ORDER BY C7_NUM, C7_ITEM, C7_PRODUTO "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CAD",.T.,.T.)
TcSetField("CAD","T9_DTPRV","D",8,0)

Dbselectarea("CAD")

While CAD->(!EOF())
	
	(TC9)->(DBAppend()) //RecLock("TC9",.T.)
	For _nX := 1 To Len(aFields)
		If !(aFields[_nX,1] $ 'T9_OK')
			If aFields[_nX,2] = 'C'
				_cX := '(TC9)->'+aFields[_nX,1]+' := Alltrim(CAD->'+aFields[_nX,1]+')'
			Else
				_cX := '(TC9)->'+aFields[_nX,1]+' := CAD->'+aFields[_nX,1]
			Endif
			_cX := &_cX
		Endif
	Next
  	(TC9)->T9_OK := _cMarca //ThisMark()
	(TC9)->(DBCommit()) //MsUnLock()
	
	DbSelectArea('CAD')
	CAD->(dBSkip())
EndDo

Dbselectarea("CAD")
DbCloseArea()
Dbselectarea(TC9)
(TC9)->(DbGoTop())
//_cIndex:=Criatrab(Nil,.F.)
//_cChave:="T9_PEDIDO"
//Indregua("TC9",_cIndex,_cChave,,,"Ordenando registros selecionados...")
//DbSetIndex(_cIndex+ordbagext())
dbSetOrder(1)
SysRefresh()
Return


Static Function GetArq(cFile)
cFile:= cGetFile( "Arquivo NFe (*.xml) | *.xml", "Selecione o Arquivo de Nota Fiscal XML",,'C:\Protheus10\Protheus_Data\system\XmlNfe',.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),, ) //Exerga Unidade Mapeadas - Poliester
Return cFile

Static Function analise_cf(_cfop)
		If Left(Alltrim(_cfop),1)="5"
			_cfop:=Stuff(_cfop,1,1,"1")
		Else
			_cfop:=Stuff(_cfop,1,1,"2")
		Endif
		_Tes := "026"
		if _cfop = "2101"
		   _cfop := "2102"
		   _Tes :="026"
		Endif   
		if _cfop = "2105" .or. _cfop = "1405"
		   _cfop := "2102"
		   _Tes :="026"
		Endif   
		if _cfop = "2108"
		   _cfop := "2102"
		   _Tes :="026"
		Endif   
		if _cfop = "1102"
		   _cfop := "2102"
		   _Tes :="026"
		Endif   
		if _cfop = "2403"
		   _Tes  := "030"
		Endif
		a_retorno := {_cfop,_Tes}   

Return a_retorno


StatiC Function Fecha()
Close(_oPT00005)
Return



Static Function AchaFile(cCodBar)
Local aCompl := {}
Local cCaminho := Caminho
Local lOk := .f.
Local oNf
Local oNfe
Local nArq := 1

If Empty(cCodBar)
	Return .t.
Endif

/*AAdd(aCompl,'_v1.10-procNFe.xml')
AAdd(aCompl,'-nfe.xml')
AAdd(aCompl,'.xml')
AAdd(aCompl,'-procnfe.xml')

For nC := 1 To Len(aCompl)
If File(cCaminho+AllTrim(cCodBar)+aCompl[nC])
cCodBar := AllTrim(cCaminho+AllTrim(cCodBar)+aCompl[nC])
lOk := .t.
Exit
Endif
Next

*/

aFiles := Directory(cCaminho+"\*.XML", "D")

For nArq := 1 To Len(aFiles)
	cFile := AllTrim(cCaminho+aFiles[nArq,1])
	
	nHdl    := fOpen(cFile,0)
	nTamFile := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	fClose(nHdl)
	If AT(AllTrim(cCodBar),AllTrim(cBuffer)) > 0
		cCodBar := cFile
		lOk := .t.
		Exit
	Endif
Next
If !lOk
	Alert("Nenhum Arquivo Encontrado, Por Favor Selecione a Opção Arquivo e Faça a Busca na Arvore de Diretórios!")
Endif


Return lOk

// Funcao de ENvio de Email de Aviso de PRe Nota

User Function EnvMail(_cSubject, _cBody, _cMailTo, _cCC, _cAnexo, _cConta, _cSenha)
Local _cMailS		:= GetMv("MV_RELSERV")
Local _cAccount		:= GetMV("MV_RELACNT")
Local _cPass		:= GetMV("MV_RELFROM")
Local _cSenha2		:= GetMV("MV_RELPSW")
Local _cUsuario2	:= GetMV("MV_RELACNT")
Local lAuth			:= GetMv("MV_RELAUTH",,.F.)

Connect Smtp Server _cMailS Account _cAccount Password _cPass RESULT lResult

If lAuth		// Autenticacao da conta de e-mail
	lResult := MailAuth(_cUsuario2, _cSenha2)
	If !lResult
		Alert("Não foi possivel autenticar a conta - " + _cUsuario2)	//É melhor a mensagem aparecer para o usuário do que no console ou no log.txt - Poliester
//		ConOut("Nao foi possivel autenticar a conta - " + _cUsuario2)
		Return()
	EndIf
EndIf

_xx := 0

lResult := .F.

do while !lResult
	
	If !Empty(_cAnexo)
		Send Mail From _cAccount To _cMailTo CC _cCC Subject _cSubject Body _cBody ATTACHMENT _cAnexo RESULT lResult
	Else
		Send Mail From _cAccount To _cMailTo CC _cCC Subject _cSubject Body _cBody RESULT lResult
	Endif
	
	_xx++
	if _xx > 2
		Exit
	Else
		Get Mail Error cErrorMsg
		ConOut(cErrorMsg)
	EndIf
EndDo
Return                                    


static function confe_ST()
/******************************antes de gravar a linha dos itens ************************************************/
  		If Type("oICM:_vICMSST:TEXT")<> "U"
  		   if Val(oICM:_vICMSST:TEXT) >0
  		      if alltrim(SB1->B1_GRTRIB) <> "003"
  		         _TexMsg := "Cd.Prod: " + cProduto + " esta recebendo NF-e que esta com Subst.Trib. e não esta no Grupo Trib:003 , Verifique cadastro."
                 If Type("oICM:_pMVAST:TEXT")<> "U"
                    _TexMsg += " O MVA que está no XML é : " + oICM:_pMVAST:TEXT
                 endif
                 MSGALERT( _TexMsg )
                 MsgAlert("Acerte e tente novamente. A Importacao sera interrompida")
				 PutMV("MV_PCNFE",lPcNfe)
				 Return Nil
  		      endif
              aadd(aLinha,{"D1_VALANTI",Val(oICM:_vICMSST:TEXT),Nil,Nil})  // 13
      	      If Type("oICM:_pICMSST:TEXT")<> "U"
                 aadd(aLinha,{"D1_ALIQSOL",Val(oICM:_pICMSST:TEXT),Nil,Nil})    // 14
  	          endif
  		      If Type("oICM:_vBCST:TEXT")<> "U"
                 aadd(aLinha,{"D1_BRICMS",Val(oICM:_vBCST:TEXT),Nil,Nil})  //15
  		      endif
                 // <pMVAST>51.1900</pMVAST>
  		   endif
  		endif

/******************************************************************************/               
Return

static Function _geralog(_C_tipo,_Cconteudo,_lvarret)
Local _Dec_Grv 	:= Upper(alltrim(IIf(ValType(_C_tipo)=="U","Ixml_G",_C_tipo)) + ".TXT")
Local _Dir_Grv  := "C:\TEMP"
Local _Arq_Grv  := _Dir_Grv + "\" + _Dec_Grv
if valtype(_Cconteudo) == "U"
   MsgInfo( "Falta parametro com conteudo para Gravar no log" )
   Return
elseif len(alltrim(_Cconteudo))<=0
   MsgInfo( "Falta Dados no conteudo para Gravar no log" )
   Return
endif
If File(_Arq_Grv)
   hdl := FOpen(_Arq_Grv, 1)
   FSeek(hdl,0,2)
Else
	if ! ExistDir(_Dir_Grv)  
       nRet := MakeDir( _Dir_Grv)
       if nRet != 0
          MsgInfo( "Não foi possível criar o diretório "+_Dir_Grv+" . Erro: " + cValToChar( FError() ) )
          Return
       endif
   	endif     
    hdl := FCreate(_Arq_Grv, 0)
Endif
FWrite(hdl,_Cconteudo+CRLF)
FClose(hdl)
if valtype(_lvarret) <> "U"
	&_lvarret := .T.
endif	
// _abretxt := .t.
Return
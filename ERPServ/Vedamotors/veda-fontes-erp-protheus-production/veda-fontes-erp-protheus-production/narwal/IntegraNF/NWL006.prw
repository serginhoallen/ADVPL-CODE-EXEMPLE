#include 'totvs.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APWEBSRV.CH'
#INCLUDE "RWMAKE.CH"

WsSERVICE NWL_NFINTEGRA Description "Serviço para integração de Nota Fiscal (Nacionalização)"  NAMESPACE "http://integracao.totvs.com.br/NWL_NFINTEGRA"

	WsDATA DADOSNF		as CabecNF
	WsDATA RETORNO 		as RetWSNF
	WsDATA CHAVENF		as String

	WsMETHOD PUT_NF Description "Gera Nota Fiscal Nacionalização"
	WsMETHOD DEL_NF Description "Exclui Nota Fiscal Nacionalização"

ENDWsSERVICE

WsMETHOD PUT_NF WsRECEIVE DADOSNF WsSEND RETORNO WsSERVICE NWL_NFINTEGRA
	*************************************************************************
	Local cFornecedor  := Padr(SubStr(::DADOSNF:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
	Local cFornTrans   := Padr(SubStr(::DADOSNF:TRANSPORTADORA,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:TRANSPORTADORA)),TamSx3("A4_COD")[1])
	Local cFornExt     := ""
	Loca  cLojExt	   := ""
	Local cFornDesp	   := ""
	Local cCourier	   := ::DADOSNF:COURIER
	Local cForDesp	   := ""	
	Local cExportador  := ""
	Local cFabricante  := ""
	Local cEmp		   := Substr(::DADOSNF:PROCESSO,1,2)
	Local cFil		   := Substr(::DADOSNF:PROCESSO,3,2)
	Local cGuid		   := Alltrim(::DADOSNF:Guid)
	Local lReturn      := .T.
	Local i            := 0
	Local nI           := 0
	Local aErroLog 	   := {}
	Local cErroLog     := ""
	Local cMSG         := ""
	Local cFormulario  := ::DADOSNF:Formulario
	Local cNumero      := ""
	Local cTipoNF      := ""
	Local cTipo        := ""
	Local cNovonum

	Local cSerie       := Padr(SuperGetMv("NWL_SERNFI",,"1  "),3)
	Local cEspec       := SuperGetMv("NWL_ESPNFI",,"")
	Local cCondPg      := SuperGetMv("NWL_CPTNFI",,"001",)
	Local cNWLTES      := SuperGetMv("NWL_TESNFI",,"001",)
	Local cTESCompl    := SuperGetMv("NWL_TESNFC",,"243",)
	Local cNatFch	   := Padr(SuperGetMv("NWL_NATFCI",,"1102075",),TamSx3("E2_NATUREZ")[1])
	Local cHistInv	   := SuperGetMv("NWL_HSTINV",,"TITULO INVOICE  - ")
	Local cHistImp	   := SuperGetMv("NWL_HSTIMP",,"TITULO FCH IMPOSTOS - ")
	Local cPrfFch	   := Padr(SuperGetMv("NWL_PRFFCI",,"IMP",),TamSx3("E2_PREFIXO")[1])   
	Local cTpTitFch    := Padr("FCH",TamSx3("E2_TIPO")[1])
	Local lGeralog	   := SuperGetMv("NWL_GERLOG",,.F.)
	Local lGerImp	   := SuperGetMv("NWL_GERIMP",.F.,.T.)
	Local lGerinv	   := SuperGetMv("NWL_GERINV",.F.,.T.)
	Local nDigitos	   := SuperGetMv("NWL_NDIGNF",.F.,9)
	Local cChaveNfe	   := IIf(::DADOSNF:Chave == nil, "",Alltrim(::DADOSNF:Chave))

	Local cForImp		:= Padr(SuperGetMv("NWL_FORIMP",,"000002     0001"),TamSx3("A2_COD")[1] +  TamSx3("A2_LOJA")[1])     

	Local dEmissao     := SToD("")
	Local dEmissaoNf 	:= DATE()
	Local cNumPO       := ""
	Local dVencB       := SToD("")
	Local cProduto     := ""
	Local cNrDI        := ""
	Local dDataVencimento := ""

	Local cPedido      := ""
	Local cItemPC      := ""
	Local cItemNF      := ""

	Local cFilSx5      := xFilial("SX5")
	Local cTab	       := "01"

	Local nF1PesoLiq   := 0
	Local nF1VlrDesp   := 0
	Local nF1PesoBrut  := 0
	Local nF1BCIpi     := 0
	Local nF1VlrIPI    := 0
	Local nF1IPICo     := 0
	Local nF1VlrII     := 0
	Local nF1VlrFOBR   := 0
	Local nF1VlrCIF    := 0
	Local nF1VlrFrete  := 0
	Local nF1VlrSeguro := 0
	Local nF1VlrACR	   := 0
	Local nF1VlrT	   := 0

	Local nQuant       := 0
	Local nPesoliq     := 0
	Local nPesoBruto   := 0
	Local nVlrUnit     := 0
	Local nVlrTotal    := 0
	Local nVlrDesconto := 0
	Local nVlrDespesa  := 0
	Local nVlrII       := 0

	Local nBaseICMS    := 0 
	Local nPercICMS    := 0
	Local nVlrICMS     := 0

	Local nBasePis     := 0
	Local nPercPIS     := 0
	Local nVlrPIS      := 0
	Local nBaseCof     := 0
	Local nPercCof     := 0
	Local nVlrCof      := 0
	Local nVlrAntiDump := 0
	Local nVlrSisComex := 0    
	Local nVlrThc      := 0
	Local nVlrAcres    := 0
	Local nVlrFrete    := 0
	Local nVlrSeguro   := 0 
	Local nVlrCifI	   := 0

	Local nTotPis 	   := 0
	Local nTotCof 	   := 0
	Local nTotSis 	   := 0
	Local nVlrAffrmm   := 0
	Local nTotIPI	   := 0
	Local nTotArf	   := 0
	Local nTotIcm	   := 0
	Local nTotBIcm	   := 0
	Local nTotImp	   := 0
	Local nTotVlI	   := 0
	Local nTotAnt	   := 0

	Local nBaseIcm	   := 0
	Local nPercIcm	   := 0
	Local nValIcm	   := 0

	Local aItensWS     := {}
	Local aIteMata103  := {}
	Local aCabMata103  := {}
	Local aItem        := {}
	Local aNota        := {}

	Local cInvoice     := ""
	Local cParcela     := ""
	Local cFornInvoice := ""
	Local cBanco       := ""
	Local cAgencia     := ""
	Local cConta       := ""
	Local cMoeda       := ""
	Local nVlrInvoice  := 0
	Local cTipoE2      := "INV"
	Local cPrefixo     := "INV"
	Local cNatureza    := Padr(SuperGetMv("NWL_NATINV",,"1102059",),TamSx3("E2_NATUREZ")[1])
	Local cProcesso    := ""
	Local cOP          := ""
	Local nTaxaDI	   := If(::DADOSNF:TaxaDI == Nil, 0, ::DADOSNF:TaxaDI)
	Local cTpFrete	   := If(::DADOSNF:TipoFrete == Nil, '', ::DADOSNF:TipoFrete)
	Local cTpSeguro	   := If(::DADOSNF:TipoSeguro == Nil, '', ::DADOSNF:TipoSeguro)
	Local cRefDesp	   := Alltrim(::DADOSNF:REFERENCIADESPACHANTE)
	Local aDadosTit    := {}
	Local aTitulos     := {}
	Local cDtEmissao

	Local cDespCodF
	Local cDespCodJ
	Local cNmforDesp


	Local cExpCod		:= ""
	Local cExpLoj		:= ""

	Local cFabCod		:= ""
	Local cFabLoj		:= ""

	Local aTitImpM 	   := {}
	Local aTitImp  	   := {}

	Local aCD5Item     := {}
	Local aCD5         := {}

	Local cCTDITEM     := ''
	Local aDadosCTD    := {}
	Local aArea		   := GetArea() 
	Local nParcela	   := 0
	Local cDtDi
	Local cDtDesem	   := ""
	Local nVlrThc	   := 0
	Local cTesEnt	   := ""
	Local cCC		   := ""
	Local aRet		   := {}
	Local cPlaca1	:= ""
	Local cPlaca2	:= ""
	Local cPlaca3	:= ""
	Local cEmb1 	:= ""
	Local cEmb2 	:= ""
	Local cEmb3 	:= ""
	Local cEmb4 	:= ""
	Local nVol1	:= 0
	Local nVol2	:= 0
	Local nVol3	:= 0
	Local nVol4	:= 0
	Local cMsgNota	:= ""
	Local cModFrete := ""
	lGetWhen:= .F.

	ConOut("** INICIANDO INTEGRACAO NF METHOD: PUT_NF **")
	
	If SF1->(FieldPos("F1_ZGUID")) > 0
		aRet := U_fBscSF1(cGuid)
	EndIf
	
	If len(aRet) > 0 //tratamento para evitar duplicidade de notas
		
		::RETORNO:Codigo   := '4' 
		::RETORNO:Mensagem := 'OK'
		::RETORNO:Sucesso  := .T.
		::RETORNO:Retorno  := SM0->M0_CODIGO + FWCodFil()  + Padr(aRet[1][1],TamSx3("F1_DOC")[1]) + Padr(aRet[1][2],TamSx3("F1_SERIE")[1]) + Padr(aRet[1][3],TamSx3("A2_COD")[1]) + Padr(aRet[1][4],TamSx3("A2_LOJA")[1]) + aRet[1][5]
		::RETORNO:NumNF    := Padr(aRet[1][1],TamSx3("F1_DOC")[1])
		::RETORNO:SerNF    := Padr(aRet[1][2],TamSx3("F1_SERIE")[1])

		SD1->(DbGotoP())
		SD1->(dbSetOrder(1))
		SD1->(DbSeek(xFilial("SD1") + Padr(aRet[1][1],TamSx3("F1_DOC")[1]) + Padr(aRet[1][2],TamSx3("F1_SERIE")[1]) + Padr(aRet[1][3],TamSx3("A2_COD")[1]) + Padr(aRet[1][4],TamSx3("A2_LOJA")[1])))
		While SD1->(!Eof()) .And. xFilial("SD1")+Padr(aRet[1][1],TamSx3("F1_DOC")[1]) + Padr(aRet[1][2],TamSx3("F1_SERIE")[1]) + Padr(aRet[1][3],TamSx3("A2_COD")[1]) + Padr(aRet[1][4],TamSx3("A2_LOJA")[1]) == SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)

			aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := SD1->D1_ITEM
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := SM0->(M0_CODIGO + FWCodFil()  + D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_COD + D1_ITEM)

			SD1->(DBSkip())	
		EndDo
		
		//Invoices
		aInv := U_fNWLInv(SD1->(D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_TIPO))
		
		If len(aInv)
			For i := 1 to len(aInv)
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= aInv[i][7]
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := SM0->(M0_CODIGO + FWCodFil()  + aInv[i][1] + aInv[i][2] + aInv[i][3] +aInv[i][4] +aInv[i][5] + aInv[i][6]) //SE2->(E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE+ E2_LOJA
			Next i
		Else
			aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''
		EndIf
		
		return .t.
	Else
		If cCourier == Nil .Or. Empty(cCourier)
			cCourier := "N"
		EndIf 

		If cCourier == "S" .Or. cFormulario == "S"
			If Empty(::DADOSNF:FORNECEDORDESPACHO) .Or. ::DADOSNF:FORNECEDORDESPACHO == nil
				cMSG := oemtoAnsi("Fornecedor DESPACHANTE não cadastrado! Acesse o cadastro de Fornecedor e configure na aba Integração.")

				::RETORNO:Codigo   := '1' 
				::RETORNO:Mensagem := cMSG
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
				
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

				u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
				RestArea(aArea)	
				Return .T.
			Else
				cFornDesp  := Padr(SubStr(::DADOSNF:FORNECEDORDESPACHO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:FORNECEDORDESPACHO)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
			EndIf

			SA2->(dbSetOrder(1))
			If !SA2->(dbSeek(xFilial("SA2") + cFornDesp))
				cMSG := oemtoAnsi("Fornecedor DESPACHANTE não encontrado! FORNECEDOR=" + cFornDesp)

				::RETORNO:Codigo   := '1' 
				::RETORNO:Mensagem := cMSG
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
				
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

				u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
				RestArea(aArea)	
				Return .T.
			Else
				cDespCodF 	:= SA2->A2_COD
				cDespCodJ 	:= SA2->A2_LOJA
				cNmforDesp 	:= SA2->A2_NREDUZ
			EndIf
		EndIf

		SA2->(dbSetOrder(1))
		If !SA2->(dbSeek(xFilial("SA2") + cFornecedor))
			cMSG := oemtoAnsi("Fornecedor não encontrado! FORNECEDOR=" + cFornecedor)

			::RETORNO:Codigo   := '1' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			
			aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

			u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
			RestArea(aArea)	
			Return .T.
		EndIf
		
		SA4->(dbSetOrder(1))
		If !SA4->(dbSeek(xFilial("SA4") + cFornTrans))
			cMSG := oemtoAnsi("Transportadora não encontrada! TRANSPORTADORA=" + cFornTrans)

			::RETORNO:Codigo   := '1' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			
			aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

			u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
			RestArea(aArea)	
			Return .T.
		Else
			cFornTrans := SA4->A4_COD
		EndIf
		

		//-------------------------
		cNFCodForn := SA2->A2_COD
		cNFLojForn := SA2->A2_LOJA
		cNFEstForn := SA2->A2_EST
		//-------------------------

		if cFormulario == "S"

			//---------------------------------------------
			//Incrementa o numero sequencial da Nota Fiscal
			Begin Transaction
				dbSelectArea("SX5")
				dbSetOrder(1)
				If ( MsSeek(cFilSX5 + cTab + cSerie) )
					RecLock("SX5",.F.)

					cNumero :=SX5->X5_DESCRI

					cNovonum := val(cNumero)
					cNovonum += 1
					cNovonum := PADL(cNovonum,nDigitos,"0")

					SX5->X5_DESCRI  := cNovonum
					SX5->X5_DESCSPA := cNovonum
					SX5->X5_DESCENG := cNovonum
					MsUnlock()
				EndIf            
			End Transaction
			//---------------------------------------------

		Else
			cNumero := ::DADOSNF:Numero
			cSerie	:= ::DADOSNF:Serie  
			dEmissaoNf := SToD(::DADOSNF:DataEmissao)
		EndIf

		If ::DADOSNF:TIPO = "N" //Se For NF Normal
			cTipo   := "N"
			cTipoNF := "" // "3"
			If !Empty(cForDesp)
				cForDesp  := Padr(SubStr(::DADOSNF:FornecedorDespacho,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:FornecedorDespacho)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
				u_NWLLOG(lGeralog, 98,,::DADOSNF:FornecedorDespacho,"Dados ::DADOSNF:FornecedorDespacho: ")
			EndIf

			SA2->(dbSetOrder(1))
			If !SA2->(dbSeek(xFilial("SA2") + cForDesp))
				cMSG := oemtoAnsi("Fornecedor DESPACHO não encontrado! FORNECEDOR=" + cForDesp)

				::RETORNO:Codigo   := '1' 
				::RETORNO:Mensagem := cMSG
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
				
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

				u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
				RestArea(aArea)	
				Return .T.
			EndIf
		Else //Senão é NF Complementar
			cTipo   := "C"
			cTipoNF := "2"
		EndIf

		nF1VlrDesp   := ::DADOSNF:VLRDESPESA
		nF1PesoBrut  := ::DADOSNF:PESOBRUTO

		If cFormulario == 'S'
			nF1BCIpi   	 := ::DADOSNF:BaseIPIEntrada
			nF1VlrIPI    := ::DADOSNF:VlrIPIEntrada
		Else
			nF1BCIpi   	 := ::DADOSNF:BaseIPISaida
			nF1VlrIPI    := ::DADOSNF:VlrIPISaida
		EndIf

		nF1VlrII     := ::DADOSNF:VlrII
		nF1VlrFOBR   := ::DADOSNF:VlrFOBR
		nF1VlrCIF    := ::DADOSNF:VlrCIF
		nF1VlrFrete  := ::DADOSNF:VlrFrete
		nF1VlrSeguro := ::DADOSNF:VlrSeguro
		nF1VlrACR	 := ::DADOSNF:VlrAcrescimos
		
		cPlaca1		:= If(::DADOSNF:PlacaVeiculo1== nil, '',::DADOSNF:PlacaVeiculo1)
		cPlaca2		:= If(::DADOSNF:PlacaVeiculo2== nil, '',::DADOSNF:PlacaVeiculo2)
		cPlaca3		:= If(::DADOSNF:PlacaVeiculo3== nil, '',::DADOSNF:PlacaVeiculo3)
		
		cEmb1 		:= If(::DADOSNF:EspecieEmbalagem1== nil, '',::DADOSNF:EspecieEmbalagem1)
		cEmb2 		:= If(::DADOSNF:EspecieEmbalagem2== nil, '',::DADOSNF:EspecieEmbalagem2)
		cEmb3 		:= If(::DADOSNF:EspecieEmbalagem3== nil, '',::DADOSNF:EspecieEmbalagem3)
		cEmb4 		:= If(::DADOSNF:EspecieEmbalagem4== nil, '',::DADOSNF:EspecieEmbalagem4)
		
		nVol1		:= If(::DADOSNF:VolumeEmbalagem1== nil, 0,::DADOSNF:VolumeEmbalagem1)
		nVol2		:= If(::DADOSNF:VolumeEmbalagem2== nil, 0,::DADOSNF:VolumeEmbalagem2)
		nVol3		:= If(::DADOSNF:VolumeEmbalagem3== nil, 0,::DADOSNF:VolumeEmbalagem3)
		nVol4		:= If(::DADOSNF:VolumeEmbalagem4== nil, 0,::DADOSNF:VolumeEmbalagem4)
	
		cModFrete   := ::DADOSNF:ModalidadeFrete
		
		cMsgNota	:= If(::DADOSNF:MensagemNota == nil, '', ::DADOSNF:MensagemNota)

		u_NWLLOG(lGeralog, 98,,nF1VlrII,"nF1VlrII: ")
		u_NWLLOG(lGeralog, 98,,nF1VlrFOBR,"nF1VlrFOBR: ")
		u_NWLLOG(lGeralog, 98,,nF1VlrCIF,"nF1VlrCIF: ")
		u_NWLLOG(lGeralog, 98,,nF1VlrFrete,"nF1VlrFrete: ")
		u_NWLLOG(lGeralog, 98,,nF1VlrSeguro,"nF1VlrSeguro: ")
		u_NWLLOG(lGeralog, 98,,nF1VlrACR,"nF1VlrACR: ")

		aIteMata103 := {}

		For i := 1 to Len(::DADOSNF:Itens)
			cProduto := Padr(SubStr(::DADOSNF:Itens[i]:CodProduto,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:Itens[i]:CodProduto)),TamSx3("D1_COD")[1])
			cPedido  := Padr(SubStr(::DADOSNF:Itens[i]:ItemPedRef,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:Itens[i]:ItemPedRef)),TamSx3("C7_NUM")[1])
			cItemPC  := Padr(SubStr(::DADOSNF:Itens[i]:ItemPedRef,Len(cEmpAnt) + Len(cFilAnt) + TamSx3("C7_NUM")[1] + 1,Len(::DADOSNF:Itens[i]:ItemPedRef)),TamSx3("C7_ITEM")[1])
			
			SB1->(dbSetOrder(1))
			If !SB1->(dbSeek(xFilial("SB1") + cProduto))

				cMSG := "Código de produto '" + cProduto + "' não encontrado!"

				::RETORNO:Codigo   := '2' 
				::RETORNO:Mensagem := cMSG
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
				
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''
				
				u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
				RestArea(aArea)	
				Return .T.
			Endif
			
			SC7->(dbSetOrder(4))
			If !SC7->(dbSeek(xFilial("SC7") + cProduto + cPedido + cItemPC))
				cMSG := "Produto '" + cProduto + " não encontrado no pedido de compra: '" + cPedido + " item do pedido: " + cItemPC
				
				::RETORNO:Codigo   := '2' 
				::RETORNO:Mensagem := cMSG
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
				
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''
				
				RestArea(aArea)	
				Return .T.
			Endif
			cTesEnt := Alltrim(::DADOSNF:Itens[i]:TesEntrada)

			SF4->(DbSetOrder(1))
			If !SF4->(dbSeek(xFilial("SF4") + cTesEnt)) .And. Val(cTesEnt) <= 500

				cMSG := NoAcento("Tes de ENTRADA '" + Alltrim(cTesEnt) + "' não encontrada! Altere a Tes na Classificação!")
				conout(cMSG)

				::RETORNO:Codigo   := '1' 
				::RETORNO:Mensagem := cMSG
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
				
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

				Return .T.
			Endif

			nF1PesoLiq   += ::DADOSNF:Itens[i]:PesoLiq

			nPesoLiq     := ::DADOSNF:Itens[i]:PesoLiq
			nQuant       := ::DADOSNF:Itens[i]:Quantidade
			nVlrII       := ::DADOSNF:Itens[i]:ValorII
			nBaseICMS    := ::DADOSNF:Itens[i]:BaseICMS
			nPercICMS    := ::DADOSNF:Itens[i]:PercICMS
			nVlrICMS     := ::DADOSNF:Itens[i]:VlrICMS
			nVlrDesconto := ::DADOSNF:Itens[i]:VlrDesconto
			cNrDI        := ::DADOSNF:Itens[i]:NumDI
			nVlrDespesa  := ::DADOSNF:Itens[i]:DespesaAdu

			If cFormulario == 'S'
				nBaseIPI     := ::DADOSNF:Itens[i]:BaseIPIEntrada
				nPercIPI     := ::DADOSNF:Itens[i]:PercIPIEntrada
				nVlrIPI      := ::DADOSNF:Itens[i]:VlrIPIEntrada
			Else
				nBaseIPI     := ::DADOSNF:Itens[i]:BaseIPISaida
				nPercIPI     := ::DADOSNF:Itens[i]:PercIPISaida
				nVlrIPI      := ::DADOSNF:Itens[i]:VlrIPISaida
			EndIf

			nBasePis     := ::DADOSNF:Itens[i]:BasePis
			nPercPIS     := ::DADOSNF:Itens[i]:PercPIS
			nVlrPIS      := NoRound(::DADOSNF:Itens[i]:VlrPIS,3) //fixado 3 para que ele arredonde depois
			nBaseCof     := ::DADOSNF:Itens[i]:BaseCof
			nPercCof     := ::DADOSNF:Itens[i]:PercCof
			nVlrCof      := NoRound(::DADOSNF:Itens[i]:VlrCof,3)  //fixado 3 para que ele arredonde depois
			nBaseIcm	 := ::DADOSNF:Itens[i]:BaseICMS
			nPercIcm	 :=	::DADOSNF:Itens[i]:PercICMS
			nValIcm		 :=	::DADOSNF:Itens[i]:VlrICMS

			nVlrAntiDump  := ::DADOSNF:Itens[i]:VlrAntiDump
			nVlrSisComex  := ::DADOSNF:Itens[i]:VlrSisComex
			nVlrAcres     := ::DADOSNF:Itens[i]:VlrAcres
			nVlrFrete     := ::DADOSNF:Itens[i]:VlrFrete
			nVlrSeguro    := ::DADOSNF:Itens[i]:VlrSeguro
			nVlrCifI      := ::DADOSNF:Itens[i]:VlrCifItem
			nVlrAffrmm	  := ::DADOSNF:Itens[i]:AFRMM     

			//acumulo para cabeçalho
			nVlrThc += nVlrAcres
			
			nVlrUnit     := Round(::DADOSNF:Itens[i]:VlrUnitario,TamSx3("D1_VUNIT")[2])
			
			If cTipo == "N" //Se For NF Normal
				nVlrTotal    := Round( (nVlrUnit * nQuant) ,TamSx3("D1_TOTAL")[2])
			Else //Senão é NF Complementar	
				nVlrTotal    := Round( nVlrUnit ,TamSx3("D1_TOTAL")[2])
			EndIf

			//cItemNF := PADL(i,TamSx3("D1_ITEM")[1],"0")
			cItemNF := PADL( Alltrim(::DADOSNF:Itens[i]:ItOrdem)  ,TamSx3("D1_ITEM")[1],"0")

			//Quando NotaFiscal Comprelentar, validar o Item da Nota Mae
			If cTipo == "C" //Se For NF Complementar
				cChaveNFOri := SubStr(::DADOSNF:Itens[i]:ItemNFCompl, Len(cEmpAnt) + 1)

				//Pega os dados da Notafiscal 'Mãe'
				SD1->(DbGotoP())
				SD1->(dbSetOrder(1))
				If SD1->(dbSeek(cChaveNFOri)) //Se Encontrar Item da Nota Mãe
					cFilOri := SD1->D1_FILIAL
					cDocOri := SD1->D1_DOC
					cSerOri := SD1->D1_SERIE
					cIteOri := SD1->D1_ITEM
					cCC		:= SD1->D1_CC
				Else //Se não encontrar o Item
					cMSG := "Item da Nota Fiscal Principal não encontrado para este item de Nota Complementar:  '" + ::DADOSNF:Itens[i]:ItemNFCompl + "' !"

					::RETORNO:Codigo   := '2' 
					::RETORNO:Mensagem := cMSG
					::RETORNO:Sucesso  := .F.
					::RETORNO:Retorno  := ''
					::RETORNO:NumNF    := ''
					::RETORNO:SerNF    := ''
					aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
					
					aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

					u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
					RestArea(aArea)	
					Return .T.
				EndIf
			EndIf

			//Preenche Array
			SD1->(DbSetOrder(1))

			aItem := {}
			aadd(aItem,{"D1_FILIAL" ,xFilial("SD1") 	,NIL})
			aadd(aItem,{"D1_ITEM"	,cItemNF    		,NIL})

			If cTipo == "C"
				aadd(aItem,{"D1_COD"	,SB1->B1_COD							,NIL})
				aadd(aItem,{"D1_PDESC"	,SB1->B1_DESC	 						,NIL})
				aadd(aItem,{"D1_TES" 	,cTesEnt		    					,Nil})
				if cFormulario == "N" 
					aadd(aItem,{"D1_VUNIT"	,nVlrUnit + (nVlrUnit/0.96)*0.04		,Nil})
					aadd(aItem,{"D1_TOTAL"	,nVlrTotal + (nVlrUnit/0.96)*0.04		,Nil})
				Else
					aadd(aItem,{"D1_VUNIT"	,nVlrUnit 								,Nil})
					aadd(aItem,{"D1_TOTAL"	,nVlrTotal								,Nil})
				EndIf
				aadd(aItem,{"D1_NFORI"   ,cDocOri       						,NIL})
				aadd(aItem,{"D1_SERIORI" ,cSerOri       						,NIL})
				aadd(aItem,{"D1_ITEMORI" ,cIteOri       						,NIL})
				aadd(aItem,{"D1_IDENTB6" ,''                					,NIL})
				aadd(aItem,{"D1_OP"      ,''                					,NIL})
				aadd(aItem,{"D1_ITEMMED" ,''               						,NIL})	
				aadd(aItem,{"D1_CC" ,cCC               					,NIL})

			Else
				aadd(aItem,{"D1_COD"	,SB1->B1_COD		,".T."})
				aadd(aItem,{"D1_QUANT"	,nQuant				,NIL}) 
				aadd(aItem,{"D1_VUNIT"	,nVlrUnit			,".T."})
				aadd(aItem,{"D1_TOTAL"	,nVlrTotal			,".T."})
				aadd(aItem,{"D1_PEDIDO" ,cPedido			,".T."})
				aadd(aItem,{"D1_ITEMPC" ,cItemPC			,".T."})
				aadd(aItem,{"D1_ZVALCIF",nVlrCifI			,".T."})
			EndIf

			aadd(aItem,{"D1_UM"		,SB1->B1_UM      	,NIL})		
			aadd(aItem,{"D1_DESCRI"	,SB1->B1_DESC	 	,NIL})

			//chamado #306 Thayse Plasson
			If nBaseIPI > 0
				aadd(aItem,{"D1_BASEIPI" ,nBaseIPI			,NIL}) 
				aadd(aItem,{"D1_VALIPI"  ,nVlrIPI			,NIL}) 
				aadd(aItem,{"D1_IPI"     ,nPercIPI       	,NIL}) 
			EndIf

			If cFormulario == 'S'
				aadd(aItem,{"D1_DESPESA" ,nVlrDespesa      	,NIL})
			Else
				If nBaseIcm == 0
					aadd(aItem,{"D1_ZVALDES" ,(nVlrTotal/0.96)*0.014   	,NIL})
					aadd(aItem,{"D1_BASEICM" ,nVlrTotal/0.96      		,NIL})
					aadd(aItem,{"D1_VALICM"  ,(nVlrTotal/0.96)*0.04 	,NIL})
					aadd(aItem,{"D1_PICM" 	 ,4     				 	,NIL})
					nTotIcm	   += (nVlrTotal/0.96)*0.04
					nTotBIcm   += nVlrTotal/0.96  
				Else
					aadd(aItem,{"D1_ZVALDES" ,nVlrDespesa      	,NIL})
					aadd(aItem,{"D1_BASEICM" ,nBaseIcm      	,NIL})
					aadd(aItem,{"D1_VALICM"  ,nValIcm      		,NIL})
					aadd(aItem,{"D1_PICM" 	 ,nPercIcm      	,NIL})
				EndIf
				nTotIcm	   += nValIcm
				nTotBIcm   += nBaseIcm		
			EndIf

			aadd(aItem,{"D1_BASIMP6"	,nBasePis							,NIL}) 
			aadd(aItem,{"D1_ALQIMP6"	,nPercPIS							,NIL})
			aadd(aItem,{"D1_VALIMP6"	,nVlrPIS							,NIL})
			aadd(aItem,{"D1_BASIMP5"	,nBaseCof							,NIL})
			aadd(aItem,{"D1_ALQIMP5"	,nPercCof							,NIL})
			aadd(aItem,{"D1_VALIMP5"	,nVlrCof							,NIL})
			aadd(aItem,{"D1_ZVALANT"	,nVlrAntiDump 						,".T."})
			aadd(aItem,{"D1_ZVALSIS"	,nVlrSisComex 						,".T."})  
			aadd(aItem,{"D1_ZVALACR"	,nVlrAcres      					,".T."})
			aadd(aItem,{"D1_ZVALFRE"	,nVlrFrete    						,".T."})
			aadd(aItem,{"D1_ZVALSEG"	,nVlrSeguro   						,".T."})
			aadd(aItem,{"D1_ZII"		,nVlrII	    						,".T."})
			aadd(aItem,{"D1_ZVALIPI"	,nVlrIPI							,".T."})
			aadd(aItem,{"D1_II"     	,nVlrII  							,NIL})
			aadd(aItem,{"D1_PESO"   	,nPesoLiq							,NIL})
			aadd(aItem,{"D1_TEC"    	,SB1->B1_POSIPI						,NIL})
			aadd(aItem,{"D1_CONHEC" 	,cNrDI								,".T."})
			aadd(aItem,{"D1_VALDESC"	,nVlrDesconto						,NIL})

			If(FWCodEmp()=='02')
				aadd(aItem,{"D1_LOCAL"		,SB1->B1_LOCPAD							,NIL})
			EndIf

			//acumulo dos impostos para geração do titulo exclusido de II + IPI + PIS + COFINS
			nTotIPI += ::DADOSNF:Itens[i]:VlrIPIEntrada
			nTotPis += nVlrPIS
			nTotCof += nVlrCof
			nTotSis += nVlrSisComex
			nTotArf += nVlrAffrmm
			nTotVlI += nValIcm
			nTotAnt += nVlrAntiDump
			nF1VlrT	+= nVlrTotal
			aadd(aIteMata103,aItem)

			//Gerar Tabela CD5
			if cFormulario == "S"
				//If cTipo == "N" //Se For NF Normal

				cExportador  := Padr(SubStr(::DADOSNF:Itens[i]:Exportador,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:Itens[i]:Exportador)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
				cFabricante  := Padr(SubStr(::DADOSNF:Itens[i]:Fabricante,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:Itens[i]:Fabricante)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
				cFornExt := Padr(SubStr(::DADOSNF:Itens[i]:FornecedorExterior,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:Itens[i]:FornecedorExterior)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
				
				SA2->(dbSetOrder(1))
				If !SA2->(dbSeek(xFilial("SA2") + cExportador))
					cMSG := oemtoAnsi("Exportador não encontrado! EXPORTADOR=" + cExportador)

					::RETORNO:Codigo   := '1' 
					::RETORNO:Mensagem := cMSG
					::RETORNO:Sucesso  := .F.
					::RETORNO:Retorno  := ''
					::RETORNO:NumNF    := ''
					::RETORNO:SerNF    := ''
					aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
					
					aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

					u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
					RestArea(aArea)	
					Return .T.
				Else
					cExpCod		:= SA2->A2_COD
					cExpLoj		:= SA2->A2_LOJA
				EndIf

				SA2->(dbSetOrder(1))
				If !SA2->(dbSeek(xFilial("SA2") + cFabricante))
					cMSG := oemtoAnsi("Fabricante não encontrado! FABRICANTE=" + cFabricante)

					::RETORNO:Codigo   := '1' 
					::RETORNO:Mensagem := cMSG
					::RETORNO:Sucesso  := .F.
					::RETORNO:Retorno  := ''
					::RETORNO:NumNF    := ''
					::RETORNO:SerNF    := ''
					aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''

					aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''
				
					u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
					RestArea(aArea)	
					Return .T.
				Else
					cFabCod		:= SA2->A2_COD
					cFabLoj		:= SA2->A2_LOJA
				EndIf
				
				SA2->(dbSetOrder(1))
				If !SA2->(dbSeek(xFilial("SA2") + cFornExt))
					cMSG := oemtoAnsi("Fabricante não encontrado! FORCENEDOR EXTERIOR=" + cFornExt)

					::RETORNO:Codigo   := '1' 
					::RETORNO:Mensagem := cMSG
					::RETORNO:Sucesso  := .F.
					::RETORNO:Retorno  := ''
					::RETORNO:NumNF    := ''
					::RETORNO:SerNF    := ''
					aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
					
					aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

					u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
					RestArea(aArea)	
					Return .T.
				Else
					cFornExt	:= SA2->A2_COD
					cLojExt		:= SA2->A2_LOJA
				EndIf

				dEmissao     := STOD(::DADOSNF:Itens[i]:DTDesemb)

				aCD5Item := {}
				aadd(aCD5Item,{"CD5_FILIAL" ,  xFilial("CD5") 					,NIL})
				aadd(aCD5Item,{"CD5_ESPEC"   , cEspec         					,NIL})
				aadd(aCD5Item,{"CD5_DOC"    , cNumero         					,NIL})
				aadd(aCD5Item,{"CD5_SERIE"  , cSerie   							,NIL})
				aadd(aCD5Item,{"CD5_FORNEC" , cNFCodForn 						,NIL})
				aadd(aCD5Item,{"CD5_LOJA"   , cNFLojForn 	  					,NIL})
				aadd(aCD5Item,{"CD5_ITEM"   , cItemNF  							,NIL})
				aadd(aCD5Item,{"CD5_NDI"    , cNrDI				                ,NIL})
				aadd(aCD5Item,{"CD5_DTDI"   , ::DADOSNF:Itens[i]:DtDI		    ,NIL})
				aadd(aCD5Item,{"CD5_LOCDES" , ::DADOSNF:Itens[i]:LocDesemb      ,NIL})
				aadd(aCD5Item,{"CD5_UFDES"  , ::DADOSNF:Itens[i]:UFDesemb       ,NIL})
				aadd(aCD5Item,{"CD5_DTDES"  , dEmissao       ,NIL})
				aadd(aCD5Item,{"CD5_CODEXP" , cExpCod						    ,NIL})
				aadd(aCD5Item,{"CD5_LOJEXP" , cExpLoj						    ,NIL})
				aadd(aCD5Item,{"CD5_NADIC"  , ::DADOSNF:Itens[i]:NumAdicao      ,NIL})
				aadd(aCD5Item,{"CD5_SQADIC" , ::DADOSNF:Itens[i]:SeqAdicao      ,NIL})
				aadd(aCD5Item,{"CD5_CODFAB" , cFabCod						    ,NIL})
				aadd(aCD5Item,{"CD5_LOJFAB" , cFabLoj						    ,NIL})
				aadd(aCD5Item,{"CD5_BCIMP"  , ::DADOSNF:Itens[i]:BCImportacao   ,NIL})
				aadd(aCD5Item,{"CD5_DSPAD"  , nVlrDespesa                       ,NIL})
				aadd(aCD5Item,{"CD5_VLRII"  , nVlrII                            ,NIL})
				aadd(aCD5Item,{"CD5_VLRIOF" , ::DADOSNF:Itens[i]:ValorIOF       ,NIL})
				aadd(aCD5Item,{"CD5_ACDRAW" , ::DADOSNF:Itens[i]:DRAW           ,NIL})
				aadd(aCD5Item,{"CD5_VTRANS" , ::DADOSNF:Itens[i]:ViaTransp      ,NIL})
				aadd(aCD5Item,{"CD5_VAFRMM" , ::DADOSNF:Itens[i]:AFRMM          ,NIL})
				aadd(aCD5Item,{"CD5_INTERM" , ::DADOSNF:Itens[i]:tpIntermedio   ,NIL})
				aadd(aCD5Item,{"CD5_CNPJAE" , ::DADOSNF:Itens[i]:CNPJAE         ,NIL})
				aadd(aCD5Item,{"CD5_UFTERC" , ::DADOSNF:Itens[i]:UFTerceiro     ,NIL})

				If cCourier == "S"
					aadd(aCD5Item,{"CD5_TPIMP"  , "1"                               ,NIL})
				Else
					aadd(aCD5Item,{"CD5_TPIMP"  , "0"                               ,NIL})
				EndIf
				aadd(aCD5Item,{"CD5_DOCIMP" , cNrDI                             ,NIL})
				aadd(aCD5Item,{"CD5_LOCAL"  , "0"                               ,NIL})

				aadd(aCD5Item,{"CD5_BSPIS"	,nBasePis							,NIL}) 
				aadd(aCD5Item,{"CD5_ALPIS"	,nPercPIS							,NIL})
				aadd(aCD5Item,{"CD5_VLPIS"	,nVlrPIS							,NIL})
				aadd(aCD5Item,{"CD5_BSCOF"	,nBaseCof							,NIL})
				aadd(aCD5Item,{"CD5_ALCOF"	,nPercCof							,NIL})
				aadd(aCD5Item,{"CD5_VLCOF"	,nVlrCof							,NIL})

				cDtDi := Stod(::DADOSNF:Itens[i]:DtDI)	
				cDtDesem := ::DADOSNF:Itens[i]:DTDesemb

				aadd(aCD5,aCD5Item)
			Else
				cDtDi := Stod(::DADOSNF:Itens[1]:DtDI)	
				cDtDesem := ::DADOSNF:Itens[1]:DTDesemb
			EndIf

		Next i
		
		If cTipo == "C"	
			nVlrTotal 	:= 0
			nItZero	  	:= 0
			nPos	 	:= 0 
			nPosTotal 	:= 0
			nPosVunit 	:= 0
			nPosTotal   := aScan(aItem,{|x| AllTrim(x[1])=="D1_TOTAL"})
			nPosVunit   := aScan(aItem,{|x| AllTrim(x[1])=="D1_VUNIT"})
			For i := 1 to len(aIteMata103)
				If aIteMata103[i][nPosTotal][2] == 0
					aIteMata103[i][nPosTotal][2] := 0.01
					aIteMata103[i][nPosVunit][2] := 0.01
					nItZero++
				EndIf
			Next i
			
			If nItZero>0
				For i := 1 to len(aIteMata103)
					If aIteMata103[i][nPosTotal][2] > (nItZero*0.01)
						nPos := i
						exit
					EndIf
				Next i
				aIteMata103[nPos][nPosTotal][2] := aIteMata103[nPos][nPosTotal][2]-(nItZero*0.01)
				aIteMata103[nPos][nPosVunit][2] := aIteMata103[nPos][nPosVunit][2]-(nItZero*0.01)
			EndIf
		EndIf
		
		If Empty(cDtDesem)
			cDtDesem := ""
		EndIf
		
		//Chamada para Log itens da nota
		u_NWLLOG(lGeralog, 2, aIteMata103)

		//Chamada para Log cd5   
		u_NWLLOG(lGeralog, 3, aCD5)

		//----------------------------------
		cKeyF1 := SM0->M0_CODIGO + FWCodFil()  + Padr(cNumero,TamSx3("F1_DOC")[1]) + Padr(cSerie,TamSx3("F1_SERIE")[1]) + Padr(cNFCodForn,TamSx3("A2_COD")[1]) + Padr(cNFLojForn,TamSx3("A2_LOJA")[1]) + cTipo
		aTitulos := {}

		cProcesso    := ::DADOSNF:PROCESSO
		cOP := Padr(SubStr(::DADOSNF:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:PROCESSO)),TamSx3("E2_ZCODOP")[1])

		u_NWLLOG(lGeralog, 98,,cProcesso,"Código do Processo no Vindo do WS = cProcesso: ")
		u_NWLLOG(lGeralog, 98,,cOP,"Código do Processo ajustado para uso nos registros = cOP: ")		


		//Somente se não for nota complementar
		
		If cTipo == 'N'  
			If lGerinv
				For i := 1 to Len(::DADOSNF:Invoices)
	
					cInvoice     := ""
					If Len(Alltrim(::DADOSNF:Invoices[i]:NUMINVOICE)) > TamSx3("E2_NUM")[1]
						cInvoice :=  Padr( SubStr( Alltrim(::DADOSNF:Invoices[i]:NUMINVOICE) , Len(Alltrim(::DADOSNF:Invoices[i]:NUMINVOICE)) - TamSx3("E2_NUM")[1] + 1, Len(Alltrim(::DADOSNF:Invoices[i]:NUMINVOICE)) ) ,TamSx3("E2_NUM")[1]) 
					Else
						cInvoice := Padr( Alltrim(::DADOSNF:Invoices[i]:NUMINVOICE) , TamSx3("E2_NUM")[1] )
					EndIf
					cParcela     := cValtoChar(Strzero(Val(::DADOSNF:Invoices[i]:PARCELA),TamSx3("E2_PARCELA")[1]))
					cFornInvoice := Padr(SubStr(::DADOSNF:Invoices[i]:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:Invoices[i]:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
					cBanco       := ::DADOSNF:Invoices[i]:BANCO
					cAgencia     := ::DADOSNF:Invoices[i]:AGENCIA
					cConta       := ::DADOSNF:Invoices[i]:CONTA
					cMoeda       := ::DADOSNF:Invoices[i]:MOEDA
					nVlrInvoice  := ::DADOSNF:Invoices[i]:VALOR
					dDataVencimento := Stod(::DADOSNF:Invoices[i]:DataVencimento)
					cDtEmissao	 := Stod(::DADOSNF:Invoices[i]:DataEmissao)
	
					SA2->(dbSetOrder(1))
					If !SA2->(dbSeek(xFilial("SA2") + cFornInvoice))
						cMSG := oemtoAnsi("Fornecedor não encontrado! FORNECEDOR=" + cFornInvoice)
	
						::RETORNO:Codigo   := '1' 
						::RETORNO:Mensagem := cMSG
						::RETORNO:Sucesso  := .F.
						::RETORNO:Retorno  := ''
						::RETORNO:NumNF    := ''
						::RETORNO:SerNF    := ''
						aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
						::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
						::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
						
						aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
						::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
						::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''
	
						u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
						RestArea(aArea)	
						Return .T.
					EndIf
	
					//OBS.: NUNCA ALTERAR A ORDEM DOS CAMPOS NO ARRAY
					aDadosTit := {}	
					aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2"), Nil})
					aAdd(aDadosTit,{"E2_PREFIXO" ,cPrefixo 		, Nil})
					aAdd(aDadosTit,{"E2_NUM"     ,cInvoice	 	, Nil})
					aAdd(aDadosTit,{"E2_PARCELA" ,cParcela 		, Nil})
					aAdd(aDadosTit,{"E2_TIPO"    ,cTipoE2 		, Nil})
					aAdd(aDadosTit,{"E2_FORNECE" ,SA2->A2_COD 	, Nil})
					aAdd(aDadosTit,{"E2_LOJA"    ,SA2->A2_LOJA 	, Nil})
					aAdd(aDadosTit,{"E2_VALOR"   ,nVlrInvoice	, Nil})
					aAdd(aDadosTit,{"E2_DIRF"    ,"2"			, Nil})
					//aAdd(aDadosTit,{"E2_CLVLDB"  ,"001"			, Nil})
	
					If nTaxaDI > 0
						aAdd(aDadosTit,{"E2_TXMOEDA"  ,nTaxaDI	, Nil})
					EndIf
	
					//Adicionado para tratar invoices pagas antecipadamente
					If !Empty(cDtEmissao)
						aAdd(aDadosTit,{"E2_EMISSAO" , cDtEmissao 			, Nil})
					Else
						aAdd(aDadosTit,{"E2_EMISSAO" , DATE() 				, Nil})
					EndIf
	
					If dDataVencimento < DATE()
						aAdd(aDadosTit,{"E2_VENCTO"  , DATE() 				, ".T."})
						aAdd(aDadosTit,{"E2_VENCREA"  , DATE() 				, ".T."})
					Else
						aAdd(aDadosTit,{"E2_VENCTO"  , dDataVencimento 		, ".T."})
						aAdd(aDadosTit,{"E2_VENCREA"  , dDataVencimento 	, ".T."})
					EndIf
					if !Empty(cNatureza)
						aAdd(aDadosTit,{"E2_NATUREZ" , cNatureza 	, Nil})
					Endif
	
					aAdd(aDadosTit,{"E2_HIST"    ,(Alltrim(cHistInv) + Alltrim(SA2->A2_NREDUZ) + " " +  Substr(cProcesso,5,len(Alltrim(cProcesso))) ), Nil})
					aAdd(aDadosTit,{"E2_FLUXO"   ,"N" 			, Nil})
					aAdd(aDadosTit,{"E2_ZCODOP"  ,cOP			, Nil})
					aAdd(aDadosTit,{"E2_MOEDA"   ,VAL(cMoeda)	, Nil})
					aAdd(aDadosTit,{"E2_ZKEYF1"  ,cKeyF1    	, Nil})
					aAdd(aDadosTit,{"AUTBANCO"   ,cBanco		, Nil})
					aAdd(aDadosTit,{"AUTAGENCIA" ,cAgencia		, Nil})
					aAdd(aDadosTit,{"AUTCONTA"   ,cConta		, Nil})
					aadd(aTitulos,aDadosTit)
	
				Next i	
			EndIf
			
			//Chamada para Log itens da nota
			u_NWLLOG(lGeralog,14, aTitulos)

			SA2->(dbSetOrder(1))
			If !SA2->(dbSeek(xFilial("SA2") + cForImp))
				cMSG := oemtoAnsi("Fornecedor despesa não encontrado! FORNECEDOR=" + cForImp)

				::RETORNO:Codigo   := '1' 
				::RETORNO:Mensagem := cMSG
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
				
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

				u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
				RestArea(aArea)	
				Return .T.
			Else
				cCodFImp := AllTrim(SA2->A2_COD)
				cLojFImp := AllTrim(SA2->A2_LOJA)
			EndIf

			u_NWLLOG(lGeralog, 98,,nF1VlrII,"nF1VlrII: ")
			u_NWLLOG(lGeralog, 98,,nTotIPI,"Total IPI Itens = nTotIPI: ")
			u_NWLLOG(lGeralog, 98,,nTotPis,"Total PIS Itens = nTotPis: ")
			u_NWLLOG(lGeralog, 98,,nTotCof,"Total COFINS Itens = nTotCof: ")
			u_NWLLOG(lGeralog, 98,,nTotSis,"Total SISCOMEX Itens = nTotSis: ")
			u_NWLLOG(lGeralog, 98,,nTotVlI,"Total Icms Itens = nTotVlI: ")

			u_NWLLOG(lGeralog, 98,,cCourier,"Courier? cCourier: ")
			u_NWLLOG(lGeralog, 98,,cNFCodForn,"Fornecedor do processo cNFCodForn: ")

			If cCourier == "S"
				u_NWLLOG(lGeralog, 98,,cDespCodF,"Fornecedor do Despacho cDespCodF: ")
				u_NWLLOG(lGeralog, 98,,cDespCodJ,"Loja Fornecedor do Despacho processo cDespCodJ: ")
			EndIf

			nF1VlrII := Round(nF1VlrII	,TamSx3("D1_VUNIT")[2])
			nTotIPI	 := Round(nTotIPI	,TamSx3("D1_VUNIT")[2])
			nTotPis	 := Round(nTotPis	,TamSx3("D1_VUNIT")[2])
			nTotCof  := Round(nTotCof	,TamSx3("D1_VUNIT")[2])
			nTotSis	 := Round(nTotSis	,TamSx3("D1_VUNIT")[2])
			nTotVlI  := Round(nTotVlI	,TamSx3("D1_VUNIT")[2])

			nTotImp := nF1VlrII + nTotIPI + nTotPis + nTotCof + nTotSis + nTotAnt + Iif(cFormulario == "S", nTotVlI, 0)

			u_NWLLOG(lGeralog, 98,,nTotImp,"Total titulo impostos = nTotImp: ")

			//OBS.: NUNCA ALTERAR A ORDEM DOS CAMPOS NO ARRAY
			//Carregando dados para o titulo de impostos federais
			If lGerImp								
				aTitImp := {}
				If nF1VlrII > 0		
					aAdd(aTitImp,{"E2_FILIAL"  ,xFilial("SE2")						, Nil})
					aAdd(aTitImp,{"E2_PREFIXO" ,cPrfFch 							, Nil})
					aAdd(aTitImp,{"E2_NUM"     ,cNumero								, Nil})
					aAdd(aTitImp,{"E2_PARCELA" ,cValtoChar(StrZero(nParcela++,TamSx3("E2_PARCELA")[1]))  	, Nil})
					aAdd(aTitImp,{"E2_TIPO"    ,cTpTitFch							, Nil})
					aAdd(aTitImp,{"E2_FORNECE" ,cCodFImp	 						, Nil})
					aAdd(aTitImp,{"E2_LOJA"    ,cLojFImp							, Nil})
					aAdd(aTitImp,{"E2_VALOR"   ,nF1VlrII							, Nil})
					aAdd(aTitImp,{"E2_HIST"    ,"IMPOSTOS IMPORTACAO " + Alltrim(cRefDesp) , Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"2"									, Nil})
					aAdd(aTitImp,{"E2_NATUREZ" , "5005" 	    					, Nil})
					aAdd(aTitImp,{"E2_DIRF"    ,"2"									, Nil})
					aAdd(aTitImp,{"E2_EMISSAO" , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_VENCTO"  , DATE() 							, Nil})
					If(cCodFImp=='000172' .and. cLojFImp=='01') //Se for ITACEX coloca fluxo de caixa como nao
						aAdd(aTitImp,{"E2_FLUXO"   ,"N" 								, Nil})
					Else
						aAdd(aTitImp,{"E2_FLUXO"   ,"S" 								, Nil})
					EndIf
					aAdd(aTitImp,{"E2_ZCODOP"  ,cOP									, Nil})
					aAdd(aTitImp,{"E2_ZKEYF1"  ,cKeyF1    							, Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"1"   								, Nil})
					aadd(aTitImpM,aTitImp)
				EndIf
				
				//Titulo ipi	
				aTitImp := {}	
				If nTotIPI > 0
					aAdd(aTitImp,{"E2_FILIAL"  ,xFilial("SE2")						, Nil})
					aAdd(aTitImp,{"E2_PREFIXO" ,cPrfFch 							, Nil})
					aAdd(aTitImp,{"E2_NUM"     ,cNumero								, Nil})
					aAdd(aTitImp,{"E2_PARCELA" ,cValtoChar(StrZero(nParcela++,TamSx3("E2_PARCELA")[1])) 	, Nil})
					aAdd(aTitImp,{"E2_TIPO"    ,cTpTitFch							, Nil})
					aAdd(aTitImp,{"E2_FORNECE" ,cCodFImp							, Nil})
					aAdd(aTitImp,{"E2_LOJA"    ,cLojFImp							, Nil})
					aAdd(aTitImp,{"E2_VALOR"   ,nTotIPI 							, Nil})
					aAdd(aTitImp,{"E2_HIST"    ,"IMPOSTOS DE IPI " + Alltrim(cRefDesp) , Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"2"									, Nil})
					aAdd(aTitImp,{"E2_DIRF"    ,"2"									, Nil})
					aAdd(aTitImp,{"E2_EMISSAO" , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_VENCTO"  , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_NATUREZ" , "5008" 	    					, Nil})
					If(cCodFImp=='000172' .and. cLojFImp=='01') //Se for ITACEX coloca fluxo de caixa como nao
						aAdd(aTitImp,{"E2_FLUXO"   ,"N" 								, Nil})
					Else
						aAdd(aTitImp,{"E2_FLUXO"   ,"S" 								, Nil})
					EndIf
					aAdd(aTitImp,{"E2_ZCODOP"  ,cOP									, Nil})
					aAdd(aTitImp,{"E2_ZKEYF1"  ,cKeyF1    							, Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"1"   								, Nil})
					aadd(aTitImpM,aTitImp)	
				EndIf
				
				//Titulo pis	
				aTitImp := {}	
				If nTotPIS > 0
					aAdd(aTitImp,{"E2_FILIAL"  ,xFilial("SE2")						, Nil})
					aAdd(aTitImp,{"E2_PREFIXO" ,cPrfFch 							, Nil})
					aAdd(aTitImp,{"E2_NUM"     ,cNumero								, Nil})
					aAdd(aTitImp,{"E2_PARCELA" ,cValtoChar(StrZero(nParcela++,TamSx3("E2_PARCELA")[1])) 	, Nil})
					aAdd(aTitImp,{"E2_TIPO"    ,cTpTitFch							, Nil})
					aAdd(aTitImp,{"E2_FORNECE" ,cCodFImp 							, Nil})
					aAdd(aTitImp,{"E2_LOJA"    ,cLojFImp							, Nil})
					aAdd(aTitImp,{"E2_VALOR"   ,nTotPIS 							, Nil})
					aAdd(aTitImp,{"E2_HIST"    ,"IMPOSTOS DE PIS " + Alltrim(cRefDesp) , Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"2"									, Nil})
					aAdd(aTitImp,{"E2_DIRF"    ,"2"									, Nil})
					aAdd(aTitImp,{"E2_EMISSAO" , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_VENCTO"  , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_NATUREZ" , "5013001" 	    					, Nil})
					If(cCodFImp=='000172' .and. cLojFImp=='01') //Se for ITACEX coloca fluxo de caixa como nao
						aAdd(aTitImp,{"E2_FLUXO"   ,"N" 								, Nil})
					Else
						aAdd(aTitImp,{"E2_FLUXO"   ,"S" 								, Nil})
					EndIf
					aAdd(aTitImp,{"E2_ZCODOP"  ,cOP									, Nil})
					aAdd(aTitImp,{"E2_ZKEYF1"  ,cKeyF1    							, Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"1"   								, Nil})
					aadd(aTitImpM,aTitImp)	
				EndIf
				
				//Titulo cofins	
				aTitImp := {}	
				If nTotCOF > 0
					aAdd(aTitImp,{"E2_FILIAL"  ,xFilial("SE2")						, Nil})
					aAdd(aTitImp,{"E2_PREFIXO" ,cPrfFch 							, Nil})
					aAdd(aTitImp,{"E2_NUM"     ,cNumero								, Nil})
					aAdd(aTitImp,{"E2_PARCELA" ,cValtoChar(StrZero(nParcela++,TamSx3("E2_PARCELA")[1])) 	, Nil})
					aAdd(aTitImp,{"E2_TIPO"    ,cTpTitFch							, Nil})
					aAdd(aTitImp,{"E2_FORNECE" ,cCodFImp 							, Nil})
					aAdd(aTitImp,{"E2_LOJA"    ,cLojFImp							, Nil})
					aAdd(aTitImp,{"E2_VALOR"   ,nTotCOF 							, Nil})
					aAdd(aTitImp,{"E2_HIST"    ,"IMPOSTOS DE COFINS " + Alltrim(cRefDesp) , Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"2"									, Nil})
					aAdd(aTitImp,{"E2_DIRF"    ,"2"									, Nil})
					aAdd(aTitImp,{"E2_EMISSAO" , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_VENCTO"  , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_NATUREZ" , "5013002" 	    					, Nil})
					If(cCodFImp=='000172' .and. cLojFImp=='01') //Se for ITACEX coloca fluxo de caixa como nao
						aAdd(aTitImp,{"E2_FLUXO"   ,"N" 								, Nil})
					Else
						aAdd(aTitImp,{"E2_FLUXO"   ,"S" 								, Nil})
					EndIf
					aAdd(aTitImp,{"E2_ZCODOP"  ,cOP									, Nil})
					aAdd(aTitImp,{"E2_ZKEYF1"  ,cKeyF1    							, Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"1"   								, Nil})
					aadd(aTitImpM,aTitImp)	
				EndIf
				
				//Titulo siscomex	
				aTitImp := {}	
				If nTotSIS > 0
					aAdd(aTitImp,{"E2_FILIAL"  ,xFilial("SE2")						, Nil})
					aAdd(aTitImp,{"E2_PREFIXO" ,cPrfFch 							, Nil})
					aAdd(aTitImp,{"E2_NUM"     ,cNumero								, Nil})
					aAdd(aTitImp,{"E2_PARCELA" ,cValtoChar(StrZero(nParcela++,TamSx3("E2_PARCELA")[1])) 	, Nil})
					aAdd(aTitImp,{"E2_TIPO"    ,cTpTitFch							, Nil})
					aAdd(aTitImp,{"E2_FORNECE" ,cCodFImp 							, Nil})
					aAdd(aTitImp,{"E2_LOJA"    ,cLojFImp							, Nil})
					aAdd(aTitImp,{"E2_VALOR"   ,nTotSIS 							, Nil})
					aAdd(aTitImp,{"E2_HIST"    ,"IMPOSTOS SISCOMEX " + Alltrim(cRefDesp) , Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"2"									, Nil})
					aAdd(aTitImp,{"E2_DIRF"    ,"2"									, Nil})
					aAdd(aTitImp,{"E2_EMISSAO" , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_VENCTO"  , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_NATUREZ" , "5022" 	    					, Nil})
					If(cCodFImp=='000172' .and. cLojFImp=='01') //Se for ITACEX coloca fluxo de caixa como nao
						aAdd(aTitImp,{"E2_FLUXO"   ,"N" 								, Nil})
					Else
						aAdd(aTitImp,{"E2_FLUXO"   ,"S" 								, Nil})
					EndIf
					aAdd(aTitImp,{"E2_ZCODOP"  ,cOP									, Nil})
					aAdd(aTitImp,{"E2_ZKEYF1"  ,cKeyF1    							, Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"1"   								, Nil})
					aadd(aTitImpM,aTitImp)	
				EndIf
				
				//Titulo afrmm	
				aTitImp := {}	
				If nTotArf > 0
					aAdd(aTitImp,{"E2_FILIAL"  ,xFilial("SE2")						, Nil})
					aAdd(aTitImp,{"E2_PREFIXO" ,cPrfFch 							, Nil})
					aAdd(aTitImp,{"E2_NUM"     ,cNumero								, Nil})
					aAdd(aTitImp,{"E2_PARCELA" ,cValtoChar(StrZero(nParcela++,TamSx3("E2_PARCELA")[1])) 	, Nil})
					aAdd(aTitImp,{"E2_TIPO"    ,cTpTitFch							, Nil})
					aAdd(aTitImp,{"E2_FORNECE" ,cCodFImp 							, Nil})
					aAdd(aTitImp,{"E2_LOJA"    ,cLojFImp							, Nil})
					aAdd(aTitImp,{"E2_VALOR"   ,nTotArf 							, Nil})
					aAdd(aTitImp,{"E2_HIST"    ,"IMPOSTOS AFRMM " + Alltrim(cRefDesp) , Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"2"									, Nil})
					aAdd(aTitImp,{"E2_DIRF"    ,"2"									, Nil})
					aAdd(aTitImp,{"E2_EMISSAO" , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_VENCTO"  , DATE() 							, Nil})
					aAdd(aTitImp,{"E2_NATUREZ" , "5023" 	    					, Nil})
					aAdd(aTitImp,{"E2_FLUXO"   ,"N" 								, Nil})
					aAdd(aTitImp,{"E2_ZCODOP"  ,cOP									, Nil})
					aAdd(aTitImp,{"E2_ZKEYF1"  ,cKeyF1    							, Nil})
					aAdd(aTitImp,{"E2_CONTAB"  ,"1"   								, Nil})
					aadd(aTitImpM,aTitImp)	
				EndIf
			
				//Chamada para Log
				u_NWLLOG(lGeralog, 98,,cOP,"Código do Processo no Titulo de impostos = cOP: ")
				u_NWLLOG(lGeralog,5, aTitImpM)
			EndIf
		EndIf

		SF1->(dbSetOrder(1))
		//----------------------------------	
		aCabMata103 := {}
		aadd(aCabMata103,{"F1_FILIAL"   ,xFilial("SF1") 								,NIL})
		aadd(aCabMata103,{"F1_TIPO"		,cTipo											,NIL})
		aadd(aCabMata103,{"F1_FORMUL"	,cFormulario									,NIL})
		aadd(aCabMata103,{"F1_DOC"		,cNumero        								,NIL})
		aadd(aCabMata103,{"F1_SERIE"    ,cSerie											,NIL})
		aadd(aCabMata103,{"F1_EMISSAO"	,dEmissaoNf 									,NIL})
		aadd(aCabMata103,{"F1_FORNECE"	,Padr(cNFCodForn,TamSx3("F1_FORNECE")[1])		,NIL}) 
		aadd(aCabMata103,{"F1_LOJA"	    ,Padr(cNFLojForn,TamSx3("F1_LOJA")[1])			,NIL})
		aadd(aCabMata103,{"F1_ESPECIE"	,cEspec   										,NIL})	
		//aadd(aCabMata103,{"F1_PDI"		,cNrDI   										,NIL})
		//aadd(aCabMata103,{"F1_PLADDI"	,cDtDi 											,NIL})
		//aadd(aCabMata103,{"F1_PLADDES"	,cDtDesem  										,NIL})

		If SF1->(FieldPos("F1_ZTCH")) > 0
			aadd(aCabMata103,{"F1_ZTCH"	    ,nVlrThc  									,NIL})
		EndIf
		If SF1->(FieldPos("F1_ZGUID")) > 0
			aadd(aCabMata103,{"F1_ZGUID"	    ,cGuid  									,NIL})
		EndIf

		If cTipo == "N"
			aadd(aCabMata103,{"F1_EST" 	    ,cNFEstForn		,NIL})
			aadd(aCabMata103,{"F1_DTDIGIT" 	,DDATABASE   	,NIL})
			aadd(aCabMata103,{"F1_DESPESA" 	,nF1VlrDesp	    ,NIL})
			aadd(aCabMata103,{"F1_PESOL" 	,nF1PesoLiq  	,NIL})
			aadd(aCabMata103,{"F1_RECBMTO" 	,DDATABASE   	,NIL})
			aadd(aCabMata103,{"F1_BASEIPI" 	,nF1BCIpi    	,NIL})
			aadd(aCabMata103,{"F1_VALIPI" 	,nF1VlrIPI    	,NIL})
			aadd(aCabMata103,{"F1_IPI"   	,nF1VlrIPI     	,NIL})
			aadd(aCabMata103,{"F1_II"   	,nF1VlrII     	,NIL})
			aadd(aCabMata103,{"F1_FOB_R"   	,nF1VlrFOBR    	,NIL})
			aadd(aCabMata103,{"F1_CIF"   	,nF1VlrCIF    	,NIL})
			aadd(aCabMata103,{"F1_ZVALFRE"  ,nF1VlrFrete   	,".T."})
			aadd(aCabMata103,{"F1_ZVALSEG"  ,nF1VlrSeguro  	,".T."})
			aadd(aCabMata103,{"F1_PLIQUI"   ,nF1PesoLiq	    ,NIL})
			aadd(aCabMata103,{"F1_PBRUTO"   ,nF1PesoBrut	,NIL})
			aadd(aCabMata103,{"F1_ZVALACR"  ,nF1VlrACR		,NIL})
			aadd(aCabMata103,{"F1_ZTPFRE"   ,cTpFrete 		,NIL})
			aadd(aCabMata103,{"F1_ZTPSEG"   ,cTpSeguro 		,NIL})
		Else
			aadd(aCabMata103,{"F1_VALMERC"	,nF1VlrT  		,NIL})
			aadd(aCabMata103,{"F1_VALBRUT"	,nF1VlrT 		,NIL})	
		EndIf

		If !Empty(cChaveNfe)
			aadd(aCabMata103,{"F1_CHVNFE"	,cChaveNfe		,NIL})
		Else
			aadd(aCabMata103,{"F1_CHVNFE"	,""   			,".T."})
		EndIf

		If cFormulario == "N"
			aadd(aCabMata103,{"F1_BASEICM"  ,nTotBIcm		,NIL})
			aadd(aCabMata103,{"F1_VALICM"   ,nTotIcm		,NIL})
		EndIf

		aadd(aCabMata103,{"F1_ZCODOP"   ,cOP 			,NIL})
		aadd(aCabMata103,{"F1_TRANSP"   ,cFornTrans 	,NIL})
		aadd(aCabMata103,{"F1_PLACA"    ,cPlaca1 	    ,NIL})
// 		aadd(aCabMata103,{"F1_MENNOTA"	,cMsgNota  		,NIL})
		
		If SF1->(FieldPos("F1_PLACA2")) > 0
			aadd(aCabMata103,{"F1_PLACA2"	    ,cPlaca2  									,NIL})
		EndIf
		If SF1->(FieldPos("F1_PLACA3")) > 0
			aadd(aCabMata103,{"F1_PLACA3"	    ,cPlaca3 									,NIL})
		EndIf
		
		If SF1->(FieldPos("F1_ESPECI1")) > 0
			aadd(aCabMata103,{"F1_ESPECI1"	    ,cEmb1  									,NIL})
		EndIf
		
		If SF1->(FieldPos("F1_ESPECI2")) > 0
			aadd(aCabMata103,{"F1_ESPECI2"	    ,cEmb2  									,NIL})
		EndIf
		
		If SF1->(FieldPos("F1_ESPECI3")) > 0
			aadd(aCabMata103,{"F1_ESPECI3"	    ,cEmb3  									,NIL})
		EndIf
		
		If SF1->(FieldPos("F1_ESPECI4")) > 0
			aadd(aCabMata103,{"F1_ESPECI4"	    ,cEmb4  									,NIL})
		EndIf

		If SF1->(FieldPos("F1_VOLUME1")) > 0
			aadd(aCabMata103,{"F1_VOLUME1"	    ,nVol1  									,NIL})
		EndIf

		If SF1->(FieldPos("F1_VOLUME2")) > 0
			aadd(aCabMata103,{"F1_VOLUME2"	    ,nVol2  									,NIL})
		EndIf

		If SF1->(FieldPos("F1_VOLUME3")) > 0
			aadd(aCabMata103,{"F1_VOLUME3"	    ,nVol3  									,NIL})
		EndIf

		If SF1->(FieldPos("F1_VOLUME4")) > 0
			aadd(aCabMata103,{"F1_VOLUME4"	    ,nVol4										,NIL})
		EndIf

		/*
		If SF1->(FieldPos("F1_TPFRETE")) > 0
			aadd(aCabMata103,{"F1_TPFRETE"	    ,cModFrete										,NIL})
		EndIf
		*/
		
		aAutoImp := {}

		//Chamada para Log
		u_NWLLOG(lGeralog, 1, aCabMata103)


		Private lMsErroAuto    := .F.
		Private lMsHelpAuto    := !lGetWhen
		Private lAutoErrNoFile := .T.

		Begin Transaction 
			PUTMV("MV_CHVNFE", .F.)

			If cTipo == "N" //Se For NF Normal
				//Chamada para Log
				u_NWLLOG(lGeralog,10)
				// Quando for nota Mãe, gerar Pré-Nota
				//conout("entrou mata140")
				//u_NWLLOG(lGeralog, 2, aIteMata103)
				MSExecAuto({|x,y,z| MATA140(x,y,z)}, aCabMata103, aIteMata103, 3)
			Else// Quando for Nota Complementar, Gerar nota já classificada
				//Chamada para Log
				u_NWLLOG(lGeralog,10)
				//Nota
				//conout("entrou mata103")
				MSExecAuto({|x,y,z,w,v| Mata103(x,y,z,w,v)},aCabMata103, aIteMata103,3,lGetWhen,aAutoImp)
			EndIf

			If lMsErroAuto
				DisarmTransaction()
				aErroLog := GetAutoGRLog()
				cErroLog := ""

				For i := 1 To Len(aErroLog)
					cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
				Next i

				cErroLog := iif(Empty(cErroLog),'Erro na gravação da pre-nota de entrada.',cErroLog)

				::RETORNO:Codigo   := '3' 
				::RETORNO:Mensagem := cErroLog
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
				
				aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
				::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

				u_NWLLOG(lGeralog, 98,,cErroLog,"cErroLog: ")

				RestArea(aArea)	
				Return .T.
			Else
				//Chamada para Log
				u_NWLLOG(lGeralog,12)

				//-----------------------------------------------------------------------------------------------
				//Cadastrar Item Contábil Somente se não estiver cadastrado
				cCTDITEM :=  Substr(cProcesso,5,len(Alltrim(cProcesso)))

				CTD->(dbSetOrder( 1 ) )
				IF !CTD->(DbSeek( xFilial("CTD") + cCTDITEM ))

					aDadosCTD:= {{"CTD_FILIAL" , xFilial("CTD")	   , Nil},;
					{"CTD_ITEM"   , cCTDITEM           , Nil},;
					{"CTD_CLASSE" , "2"			   , Nil},;
					{"CTD_DESC01" , "IMPORTACAO - " + cCTDITEM, Nil},;
					{"CTD_BLOQ"   , "2"			   , Nil},;
					{"CTD_DTEXIS" , CTOD("01/01/01")  , Nil},;
					{"CTD_ITLP"   , cCTDITEM           , Nil}}

					lAutoErrNoFile := .T.
					lMsHelpAuto := .T.
					lMsErroAuto := .F.
					MSExecAuto({|x, y| CTBA040(x, y)},aDadosCTD, 3)
					If lMsErroAuto	
						DisarmTransaction()

						aErroLog := GetAutoGRLog()
						cErroLog := ""
						For i := 1 To Len(aErroLog)
							cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
						Next i
						cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na gravação do Item Contábil.',cErroLog))

						cMSG := cErroLog

						::RETORNO:Codigo   := '3' 
						::RETORNO:Mensagem := cErroLog
						::RETORNO:Sucesso  := .F.
						::RETORNO:Retorno  := ''
						::RETORNO:NumNF    := ''
						::RETORNO:SerNF    := ''
						aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
						::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
						::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
						
						aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
						::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
						::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

						u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
						RestArea(aArea)	
						Return .T.

					EndIf

					//EndIf					
				EndIf
				//Chamada para Log
				u_NWLLOG(lGeralog,11)

				//Gravar Complemento de Importação - Tabela CD5
				//------------------------------------------------------------------
				If len(aCD5) > 0
					For i := 1 to len(aCD5)

						RecLock("CD5",.T.) //Incluir Registro
						For nI := 1 to len(aCD5[i])

							CD5->(FieldPut(FieldPos(aCD5[i][nI][1]),aCD5[i][nI][2]))

						Next nI

						CD5->(msUnlock())

					Next i
				EndIf

				//Gravar Parcelas Efetivas (Invoices)
				//------------------------------------------------------------------
				If len(aTitulos) > 0
					//Chamada para Log
					u_NWLLOG(lGeralog,14)

					For i := 1 to len(aTitulos)
						lAutoErrNoFile := .T.
						lMsHelpAuto := .T.
						lMsErroAuto := .F.
						MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aTitulos[i],,3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

						If lMsErroAuto
							DisarmTransaction()
							aErroLog := GetAutoGRLog()
							cErroLog := ""

							For i := 1 To Len(aErroLog)
								cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
							Next i

							cErroLog := iif(Empty(cErroLog),'Erro na gravação do(s) Titulo(s) Invoice.',cErroLog)

							::RETORNO:Codigo   := '3' 
							::RETORNO:Mensagem := cErroLog
							::RETORNO:Sucesso  := .F.
							::RETORNO:Retorno  := ''
							::RETORNO:NumNF    := ''
							::RETORNO:SerNF    := ''
							aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
							::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
							::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
							
							aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
							::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
							::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

							u_NWLLOG(lGeralog, 98,,cErroLog,"cErroLog: ")
							RestArea(aArea)	
							Return .T.		
						EndIf						

					Next i
				EndIf

				If len(aTitImpM) > 0
					//Chamada para Log
					u_NWLLOG(lGeralog,13)

					For i := 1 to len(aTitImpM)
						lAutoErrNoFile := .T.
						lMsHelpAuto := .T.
						lMsErroAuto := .F.
						//conout("invoice: " + aTitulos[i])		
						MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aTitImpM[i],,3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

						If lMsErroAuto
							DisarmTransaction()
							aErroLog := GetAutoGRLog()
							cErroLog := ""

							For i := 1 To Len(aErroLog)
								cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
							Next i

							cErroLog := iif(Empty(cErroLog),'Erro na gravação do(s) Titulo(s) Impostos.',cErroLog)

							::RETORNO:Codigo   := '3' 
							::RETORNO:Mensagem := EncodeUtf8(cErroLog)
							::RETORNO:Sucesso  := .F.
							::RETORNO:Retorno  := ''
							::RETORNO:NumNF    := ''
							::RETORNO:SerNF    := ''
							aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
							::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
							::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
							
							aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
							::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
							::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

							u_NWLLOG(lGeralog, 98,,cErroLog,"cErroLog: ")
							RestArea(aArea)	
							Return .T.
						EndIf	
					Next i
				EndIf		
				//Chamada para Log
				u_NWLLOG(lGeralog, 99)

				//Retorno OK  
				//-----------------------		
				::RETORNO:Codigo   := '4' 
				::RETORNO:Mensagem := 'OK'
				::RETORNO:Sucesso  := .T.
				::RETORNO:Retorno  := SM0->M0_CODIGO + FWCodFil()  + Padr(cNumero,TamSx3("F1_DOC")[1]) + Padr(cSerie,TamSx3("F1_SERIE")[1]) + Padr(cNFCodForn,TamSx3("A2_COD")[1]) + Padr(cNFLojForn,TamSx3("A2_LOJA")[1]) + cTipo
				::RETORNO:NumNF    := cNumero
				::RETORNO:SerNF    := cSerie

				SD1->(DbGotoP())
				SD1->(dbSetOrder(1))
				SD1->(DbSeek(xFilial("SD1")+Padr(cNumero,TamSx3("F1_DOC")[1])+ Padr(cSerie,TamSx3("F1_SERIE")[1])+Padr(cNFCodForn,TamSx3("A2_COD")[1])+Padr(cNFLojForn,TamSx3("A2_LOJA")[1])))
				While SD1->(!Eof()) .And. xFilial("SD1")+Padr(cNumero,TamSx3("F1_DOC")[1])+Padr(cSerie,TamSx3("F1_SERIE")[1])+Padr(cNFCodForn,TamSx3("A2_COD")[1])+Padr(cNFLojForn,TamSx3("A2_LOJA")[1]) == SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)

					aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := SD1->D1_ITEM
					::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := SM0->M0_CODIGO + FWCodFil() + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA + SD1->D1_COD + SD1->D1_ITEM

					SD1->(DBSkip())	
				EndDo
				
				//Invoices
				aInv := U_fNWLInv(Padr(cNumero,TamSx3("F1_DOC")[1]) + Padr(cSerie,TamSx3("F1_SERIE")[1]) + Padr(cNFCodForn,TamSx3("A2_COD")[1]) + Padr(cNFLojForn,TamSx3("A2_LOJA")[1]) + cTipo)
				
				If Len(aInv)
					For i := 1 to len(aInv)
						aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
						::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= aInv[i][9]
						::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := SM0->(M0_CODIGO + FWCodFil()  + aInv[i][1] + aInv[i][2] + aInv[i][3] +aInv[i][4] +aInv[i][5] + aInv[i][6]) //SE2->(E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE+ E2_LOJA
					Next i
				Else
					aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
					::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''
				EndIf
			EndIf
			//PUTMV("MV_CHVNFE", .T.)
		End Transaction
	EndIf


	RestArea(aArea)	
Return .T.

WsMETHOD DEL_NF WsRECEIVE CHAVENF WsSEND RETORNO WsSERVICE NWL_NFINTEGRA
	************************************************************************
	Local aArea		:= GetArea() 
	Local aDelCab   := {}
	Local aDelItem  := {}
	Local lReturn   := .T.
	Local aErroLog 	:= {}
	Local cErroLog  := ""

	Local cNumero   := ""
	Local cSerie    := ""
	Local cFornece  := ""
	Local cLojaF    := ""
	Local cTipo     := ""
	Local cChaveF1  := ""
	Local cQuery    := ""
	Local lGeralog	   := SuperGetMv("NWL_GERLOG",,.F.)

	lGetWhen:= .F.

	ConOut("** INICIANDO INTEGRACAO NF METHOD: DEL_NF **")

	//01010000234141  EX00071    0000N
	cChaveF1 := SubStr(Self:CHAVENF, Len(cEmpAnt) + 1 )

	u_NWLLOG(lGeralog, 98,,cChaveF1,"cChaveF1: ")

	SF1->(dbSetOrder(1)) 
	If !SF1->(dbSeek( cChaveF1 ))
		cMSG := oemtoAnsi("Nota Fiscal não encontrada!")

		::RETORNO:Codigo   := '1' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		::RETORNO:Retorno  := ''
		::RETORNO:NumNF    := ''
		::RETORNO:SerNF    := ''
		aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
		
		aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''	

		RestArea(aArea)	
		Return .T.
	Endif

	aDelCab  :={{"F1_FILIAL" ,SF1->F1_FILIAL ,NIL},;
	{"F1_DOC"    ,SF1->F1_DOC,NIL},;
	{"F1_SERIE"  ,SF1->F1_SERIE,NIL},; 
	{"F1_FORNECE",SF1->F1_FORNECE,NIL},; 
	{"F1_LOJA"   ,SF1->F1_LOJA,NIL},; 
	{"F1_EMISSAO", SF1->F1_EMISSAO,NIL },; 
	{"F1_ESPECIE", SF1->F1_ESPECIE,NIL },;  
	{"F1_TIPO"   ,SF1->F1_TIPO,NIL}}

	aDelItem :={{"D1_FILIAL" ,SF1->F1_FILIAL ,NIL},; 
	{"D1_DOC"    ,SF1->F1_DOC,NIL},;
	{"D1_SERIE"  ,SF1->F1_SERIE,NIL},; 
	{"D1_FORNECE",SF1->F1_FORNECE,NIL},; 
	{"D1_LOJA"   ,SF1->F1_LOJA,NIL},;
	{"D1_TIPO"   ,SF1->F1_TIPO,NIL}} 

	Private lMsErroAuto    := .F.
	Private lMsHelpAuto    := !lGetWhen
	Private lAutoErrNoFile := .T.

	Begin Transaction 

		u_NWLLOG(lGeralog, 1, aDelCab)
		u_NWLLOG(lGeralog, 1, aDelItem)

		nRecno:=SF1->(RECNO())
		If (SF1->F1_STATCON=="1" .OR. EMPTY(SF1->F1_STATCON)) .AND. Empty(SF1->F1_STATUS)
			// Nota não classificada, Excluir Pré-Nota
			MSExecAuto({|x,y,z| MATA140(x,y,z)},aDelCab,{aDelItem},5,.T.)
		Else// Nota já classificada, Excluir Nota já classificada
			MSExecAuto({|x,y,z| MATA103(x,y,z)},aDelCab,{aDelItem},5,.T.)				
		EndIf

		SF1->(DBGOTO(nRecno))
		If lMsErroAuto
			DisarmTransaction()
			aErroLog := GetAutoGRLog()
			cErroLog := ""

			For i := 1 To Len(aErroLog)
				cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
			Next i

			cErroLog := iif(Empty(cErroLog),'Erro na exclusão nota de entrada.',cErroLog)
			conout(cErroLog)

			::RETORNO:Codigo   := '2' 
			::RETORNO:Mensagem := cErroLog
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''	
			
			aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''	
		Else
			//Exclui CD5
			//F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_TIPO
			u_NWLLOG(lGeralog, 99)

			::RETORNO:Codigo   := '1' 
			::RETORNO:Mensagem := 'OK'
			::RETORNO:Sucesso  := .T.
			::RETORNO:Retorno  := SM0->M0_CODIGO + FWCodFil() + Padr(cNumero,TamSx3("F1_DOC")[1]) + Padr(cSerie,TamSx3("F1_SERIE")[1]) + Padr(cFornece,TamSx3("F1_FORNECE")[1]) + Padr(cLojaF,TamSx3("F1_LOJA")[1]) + Padr(cTipo,TamSx3("F1_TIPO")[1]) 
			::RETORNO:NumNF    := cNumero
			::RETORNO:SerNF    := cSerie
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
			::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''			
		EndIf

	End Transaction

	RestArea(aArea)	
Return .T.

WSSTRUCT RetWSNF
	WSData Codigo   as String
	WSData Mensagem	as String
	WSData Sucesso	as Boolean
	WSData Retorno  as String
	WSData NumNF  	as String
	WSData SerNF	as String
	WSData ItRet    as Array Of ItensRet 
	WSData ItInvoice  as Array Of ItensRetInvoice  
ENDWSSTRUCT

WSStruct ItensRet   
	WSData Ordem   as String
	WSData Chave   as String
ENDWSSTRUCT

WSStruct ItensRetInvoice   
	WSData ChaveInvoice   as String
	WSData Gid     as String
ENDWSSTRUCT

WSStruct CabecNF
	WSData Processo     		as String
	WSData Tipo         		as String
	WSData Fornecedor   		as String
	WSData FornecedorDespacho   as String OPTIONAL
	WSData ReferenciaDespachante as String OPTIONAL
	WSData VlrDespesa   		as Float
	WSData PesoBruto    		as Float //<<<
	WSData BaseIPIEntrada		as Float OPTIONAL
	WSData VlrIPIEntrada		as Float OPTIONAL
	WSData BaseIPISaida			as Float OPTIONAL
	WSData VlrIPISaida			as Float OPTIONAL
	WSData VlrII     			as Float //<<
	WSData VlrFOBR     			as Float //<<
	WSData VlrAcrescimos		as Float OPTIONAL
	WSData VlrCIF     			as Float OPTIONAL
	WSData VlrFrete  			as Float OPTIONAL
	WSData VlrSeguro 			as Float OPTIONAL   
	WSData Numero				as String
	WSData Serie				as String
	WSData DataEmissao  		as String
	WSData Formulario			as String
	WSData Itens        		as Array Of ItensNF
	WSData Invoices     		as Array Of ItensInvoice OPTIONAL
	WsData TaxaDI				as Float OPTIONAL
	WsData TipoFrete			as String OPTIONAL
	WsData TipoSeguro			as String OPTIONAL
	WsData Courier 				as String OPTIONAL
	WsData Chave 				as String OPTIONAL
	WsData Guid 				as String OPTIONAL
	WsData MensagemNota			as String OPTIONAL
	WsData Transportadora		as String OPTIONAL
	WsData PlacaVeiculo1		as String OPTIONAL
	WsData PlacaVeiculo2		as String OPTIONAL
	WsData PlacaVeiculo3		as String OPTIONAL
	WsData NumeroRntc			as String OPTIONAL
	WsData EspecieEmbalagem1		as String OPTIONAL
	WsData EspecieEmbalagem2		as String OPTIONAL
	WsData EspecieEmbalagem3		as String OPTIONAL
	WsData EspecieEmbalagem4		as String OPTIONAL
	WsData VolumeEmbalagem1		as Integer OPTIONAL
	WsData VolumeEmbalagem2		as Integer OPTIONAL
	WsData VolumeEmbalagem3		as Integer OPTIONAL
	WsData VolumeEmbalagem4		as Integer OPTIONAL
	WsData ModalidadeFrete		as Integer OPTIONAL //fazer conversão C=CIF F=FOB T=TERCEIRO R=REMETENTE D=DESTINATARIO S=SEM FRETE
EndWSStruct                              

WSStruct ItensNF   
	WSData ItOrdem      as String
	WSData CodProduto   as String
	WSData TesEntrada   as String OPTIONAL
	WSData PesoLiq      as Float
	WSData Quantidade   as Float
	WSData VlrUnitario  as Float
	WSData VlrTotal     as Float
	WSData VlrDesconto  as Float

	WSData BaseICMS     as Float
	WSData PercICMS     as Float
	WSData VlrICMS      as Float

	WSData BaseIPIEntrada   as Float OPTIONAL
	WSData PercIPIEntrada 	as Float OPTIONAL
	WSData VlrIPIEntrada   	as Float OPTIONAL
	WSData BaseIPISaida    	as Float OPTIONAL
	WSData PercIPISaida 	as Float OPTIONAL
	WSData VlrIPISaida    	as Float OPTIONAL

	WSData ItemNFCompl  as String //<<

	WSData ItemPedRef   as String

	WSData NumDI        as String //CD5->CD5_NDI
	WSData DtDI         as String //CD5->CD5_DTDI
	WSData LocDesemb    as String //CD5->CD5_LOCDES

	WSData UFDesemb     as String //CD5->CD5_UFDES
	WSData DTDesemb     as String //CD5->CD5_DTDES
	WSData Exportador   as String //CD5->CD5_CODEXP
	WSData NumAdicao    as String //Val(CD5->CD5_NADIC)
	WSData SeqAdicao    as String //Val(CD5->CD5_SQADIC)
	WSData Fabricante   as String //CD5->CD5_CODFAB

	WSData BasePis      as Float OPTIONAL
	WSData PercPIS      as Float OPTIONAL
	WSData VlrPIS       as Float OPTIONAL
	WSData BaseCof      as Float OPTIONAL
	WSData PercCof      as Float OPTIONAL
	WSData VlrCof       as Float OPTIONAL

	WSData VlrAntiDump  as Float OPTIONAL
	WSData VlrSisComex  as Float OPTIONAL
	WSData VlrAcres     as Float OPTIONAL
	WSData VlrFrete     as Float OPTIONAL
	WSData VlrSeguro    as Float OPTIONAL
	WSData VlrCifItem   as Float OPTIONAL

	WSData BCImportacao as Float  //CD5->CD5_BCIMP
	WSData DespesaAdu   as Float  //CD5->CD5_DSPAD
	WSData ValorII      as Float  //(cAliasSD1)->D1_II
	WSData ValorIOF     as Float  //CD5->CD5_VLRIOF
	WSData DRAW         as String //CD5->CD5_ACDRAW (Numero do Ato Concessorio)
	WSData ViaTransp    as String //CD5->CD5_VTRANS (Via transporte DI)
	WSData AFRMM        as Float  //CD5->CD5_VAFRMM (Valor AFRMM)
	WSData tpIntermedio as String //CD5->CD5_INTERM (Forma Importacao)
	WSData CNPJAE       as String //CD5->CD5_CNPJAE (CNPJ Adquirente)
	WSData UFTerceiro   as String //CD5->CD5_UFTERC (UF Terceiro)
	WsData FornecedorExterior	as String OPTIONAL //usado na CO
EndWSStruct

WSStruct ItensInvoice   
	WsData NUMINVOICE    	as String 
	WsData PARCELA		 	as String
	WsData FORNECEDOR 	 	as String
	WsData BANCO 		 	as String OPTIONAL
	WsData AGENCIA 		 	as String OPTIONAL
	WsData CONTA 		 	as String OPTIONAL
	WsData MOEDA 		 	as String OPTIONAL
	WsData VALOR   		    as Float
	WsData DataVencimento	as String OPTIONAL
	WsData DataEmissao		as String OPTIONAL
EndWSStruct

User Function nwl006teste()

Return

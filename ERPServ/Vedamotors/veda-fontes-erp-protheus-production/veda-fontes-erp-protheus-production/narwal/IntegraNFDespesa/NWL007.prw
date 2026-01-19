#include 'totvs.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APWEBSRV.CH'
#INCLUDE "RWMAKE.CH"

WsSERVICE NWL_NFDINTEGRA Description "Serviço para integração de Nota Fiscal (Despesa)"  NAMESPACE "http://integracao.totvs.com.br/NWL_NFDINTEGRA"

	WsDATA DADOSNF		as Cabec
	WsDATA RETORNO 		as RetWSNFD
	WsDATA CHAVENF		as String

	WsMETHOD PUT_NF_D Description "Gera Nota Fiscal Despesa"
	WsMETHOD DEL_NF_D Description "Exclui Nota Fiscal Despesa"

ENDWsSERVICE

WsMETHOD PUT_NF_D WsRECEIVE DADOSNF WsSEND RETORNO WsSERVICE NWL_NFDINTEGRA
***************************************************************************
Local cFornecedor  := ""
Local cNumero      := ""
Local cSerie       := ""
Local cNatureza	   := Alltrim(::DADOSNF:NATUREZA)
Local cCondPag	   := IIf(::DADOSNF:CondicaoPagamento == nil, "001",::DADOSNF:CondicaoPagamento)
Local cEspecie	   := Upper(::DADOSNF:Especie)
Local dEmissaoNf   := IIf(::DADOSNF:DataEmissao == Nil,dDataBase,SToD(::DADOSNF:DataEmissao))
Local cChave	   := ::DADOSNF:ChaveEletronica
Local cGidSe2	   := ::DADOSNF:GidContasPagar
Local cVencimento  := IIf(::DADOSNF:Vencimento == NIl,'',SToD(::DADOSNF:Vencimento))
Local cObs	   	   := IIf(::DADOSNF:Observacao == Nil,'',::DADOSNF:Observacao)

Local cTesEnt	   := ""
Local lReturn      := .T.
Local i            := 0
Local nI           := 0
Local aErroLog 	   := {}
Local cErroLog     := ""
Local cMSG         := ""
Local cFormulario  := "N"

Local cTipoNF      := ""
Local cTipo        := "N"
		
Local cNumPO       := ""
Local cProduto     := ""
Local cNrDI        := ""

Local cItemNF      := ""

Local cFilSx5      := ""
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

Local nQuant       := 0
Local nPesoliq     := 0
Local nPesoBruto   := 0
Local nVlrUnit     := 0
Local nVlrTotal    := 0
Local nVlrDesconto := 0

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

Local nBaseIPI     := 0
Local nPercIPI     := 0
Local nVlrIPI      := 0	   

Local nTotPis 	   := 0
Local nTotCof 	   := 0
Local nTotSis 	   := 0
Local nTotIPI	   := 0

Local aItensWS     := {}
Local aIteMata103  := {}
Local aCabMata103  := {}
Local aItem        := {}
Local aNota        := {}

Local cProcesso    := ::DADOSNF:PROCESSO
Local cOP          := ""

Local lGeralog	   := .T.

Local cCTDITEM     := ''
Local aDadosCTD    := {}

Local cFilOri 	   := ''
Local cDocOri 	   := ''
Local cSerOri 	   := ''
Local cIteOri 	   := ''

Local lTitImp		:= .F.
Local nTotImp		:= 0
Local cEmp
Local cEmp		    := Substr(::DADOSNF:PROCESSO,1,2)
Local cFil		    := Substr(::DADOSNF:PROCESSO,3,2)
Local cTesEnt		:= ""
Local cTesSai		:= ""
Local cNFCodForn	:= ""
Local cNFLojForn	:= ""
Local cNFEstForn 	:= ""
Local aRet			:= {}
Local nTotal		:= 0
Local nVlrDesp		:= 0
Local nVlrItem		:= 0
Local cLocal		:= ""

lGetWhen:= .F.

ConOut("** INICIANDO INTEGRACAO NF METHOD: PUT_NF **")

//RpcClearEnv()
//__RpcType	:= 3
//U_RPCSetNWL(3) 
//RpcSetEnv(cEmp,cfil)

If SM0->M0_CODIGO != cEmp .Or. SM0->M0_CODFIL != cFil
	cMSG := oemtoAnsi("Problemas nos integradores da TOTVS, favor pedir para o TI reiniciar o serviço de integração NARWAL")
	
	::RETORNO:Codigo   := '1' 
	::RETORNO:Mensagem := cMSG
	::RETORNO:Sucesso  := .F.
	RestArea(aArea)	
Endif

cNumero      := Padl(Alltrim(::DADOSNF:NUMERO), TamSx3("F1_DOC")[1],"0")
cSerie       := IIf(::DADOSNF:SERIE == nil, Padr("",TamSx3("F1_DOC")[1],""),Padr(Alltrim(::DADOSNF:SERIE), TamSx3("F1_SERIE")[1],""))
cFilSx5      := xFilial("SX5")
cFornecedor  := Padr(SubStr(::DADOSNF:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
cOP          := Padr(SubStr(::DADOSNF:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:PROCESSO)),TamSx3("F1_ZCODOP")[1])

lGeralog	   := .t. //SuperGetMv("NWL_GERLOG",,.T.)

u_NWLLOG(lGeralog, 98,,cFornecedor,"Dados - cFornecedor: ")
u_NWLLOG(lGeralog, 98,,dEmissaoNf,"Dados - dEmissaoNf: ")

SF1->(DbSetOrder(1))
If SF1->(DbSeek(cfil + cNumero + cSerie + cFornecedor ))
	cMSG := oemtoAnsi("MENSAGEM TOTVS - Este número de documento já existe no protheus, altere o número! Numero do documento utilizado =" + Alltrim(cNumero) + IIF(!Empty(Alltrim(SF1->F1_ZCODOP)),", PO que possui essa nota digitada=" + Alltrim(SF1->F1_ZCODOP),""))

	::RETORNO:Codigo   := '1' 
	::RETORNO:Mensagem := cMSG
	::RETORNO:Sucesso  := .F.
	::RETORNO:Retorno  := ''
	::RETORNO:NumNF    := ''
	::RETORNO:SerNF    := ''
	aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
	::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
	::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''

	lReturn := .T.
	//RpcClearEnv() 
	Return lReturn
EndIf

If !Empty(cNatureza)
	SED->(DbSetOrder(1))
	If SED->(DbSeek(cfil + cNatureza ))
		cMSG := oemtoAnsi("MENSAGEM TOTVS - Natureza digitada não existe no sistema, verifique NATUREZA:" + Alltrim(cNatureza))
	
		::RETORNO:Codigo   := '1' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		::RETORNO:Retorno  := ''
		::RETORNO:NumNF    := ''
		::RETORNO:SerNF    := ''
		aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
	
		lReturn := .T.
		//RpcClearEnv() 
		Return lReturn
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
	aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
	::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
	::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''

	lReturn := .T.
	//RpcClearEnv() 
	Return lReturn
Else
	cNFCodForn	:= SA2->A2_COD
	cNFLojForn	:= SA2->A2_LOJA
	cNFEstForn  := SA2->A2_EST
EndIf

aRet := u_BscDoc(cEmp, cfil, cOP, cNFCodForn, cNFLojForn, cNumero,  cSerie)

//Total da despesa para ajustar o ultimo produto
nVlrDesp := ::DADOSNF:VlrDespesa
//nF1VlrDesp := nVlrDesp

If len(aRet) > 0
	//Chamada para Log
	u_NWLLOG(lGeralog, 99)
	////---------------------------------------------------

	//Retorno OK  
	//-----------------------		
	::RETORNO:Codigo   := '4' 
	::RETORNO:Mensagem := 'OK'
	::RETORNO:Sucesso  := .T.
	::RETORNO:Retorno  := SM0->M0_CODIGO + SM0->M0_CODFIL + Padr(cNumero,TamSx3("F1_DOC")[1]) + Padr(cSerie,TamSx3("F1_SERIE")[1]) + Padr(cNFCodForn,TamSx3("A2_COD")[1]) + Padr(cNFLojForn,TamSx3("A2_LOJA")[1]) + cTipo
	::RETORNO:NumNF    := cNumero
	::RETORNO:SerNF    := cSerie

	SD1->(DbGotoP())
	SD1->(dbSetOrder(1))
	SD1->(DbSeek(xFilial("SD1")+Padr(cNumero,TamSx3("F1_DOC")[1])+ Padr(cSerie,TamSx3("F1_SERIE")[1])+Padr(cNFCodForn,TamSx3("A2_COD")[1])+Padr(cNFLojForn,TamSx3("A2_LOJA")[1])))
		
	While SD1->(!Eof()) .And. xFilial("SD1")+Padr(cNumero,TamSx3("F1_DOC")[1])+Padr(cSerie,TamSx3("F1_SERIE")[1])+Padr(cNFCodForn,TamSx3("A2_COD")[1])+Padr(cNFLojForn,TamSx3("A2_LOJA")[1]) == SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)

		aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := SD1->D1_ITEM
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := SM0->M0_CODIGO + SM0->M0_CODFIL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA + SD1->D1_COD + SD1->D1_ITEM

		SD1->(DBSkip())	
	EndDo
Else
	nF1PesoBrut  := ::DADOSNF:PESOBRUTO

	nF1BCIpi   	 := Round( iif(valtype(::DADOSNF:BaseIPISaida)=='U',0,::DADOSNF:BaseIPISaida),TamSx3("F1_BASEIPI")[2])
	nF1VlrIPI    := Round( iif(valtype(::DADOSNF:VlrIPISaida)=='U',0,::DADOSNF:VlrIPISaida),TamSx3("F1_VALIPI")[2])

	nF1VlrII     := ::DADOSNF:VlrII
	nF1VlrFOBR   := ::DADOSNF:VlrFOBR
	nF1VlrCIF    := ::DADOSNF:VlrCIF
	nF1VlrFrete  := ::DADOSNF:VlrFrete
	nF1VlrSeguro := ::DADOSNF:VlrSeguro
	nF1VlrACR    := Round( iif(valtype(::DADOSNF:VlrAcrescimos)=='U',0,::DADOSNF:VlrAcrescimos),TamSx3("F1_ZVALACR")[2])
	
	aIteMata103 := {}
	For i := 1 to Len(::DADOSNF:Itens)
		cProduto := Alltrim(Padr(SubStr(::DADOSNF:Itens[i]:CodProduto,Len(cEmpAnt) + Len(cFilAnt)+1,Len(::DADOSNF:Itens[i]:CodProduto)),TamSx3("D1_COD")[1]))
		
		If cEmp == "01" .And. Alltrim(cProduto) == "X96"//Tools
			cProduto := "100074"
			//tes 169
			cTesEnt := "173"
			cTesSai	:= "173" 
		ElseIf cEmp == "03" .And. Alltrim(cProduto) == "X96" //Maquinas
			cProduto := "100070"
			//tes 166
			cTesEnt := "167"
			cTesSai	:= "167" 
		ElseIf cEmp == "07" .And. Alltrim(cProduto) == "X96"//Service
			cProduto := "100074"
			//166
			cTesEnt := "169"
			cTesSai	:= "169"
		Else
			cTesEnt := Alltrim(::DADOSNF:Itens[i]:TesEntrada)
			cTesSai	:= Alltrim(::DADOSNF:Itens[i]:TesSaida)
		EndIf
		
		u_NWLLOG(lGeralog, 98,,cProduto,"Dados - cProduto: ")
		u_NWLLOG(lGeralog, 98,,::DADOSNF:Itens[i]:CodProduto,"Dados - ::DADOSNF:Itens[i]:CodProduto: ")
		
		cTesEnt := Alltrim(::DADOSNF:Itens[i]:TesEntrada)
		cTesSai	:= Alltrim(::DADOSNF:Itens[i]:TesSaida)
		
		u_NWLLOG(lGeralog, 98,,::DADOSNF:Itens[i]:TesEntrada,"Dados - ::DADOSNF:Itens[i]:TesEntrada: ")
		u_NWLLOG(lGeralog, 98,,::DADOSNF:Itens[i]:TesSaida,"Dados - ::DADOSNF:Itens[i]:TesSaida: ")
		
		SF4->(dbSetOrder(1))
		If !SF4->(dbSeek(xFilial("SF4") + cTesEnt))
			cMSG := "Tes de entrada: '" + cTesEnt + "' bloqueada para uso no Protheus!"
			conout(cMSG)
			
			::RETORNO:Codigo   := '1' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			
			//RpcClearEnv()
			Return .T.
		ElseIf !SF4->F4_QTDZERO == '1' 
			cMSG := "Tes de entrada: '" + cTesEnt + "' não aceita quantidade zerada!"
			conout(cMSG)
			
			::RETORNO:Codigo   := '1' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			//RpcClearEnv() 
			Return .T.
		ElseIf SF4->F4_MSBLQL == '1' 
			cMSG := "Tes de entrada: '" + cTesEnt + "' bloqueada para uso no Protheus! Fale com Depto Responsável!"
			conout(cMSG)
			
			::RETORNO:Codigo   := '1' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			//RpcClearEnv() 
			Return .T.
		EndIf
		
		SB1->(dbSetOrder(1))
		If !SB1->(dbSeek(xFilial("SB1") + cProduto))

			cMSG := "Código do produto: '" + cProduto + "' não encontrado no Protheus!"
			conout(cMSG)		
			
			::RETORNO:Codigo   := '1' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			
			//RpcClearEnv() 
			Return .T.
		Else
			If SB1->B1_MSBLQL == '1'
				cMSG := "Produto: '" + cProduto + "' bloqueado para uso no Protheus!"
				conout(cMSG)
			
				::RETORNO:Codigo   := '1' 
				::RETORNO:Mensagem := cMSG
				::RETORNO:Sucesso  := .F.
				::RETORNO:Retorno  := ''
				::RETORNO:NumNF    := ''
				::RETORNO:SerNF    := ''
				aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			
				//RpcClearEnv() 
			Return .T.
			EndIf
		Endif

		nF1PesoLiq   += ::DADOSNF:Itens[i]:PesoLiq

		nPesoLiq     := ::DADOSNF:Itens[i]:PesoLiq
		nQuant       := ::DADOSNF:Itens[i]:Quantidade
		nVlrUnit     := NoRound(::DADOSNF:Itens[i]:VlrUnitario,TamSx3("D1_VUNIT")[2])
		
		If nVlrUnit <= 0
			cMSG := "Produto: '" + cProduto + "' esta com valor unitário zerado. Salve o processo novamente ou Calcule os impostos do mesmo!"
			conout(cMSG)
			
			::RETORNO:Codigo   := '1' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRetorno"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
			Return .T.
		EndIf
		
		nBaseICMS    := ::DADOSNF:Itens[i]:BaseICMS
		nPercICMS    := ::DADOSNF:Itens[i]:PercICMS
		nVlrICMS     := ::DADOSNF:Itens[i]:VlrICMS
		nVlrDesconto := ::DADOSNF:Itens[i]:VlrDesconto
		cNrDI        := ::DADOSNF:Itens[i]:NumDI
		cTesEnt	     := ::DADOSNF:Itens[i]:TesEntrada
		
		u_NWLLOG(lGeralog, 98,,nPesoLiq,"Dados - nPesoLiq: ")
		u_NWLLOG(lGeralog, 98,,nQuant,"Dados - nQuant: ")
		u_NWLLOG(lGeralog, 98,,nVlrUnit,"Dados - nVlrUnit: ")
		u_NWLLOG(lGeralog, 98,,nBaseICMS,"Dados - nBaseICMS: ")
		u_NWLLOG(lGeralog, 98,,nPercICMS,"Dados - nPercICMS: ")
		u_NWLLOG(lGeralog, 98,,nVlrICMS,"Dados - nVlrICMS: ")
		u_NWLLOG(lGeralog, 98,,nVlrDesconto,"Dados - nVlrDesconto: ")
		u_NWLLOG(lGeralog, 98,,cNrDI,"Dados - cNrDI: ")
		u_NWLLOG(lGeralog, 98,,cFormulario,"Dados - cFormulario: ")
		
		nBaseIPI     := Round( iif(valtype(::DADOSNF:Itens[i]:BaseIPISaida)=='U',0,::DADOSNF:Itens[i]:BaseIPISaida),TamSx3("D1_BASEIPI")[2])
		nPercIPI     := Round( iif(valtype(::DADOSNF:Itens[i]:PercIPISaida)=='U',0,::DADOSNF:Itens[i]:PercIPISaida),TamSx3("D1_IPI")[2])  
		nVlrIPI      := Round( iif(valtype(::DADOSNF:Itens[i]:VlrIPISaida)=='U',0,::DADOSNF:Itens[i]:VlrIPISaida),TamSx3("D1_VALIPI")[2])

		nBasePis     := ::DADOSNF:Itens[i]:BasePis
		nPercPIS     := ::DADOSNF:Itens[i]:PercPIS
		nVlrPIS      := ::DADOSNF:Itens[i]:VlrPIS
		nBaseCof     := ::DADOSNF:Itens[i]:BaseCof
		nPercCof     := ::DADOSNF:Itens[i]:PercCof
		nVlrCof      := ::DADOSNF:Itens[i]:VlrCof
		u_NWLLOG(lGeralog, 98,,nBasePis,"Dados - nBasePis: ")
		u_NWLLOG(lGeralog, 98,,nPercPIS,"Dados - nPercPIS: ")
		u_NWLLOG(lGeralog, 98,,nVlrPIS,"Dados - nVlrPIS: ")
		u_NWLLOG(lGeralog, 98,,nBaseCof,"Dados - nBaseCof: ")
		u_NWLLOG(lGeralog, 98,,nPercCof,"Dados - nPercCof: ")
		u_NWLLOG(lGeralog, 98,,nVlrCof,"Dados - nVlrCof: ")
		
		nVlrAntiDump  := Round( iif(valtype(::DADOSNF:Itens[i]:VlrAntiDump)=='U',0,::DADOSNF:Itens[i]:VlrAntiDump),TamSx3("D1_ZVALANT")[2])
		nVlrSisComex  := Round( iif(valtype(::DADOSNF:Itens[i]:VlrSisComex)=='U',0,::DADOSNF:Itens[i]:VlrSisComex),TamSx3("D1_ZVALSIS")[2])
		nVlrAcres     := Round( iif(valtype(::DADOSNF:Itens[i]:VlrAcres)=='U',0,::DADOSNF:Itens[i]:VlrAcres),TamSx3("D1_ZVALACR")[2])
		nVlrFrete     := Round( iif(valtype(::DADOSNF:Itens[i]:VlrFrete)=='U',0,::DADOSNF:Itens[i]:VlrFrete),TamSx3("D1_ZVALFRE")[2])
		nVlrSeguro    := Round( iif(valtype(::DADOSNF:Itens[i]:VlrSeguro)=='U',0,::DADOSNF:Itens[i]:VlrSeguro),TamSx3("D1_ZVALSEG")[2])
		nVlrCifI      := Round( iif(valtype(::DADOSNF:Itens[i]:VlrCifItem)=='U',0,::DADOSNF:Itens[i]:VlrCifItem),TamSx3("D1_ZVALCIF")[2])
		
		u_NWLLOG(lGeralog, 98,,nVlrAntiDump,"Dados - nVlrAntiDump: ")
		u_NWLLOG(lGeralog, 98,,nVlrSisComex,"Dados - nVlrSisComex: ")
		u_NWLLOG(lGeralog, 98,,nVlrAcres,"Dados - nVlrAcres: ")
		u_NWLLOG(lGeralog, 98,,nVlrFrete,"Dados - nVlrFrete: ")
		u_NWLLOG(lGeralog, 98,,nVlrSeguro,"Dados - nVlrSeguro: ")
		u_NWLLOG(lGeralog, 98,,nVlrCifI,"Dados - nVlrCifI: ")
	
		nTotal += NoRound( nVlrUnit,TamSx3("D1_TOTAL")[2])

		If nQuant > 0
			nVlrUnit   := nVlrTotal / nQuant
			nVlrTotal  := NoRound( (nVlrUnit * nQuant) ,TamSx3("D1_TOTAL")[2])
		Else		
			nVlrTotal    := NoRound( nVlrUnit ,TamSx3("D1_TOTAL")[2])
		EndIf
		cItemNF := PADL( Alltrim(::DADOSNF:Itens[i]:ItOrdem)  ,TamSx3("D1_ITEM")[1],"0")
		//cLocal := NWLLOC()
		
		//Preenche Array
		SD1->(DbSetOrder(1))
		aItem := {}
		
		aadd(aItem,{"D1_FILIAL"  ,xFilial("SD1") 	,NIL})
		aadd(aItem,{"D1_ITEM"	 ,cItemNF    		,NIL})
		aadd(aItem,{"D1_COD"	 ,SB1->B1_COD		,NIL})
		aadd(aItem,{"D1_UM"		 ,SB1->B1_UM      	,NIL})		
		aadd(aItem,{"D1_DESCRI"	 ,SB1->B1_DESC	 	,NIL})
		aadd(aItem,{"D1_DOC"	,cNumero    		,NIL})
		aadd(aItem,{"D1_SERIE"	,cSerie	    		,NIL})
		aadd(aItem,{"D1_FORNECE",cNFCodForn    		,NIL})
		aadd(aItem,{"D1_LOJA"	,cNFLojForn    		,NIL})
		aadd(aItem,{"D1_EMISSAO",dEmissaoNf    		,NIL})	
		aadd(aItem,{"D1_TIPO"	,cTipo	    		,NIL})	
		aadd(aItem,{"D1_ITEMCTA",cOP	    		,NIL})
		aadd(aItem,{"D1_VALDESC" ,0                 ,NIL})
		aadd(aItem,{"D1_IDENTB6" ,''                ,NIL})
		aadd(aItem,{"D1_OP"      ,''                ,NIL})
		aadd(aItem,{"D1_ITEMMED" ,''                ,NIL})
		aadd(aItem,{"D1_RATEIO" ,'2'                ,NIL})
		aadd(aItem,{"D1_QUANT"	 ,nQuant			,NIL})
		aadd(aItem,{"D1_TES"  	 ,cTesEnt			,NIL})
		
		aadd(aItem,{"D1_BASEIPI" ,nBaseIPI			,NIL}) 
		aadd(aItem,{"D1_VALIPI"  ,nVlrIPI			,NIL}) 
		aadd(aItem,{"D1_IPI"     ,nPercIPI       	,NIL})
		aadd(aItem,{"D1_BASIMP6" ,nBasePis			,NIL}) 
		aadd(aItem,{"D1_ALQIMP6" ,nPercPIS			,NIL})
		aadd(aItem,{"D1_VALIMP6" ,nVlrPIS			,NIL})
		aadd(aItem,{"D1_BASIMP5" ,nBaseCof			,NIL})
		aadd(aItem,{"D1_ALQIMP5" ,nPercCof			,NIL})
		aadd(aItem,{"D1_VALIMP5" ,nVlrCof			,NIL})
		aadd(aItem,{"D1_ZVALANT" ,nVlrAntiDump 		,".T."})
		aadd(aItem,{"D1_ZVALSIS" ,nVlrSisComex 		,".T."})  
		aadd(aItem,{"D1_ZVALACR" ,nVlrAcres      	,".T."})
		aadd(aItem,{"D1_ZVALFRE" ,nVlrFrete    		,".T."})
		aadd(aItem,{"D1_ZVALSEG" ,nVlrSeguro   		,".T."})
		//aadd(aItem,{"D1_LOCAL"   ,cLocal			,NIL})
		

		aadd(aItem,{"D1_ZVALIPI" ,nVlrIPI			,".T."})

		aadd(aItem,{"D1_PESO"    ,nPesoLiq			,NIL})

		aadd(aItem,{"D1_ZVALCIF" ,nVlrCifI			,".T."})

		aadd(aItem,{"D1_TEC"     ,SB1->B1_POSIPI	,NIL})
		aadd(aItem,{"D1_CONHEC"  ,cNrDI				,".T."})
		aadd(aItem,{"D1_VALDESC" ,nVlrDesconto		,NIL})

		aadd(aItem,{"D1_VUNIT"	,nVlrUnit			,NIL})
		aadd(aItem,{"D1_TOTAL"	,nVlrTotal			,NIL})
		aadd(aItem,{"D1_SDOC"   ,cSerie 			,Nil})
		aadd(aItem,{"AUTDELETA" , "N" , Nil}) // Incluir sempre no último elemento do array de cada item
		aadd(aIteMata103,aItem)

	Next i
	
	nVlrTotal := 0
	nPosTotal   := aScan(aItem,{|x| AllTrim(x[1])=="D1_TOTAL"})
	For i := 1 to len(aIteMata103)
		nVlrTotal += aIteMata103[i][nPosTotal][2]
	Next i
	
	If nVlrTotal > nVlrDesp
		nDif := nVlrTotal-nVlrDesp
		aTail(aIteMata103)[nPosTotal][2]  -= nDif
	Else
		nDif := nVlrDesp-nVlrTotal
		aTail(aIteMata103)[nPosTotal][2]  += nDif
	Endif
	
	//Chamada para Log itens da nota
	u_NWLLOG(lGeralog, 2, aIteMata103)

	//----------------------------------	

	aCabMata103 := {}
	aadd(aCabMata103,{"F1_FILIAL"   ,xFilial("SF1") ,NIL})
	aadd(aCabMata103,{"F1_DOC"		,cNumero        ,NIL})
	aadd(aCabMata103,{"F1_SERIE"    ,cSerie			,NIL})
	aadd(aCabMata103,{"F1_TIPO"		,cTipo			,NIL})
	aadd(aCabMata103,{"F1_FORMUL"	,cFormulario	,NIL})
	aadd(aCabMata103,{"F1_EMISSAO"	,dEmissaoNf 	,NIL})
	aadd(aCabMata103,{"F1_FORNECE"	,cNFCodForn		,NIL})
	aadd(aCabMata103,{"F1_LOJA"	    ,cNFLojForn		,NIL})
	aadd(aCabMata103,{"F1_ESPECIE"	,cEspecie  		,NIL})	

	aadd(aCabMata103,{"F1_EST" 	    ,cNFEstForn		,NIL})
	aadd(aCabMata103,{"F1_COND"     ,cCondPag		,NIL})
	//aadd(aCabMata103,{"F1_DTDIGIT" 	,DDATABASE   	,NIL})
	aadd(aCabMata103,{"F1_DTDIGIT" 	,dEmissaoNf   	,NIL})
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
	aadd(aCabMata103,{"F1_ZCODOP"   ,cOP 	        ,NIL})
	If !Empty(cChave)
		aadd(aCabMata103,{"F1_CHVNFE"   ,cChave         ,NIL})
	EndIf
	aadd(aCabMata103,{"F1_ZGID"   	,cGidSe2        ,NIL})
	aadd(aCabMata103,{"F1_ZOBSNWL" 	,cObs	        ,NIL})
	aadd(aCabMata103,{"F1_ZVCNWL" 	,cVencimento    ,NIL})
	aadd(aCabMata103,{"F1_MOEDA"    ,1 , Nil}) 
	aadd(aCabMata103,{"F1_TXMOEDA"  ,0 , Nil}) 
	aadd(aCabMata103,{"F1_SDOC"  ,cSerie , Nil}) 
	/*
	aAutoImp := {}
	aadd(aAutoImp,{"NF_BASECF2",nBaseCof})
	aadd(aAutoImp,{"NF_VALCF2",nVlrCof})
	aadd(aAutoImp,{"NF_BASEPS2",nBasePis})
	aadd(aAutoImp,{"NF_VALPS2",nVlrPIS})
	*/
	If !Empty(cNatureza) .Or. (cNatureza != nil)
		aadd(aCabMata103,{"E2_NATUREZ",cNatureza})
	EndIf

	//Chamada para Log
	u_NWLLOG(lGeralog, 1, aCabMata103)


	Private lMsErroAuto    := .F.
	Private lMsHelpAuto    := !lGetWhen
	Private lAutoErrNoFile := .T.

	dDataAnt := dDatabase
	
	Begin Transaction 
		//criando item contabil
		//Chamada para Log
		u_NWLLOG(lGeralog,12)
		//-----------------------------------------------------------------------------------------------
		cCTDITEM :=  cOP

		CTD->(dbSetOrder( 1 ) )
		IF !CTD->(DbSeek( xFilial("CTD") + cCTDITEM ))

			aDadosCTD := {{"CTD_FILIAL" , xFilial("CTD")	   , Nil},;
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

				lReturn := .T.
				//RpcClearEnv() 
				Return lReturn

			EndIf
				
		EndIf
		MSExecAuto({|x,y,z,w,v| Mata103(x,y,z,w,v)},aCabMata103, aIteMata103,3,lGetWhen,/*aAutoImp*/)
		u_NWLLOG(lGeralog,10)

		//dDatabase := dDataAnt
		
		If lMsErroAuto
			DisarmTransaction()
			aErroLog := GetAutoGRLog()
			cErroLog := ""

			For i := 1 To Len(aErroLog)
				cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
			Next i
			
			cErroLog := iif(Empty(cErroLog),'Erro na gravação da pré-nota de entrada.',cErroLog)
			conout(cErroLog)
			::RETORNO:Codigo   := '3' 
			::RETORNO:Mensagem := cErroLog
			::RETORNO:Sucesso  := .F.
			::RETORNO:Retorno  := ''
			::RETORNO:NumNF    := ''
			::RETORNO:SerNF    := ''
			aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
			::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''

			lReturn := .T.
			//RpcClearEnv() 
			Return lReturn
		Else
			
			//Chamada para Log
			u_NWLLOG(lGeralog,11)		
						
			//Chamada para Log
			u_NWLLOG(lGeralog, 99)
			////---------------------------------------------------

			//Retorno OK  
			//-----------------------		
			::RETORNO:Codigo   := '4' 
			::RETORNO:Mensagem := 'OK'
			::RETORNO:Sucesso  := .T.
			::RETORNO:Retorno  := SM0->M0_CODIGO + SM0->M0_CODFIL + Padr(cNumero,TamSx3("F1_DOC")[1]) + Padr(cSerie,TamSx3("F1_SERIE")[1]) + Padr(cNFCodForn,TamSx3("A2_COD")[1]) + Padr(cNFLojForn,TamSx3("A2_LOJA")[1]) + cTipo
			::RETORNO:NumNF    := cNumero
			::RETORNO:SerNF    := cSerie

			SD1->(DbGotoP())
			SD1->(dbSetOrder(1))
			SD1->(DbSeek(xFilial("SD1")+Padr(cNumero,TamSx3("F1_DOC")[1])+ Padr(cSerie,TamSx3("F1_SERIE")[1])+Padr(cNFCodForn,TamSx3("A2_COD")[1])+Padr(cNFLojForn,TamSx3("A2_LOJA")[1])))
			While SD1->(!Eof()) .And. xFilial("SD1")+Padr(cNumero,TamSx3("F1_DOC")[1])+Padr(cSerie,TamSx3("F1_SERIE")[1])+Padr(cNFCodForn,TamSx3("A2_COD")[1])+Padr(cNFLojForn,TamSx3("A2_LOJA")[1]) == SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)

				aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := SD1->D1_ITEM
				::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := SM0->M0_CODIGO + SM0->M0_CODFIL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA + SD1->D1_COD + SD1->D1_ITEM

				SD1->(DBSkip())	
			EndDo
		EndIf

	End Transaction
EndIf
//RpcClearEnv() 
Return lReturn

WsMETHOD DEL_NF_D WsRECEIVE CHAVENF WsSEND RETORNO WsSERVICE NWL_NFDINTEGRA
****************************************************************************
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
	Local lGeralog	:= .T.
	Local cEmp		:= Substr(Self:CHAVENF,1,2)
	Local cFil		:= Substr(Self:CHAVENF,3,2)

	lGetWhen:= .F.

	ConOut("** INICIANDO INTEGRACAO NF METHOD: DEL_NF **")
	
	RpcClearEnv()
	__RpcType	:= 3
	//U_RPCSetNWL(3) 
	RpcSetEnv(cEmp,cfil)
	
	If SM0->M0_CODIGO != cEmp .Or. SM0->M0_CODFIL != cFil
		cMSG := oemtoAnsi("Problemas nos integradores da TOTVS, favor pedir para o TI reiniciar o server de integração NARWAL")
		
		::RETORNO:Codigo   := '1' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		RestArea(aArea)	
	Endif
	
	lGeralog	   := SuperGetMv("NWL_GERLOG",,.F.)
	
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

		lReturn := .T.
		Return lReturn
	Endif

	aDelCab  :={{"F1_FILIAL" ,SF1->F1_FILIAL ,NIL},;
	{"F1_DOC"    ,SF1->F1_DOC,NIL},;
	{"F1_SERIE"  ,SF1->F1_SERIE,NIL},; 
	{"F1_FORNECE",SF1->F1_FORNECE,NIL},; 
	{"F1_LOJA"   ,SF1->F1_LOJA,NIL},; 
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
		//If Alltrim(SF1->F1_TIPO) == "N" //Se For NF Normal
		u_NWLLOG(lGeralog, 6, aDelCab)
		u_NWLLOG(lGeralog, 7, aDelItem)

		If (SF1->F1_STATCON=="1" .OR. EMPTY(SF1->F1_STATCON)) .AND. Empty(SF1->F1_STATUS)
			// Nota não classificada, Excluir Pré-Nota
			MSExecAuto({|x,y,z| MATA140(x,y,z)},aDelCab,{aDelItem},5,.T.)
		Else// Nota já classificada, Excluir Nota já classificada
			MSExecAuto({|x,y,z| MATA103(x,y,z)},aDelCab,{aDelItem},5,.T.)				
		EndIf
	End Transaction

	If lMsErroAuto
		DisarmTransaction()
		aErroLog := GetAutoGRLog()
		cErroLog := ""

		For i := 1 To Len(aErroLog)
			cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
		Next i

		cErroLog := iif(Empty(cErroLog),'Erro na exclusão nota de entrada.',cErroLog)

		::RETORNO:Codigo   := '3' 
		::RETORNO:Mensagem := cErroLog
		::RETORNO:Sucesso  := .F.
		::RETORNO:Retorno  := ''
		::RETORNO:NumNF    := ''
		::RETORNO:SerNF    := ''
		aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''

		Return .T.
	Else
		//Exclui CD5
		//F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_TIPO
		u_NWLLOG(lGeralog, 99)

		::RETORNO:Codigo   := '4' 
		::RETORNO:Mensagem := 'OK'
		::RETORNO:Sucesso  := .T.
		::RETORNO:Retorno  := SM0->M0_CODIGO + SM0->M0_CODFIL + Padr(cNumero,TamSx3("F1_DOC")[1]) + Padr(cSerie,TamSx3("F1_SERIE")[1]) + Padr(cFornece,TamSx3("F1_FORNECE")[1]) + Padr(cLojaF,TamSx3("F1_LOJA")[1]) + Padr(cTipo,TamSx3("F1_TIPO")[1]) 
		::RETORNO:NumNF    := cNumero
		::RETORNO:SerNF    := cSerie
		aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
	EndIf

RpcClearEnv()
Return lReturn

WSSTRUCT RetWSNFD
	WSData Codigo   as String
	WSData Mensagem	as String
	WSData Sucesso	as Boolean
	WSData Retorno  as String
	WSData NumNF  	as String
	WSData SerNF	as String
	WSData ItRet    as Array Of ItensRetorno 
ENDWSSTRUCT

WSStruct ItensRetorno   
	WSData Ordem   as String
	WSData Chave   as String
ENDWSSTRUCT

WSStruct ItensServico   
	WSData Codigo   as String OPTIONAL
	WSData Valor   as Float OPTIONAL
ENDWSSTRUCT

WSStruct Cabec
	WSData Processo     		as String
	WSData Tipo         		as String
	WSData Fornecedor   		as String
	WSData PesoBruto    		as Float OPTIONAL
	WSData BaseIPIEntrada		as Float OPTIONAL
	WSData VlrIPIEntrada		as Float OPTIONAL
	WSData BaseIPISaida			as Float OPTIONAL
	WSData VlrIPISaida			as Float OPTIONAL
	WSData VlrII     			as Float OPTIONAL
	WSData VlrFOBR     			as Float OPTIONAL
	WSData VlrAcrescimos		as Float OPTIONAL
	WSData VlrCIF     			as Float OPTIONAL
	WSData VlrFrete  			as Float OPTIONAL
	WSData VlrSeguro 			as Float OPTIONAL   
	WSData Numero				as String
	WSData Serie				as String OPTIONAL
	WSData DataEmissao  		as String
	WSData Formulario			as String
	WSData Itens        		as Array Of ItensNFD
	WsData TaxaDI				as Float OPTIONAL
	WsData VlrDespesa			as Float OPTIONAL
	WsData TipoFrete			as String OPTIONAL
	WsData Natureza				as String OPTIONAL
	WsData CondicaoPagamento	as String OPTIONAL
	WsData Vencimento			as String OPTIONAL
	WsData Especie				as String
	WsData ChaveEletronica		as String OPTIONAL
	WsData GidContasPagar		as String OPTIONAL
	WsData Observacao			as String OPTIONAL
	WsData Servico				as Array Of ItensServico OPTIONAL
EndWSStruct                              

WSStruct ItensNFD   
	WSData ItOrdem      as String
	WSData CodProduto   as String
	WSData PesoLiq      as Float OPTIONAL
	WSData Quantidade   as Float OPTIONAL
	WSData VlrUnitario  as Float OPTIONAL
	WSData VlrTotal     as Float OPTIONAL
	WSData VlrDesconto  as Float OPTIONAL

	WSData BaseICMS     as Float OPTIONAL
	WSData PercICMS     as Float OPTIONAL
	WSData VlrICMS      as Float OPTIONAL

	WSData BaseIPIEntrada   as Float OPTIONAL
	WSData PercIPIEntrada 	as Float OPTIONAL
	WSData VlrIPIEntrada   	as Float OPTIONAL
	WSData BaseIPISaida    	as Float OPTIONAL
	WSData PercIPISaida 	as Float OPTIONAL
	WSData VlrIPISaida    	as Float OPTIONAL

	WSData ItemNFCompl  as String OPTIONAL
	WSData ItemPedRef   as String OPTIONAL

	WSData NumDI        as String OPTIONAL
	WSData DtDI         as String OPTIONAL
	WSData LocDesemb    as String OPTIONAL

	WSData UFDesemb     as String OPTIONAL
	WSData DTDesemb     as String OPTIONAL
	WSData Exportador   as String OPTIONAL
	WSData NumAdicao    as String OPTIONAL
	WSData SeqAdicao    as String OPTIONAL
	WSData Fabricante   as String OPTIONAL
	WSData TesEntrada   as String OPTIONAL
	WSData TesSaida		as String OPTIONAL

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

EndWSStruct

User function NWLTRADE007

Return
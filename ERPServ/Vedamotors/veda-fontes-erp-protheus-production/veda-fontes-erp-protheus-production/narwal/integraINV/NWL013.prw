#include 'totvs.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APWEBSRV.CH'
#INCLUDE "RWMAKE.CH"

WsSERVICE NWL_INTEGRAINV Description "Serviço para integração de Titulo Invoice"  NAMESPACE "http://integracao.totvs.com.br/NWL_INTEGRAINV"

	WsDATA RETORNO 		as RetInv
	WsDATA ITENS 		as NwlInvoice
	
	WsMETHOD PUT_INV Description "Gera título Invoice"
	WsMETHOD DEL_INV Description "Exclui título Invoice"
	WsMETHOD PUTBXA_INV Description "Baixa título Invoice"
	WsMETHOD DELBXA_INV Description "Baixa título Invoice"
	
ENDWsSERVICE

WsMETHOD DELBXA_INV WsRECEIVE ITENS WsSEND RETORNO WsSERVICE NWL_INTEGRAINV
*************************************************************************
Local cProcesso    := ""//Self:PROCESSO
Local cParcela     := ""//Padr(Self:PARCELA,TamSx3("E2_PARCELA")[1])
Local cFornecedor  := ""//Padr(SubStr(Self:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
Local cNumero      := ""//Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
Local cOP          := ""//Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
Local lReturn      := .T.
Local aErroLog 	   := {}
Local cErroLog     := ""
Local aArea		:= GetArea() 
Local i
Local x
Local cOrdem := ""
Local lSucesso := .f.
Local dDataAnt
Local aRet := {}
Local lGeralog	   := SuperGetMv("NWL_GERLOG",,.T.)

ConOut("** INICIANDO INTEGRACAO INVOICE METHOD: DELBXA_INV **")
 	
dDataAnt := dDatabase 
Begin Transaction 	
dDatabase := SToD(ITENS:ITEM[1]:DATABAIXA)

For i := 1 to Len(ITENS:ITEM)
	cFornecedor  := ""//Padr(SubStr(ITENS:ITEM:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:ITEM:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])		
	cChave := Padr(SubStr(ITENS:ITEM[i]:CHAVE,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:ITEM[i]:CHAVE)),TamSx3("E2_PREFIXO")[1]+TamSx3("E2_NUM")[1]+TamSx3("E2_PARCELA")[1]+TamSx3("E2_TIPO")[1]+TamSx3("E2_FORNECE")[1]+TamSx3("E2_LOJA")[1])
	
	SE2->(dbSetOrder(1)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	If !SE2->(dbSeek(xFilial("SE2") + cChave))
		cMSG := oemtoAnsi("Parcela da invoice não encontrada!")
		
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .t.
		aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''		
	Else
		aDadosTit := {}	
		aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2")	, Nil})
		aAdd(aDadosTit,{"E2_PREFIXO" ,SE2->E2_PREFIXO	, Nil})
		aAdd(aDadosTit,{"E2_NUM"     ,SE2->E2_NUM	 	, Nil})
		aAdd(aDadosTit,{"E2_PARCELA" ,SE2->E2_PARCELA	, Nil})
		aAdd(aDadosTit,{"E2_TIPO"    ,SE2->E2_TIPO		, Nil})
		aAdd(aDadosTit,{"E2_FORNECE" ,SE2->E2_FORNECE 	, Nil})
		aAdd(aDadosTit,{"E2_LOJA"    ,SE2->E2_LOJA		, Nil})
		
		Private lAutoErrNoFile := .T.
		Private lMsHelpAuto := .T.
		Private lMsErroAuto := .F.
	 			
		MsExecAuto( { |x,y,z| FINA080(x,y,z)}, aDadosTit,5)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
		If lMsErroAuto
			aErroLog := GetAutoGRLog()
			cErroLog := ""
				
			For x := 1 To Len(aErroLog)
				cErroLog += aErroLog[x] + Chr(13)+ Chr(10)
			Next x
				
			cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na exclusão da baixa do Titulo Invoice.',cErroLog))
			
			::RETORNO:Mensagem := cErroLog
			::RETORNO:Sucesso  := .F.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			
			RestArea(aArea)	
			Return .T.
		Else
			lSucesso := .t.
//			::RETORNO:Mensagem := "Excluída baixa com sucesso!!"
//			::RETORNO:Sucesso  := .T.
//			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
//			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
//			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''
			aAdd(aRet,{cOrdem, "OK"})	
		Endif
	Endif

Next i 

End Transaction

	If lSucesso
		::RETORNO:Mensagem := "Exclusão das baixas efetuadas com sucesso!!"
		::RETORNO:Sucesso  := .T.
		For x := 1 to len(aRet)
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[x]:Ordem := aRet[x][1]
			::RETORNO:ItemRet[x]:Chave := aRet[x][2]		
		Next x 
		//u_NWLTCD(cOP)
	EndIf
ConOut("** FIM INTEGRACAO INVOICE METHOD: DELBXA_INV **")
RestArea(aArea)
Return .t.

WsMETHOD PUTBXA_INV WsRECEIVE ITENS WsSEND RETORNO WsSERVICE NWL_INTEGRAINV
*************************************************************************
Local cProcesso    := ""//Self:PROCESSO
Local cParcela     := ""//Padr(Self:PARCELA,TamSx3("E2_PARCELA")[1])
Local cFornecedor  := ""//Padr(SubStr(Self:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
Local cNumero      := ""//Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
Local cOP          := ""//Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
Local lReturn      := .T.
Local aErroLog 	   := {}
Local cErroLog     := ""
Local aArea			:= GetArea() 
Local i
Local x
Local cOrdem 		:= ""
Local cBanco
Local cAgencia
Local cConta
Local lSucesso 		:= .f.
Local aRet 			:= {}
Local nTaxa 		:= 0
Local nValDesc 		:= 0
Local lGeralog	   := SuperGetMv("NWL_GERLOG",,.T.)

ConOut("** INICIANDO INTEGRACAO INVOICE METHOD: PUTBXA_INV **")
dDataAnt := dDatabase 

Begin Transaction 	
dDatabase := SToD(ITENS:ITEM[1]:DATABAIXA)

For i := 1 to Len(ITENS:ITEM)
	cFornecedor  	:= ""//Padr(SubStr(ITENS:ITEM:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:ITEM:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])		
	cChave 			:= Padr(SubStr(ITENS:ITEM[i]:CHAVE,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:ITEM[i]:CHAVE)),TamSx3("E2_PREFIXO")[1]+TamSx3("E2_NUM")[1]+TamSx3("E2_PARCELA")[1]+TamSx3("E2_TIPO")[1]+TamSx3("E2_FORNECE")[1]+TamSx3("E2_LOJA")[1])
	cOrdem 			:= ITENS:ITEM[i]:ORDEM
	cBanco 			:= Padr(ITENS:ITEM[i]:BANCO,TamSx3("A6_COD")[1])  
	cAgencia 		:= Padr(ITENS:ITEM[i]:AGENCIA,TamSx3("A6_AGENCIA")[1])  
	cConta	 		:= Padr(ITENS:ITEM[i]:CONTA,TamSx3("A6_NUMCON")[1])
	cHistBaixa 		:= "BAIXA VIA NARWAL"
	nValor 			:= ITENS:ITEM[i]:VALOR
	cMotivo 		:= "DEBITO CC"
	nTaxa  			:= ITENS:ITEM[i]:TAXAMOEDA
	nValDesc 		:= ITENS:ITEM[i]:VALORDESCONTO
	
	SE2->(dbSetOrder(1)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	If !SE2->(dbSeek(xFilial("SE2") + cChave))
		cMSG := oemtoAnsi("Parcela da invoice não encontrada!")
		
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .t.
		aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
	ElseIf SE2->E2_SALDO == 0
		cMSG := oemtoAnsi("Parcela da invoice sem saldo em Aberto!")
		
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''
	ElseIf nValor > SE2->E2_SALDO 
		cMSG := oemtoAnsi("Valor a baixar é maior que o saldo em Aberto! Saldo no Protheus/Totvs: " + Str(SE2->E2_SALDO))
		
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''
	ElseIf dDataBase < SE2->E2_EMISSAO
		cMSG := oemtoAnsi("Data da Baixa nao pode ser anterior a data de emissao do titulo. Data de Emissao:" + DToc(SE2->E2_EMISSAO))
		
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''
			
	Else
		aDadosTit := {}	
		//aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2")	, Nil})
		aAdd(aDadosTit,{"E2_PREFIXO" ,SE2->E2_PREFIXO	, Nil})
		aAdd(aDadosTit,{"E2_NUM"     ,SE2->E2_NUM	 	, Nil})
		aAdd(aDadosTit,{"E2_PARCELA" ,SE2->E2_PARCELA	, Nil})
		aAdd(aDadosTit,{"E2_TIPO"    ,SE2->E2_TIPO		, Nil})
		aAdd(aDadosTit,{"E2_FORNECE" ,SE2->E2_FORNECE 	, Nil})
		aAdd(aDadosTit,{"E2_LOJA"    ,SE2->E2_LOJA		, Nil})
		
		AADD(aDadosTit, {"AUTMOTBX" 	, cMotivo			, Nil})
		AADD(aDadosTit, {"AUTBANCO" 	, cBanco 			, Nil})
		AADD(aDadosTit, {"AUTAGENCIA"   , cAgencia 			, Nil})
		AADD(aDadosTit, {"AUTCONTA"     , cConta 			, Nil})
		AADD(aDadosTit, {"AUTDTBAIXA"   , dDataBase 		, Nil}) 
		AADD(aDadosTit, {"AUTDTCREDITO" , dDataBase 		, Nil})
		AADD(aDadosTit, {"AUTHIST"      , cHistBaixa 		, Nil})
		AADD(aDadosTit, {"AUTDESCONT"   , nValDesc*nTaxa 	, Nil})
		aAdd(aDadosTit,{"AUTTXMOEDA"    ,nTaxa				, Nil})
		
		Private lAutoErrNoFile := .T.
		Private lMsHelpAuto := .T.
		Private lMsErroAuto := .F.
		
		//Chamada para Log itens da nota
		u_NWLLOG(lGeralog,19, aDadosTit)
	 			
		MsExecAuto( { |x,y,z| FINA080(x,y,z)}, aDadosTit,3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
		dDatabase := dDataAnt	
		If lMsErroAuto
			aErroLog := GetAutoGRLog()
			cErroLog := ""
				
			For x := 1 To Len(aErroLog)
				cErroLog += aErroLog[x] + Chr(13)+ Chr(10)
			Next x
				
			cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na baixa do Titulo Invoice.',cErroLog))
			
			::RETORNO:Mensagem := cErroLog
			::RETORNO:Sucesso  := .F.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			
			RestArea(aArea)	
			Return .T.
		Else
			lSucesso := .t.
			//::RETORNO:Mensagem := "Titulo baixado com sucesso!!"
			//::RETORNO:Sucesso  := .T.
			
			//aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			//::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
			//::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			aAdd(aRet,{cOrdem, "OK"})
		Endif
	Endif

Next i 

	If lSucesso
		::RETORNO:Mensagem := "Baixas efetuadas com sucesso!!"
		::RETORNO:Sucesso  := .T.
		For x := 1 to len(aRet)
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[x]:Ordem := aRet[x][1]
			::RETORNO:ItemRet[x]:Chave := aRet[x][2]		
		Next x 
		//u_NWLTCD(cOP)
	EndIf

End Transaction
RestArea(aArea)
Return .t.

WsMETHOD DEL_INV WsRECEIVE ITENS WsSEND RETORNO WsSERVICE NWL_INTEGRAINV
*************************************************************************
Local cProcesso    := ""//Self:PROCESSO
Local cParcela     := ""//Padr(Self:PARCELA,TamSx3("E2_PARCELA")[1])
Local cFornecedor  := ""//Padr(SubStr(Self:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
Local cNumero      := ""//Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
Local cOP          := ""//Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
Local lReturn      := .T.
Local aErroLog 	   := {}
Local cErroLog     := ""
Local aArea		:= GetArea() 
Local i
Local x
Local cOrdem := ""
Local lGeralog	   := SuperGetMv("NWL_GERLOG",,.T.)

ConOut("** INICIANDO INTEGRACAO INVOICE METHOD: DEL_INV **")

Begin Transaction 
	
For i := 1 to Len(ITENS:ITEM)
	cFornecedor  := ""//Padr(SubStr(ITENS:ITEM:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:ITEM:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])		
	cChave := Padr(SubStr(ITENS:ITEM[i]:CHAVE,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:ITEM[i]:CHAVE)),TamSx3("E2_PREFIXO")[1]+TamSx3("E2_NUM")[1]+TamSx3("E2_PARCELA")[1]+TamSx3("E2_TIPO")[1]+TamSx3("E2_FORNECE")[1]+TamSx3("E2_LOJA")[1])
	cOrdem := ITENS:ITEM[i]:ORDEM
	
	If Empty(cOrdem) .Or. empty(cChave)
		cMSG := oemtoAnsi("A Ordem/Chave da Parcela é Obrigatória para Excluir o titulo!")
		
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .T.
		aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
		RestArea(aArea)
		Return .T.
	EndIf

	SE2->(dbSetOrder(1)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	If !SE2->(dbSeek(xFilial("SE2") + cChave))
		cMSG := oemtoAnsi("Parcela da invoice não encontrada!")
		
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .T.
		aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
		::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
		RestArea(aArea)
		Return .T.
	Else
		aDadosTit := {}	
		aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2")	, Nil})
		aAdd(aDadosTit,{"E2_PREFIXO" ,SE2->E2_PREFIXO	, Nil})
		aAdd(aDadosTit,{"E2_NUM"     ,SE2->E2_NUM	 	, Nil})
		aAdd(aDadosTit,{"E2_PARCELA" ,SE2->E2_PARCELA	, Nil})
		aAdd(aDadosTit,{"E2_TIPO"    ,SE2->E2_TIPO		, Nil})
		aAdd(aDadosTit,{"E2_FORNECE" ,SE2->E2_FORNECE 	, Nil})
		aAdd(aDadosTit,{"E2_LOJA"    ,SE2->E2_LOJA		, Nil})
		
		Private lAutoErrNoFile := .T.
		Private lMsHelpAuto := .T.
		Private lMsErroAuto := .F.
	 			
		MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,5)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
		If lMsErroAuto
			aErroLog := GetAutoGRLog()
			cErroLog := ""
				
			For x := 1 To Len(aErroLog)
				cErroLog += aErroLog[x] + Chr(13)+ Chr(10)
			Next x
				
			cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na exclusão do Titulo Invoice.',cErroLog))
			
			::RETORNO:Mensagem := cErroLog
			::RETORNO:Sucesso  := .F.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			
			RestArea(aArea)	
			Return .T.
		Else
			::RETORNO:Mensagem := "Excluído com sucesso!!"
			::RETORNO:Sucesso  := .T.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
		Endif
	Endif

Next i 

End Transaction
RestArea(aArea)
Return .t.

WsMETHOD PUT_INV WsRECEIVE ITENS WsSEND RETORNO WsSERVICE NWL_INTEGRAINV
*************************************************************************
	Local cParcela     	:= ""//Padr(Self:PARCELA,TamSx3("E2_PARCELA")[1])
	Local cFornecedor  	:= ""
	Local cMoeda       	:= ""
	Local nValor       	:= 0
	local cNumero      	:= ""
	Local cOP          	:= "" 
	Local dVencimento  	:= ""
	
	Local cPrefixo     	:= Padr(SuperGetMv("NWL_PRFINV",,"INV"),TamSx3("E2_PREFIXO")[1])
	Local cNatureza    	:= Padr(SuperGetMv("NWL_NATINV",,""),TamSx3("E2_NATUREZ")[1])

	Local cTipo       	:= "INV" 
	Local lReturn      	:= .T.
	Local i            	:= 0
	Local x           	:= 0
	Local aErroLog 	   	:= {}
	Local cErroLog     	:= ""
	Local cMSG         	:= ""
	local aTitulos	 	:= {}
	Local lSucesso   	:= .f.
	Local cOrdem		:= ""
	Local aArea		   	:= GetArea() 
	Local aRet			:= {}
	Local nTaxa			:= 0	
	Local aTitImpM		:= {}
	Local lGeralog	   	:= SuperGetMv("NWL_GERLOG",,.T.)
	
	ConOut("** INICIANDO INTEGRACAO TIT.INVOICE METHOD: PUT_INV **")
	
	Begin Transaction 	
	For i := 1 to Len(ITENS:ITEM)
		cFornecedor  := Padr(SubStr(ITENS:ITEM[i]:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:ITEM[i]:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
		cOrdem := ITENS:ITEM[i]:ORDEM
		
		SA2->(dbSetOrder(1))
		If !SA2->(dbSeek(xFilial("SA2") + cFornecedor))
			cMSG := oemtoAnsi("Fornecedor não encontrado! FORNECEDOR=" + cFornecedor)

			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := ''
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			
			RestArea(aArea)	
			Return .T.
		Endif

		cNumero := Padr(ITENS:ITEM[i]:NUMEROTITULO,TamSx3("E2_NUM")[1]) //Padr(SubStr(ITENS:ITEM[i]:NUMEROTITULO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:ITEM[i]:NUMEROTITULO)),TamSx3("E2_NUM")[1])
		If empty(cNumero)
			cMSG := oemtoAnsi("Número do título é obrigatório para o Protheus/Totvs!")

			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := ''
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			
			RestArea(aArea)	
			Return .T.
		EndIf
		cParcela := Strzero(Val(ITENS:ITEM[i]:PARCELA),TamSx3("E2_PARCELA")[1])
		
		SE2->(dbSetOrder(6)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
		If SE2->(dbSeek(xFilial("SE2") + cFornecedor + cPrefixo + cNumero + cParcela + cTipo))
			cMSG := oemtoAnsi("Parcela de invoice já cadastrada! Número: " + cNumero)

			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := ''
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			
			RestArea(aArea)	
			Return .T.
		Endif
		
		dVencimento := Stod(ITENS:ITEM[i]:DATAVENCIMENTO)
		If empty(dVencimento)
			cMSG := oemtoAnsi("Vencimento da parcela é obrigatório para o Protheus/Totvs! Cadastre o vencimento no Narwal.")
			::RETORNO:Codigo   := '3' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := ''
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			
			RestArea(aArea)	
			Return .T.
		EndIf
		
		cOP := Padr(SubStr(ITENS:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(ITENS:PROCESSO)),TamSx3("F1_ZCODOP")[1])
		//cOP := u_NWLTCD(cOP)
		u_NwlCTd(cOP) //criando item contabil
		
		nValor := ITENS:ITEM[i]:VALOR
		cMoeda := ITENS:ITEM[i]:MOEDA
		nTaxa  := ITENS:ITEM[i]:TAXAMOEDA
		
		u_NWLLOG(lGeralog,14)
		
		aDadosTit := {}	
		aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2"), Nil})
		aAdd(aDadosTit,{"E2_PREFIXO" ,cPrefixo 		, Nil})
		aAdd(aDadosTit,{"E2_NUM"     ,cNumero	 	, Nil})
		aAdd(aDadosTit,{"E2_PARCELA" ,cParcela 		, Nil})
		aAdd(aDadosTit,{"E2_TIPO"    ,cTipo 		, Nil})
		aAdd(aDadosTit,{"E2_FORNECE" ,SA2->A2_COD 	, Nil})
		aAdd(aDadosTit,{"E2_LOJA"    ,SA2->A2_LOJA 	, Nil})
		aAdd(aDadosTit,{"E2_VALOR"   ,nValor		, Nil})
		If dVencimento < DATE()
			aAdd(aDadosTit,{"E2_EMISSAO" , dVencimento	, Nil})
			aAdd(aDadosTit,{"E2_VENCTO"  , dVencimento	, Nil})
		Else
			aAdd(aDadosTit,{"E2_EMISSAO" , DATE() 		, Nil})
			aAdd(aDadosTit,{"E2_VENCTO"  , dVencimento	, Nil})
		EndIf
		
		if !Empty(cNatureza)
			aAdd(aDadosTit,{"E2_NATUREZ" , cNatureza 	, Nil})
		Endif
		aAdd(aDadosTit,{"E2_HIST"    ,("TITULO INVOICE " + cOP ), Nil})
		aAdd(aDadosTit,{"E2_FLUXO"   ,"S" 			, Nil})
		aAdd(aDadosTit,{"E2_ZCODOP"  ,cOP			, Nil})
	    aAdd(aDadosTit,{"E2_ITEMD"   ,cOP			, Nil}) 
		aAdd(aDadosTit,{"E2_MOEDA"   ,VAL(cMoeda)	, Nil})
		aAdd(aDadosTit,{"E2_TXMOEDA" ,nTaxa			, Nil})
		aadd(aTitImpM,aDadosTit)		
		//Chamada para Log itens invoice
		u_NWLLOG(lGeralog,14, aTitImpM)			
		
		Private lAutoErrNoFile := .T.
		Private lMsHelpAuto := .T.
		Private lMsErroAuto := .F.
		
		
		If len(aDadosTit) 
			MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
					
			If lMsErroAuto
				DisarmTransaction()
				aErroLog := GetAutoGRLog()
				cErroLog := ""
						
				For x := 1 To Len(aErroLog)
					cErroLog += aErroLog[x] + Chr(13)+ Chr(10)
				Next x
						
				cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na gravação do Titulo Invoice.',cErroLog))
					
				::RETORNO:Mensagem := cErroLog
				::RETORNO:Sucesso  := .F.
				aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
				::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
				::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''
				
				RestArea(aArea)	
				Return lReturn
			Else
				lSucesso := .t.
				SE2->(dbSetOrder(6)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
				SE2->(dbSeek(xFilial("SE2") + cFornecedor + cPrefixo + cNumero + cParcela + cTipo))
				cChave := SM0->M0_CODIGO + FWCodFil() + SE2->(E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE+ E2_LOJA)		
				aAdd(aRet,{cOrdem, cChave})
				//aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
				//::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := cOrdem
				//::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := SM0->M0_CODIGO + FWCodFil() + SE2->(E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE+ E2_LOJA)		
			Endif
		Else

			::RETORNO:Mensagem := "Não há titulos para incluir!!"
			::RETORNO:Sucesso  := .F.
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Ordem := ''
			::RETORNO:ItemRet[Len(::RETORNO:ItemRet)]:Chave := ''	
			Return lReturn
		EndIf
	Next i
	End Transaction
		
	//-----------------------------------------------------------------------------------------------
	If lSucesso

		::RETORNO:Mensagem := "Inclusão efetuada com sucesso!!"
		::RETORNO:Sucesso  := .T.
		For x := 1 to len(aRet)
			aAdd(::RETORNO:ItemRet,WSClassNew("ItensRetInv"))
			::RETORNO:ItemRet[x]:Ordem := aRet[x][1]
			::RETORNO:ItemRet[x]:Chave := aRet[x][2]	
			conout("Ordem: "+ aRet[x][1])	
			conout("Chave: "+ aRet[x][2]	)
		Next x 

	EndIf
	//-----------------------------------------------------------------------------------------------	
	u_NWLLOG(lGeralog,99)
	
RestArea(aArea)		
Return lReturn

WSSTRUCT NwlInvoice
	WSData Processo as String OPTIONAL
	WSData Item    as Array Of ItemInvoice 
ENDWSSTRUCT

WSSTRUCT ItemInvoice
	WsDATA ORDEM			as String OPTIONAL
	WsDATA PARCELA			as String OPTIONAL
	WsDATA FORNECEDOR 		as String OPTIONAL
	WsDATA BANCO 			as String OPTIONAL
	WsDATA AGENCIA 			as String OPTIONAL
	WsDATA CONTA 			as String OPTIONAL
	WsDATA VALOR   			as Float  OPTIONAL
	WsDATA VALORDESCONTO    as Float  OPTIONAL
	WsDATA VALORMULTA	    as Float  OPTIONAL
	WsDATA EMISSAO 			as String OPTIONAL
	WsDATA DATABAIXA		as String OPTIONAL
	WsDATA MOTIVOBAIXA		as String OPTIONAL
	WsDATA DATAVENCIMENTO	as String OPTIONAL
	WsDATA NUMEROCONTRATO	as String OPTIONAL
	WsDATA HISTORICO		as String OPTIONAL
	WsDATA MOEDA			as String OPTIONAL
	WsDATA NUMEROTITULO		as String OPTIONAL
	WSData CHAVE   			as String OPTIONAL
	WSData TAXAMOEDA		as Float OPTIONAL
ENDWSSTRUCT

WSSTRUCT RetInv
	WSData Mensagem 		as String
	WSData Sucesso	 	    as Boolean	
	WSData ItemRet    as Array Of ItensRetInv 
ENDWSSTRUCT

WSStruct ItensRetInv   
	WSData Ordem   as String
	WSData Chave   as String
ENDWSSTRUCT

User Function NWL013TESTE()
***************************
//DUMMY
Return
#include 'totvs.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APWEBSRV.CH'
#INCLUDE "RWMAKE.CH"

WsSERVICE NWL_INTEGRARA Description "Serviço para integração de RA (Recebimento Antecipado)"

	WsDATA PROCESSO 	as String
	WsDATA PARCELA		as String
	WsDATA CLIENTE 		as String
	WsDATA BANCO 		as String OPTIONAL
	WsDATA AGENCIA 		as String OPTIONAL
	WsDATA CONTA 		as String OPTIONAL
	WsDATA VALOR   		as Float  OPTIONAL
	WsDATA RETORNO 		as String OPTIONAL

	WsMETHOD PUT_RA Description "Gera título RA do processo"
	WsMETHOD DEL_RA Description "Exclui título RA do processo"
	
ENDWsSERVICE

WsMETHOD PUT_RA WsRECEIVE PROCESSO, PARCELA, CLIENTE, BANCO, AGENCIA, CONTA, VALOR WsSEND RETORNO WsSERVICE NWL_INTEGRARA
*************************************************************************************************************************
	Local cProcesso    := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E1_NUM")[1])
	Local cParcela     := Padr(Self:PARCELA,TamSx3("E1_PARCELA")[1])
	Local cCliente     := Padr(SubStr(Self:CLIENTE,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:CLIENTE)),TamSx3("A1_COD")[1] + TamSx3("A1_LOJA")[1])
	Local cBanco       := Self:BANCO
	Local cAgencia     := Self:AGENCIA
	Local cConta       := Self:CONTA
	Local nValor       := Self:VALOR
	Local cNumero      := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E1_NUM")[1])
	Local cPrefixo     := Padr(SuperGetMv("NWL_PRFRA",,"NWL"),TamSx3("E1_PREFIXO")[1])
	Local cNatureza    := Padr(SuperGetMv("NWL_NATRA",,""),TamSx3("E1_NATUREZ")[1])
	Local cTipo        := "RA"
	Local lReturn      := .T.
	Local i            := 0
	Local aErroLog 	   := {}
	Local cErroLog     := ""
		
	ConOut("** INICIANDO INTEGRACAO RA METHOD: PUT_RA **")

	SA1->(dbSetOrder(1))
	If !SA1->(dbSeek(xFilial("SA1") + cCLIENTE))
		::RETORNO := oemtoAnsi("CLIENTE não encontrado! CLIENTE=" + cCLIENTE)
		lReturn := .F.
		SetSoapFault(oemtoAnsi("Atenção"),::RETORNO)
		Return lReturn
	Endif

	SE1->(dbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_PARCELA+E1_TIPO
	If SE1->(dbSeek(xFilial("SE1") + cPrefixo + cNumero + cParcela + cTipo))
		::RETORNO := oemtoAnsi("Parcela numerário já cadastrada!")
		lReturn := .F.
		SetSoapFault(oemtoAnsi("Atenção"),::RETORNO)
		Return lReturn
	Endif
	
	aDadosTit := {}	
	aAdd(aDadosTit,{"E1_FILIAL"  ,xFilial("SE1"), Nil})
	aAdd(aDadosTit,{"E1_PREFIXO" ,cPrefixo 		, Nil})
	aAdd(aDadosTit,{"E1_NUM"     ,cNumero	 	, Nil})
	aAdd(aDadosTit,{"E1_PARCELA" ,cParcela 		, Nil})
	aAdd(aDadosTit,{"E1_TIPO"    ,cTipo 		, Nil})
	aAdd(aDadosTit,{"E1_CLIENTE" ,SA1->A1_COD 	, Nil})
	aAdd(aDadosTit,{"E1_LOJA"    ,SA1->A1_LOJA 	, Nil})
	aAdd(aDadosTit,{"E1_VALOR"   ,nValor		, Nil})
	aAdd(aDadosTit,{"E1_EMISSAO" , DATE() 		, Nil})
	aAdd(aDadosTit,{"E1_VENCTO"  , DATE() 		, Nil})
	aAdd(aDadosTit,{"E1_VENCREA" , DATE() 		, Nil})
	if !Empty(cNatureza)
		aAdd(aDadosTit,{"E1_NATUREZ" , cNatureza 	, Nil})
	Endif
	aAdd(aDadosTit,{"E1_HIST"    ,("RA PROCESSO IMPORTACAO " + cProcesso ), Nil})
	aAdd(aDadosTit,{"E1_FLUXO"   ,"S" 			, Nil})
	aAdd(aDadosTit,{"E1_ZCODOP"  ,cProcesso		, Nil})
	aAdd(aDadosTit,{"CBCOAUTO"   ,cBanco		, Nil})
	aAdd(aDadosTit,{"CAGEAUTO"   ,cAgencia		, Nil})
	aAdd(aDadosTit,{"CCTAAUTO"   ,cConta		, Nil})
	
	Private lAutoErrNoFile := .T.
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.
 	
 	Begin Transaction 			
		MsExecAuto( { |x,y| FINA040(x,y)}, aDadosTit,3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
		If lMsErroAuto
			aErroLog := GetAutoGRLog()
			cErroLog := ""
				
			For i := 1 To Len(aErroLog)
				cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
			Next i
				
			cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na gravação do Numerário.',cErroLog))
			
			::RETORNO := cErroLog
			SetSoapFault(oemtoAnsi("Atenção"),::RETORNO)
		Else
			::RETORNO := "OK"
		Endif
	End Transaction
	
Return .T.

WsMETHOD DEL_RA WsRECEIVE PROCESSO, PARCELA, CLIENTE WsSEND RETORNO WsSERVICE NWL_INTEGRARA
*******************************************************************************************
	Local cProcesso    := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E1_NUM")[1])
	Local cParcela     := Padr(Self:PARCELA,TamSx3("E1_PARCELA")[1])
	Local cCliente     := Padr(SubStr(Self:CLIENTE,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:CLIENTE)),TamSx3("A1_COD")[1] + TamSx3("A1_LOJA")[1])
	Local cNumero      := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E1_NUM")[1])
	Local cPrefixo     := Padr(SuperGetMv("NWL_PRFRA",,"NWL"),TamSx3("E1_PREFIXO")[1])
	Local cNatureza    := Padr(SuperGetMv("NWL_NATRA",,""),TamSx3("E1_NATUREZ")[1])
	Local cTipo        := "RA"
	Local lReturn      := .T.
	Local aErroLog 	   := {}
	Local cErroLog     := ""
		
	ConOut("** INICIANDO INTEGRACAO RA METHOD: DEL_RA **")

	SA1->(dbSetOrder(1))
	If !SA1->(dbSeek(xFilial("SA1") + cCLIENTE))
		::RETORNO := oemtoAnsi("CLIENTE não encontrado! CLIENTE=" + cCLIENTE)
		lReturn := .F.
		SetSoapFault(oemtoAnsi("Atenção"),::RETORNO)
		Return lReturn
	Endif

	SE1->(dbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If !SE1->(dbSeek(xFilial("SE1") + cPrefixo + cNumero + cParcela + cTipo))
		::RETORNO := oemtoAnsi("Parcela RA não encontrada!")
		lReturn := .F.
		SetSoapFault(oemtoAnsi("Atenção"),::RETORNO)
		Return lReturn
	Endif
	
	aDadosTit := {}	
	aAdd(aDadosTit,{"E1_FILIAL"  ,xFilial("SE1")	, Nil})
	aAdd(aDadosTit,{"E1_PREFIXO" ,SE1->E1_PREFIXO	, Nil})
	aAdd(aDadosTit,{"E1_NUM"     ,SE1->E1_NUM	 	, Nil})
	aAdd(aDadosTit,{"E1_PARCELA" ,SE1->E1_PARCELA	, Nil})
	aAdd(aDadosTit,{"E1_TIPO"    ,SE1->E1_TIPO		, Nil})
	aAdd(aDadosTit,{"E1_CLIENTE" ,SE1->E1_CLIENTE	, Nil})
	aAdd(aDadosTit,{"E1_LOJA"    ,SE1->E1_LOJA		, Nil})
	
	Private lAutoErrNoFile := .T.
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.
 	
 	Begin Transaction 		
		MsExecAuto( { |x,y| FINA040(x,y)}, aDadosTit,5)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
		If lMsErroAuto
			aErroLog := GetAutoGRLog()
			cErroLog := ""
				
			For i := 1 To Len(aErroLog)
				cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
			Next i
				
			cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na exclusão do RA.',cErroLog))
			
			::RETORNO := cErroLog
			SetSoapFault(oemtoAnsi("Atenção"),::RETORNO)
		Else
			::RETORNO := "OK"
		Endif
	End Transaction
Return .T.

User Function NWL004TESTE()
***************************

Return
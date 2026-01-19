#include 'totvs.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APWEBSRV.CH'
#INCLUDE "RWMAKE.CH"

WsSERVICE NWL_INTEGRAPR Description "Serviço para integração de Titulo Provisorio"  NAMESPACE "http://integracao.totvs.com.br/NWL_INTEGRAPR"

	WsDATA PROCESSO 		as String
	WsDATA PARCELA			as String
	WsDATA FORNECEDOR 		as String
	WsDATA NUMINVOICE  	 	as String OPTIONAL
	WsDATA BANCO 			as String OPTIONAL
	WsDATA AGENCIA 			as String OPTIONAL
	WsDATA CONTA 			as String OPTIONAL
	WsDATA MOEDA 			as String OPTIONAL
	WsDATA VALOR   			as Float  OPTIONAL
	WsDATA OBSERVACAO		as String OPTIONAL
	WsDATA VENCIMENTO  	 	as String
	WsDATA RETORNO 			as RetPR

	WsMETHOD PUT_PR Description "Gera título Provisorio PR"
	WsMETHOD DEL_PR Description "Exclui título Provisorio PR"
	
ENDWsSERVICE

WsMETHOD PUT_PR WsRECEIVE PROCESSO, PARCELA, FORNECEDOR, NUMINVOICE, BANCO, AGENCIA, CONTA, MOEDA, VALOR, VENCIMENTO, OBSERVACAO WsSEND RETORNO WsSERVICE NWL_INTEGRAPR
***********************************************************************************************************************************************************************
	Local cProcesso    := Self:PROCESSO
	Local cParcela     := ""
	Local cFornecedor  := ""
	Local cBanco       := Self:BANCO
	Local cAgencia     := Self:AGENCIA
	Local cConta       := Self:CONTA
	Local cMoeda       := Self:MOEDA
	Local nValor       := Self:VALOR
	Local cNumero      := ""
	Local cOP          := ""
	Local dVencimento  := Stod(Self:VENCIMENTO)
	Local cObs		   := Alltrim(self:OBSERVACAO)
		
	Local cPrefixo     := ""
	Local cNatureza    := ""

	Local cTipo        := "PR" //"PA"
	Local lReturn      := .T.
	Local i            := 0
	Local aErroLog 	   := {}
	Local cErroLog     := ""
	Local cMSG         := ""
	
	Local aDadosCTD    := {}
	Local aArea		   := GetArea() 
	Local cInvoice     := ""
	Local cEmp		   := Substr(Self:PROCESSO,1,2)
	Local cFil		   := Substr(Self:PROCESSO,3,2)
	
	ConOut("** INICIANDO INTEGRACAO TIT.PROVISORIO METHOD: PUT_PR **")
	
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
	
	If Len(Alltrim(Self:NUMINVOICE)) > TamSx3("E2_NUM")[1]
		cInvoice :=  Padr( SubStr( Alltrim(Self:NUMINVOICE) , Len(Alltrim(Self:NUMINVOICE)) - TamSx3("E2_NUM")[1] + 1, Len(Alltrim(Self:NUMINVOICE)) ) ,TamSx3("E2_NUM")[1]) 
	Else
		cInvoice := Padr( Alltrim(Self:NUMINVOICE) , TamSx3("E2_NUM")[1] )
	EndIf
		
	cNumero := cInvoice
	
	cParcela     := Padr(Self:PARCELA,TamSx3("E2_PARCELA")[1])
	cFornecedor  := Padr(SubStr(Self:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
	cNumero      := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
	cOP          := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
	cPrefixo     := Padr(SuperGetMv("NWL_PRFPR",,"INV"),TamSx3("E2_PREFIXO")[1])
	cNatureza    := Padr(SuperGetMv("NWL_NATPR",,""),TamSx3("E2_NATUREZ")[1])
	
	SA2->(dbSetOrder(1))
	If !SA2->(dbSeek(xFilial("SA2") + cFornecedor))
		cMSG := oemtoAnsi("Fornecedor não encontrado! FORNECEDOR=" + cFornecedor)
		
		::RETORNO:Codigo   := '1' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		
		RestArea(aArea)	
		Return .T.
	Endif

	SE2->(dbSetOrder(6)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	If SE2->(dbSeek(xFilial("SE2") + cFornecedor + cPrefixo + cNumero + cParcela + cTipo))
		cMSG := oemtoAnsi("Parcela numerário já cadastrada!")
		
		::RETORNO:Codigo   := '2' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		
		RestArea(aArea)	
		Return .T.
	Endif
	
	aDadosTit := {}	
	aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2"), Nil})
	aAdd(aDadosTit,{"E2_PREFIXO" ,cPrefixo 		, Nil})
	aAdd(aDadosTit,{"E2_NUM"     ,cNumero	 	, Nil})
	aAdd(aDadosTit,{"E2_PARCELA" ,cParcela 		, Nil})
	aAdd(aDadosTit,{"E2_TIPO"    ,cTipo 		, Nil})
	aAdd(aDadosTit,{"E2_FORNECE" ,SA2->A2_COD 	, Nil})
	aAdd(aDadosTit,{"E2_LOJA"    ,SA2->A2_LOJA 	, Nil})
	aAdd(aDadosTit,{"E2_VALOR"   ,nValor		, Nil})
	aAdd(aDadosTit,{"E2_EMISSAO" ,DATE() 		, Nil})
	aAdd(aDadosTit,{"E2_VENCTO"  ,dVencimento	, Nil})
	//aAdd(aDadosTit,{"E2_VENCREA" , DATE() 		, Nil})
	if !Empty(cNatureza)
		aAdd(aDadosTit,{"E2_NATUREZ" , cNatureza 	, Nil})
	Endif
	aAdd(aDadosTit,{"E2_HIST"    ,IIF(!Empty(cObs),cObs,"TITULO PROVISORIO " + cProcesso ), Nil})
	//aAdd(aDadosTit,{"E2_HIST"    ,("TITULO PROVISORIO " + cProcesso ), Nil})
	aAdd(aDadosTit,{"E2_FLUXO"   ,"S" 			, Nil})
	aAdd(aDadosTit,{"E2_ZCODOP"  ,cOP			, Nil})
	aAdd(aDadosTit,{"E2_MOEDA"   ,VAL(cMoeda)	, Nil})
	aAdd(aDadosTit,{"AUTBANCO"   ,cBanco		, Nil})
	aAdd(aDadosTit,{"AUTAGENCIA" ,cAgencia		, Nil})
	aAdd(aDadosTit,{"AUTCONTA"   ,cConta		, Nil})
		
	Private lAutoErrNoFile := .T.
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.
	
	//Chamada para Log itens da nota
	u_NWLLOG(lGeralog,14, aTitulos)
 	
 	Begin Transaction 		
	MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
		If lMsErroAuto
			DisarmTransaction()
			aErroLog := GetAutoGRLog()
			cErroLog := ""
				
			For i := 1 To Len(aErroLog)
				cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
			Next i
				
			cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na gravação do Titulo Provisorio.',cErroLog))
			
			::RETORNO:Codigo   := '3' 
			::RETORNO:Mensagem := cErroLog
			::RETORNO:Sucesso  := .F.
			
			RestArea(aArea)	
		Else
			cMSG := "OK"
			
			//-----------------------------------------------------------------------------------------------
			//Cadastrar Item Contábil Somente se não estiver cadastrado
			CTD->(dbSetOrder( 1 ) )
			IF !CTD->(DbSeek( xFilial("CTD") + cOP ))
				
				aDadosCTD:= {{"CTD_FILIAL" , xFilial("CTD")	   , Nil},;
							 {"CTD_ITEM"   , cOP	           , Nil},;
				             {"CTD_CLASSE" , "2"			   , Nil},;
							 {"CTD_DESC01" , "IMPORTACAO - " + cOP, Nil},;
							 {"CTD_BLOQ"   , "2"			   , Nil},;
							 {"CTD_DTEXIS" , CTOD("01/01/01")  , Nil},;
							 {"CTD_ITLP"   , cOP	           , Nil}}
				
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
					RestArea(aArea)	
				EndIf
			Endif
			//-----------------------------------------------------------------------------------------------	
		
			::RETORNO:Codigo   := '4' 
			::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .T.

		Endif
	End Transaction
	
RestArea(aArea)		

Return lReturn

WsMETHOD DEL_PR WsRECEIVE PROCESSO, PARCELA, FORNECEDOR, NUMINVOICE WsSEND RETORNO WsSERVICE NWL_INTEGRAPR
************************************************************************************************************
	Local cProcesso    := Self:PROCESSO
	Local cParcela     := ""
	Local cFornecedor  := ""
	Local cNumero      := ""
	Local cOP          := ""
	
	Local cPrefixo     := ""
	Local cNatureza    := ""

	Local cTipo        := ""
	Local lReturn      := .T.
	Local aErroLog 	   := {}
	Local cErroLog     := ""
	Local aArea		:= GetArea() 
	Local cInvoice     := ""
	Local cEmp		   := Substr(Self:PROCESSO,1,2)
	Local cFil		   := Substr(Self:PROCESSO,3,2)
		
	ConOut("** INICIANDO INTEGRACAO NUMERARIO METHOD: DEL_PR **")
	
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

	cParcela     := Padr(Self:PARCELA,TamSx3("E2_PARCELA")[1])
	cFornecedor  := Padr(SubStr(Self:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
	cNumero      := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
	cOP          := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
	cPrefixo     := Padr(SuperGetMv("NWL_PRFPR",,"INV"),TamSx3("E2_PREFIXO")[1])
	cNatureza    := Padr(SuperGetMv("NWL_NATPR",,""),TamSx3("E2_NATUREZ")[1])
	cTipo        := Padr("PR",TamSx3("E2_TIPO")[1])
	
	If Len(Alltrim(Self:NUMINVOICE)) > TamSx3("E2_NUM")[1]
		cInvoice :=  Padr( SubStr( Alltrim(Self:NUMINVOICE) , Len(Alltrim(Self:NUMINVOICE)) - TamSx3("E2_NUM")[1] + 1, Len(Alltrim(Self:NUMINVOICE)) ) ,TamSx3("E2_NUM")[1]) 
	Else
		cInvoice := Padr( Alltrim(Self:NUMINVOICE) , TamSx3("E2_NUM")[1] )
	EndIf
	
	//Para o Titulo Provisório, 
	//o numero do titulo será o numero da Invoice 
	cNumero := cInvoice
	//-----------------
	SA2->(dbSetOrder(1))
	If !SA2->(dbSeek(xFilial("SA2") + cFornecedor))
		cMSG := oemtoAnsi("Fornecedor não encontrado! FORNECEDOR=" + cFornecedor)
		
		::RETORNO:Codigo   := '1' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		
		RestArea(aArea)	
		Return .T.
	Endif

	SE2->(dbSetOrder(1)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	If !SE2->(dbSeek(xFilial("SE2") + cPrefixo + cNumero + cParcela + cTipo + cFornecedor))
		cMSG := oemtoAnsi("Parcela numerário não encontrada!")
		
		::RETORNO:Codigo   := '2' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		
		RestArea(aArea)		
		Return .T.
	Endif
	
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
		DisarmTransaction()
		aErroLog := GetAutoGRLog()
		cErroLog := ""
			
		For i := 1 To Len(aErroLog)
			cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
		Next i
			
		cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na exclusão do Titulo Provisorio.',cErroLog))
		
		::RETORNO:Codigo   := '3' 
		::RETORNO:Mensagem := cErroLog
		::RETORNO:Sucesso  := .F.
		
		RestArea(aArea)	
		Return .T.
	Else
		::RETORNO:Codigo   := '4' 
		::RETORNO:Mensagem := "OK"
		::RETORNO:Sucesso  := .T.
	Endif
	
RestArea(aArea)	
Return lReturn

WSSTRUCT RetPR
	WSData Codigo   		as String
	WSData Mensagem 		as String
	WSData Sucesso	 	    as Boolean	
ENDWSSTRUCT

User Function NWL008TESTE()
***************************
Local lInclui := .F.
RpcSetType(3)
RpcSetEnv("01","01","","","FIN")

//oWSApt := NWL_INTEGRAPR():New()
//oWSApt:cPROCESSO	:= "0101008165"
//oWSApt:cPARCELA		:= "1"
//oWSApt:cFORNECEDOR	:= "0101EX00075    0000"
//if lInclui
//	oWSApt:cBANCO   	:= "001"
//	oWSApt:cAGENCIA   	:= "3422"
//	oWSApt:cCONTA   	:= "00000123"
//	oWSApt:cMOEDA		:= "2"
//	oWSApt:nVALOR       := 394.33
//	xRet := oWSApt:PUT_PR()
////Else
////	xRet := oWSApt:DEL_NUMERARIO()
//Endif
//  
//if !xRet
//	ConOut("ERRO WS: " + GetWSCError(3))	
//Endif

Return

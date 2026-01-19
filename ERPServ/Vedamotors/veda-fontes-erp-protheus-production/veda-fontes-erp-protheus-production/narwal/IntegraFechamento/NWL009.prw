#include 'totvs.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APWEBSRV.CH'
#INCLUDE "RWMAKE.CH"

WsSERVICE NWL_INTEGRAFECHFIN Description "Serviço para integração de Fechamento Financeiro"  NAMESPACE "http://integracao.totvs.com.br/NWL_INTEGRAFECHFIN"
	WsDATA PROCESSO 	as String
	WsDATA PARCELA		as String
	WsDATA FORNECEDOR 	as String
	WsDATA COURIER 		as String OPTIONAL
	WsDATA FATURA 		as String OPTIONAL
	WsDATA BANCO 		as String OPTIONAL
	WsDATA AGENCIA 		as String OPTIONAL
	WsDATA CONTA 		as String OPTIONAL
	WsDATA VALOR   		as Float  OPTIONAL
	WsDATA EMISSAO 		as String OPTIONAL
	WsDATA VENCTO 		as String OPTIONAL
	WsDATA RETORNO 		as RetWSF

	WsMETHOD PUT_FECHFIN Description "Gera título Fechamento Financeiro"
	WsMETHOD DEL_FECHFIN Description "Exclui título Fechamento Financeiro"
	
ENDWsSERVICE

WsMETHOD PUT_FECHFIN WsRECEIVE COURIER, PROCESSO, PARCELA, FORNECEDOR, BANCO, AGENCIA, CONTA, VALOR, EMISSAO, VENCTO, FATURA WsSEND RETORNO WsSERVICE NWL_INTEGRAFECHFIN
****************************************************************************************************************************************************************
	Local cProcesso    := Self:PROCESSO
	Local cParcela     := cValtoChar(Strzero(Val(Self:PARCELA),TamSx3("E2_PARCELA")[1]))
	Local cFornecedor  := Padr(SubStr(Self:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
	Local cCourier	   := Self:COURIER
	Local cBanco       := Self:BANCO
	Local cAgencia     := Self:AGENCIA
	Local cConta       := Self:CONTA
	Local nValor       := Self:VALOR
	Local cEmissao     := SToD(SubStr(Self:EMISSAO,1,10))
	Local cVencto      := SToD(SubStr(Self:VENCTO,1,10))
	
	Local cNumero      := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
	Local cFatura	   := Padr(Self:FATURA,TamSx3("E2_NUM")[1])
	Local cPrefixo     := Padr(SuperGetMv("NWL_PRFFCN",,"NUM"),TamSx3("E2_PREFIXO")[1])
	Local cNatureza    := Padr(SuperGetMv("NWL_NATFCN",,"1102059"),TamSx3("E2_NATUREZ")[1])
	Local cTipo        := Padr("FCH",TamSx3("E2_TIPO")[1]) 
	Local lReturn      := .T.
	Local i            := 0
	Local aErroLog 	   := {}
	Local cErroLog     := ""
	Local cMSG         := ""
	Local dDataAnt	   := ""
	Local lGeralog	   := SuperGetMv("NWL_GERLOG",,.T.)
	Local dGeralog	   := SuperGetMv("NWL_GERLOG",,.T.)
	Local aDadosCTD    := {}
	Local aArea		:= GetArea() 
		
	ConOut("** INICIANDO INTEGRACAO FECHAMENTO FINANCEIRO METHOD: PUT_FECHFIN **")

	SA2->(dbSetOrder(1))
	If !SA2->(dbSeek(xFilial("SA2") + cFornecedor))
		cMSG := oemtoAnsi("Fornecedor não encontrado! FORNECEDOR=" + cFornecedor)
		
		::RETORNO:Codigo   := '1' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		RestArea(aArea)	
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
	
	If !Empty(cFatura) 
		aAdd(aDadosTit,{"E2_NUM"     ,cFatura	 	, Nil})
	Else
		aAdd(aDadosTit,{"E2_NUM"     ,cNumero	 	, Nil})
	Endif
	
	aAdd(aDadosTit,{"E2_PARCELA" ,cParcela 		, Nil})
	aAdd(aDadosTit,{"E2_TIPO"    ,cTipo 		, Nil})
	aAdd(aDadosTit,{"E2_FORNECE" ,SA2->A2_COD 	, Nil})
	aAdd(aDadosTit,{"E2_LOJA"    ,SA2->A2_LOJA 	, Nil})
	aAdd(aDadosTit,{"E2_VALOR"   ,nValor		, Nil})
	aAdd(aDadosTit,{"E2_DIRF"   ,"2"			, Nil})

	aAdd(aDadosTit,{"E2_EMISSAO" , cEmissao	, ".T."})
	aAdd(aDadosTit,{"E2_VENCTO"  , cVencto	, ".T."})
	aAdd(aDadosTit,{"E2_VENCREA" , cVencto	, ".T."})
	aAdd(aDadosTit,{"E2_EMIS1" 	 , cVencto	, ".T."})

	if !Empty(cNatureza)
		If cCourier == "S"
			aAdd(aDadosTit,{"E2_NATUREZ" , "320320" 	, Nil})
		Else
			aAdd(aDadosTit,{"E2_NATUREZ" , cNatureza 	, Nil})
		EndIf
	Endif
	aAdd(aDadosTit,{"E2_HIST"    ,("FCH FORNEC - " + Alltrim(SA2->A2_NREDUZ) + " " + Substr(cProcesso,5,len(Alltrim(cProcesso)) )), Nil})
	aAdd(aDadosTit,{"E2_FLUXO"   ,"N" 			, Nil})
	aAdd(aDadosTit,{"E2_ZCODOP"  ,cNumero		, Nil})
	aAdd(aDadosTit,{"AUTBANCO"   ,cBanco		, Nil})
	aAdd(aDadosTit,{"AUTAGENCIA" ,cAgencia		, Nil})
	aAdd(aDadosTit,{"AUTCONTA"   ,cConta		, Nil})
	
	u_NWLLOG(lGeralog, 17, aDadosTit)
	
	Private lAutoErrNoFile := .T.
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.
 	
 	dDataAnt := dDatabase 
  	
 	Begin Transaction
 		dDatabase := cEmissao
 		
		If GetMv("MV_DATAFIN") > DDATABASE     
		  	cMSG := "Não são permitidas movimentações financeiras com datas menores que a data"+;
		  			"limite de movimentações no Financeiro."+ ENTER + "Solução: Verificar parametro MV_DATAFIN"+;
		  			"Favor solicitar reabertura ou lançar com data posterior a " + GetMv("MV_DATAFIN")
		  	::RETORNO:Codigo   := '2' 
		    ::RETORNO:Mensagem := cMSG
			::RETORNO:Sucesso  := .F.	
			RestArea(aArea)	
			Return .T.
		EndIf
   
 		MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
 		dDatabase := dDataAnt
	
	If lMsErroAuto
		DisarmTransaction()
		aErroLog := GetAutoGRLog()
		cErroLog := ""
			
		For i := 1 To Len(aErroLog)
			cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
		Next i
			
		cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na gravação do Fechamento Financeiro.',cErroLog))
		
		::RETORNO:Codigo   := '3' 
		::RETORNO:Mensagem := cErroLog
		::RETORNO:Sucesso  := .F.
		RestArea(aArea)	
	Else
		//alterando o CAMPO E2_EMIS1, na p12 ele não acatava o que era mandado no array
		SE2->(dbSetOrder(6)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
		If SE2->(dbSeek(xFilial("SE2") + cFornecedor + cPrefixo + cNumero + cParcela + cTipo))
			RECLOCK("SE2",.F.)
			SE2->E2_EMIS1 := cVencto
			SE2->(Msunlock())
		Endif
	
		cMSG := "OK"
		
		//-----------------------------------------------------------------------------------------------
		//Cadastrar Item Contábil Somente se não estiver cadastrado
		CTD->(dbSetOrder( 1 ) )
		IF !CTD->(DbSeek( xFilial("CTD") + cNumero ))
			
			aDadosCTD:= {{"CTD_FILIAL" , xFilial("CTD")	   , Nil},;
						 {"CTD_ITEM"   , cNumero           , Nil},;
			             {"CTD_CLASSE" , "2"			   , Nil},;
						 {"CTD_DESC01" , "IMPORTACAO - " + cNumero, Nil},;
						 {"CTD_BLOQ"   , "2"			   , Nil},;
						 {"CTD_DTEXIS" , CTOD("01/01/01")  , Nil},;
						 {"CTD_ITLP"   , cNumero           , Nil}}
			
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
				Return .T.
			EndIf
		Endif
		//-----------------------------------------------------------------------------------------------
		u_NWLLOG(lGeralog, 99)
		::RETORNO:Codigo   := '4' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .T.
	Endif
	End Transaction
RestArea(aArea)	
Return .T.

WsMETHOD DEL_FECHFIN WsRECEIVE PROCESSO, PARCELA, FORNECEDOR WsSEND RETORNO WsSERVICE NWL_INTEGRAFECHFIN
************************************************************************************************************
	Local cProcesso    := Self:PROCESSO
	Local cParcela     := cValtoChar(Strzero(Val(Self:PARCELA),TamSx3("E2_PARCELA")[1]))
	Local cFornecedor  := Padr(SubStr(Self:FORNECEDOR,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:FORNECEDOR)),TamSx3("A2_COD")[1] + TamSx3("A2_LOJA")[1])
	Local cNumero      := Padr(SubStr(Self:PROCESSO,Len(cEmpAnt) + Len(cFilAnt)+1,Len(Self:PROCESSO)),TamSx3("E2_NUM")[1])
	Local cPrefixo     := Padr(SuperGetMv("NWL_PRFFCN",,"FCH"),TamSx3("E2_PREFIXO")[1])
	Local cNatureza    := Padr(SuperGetMv("NWL_NATFCN",,"1102059"),TamSx3("E2_NATUREZ")[1])
	Local cTipo        := Padr("FCH",TamSx3("E2_TIPO")[1])
	Local lReturn      := .T.
	Local aErroLog 	   := {}
	Local cErroLog     := ""
	Local aArea		:= GetArea() 
	Local lGeralog	   := SuperGetMv("NWL_GERLOG",,.F.)
	
	ConOut("** INICIANDO INTEGRACAO FECHAMENTO FINANCEIRO METHOD: DEL_FECHFIN **")
	
	u_NWLLOG(lGeralog, 98,,cFornecedor,"Fornecedor = cFornecedor: ")
	
	SA2->(dbSetOrder(1))
	If !SA2->(dbSeek(xFilial("SA2") + cFornecedor))
		cMSG := oemtoAnsi("Fornecedor não encontrado! FORNECEDOR=" + cFornecedor)
		
		::RETORNO:Codigo   := '1' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .F.
		
		RestArea(aArea)	
		Return .T.
	Endif
    
    u_NWLLOG(lGeralog, 98,,cPrefixo,"Prefixo = cPrefixo: ")
    u_NWLLOG(lGeralog, 98,,cNumero,"Numero = cNumero: ")
    u_NWLLOG(lGeralog, 98,,cParcela,"Parcela = cParcela: ")
    u_NWLLOG(lGeralog, 98,,cTipo,"Tipo = cTipo: ")
    u_NWLLOG(lGeralog, 98,,cFornecedor,"Fornecedor = cFornecedor: ")
	
	SE2->(dbSetOrder(1)) 
	If !SE2->(dbSeek(xFilial("SE2") + cPrefixo + cNumero + cParcela + cTipo + cFornecedor))
		cMSG := oemtoAnsi("Parcela numerário não encontrada!")
		
		::RETORNO:Codigo   := '2' 
		::RETORNO:Mensagem := cMSG
		::RETORNO:Sucesso  := .T.
		
		RestArea(aArea)	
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
 	
 	Begin Transaction 
 			
		MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,5)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
		If lMsErroAuto
			DisarmTransaction()
			aErroLog := GetAutoGRLog()
			cErroLog := ""
				
			For i := 1 To Len(aErroLog)
				cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
			Next i
				
			cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na exclusão do Fechamento Financeiro.',cErroLog))
			
			::RETORNO:Codigo   := '3' 
			::RETORNO:Mensagem := cErroLog
			::RETORNO:Sucesso  := .F.
			RestArea(aArea)	
			Return .T.
		Else
			u_NWLLOG(lGeralog, 99)
			
			::RETORNO:Codigo   := '4' 
			::RETORNO:Mensagem := "OK"
			::RETORNO:Sucesso  := .T.
	
		Endif
	End Transaction
	
RestArea(aArea)		
Return .T.

WSSTRUCT RetWSF
	WSData Codigo   		as String
	WSData Mensagem 		as String
	WSData Sucesso	 	    as Boolean	
ENDWSSTRUCT

User Function NWL009TESTE()
***************************
Local lInclui := .F.
RpcSetType(3)
RpcSetEnv("01","01","","","FIN")

//oWSApt := WSNWL_INTEGRANUMERARIO():New()
//oWSApt:cPROCESSO	:= "0101123456"
//oWSApt:cPARCELA		:= "21"
//oWSApt:cFORNECEDOR	:= "010153113791   0012"
//if lInclui
//	oWSApt:cBANCO   	:= "341"
//	oWSApt:cAGENCIA   	:= "7776 "
//	oWSApt:cCONTA   	:= "044799    "
//	oWSApt:nVALOR       := 1001
//	xRet := oWSApt:PUT_NUMERARIO()
//Else
//	xRet := oWSApt:DEL_NUMERARIO()
//Endif
//  
//if !xRet
//	ConOut("ERRO WS: " + GetWSCError(3))	
//Endif

Return
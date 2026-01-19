#Include "Totvs.ch"


//isincallstack("FINA200") 

User Function F200TIT()
	Local aAreaAtu:=GetArea()
	Local aAreaSE1:=GetArea()
	Local aDadosTit
	Local cMensagem


	If AllTrim(SE1->E1_PREFIXO)=="PRE" .And. (SE1->E1_BAIXA)==dBaixa .and. SEB->EB_OCORR $ "06"
		aDadosTit:={cEmpAnt, cFilAnt}
		AAdd(aDadosTit,SE1->(Recno()))
		AAdd(aDadosTit,cBanco)
		AAdd(aDadosTit,cAgencia)
		AAdd(aDadosTit,cConta)
		AAdd(aDadosTit,.T.)

		 //cMensagem:= Startjob("U_GERASE1" ,GetEnvServer(),.T.,aDadosTit )
		cMensagem:= U_GERASE1(aDadosTit)

		If !Empty(cMensagem)
			Help(Nil, Nil, ProcName( 0 ), Nil, "Erro ao gerar o titulo RA"+CRLF+cMensagem, 1, 0, Nil, Nil, Nil, Nil, Nil, { "" })
		EndIf

	Endif
	RestArea(aAreaSE1)
	RestArea(aAreaAtu)

Return

User Function GERASE1(aDados)
	Local cEmpAtu   := aDados[1]
	Local cFilAtu   := aDados[2]
	Local nRecnoSE1 := aDados[3]
	Local aFina040  := {}
	Local cPrefixo
	Local cTipoTit
	// Local cParcela
	Local cNatureza
	Local cMensagem
	Local dDataAtu  := dDataBase
	Local cBanco
	Local cAgencia
	Local cConta
	Local dDtAux	:= CTOD('')

	cBanco     := SE1->E1_PORTADO
	cAgencia   := SE1->E1_AGEDEP
	cConta     := SE1->E1_CONTA
	nVlrAcresc := SE1->E1_ACRESC

/*
	If aDados[7]
		RpcClearEnv()
		RpcSetType(2)
		RpcSetEnv(cEmpAtu,cFilAtu)
	Else
		BancoRA(@cBanco,@cAgencia,@cConta )
	EndIf

TROQUEI A REGRA DESSE IF (ACIMA) PELA REGRA ABAIXO
QUANDO A BAIXA É POR RETORNO CNAB NÃO TEM QUE APARECER A TELA DE SELEÇÃO DE BANCO
*/


	//Quando vem do PE SACI008 (baixa manual o parametro vem .F. e entra aqui com .T. - negando)
	//Quando vem do PE F200TIT (baixa automatica o parametro vem .T. e entra aqui com .F. não carregando a tela)
	If !(aDados[7]) 
		BancoRA(@cBanco,@cAgencia,@cConta )
	EndIf


	cPrefixo  := "PRE"
	cTipoTit  := "RA"

	cNatureza := GetMv("GR_NAT_RA",,SE1->E1_NATUREZ)


	SE1->(DbGoTo(nRecnoSE1 ))

	dDtAux := GetDtBx(SE1->E1_FILIAL, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_TIPO, SE1->E1_PARCELA, SE1->E1_CLIENTE, SE1->E1_LOJA)
	
	If Empty(dDtAux)
		dDataBase:=SE1->E1_BAIXA
	Else
		dDataBase:=dDtAux
	Endif


	//Atualiza a filial posicionada 
	cFilAnt := SE1->E1_FILIAL
	aadd(aFina040, {"E1_PREFIXO", cPrefixo       , Nil}) 
	aadd(aFina040, {"E1_TIPO"   , cTipoTit       , Nil})
	aadd(aFina040, {"E1_NATUREZ", cNatureza      , Nil})

	aadd(aFina040, {"E1_FILIAL" , SE1->E1_FILIAL , Nil})
	aadd(aFina040, {"E1_NUM"    , SE1->E1_NUM    , Nil})
	aadd(aFina040, {"E1_PARCELA", SE1->E1_PARCELA, Nil})
	aadd(aFina040, {"E1_CLIENTE", SE1->E1_CLIENTE, Nil})
	aadd(aFina040, {"E1_LOJA"   , SE1->E1_LOJA   , Nil})
	aadd(aFina040, {"E1_EMIS1"  , dDtAux  , Nil})
	aadd(aFina040, {"E1_EMISSAO", dDtAux  , Nil})
	aadd(aFina040, {"E1_VENCTO" , dDtAux  , Nil})
	aadd(aFina040, {"E1_VENCREA", dDtAux  , Nil})
	aadd(aFina040, {"E1_HIST"   , SE1->E1_HIST   , Nil})
	aadd(aFina040, {"E1_VEND1"  , SE1->E1_VEND1  , Nil})
	aadd(aFina040, {"E1_VALOR"  , SE1->E1_VALLIQ , Nil})
	aadd(aFina040, {"E1_XBCPRE" , SE1->E1_IDCNAB , Nil})
	aadd(aFina040, {"E1_PEDIDO" , SE1->E1_PEDIDO , Nil})
	aadd(aFina040, {"CBCOAUTO"  , cBanco, Nil})
	aadd(aFina040, {"CAGEAUTO"  , cAgencia , Nil})
	aadd(aFina040, {"CCTAAUTO"  , cConta  , Nil})
	aFina040 := FWVetByDic(aFina040,"SE1",.F.,1)

	cMensagem:=""
	lMsErroAuto := .F.
	MSExecAuto({|x, y| FINA040(x, y)}, aFina040, 3)
	If lMsErroAuto
		cMensagem:=MemoRead(NomeAutoLog())
	ElseIf TcSqlExec( "Update "+RetSqlName("SE1")+ " Set E1_DECRESC = "+Alltrim(Str(nVlrAcresc))+" , E1_SDDECRE = "+Alltrim(Str(nVlrAcresc))+" Where R_E_C_N_O_ = "+Alltrim(Str(SE1->(Recno()))) ) < 0
		MsgStop("O comando SQL gerou erro:"+TCSqlError())
	EndIf

	dDataBase:=dDataAtu

	//Restaura a filial
	cFilAnt := cFilAtu 

Return cMensagem


Static Function BancoRA(cBanco,cAgencia,cConta )
	Local aAreaAtu  := GetArea()
	Local aParamBox:={}
	Local aRet
	Local aMV       :={mv_par01, mv_par02,mv_par03}


	aadd(aParamBox, {1, "Banco"  , cBanco  , "", "", "SA6", "", 0, .T.})
	aadd(aParamBox, {1, "Agencia", cAgencia, "", "", ""   , "", 0, .T.})
	aadd(aParamBox, {1, "Conta"  , cConta  , "", "", ""   , "", 0, .T.})


	Do While ParamBox(aParamBox,"Selecione Banco",@aRet,,,,,,,,.F.)

		If !CarregaSA6(aRet[1],aRet[2],aRet[3],.T.,,.T.)
			Loop
		EndIf
		cBanco   := aRet[1]
		cAgencia := aRet[2]
		cConta   := aRet[3]

		Exit
	EndDo



	mv_par01:=aMV[1]
	mv_par02:=aMV[2]
	mv_par03:=aMV[3]
	RestArea(aAreaAtu)


Return


Static Function GetDtBx(cFilAux, cPref, cNum, cTipo, cParc, cCli, cLoja)

Local aArea 	:= GetArea()
Local cArqTmp	:= GetNextAlias()
Local dDtRet	:= CTOD('')

Default cFilAux	:= cFilAnt
Default cPref	:= "" 
Default cNum	:= "" 
Default cTipo	:= "" 
Default cParc	:= ""
Default cCli	:= "" 
Default cLoja	:= ""

BEGINSQL alias cArqTmp

SELECT E5_DTDISPO FROM %TABLE:SE5% SE5
WHERE SE5.E5_FILIAL = %Exp:cFilAux%
AND SE5.E5_PREFIXO = %Exp:cPref%
AND SE5.E5_NUMERO = %Exp:cNum%
AND SE5.E5_TIPO = %Exp:cTipo%
AND SE5.E5_PARCELA = %Exp:cParc%
AND SE5.E5_CLIFOR = %Exp:cCli%
AND SE5.E5_LOJA = %Exp:cLoja%
AND SE5.%NOTDEL%

ENDSQL

If (cArqTmp)->(!Eof())
	dDtRet := STOD((cArqTmp)->E5_DTDISPO)
EndIf

If Select(cArqTmp) > 0
	(cArqTmp)->(DbCloseArea())
EndIf

RestArea(aArea)
Return dDtRet

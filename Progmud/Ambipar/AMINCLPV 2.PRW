#include 'totvs.ch'
#include 'restful.ch'

#DEFINE LOG_DIRECTORY               "\log_integ"
#DEFINE TYPE_OF_NORMAL_REQUEST      "N"
#DEFINE OPEN_REQUEST                "pedido em aberto"
#DEFINE APPLICATION_CLOSED          "pedido encerrado"
#DEFINE REQUEST_RELEASED            "pedido liberado"
#DEFINE REQUEST_BLOCKED_BY_RULE     "pedido bloqueado por regra"
#DEFINE REQUEST_BLOCKED_BY_FUNDS    "pedido bloqueado por verba"
#DEFINE PADRAO_SISGR                "S"
#DEFINE PADRAO_VISION               "V"
#DEFINE PADRAO_AMBITO               "A"

/*/{Protheus.doc} AMSISGR_ATUCLI
API para integrar cliente e PV com protheus

@author		Joaquim Novaes Junior
@since		04/05/2021

@obs     	Atualização 2022.02.25. Eurai Rapelli - #79101 - ERRO INTEGRACAO PEDIDO VISION X PROTHEUS (Reescrito method princial do rest)
@obs     	Atualização 2022.06.28. Eurai Rapelli - #82825 - Ambipar - 79927 - 20220317803784
@obs     	Atualização 2022.08.15. Eurai Rapelli - #87071 - Verificar fonte Integração Painel Sisgr - ref chamado 87038 Ambipar
@obs     	Atualização 2022.08.15. Eurai Rapelli - #85172 - CADASTROS DE CLIENTES COM CPF DUPLICADO - FAZENDAS (No 20220705876356)
@obs     	Atualização 2023.06.21. Eurai Rapelli - #103219 - integracao Vision
@obs     	Atualização 2023.08.18. Eurai Rapelli - #105078 - wTMH Ambipar: RETORNO DA INTEGRACAO PROTHEUS/ VISION (No 202308111197221
@obs     	Atualização 2023.10.30. Eurai Rapelli - PROBLEMAS NA ATUALIZACAO DE INFORMAC?O?ES VISION X PROTHEUS
@obs     	Atualização 2023.11.17. Eurai Rapelli - #108656 - wTMH Ambipar: CADASTROS DE CLIENTES COM CPF DUPLICADO - FAZENDAS (No 202311081287375
@obs     	Atualização 2024.01.31. Eurai Rapelli - #110519 - wTMH Ambipar: INCLUSA?O DE VENDEDORES NO CADASTRO DO CLIENTE (No 202312191332491
/*/
User Function AMINCLPV()
Return( Nil )

	WSRESTFUL Sisgr_CliPv DESCRIPTION 'API para manutenção de pedidos de venda'	// SECURITY 'MATA410' FORMAT APPLICATION_JSON

		//WSMETHOD POST Inclui_CliPv        DESCRIPTION 'Inclusão de Cliente/Pedido de venda'          WSSYNTAX '/Sisgr_CliPv/Inclui_CliPv'       PRODUCES APPLICATION_JSON
		WSMETHOD POST  DESCRIPTION 'Inclusão de Cliente/Pedido de venda' WSSYNTAX '/POST/{method}'

	END WSRESTFUL

/*/{Protheus.doc} AMSISGR_ATUCLI
Método POST para realizar a integração.

@author		Joaquim Novaes Junior
@since		04/05/2021

@obs     	Atualização 2022.02.25. Eurai Rapelli - #79101 - ERRO INTEGRACAO PEDIDO VISION X PROTHEUS
/*/
WSMETHOD POST WSSERVICE Sisgr_CliPv
	Local cJson            := Self:GetContent()
	Local lRet             := .T.
	Local aArea            := GetArea()
	Local cCod_Integ       := ""
	Local cCnpj_Emitente   := ""
	Local aEmpresa         := {}
	Local aErro            := {}
	//Local cErro := ""
	Local nI               := 0
	Local lGera_Integracao := .F. //SuperGetMv("AM_WSINTPV",.F.,.T.)

	Local jBody				:= JsonObject():New()
	Local cPadrao_Json := ""



	Private oParseJson     := NIL
	Private lMsErroAuto    := .F.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.

	Private oUDLOGFONTE		:= UDLOGFONTE():New('AMINCLPV',.F.)
	Private cCRLF			:= CRLF

	cErrorBloc  := ''
	lErroBloc   := .F.
	bErrorBloc  := ErrorBlock( { |e| cErrorBloc := e:ErrorStack, lErroBloc := .T., Break(e) } )

	Begin Sequence

		oUDLOGFONTE:Create()
		oUDLOGFONTE:Write('INICIO')
		oUDLOGFONTE:Write(cJson)

		//Se não existir o diretório de logs dentro da Protheus Data, será criado
		IF !ExistDir(LOG_DIRECTORY)
			MakeDir(LOG_DIRECTORY)
		EndIF

		//Definindo o conteúdo como JSON, e pegando o content e dando um parse para ver se a estrutura está ok
		Self:SetContentType("application/json")
		If !FWJsonDeserialize(cJson,@oParseJson)
			jBody['errorCode']			:= 2
			jBody['errorMessage']		:= 'Parser Json Error: ' + cJson
			oUDLOGFONTE:Write(jBody['errorMessage'])
			SetRestFault(500,EncodeUTF8(jBody:toJSON()))
			lRet    := .F.; Break
		Endif
		If Type("oParseJson:company") == "U"
			oParseJson := oParseJson:ObjetoEnviar //Atualização 2022.02.25. Eurai Rapelli - #79101 - ERRO INTEGRACAO PEDIDO VISION X PROTHEUS
		Endif

		// aEmpresa 		:= fEmpresa(cCnpj_Emitente)
		// If Len(aEmpresa) == 0
		// 	jBody['errorCode']			:= 2
		// 	jBody['errorMessage']		:= "CNPJ emitente "+cCnpj_Emitente+" não possui uma filial correspondente no protheus..."
		// 	oUDLOGFONTE:Write(jBody['errorMessage'])
		// 	SetRestFault(500,EncodeUTF8(jBody:toJSON()))
		// 	lRet    := .F.; Break
		// Endif


		// RpcClearEnv()
		// RpcSetEnv(aEmpresa[1],aEmpresa[2])
		cCnpj_Emitente 	:= Padr(StrTran(StrTran(StrTran(StrTran(oParseJson:company:cpf_cnpj,".",""),"-",""),"/"),"\"),TamSx3("A1_CGC")[1]) //Padr(StrTran(StrTran(StrTran(StrTran(oParseJson:data:company:cpf_cnpj,".",""),"-",""),"/"),"\"),TamSx3("A1_CGC")[1])
		aEmpresa 		:= fEmpresa(cCnpj_Emitente)
		If Len(aEmpresa) == 0
			jBody['errorCode']			:= 2
			jBody['errorMessage']		:= "CNPJ emitente "+cCnpj_Emitente+" não possui uma filial correspondente no protheus..."
			oUDLOGFONTE:Write(jBody['errorMessage'])
			SetRestFault(500,EncodeUTF8(jBody:toJSON()))
			lRet    := .F.; Break
		Endif

		cCod_Integ 			:= GET_CODINTEG()
		oUDLOGFONTE:Write('['+cCod_Integ+']' + cJson)
		lGera_Integracao 	:= SuperGetMv("AM_WSINTPV",.F.,.F.)
		If Type("oParseJson:system") <> "U" .AND. !Empty(oParseJson:system)
			cPadrao_Json := SubStr(oParseJson:system,1,1)
		EndIf
		If !GRAVA_TABINT(oParseJson,cCod_Integ,@aErro,cJson,cPadrao_Json)
			If Len(aErro) > 0
				//cErro := "Erros que ocorreram no processo de Integração: <br/>"+cErro
				//SetRestFault(001,EncodeUTF8("Erros que ocorreram no processo de Integração: "))
				//SetRestFault(001,'[{Erro 001},{Erro 002}]')
				//Self:SetResponse('[{"titulo": "JSON x XML","resumo": "o duelo de dois modelos de representação de informações","ano": 2012,"genero": ["aventura", "ação", "ficção"]},{"titulo": "JSON James","resumo": "a história de uma lenda do velho oeste","ano": 2012,"genero": ["western"]}]')
				jBody['errorCode']			:= 2
				jBody['errorMessage']		:= ''
				For nI := 01 To Len(aErro)
					jBody['errorMessage']	+= aErro[nI] + '\n'
				Next nI
				oUDLOGFONTE:Write(jBody['errorMessage'])
				SetRestFault(500,EncodeUTF8(jBody:toJSON()))
			EndIf
			lRet    := .F.
			Break
		Endif

		Self:SetResponse(EncodeUTF8("{Integração gerada com sucesso}"))
		If cPadrao_Json == PADRAO_AMBITO .OR. lGera_Integracao
			If !GRAVA_CLIPV(cCod_Integ,@aErro)
				If Len(aErro) > 0
					jBody['errorCode']			:= 2
					jBody['errorMessage']		:= ''
					For nI := 01 To Len(aErro)
						jBody['errorMessage']	+= aErro[nI] + '\n'
					Next nI
					oUDLOGFONTE:Write(jBody['errorMessage'])
					SetRestFault(500,EncodeUTF8(jBody:toJSON()))
				EndIf
				lRet    := .F.
				Break
			EndIf
		EndIf
	End Sequence

	ErrorBlock(bErrorBloc)

	If lErroBloc
		jBody['errorCode']			:= 2
		jBody['errorMessage']		:=cErrorBloc
		oUDLOGFONTE:Write(jBody['errorMessage'])
		SetRestFault(500,EncodeUTF8(jBody:toJSON()))
		Break
	Endif

	oUDLOGFONTE:Write('FIM')
	oUDLOGFONTE:Close()

	RestArea(aArea)

Return(lRet)

Static Function GET_CODINTEG()
	Local cCod_Integ := StrZero(0,TamSx3("ZD_CODINTE")[1])
	Local cAlias     := GetNextAlias()
	Local cQuery     := ""
	Local aArea      := GetArea()

	cQuery := "SELECT TOP(1) ZD_CODINTE"
	cQuery += " FROM "+RetSqlName("SZD")+" SZD"
	cQuery += " WHERE"
	cQuery += " ZD_FILIAL = '"+xFilial("SZD")+"' AND"
	cQuery += " SZD.D_E_L_E_T_ = ''"
	cQuery += " ORDER BY ZD_CODINTE DESC"
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
	If !(cAlias)->(Eof())
		cCod_Integ := (cAlias)->ZD_CODINTE
	EndIf
	(cAlias)->(dbCloseArea())

	cCod_Integ := Soma1(cCod_Integ)

	RestArea(aArea)

Return(cCod_Integ)


Static Function GRAVA_TABINT(oParseJson,cCod_Integ,aErro,cJson,cPadrao_Json)
	Local lRet           := .T.
	Local lUpper         := .T.
	Local cCnpj          := Padr(StrTran(StrTran(StrTran(StrTran(oParseJson:client:cpf_cnpj,".",""),"-",""),"/",""),"\",""),TamSx3("A1_CGC")[1]) //Padr(StrTran(StrTran(StrTran(StrTran(oParseJson:data:client:cpf_cnpj,".",""),"-",""),"/",""),"\",""),TamSx3("A1_CGC")[1])
	Local oFone          := oParseJson:client:phones //oParseJson:data:client:phones
	Local oEmailBill     := oParseJson:client:emails_billing //oParseJson:data:client:emails_billing
	Local oEmailRepo     := oParseJson:client:emails_report //oParseJson:data:client:emails_report
	Local oParcela       := oParseJson:credits //oParseJson:data:credits
	//Local oItens         := oParseJson:document:items //oParseJson:data:items
	Local cIt_SISGR      := AllTrim(Str(oParseJson:Id)) //AllTrim(Str(oParseJson:data:Id))
	Local obm_ids        := oParseJson:bm_ids
	Local cBm_ids        := ""
	Local nI             := 0
	Local cZC_COD        := CriaVar("ZC_COD",.F.)
	Local cZC_LOJA       := CriaVar("ZC_LOJA",.F.)
	Local cZC_TIPO       := CriaVar("ZC_TIPO",.F.)
	Local cZC_PESSOA     := CriaVar("ZC_PESSOA",.F.)
	Local cZC_NOME       := CriaVar("ZC_NOME",.F.)
	Local cZC_NREDUZ     := CriaVar("ZC_NREDUZ",.F.)
	Local cZC_CGC        := CriaVar("ZC_CGC",.F.)
	Local cZC_END        := CriaVar("ZC_END",.F.)
	Local cZC_EST        := CriaVar("ZC_EST",.F.)
	Local cZC_COD_MUN    := CriaVar("ZC_COD_MUN",.F.)
	Local cZC_MUN        := CriaVar("ZC_MUN",.F.)
	Local cZC_BAIRRO     := CriaVar("ZC_BAIRRO",.F.)
	Local cZC_CEP        := CriaVar("ZC_CEP",.F.)
	Local cZC_DDD        := CriaVar("ZC_DDD",.F.)
	Local cZC_DDI        := CriaVar("ZC_DDI",.F.)
	Local cZC_TEL        := CriaVar("ZC_TEL",.F.)
	Local cZC_PAIS       := CriaVar("ZC_PAIS",.F.)
	Local cZC_EMAIL      := CriaVar("ZC_EMAIL",.F.)
	Local cZCXEMGEBO     := CriaVar("ZC_XEMGEBO",.F.)
	Local cZC_ENDCOB     := CriaVar("ZC_ENDCOB",.F.)
	Local cZC_RECCOFI    := CriaVar("ZC_RECCOFI",.F.)
	Local cZC_RECCSLL    := CriaVar("ZC_RECCSLL",.F.)
	Local cZC_RECPIS     := CriaVar("ZC_RECPIS",.F.)
	Local cZC_RECINSS    := CriaVar("ZC_RECINSS",.F.)
	Local cZC_CONTRIB    := CriaVar("ZC_CONTRIB",.F.)
	Local cZC_RECIRRF    := CriaVar("ZC_RECIRRF",.F.)
	Local cZC_RECISS     := CriaVar("ZC_RECISS",.F.)
	Local cZC_CODSIAF    := CriaVar("ZC_CODSIAF",.F.)
	Local cZC_XCHAMAD    := CriaVar("ZC_XCHAMAD",.F.)
	Local cZC_INSCR      := CriaVar("ZC_INSCR",.F.)
	Local cZC_ZZITCTA    := CriaVar("ZC_ZZITCTA",.F.)
	Local cProd_Protheus := ""
	//Local cCli_Ambipar := SuperGetMv("ZZ_CLIAMBI",.F.,CriaVar("A1_COD",.F.)+CriaVar("A1_LOJA",.F.))
	Local aAreaCC2       := CC2->(GetArea())
	Local aAreaSA1       := SA1->(GetArea())
	Local aAreaSA7       := SA7->(GetArea())
	//Local cTipo_Oper := SuperGetMv("ZZ_TOPESIS",.F.,"")
	Local cDescri        := ""
	Local cMens_NF       := ""
	Local cNatur_Financ  := ""
	Local lIntSISGR_NF   := SuperGetMv("ZZ_INFSISG",.F.,.F.)
	Local lIntVISION_NF  := SuperGetMv("ZZ_INFVISI",.F.,.F.)
	//Local lIntAmbito_NF  := SuperGetMv("ZZ_INFAMBI",.F.,.F.)
    Local lZZDESCPRD  	 := GetMv("ZZ_DESCPRD",.F.,.F.)
	Local cPadrao        := ""
	Local cItem          := ""
	Local cPARZE_XCC	 := ""
	Local cPARZE_XITCTA  := ""
	Local cPARZE_XCLVL 	 := ""
	Local cZE_XCC	     := ""
	Local cZE_XITCTA 	 := ""
	Local cZE_XCLVL 	 := ""
	Local lCtb_ProdXCli  := SuperGetMv("ZZ_CTPRXCL",.F.,.F.)

	//Local nZEPRCVEN		:= 0
	//Local nC5VALOR		:= 0
	Local cQuery   		:= ''
	Local lAchou 		:= .F.
	Local nMVNUMPARC	:= GetMV('MV_NUMPARC',.F.,4)
	Local cA1INSCR		:= AllTrim( oParseJson:client:state_register )
	Local cParcela 		:= "123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0"

	Private oItens      := oParseJson:document:items //oParseJson:data:items
	Private nPos 		:= 0

	If cPadrao_Json $ "SVA"
		cPadrao := cPadrao_Json
	EndIf

	If Empty(cPadrao)
	If lIntSISGR_NF
		cPadrao := PADRAO_SISGR
	ElseIf lIntVISION_NF
		cPadrao := PADRAO_VISION
			//ElseIf lIntAmbito_NF
			//	cPadrao := PADRAO_AMBITO
		EndIf
	EndIf

	CC2->(dbSetOrder(1))
	SA1->(dbSetOrder(3))
	SB1->(dbSetOrder(1))
	SZF->(dbSetOrder(1))
	SA7->(dbSetOrder(1))

	//Atualização 2022.08.15. Eurai Rapelli - #85172 - CADASTROS DE CLIENTES COM CPF DUPLICADO - FAZENDAS (No 20220705876356)
	//Atualização 2023.06.21. Eurai Rapelli - #103219 - integracao Vision
	If Select('QrySA1IE') > 0
		QrySA1IE->( dbCloseArea() )
	Endif
	cA1INSCR	:= StrTran( cA1INSCR, '-', '' )
	cA1INSCR	:= StrTran( cA1INSCR, '.', '' )
	cA1INSCR	:= AllTrim( cA1INSCR )
	cQuery := "SELECT "
	cQuery += "		SA1.R_E_C_N_O_ AS SA1RECNO "
	cQuery += "FROM "
	cQuery += RetSqlName('SA1') + " SA1 (NOLOCK) "
	cQuery += "	WHERE "
	cQuery += "		A1_FILIAL   = '" + xFilial("SA1") + "' "
	cQuery += "		AND A1_CGC  = '" + cCnpj + "' "
	cQuery += "		AND A1_INSCR  = '" + AllTrim(oParseJson:client:state_register) + "' "
	cQuery += "		AND SA1.D_E_L_E_T_ = ' ' "

	MPSysOpenQuery(cQuery,'QrySA1IE')
	If QrySA1IE->( !EOF() )
		SA1->( dbGoTo( QrySA1IE->SA1RECNO ) )
		lAchou	:= .T.
		oUDLOGFONTE:Write('ACHOU SA1 ['+xFilial("SA1")+'/'+SA1->A1_COD+'/'+SA1->A1_LOJA+'] POR CNPJ ['+ cCnpj +'] + IE ['+ cA1INSCR +']')
	// ElseIf Empty(cA1INSCR) .OR. At('ISENT', cA1INSCR ) > 0
	Else
		If SA1->( dbSeek( xFilial("SA1") + cCnpj ) )
			lAchou	:= .T.
			oUDLOGFONTE:Write('ACHOU SA1 ['+xFilial("SA1")+'/'+SA1->A1_COD+'/'+SA1->A1_LOJA+'] POR CNPJ [' + cA1INSCR + ']')
		Else
			oUDLOGFONTE:Write('NAO ACHOU SA1 POR CNPJ [' + cCnpj + ']')
		Endif
	Endif
	QrySA1IE->( dbCloseArea() )


	If lAchou
		cZC_COD     := SA1->A1_COD
		cZC_LOJA    := SA1->A1_LOJA
		cZC_TIPO    := SA1->A1_TIPO
		cZC_PESSOA  := SA1->A1_PESSOA
		cZC_TIPO    := SA1->A1_TIPO
		cZC_NOME    := SA1->A1_NOME
		cZC_NREDUZ  := SA1->A1_NREDUZ
		cZC_CGC     := SA1->A1_CGC
		cZC_END     := SA1->A1_END
		cZC_EST     := SA1->A1_EST
		cZC_COD_MUN := SA1->A1_COD_MUN
		cZC_MUN     := SA1->A1_MUN
		cZC_BAIRRO  := SA1->A1_BAIRRO
		cZC_CEP     := SA1->A1_CEP
		cZC_DDD     := SA1->A1_DDD
		cZC_DDI     := SA1->A1_DDI
		cZC_TEL     := SA1->A1_TEL
		cZC_PAIS    := SA1->A1_PAIS
		//cZC_EMAIL := SA1->A1_EMAIL
		cZC_ENDCOB  := SA1->A1_ENDCOB
		cZC_RECCOFI := SA1->A1_RECCOFI
		cZC_RECCSLL := SA1->A1_RECCSLL
		cZC_RECPIS  := SA1->A1_RECPIS
		cZC_RECINSS := SA1->A1_RECINSS
		cZC_CONTRIB := SA1->A1_CONTRIB
		cZC_RECIRRF := SA1->A1_RECIRRF
		cZC_RECISS  := SA1->A1_RECISS
		cZC_CODSIAF := SA1->A1_CODSIAF
		cZC_XCHAMAD := SA1->A1_XCHAMAD
		cZC_INSCR   := SA1->A1_INSCR
		cZC_ZZITCTA := SA1->A1_ZZITCTA
		// cZC_EMAIL   := SA1->A1_EMAIL
		// cZCXEMGEBO  := SA1->A1_XEMGEBO
	Else
		cZC_COD := SubStr(cCnpj,1,8)
		If Len(AllTrim(cCnpj)) == TamSx3("ZC_CGC")[1]
			//cZC_LOJA := SubStr(cCnpj,9,4)
			cZC_PESSOA := "J"
		Else
			//cZC_LOJA := "0"+SubStr(cCnpj,8,4)
			cZC_PESSOA := "F"
		EndIf
		cZC_LOJA 	:= StrZero(Val(SubStr(cCnpj,9,4)),4)
		// If Empty(cA1INSCR) .OR. At('ISENT', cA1INSCR ) > 0
		// 	cZC_LOJA 	:= StrZero(Val(SubStr(cCnpj,9,4)),4)
		// Else
		// 	cZC_LOJA 	:= Right(cA1INSCR,04)
		// Endif
		cZC_TIPO 	:= "F"
		cZC_NOME 	:= AllTrim(oParseJson:client:name) //AllTrim(oParseJson:data:client:name)
		cZC_NREDUZ 	:= AllTrim(oParseJson:client:nickname) //AllTrim(oParseJson:data:client:nickname)
		cZC_CGC 	:= cCnpj

		//If !Empty(AllTrim(oParseJson:data:client:address:city:state:uf)) .AND. AllTrim(oParseJson:data:client:address:city:state:uf) <> "EX"
		If !Empty(AllTrim(oParseJson:client:address:city:state:uf)) .AND. AllTrim(oParseJson:client:address:city:state:uf) <> "EX"
			cZC_DDI := "55"
		EndIf

		cZC_PAIS := SubStr(oParseJson:client:address:country:code,1,3) //SubStr(oParseJson:data:client:address:country:code,1,3)

		/*
		If Len(oEmail) > 0
			cZC_EMAIL := AllTrim(oEmail[1])
		EndIf
		*/

		cZC_RECCOFI := "S"
		cZC_RECCSLL := "S"
		cZC_RECPIS  := "S"
		cZC_RECINSS := "S"
		cZC_RECIRRF := "1"
		cZC_RECISS  := "1"
		cZC_XCHAMAD := Replicate("9",TamSx3("ZC_XCHAMAD")[1])
		cZC_INSCR   := AllTrim(oParseJson:client:state_register) //AllTrim(oParseJson:data:client:state_register)
		If Empty(cZC_INSCR) .OR. "ISENT" $ AllTrim(Upper(cZC_INSCR))
			cZC_CONTRIB := "2"
		Else
			cZC_CONTRIB := "1"
		EndIf

		oUDLOGFONTE:Write('INCLUSAO A1_INSCR [' + cA1INSCR + '] A1_CGC [' + cZC_CGC + '] ZC_COD [' + cZC_COD + '] ZC_LOJA [' + cZC_LOJA + ']')

	EndIf

	//Atualização 2023.10.30. Eurai Rapelli - PROBLEMAS NA ATUALIZACAO DE INFORMAC?O?ES VISION X PROTHEUS
	cZC_EMAIL 	:= ""
	cZCXEMGEBO 	:= ""
	If !empty(oEmailRepo) //SubStr(cFilAnt,1,2) == '19' .OR. cFilAnt == '02041'  .OR. cFilAnt == '02060' .OR. cFilAnt == '02071' .OR. cFilAnt == '02072'// VALIDAR SE É AQUI
		For nI := 1 To Len(oEmailRepo)
			cZC_EMAIL += IIF(Empty(cZC_EMAIL),"",";") + oEmailRepo[nI]
		Next nI
		If ValType(oEmailBill) == 'A' .AND. oEmailBill[nI] <> oEmailRepo[nI]
			For nI := 1 To Len(oEmailBill)
				cZCXEMGEBO += IIF(Empty(cZCXEMGEBO),"",";") + oEmailBill[nI]
			Next nI
		Endif
	Else
		For nI := 1 To Len(oEmailBill)
			cZC_EMAIL += IIF(Empty(cZC_EMAIL),"",";") + oEmailBill[nI]
		Next nI
	Endif
	//Atualização 2023.10.30. Eurai Rapelli - PROBLEMAS NA ATUALIZACAO DE INFORMAC?O?ES VISION X PROTHEUS
	If lAchou
		If Empty(cZCXEMGEBO)
			cZCXEMGEBO	:= SA1->A1_XEMGEBO
		Endif
		If Empty(cZC_EMAIL)
			cZC_EMAIL	:= SA1->A1_EMAIL
		Endif
	Endif
	
	cZC_END     := U_AMNOCHAR(AllTrim(oParseJson:client:address:street),lUpper)+IIF(Empty(oParseJson:client:address:number) .OR. AllTrim(Upper(oParseJson:client:address:number)) == "NULL","",", "+AllTrim(oParseJson:client:address:number)) //U_AMNOCHAR(AllTrim(oParseJson:data:client:address:street),lUpper)+IIF(Empty(oParseJson:data:client:address:number) .OR. AllTrim(Upper(oParseJson:data:client:address:number)) == "NULL","",", "+AllTrim(oParseJson:data:client:address:number))
	cZC_ENDCOB  := cZC_END
	cZC_EST     := AllTrim(oParseJson:client:address:city:state:uf) //AllTrim(oParseJson:data:client:address:city:state:uf)
	cZC_COD_MUN := SubStr(AllTrim(oParseJson:client:address:city:ibge_code),3) //AllTrim(oParseJson:data:client:address:city:ibge_code)
	cZC_MUN     := U_AMNOCHAR(AllTrim(oParseJson:client:address:city:name),lUpper) //U_AMNOCHAR(AllTrim(oParseJson:data:client:address:city:name),lUpper)
	cZC_BAIRRO  := U_AMNOCHAR(AllTrim(oParseJson:client:address:neighborhood),lUpper) //U_AMNOCHAR(AllTrim(oParseJson:data:client:address:neighborhood),lUpper)
	cZC_CEP     := StrTran(StrTran(AllTrim(oParseJson:client:address:zipcode),".",""),"-","") //StrTran(StrTran(AllTrim(oParseJson:data:client:address:zipcode),".",""),"-","")
	If Len(oFone) > 0
		If At("(",oFone[1]) > 0
			cZC_DDD := SubStr(oFone[1],At("(",oFone[1])+1,( At(")",oFone[1])-(At("(",oFone[1])+1) ))
			cZC_TEL := AllTrim(SubStr(oFone[1],At(")",oFone[1])+1))
		Else
			cZC_TEL := AllTrim(oFone[1])
		EndIf
	EndIf
	If CC2->(dbSeek(xFilial("CC2")+cZC_EST+cZC_COD_MUN))
		cZC_CODSIAF := CC2->CC2_CDSIAF
	EndIf

	cPARZE_XCC     := SuperGetMv("ZZ_CCUSSIS",.F.,"")
	cPARZE_XITCTA  := IIF(Empty(cZC_ZZITCTA),SuperGetMv("ZZ_ICONSIS",.F.,""),cZC_ZZITCTA)
	cPARZE_XCLVL   := SuperGetMv("ZZ_CVALSIS",.F.,"")

	aErro := TESTA_ERRO(oParseJson,lCtb_ProdXCli,cZC_COD,cZC_LOJA)

	If Len(aErro) == 0
		For nI := 1 To Len(obm_ids)
			cBm_ids += IIF(Empty(cBm_ids),"",",")+AllTrim(Str(obm_ids[nI]))
		Next nI

		Begin Transaction

			//Atualiza tabela de Clientes - SZC: Integração
			RecLock("SZC",.T.)
				SZC->ZC_FILIAL  := xFilial("SZC")
				SZC->ZC_CODINTE := cCod_Integ
				SZC->ZC_COD     := cZC_COD
				SZC->ZC_LOJA    := cZC_LOJA
				SZC->ZC_TIPO    := cZC_TIPO
				SZC->ZC_PESSOA  := cZC_PESSOA
				SZC->ZC_NOME    := cZC_NOME
				SZC->ZC_NREDUZ  := cZC_NREDUZ
				SZC->ZC_CGC     := cZC_CGC
				SZC->ZC_END     := cZC_END
				SZC->ZC_EST     := cZC_EST
				SZC->ZC_COD_MUN := cZC_COD_MUN
				SZC->ZC_MUN     := cZC_MUN
				SZC->ZC_BAIRRO  := cZC_BAIRRO
				SZC->ZC_CEP     := cZC_CEP
				SZC->ZC_DDD     := cZC_DDD
				SZC->ZC_DDI     := cZC_DDI
				SZC->ZC_TEL     := cZC_TEL
				SZC->ZC_PAIS    := cZC_PAIS
				SZC->ZC_EMAIL   := cZC_EMAIL
				SZC->ZC_XEMGEBO := cZCXEMGEBO
				SZC->ZC_ENDCOB  := cZC_ENDCOB
				SZC->ZC_RECCOFI := cZC_RECCOFI
				SZC->ZC_RECCSLL := cZC_RECCSLL
				SZC->ZC_RECPIS  := cZC_RECPIS
				SZC->ZC_RECINSS := cZC_RECINSS
				SZC->ZC_CONTRIB := cZC_CONTRIB
				SZC->ZC_RECIRRF := cZC_RECIRRF
				SZC->ZC_RECISS  := cZC_RECISS
				SZC->ZC_CODSIAF := cZC_CODSIAF
				SZC->ZC_XCHAMAD := cZC_XCHAMAD
				SZC->ZC_INSCR   := cZC_INSCR
				SZC->ZC_ZZITCTA := cZC_ZZITCTA
				// SZC->ZC_VEND1 	:= cZCVEND1
			SZC->( MsUnlock() )

			// If !lAchou
			// 	criaCliente()
			// Endif

			If AllTrim(Upper(oParseJson:document:type)) $ "NFSE/FATURA" .OR. cPadrao == PADRAO_VISION
				/*
				For nI := 1 To Len(oItens)
					cDescri := DecodeUTF8(oItens[nI]:description, "cp1252")
					cMens_NF += IIF(Empty(cMens_NF),"",Chr(13)+Chr(10))+U_AMNOCHAR(cDescri,lUpper)
				Next nI
				*/
				cDescri := DecodeUTF8(AllTrim(oParseJson:document:description), "cp1252")
				cMens_NF += IIF(Empty(cMens_NF),"",Chr(13)+Chr(10))+U_AMNOCHAR(cDescri,lUpper)
				cMens_Nf += IIF(Empty(cMens_NF),"",Chr(13)+Chr(10))+IIF(cPadrao == PADRAO_SISGR,"Boletim de Medição: ","Pedido: ")+cBm_ids
			EndIf

			cProd_SISGR := Padr(oItens[1]:code,TamSX3("ZE_PROSISG")[1])
			cProd_Protheus := CriaVar("ZE_PRODUTO",.F.)
			//If SA7->(dbSeek(xFilial("SA7")+cCli_Ambipar+cProd_SISGR))
			//	cProd_Protheus := SA7->A7_PRODUTO
			If SZF->(dbSeek(xFilial("SZF")+cProd_SISGR))
				cProd_Protheus := SZF->ZF_CODPROT
				If SB1->(dbSeek(xFilial("SB1")+cProd_Protheus)) .AND. !Empty(SB1->B1_ZZNATFI)
					cNatur_Financ := SB1->B1_ZZNATFI
				EndIf
			EndIf

			RecLock("SZD",.T.)
			SZD->ZD_FILIAL  := xFilial("SZD")
			SZD->ZD_CODINTE := cCod_Integ
			SZD->ZD_NUM     := CriaVar("ZD_NUM",.F.)
			SZD->ZD_CLIENTE := SZC->ZC_COD
			SZD->ZD_LOJACLI := SZC->ZC_LOJA
			SZD->ZD_NOME    := SZC->ZC_NOME
			SZD->ZD_CGC     := SZC->ZC_CGC
			SZD->ZD_TIPO    := "N"
			SZD->ZD_CONDPAG := "010"
			If !Empty(cNatur_Financ)
				SZD->ZD_NATUREZ := cNatur_Financ
			ElseIf AllTrim(Upper(oParseJson:document:type)) == "FATURA"
				SZD->ZD_NATUREZ := SuperGetMv("ZZ_NFINFAT",.F.,"DESPLOC")
			Else
				SZD->ZD_NATUREZ := SuperGetMv("ZZ_NFINSRV",.F.,"2006")
			EndIf
			SZD->ZD_EMISSAO := dDataBase
			SZD->ZD_DTINTEG := dDataBase
			For nI := 1 To nMVNUMPARC

				If nI > nMVNUMPARC
					Loop
				Endif
				cCmpParc 	 := "SZD->ZD_PARC" + SubStr(cParcela,nI,01)
				cCmpVenc 	 := "SZD->ZD_DATA" + SubStr(cParcela,nI,01)
				cCmpID 	 	 := "SZD->ZD_IDPARC" + SubStr(cParcela,nI,01)

				// cCmpParc := "SZD->ZD_PARC"+AllTrim(Str(nI))
				// cCmpVenc := "SZD->ZD_DATA"+AllTrim(Str(nI))
				// cCmpID   := "SZD->ZD_IDPARC"+AllTrim(Str(nI))
				If Len(oParcela) >= nI
					&cCmpVenc := Stod(StrTran(oParcela[nI]:due_date,"-",""))
					&cCmpParc := Round(oParcela[nI]:amount,TamSX3("ZD_PARC1")[2])
					&cCmpID   := AllTrim(Str(oParcela[nI]:id))
					nC5VALOR	+= Round(oParcela[nI]:amount,TamSX3("ZD_PARC1")[2])
				Else
					&cCmpParc := 0
					&cCmpVenc := Ctod('')
					&cCmpID   := CriaVar("ZD_IDPARC1",.F.)
				EndIf
			Next nI
			SZD->ZD_TPFRETE := "C"
			SZD->ZD_FRETE   := 0
			SZD->ZD_STINTEG := "T"
			SZD->ZD_IDSISGR := cIt_SISGR
			SZD->ZD_DTATPRO := CriaVar("ZD_DTATPRO",.F.)
			SZD->ZD_DTATUNF := CriaVar("ZD_DTATUNF",.F.)
			SZD->ZD_RECISS  := IIF(oParseJson:client:retention_iss == 0,"2","1") //IIF(oParseJson:data:client:retention_iss == 0,"2","1")
			SZD->ZD_ESTPRES := oParseJson:document:service_uf
			SZD->ZD_MUNPRES := SubStr(oParseJson:document:service_city,3)
			SZD->ZD_DESCMUN := IIF(!Empty(SZD->ZD_ESTPRES) .AND. !Empty(SZD->ZD_MUNPRES),Posicione("CC2",1,xFilial("CC2")+SZD->(ZD_ESTPRES+ZD_MUNPRES),"CC2_MUN"),CriaVar("ZD_DESCMUN",.F.))
			If AllTrim(Upper(oParseJson:document:type)) == "NFSE"
				SZD->ZD_TIPODOC := "S"
			ElseIf AllTrim(Upper(oParseJson:document:type)) == "NFE"
				SZD->ZD_TIPODOC := "M"
			ElseIf AllTrim(Upper(oParseJson:document:type)) == "FATURA"
				SZD->ZD_TIPODOC := "F"
			EndIf
			SZD->ZD_NUMBM   := cBm_ids
			SZD->ZD_MENNOT3 := cMens_NF //U_AMNOCHAR(AllTrim(oParseJson:document:description),lUpper)
			If FieldPos("ZD_ZZFPAG") > 0
				SZD->ZD_ZZFPAG := AllTrim(Upper(oParseJson:document:type_pay))
			EndIf
			SZD->ZD_JSONINT := cJson
			SZD->ZD_SYSTEM := cPadrao
			SZD->( MsUnlock() )
			criaVend(oParseJson)	//Atualização 2024.01.31. Eurai Rapelli - #110519 - wTMH Ambipar: INCLUSA?O DE VENDEDORES NO CADASTRO DO CLIENTE (No 202312191332491

			cItem := StrZero(1,TamSx3("ZE_ITEM")[1])
			//nZEPRCVEN	:= 0
			For nI := 1 To Len(oItens)
				nPos := nI //Variavel nPos utilizada no teste da função TYPE(), que existe variáveis private

				cProd_SISGR 	:= Padr(oItens[nI]:code,TamSX3("ZE_PROSISG")[1])
				cProd_Protheus 	:= CriaVar("ZE_PRODUTO",.F.)
				//If SA7->(dbSeek(xFilial("SA7")+cCli_Ambipar+cProd_SISGR))
				//	cProd_Protheus := SA7->A7_PRODUTO
				If SZF->(dbSeek(xFilial("SZF")+cProd_SISGR))
					cProd_Protheus := SZF->ZF_CODPROT
				EndIf

				//Verifica onde buscar centro de custo, item contábil e classe de valor
				//Tratativa inserida a partir de Projeto Integração Monitor Âmbito
				If lCtb_ProdXCli .AND. SA7->(dbSeek(xFilial("SA7")+cZC_COD+cZC_LOJA+cProd_Protheus))
					cZE_XCC     := SA7->A7_XCC
					cZE_XITCTA  := SA7->A7_XITCTA
					cZE_XCLVL   := SA7->A7_XCLVL
				Else
					cZE_XCC     := IIF(Utils():GetType("oItens[nPos]:centro_custo") <> "U" .AND. !Empty(oItens[nI]:centro_custo),oItens[nI]:centro_custo,cPARZE_XCC)
					cZE_XITCTA  := IIF(Utils():GetType("oItens[nPos]:item_conta") <> "U" .AND. !Empty(oItens[nI]:item_conta),oItens[nI]:item_conta,cPARZE_XITCTA)
					cZE_XCLVL   := IIF(Utils():GetType("oItens[nPos]:classe_valor") <> "U" .AND. !Empty(oItens[nI]:classe_valor),oItens[nI]:classe_valor,cPARZE_XCLVL)
				EndIf

				RecLock("SZE",.T.)
				SZE->ZE_FILIAL := xFilial("SZE")
				SZE->ZE_CODINTE := cCod_Integ
				SZE->ZE_NUM     := CriaVar("ZE_NUM",.F.)
				SZE->ZE_ITEM    := cItem //StrZero(nI,TamSx3("ZE_ITEM")[1])
				SZE->ZE_PROSISG := cProd_SISGR
				SZE->ZE_PRODUTO := cProd_Protheus

				cDescri 		:= DecodeUTF8(oItens[nI]:description, "cp1252")
				If lZZDESCPRD
					If !Empty(cProd_Protheus) .AND. SB1->( dbSeek( xFilial('SB1') + SZE->ZE_PRODUTO ) )
						cDescri 		:= SB1->B1_DESC
					Endif
				Endif

				SZE->ZE_DESCRI  := U_AMNOCHAR(cDescri,lUpper) //U_AMNOCHAR(oItens[nI]:description,lUpper)
				SZE->ZE_QTDVEN  := Round(oItens[nI]:quantity,TamSX3("ZE_QTDVEN")[2])
				SZE->ZE_PRCVEN  := Round(oItens[nI]:unit_price,TamSX3("ZE_PRCVEN")[2])
				If !Empty(cProd_Protheus)
					SZE->ZE_TES     := U_TESINT_AMISISGR(SZC->ZC_COD_MUN,SZC->ZC_EST,SZD->ZD_MUNPRES,SZD->ZD_ESTPRES,cProd_Protheus,SZC->ZC_COD,SZC->ZC_LOJA,SZD->ZD_TIPODOC)//MaTesInt(2,cTipo_Oper,SZC->ZC_COD,SZC->ZC_LOJA,If(SZD->ZD_TIPO$'DB',"F","C"),cProd_Protheus,"")
				Else
					SZE->ZE_TES     := CriaVar("ZE_TES",.F.)
				EndIf
				SZE->ZE_XCC     := cZE_XCC //SuperGetMv("ZZ_CCUSSIS",.F.,"")
				SZE->ZE_XITCTA  := cZE_XITCTA //IIF(Empty(cZC_ZZITCTA),SuperGetMv("ZZ_ICONSIS",.F.,""),cZC_ZZITCTA)
				SZE->ZE_XCLVL   := cZE_XCLVL //SuperGetMv("ZZ_CVALSIS",.F.,"")
				MsUnlock()
			//nZEPRCVEN		+= Round(SZE->ZE_QTDVEN * SZE->ZE_PRCVEN,TamSX3("ZD_PARC1")[2])
				// nZEPRCVEN		+= SZE->ZE_QTDVEN * SZE->ZE_PRCVEN



				//oUDLOGFONTE:Write( '[cCod_Integ]' + cCod_Integ + ' [Total Item]' + cValtoChar(SZE->ZE_QTDVEN * SZE->ZE_PRCVEN) + ' [nZEPRCVEN/Total]' + cValtoChar(nZEPRCVEN) )


				cItem := Soma1(cItem)
			Next nI

			//Atualização 2022.06.28. Eurai Rapelli - #82825 - Ambipar - 79927 - 20220317803784
			//If SZD->ZD_PARC1 > 0
				//SZD->ZD_PARC1 += Round(nC5VALOR - nZEPRCVEN,TamSX3("ZD_PARC1")[2])
				// SZD->ZD_PARC2 := 0
				// SZD->ZD_PARC3 := 0
				// SZD->ZD_PARC4 := 0
				//oUDLOGFONTE:Write( '[ZD_PARC1/nZEPRCVEN]' + cValtoChar(nZEPRCVEN) + ' [ZD_PARC1/nZEPRCVEN]' + cValtoChar(SZD->ZD_PARC1) + ' [nC5VALOR]' + cValtoChar(nC5VALOR) )
			//Endif
		End Transaction
	Else
		lRet := .F.
	EndIf

	RestArea(aAreaCC2)
	RestArea(aAreaSA1)
	RestArea(aAreaSA7)

Return(lRet)


Static Function fEmpresa(cCnpj_Emitente)
	Local aEmpresa := {}

// RpcClearEnv()
// RpcSetEnv("00","01010")

	SM0->(dbGoTop())
	Do While !SM0->(EOF())
		If SM0->M0_CGC == cCnpj_Emitente
			aEmpresa 	:= {SM0->M0_CODIGO,SM0->M0_CODFIL}
			cFilAnt		:= SM0->M0_CODFIL
			Exit
		EndIf
		SM0->(dbSkip())
	EndDo

// RpcClearEnv()
Return(aEmpresa)


Static Function GRAVA_CLIPV(cCod_Integ,aErro)
	Local aCamposN1 := {}
	Local aCamposN2 := {}
	Local aCamposN3 := {}
	Local aIntegrN1 := {}
	Local aIntegrN2 := {}
	Local aIntegrN3 := {}
	Local aAreaSX3  := SX3->(GetArea())
	Local cCampo1   := ""
	Local cCampo2   := ""
	Local aRetorno  :={.T., "", "", "", ""}
	Local nI        := 0
	Local lGera_NF  := SuperGetMv("AM_NFAUTOM",.F.,.F.)

	SZC->(dbSetOrder(1))
	SZD->(dbSetOrder(1))
	SZE->(dbSetOrder(1))

    aCamposN1 := GetFields("SZC")
    aCamposN2 := GetFields("SZD")
    aCamposN3 := GetFields("SZE")  

    SX3->(dbSetOrder(1))
	SX3->(dbSeek("SZC"))
	While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == "SZC"
		If X3Uso(SX3->X3_USADO) //If X3Uso(SX3->X3_USADO) .OR. AllTrim(SX3->X3_CAMPO) $ "ZD_FILIAL/"
			AADD(aCamposN1,SX3->X3_CAMPO)
		EndIf

		SX3->(dbSkip())
	End

	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SZD"))
	While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == "SZD"
		If X3Uso(SX3->X3_USADO) //If X3Uso(SX3->X3_USADO) .OR. AllTrim(SX3->X3_CAMPO) $ "ZD_FILIAL/"
			AADD(aCamposN2,SX3->X3_CAMPO)
		EndIf

		SX3->(dbSkip())
	End

	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SZE"))
	While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == "SZE"
		If X3Uso(SX3->X3_USADO) //If X3Uso(SX3->X3_USADO) .OR. AllTrim(SX3->X3_CAMPO) $ "ZD_FILIAL/"
			AADD(aCamposN3,SX3->X3_CAMPO)
		EndIf

		SX3->(dbSkip())
	End

	SZC->(dbSeek(xFilial("SZC")+cCod_Integ))
	For nI := 1 To Len(aCamposN1)
		If !(AllTrim(aCamposN1[nI]) $ "ZC_CODINTE,ZC_COD,ZC_LOJA")
			cCampo1 := "SZC->"+aCamposN1[nI]
			cCampo2 := "A1_"+SubStr(aCamposN1[nI],4)
			AADD(aIntegrN1,{cCampo2,&cCampo1})
		EndIf
	Next nI

	SZD->(dbSeek(xFilial("SZD")+cCod_Integ))
	For nI := 1 To Len(aCamposN2)
		If !(AllTrim(aCamposN2[nI]) $ "ZD_CODINTE,ZD_NUM,ZD_CLIENTE,ZD_LOJACLI,ZD_NOME,ZD_CGC,ZD_DTINTEG,ZD_STINTEG")
			cCampo1 := "SZD->"+aCamposN2[nI]
			cCampo2 := "C5_"+SubStr(aCamposN2[nI],4)
			AADD(aIntegrN2,{cCampo2,&cCampo1})
		EndIf
	Next nI

	SZE->(dbSeek(xFilial("SZE")+cCod_Integ))
	While !SZE->(Eof()).AND. SZE->(ZE_FILIAL+ZE_CODINTE) == xFilial("SZE")+cCod_Integ
		AADD(aIntegrN3,{SZE->ZE_ITEM,{}})

		For nI := 1 To Len(aCamposN3)
			If !(AllTrim(aCamposN3[nI]) $ "ZE_DOC,ZE_SERIE,ZE_PROSISG") .AND. AllTrim(aCamposN3[nI]) <> "ZE_ITEMNF"
				cCampo1 := "SZE->"+aCamposN3[nI]
				cCampo2 := "C6_"+SubStr(aCamposN3[nI],4)
				AADD(aIntegrN3[Len(aIntegrN3),2],{cCampo2,&cCampo1})
			EndIf
		Next nI

		//Se estiver indicado que vai criar NF automática, PV já será criado liberado
		If lGera_NF
			AADD(aIntegrN3[Len(aIntegrN3),2],{"C6_QTDLIB",SZE->ZE_QTDVEN})
		EndIf

		SZE->(dbSkip())
	End

	Begin Transaction

		U_INTEGRA_AMISISGR(aIntegrN1,aIntegrN2,aIntegrN3,.F.,@aRetorno,cCod_Integ,SZD->ZD_MENNOT3,SZD->ZD_NUMBM,SZD->ZD_IDSISGR)

		If aRetorno[1]
			RecLock("SZC",.F.)
			SZC->ZC_COD 	:= aRetorno[3]
			SZC->ZC_LOJA 	:= aRetorno[4]
			MsUnlock()

			RecLock("SZD",.F.)
			SZD->ZD_NUM 	:= aRetorno[2]
			SZD->ZD_CLIENTE := aRetorno[3]
			SZD->ZD_LOJACLI := aRetorno[4]
			SZD->ZD_STINTEG := "P"
			SZD->ZD_DTATPRO := dDataBase
			MsUnlock()

			SZE->(dbSeek(SZD->(ZD_FILIAL+ZD_CODINTE)))
			While !SZE->(Eof()).AND. SZE->(ZE_FILIAL+ZE_CODINTE) == SZD->(ZD_FILIAL+ZD_CODINTE)
				RecLock("SZE",.F.)
				SZE->ZE_NUM := aRetorno[2]
				MsUnlock()

				SZE->(dbSkip())
			End

			If lGera_NF
				//Valida se PV foi liberado para faturamento
				aRetorno  :={.T., "", "", "", ""}
				U_AMVL_LIBPV(SZD->ZD_NUM,SZC->ZC_PESSOA,SZD->ZD_CGC,@aRetorno)
				If aRetorno[1]
					//Cria NF
					aRetorno  :={.T., "", "", "", ""}
					U_AMGERANF(SZD->ZD_NUM,SZC->ZC_PESSOA,SZD->ZD_CGC,@aRetorno)
					If !aRetorno[1]
						AADD(aErro,aRetorno[5])
					EndIf
				Else
					AADD(aErro,aRetorno[5])
				EndIf
			EndIf
		Else
			AADD(aErro,aRetorno[5])
		EndIf

	End Transaction

	If !aRetorno[1]
		RecLock("SZD",.F.)
		SZD->ZD_MSGINTE := "Data Integra: "+Dtoc(Date())+Chr(13)+Chr(10)+AllTrim(aRetorno[5])+IIF(!Empty(SZD->ZD_MSGINTE),Chr(13)+Chr(10)+Chr(13)+Chr(10)+Replicate("=",20)+Chr(13)+Chr(10),"")+AllTrim(SZD->ZD_MSGINTE)
		MsUnlock()
	EndIf

	RestArea(aAreaSX3)

Return



Static Function TESTA_ERRO(oParseJson,lCtb_ProdXCli,cZC_COD,cZC_LOJA)

	Local aErro         := {}
	Local cCnpj         := Padr(StrTran(StrTran(StrTran(StrTran(oParseJson:client:cpf_cnpj,".",""),"-",""),"/",""),"\",""),TamSx3("A1_CGC")[1]) //Padr(StrTran(StrTran(StrTran(StrTran(oParseJson:data:client:cpf_cnpj,".",""),"-",""),"/",""),"\",""),TamSx3("A1_CGC")[1])
	Local oFone         := oParseJson:client:phones //oParseJson:data:client:phones
	Local oEmail        := oParseJson:client:emails_billing //oParseJson:data:client:emails_billing
	Local oParcela      := oParseJson:credits //oParseJson:data:credits
	Local oItens        := oParseJson:document:items //oParseJson:data:items
	Local cZC_EST       := AllTrim(oParseJson:client:address:city:state:uf) //AllTrim(oParseJson:data:client:address:city:state:uf)
	Local cZC_COD_MUN   := SubStr(AllTrim(oParseJson:client:address:city:ibge_code),3) //AllTrim(oParseJson:data:client:address:city:ibge_code)
	Local nI            := 0
	Local aAreaCC2      := CC2->(GetArea())
	Local nTot_PV       := 0
	Local nTot_Parcelas := 0
	Local lGera_NF  := SuperGetMv("AM_NFAUTOM",.F.,.F.)
	Local cProd_SISGR := ""

	Local nMVNUMPARC	:= GetMV('MV_NUMPARC',.F.,4)
	SZF->(dbSetOrder(1))
	SA7->(dbSetOrder(1))
	If Empty(cCnpj)
		AADD(aErro,"Campo data:client:cpf_cnpj é obrigatório")
	EndIf
	If Len(oFone) == 0
		AADD(aErro,"Campo data:client:phones é obrigatório")
	EndIf
	If Len(oEmail) == 0
		AADD(aErro,"Campo data:client:emails_billing é obrigatório")
	EndIf
	If Len(oParcela) == 0
		AADD(aErro,"Obrigatório informar pelo menos uma parcela (data:credits)")
	EndIf
	If Len(oItens) == 0
		AADD(aErro,"Obrigatório informar pelo menos um produto para o pedido de venda (data:items)")
	EndIf

	CC2->(dbSetOrder(1))

	//If Empty(oParseJson:data:client:name)
	If Empty(oParseJson:client:name)
		AADD(aErro,"Campo data:client:name é obrigatório")
	EndIf

	//If Empty(oParseJson:document:type_pay)
		//AADD(aErro,"campo document:type_pay é obrigatório. Tipo de Pagamento")
	//EndIf

	//If Empty(oParseJson:data:client:nickname)
	If Empty(oParseJson:client:nickname)
		AADD(aErro,"Campo data:client:nickname é obrigatório")
	EndIf

	If Empty(cZC_EST)
		AADD(aErro,"Campo data:client:address:city:state:uf é obrigatório")
	EndIf

	//If Empty(oParseJson:data:client:address:country:code)
	If Empty(oParseJson:client:address:country:code)
		AADD(aErro,"Campo data:client:address:country:code é obrigatório")
	EndIf

	//If Empty(oParseJson:data:client:state_register)
	If Empty(oParseJson:client:state_register)
		AADD(aErro,"Campo data:client:state_register é obrigatório")
	EndIf

	//If Empty(oParseJson:data:client:address:street)
	If Empty(oParseJson:client:address:street)
		AADD(aErro,"Campo data:client:address:street é obrigatório")
	EndIf

	//If Empty(oParseJson:data:client:address:number)
	If Empty(oParseJson:client:address:number)
		AADD(aErro,"Campo data:client:address:number é obrigatório")
	EndIf

	If Empty(cZC_COD_MUN)
		AADD(aErro,"Campo data:client:address:city:ibge_code é obrigatório")
	EndIf

	//If Empty(oParseJson:data:client:address:city:name)
	If Empty(oParseJson:client:address:city:name)
		AADD(aErro,"Campo data:client:address:city:name é obrigatório")
	EndIf

	//If Empty(oParseJson:data:client:address:neighborhood)
	If Empty(oParseJson:client:address:neighborhood)
		AADD(aErro,"Campo data:client:address:neighborhood é obrigatório")
	EndIf

	//If Empty(oParseJson:data:client:address:zipcode)
	If Empty(oParseJson:client:address:zipcode)
		AADD(aErro,"Campo data:client:address:zipcode é obrigatório")
	EndIf

	If !Empty(cZC_EST) .AND. !Empty(cZC_COD_MUN)
		If !CC2->(dbSeek(xFilial("CC2")+cZC_EST+cZC_COD_MUN))
			AADD(aErro,"O município "+AllTrim(cZC_COD_MUN)+" não existe cadastrado na tabela de municípios do IBGE, para a UF "+cZC_EST)
		EndIf
	EndIf

	SZF->(dbSetOrder(1))

	For nI := 1 To Len(oItens)
		If Empty(oItens[nI]:code)
			AADD(aErro,"Campo data:items:code é obrigatório para a sequência "+StrZero(nI,2))
		Else
			cProd_SISGR := Padr(oItens[nI]:code,TamSX3("ZE_PROSISG")[1])
			cProd_Protheus := CriaVar("ZE_PRODUTO",.F.)
			If SZF->(dbSeek(xFilial("SZF")+cProd_SISGR))
				cProd_Protheus := SZF->ZF_CODPROT
				//Verifica onde buscar centro de custo, item contábil e classe de valor
				//Tratativa inserida a partir de Projeto Integração Monitor Âmbito
				If lCtb_ProdXCli
					If !SA7->(dbSeek(xFilial("SA7")+cZC_COD+cZC_LOJA+cProd_Protheus))
						AADD(aErro,"Campo data:items:code não possui amarração com o cliente no sistema Protheus "+StrZero(nI,2))
					Else
						If Empty(SA7->A7_XCC)
							AADD(aErro,"Campo data:items:code não possui centro de custo vinculado na amarração com o cliente no sistema Protheus "+StrZero(nI,2))
		EndIf
						If Empty(SA7->A7_XITCTA)
							AADD(aErro,"Campo data:items:code não possui item contábil vinculado na amarração com o cliente no sistema Protheus "+StrZero(nI,2))
						EndIf
						If Empty(SA7->A7_XCLVL)
							AADD(aErro,"Campo data:items:code não possui classe de valor vinculado na amarração com o cliente no sistema Protheus "+StrZero(nI,2))
						EndIf
					EndIf
				EndIf
			ElseIf lCtb_ProdXCli
				AADD(aErro,"Campo data:items:code não possui um produto protheus vinculado (SZF)"+StrZero(nI,2))
			EndIf
		EndIf
		If Empty(oItens[nI]:description)
			AADD(aErro,"Campo data:items:description é obrigatório para a sequência "+StrZero(nI,2))
		EndIf
		If Empty(oItens[nI]:quantity)
			AADD(aErro,"Campo data:items:quantity é obrigatório para a sequência "+StrZero(nI,2))
		EndIf
		If Empty(oItens[nI]:unit_price)
			AADD(aErro,"Campo data:items:unit_price é obrigatório para a sequência "+StrZero(nI,2))
		EndIf

		If lGera_NF
			cProd_SISGR := Padr(oItens[nI]:code,TamSX3("ZE_PROSISG")[1])

			If !SZF->(dbSeek(xFilial("SZF")+cProd_SISGR))
				AADD(aErro,"Campo data:items:code não possui um produto protheus vinculado (tabela SZF) "+StrZero(nI,2))
			EndIf
		EndIf

		nTot_PV += Round(oItens[nI]:quantity * oItens[nI]:unit_price,TamSX3("C5_PARC1")[2])//oItens[nI]:total
	Next nI

	If Len(oParcela) <= nMVNUMPARC
		For nI := 1 To Len(oParcela)
			If Empty(oParcela[nI]:due_date)
				AADD(aErro,"Campo data:credits:due_date é obrigatório para a parcela "+StrZero(nI,2))
			EndIf
			If Empty(oParcela[nI]:amount)
				AADD(aErro,"Campo data:credits:amount é obrigatório para a parcela "+StrZero(nI,2))
			Else
				nTot_Parcelas += oParcela[nI]:amount
			EndIf
			If Stod(StrTran(oParcela[nI]:due_date,"-","")) < dDataBase
				AADD(aErro,"Vencimento da Parcela "+StrZero(nI,2)+" ("+Dtoc(Stod(StrTran(oParcela[nI]:due_date,"-","")))+") está inferior à data atual")
			EndIf
		Next nI

		If nTot_PV <> nTot_Parcelas
			AADD(aErro,"Total do pedido ("+AllTrim(Str(nTot_PV))+") não corresponde à somatória dos valores das parcelas ("+AllTrim(Str(nTot_Parcelas))+")")
		EndIf
	Else
		AADD(aErro,"Processo de integração de pedidos de venda está preparado para, no máximo "+ cValToChar(nMVNUMPARC) +" parcelas")
	EndIf

	RestArea(aAreaCC2)
Return(aErro)

/*/{Protheus.doc} GetFields
    Retorna a lista de campos usados com base na tabela informada via parâmetro.
    @type Function
    @version 12.1.2210
    @author Guilherme Bigois
    @since 20/10/2023
    @param cTable, Character, Tabela a qual serão buscados os campos usados
    @return Array, Lista de campos usados da tabela informada via parâmetro
/*/
Static Function GetFields(cTable As Character) As Array
    Local nX   As Numeric // Contador do laço de campos
    Local nDel As Numeric // Contador de campos não usados removidos
    Local aAux As Array   // Vetor de campos da tabela
    Local aRet := {} as Array   // Vetor de campos da tabela



    nX   := 0
    nDel := 0
    aAux := FwSX3Util():GetAllFields(cTable, .T.)
    For nX := 1 To Len(aAux)
		If ValType(aAux[nX]) != 'U
			If X3Uso(GetSX3Cache(aAux[nX], "X3_USADO"))
				aAdd(aRet,aAux[nX])
				// nDel++
			EndIf
        EndIf
        // If (!X3Uso(GetSX3Cache(aAux[nX], "X3_USADO")))
        //     ADel(aAux, nX)
        //     nDel++
        // EndIf
    Next nX


    // Ajusta o vetor de campo removendo as posições vazias
    // ASize(aAux, Len(aAux) - nDel)
Return(aRet)

/*/{Protheus.doc} criaCliente
Cria Cliente

@type       function
@author     Eurai Rapelli
@since      2023.11.17

@obs     	Atualização 2023.11.17. Eurai Rapelli - #108656 - wTMH Ambipar: CADASTROS DE CLIENTES COM CPF DUPLICADO - FAZENDAS (No 202311081287375
/*/
Static Function criaCliente()
Local aCamposN1 := GetFields("SZC")
Local aIntegrN1	:= {}
Local aSA1Auto	:= {}
Local aErro		:= {}
Local nPos 		:= 00
Local nI 		:= 00
Local nOpc 		:= 03

Local cCampo1	:= ''
Local cCampo2	:= ''
Local cA1CGC	:= ''
Local cA1INSCR	:= ''
Local cA1PESSOA	:= ''
Local cQuery	:= ''
Local cMsgErr	:= ''

Local lAchou	:= .F.
Local lRet  	:= .F.
Local oAMGENC01	:= AMGENC01():New()

Private lMsErroAuto	:= .F.



For nI := 1 To Len(aCamposN1)
	If !(AllTrim(aCamposN1[nI]) $ "ZC_CODINTE/ZC_COD/ZC_LOJA")
		cCampo1 := "SZC->"+aCamposN1[nI]
		cCampo2 := "A1_"+SubStr(aCamposN1[nI],4)
		aAdd(aIntegrN1,{cCampo2,&cCampo1})
	EndIf
Next nI

Begin Sequence


// nPos := aScan(aIntegrN1,{|X| AllTrim(X[1]) == "A1_CGC"})
// If nPos > 0
// 	cA1CGC := aIntegrN1[nPos,2]
// Else
// 	Break
// EndIf

// nPos := aScan(aIntegrN1,{|X| AllTrim(X[1]) == "A1_INSCR"})
// If nPos > 0
// 	cA1INSCR := aIntegrN1[nPos,2]
// Else
// 	Break
// EndIf

// nPos := Ascan(aIntegrN1,{|X| AllTrim(X[1]) == "A1_PESSOA"})
// If nPos > 0
// 	cA1PESSOA := aIntegrN1[nPos,2]
// Else
// 	Break
// EndIf


// cA1INSCR	:= StrTran( cA1INSCR, '-', '' )
// cA1INSCR	:= StrTran( cA1INSCR, '.', '' )
// cA1INSCR	:= AllTrim( cA1INSCR )
// cQuery := "SELECT "
// cQuery += "		SA1.R_E_C_N_O_ AS SA1RECNO "
// cQuery += "FROM "
// cQuery += RetSqlName('SA1') + " SA1 (NOLOCK) "
// cQuery += "	WHERE "
// cQuery += "		A1_FILIAL   = '" + xFilial("SA1") + "' "
// cQuery += "		AND A1_CGC  = '" + cA1CGC + "' "
// cQuery += "		AND Replace(Replace(A1_INSCR,'-',''),'.','')  = '" + cA1INSCR + "' "
// cQuery += "		AND SA1.D_E_L_E_T_ = ' ' "
// MPSysOpenQuery(cQuery,'QrySA1IE')
// If QrySA1IE->( !EOF() )
// 	SA1->( dbGoTo( QrySA1IE->SA1RECNO ) )
// 	lAchou	:= .T.
// 	oUDLOGFONTE:Write('[criaCliente]ACHOU SA1 ['+xFilial("SA1")+'/'+SA1->A1_COD+'/'+SA1->A1_LOJA+'] POR CNPJ ['+ cCnpj +'] + IE ['+ cA1INSCR +']')
// ElseIf Empty(cA1INSCR)
// 	If SA1->( dbSeek( xFilial("SA1") + cA1CGC ) )
// 		lAchou	:= .T.
// 		oUDLOGFONTE:Write('[criaCliente]ACHOU SA1 ['+xFilial("SA1")+'/'+SA1->A1_COD+'/'+SA1->A1_LOJA+'] POR CNPJ [' + cA1INSCR + ']')
// 	Endif
// Endif
// QrySA1IE->( dbCloseArea() )
// oUDLOGFONTE:Write('[criaCliente]cA1INSCR ' + cA1INSCR)


// If lAchou
// 	oUDLOGFONTE:Write('[criaCliente]ALTERACAO')
// 	cA1COD 		:= SA1->A1_COD
// 	cA1LOJA 	:= SA1->A1_LOJA
// 	nOpc 		:= 4
// Else
// 	oUDLOGFONTE:Write('[criaCliente]INCLUSAO')
// 	cA1COD 	:= SubStr(cA1CGC,1,8)
// 	If Empty(cA1INSCR)
// 		cA1LOJA 	:= StrZero(Val(SubStr(cA1CGC,9,4)),4)
// 		oUDLOGFONTE:Write('[criaCliente]LOJA SEM INSCR: ' + cA1LOJA)
// 	Else
// 		cA1LOJA 	:= Right(cA1INSCR,04)
// 		oUDLOGFONTE:Write('[criaCliente]LOJA COM INSCR: ' + cA1LOJA)
// 	Endif
// EndIf
// aAdd( aSA1Auto,{ "A1_COD"	, cA1COD	,NIL } )
// aAdd( aSA1Auto,{ "A1_LOJA"	, cA1LOJA	,NIL } )

aAdd( aSA1Auto,{ "A1_COD"	, SZC->ZC_COD		,NIL } )
aAdd( aSA1Auto,{ "A1_LOJA"	, SZC->ZC_LOJA		,NIL } )
For nI := 1 To Len(aIntegrN1)
	aAdd( aSA1Auto, { aIntegrN1[nI,1], aIntegrN1[nI,2], NIL } )
Next nI
aAdd( aSA1Auto,{ "A1_LOJA"	, SZC->ZC_LOJA		,NIL } )  //Gatilho A1_CGC sobrepondo
oUDLOGFONTE:Write(VarInfo( 'aSA1Auto: ', aSA1Auto, , .F. ))	

FwClearHlp()
MSExecAuto( {|ER,UD| MATA030(ER,UD)}, aSA1Auto, nOpc )
aErro := FWGetUltHlp()
If lMsErroAuto

	cMsgErr := oAMGENC01:GetAutoGRLog()
	cMsgErr += oAMGENC01:ConvHelp(aErro)
	cMsgErr	+= CRLF + CRLF
	cMsgErr	+= VarInfo( 'aSA1Auto: ', aSA1Auto, , .F. )
	oUDLOGFONTE:Write( '[cMsgErr] ' + cMsgErr )
	
	SA1->( dbSetOrder(3) )
	If SA1->( dbSeek( xFilial("SA1") + SZC->ZC_CGC ) )
		If RecLock('SZC',.F.)
			SZC->ZC_LOJA	:= SA1->A1_LOJA
			SZC->( MsUnlock() )
		Endif
	Endif
	lRet	:= .F.

EndIf

End Sequence




Return( lRet )



/*/{Protheus.doc} criaVend
Cria Vendedor

@type       function
@author     Eurai Rapelli
@since      2024.01.31

@obs     	Atualização 2024.01.31. Eurai Rapelli - #110519 - wTMH Ambipar: INCLUSA?O DE VENDEDORES NO CADASTRO DO CLIENTE (No 202312191332491
/*/
Static Function criaVend(oParseJson)
Local aSA3Auto      := {}
Local aErro         := {}
Local nOpc          := 03


Local cQuery        := ''
Local cMsgErr       := ''
Local cA3CGC       := ''

Local lRet          := .F.
Local oAMGENC01     := AMGENC01():New()
Local cA3COD        := '000001'

Private lMsErroAuto := .F.
Private oJson       := oParseJson



Begin Sequence

If Type("oParseJson:seller") == 'U'
	lRet := .T.; Break
Endif


If Select('QryUDSA3') > 0
	QryUDSA3->( dbCloseArea() )
Endif
cQuery := cCRLF + "SELECT "
cQuery += cCRLF + "		A3_COD "
cQuery += cCRLF + "FROM "
cQuery += cCRLF + RetSqlName('SA3') + " SA3 "
cQuery += cCRLF + "	WHERE "
cQuery += cCRLF + "		A3_FILIAL      = '" + xFilial('SA3') + "' "
cQuery += cCRLF + "		AND A3_XIDVISR  = '" + cValToChar(oJson:seller:id)  + "' "
cQuery += cCRLF + "		AND SA3.D_E_L_E_T_ = ' ' "

MPSysOpenQuery(cQuery,'QryUDSA3')
If QryUDSA3->( !EOF() )
	cA3COD	:= QryUDSA3->A3_COD
	nOpc	:= 04
Endif
QryUDSA3->( dbCloseArea() )



If nOpc == 03
	If Select('QryUDSA3') > 0
		QryUDSA3->( dbCloseArea() )
	Endif
	cQuery := cCRLF + "SELECT "
	cQuery += cCRLF + "		Max(A3_COD)A3_COD "
	cQuery += cCRLF + "FROM "
	cQuery += cCRLF + RetSqlName('SA3') + " SA3 "
	cQuery += cCRLF + "	WHERE "
	cQuery += cCRLF + "		A3_FILIAL      = '" + xFilial('SA3') + "' "
	cQuery += cCRLF + "		AND SA3.D_E_L_E_T_ = ' ' "
	MPSysOpenQuery(cQuery,'QryUDSA3')
	If QryUDSA3->( !EOF() )
		cA3COD	:= Soma1(QryUDSA3->A3_COD)
	Endif
	QryUDSA3->( dbCloseArea() )
	aAdd( aSA3Auto, {"A3_FILIAL"	, xFilial('SA3')					, Nil } )
	aAdd( aSA3Auto, {"A3_COD"		, cA3COD							, Nil } )
	aAdd( aSA3Auto, {"A3_XIDVISR"	, cValToChar(oJson:seller:id) 		, Nil } )
Endif
aAdd( aSA3Auto, {"A3_NOME"		, oJson:seller:name						, Nil } )
aAdd( aSA3Auto, {"A3_NREDUZ"	, oJson:seller:name						, Nil } )
If Type('oJson:seller:address:street') != 'U'
	aAdd( aSA3Auto, {"A3_END"		, oJson:seller:address:street + ', ' + oJson:seller:address:number			, Nil } )
	aAdd( aSA3Auto, {"A3_BAIRRO"	, oJson:seller:address:neighborhood		, Nil } )
	aAdd( aSA3Auto, {"A3_EST"		, oJson:seller:address:city:state:uf 	, Nil } )
	aAdd( aSA3Auto, {"A3_MUN"		, oJson:seller:address:city:state:name 	, Nil } )
	aAdd( aSA3Auto, {"A3_CEP"		, oJson:seller:address:zipcode 			, Nil } )
Endif
If Type('oJson:seller:emails_report[1]') != 'U'
	aAdd( aSA3Auto, {"A3_EMAIL"		, SubStr(oJson:seller:emails_report[1],2,2)	, Nil } )	//"(31) 99156-2513"
Endif
If Type('oJson:seller:phones[1]') != 'U'
	aAdd( aSA3Auto, {"A3_DDDTEL"		, SubStr(oJson:seller:phones[1],2,2)	, Nil } )	//"(31) 99156-2513"
	aAdd( aSA3Auto, {"A3_TEL"			, SubStr(oJson:seller:phones[1],6) 		, Nil } )	//"(31) 99156-2513"
	aAdd( aSA3Auto, {"A3_CEL"			, SubStr(oJson:seller:phones[1],6) 		, Nil } )	//"(31) 99156-2513"
Endif
// If oJson:seller:type == 'física'
// 	aAdd( aSA3Auto, {"A3_TIPO"		, 'F' 								, Nil } )
// Else
// 	aAdd( aSA3Auto, {"A3_TIPO"		, 'J' 								, Nil } )
// Endif
aAdd( aSA3Auto, {"A3_TIPO"			, 'I' 								, Nil } )
If Type('oJson:seller:cpf_cnpj') != 'U'
	cA3CGC	:= oJson:seller:cpf_cnpj
ElseIf Type('oJson:seller:cpf') != 'U'
	cA3CGC	:= oJson:seller:cpf
Else //If Type('oJson:seller:cnpj') != 'U'
	cA3CGC	:= oJson:seller:cnpj
Endif
cA3CGC	:= StrTran(cA3CGC,'.','')
cA3CGC	:= StrTran(cA3CGC,'/','')
cA3CGC	:= StrTran(cA3CGC,'-','')
aAdd( aSA3Auto, {"A3_CGC"			, cA3CGC 										, Nil } )
If Type('oJson:seller:state_register') != 'U'
	aAdd( aSA3Auto, {"A3_INSCR"			, Upper(oJson:seller:state_register) 		, Nil } )
Endif
// oUDLOGFONTE:Write(VarInfo( 'aSA3Auto: ', aSA3Auto, , .F. ))	

FwClearHlp()
MSExecAuto( {|ER,UD| MATA040(ER,UD)}, aSA3Auto, nOpc )
aErro := FWGetUltHlp()
If lMsErroAuto .OR. Len(aErro) > 0

	cMsgErr := oAMGENC01:GetAutoGRLog()
	cMsgErr += oAMGENC01:ConvHelp(aErro)
	cMsgErr	+= CRLF + CRLF
	cMsgErr	+= VarInfo( 'aSA3Auto: ', aSA3Auto, , .F. )
	oUDLOGFONTE:Write( '[cMsgErr] ' + cMsgErr )

	lRet	:= .F.

Else
	If RecLock('SZD',.F.)
		SZD->ZD_VEND1	:= cA3COD
		If Type('oJson:commission') != 'U'
			SZD->ZD_COMIS1	:= oJson:commission
		Endif
		SZD->( MsUnlock() )
	Endif
EndIf

End Sequence




Return( lRet )



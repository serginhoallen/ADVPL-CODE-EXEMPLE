#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "Report.ch"
#Include "Rwmake.ch"
#Include "Topconn.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "Ap5Mail.ch"


/*
| Projeto | ONDACOM
|---------|--------------------------------------------------------------------
| Funcao  | CFAPI002  | Autor | Henrique Martins         | Data | 21/05/2024
|---------|--------------------------------------------------------------------
| Descr.  | Integra็ใo Fornecedores UNIC X PROTHEUS
|         | 
|---------|--------------------------------------------------------------------
| Param.  | NIL
|---------|--------------------------------------------------------------------
| Retorna | NIL
-------------------------------------------------------------------------------
*/

User Function CFAPI002(cEmp,cFil)

	//RpcSetEnv(cEmp, cFilEmp)

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' //Apenas para setar o ambiente.

	CFAPIFOR()

	RESET ENVIRONMENT

Return

Static Function CFAPIFOR()

	local cUrl := "http://unic.comfica.com.br:3000/compras/fornecedores"
	local cGetParms := ""
	local nTimeOut   := 200
	local aHeadStr   := {"Content-Type: application/json"}
	local cHeaderGet := ""
	local cRetorno   := ""
	Local cMessage   := ""
	Local _lVldF     := .T.
	Local lRet       := .T.
	Local lIncOk   := .F.
	Local nX         := 0
	Local aArea      := {} // ARMAZENA รREA CORRENTE
	//Local aHeader    := {} // INFORMAรร•ES DO CABEรALHO
	//Local aItems     := {} // CONJUNTO DE LINHAS
	Local cId, cRazao, cEnd, cMunicip, cBairro, cCep, cNomeFant, cCgc, cTel, cFax, cContato, cEmail, cIso9000, cCodFor, LojaFor, cCodMunc, cEst, cTpFor, cAtivo, cCtaCtb, cFormPg, cBco, cAgencia, cNumCta, cTipoChv,cChavePix
	Local oModel := Nil
	Local cNum := "04019"

	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .T.
	Private oObjJson    := Nil
	Private aErro       := {}

	cRetorno := HttpGet( cUrl , cGetParms, nTimeOut, aHeadStr, @cHeaderGet )

	If !FWJsonDeserialize(cRetorno,@oObjJson)

		MsgStop("Ocorreu erro no processamento do Json")

		Return nil

	endif

	For nX := 1 to LEN(oObjJson)

		//cNum := StrZero((Val(cNum) + 1), 5)

		cCgc := oObjJson[nX]:CNPJ

		cCgc := Strtran(Alltrim(cCgc),'.','')
		cCgc := Strtran(Alltrim(cCgc),'/','')
		cCgc := Strtran(Alltrim(cCgc),'-','')

		_lVldF := VldFor(cCgc) // VALIDA SE O PRODUTO EXISTE NO CADASTRO //

		If !(_lVldF)

			Loop

		Else

			cId       := oObjJson[nX]:id
			cRazao    := If(oObjJson[nX]:RazaoSocial==nil,'',Substr(oObjJson[nX]:RazaoSocial,1,TamSx3("A2_NOME")[1]))
			cEnd      := if(oObjJson[nX]:endereco==nil,'',Substr(oObjJson[nX]:endereco,1,TamSx3("A2_END")[1]))
			cBairro   := If(oObjJson[nX]:bairro==nil,'',Substr(oObjJson[nX]:bairro,1,TamSx3("A2_BAIRRO")[1]))
			cMunicip  := oObjJson[nX]:Cidade
			cCep      := if(oObjJson[nX]:cep==nil,'',oObjJson[nX]:cep)
			cNomeFant := If(oObjJson[nX]:nome_fantasia==nil,Substr(oObjJson[nX]:RazaoSocial,1,TamSx3("A2_NREDUZ")[1]),(Substr(oObjJson[nX]:nome_fantasia,1,TamSx3("A2_NREDUZ")[1])))
			cTel      := oObjJson[nX]:telefone
			cFax      := oObjJson[nX]:fax
			cContato  := oObjJson[nX]:contato
			cEmail    := oObjJson[nX]:E_Mail
			cIso9000  := oObjJson[nX]:iso_9000
			//cCodFor   := GETSXENUM("SA2","A2_COD")
			LojaFor   := "00"
			cCodMunc  := If(oObjJson[nX]:COD_MUNICIPIO==nil,'',oObjJson[nX]:COD_MUNICIPIO)//oObjJson[nX]:cod_municipio
			cEst      := If(oObjJson[nX]:UF==nil,'',oObjJson[nX]:UF)//oObjJson[nX]:estado
			cTpFor    := "J"//oObjJson[nX]:tipo_fornecedor
			cCtaCtb   := "212010013381"
			cFormPg   := If(oObjJson[nX]:FORMA_PAGAMENTO==nil,'',oObjJson[nX]:FORMA_PAGAMENTO)
			cBco      := If(oObjJson[nX]:banco==nil,'',oObjJson[nX]:banco)
			cAgencia  := If(oObjJson[nX]:agencia==nil,'',oObjJson[nX]:agencia)
			cNumCta   := If(oObjJson[nX]:conta==nil,'',oObjJson[nX]:conta) + If(oObjJson[nX]:digito_conta==nil,'',oObjJson[nX]:digito_conta)
			cTipoChv  := "03"
			cChavePix := If(oObjJson[nX]:chave_pix==nil,'',oObjJson[nX]:chave_pix)
			cAtivo    := oObjJson[nX]:ativo

			cCodFor := VLDNUM()

			cCep := Strtran(Alltrim(cCep),'-','')
			cCep := Strtran(Alltrim(cCep),'.','')

			oModel := FwLoadModel("MATA020")
			oModel:SetOperation(MODEL_OPERATION_INSERT)
			oModel:Activate()
			oModel:SetValue("SA2MASTER","A2_COD" ,cCodFor)
			oModel:SetValue("SA2MASTER","A2_LOJA" ,LojaFor)
			oModel:SetValue("SA2MASTER","A2_NOME" ,cRazao)
			oModel:SetValue("SA2MASTER","A2_NREDUZ" ,cNomeFant)
			oModel:SetValue("SA2MASTER","A2_END" ,cEnd)
			oModel:SetValue("SA2MASTER","A2_BAIRRO" ,cBairro)
			oModel:SetValue("SA2MASTER","A2_EST" ,cEst)
			oModel:SetValue("SA2MASTER","A2_MUN" ,cMunicip)
			oModel:SetValue("SA2MASTER","A2_TIPO" ,cTpFor)
			oModel:SetValue("SA2MASTER","A2_COD_MUN" ,cCodMunc)
			oModel:SetValue("SA2MASTER","A2_CEP" ,cCep)
			oModel:SetValue("SA2MASTER","A2_CGC" ,cCgc)
			oModel:SetValue("SA2MASTER","A2_CONTA" ,cCtaCtb)
			oModel:SetValue("SA2MASTER","A2_FORMPAG" ,cFormPg)
			oModel:SetValue("SA2MASTER","A2_BANCO" ,cBco)
			oModel:SetValue("SA2MASTER","A2_AGENCIA" ,cAgencia)
			oModel:SetValue("SA2MASTER","A2_NUMCON" ,cNumCta)
			oModel:SetValue("SA2MASTER","A2_MSBLQL", "2")

			If oModel:VldData()
				oModel:CommitData()
				ConOut("Fornecedor incluido!")

				//Envia e-mail //
				CFENVEML(cCodFor+'-'+LojaFor)
				ConfirmSX8()

				cNum := cNum
				lIncOk:=.T.

			Else
				VarInfo("",oModel:GetErrorMessage())

				aErro := oModel:GetErrorMessage()

				//Monta o Texto que serรก mostrado na tela
				cMessage := "Id do formulario de origem:"  + ' [' + cValToChar(aErro[01]) + '], '
				cMessage += "Id do campo de origem: "      + ' [' + cValToChar(aErro[02]) + '], '
				cMessage += "Id do formulario de erro: "   + ' [' + cValToChar(aErro[03]) + '], '
				cMessage += "Id do campo de erro: "        + ' [' + cValToChar(aErro[04]) + '], '
				cMessage += "Id do erro: "                 + ' [' + cValToChar(aErro[05]) + '], '
				cMessage += "Mensagem do erro: "           + ' [' + cValToChar(aErro[06]) + '], '
				cMessage += "Mensagem da solucaoo: "        + ' [' + cValToChar(aErro[07]) + '], '
				cMessage += "Valor atribuido: "            + ' [' + cValToChar(aErro[08]) + '], '
				cMessage += "Valor anterior: "             + ' [' + cValToChar(aErro[09]) + ']'

				//Mostra mensagem de erro
				ConOut("Erro: " + cMessage)
				lRet := .F.
				RollBackSX8()
			EndIf

			oModel:DeActivate()
			oModel:Destroy()
			oModel := NIL

			If lIncOk
				//U_F885MVC(cCodFor,LojaFor,cTipoChv,cChavePix) // Inclusใo Chave Pix.
			EndIf

			RestArea(aArea) // RESTAURAรรO DA รREA ANTERIOR

		EndIf

	Next nX

Return lRet

// Valida o fornecedor existe na base de dados //

Static Function VldFor(cCodCgc)
	Local cQry := ""
	Local lRet := .T.
	Local xCodCgc := Alltrim(cCodCgc)

	cQry := "SELECT SA2.A2_COD "
	cQry += "FROM "+RetSqlName("SA2")+" SA2 WHERE SA2.D_E_L_E_T_ <> '*' "
	cQry += "AND SA2.A2_FILIAL = '"+xFilial("SA2")+"' "
	cQry += "AND SA2.A2_CGC = '"+xCodCgc+"'"

	Iif(Select("WRKSA2")>0,WRKSA2->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"WRKSA2",.F.,.T.)
	WRKSA2->(dbGoTop())

	If WRKSA2->(!EoF())

		lRet := .F.

	Else

		lRet := .T.

	EndIf

	Iif(Select("WRKSA2")>0,WRKSA2->(dbCloseArea()),Nil)

Return(lRet)

Static Function CFENVEML(_cNumFor)

	Local cEmail   := "contabil@ondacom.com" //UsrRetMail(RetCodUsr())
	Local _cHtml   := ""

	PRIVATE lAuth      := GetMv("MV_RELAUTH",,.T.)
	PRIVATE cMailConta := GetMv("MV_RELACNT",,"")
	PRIVATE cMailServer:= GetMv("MV_RELSERV",,"")
	PRIVATE cMailSenha := GetMv("MV_RELPSW",,"")
	PRIVATE cMailAut   := Left(cMailConta, At("@", cMailConta)-1)
	Private lConect    := .T.

	IF ConectMail()

		_cHtml := '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"> '
		_cHtml += '		<html xmlns="http://www.w3.org/1999/xhtml"> '
		_cHtml += '		<head> '
		_cHtml += '		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" /> '
		_cHtml += '		</head> '
		_cHtml += '		<body>  '
		_cHtml += '		<div id="div_principal" style="background-color:#FFF; border-style:solid; border-color:#CCC;"> '
		_cHtml += '		<table width="100%" border="0"> '
		_cHtml += '		<tr> '
		_cHtml += '		<td><table width="100%" border="0"> '
		_cHtml += '		<tr> '
		_cHtml += '		<td><table width="100%" border="0"> '
		_cHtml += '		<tr> '
		_cHtml += '		<td width="24%"><img src="https://www.sinttel.com.br/wp-content/uploads/2024/05/ONDACOM-%E2%80%93-PROPOSTA-PATRONAL-EMPURRA-REAJUSTE-PARA-SEGUNDO-SEMESTRE.-SINTTEL-REJEITA.png" width="260" height="88" /></td> '
		_cHtml += '		<td width="76%"><P style="text-align:center; font-size:18px; font-weight:bold; font-family:Verdana, Geneva, sans-serif;">AVISO INCLUSรO FORNECEDORES</P></td> '
		_cHtml += '		</tr> '
		_cHtml += '		</table> '
		_cHtml += '		</td> '
		_cHtml += '		</tr> '
		_cHtml += '		<tr> '
		_cHtml += '		<td><table width="100%" border="0"> '
		_cHtml += '		<tr> '
		_cHtml += '		<td width="30%" style="font-weight:bold;">CODIGO FORNECEDOR:</td> '
		_cHtml += '		<td width="70%" style="font-weight:bold;">'+_cNumFor+'</td> '
		_cHtml += '		</tr> '
		_cHtml += '		<tr> '
		_cHtml += '		<td style="font-weight:bold;"></td> '
		_cHtml += '		<td style="font-weight:bold;"></td> '
		_cHtml += '		</tr> '
		_cHtml += '		</table> '
		_cHtml += '		<p style="text-align:center;">&nbsp;</p> '
		_cHtml += '		<p style="text-align:center; font-weight:bold; color:#111;" >Prezados, (Integra็ใo UNIC) - Fornecedor incluํdo no sistema, aguardando valida็ใo&nbsp; &nbsp;.</p> '
		_cHtml += '		<p style="text-align:center;">&nbsp;</p> '
		_cHtml += '		</td> '
		_cHtml += '		</tr> '
		_cHtml += '		</table> '
		_cHtml += '		</td>  '
		_cHtml += '		</tr> '
		_cHtml += '		</table>  '
		_cHtml += '		</div>  '
		_cHtml += '		</body>  '
		_cHtml += '		</html>  '

		SyEnvMail(_cHtml,cEmail)

	Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConectMailบAutor  ณJuliana Carvalho    บ Data ณ  18/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao responsavel por conectar no servidor de e-mail       บฑฑ
ฑฑบ          ณautenticar conta                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function ConectMail()

	ConectServer()

Return lConect


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConectServerบAutor ณJuliana Carvalho   บ Data ณ  18/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao responsavel por conectar no servidor de e-mail       บฑฑ
ฑฑบ          ณautenticar conta                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function ConectServer()

	If !Empty(cMailServer) .And. !Empty(cMailConta) .And. !Empty(cMailSenha)
		CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lConect
		// Autenticacao da conta de e-mail
		If lConect
			If lAuth
				lConect := MailAuth(cMailConta,cMailSenha)
			EndIf

			If !lConect
				lConect := MailAuth(cMailAut,cMailSenha)
			EndIf
		Endif
	Else
		//Erro na autenticacao da conta
		GET MAIL ERROR cError
		ConOut(cError)

	Endif

Return



/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
	ฑฑณPrograma  ณSyEnvMail ณ Autor ณ  Rodrigo T. da Silva  ณ Data ณ 31/10/06 ณฑฑ
	ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
	ฑฑณDescri…o ณ Envia por e-mail o relatorio                               ณฑฑ
	ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
	ฑฑณUso       ณ Especifico                                                 ณฑฑ
	ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function SyEnvMail(_cHtml,cEmail)

	Local lResult    := .T.
	Local cError     := ""
	Local cTo        := ""
	Local cSubject   := "(Integracao UNIC) - Cadastro de Fornecedores aguardando liberacao"

	cTo:= RTrim(cEmail) //+ ";henrique.martins@conectaerp.com.br"

	SEND MAIL  				;
		FROM       cMailConta	;
		TO		   cTo			;
		SUBJECT	   cSubject		;
		BODY	   _cHtml		;
		RESULT	   lResult


	If !lResult
		//Erro no Envio do E-Mail.
		GET MAIL ERROR cError
		ConOut(cError)
	EndIf

Return


Static Function VLDNUM()

	Local _cAlias  := GetNextAlias()
	Local cCodFor :=  "U00000"
	Local _QrySa2a := ""

	_QrySa2a := "SELECT TOP 1 A2_COD "
	_QrySa2a += "FROM "+RetSqlName("SA2")+" SA2 WHERE A2_FILIAL = '"+xFilial("SA2")+"' AND SA2.D_E_L_E_T_ <> '*' AND A2_LOJA = '00' AND A2_COD LIKE 'U%' AND A2_COD NOT IN ('UNIAO') ORDER BY SA2.R_E_C_N_O_ DESC "

	Iif(Select(_cAlias)>0,(_cAlias)->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,_QrySa2a),_cAlias,.F.,.T.)
	(_cAlias)->(dbGoTop())

	If (_cAlias)->(!EoF())

		cCodFor := "U"+StrZero((Val(Substr((_cAlias)->A2_COD,2,5)) + 1), 5)

	Else

		cCodFor := "U"+StrZero((Val(substr(cCodFor,2,5)) + 1), 5)

	EndIf

Return(cCodFor)

//-----------------------------------------------------------------
//Fun็ใo de usuแrio para inclusใo de chave PIX para fornecedor via execauto (MVC)
//-----------------------------------------------------------------
 
User Function F885MVC(cFornec As Character, cForLoja As Character, cTipoChv As Character, cChavePix As Character)
 
   Local oModel      := Nil
 
   Default cFornec   := ""
   Default cForLoja  := ""
 
   DbSelectArea("SA2")
   SA2->(DbSetOrder(1))
 
   If SA2->(DBSeek(xFilial("SA2") + cFornec + cForLoja))
      oModel := FwLoadModel("FINA885")
      oModel:SetOperation(MODEL_OPERATION_INSERT)
      oModel:Activate()
 
      oModel:SetValue("FORMCAB","F72_FILIAL", xFilial("SA2"))
      oModel:SetValue("FORMCAB","F72_COD"   , cFornec)
      oModel:SetValue("FORMCAB","F72_LOJA"  , cForLoja)
      oModel:SetValue("FORMCAB","F72_NOME"  , SA2->A2_NOME)
 
      oModel:SetValue("FORDETAIL", "F72_TPCHV" , cTipoChv)
      oModel:SetValue("FORDETAIL", "F72_CHVPIX", cChavePix)
      oModel:SetValue("FORDETAIL", "F72_ACTIVE", "1")
       
      If oModel:VldData()
         oModel:CommitData()
         //MsgInfo("Registro INCLUอDO!", "Aten็ใo")
      Else
         VarInfo("",oModel:GetErrorMessage())
      EndIf
 
      oModel:DeActivate()
      oModel:Destroy()
      oModel := NIL
   EndiF
 
Return Nil


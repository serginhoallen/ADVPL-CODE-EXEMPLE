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
| Funcao  | CFAPI001  | Autor | Henrique Martins         | Data | 18/05/2024
|---------|--------------------------------------------------------------------
| Descr.  | Integra็ใo Produtos UNIC X PROTHEUS
|         | 
|---------|--------------------------------------------------------------------
| Param.  | NIL
|---------|--------------------------------------------------------------------
| Retorna | NIL
-------------------------------------------------------------------------------
*/

User Function CFAPI001(cEmp,cFil)

	//RpcSetEnv(cEmp, cFil)
	
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' //Apenas para setar o ambiente.

	CFAPIPRD()

	RESET ENVIRONMENT

Return

Static Function CFAPIPRD()
	local cUrl := "http://unic.comfica.com.br:3000/compras/materiais"
	local cGetParms := ""
	local nTimeOut   := 200
	local aHeadStr   := {"Content-Type: application/json"}
	local cHeaderGet := ""
	local cRetorno   := ""
	Local _lVldP     := .T.
	Local nX         := 0
	Local aArea      := {} // ARMAZENA รREA CORRENTE
	Local aHeader    := {} // INFORMAรร•ES DO CABEรALHO
	Local aItems     := {} // CONJUNTO DE LINHAS
	//Local lMsErroAuto := .F.
	Local cDesc, cCod, cTipo, cUM, cLocPad, cCEME

	Private lMsHelpAuto := .T.
	Private oObjJson    := Nil
    Private aErro       := {}

	cRetorno := HttpGet( cUrl , cGetParms, nTimeOut, aHeadStr, @cHeaderGet )

	If !FWJsonDeserialize(cRetorno,@oObjJson)

		MsgStop("Ocorreu erro no processamento do Json")

		Return nil

	endif

	For nX := 1 to LEN(oObjJson)

		_lVldP := VldProd(oObjJson[nX]:codmat) // VALIDA SE O PRODUTO EXISTE NO CADASTRO //

		If !(_lVldP)

			Loop

		Else

			//Pegando o modelo de dados, setando a operaรงรฃo de inclusรฃo
			oModel := FWLoadModel("MATA010")
			oModel:SetOperation(3)
			oModel:Activate()

			cCod    := oObjJson[nX]:codmat
			cDesc   := alltrim(oObjJson[nX]:descricao)
			cTipo   := "MC"//oObjJson[nX]:codmat
			cUM     := oObjJson[nX]:unid
			cLocPad := "01" // oObjJson[nX]:armazem
			cCEME   := oObjJson[nX]:descricao
			cNcm    := oObjJson[nX]:pos_ipi_ncm
            cCtactb := oObjJson[nX]:conta_contabil
			//cGrpTrib := IIF(nPotencia > 75000,"000115","000112")

			If Empty(cNcm) .or. Empty(cCtactb)
				Loop
			EndIf

			//Pegando o model e setando os campos
			oSB1Mod := oModel:GetModel("SB1MASTER")
			oSB1Mod:SetValue("B1_COD"    , cCod      )
			oSB1Mod:SetValue("B1_DESC"   , cDesc     )
			oSB1Mod:SetValue("B1_TIPO"   , cTipo     )
			oSB1Mod:SetValue("B1_UM"     , cUM       )
			oSB1Mod:SetValue("B1_LOCPAD" , cLocPad   )
			oSB1Mod:SetValue("B1_POSIPI" , cNcm      )
			oSB1Mod:SetValue("B1_ORIGEM" , "0"       )
            oSB1Mod:SetValue("B1_CONTA"  , cCtactb   )
			oSB1Mod:SetValue("B1_MSBLQL" , "1"   )
			//oSB1Mod:SetValue("B1_GRUPO"  , "0075"    )
			//oSB1Mod:SetValue("B1_COMIS"  , 3         )
			//oSB1Mod:SetValue("B1_GRTRIB" , cGrpTrib  )

//Setando o complemento do produto
			oSB5Mod := oModel:GetModel("SB5DETAIL")
			If oSB5Mod != Nil
				oSB5Mod:SetValue("B5_CEME"   , cCEME     )
			EndIf

//Se conseguir validar as informaรงรตes
			If oModel:VldData()

				//Tenta realizar o Commit
				If oModel:CommitData()
					lOk := .T.
					//Se nรฃo deu certo, altera a variรกvel para false
				Else
					lOk := .F.
				EndIf

//Se nรฃo conseguir validar as informaรงรตes, altera a variรกvel para false
			Else
				lOk := .F.
			EndIf

//Se nรฃo deu certo a inclusรฃo, mostra a mensagem de erro
			If ! lOk
				//Busca o Erro do Modelo de Dados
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
				lRet := .F.
				ConOut("Erro: " + cMessage)
			Else
				lRet := .T.
				ConOut("Produto incluido!")

				CFENVEML(cCod + ' - ' +cDesc)
			EndIf

//Desativa o modelo de dados
			oModel:DeActivate()

			RestArea(aArea) // RESTAURAรรO DA รREA ANTERIOR

		EndIf

	Next nX

Return(.T.)

Static Function VldProd(cCodPro)
	Local cQry := ""
	Local lRet := .T.
	Local xCodPro	:= Alltrim(cCodPro)

	cQry := "SELECT SB1.B1_COD, B1_UM "
	cQry += "FROM "+RetSqlName("SB1")+" SB1 WHERE SB1.D_E_L_E_T_ <> '*' "
	cQry += "AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
	cQry += "AND SB1.B1_COD = '"+xCodPro+"'"

	Iif(Select("WRKSB1")>0,WRKSB1->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"WRKSB1",.F.,.T.)
	WRKSB1->(dbGoTop())

	If WRKSB1->(!EoF())

		lRet := .F.

	Else

		lRet := .T.

	EndIf

	Iif(Select("WRKSB1")>0,WRKSB1->(dbCloseArea()),Nil)

Return(lRet)

Static Function CFENVEML(_cCodProd)

	Local cEmail   := "henrique.martins@hdthink.com.br;contabil@ondacom.com" //UsrRetMail(RetCodUsr())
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
		_cHtml += '		<td width="76%"><P style="text-align:center; font-size:18px; font-weight:bold; font-family:Verdana, Geneva, sans-serif;">AVISO INCLUSรO PRODUTO</P></td> '
		_cHtml += '		</tr> '
		_cHtml += '		</table> '
		_cHtml += '		</td> '
		_cHtml += '		</tr> '
		_cHtml += '		<tr> '
		_cHtml += '		<td><table width="100%" border="0"> '
		_cHtml += '		<tr> '
		_cHtml += '		<td width="30%" style="font-weight:bold;">CODIGO PRODUTO: </td> '
		_cHtml += '		<td width="70%" style="font-weight:bold;">'+_cCodProd+'</td> '
		_cHtml += '		</tr> '
		_cHtml += '		<tr> '
		_cHtml += '		<td style="font-weight:bold;"></td> '
		_cHtml += '		<td style="font-weight:bold;"></td> '
		_cHtml += '		</tr> '
		_cHtml += '		</table> '
		_cHtml += '		<p style="text-align:center;">&nbsp;</p> '
		_cHtml += '		<p style="text-align:center; font-weight:bold; color:#111;" >Prezados, (Integra็ใo UNIC) - Produto incluํdo no sistema, aguardando valida็ใo&nbsp; &nbsp;.</p> '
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
	Local cSubject   := "(Integracao UNIC) - Cadastro de produtos aguardando liberacao"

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

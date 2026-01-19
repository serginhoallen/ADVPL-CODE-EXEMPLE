#INCLUDE 'TOTVS.CH'
#INCLUDE 'RESTFUL.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ OP003  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao que adiciona a rota (ipServer)/rest/OP001 no		  ¦¦¦    
¦¦¦webservice, recebe o JSON e valida ele, apos validacao envia para      ¦¦¦ 
¦¦¦funcao OP002 que executa as operacoes de escrita no Protheus           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Debugger da rota OP001												  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


#DEFINE STR001 'Rota_OpenRoadXProtheus_Financeiro'

/*/{Protheus.doc} RFAT001
Classe REST para inclusão de Pedido de Venda e geração do seu Documento de Saída Correspondente.
@type Classe Rest
@author Elton Teodoro Alves
@since 27/11/2017
@version 12.1.17
/*/
WSRESTFUL OP003 DESCRIPTION STR001 FORMAT APPLICATION_JSON

WSMETHOD POST DESCRIPTION STR001 WSSYNTAX '/OP003'

END WSRESTFUL

/*/{Protheus.doc} POST
Método POST do Web Service Rest
@type Method POST
@author Elton Teodoro Alves
@since 27/11/2017
@version 12.1.17
/*/
WSMETHOD POST WSSERVICE OP003

	//Parametros
	local lLogJson := GetMv("MV_XOPJSON",,.F.)//Habilita Log dos JSON integracao Open X Protheus  

	local oJson := Nil
	local aValid := {}
	Local lRet    := .T.

	local lData := .T.

	local cJsonRes := ""

	Local dBkpDt  := dDataBase

	private ParcProv := ""

	private cError := ""
	Private cEvento := ""

	Private	lMsErroAuto		:=	.F.
	Private	lMsHelpAuto		:=	.T.
	Private	lAutoErrNoFile	:=	.F.

	Private gwDtCont := StoD("")
	Private gwCCusto := ""

	Private gwDtGeracao := StoD("")
	Private gwHrGeracao := ""

	Private gwEmissao := Date()

	Private cRequest := ""
	Private gwCodPrc := ""

	Private gwBcoOrig := ""
	Private	gwAgOrig  := ""
	Private	gwCtOrig  := ""


	/*Escrita do Log Principal*/
	u_GwLog("\openroad\OP001.log","Inicio do Programa OP001")

	::SetContentType("application/json")
	//cRequest recebe o conteudo do JSON
	cRequest := ::GetContent()

	/*Escrita do Log Principal*/
	u_GwLog("\openroad\OP001.log",cRequest)

	If FWJsonDeserialize( cRequest, @oJson )

		//Validar o JSON
		/*aValid := u_fValidJson(oJson)
		//lRet := aValid[1]
		//cError := aValid[2]

		if !lRet
		//Escrita do Log Principal
		u_GwLog("\openroad\OP001.log",cEvento + cError)
		endif*/
		
		gwCodPrc := "P" + right(alltrim(oJson:PRACA),2)

		/*Carrega a o Centro de Custo conforme a praca enviada*/
		DbSelectArea("CTT")
		if CTT->(DbOrderNickname("IDPRACA"))
			if CTT->(DbSeek(oJson:PRACA,.F.))
				gwCCusto := CTT->CTT_CUSTO
			else	//Erro centro de custo nao encontrado
				cEvento := '993'
				cError := "Praca:" + alltrim(oJson:PRACA)+ " sigla: " +alltrim(oJson:SIGLA)+" nao vinculada a um centro de custo"
				cAssunto := "Erro no indice da tabela CTT"
				U_fEmail(cAssunto,cError,,cEvento)

				u_GwLog("\openroad\OP001.log",cEvento + cError)

				lRet := .F.
			endif
		else //Erro nickname do indice nao encontrado
			cEvento := '994'
			cError := "Indice IDPRACA nao existe na SIX"
			cAssunto := "Erro no indice da tabela CTT"
			U_fEmail(cAssunto,cError,,cEvento)
			u_GwLog("\openroad\OP001.log",cEvento + cError)
			lRet := .F.
		endif
		

		/*Carrega a Data Contabil*/
		gwDtCont := StoD(SubStr(oJson:DTCONTABIL,7,4)+SubStr(oJson:DTCONTABIL,4,2)+SubStr(oJson:DTCONTABIL,0,2))
		gwDtGeracao := StoD(SubStr(oJson:DTGERACAO,7,4)+SubStr(oJson:DTGERACAO,4,2)+SubStr(oJson:DTGERACAO,0,2))
		gwHrGeracao := SubStr(oJson:DTGERACAO,12,8)

		gwEmissao := DaySub(gwDtGeracao,2) //Subtrair 2 dias da data de geracao

		//Verificar se a data contabil e (Data de Geracao - 2)
		if gwDtCont > gwEmissao .and. lRet
			u_GwLog("\openroad\OP001.log","Data contabil: " +DtoC(gwDtCont)+" superior a (data de geracao - 2):" +DtoC(gwEmissao)+ " por isso nao sera gravado no Protheus.")
			u_GwLog("\openroad\OP001.log","Finalizado importacao com sucesso!")
			::SetResponse(EncodeUtf8('{"errorCode":0,"errorMessage":"Operation completed successfully" }'))
			dDataBase := dBkpDt
			lRet :=  .T.
		endif

		//Escrever arquivo de Log do JSON
		if lLogJson .and. lRet
			cPath   := "\openroad\json\"
			cNomeArq  := "Json-dtIn_"+DtoS(date())+'-'+strtran(time(),':','-')+'_'+gwCodPrc+'-'+DtoS(gwDtCont)+ ".txt"
			cFile := cPath + cNomeArq

			u_GwLog(cFile,cRequest)
		endif

		//Verifca se a data de geracao e superior a maior data de geracao por data contabil
		lData := u_fVerData(gwDtCont,gwDtGeracao,gwHrGeracao)

		if !lData .and. lRet
			//Escrita do log Principal
			u_GwLog("\openroad\OP001.log",cEvento + cError)

			lRet := .F.
		endif

	Else
		cError := 'The system could not parse the json'


		/*Envio de E-mail*/
		cEvento := '991'
		cAssunto := "O sistema nao conseguiu realizar o parse"

		/*Escrita do Log Principal*/
		u_GwLog("\openroad\OP001.log",cEvento + cAssunto)

		cPath   := "\openroad\"
		cNomeArq  := "Json-dtIn_"+DtoS(date())+'-'+strtran(time(),':','-')+".txt"
		cFile := cPath + cNomeArq

		u_GwLog(cFile,cRequest)

		U_fEmail(cAssunto,"O sistema nao conseguiu realizar o parse do JSON, segue o arquivo em anexo",cFile,cEvento)

		lRet := .F.

	endif

	//Se as validacoes foram executadas corretamente
	if lRet
		//Executa as rotinas do JSON
		lRet := U_OP002(oJson)
	endif

	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado importacao com sucesso!")
		::SetResponse(EncodeUtf8('{"errorCode":0,"errorMessage":"Operation completed successfully" }'))
		dDataBase := dBkpDt
	else
		EncodeUtf8((cError))
		SetRestFault(200, cError,.T.) 
	endif

Return lRet



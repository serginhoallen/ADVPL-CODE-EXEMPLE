#Include 'Protheus.ch'
#include 'totvs.ch'
#include "RESTFUL.ch"
#INCLUDE 'RWMAKE.CH'
#Define  CRLF Chr(13)+Chr(10)

// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                                    ##
// ------------------------------------------------------------------------------- ##
// Referencia: RDFUNC.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | DANIEL ASSIS                                      ##
// Data......: 04/01/2021                                                          ##
// Objetivo..: Pacote de funções referentes a API Filtro com Browser  dos contatos marcados para envio Empresa de API ##
//           : Podendo desmarcar, e confirma e envio, retona com os contatos       ##
//           : enviados e registrados por email e apos os contatos negados.        ##
// ##################################################################################


User Function RDGETID(cUUID)  // Fução que  verifica se o Lead tem um Dono (retorno sempre .T. caso o UUID do Lead exista)
	// Falta tratar o conteudo do Ower ( dados do Dono)
	Local lRet:=.F.
	Local cResponse := ''
	Local cUrl :="https: //api.rd.services/platform/contacts/"
	Local aHeadStr   := {}
	Local cRdToken := U_PegaTK('000001')
	Local cHeaderRet := ''
	aHeadStr   := {"Content-Type: application/json","Authorization: Bearer " + cRdToken }
	if len(alltrim(cUUID))>0
		cResponse := HTTPQuote(cUrl + cUUID + '/funnels/default', 'GET','','',120,aHeadStr,@cHeaderRet)
		aTrHeader := U_TrataHD(cHeaderRet,.F.)
		if !(aTrHeader[1][1]) .and. left(aTrHeader[1,2],3) = '401'
			U_RFTK(cResponse,cHeaderRet,@cRdToken)
			cHeaderRet := ''
			aHeadStr  := {"Content-Type: application/json","Authorization: Bearer "+cRdToken }
			cResponse := HTTPQuote(cUrl + cUUID + '/funnels/default', 'GET','','',120,aHeadStr,@cHeaderRet)
			aTrHeader := U_TrataHD(cHeaderRet,.F.)
		endif
		//Memowrit('C:\temp\RD_'+FWTimeStamp()+'_GETID_RET_GET_FUNNELS_EMAIL.txt',cResponse)
		//Memowrit('C:\temp\RD_'+FWTimeStamp()+'_GETID_RET_GET_HEAD_FUNNELS_MAIL.txt',cHeaderRet)
		nCodRet:=val(left(aTrHeader[1,2],3))
		if nCodRet == 200
			lRet := .T.
		endif
	endif
Return(lRet)

// MAQUINAS AGRICOLAS JACTO S A

User Function RDPUTID(cUUID,cVndEmail)  // Função para gravar o Owner/Dono (Funnel) do lead (contato)
	Local lRet:=.F.
	Local aTrHeader :={}
	Local cResponse := ''
	Local cUrl :="https: //api.rd.services/platform/contacts/"
	Local aHeadStr   := {}
	Local cRdToken := u_PegaTK('000001')
	Local cHeaderRet := ''
	Local cBody := ''
	aCab   :=  {"lifecycle_stage", "opportunity" , "contact_owner_email"}
	aLin   := {{'Lead', 0, alltrim(cVndEmail)}}
	cBody := U_RDJSON( { aCab, aLin} )
//    MEMOWRIT("C:\TEMP\RDPUTID _FUNNEL_Json"+cUUID+".TXT",cBody)
	aHeadStr   := {"Content-Type: application/json","Authorization: Bearer " + cRdToken }
	if len(alltrim(cUUID))>0
		cHeaderRet := ''
		cResponse := HTTPQuote(cUrl + 'uuid:'+cUUID + '/funnels/default', 'PUT','',cBody,120,aHeadStr,@cHeaderRet)
		//      Memowrit('C:\temp\RD_'+FWTimeStamp()+'_PUTID_RET_PUT_FUNNEL_1.txt',cResponse)
		//      Memowrit('C:\temp\RD_'+FWTimeStamp()+'_PUTID_RET_PUT_HEAD_FUNNEL_1.txt',cHeaderRet)
		aTrHeader := U_TrataHD(cHeaderRet,.F.)
		if !(aTrHeader[1][1]) .and. left(aTrHeader[1,2],3) = '401'
			U_RFTK(cResponse,cHeaderRet,@cRdToken)
			cHeaderRet := ''
			aHeadStr  := {"Content-Type: application/json","Authorization: Bearer "+cRdToken }
			cResponse := HTTPQuote(cUrl + 'uuid:'+cUUID + '/funnels/default', 'PUT','',cBody,120,aHeadStr,@cHeaderRet)
			//Memowrit('C:\temp\RD_'+FWTimeStamp()+'_PUTID_RET_PUT_FUNNEL_2RTK.txt',cResponse)
			// Memowrit('C:\temp\RDP_'+FWTimeStamp()+'_UTID_RET_PUT_HEAD_FUNNEL_2RTK.txt',cHeaderRet)
			aTrHeader := U_TrataHD(cHeaderRet,.F.)
		endif
		nCodRet:=val(left(aTrHeader[1,2],3))
		if nCodRet == 200
			lRet := .T.
		endif
	endif
Return(lRet)


User Function RDGET(cEmail)  // Função que verifica se o E-mail(Lead) já está cadastrado
	Local lRet:=.F.
	Local cResponse := ''
	Local cUrl :="https://api.rd.services/platform/contacts/"
	Local aHeadStr   := {}
	Local cRdToken := u_PegaTK('000001')
	Local cHeaderRet := ''
	aHeadStr   := {"Content-Type: application/json","Authorization: Bearer " + cRdToken }
	if len(alltrim(cEmail))>0
		cResponse := HTTPQuote(cUrl + 'email:' + cEmail, 'GET','','',120,aHeadStr,@cHeaderRet)
		aTrHeader := U_TrataHD(cHeaderRet,.F.)
		if !(aTrHeader[1][1]) .and. left(aTrHeader[1,2],3) = '401'
			U_RFTK(cResponse,cHeaderRet,@cRdToken)
			aHeadStr   := {"Content-Type: application/json","Authorization: Bearer "+cRdToken }
			cResponse := HTTPQuote(cUrl + 'email:' + cEmail, 'GET','','',120,aHeadStr,@cHeaderRet)
			aTrHeader := U_TrataHD(cHeaderRet,.F.)
		endif
//        Memowrit('C:\temp\RD_'+FWTimeStamp()+'_GET_RET_GET_EMAIL.txt',cResponse)
//        Memowrit('C:\temp\RD_'+FWTimeStamp()+'_GET_RET_GET_HEAD_MAIL.txt',cHeaderRet)
		nCodRet:=val(left(aTrHeader[1,2],3))
		if nCodRet == 200
			lRet := .T.
		endif
	endif
Return(lRet)

User Function RDGRAVA(cPostPR,cEmail,cHeaderRet,cResponse)
	Local cRetID := 'NOID'
	Local c1PostP
	Local aTrHeader
	Local cRdToken := u_PegaTK('000001')
	Local cUrl :="https://api.rd.services/platform/contacts/"
	Local aHeadStr   := {"Content-Type: application/json","Authorization: Bearer "+cRdToken }
	c1PostP := FwNoAccent(cPostPR)
	U_RDPATCH(cUrl+"email:"+cEmail,c1PostP,aHeadStr,@cHeaderRet,@cResponse,@aTrHeader)
	aTrHeader := U_TrataHD(cHeaderRet)
	if !(aTrHeader[1][1]) .and. left(aTrHeader[1,2],3) = '401'
		U_RFTK(cResponse,cHeaderRet,@cRdToken)
		// MemoWrit('C:\TEMP\NOVOTOKEN_'+FWTimeStamp()+'_.TXT',cRdToken)
		aHeadStr   := {"Content-Type: application/json","Authorization: Bearer "+cRdToken }
		U_RDPATCH(cUrl+"email:"+cEmail,c1PostP,aHeadStr,@cHeaderRet,@cResponse,@aTrHeader)
		aTrHeader := U_TrataHD(cHeaderRet)
	endif
	if !(aTrHeader[1][1]) .or. left(aTrHeader[1,2],3) <> '200'
		Return("NOID")
	else
		cRetID:=u_TrRDRET(cResponse)
	endif
Return(cRetID)


User function RDPATCH(XcUrl,c1PostP,aHeadStr,cHeaderRet,cResponse,aTrHeader)  //  Função que executa a Requisição HTTP de Patch - inclusão do Lead
//    Memowrit('C:\temp\RD_'+FWTimeStamp()+'_PATCH_ENV_PATCH_EMAIL_'+FWTimeStamp()+'_ONLY_URL.txt',XcUrl)
//    Memowrit('C:\temp\RD_'+FWTimeStamp()+'_PATCH_ENV_patch_'+FWTimeStamp()+'.txt',c1PostP )
	cResponse := HTTPQuote(XcUrl ,"PATCH" ,'',c1PostP,120,aHeadStr,@cHeaderRet)
	// Memowrit('C:\temp\RD_'+FWTimeStamp()+'_PATCH_RET_patch_'+FWTimeStamp()+'.txt',cResponse)
	// Memowrit('C:\temp\RD_'+FWTimeStamp()+'_PATCH_RET_header_patch_'+FWTimeStamp()+'.txt',cHeaderRet)
	aTrHeader := U_TrataHD(cHeaderRet)
Return

User Function LECLIRD()   // Atualiza a tabela de Clientes(SA1) o UUID Registrado na RDSataion, usndo como chave o CNPJ RD_LECLI FOI MODIFICADO PARA LECLIRD 20/01/2021
	Local aArea     := getarea()
	Local cArquivo  := "C:\TEMP\LEADHDA.CSV"
	Local aDados    := {}
	Local aCampos   := {}
	Local lPml      := .T.
	Local nTamLinha := 0
	Local nLinhas   := 0
	Local nTamArq   := 0
	Local nHdl
	Local cMsg
	Local cEmail
	Local cCnpj
	Local cLinha
	Alert("Função para carregar o UUID da RD Station para os clientes do Protheus" + CRLF + "Será usado o Arquivo C:\TEMP\LEADHDA.CSV")
	If !file(cArquivo)
		Aviso("Arquivo","Arquivo não selecionado ou invalido.",{"Sair"},1)
		Return
	Else
		//+---------------------------------------------------------------------+
		//| Abertura do arquivo texto                                           |
		//+---------------------------------------------------------------------+
		nHdl := fOpen(cArquivo)
		If nHdl == -1
			IF FERROR()== 516
				ALERT("Feche a planilha que gerou o arquivo.")
			EndIF
		EndIf
		//+---------------------------------------------------------------------+
		//| Verifica se foi possível abrir o arquivo                            |
		//+---------------------------------------------------------------------+
		If nHdl == -1
			cMsg := "O arquivo de nome "+cArquivo+" nao pode ser aberto! Verifique os parametros."
			MsgAlert(cMsg,"Atencao!")
			Return
		Endif

		//+---------------------------------------------------------------------+
		//| Posiciona no Inicio do Arquivo                                      |
		//+---------------------------------------------------------------------+
		FSEEK(nHdl,0,0)

		//+---------------------------------------------------------------------+
		//| Traz o Tamanho do Arquivo TXT                                       |
		//+---------------------------------------------------------------------+
		nTamArq:=FSEEK(nHdl,0,2)

		//+---------------------------------------------------------------------+
		//| Posicona novamemte no Inicio                                        |
		//+---------------------------------------------------------------------+
		FSEEK(nHdl,0,0)

		//+---------------------------------------------------------------------+
		//| Fecha o Arquivo                                                     |
		//+---------------------------------------------------------------------+
		fClose(nHdl)
		FT_FUse(cArquivo)  //abre o arquivo
		FT_FGOTOP()         //posiciona na primeira linha do arquivo
		nTamLinha := Len(FT_FREADLN()) //Ve o tamanho da linha
		FT_FGOTOP()

		//+---------------------------------------------------------------------+
		//| Verifica quantas linhas tem o arquivo                               |
		//+---------------------------------------------------------------------+
		nLinhas := nTamArq/nTamLinha

		ProcRegua(nLinhas)
		//+---------------------------------------------------------------------+
		//| Ler todo o arquivo enquanto não for o final dele                     |
		//+---------------------------------------------------------------------+
		nNume:=0
		While !FT_FEOF()

			nNume++
			clinha := FT_FREADLN()
			IncProc('Importando Linha: '+clinha)

			If lPml
				aCampos := Separa(cLinha,";",.T.)
				lPml := .F.
			Else
				aDados:=Separa(cLinha,";",.T.)
				cEmail:=(aDados[1])
				cCnpj:= (aDados[2])
				cUuid:= (aDados[3])
				cCnpj:=strtran(cCnpj,'-','')
				cCnpj:=strtran(cCnpj,'.','')
				cCnpj:=strtran(cCnpj,'/','')
				cCnpj:=strtran(cCnpj,'|','')
				cCnpj:=strtran(cCnpj,'_','')
				dbSelectArea('SA1')
				Dbsetorder(3)
				if Dbseek(xfilial('SA1')+cCnpj)
					if RecLock("SA1", .F.)
						// SA1->(A1_OKRD) := "OKRD"
						SA1->(A1_RD_UUID) := cUuid
						MsunLock()
						//     Alert("Updating Lead -> "+ SA1->A1_CONTATO)--ALTERAÇÃO DE A1_NOME PARA A1_CONTATO
					endif
				endif
			EndIf
			FT_FSKIP()
		EndDo
		FT_FUse()
		fClose(nHdl)
		Aviso("Atenção","Importação com exito!",{"Ok"},1)
	EndIf
	RestArea(aArea)
	Alert("Terminado !")
Return

User Function TrRDRET(cTXTJon)
	Local cRetID:= 'NOID'
	local oJson := JsonObject():new()
	Local ret := oJson:FromJson(cTXTJon)
	if ValType(ret) == "U"
		if valtype(oJson['uuid']) <> 'U'
			cRetID := cValToChar(oJson['uuid'])
		endif
	endif
	FreeObj(oJson)
Return(cRetID)


User Function TrataHD(cHeaderRet,lShwMsg)
	Local aHeadOk:={}
	Local lRet
	Default lShwMsg := .F.
	aHeadOk:=U_ChKHead(cHeaderRet)
	if  Len(aHeadOk)>0
		lRet:=aHeadOk[1,1]
		if !(lRet) .and. lShwMsg
			MsgBox("Falha na Requsiição de WebService." + aHeadOk[1,2]+' '+ aHeadOk[1,3] , "LEEF API", "ALERT")
		endif
	endif
	if len(aHeadOk) == 0
		aadd(aHeadOk,{.F.,'888 - Não Identificado',''})
	endif
return(aHeadOk)



User Function RDSX1(aPerg, cPerg)  // Função que atualiza a SX1 (Perguntas)
	Local aArea     := GetArea()
	Local nX        := 0
	Local nY        := 0
	Local aCpoPerg  := {}
	aadd( aCpoPerg, 'X1_ORDEM'   ) // 01
	aadd( aCpoPerg, 'X1_PERGUNT' ) // 02
	aadd( aCpoPerg, 'X1_PERSPA'  ) // 03
	aadd( aCpoPerg, 'X1_PERENG'  ) // 04
	aadd( aCpoPerg, 'X1_VARIAVL' ) // 05
	aadd( aCpoPerg, 'X1_TIPO'    ) // 06
	aadd( aCpoPerg, 'X1_TAMANHO' ) // 07
	aadd( aCpoPerg, 'X1_DECIMAL' ) // 08
	aadd( aCpoPerg, 'X1_PRESEL'  ) // 09
	aadd( aCpoPerg, 'X1_GSC'     ) // 10
	aadd( aCpoPerg, 'X1_VALID'   ) // 11
	aadd( aCpoPerg, 'X1_VAR01'   ) // 12
	aadd( aCpoPerg, 'X1_DEF01'   ) // 13
	aadd( aCpoPerg, 'X1_DEFSPA1' ) // 14
	aadd( aCpoPerg, 'X1_DEFENG1' ) // 15
	aadd( aCpoPerg, 'X1_CNT01'   ) // 16
	aadd( aCpoPerg, 'X1_DEF02'   ) // 17
	aadd( aCpoPerg, 'X1_DEFSPA2' ) // 18
	aadd( aCpoPerg, 'X1_DEFENG2' ) // 19
	aadd( aCpoPerg, 'X1_DEF03'   ) // 20
	aadd( aCpoPerg, 'X1_DEFSPA3' ) // 21
	aadd( aCpoPerg, 'X1_DEFENG3' ) // 22
	aadd( aCpoPerg, 'X1_DEF04'   ) // 23
	aadd( aCpoPerg, 'X1_DEFSPA4' ) // 24
	aadd( aCpoPerg, 'X1_DEFENG4' ) // 25
	aadd( aCpoPerg, 'X1_F3'      ) // 26
	aadd( aCpoPerg, 'X1_PYME'    ) // 27
	aadd( aCpoPerg, 'X1_GRPSXG'  ) // 28
	aadd( aCpoPerg, 'X1_HELP'    ) // 29
	aadd( aCpoPerg, 'X1_PICTURE' ) // 30
	dbSelectArea("SX1")
	dbSetOrder(1)
	For nX := 1 To Len(aPerg)
		If !dbSeek(PADR(cPerg, 10) + aPerg[nX][1])
			RecLock("SX1", .T.)
			For nY := 1 To Len(aPerg[nX])
				If aPerg[nX][nY] <> NIL .And. !Empty(aPerg[nX][nY])
					SX1->(&(aCpoPerg[nY])) := aPerg[nX][nY]
				EndIf
			Next nY
			SX1->X1_GRUPO := PADR(cPerg, 10)
			MsUnlock()
		EndIf
	Next nX
	RestArea( aArea )
Return

USER FUNCTION GRVZRD(c_Status ,c_CodCli ,c_RdRet,c_Email  ,c_tipo,d_Data,c_Hora,c_StatRq,c_Header,c_Body,c_Response )
// Função que Grava o LOG das transações HTTP (GET,POSt,PUT,PATCH)
	Local aAntArea:=GetArea()
	DbSelectArea("ZRD")
	RecLock("ZRD",.T.)
	ZRD_FILIAL := xfilial()
	ZRD_STATUS := c_Status
	ZRD_COD    := c_CodCli
	ZRD_UUID   := c_RdRet
	ZRD_EMAIL  := c_Email
	ZRD_TIPO   := c_tipo
	ZRD_DATA   := d_Data
	ZRD_HORA   := c_Hora
	ZRD_STATRQ := c_StatRq
	ZRD_HEAD   := c_Header
	ZRD_BODY   := c_Body
	ZRD_RBODY  := c_Response
	MSUNLOCK()
	RestArea(aAntArea)
Return Nil

User Function LevaRD
	Local mtarea    := getarea()
	Local cAliasSA1 := SA1->(getarea())
	Local cRet := ""
	Local cRdRet
	Local cResponse := ''
	Local cRdFunn
	Local aCab := {}
	Local aLin := {}
	Local cUuid
	Local cPais := "Brasil"
	Local cCod
	Local cEnd
	Local cNome
	Local cEmail
	Local cTel
	Local cEst
	Local cMun
	local cCompl
	local cBairro
	local cCep
	local cDdd
	// local cVend
	local cPriCom
	local cUltCom
	local cGerente
	Private cRdToken := U_pegaTK('000001')
	aCab   :=  {"cf_cnpj", "name" , "personal_phone", "cf_razao_social", "country", "state", "city" }
	DbSelectArea("SA1")
	DbSetOrder(1)
	dbGoTop()
	nContar:=0
	While  !(SA1->(Eof()))
		if nContar > 2
			Sa1->(DbGobottom())
			exit
		endif
		cDono:= (POSICIONE("SA3",1,XFILIAL("SA3")+SA1->A1_VEND,"A3_EMAIL"))
		aDono:= Separa(cDono,";",.T.)
		if len(aDono)>1
			cDono:= aDono[1]
		endif
		cUuid   := SA1->A1_RD_UUID
		cCod    := SA1->(A1_COD)
		cNome   := Alltrim( FwNoAccent( SA1->A1_CONTATO ) )//ALTERAÇÃO DE A1_NOME PARA A1_CONTATO
		cNreduz := SA1->A1_NREDUZ
		cCgc    := SA1->A1_CGC
		cCep    := SA1->A1_CEP
		cEst    := SA1->A1_EST
		cMun    := SA1->A1_MUN
		cBairro := SA1->A1_BAIRRO
		cEnd    := alltrim(FwNoAccent(SA1->A1_END))
		cCompl  := SA1->A1_COMPLEM
		cDdd    := SA1->A1_DDD
		cTel    := SA1->A1_TEL
		//cCont   := SA1->A1_CONTATO
		cEmail  := SA1->A1_EMAIL
		//cVend   := SA1->A1_VEND
		cGerente := SA1->A1_OLDVEND
		//cDtCad  := SA1->A1_DTCAD
		cPriCom := SA1->A1_PRICOM
		cUltCom := SA1->A1_ULTCOM
		if !(empty(cUuid)) .or. len(alltrim(cEmail)) = 0    // Evita contato com UUID ou sem e-mail.
			SA1->(DbSkip())
			loop
		endif
		aEmail := Separa(cEmail,";",.T.)
		if len(aEmail)>1
			cEmail:= aEmail[1]
		endif
		nContar++
		//aLin   := {{cCod, cCgc, cEnd, cNome, cTel, cNome, cPais, cEst, cMun}}
		aLin   := {{cCgc, cNome, cTel, cNome, cPais, cEst, cMun}}
//            aCab   :=  {"account_id", "cf_cnpj", "address", "name" , "personal_phone", "cf_razao_social", "country", "state", "city" }
//  "tags": ["TOTVS", "API", "PROTHEUS"],  "legal_bases": [    {  "category": "data_processing",      "type": "pre_existent_contract"    }, { "category": "communications",      "type": "consent",      "status": "granted" } ]}'

		cRet := U_RDJSON( { aCab, aLin} )
//        MEMOWRIT("C:\TEMP\notas\Json"+cCod+".TXT",cRet)
		cHeaderRet:=''
		cRdRet:=U_RDGRAVA(cRet,cEmail,@cHeaderRet,@cResponse)
		if  cRdRet <> 'NOID'
			u_GRVZRD("OK"  ,CcOD ,cRdRet,cEmail  ,"PATCH",DATE(),TIME(),'200',cHeaderRet,cRet,cResponse )
//           Status Cod.Cli UUID    Email  Tipo   Data  , Hora  STATRDQ                Head       Body      
			cRdFunn:=U_RDGRVOWN(cRet,cEmail)
			if RecLock("SA1", .F.)
				//SA1->(A1_OKRD) := "OKRD"
				SA1->(A1_RD_UUID) := cRdRet
				MsunLock()
			endif
		endif
		SA1->( DBSkip() )
	Enddo
	//Chama a função para gerar o JSON.
	restarea( cAliasSA1 )
	restarea( mtarea )
Return cRet

User function RDJSON(aGeraXML) // Sereliazador simples da RD
	Local cJSON  := ""
	Local aCab   := aGeraXML[1]
	Local aLin   := aGeraXML[2]
	Local C      := 0
	Local L      := 0
	FOR L:= 1 TO LEN( aLin )
		cJSON += '{'
		for C:= 1 to Len( aCab )
			IF VALTYPE(aLin[L][C]) = "C"
				cConteudo := '"'+aLin[L][C]+'" '
			ELSEIF VALTYPE(aLin[L][C]) = "N"
				cConteudo := ALLTRIM(STR(aLin[L][C]))
			ELSEIF VALTYPE(aLin[L][C]) = "D"
				cConteudo := '"'+DTOC(aLin[L][C])+'"'
			ELSEIF VALTYPE(aLin[L][C]) = "L"
				cConteudo := IF(aLin[L][C], '"true"' , '"false"')
			ELSE
				cConteudo := '"'+aLin[L][C]+'"'
			ENDIF
			cJSON += '"'+aCab[C]+'":' + cConteudo
			IF C < LEN(aCab)
				cJSON += ','
			ENDIF
		Next
		cJSON += '}'
		IF L < LEN(aLin)
			cJSON += ','
		ENDIF
	Next
// cJSON += '}'
Return cJSON

User Function PegaTK(CodAPI)
	Local cToken := ''
	ZSL->(DbSetOrder(1))
	ZSL->(DbSeek(xfilial("ZSL")+CodAPI))
	cToken:=alltrim(ZSL->ZSL_TOKEN)
return(cToken)





User Function RFTK(cJson,cHeaderRet,cRdToken)   // Função que trata o Retorno da RTKDR(func. que gera Novo Token)Gravando na Tabela ZSL (Empresa API)
	Local lRet      := .T.
	Local aRetErr   :={}
	Local oObject
	Local oJson
	Local aObject   :={}
	Local kk
	oJson     := JsonObject():New()
	cError  := oJson:FromJson(cJson)
	IF .NOT. Empty(cError)
		conout("##SPEEDLEEF - RESTFUL  - REFRESH  TOKEN ## Erro  =  "+cError)
		//    ConErr(cError)
		//    lRet    := .F.
	endif
	oObject  := iif(Valtype(oJson['errors'])     <>'U',oJson['errors'],Nil)
	conout("##SPEEDLEEF - REST - POST ## Montando Objeto oObejct ##")
	FreeObj(oJson)
	if lRet
		if ValType(oObject) == "A"
			aObject := oObject
			for kk:=1 to len(aObject)
				cJsonNew:=aObject[kk]
				oJson   := JsonObject():New()
				cError  := oJson:FromJson(cJsonNew)
				cTipoErr := cValToChar(oJson['error_type'])
				cErroMsg := cValToChar(oJson['error_message'])
				aADD(aRetErr,{cTipoErr,cErroMsg})
				FreeObj(oJson)
			Next kk
		else
			cTipoErr := cValToChar(oObject['error_type'])
			cErroMsg := cValToChar(oObject['error_message'])
			aADD(aRetErr,{cTipoErr,cErroMsg})
		endif
		if aRetErr[1,1] = "UNAUTHORIZED"
			// Alert("UNAUTHORIZED")
			if aRetErr[1,2] = "Invalid token."
				conout("##SPEEDLEEF - RESTFUL  -CHAMANDO O REFRESH TOKEN ## ")
				cRdToken:=  RTKRD(cRdToken)  // neste fonte
			endif
		Else
			// Alert("PASSOU PELO UNAUTHORIZED")
		endif
	endif
return


Static Function  RTKRD(cRdToken)   // Função que faz o Refresh Token da RD Station
	Local cRTKbody  :=''
	Local aHeadStr  := {'Content-Type: application/json'}
	Local lRet      := .T.
	Local cTKNew    := ''
	Local cHeaderRet
	Local oJson
	Local cResponse
	Local cUrl := 'https://api.rd.services/auth/token'
	lOCAL aTrHeader
	ZSL->(DbSetOrder(1))
	ZSL->(DbSeek(xfilial("ZSL")+'000001'))
	cRTKbody:='{ "client_id": "'+alltrim(ZSL->ZSL_IDCLIE)+'" , "client_secret": "'+alltrim(ZSL->ZSL_IDSECR)+'" , "refresh_token": "'+alltrim(ZSL->ZSL_RTOKEN)+'" }'
	cHeaderRet :=''
	cResponse:= HttpPost(cURL,"",cRTKbody,120,aHeadStr,@cHeaderRet)
//Memowrit('C:\temp\RTKRD_RETORNO_POST.txt',cResponse)
//Memowrit('C:\temp\RTKRD_RETORNO_HEADER_POST.txt',cHeaderRet)
	aTrHeader := U_TrataHD(cHeaderRet)
	if !(aTrHeader[1][1]) .and. left(aTrHeader[1,2],3) <> '200'
		u_GRVZRD(""  ,''     ,'TOKEN',''    ,"U",DATE(),TIME(),left(aTrHeader[1,2],3),cHeaderRet,cRTKbody,cResponse )
//           Status Cod.Cli UUID    Email  Tipo   Data  , Hora  STATRDQ                Head       Body      
		Return(cTKNew)
	endif
	oJson     := JsonObject():New()
	cError  := oJson:FromJson(cResponse)
	IF .NOT. Empty(cError)
		conout("##SPEEDLEEF - RDAPI  -RTKRD -  REFRESH  TOKEN ## Erro  =  "+cError)
		ConErr(cError)
		u_GRVZRD(""  ,''     ,'TOKEN',''    ,"U",DATE(),TIME(),left(aTrHeader[1,2],3),cHeaderRet,cRTKbody,cResponse )
//           Status Cod.Cli UUID    Email  Tipo   Data  , Hora  STATRDQ                Head       Body      
		lRet    := .F.
	else
		if  Len(aHeadOk:=U_ChKHead(cHeaderRet))>0
			if aHeadOk[1,1]
				if (Valtype(oJson['access_token'])  <>'U')
					cTKNew := cValToChar(oJson['access_token'])
					RecLock("ZSL",.F.)
					ZSL->ZSL_TOKEN := cTKNew
					MSUNLOCK()
					u_GRVZRD("OK"  ,''     ,'TOKEN',''    ,"U",DATE(),TIME(),left(aTrHeader[1,2],3),cHeaderRet,cRTKbody,cResponse )
//           Status Cod.Cli UUID    Email  Tipo   Data  , Hora  STATRDQ                Head       Body      

				else
					conout("##SPEEDLEEF - RD_TESTEAPI  - RTKRD  ## Erro ao gerar o Access_token ")
				endif
			else
				Alert("Problema na Requisição " + aHeadOk[1,2]+' '+ aHeadOk[1,3] )
			endif
		endif
	endif
	FreeObj(oJson)
Return(cTKNew)

User Function ChKHead(cHeadRet) // Função para Checar o Header de Retorno da API.
	Local nLines := 0
	Local aRetHead := {}
	Local nx
	Local cRetHead
	Local aCdRtHead:={}
	aadd(aCdRtHead,{'200','OK','A chamada foi bem sucedida.',.T.})
	aadd(aCdRtHead,{'201','OK','Criado, Bem sucedido.',.T.})
	aadd(aCdRtHead,{'204','OK','A chamada foi bem sucedida.',.T.})
	aadd(aCdRtHead,{'400','Bad Request','A requisição é inválida, em geral conteúdo mal formado.',.F.})
	aadd(aCdRtHead,{'401','Unauthorized','O usuário e senha ou token de acesso são inválidos. Leia mais.',.F.})
	aadd(aCdRtHead,{'403','Forbidden','O acesso à API está bloqueado ou o usuário está bloqueado.',.F.})
	aadd(aCdRtHead,{'404','Not Found','O endereço acessado não existe.',.F.})
	aadd(aCdRtHead,{'422','Unprocessable Entity','A requisição é válida, mas os dados passados não são válidos.',.F.})
	aadd(aCdRtHead,{'429','Too Many Requests','O usuário atingiu o limite de requisições.',.F.})
	aadd(aCdRtHead,{'500','Internal Server Error','Houve um erro interno do servidor ao processar a requisição. Consulte o status dos servidores.',.F.})
	if len(alltrim(cHeadRet))>0
		nLines := MLCount( cHeadRet )
		cRetHead := MemoLine( cHeadRet, , 1 )
		For nX := 1 To Len(aCdRtHead)
			if aCdRtHead[nx,1] $ cRetHead
				aadd(aRetHead,{aCdRtHead[nx,4],aCdRtHead[nx,1]+' '+aCdRtHead[nx,2],aCdRtHead[nx,3]})
//                           .T.               200               OK               MSg   
			endif
		Next nX
   /*
   Fazer teste para validar o 429 (numero de requisições por Hora) 
		For nX := 2 To nLines
      MsgAlert( MemoLine( cHeadRet, , nX ) )
		Next nX
   */
		if len(aRetHead)>1
			Alert("ERRO - Leu mais de um Codigo de Retorno HTTP")
		endif
	else
		aadd(aRetHead,{.F.,'999-Erro nao Identificado',''})
	endif
Return(aRetHead)

User Function SA12RD()
	Local xNx   := 1
	Local cRdRet := 'NOID'
	Local cHeaderRet
	Local cResponse
	Local EnvArea:= GetArea()
	Local wTipRet := ''
    Private cEnviados := ''
    Private cErrRet   := '' 
	Private aNoMails := {}
	aNoMails := U_CatNMl()
	aCab   :=  {;
		"cf_cnpj",;
		"name" ,;
		"personal_phone",;
		"cf_razao_social",;
		"country",;
		"state",;
		"city",;
		"cf_cep",;
		"cf_ddd",;
		"cf_data_da_ultima_compra",;
		"cf_data_da_primeira_compra",;
		"cf_gerente",;
		"cf_endereco",;
		"cf_complemento",;
		"cf_bairro"}
	cUUID 	:= SA1->(A1_RD_UUID)
	cCod    := SA1->(A1_COD)
	cLoja 	:= SA1->(A1_LOJA)
	cNome   := Alltrim( FwNoAccent( SA1->A1_CONTATO ) )//ALTERAÇÃO DE A1_NOME PARA A1_CONTATO 20/01/2020 aline
	cNreduz := alltrim(SA1->A1_NREDUZ)
	cCgc    := SA1->A1_CGC
	cEst    := SA1->A1_EST
	cDdd	:= val(SA1->A1_DDD)
	cCep	:= val(strtran(SA1->A1_CEP,"/",""))
	cMun    := alltrim(SA1->A1_MUN)
	cPais := "Brasil"
	cEnd    := alltrim(FwNoAccent(SA1->A1_END))
	cTel    := SA1->A1_TEL
	cUltCom := val(strtran(dtoc(SA1->A1_ULTCOM),'/',''))
	cPriCom := val(strtran(dtoc(SA1->A1_PRICOM),'/',''))
	cGerente:= SA1->A1_OLDVEND
	cCompl 	:=SA1->A1_COMPLEM
	cBairro := SA1->A1_BAIRRO
	cEmail  := alltrim(SA1->A1_EMAIL)
	if len(alltrim(cEmail)) = 0  .or. alltrim(cUUID) <> ''
		cErrRet+= "Cliente "+cCod+"/"+cLoja
		if len(alltrim(cEmail))==0
			cErrRet+= ", não tem email no cadastro"
		endif
		if  alltrim(cUUID) <> ''
			cErrRet+= ", já está na RD Station(UUID)"
		endif
		cErrRet+= CRLF
	else
		aEmail := Separa(cEmail,";",.T.)
		aLin   := {{cCgc, cNome, cTel,cNreduz, cPais, cEst, cMun,cCep,cDdd,cUltCom,cPriCom,cGerente,cEnd,cCompl,cBairro }}
		cRet := U_RDJSON( { aCab, aLin} ) // Função no RDAPI.PRW
		if len(aEmail)>1
			For xNx:=1 to len(aEmail)
				cEmail:= aEmail[xNx]
				if  !U_CPnoMail(aNoMails, cEmail)    // Assis - 04/02/21 - Comprara se existe o email dentro  da Black List.
					lJaTem:=U_RDGET(cEmail)               // Função no RDAPI.PRW
					cRdRet:='NOID'
					cHeaderRet:=''
					if !lJaTem
						cRdRet:=U_RDGRAVA(cRet,cEmail,@cHeaderRet,@cResponse) // Função no RDAPI.PRW
						if  cRdRet <> 'NOID'
							if RecLock("SA1", .F.)
								SA1->(A1_RD_UUID) := cRdRet
								MsunLock()
								cEnviados += cCod+'/'+cEmail + ","
							endif
							wTipRet:='OK'
						else
							wTipRet:=''
							cErrRet+= "Cliente "+cCod+'/'+cEmail+" não enviado." + CRLF
						endif
						u_GRVZRD(wTipRet ,cCod ,cRdRet,cEmail ,"C",DATE(),TIME(),left(U_TrataHD(cHeaderRet)[1,2],3),cHeaderRet,cRet,cResponse )
					else
						cErrRet+= "Cliente "+cCod+'/'+cEmail+" já registrado na RD Station." + CRLF
					endif
				else
					// 	tratar msg usuario
					cErrRet+= "Cliente "+cCod+'/'+cEmail+" em BlackList." + CRLF
				endif
			Next xNx
		else
			lJaTem:=U_RDGET(cEmail) // Função no RDAPI.PRW
			cRdRet:='NOID'
			cHeaderRet:=''
			if !lJaTem
				cRdRet:=U_RDGRAVA(cRet,cEmail,@cHeaderRet,@cResponse) // Função no RDAPI.PRW
			endif
			if  cRdRet <> 'NOID'
				if RecLock("SA1", .F.)
					SA1->(A1_RD_UUID) := cRdRet
					MsunLock()
					cEnviados += cCod+'/'+cEmail + ","
				endif
				wTipRet:='OK'
				// u_GRVZRD("OK"  ,CcOD ,cRdRet,cEmail  ,"C",DATE(),TIME(),'200',cHeaderRet,cRet )
			else
				wTipRet:=''
				cErrRet+= "Cliente "+cCod+'/'+cEmail+" não enviado." + CRLF
			endif
			u_GRVZRD(wTipRet ,cCod ,'NOID',cEmail ,"C",DATE(),TIME(),left(U_TrataHD(cHeaderRet)[1,2],3),cHeaderRet,cRet,cResponse )
		endif
	endif
    ShwRetRD(cEnviados,cErrRet)
	restarea( EnvArea )
Return

Static Function ShwRetRD(cEnviados,cErrRet)
		If !Empty(cEnviados)
			cEnviados :=  "Cliente enviados  " + CRLF + cEnviados + CRLF +  iif(len(alltrim(cErrRet))>0,"Com Problemas " + CRLF +  cErrRet,'')
     		lRet := .T.
		Else
			cEnviados := "Nenhum Contato foi enviado " + CRLF + iif(len(alltrim(cErrRet))>0,"Com Problemas " + CRLF + cErrRet,'') 
        EndIf
		Aviso(cCadastro, cEnviados, {"OK"}, 3)
return        

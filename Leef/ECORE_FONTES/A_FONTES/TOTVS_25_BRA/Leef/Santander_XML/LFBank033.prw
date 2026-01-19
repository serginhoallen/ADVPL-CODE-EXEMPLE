#INCLUDE "TOTVS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "RPTDEF.CH"
#include "rwmake.ch"
#INCLUDE "FWPrintSetup.ch"



//  ECORE 0114045  PRODUÇÃO   I59C   
//  MVL   9766197  PRODUÇÃO   E8UC
//  Dados de Conta
//  •  Nº. do chamado: 3270204
//  •  Empresa: MLV PRODUTOS E SERVICOS EM TEC
//  •  CNPJ: 15111904000161
//           3182155000184
//  •  Produto: Cobrança eletrônica XML
//  •  Ag: 3834
//  •  Cc: 130042095
//  •  Convênio: 9766197
//  •  Código de estação: E8UC
//  
//  ---------------------------------------------------------------------
//  
//  •  Nº. do chamado: 3270191
//  •  Empresa: ECORE SOLUCOES EM TECNOLOGIA D
//  •  CNPJ: 3182155000184
//  •  Produto: Cobrança eletrônica XML
//  •  Ag: 2090
//  •  Cc: 130014194
//  •  Convênio: 0114045
//  •  Código de estação: I59C







/*/{Protheus.doc} SntOnlx
Função que utiliza o titulo da SE1 o qual está posiciona para fazer o XML CONRANCA ONLINE do banco Santander <br>  usando parâmetro lógico defini se o envio é de um único titulo ou não, no caso de usar afunçãao para envioem lotes de titulos. 
@type function
@version 1.0
@author Daniel Assis
@since 5/31/2022
@param lUnicoT, logical, Parâmetro  Logico que defini se é envio único ou em massa.
/*/
User Function SntOnlx(lUnicoT)
	local cBanTar 	:=''
	local cAgenTar 	:=''
	local cConTar	:=''
	local cSubTar	:=''
	Local aRet 		:={}
	Local lPriBol :=.T.
	Private cPerg := PADR(("LFREG33"+ cFilAnt),10," ")
	_ANTFILANT:= cFilAnt
	cFilAnt:='0101'

	if U_INCOX()
		MsgBox("Titulo já Registrado na Cobraça Online XML Santander" ,"ATENCAO!!!","ALERT")
	else
		SA1->(dbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
		cUf:=iif(len(AllTrim(SA1->A1_ESTC ))>0,AllTrim(SA1->A1_ESTC),AllTrim(SA1->A1_EST))
		if cUf = 'EX'
			MsgBox("Cliente sem Registro Cobrança No Brasil (UF=EX)" ,"ATENCAO!!!","ALERT")
		else
			ValidPerg()
			if 	!Pergunte(cPerg, .T.)
				cFilAnt := _ANTFILANT
				Return
			endif
			DbSelectArea("SEE")
			DbSetOrder(1)
			cBanTar		:=PadR( MV_PAR01, len(SEE->EE_CODIGO))
			cAgenTar	:=PadR( MV_PAR02, len(SEE->EE_AGENCIA) )
			cConTar		:=PadR( MV_PAR03, len(SEE->EE_CONTA) )
			cSubTar		:=PadR( MV_PAR04, len(SEE->EE_SUBCTA) )
			lPriBol		:=iif(MV_PAR05=1,.T.,.F.)
			SEE->(DbSeek(xFilial("SEE") +  cBanTar + cAgenTar + cConTar + cSubTar))
			MsgRun( OemToAnsi("Aguarde. Conectando com o Santander, Registro Online e  Boleto ..."),"Processando",{ || aRet:= u_SntXML(lUnicoT,lPriBol)  })
			if MV_PAR05 = 2 .and. aRet[1]
				if len(aRet)>1
					MsgAlert("boleto gerado na pasta:"  + CRLF  +  aRet[2] , "XML ONLINE!")
				endif
			endif
		endif
	endif
	cFilAnt := _ANTFILANT
Return

static Function Cslt33
	local aXmlTT:= {}
	Local cXmlCS:= ''
	Local aRet33:= {.F.}
	Local _cErr     := ""
	Local _cWrn     := ""
	Local oXmlParse
	Local cTicket := ''
	Local cKey      := cPKeyPEM
	Local cCert     := cCertPEM
	Local cPass     := alltrim(Decode64( cPassPFX ))
	Local XMLHeadRet:= ""
	Private  XMLPostRet := ''

	if !(U_INCOX())
		MsgBox("Titulo não Registrado na Cobraça Online XML Santander" ,"ATENCAO!!!","ALERT")
	else
		SA1->(dbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
		SEE->(DbSetOrder(1))
		If !(SEE->(DbSeek('0101' + SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA+'001' )))
			MsgBox("Nao Econtrado Dados Param. Bancos.", "ATENCAO!!!","STOP")
			return
		Endif
		cCodPix 		:= alltrim(SEE->EE_CHVPIX)
		cTipoChv 		:= SEE->EE_TPCHPIX
		cNumCvn   		:= alltrim(SEE->EE_CODEMP)
		cStation 		:= alltrim(SEE->EE_ESTACAO)
		cEP_TK_URL    	:= alltrim(SEE->EE_URLTICK)
		cEP_CB_URL   	:= alltrim(SEE->EE_URLCOBR)
		lAmbTst 		:= iif(SEE->EE_TSTPRD=='1',.T.,.F.)
		if u_Leefer()
			lAmbTst := MsgYesNo( "Ambiente de TESTE ?" )
		endif
		oTicketOK 		:= Nil
		cStation 		:= alltrim(SEE->EE_ESTACAO)
		cIDCNAB33		:= SE1->E1_IDCNAB
		aXmlTk:=Xml033Tk('',"C")   // retorna array 3 posições  ({Num erro(0=ok,1=erro)  ,Mesnagem de erro  , Arq. Xml Gerado com pasta/caminho )
		aHeadOut:={}
		cXmlTk:=AllTrim(EnCodeUtf8(NoAcento(aXmlTk[4])))
		cXmlTk:= XmlC14N( cXmlTk , "" , @_cErr, @_cWrn )
		cXmlTk:=AllTrim(aXmlTk[4])
		AAdd(aHeadOut, "Content-length: " + alltrim(str(len(cXmlTk))))
		AAdd(aHeadOut, "Content-type: text/xml; charset=UTF-8")
		AAdd(aHeadOut, "Accept-Encoding: gzip,deflate")
		XMLPostRet := HTTPSPost( cEP_TK_URL, cCert, cKey, cPass , '', cXmlTk, 120,  aHeadOut, @XMLHeadRet )
		aRet33[1]:=.F.
		if Type("XMLPostRet") != "U" .And. ValType( XMLPostRet ) == "C"
			//oXmlParse := TXMLManager():New()
			//If !oXmlParse:Parse( XMLPostRet )
			//	Return(aRet33[1])
			//Endif
			aRet33[1]:=.T.

			oXmlParse := XmlParser( XMLPostRet, "_", @_cErr, @_cWrn )
			GrvXml(XMLPostRet,5)
		else
			MsgAlert("Sem retorno na Solicitação do Ticket","ERRO BOLETO ONLINE")
			Return(aRet33[1])
		endif
		IF "SOAPENV_FAULT"$XMLPostRet
			aRet33[1]:=.F.
		endif
		IF 'descricaoErro>'$XMLPostRet .and. !('descricaoErro>00000'$XMLPostRet)
			nPos:=AT('caoErro>',XMLPostRet)+8
			cCodErr:=Substr(XMLPostRet,nPos,5)
			if '@ERYKE0001' $ XMLPostRet
				MsgAlert("Titulo já Existe ! ", "ERRO: TICKET REQUEST")
			elseif '@ERYKE0411' $ XMLPostRet
				MsgAlert("Titulo Inexistente No Sistema Bancário ! ", "ERRO: TICKET REQUEST")
			else
				MsgAlert(BnkErrs(cCodErr), "ERRO: TICKET REQUEST")
			endif
			aRet33[1]:=.F.
		endif
		if aRet33[1]
			If !Empty(_cErr)
				aRet33[1]:=.F.
				JanAtt("Erro(Parse): "+_cErr,2)
			EndIf
			//Se tiver avisos, mostra ao usuário
			If !Empty(_cWrn)
				aRet33[1]:=.F.
				JanAtt("Avisos(Parse): "+_cWrn,2)
			EndIf
			// RetVldx(XMLPostRet)  - Somente teste de validação dos campos
			oTicketOK:=iif(ValType(oXmlParse:_SOAPENV_ENVELOPE:_SOAPENV_BODY:_NS2_CREATERESPONSE:_TICKETRESPONSE)=="U",NIL,oXmlParse:_SOAPENV_ENVELOPE:_SOAPENV_BODY:_NS2_CREATERESPONSE:_TICKETRESPONSE)
			if !(oTicketOK == NIL)
				nRetCod:=val(oTicketOK:_RETCODE:Text)
				if nRetCod <> 0
					JanAtt("CodErr("+cValtoChar(nRetCod)+")  "+ /*TktErr(nRetCod)*/  oTicketOK:_MESSAGE:TEXT ,2)
					aRet33[1]:=.F.
				else
					aRet33[1]:=.T.
					// PutMv( "LF_SNT006", soma1(cNssNum) )
				endif
			endif
		else
			JanAtt("Erro na Requisição do Ticket ",2)
		endif
		if aRet33[1]
			cTicket:= alltrim(oTicketOK:_TICKET:Text)
			aXmlTT:=Xml033Cs('V5',cTicket)
			cXmlCS:=AllTrim(EnCodeUtf8(NoAcento(aXmlTT[4])))
			cXmlCS := XmlC14N( cXmlCS , "" , @_cErr, @_cWrn )
			aHeadOut:={}
			aadd(aHeadOut,'Content-Type: text/xml;charset=UTF-8')
			aadd(aHeadOut,'Content-Length: '+alltrim(+ str(len(cXmlCS))))
			XMLPostRet:=REST33(cEP_CB_URL,cXmlCS,aHeadOut,"")
			aRet33[1]:=.F.
			oXmlParse:=Nil
			if Type("XMLPostRet") != "U" .And. ValType( XMLPostRet ) == "C"
				aRet33[1]:=.T.
				XMLPostRet:=DeCodeUtf8(XMLPostRet)
				oXmlParse := XmlParser( XMLPostRet, "_", @_cErr, @_cWrn )
				GrvXml(NoAcento(XMLPostRet),7)
			endif
			IF !('<descricaoErro/>'$XMLPostRet) .or. ('descricaoErro>'$XMLPostRet .and. !('descricaoErro>00000'$XMLPostRet) )
				nPos:=AT('caoErro>',XMLPostRet)+8
				cCodErr:=Substr(XMLPostRet,nPos,5)
				if '@ERYKE0001' $ XMLPostRet
					MsgAlert("Titulo já Existe ! ", "ERRO: TICKET REQUEST")
				elseif '<descricaoErro>@ERYKE0411' $ XMLPostRet
					MsgAlert("Titulo Inexistente No Sistema Bancário ! ", "ERRO: TICKET REQUEST")
				else
					MsgAlert(BnkErrs(cCodErr), "ERRO: TICKET REQUEST")
				endif
				aRet33[1]:=.F.
			ENDIF
			IF aRet33[1]
				oTitRet:=iif(ValType(oXmlParse:_SOAPENV_ENVELOPE:_SOAPENV_BODY:_NS2_REGISTRATITULORESPONSE:_RETURN:_TITULO)=="U",NIL,oXmlParse:_SOAPENV_ENVELOPE:_SOAPENV_BODY:_NS2_REGISTRATITULORESPONSE:_RETURN:_TITULO)
				if !(oTitRet == NIL)
					cQrCPix:=oTitRet:_CODQRCODE:Text
					cCodBar:=oTitRet:_CDBARRA:Text
					cLinDig:=oTitRet:_LINDIG:Text
				endif

			endif
		endif
	endif
return




User Function SntXML(lUnicoT,lPrevPDF,lConsulta)
	Local nRecSe1	:=SE1->(Recno())
	Local aRet33:={}
	Local _cErr     := ""
	Local _cWrn     := ""
	Local oXmlParse
	Local XMLHeadRet:= ""
	Local cXmlTk	:= ''
	Local cPFX      := ''
	Local cKey      := ''
	Local cCert     := ''
	Local cCA       := ''
	Local cPass     := ''
	Local aHeadOut  := {}
	Local aArea     := GetArea()
	Local cTicket :=''
	local cVldXml :=''
	Local cQrCPix:=''
	Local cCodBar:=''
	Local cLinDig:=''
	local cBanTar		:=PadR(SEE->EE_CODIGO , len(SEE->EE_CODIGO	 )	)
	local cAgenTar		:=PadR(SEE->EE_AGENCIA, len(SEE->EE_AGENCIA) )
	local cConTar		:=PadR(SEE->EE_CONTA  , len(SEE->EE_CONTA  ) )
	local cSubTar		:=PadR(SEE->EE_SUBCTA , len(SEE->EE_SUBCTA ) )
	Default lUnicoT 		:=.T.
	default lConsulta := .F.
	Default lPrevPDF 		:= .T.
	Private cCodPix 		:= alltrim(SEE->EE_CHVPIX)
	Private cTipoChv 		:= SEE->EE_TPCHPIX
	Private cNumCvn   		:= alltrim(SEE->EE_CODEMP)
	Private cStation 		:= alltrim(SEE->EE_ESTACAO)
	Private cIDCNAB33		:= '' // left(SE1->E1_PREFIXO+alltrim(SE1->E1_NUM)+alltrim(SE1->E1_PARCELA)+cEmpAnt,10)
	Private nLFMUL 			:= (iif(len(AllTrim( SuperGetMv("MV_LJMULTA",.F.,"") ))>0,AllTrim( SuperGetMv("MV_LJMULTA",.F.,"") ),2)*100)
	Private nLFJUR 			:= (iif(len(AllTrim( SuperGetMv("MV_TXPER",.F.,"") ))>0,AllTrim( SuperGetMv("MV_TXPER",.F.,"") ),0.03)*100)
	Private cEP_TK_URL    	:= alltrim(SEE->EE_URLTICK) //'https://ymbdlb.santander.com.br:443/dl-ticket-services/TicketEndpointService'
	Private cEP_CB_URL   	:= alltrim(SEE->EE_URLCOBR) //'https://ymbcash.santander.com.br:443/ymbsrv/CobrancaV5EndpointService'
	Private lAmbTst 		:= iif(SEE->EE_TSTPRD=='1',.T.,.F.)
	Private oTicketOK 		:= Nil
	Private lUnqTit  		:= IIF(VALTYPE(lUnicoT)= 'C',.T.,lUnicoT)
	Private lSE1NN			:=!(Empty(SE1->(E1_NUMBCO)))
	Private cNssNum 		:=''
	Private DvNssNum 		:=''


	Private cWorkDir := '\BankTemplates\'+iif(cEmpAnt == '01', '01','05')

	Private cECPSPFX  := encode64("ecore2024") // Senha do certificado em base64
	Private cMVPSPFX  := encode64("ecore2024") // Senha do certificado em base64
	Private cPassPFX  := iif(cEmpAnt == '01',cECPSPFX,cMVPSPFX) // Senha do certificado em base64

	Private cCertPEM  := cWorkDir+"\certs\cert.pem" // Path do certificado em formato PEM
	Private cPKeyPEM  := cWorkDir+"\certs\key.pem" // Path da chave privada em formato PEM
	Private cCaPEM    := cWorkDir+"\certs\ca.pem" // Path da autoridade certificadora em formato PEM

	Private cMVLPFX  := cWorkDir+"\mlv2024.pfx" // Path do certificado pfx exportado
	Private cECOPFX  := cWorkDir+"\Certificado_ECORE_2023.pfx" // Path do certificado pfx exportado
	Private cPathPFX := iif(cEmpAnt == '01',cECOPFX,cMVLPFX)
	Private cNsu 	 :=''
	Private cNsu1 	 :=''
	If !ExistDir( cWorkDir )
		MakeDir( cWorkDir )
		MakeDir( cWorkDir + "\")
		MakeDir( cWorkDir +"\certs\" )
	Else
		If !ExistDir( cWorkDir +"\" )
			MakeDir( cWorkDir +"\" )
			MakeDir( cWorkDir +"\certs\" )
		Else
			If !ExistDir( cWorkDir +"\certs\" )
				MakeDir( cWorkDir +"\certs\" )
			EndIf
		EndIf
	EndIf
	cMSGAMB := GetGlbValue("VG_MSGAMB")
	RestArea( aArea )
	XCO33MV()
	cPFX      := cPathPFX
	cKey      := cPKeyPEM
	cCert     := cCertPEM
	cCA       := cCaPEM
	cPass     := alltrim(Decode64( cPassPFX ))
	aadd(aRet33,.F.)
	if !(VldCerts())
		JanAtt( "Problemas com os Certificados, Rotina não será executada ", 2)
		//if empty(cPathPFX)	.or. empty(cPassPFX)
		//	LFPRPFX(@cPathPFX,@cPassPFX)
		//endif
	endif
	if lAmbTst
		if cMSGAMB = '0' .or. cMSGAMB = ''
			MsgBox("Envio Cobraça Online XML em Ambiente de TESTE."+CRLF +"Caso necessite operar em produção altere o parâmetro LF_SNT007 para 'P'" ,"ATENCAO!!!","ALERT")
		endif
	endif
	if !(lConsulta)
		if !lSE1NN
			cNssNum   :=StrZero(Val( AllTrim(SEE->EE_FAXATU)),12)
			DvNssNum := AllTrim(Str(Mod11(cNssNum)))
		else
			cNssNum   :=StrZero(Val( left(alltrim(SE1->E1_NUMBCO),len(alltrim(SE1->E1_NUMBCO))-1)),12)
			DvNssNum := right(alltrim(SE1->E1_NUMBCO),1)
		endif
/*
##########  REQUISICAO DO TICKET ##############
*/  
		cIDCNAB33 := right(cNssNum+DvNssNum,5)+cEmpAnt+SE1->E1_PREFIXO
		aXmlTk:=Xml033Tk(cNssNum+DvNssNum)   // retorna array 3 posições  ({Num erro(0=ok,1=erro)  ,Mesnagem de erro  , Arq. Xml Gerado com pasta/caminho )
		aHeadOut:={}
		cVldXml := AllTrim(EnCodeUtf8(NoAcento(aXmlTk[4])))
		cAret:='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:impl="http://impl.webservice.dl.app.bsbr.altec.com/">'
		cAret+='   <soapenv:Header/>'
		cAret+='   <soapenv:Body>'
		cAret+='      <impl:create>'
		cVldXml:=StrTran(cVldXml,cAret,'')
		cAret1:='      </impl:create>'
		cAret1+='   </soapenv:Body>'
		cAret1+='</soapenv:Envelope>'
		cVldXml:=StrTran(cVldXml,cAret1,'')
		cVldXml:= '<?xml version="1.0" encoding="UTF-8"?>'+cVldXml
		cXmlTk:=AllTrim(EnCodeUtf8(NoAcento(aXmlTk[4])))
		cXmlTk := XmlC14N( cXmlTk , "" , @_cErr, @_cWrn )
		cXmlTk:=AllTrim(aXmlTk[4])

		AAdd(aHeadOut, "Content-length: " + alltrim(str(len(cXmlTk))))
		AAdd(aHeadOut, "Content-type: text/xml; charset=UTF-8")
		AAdd(aHeadOut, "Accept-Encoding: gzip,deflate")
		// XMLPostRet := HTTPSSLClient( 1, 1, 1, cPass, cCert, cKey, 0, , , 1, , cCA )
		XMLPostRet := HTTPSPost( cEP_TK_URL, cCert, cKey, cPass , '', cXmlTk, 120,  aHeadOut, @XMLHeadRet )
		aRet33[1]:=.F.
		if Type("XMLPostRet") != "U" .And. ValType( XMLPostRet ) == "C"
			//oXmlParse := TXMLManager():New()
			//If !oXmlParse:Parse( XMLPostRet )
			//		Return(aRet33[1])
			//		Endif
			aRet33[1]:=.T.
			//		oXmlParse:XPathGetChildArray( "/book" )
			//		oXmlParse:XPathHasNode( "/book" )

			oXmlParse := XmlParser( XMLPostRet, "_", @_cErr, @_cWrn )
			GrvXml(XMLPostRet,5)
		else
			MsgAlert("Sem retorno na Solicitação do Ticket","ERRO BOLETO ONLINE")
			Return(aRet33[1])
		endif
		IF "SOAPENV_FAULT"$XMLPostRet
			aRet33[1]:=.F.
		endif
		IF 'descricaoErro>'$XMLPostRet .and. !('descricaoErro>00000'$XMLPostRet)
			nPos:=AT('caoErro>',XMLPostRet)+8
			cCodErr:=Substr(XMLPostRet,nPos,5)
			if '@ERYKE0001' $ XMLPostRet
				MsgAlert("Titulo já Existe ! ", "ERRO: TICKET REQUEST")
			else
				MsgAlert(BnkErrs(cCodErr), "ERRO: TICKET REQUEST")
			endif
			aRet33[1]:=.F.
		endif
		IF !('NS2'$upper(XMLPostRet)) .or. !('RETCODE'$upper(XMLPostRet))
			MsgAlert("Estrutura do XML sem as Tags esperadas, Bug no retorno do Banco.","ERRO BOLETO ONLINE")
			aRet33[1]:=.F.
		endif
		if aRet33[1]
			If !Empty(_cErr)
				aRet33[1]:=.F.
				JanAtt("Erro(Parse): "+_cErr,2)
			EndIf
			//Se tiver avisos, mostra ao usuário
			If !Empty(_cWrn)
				aRet33[1]:=.F.
				JanAtt("Avisos(Parse): "+_cWrn,2)
			EndIf
			// RetVldx(XMLPostRet)  - Somente teste de validação dos campos

			oTicketOK:=iif(ValType(oXmlParse:_SOAPENV_ENVELOPE:_SOAPENV_BODY:_NS2_CREATERESPONSE:_TICKETRESPONSE)=="U",NIL,oXmlParse:_SOAPENV_ENVELOPE:_SOAPENV_BODY:_NS2_CREATERESPONSE:_TICKETRESPONSE)
			if !(oTicketOK == NIL)
				nRetCod:=val(oTicketOK:_RETCODE:Text)
				if nRetCod <> 0
					JanAtt("CodErr("+cValtoChar(nRetCod)+")  "+ /*TktErr(nRetCod)*/  oTicketOK:_MESSAGE:TEXT ,2)
					aRet33[1]:=.F.
				else
					aRet33[1]:=.T.
					PutMv( "LF_SNT006", soma1(cNssNum) )
				endif
			endif
		else
			if RecLock("SEE",.F.)
				SEE->EE_FAXATU:=  soma1(cNssNum)
				msunlock()
			endif
			JanAtt("Erro na Requisição do Ticket ",2)
		endif
		if aRet33[1]
			cNsu1 := val(iif(len(AllTrim( SuperGetMv("LF_SNT005",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT005",.F.,"") ),'0'))
			cNsu  := val(UltNsu())
			if cNsu > 0
				cNsu := MAX(cNsu1,cNsu)
			endif
			cNsu := strzero(cNsu+1,20)

			//Montando a Mensagem, data e hora
//		cNsu := strzero(val(cNsu)+1,20)
			cTicket:= alltrim(oTicketOK:_TICKET:Text)
			aXmlTT:=Xml033IT(cTicket,'V5')
			cXmlTT:=AllTrim(EnCodeUtf8(NoAcento(aXmlTT[4])))
			// cXmlTT:='<?xml version="1.0" encoding="UTF-8"?>'+cXmlTT
			cXmlTT := XmlC14N( cXmlTT , "" , @_cErr, @_cWrn )
			aHeadOut:={}
			aadd(aHeadOut,'Content-Type: text/xml;charset=UTF-8')
			aadd(aHeadOut,'Content-Length: '+alltrim(+ str(len(cXmlTT))))
			XMLPostRet:=REST33(cEP_CB_URL,cXmlTT,aHeadOut,"")
			PutMv( "LF_SNT005", cNsu )
//		XMLPostRet := HTTPSPost( cEP_CB_URL, cCert, cKey, cPass, '', cXmlTT, 0,  aHeadOut, @XMLHeadRet,.t. )
			aRet33[1]:=.F.
			oXmlParse:=Nil
			if Type("XMLPostRet") != "U" .And. ValType( XMLPostRet ) == "C"
				aRet33[1]:=.T.
				XMLPostRet:=DeCodeUtf8(XMLPostRet)
				oXmlParse := XmlParser( XMLPostRet, "_", @_cErr, @_cWrn )
				GrvXml(NoAcento(XMLPostRet),6)
			endif
			IF 'descricaoErro>'$XMLPostRet .and. !('descricaoErro>00000'$XMLPostRet)
				nPos:=AT('caoErro>',XMLPostRet)+8
				cCodErr:=Substr(XMLPostRet,nPos,5)
				if '@ERYKE0001' $ XMLPostRet
					MsgAlert("Titulo já Existe ! ", "ERRO: TICKET REQUEST")
				else
					MsgAlert(BnkErrs(cCodErr), "ERRO: TICKET REQUEST")
				endif
				aRet33[1]:=.F.
			ENDIF
			IF aRet33[1]
				oTitRet:=iif(ValType(oXmlParse:_SOAPENV_ENVELOPE:_SOAPENV_BODY:_NS2_REGISTRATITULORESPONSE:_RETURN:_TITULO)=="U",NIL,oXmlParse:_SOAPENV_ENVELOPE:_SOAPENV_BODY:_NS2_REGISTRATITULORESPONSE:_RETURN:_TITULO)
				if !(oTitRet == NIL)
					cQrCPix:=oTitRet:_CODQRCODE:Text
					cCodBar:=oTitRet:_CDBARRA:Text
					cLinDig:=oTitRet:_LINDIG:Text
					// VldCodBar(cCodBar)
				endif
				nRecno:=SE1->(Recno())
				SE1->(DbGoto(nRecno))
				RecLock("SE1", .F.)
				SE1->E1_NUMBCO:= cNssNum+DvNssNum
				SE1->E1_NSUCOX 	:= strzero(val(right(cNSU,17)),20)
				SE1->E1_CBBANCO	:= cCodBar
				SE1->E1_CODBAR	:= cCodBar
				SE1->E1_LINHAD  := cLinDig
				SE1->E1_DTREG   := date()
				SE1->E1_QRPIX   := cQrCPix
				SE1->E1_PORTADO	:= cBanTar
				SE1->E1_AGEDEP	:= cAgenTar
				SE1->E1_CONTA	:= cConTar
				SE1->E1_IDCNAB  := cIDCNAB33
				SE1->( MsUnlock() )
				cPathBol:=u_LFBOL01( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_TIPO, SE1->E1_PARCELA, lPrevPDF ,{'',''}, Nil /*oPrn*/, cBanTar, cAgenTar, cConTar, cSubTar/*cSubCta*/,/*aDesc*/,cQrCPix)
				SE1->(DbGoto(nRecno))
				RecLock("SE1", .F.)
				SE1->E1_TICKET  := cTicket+"##INIBO##"+cPathBol+"##FIMBO##|##INIAMB##"+iif(lAmbTst,"TST","PRD")+"##FIMAMB##"
				SE1->( MsUnlock() )
				if RecLock("SEE",.F.)
					SEE->EE_FAXATU:= StrZero(Val(cNssNum)+1,12)
					msunlock()
				endif
				aadd(aRet33,cPathBol)
			else
				if RecLock("SEE",.F.)
					SEE->EE_FAXATU:= StrZero(Val(cNssNum)+1,12)
					msunlock()
				endif
				MsgAlert("Titulo não foi registrado no Santander ", "XML ONLINE!")
			endif
		endif
	else
		Cslt33()
	endif
	SE1->(DbGoto(nRecSe1))
	restarea(aArea)
Return(aRet33)





static function LimEsp(cXnom)
	cXnom := OemToAnsi(AllTrim(cXnom))
	cXnom := FwNoAccent(cXnom)
	cXnom := FwCutOff(cXnom,.T.)
	cXnom:=strtran(cXnom,"&","E")
	cXnom:=strtran(cXnom,"Ç","C")
	cXnom:=strtran(cXnom,"Õ","O")
	cXnom:=strtran(cXnom,"Ã","A")
	cXnom:=strtran(cXnom,"ç","c")
	cXnom:=strtran(cXnom,"õ","o")
	cXnom:=strtran(cXnom,"ã","a")
	cXnom:=strtran(cXnom,"º","o")
	cXnom:=strtran(cXnom,"ª","a")
return(cXnom)


/*/{Protheus.doc} Xml033Tk
Função que monta o XML de envio da Requisição de ticket no Santander ( XML Cobrança Online )
@type function
@version 1.0
@author Daniel Assis
@since 5/30/2022
@return array, Array com 3 posições Codigo,Mensagem,Xml  para envio.
/*/
Static Function Xml033Tk(cNssNDV,cTipo)
	Local aTROCASAN :={}
	Local cSData := ''
	Local cValor := ''
	Local cVectoDt := ''
	Local aRet := {0,'Tudop OK',''}
	Local cXML := ''
	default cTipo := "I"
	//Função recebe o Template XML de Solicitação de Ticket ao Banco Santander Cobrança Online XML e a Array de Campo

	cXML := GXmlLyt(left(cWorkDir,len(cWorkDir)-3), iif(cTipo=="I","solicitacao_ticket.xml","solicitacao_ticketC.xml"))  //"solicitacao_ticket.xml"
	SA1->(dbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
	cUf:=iif(len(AllTrim(SA1->A1_ESTC ))>0,AllTrim(SA1->A1_ESTC),AllTrim(SA1->A1_EST))
	AADD(aTROCASAN,{'{cod_convenio}',cNumCvn})
	if cTipo == "I"
		AADD(aTROCASAN,{'{tp_doc}',iif(SA1->A1_PESSOA="F","01","02")})
		AADD(aTROCASAN,{'{num_doc}',strzero(val(SA1->A1_CGC),15)})
		xNom:=LimEsp(EnCodeUtf8(NoAcento(alltrim(SA1->A1_NOME))))
		AADD(aTROCASAN,{'{pagador_nome}',LEft(xNom,40)})
		xEnd:=LimEsp(EnCodeUtf8(NoAcento(iif(len(AllTrim(SA1->A1_ENDCOB ))>0,AllTrim(SA1->A1_ENDCOB ),AllTrim(SA1->A1_END)))))
		AADD(aTROCASAN,{'{pagador_endereco}',LEFT(xEnd,40)})
		xBai:=LimEsp(iif(len(AllTrim(SA1->A1_BAIRROC ))>0,AllTrim(SA1->A1_BAIRROC ),AllTrim(SA1->A1_BAIRRO)))
		AADD(aTROCASAN,{'{pagador_bairro}',LEFT(xBai,30)})
		AADD(aTROCASAN,{'{pagador_cidade}',LEFT(iif(len(AllTrim(SA1->A1_MUNC ))>0,AllTrim(SA1->A1_MUNC ),AllTrim(SA1->A1_MUN)),20)})
		AADD(aTROCASAN,{'{pagador_uf}',iif(len(AllTrim(SA1->A1_ESTC ))>0,AllTrim(SA1->A1_ESTC),AllTrim(SA1->A1_EST))})
		AADD(aTROCASAN,{'{pagador_cep}',iif(len(AllTrim(SA1->A1_CEPC ))>0,AllTrim(SA1->A1_CEPC),AllTrim(SA1->A1_CEP))})
		AADD(aTROCASAN,{'{nosso_numero}',cNssNDV})
		AADD(aTROCASAN,{'{seu_numero}',alltrim(cIDCNAB33)})
		cVectoDt:=StrTran(dtoc(SE1->E1_VENCREA),'/','')
		AADD(aTROCASAN,{'{data_vencimento}',cVectoDt})
		cSData:=StrTran(dtoc(SE1->E1_EMISSAO),'/','')
		AADD(aTROCASAN,{'{data_emissao}',cSData})
		AADD(aTROCASAN,{'{cod_chave_dict}',cCodPix})
		AADD(aTROCASAN,{'{tipo_chave_dict}',cTipoChv})
 /* Código Descrição - Tabela de Espécie.
 02 DM - Duplicata Mercantil
 04 DS - Duplicata de Serviço
 12 NP - Nota Promissória
 13 NR - Nota Promissória Rural
 17 RC - Recibo
 20 AP - Apólice de Seguro
 31 BCC - Cartão de Crédito   023072
 97 CH - Cheque
 98 ND - Nota Promissória Direta
 99 OUT - Outros
 */
		AADD(aTROCASAN,{'{especie}','02'})
		nTotAbat := SomaAbat(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, "R", SE1->E1_MOEDA, dDataBase, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_FILIAL, dDataBase, SE1->E1_TIPO)
		cValor:=strzero(((SE1->E1_VALOR - (SE1->E1_DECRESC + nTotAbat))*100),15)
		AADD(aTROCASAN,{'{valor_nominal}',cValor})
		AADD(aTROCASAN,{'{multa}',strzero(nLFMUL,5)})
		AADD(aTROCASAN,{'{qt_dias_multa}','04'})
		AADD(aTROCASAN,{'{juros}',strzero(nLFJUR,5)})
		AADD(aTROCASAN,{'{tipo_desconto}','0'})
		AADD(aTROCASAN,{'{valor_desconto}',strzero(0,15)})
		AADD(aTROCASAN,{'{data_limite_desconto}',cVectoDt})
		AADD(aTROCASAN,{'{valor_abatimento}',strzero(0,15)})
/*
0 = Nao Protestar
1 = Protestar dias corridos
2 = Protestar dias úteis
3 = Utilizar Perfil Cedente
*/
		AADD(aTROCASAN,{'{tipo_protesto}','0'})
		AADD(aTROCASAN,{'{qt_dias_protesto}','00'})
		AADD(aTROCASAN,{'{qt_dias_baixa}','99'})
		AADD(aTROCASAN,{'{mensagem}',''})
//	cXML := AllTrim(EnCodeUtf8(NoAcento(GetDatSe1(cXML,aTROCASAN))))
	endif
	cXML := GetDatSe1(cXML,aTROCASAN)
	aRet:=GrvXml(cXML,1) // retorna array 3 posições  ({Num erro(0=ok,1=erro)  ,Mesnagem de erro  , Arq. Xml Gerado com pasta/caminho )
	if aRet[1] <> 0
		JanAtt(aRet[2])
	endif
Return(aRet)

static Function Xml033IT(cNumTkt,cVrs)
	Local aTROCASAN :={}
	Local cSData := ''
	Local aRet := {0,'Tudop OK',''}
	Local cXML := ''
	Default cVrs:='V5'
	cXML := GXmlLyt(left(cWorkDir,len(cWorkDir)-3), "inclusao_titulo"+cVrs+".xml")
	cSData:=StrTran(dtoc(dDatabase),'/','')
	AADD(aTROCASAN,{'{data_nsu}',cSData})
	AADD(aTROCASAN,{'{estacao}',cStation})
	AADD(aTROCASAN,{'{nsu}',iif(lAmbTst,"TST" + right(cNsu,17),cNsu)})
	AADD(aTROCASAN,{'{ticket}',cNumTkt})
	AADD(aTROCASAN,{'{tipo_ambiente}',iif(lAmbTst,"T","P")})
	//cXML := AllTrim(EnCodeUtf8(NoAcento(GetDatSe1(cXML,aTROCASAN))))
	cXML := GetDatSe1(cXML,aTROCASAN)
	aRet:=GrvXml(cXML,2) // retorna array 3 posições  ({Num erro(0=ok,1=erro)  ,Mesnagem de erro  , Arq. Xml Gerado com pasta/caminho )
	if aRet[1] <> 0
		JanAtt(aRet[2])
	endif
Return(aRet)

static Function Xml033Cs(cVrs,cNumTkt)
	Local aTROCASAN :={}
	Local cSData := ''
	Local aRet := {0,'Tudop OK',''}
	Local cXML := ''
	cXML := GXmlLyt(left(cWorkDir,len(cWorkDir)-3), "consulta_titulo"+cVrs+".xml")
	cSData:=StrTran(dtoc(SE1->E1_DTREG),'/','')
	AADD(aTROCASAN,{'{data_nsu}',cSData})
	AADD(aTROCASAN,{'{estacao}',cStation})
	AADD(aTROCASAN,{'{nsu}',iif(lAmbTst,"TST" + right(SE1->E1_NSUCOX,17),SE1->E1_NSUCOX)})
	AADD(aTROCASAN,{'{ticket}',cNumTkt})
	AADD(aTROCASAN,{'{tipo_ambiente}',iif(lAmbTst,"T","P")})
	cXML := GetDatSe1(cXML,aTROCASAN)
	aRet:=GrvXml(cXML,8) // retorna array 3 posições  ({Num erro(0=ok,1=erro)  ,Mesnagem de erro  , Arq. Xml Gerado com pasta/caminho )
	if aRet[1] <> 0
		JanAtt(aRet[2])
	endif
Return(aRet)

static Function X033Tkt
	local cticket := ''
	//Local nTam := 0
	Local nTamI := 0
	Local nTamF := 0
	if (SE1->(FieldPos("E1_TICKET")) > 0 ) .AND. len(alltrim(SE1->E1_TICKET))>0
		cTicket:=alltrim(SE1->E1_TICKET)
		nTamI := at("##INIBO##",cTicket)
		nTamF := at("##FIMBO##",cTicket)
		if nTamI > 0
			nTamI--
		endif
		if nTamI >0
			cTicket:= left(cTicket,nTamI)
		endif
	endif
return(cTicket)

static Function X033TP
	local cAMBIEN := ''
	Local cTicket := ''
	Local nTamI := 0
	Local nTamF := 0
	if (SE1->(FieldPos("E1_TICKET")) > 0 ) .AND. len(alltrim(SE1->E1_TICKET))>0
		cTicket:=alltrim(SE1->E1_TICKET)
		nTamI := at("##INIAMB##",cTicket)
		nTamF := at("##FIMAMB##",cTicket)
		if nTamI > 0
			nTamI--
			cAMBIEN:= SUBSTR(cTicket,nTamI,3)
		endif
	endif
return(cAMBIEN)


/*/{Protheus.doc} GetDatSe1
Função recebe um Template XML e a Array com os  Campos e dados para executar a troca no XML   
@type function
@version  1.00
@author assis
@since 26/04/2022
@param cXML, character, XML Template para ser efetuar a troca dos campos por dados 
@param aTROCASAN, array, Array com o Campos e dados para executar a troca.<BR>Ex: aTROCASAN[1,1]= '{Campo}' - aTROCASAN[1,2]= 'dados'
@return variant, Retorno o XML montando com os dados 
/*/
Static Function GetDatSe1(cXML,aTROCASAN)
	Local nKk
	cXML := StrTran(cXML, Chr(10), Space(0))
	cXML := StrTran(cXML, Chr(13), Space(0))
	For nKk:= 1 to Len(aTROCASAN)
		cXML := StrTran(cXML,aTROCASAN[Nkk,1],aTROCASAN[Nkk,2])
	Next
return(cXML)



Static Function GXmlLyt(cPath As Character, cFile As Character)
	Local oFile As Object    // OBJETO DE ACESSO AO ARQUIVO .XML
	Local cXML  As Character // CONTEÚDO DO ARQUIVO .XML
	// INICIALIZAÇÃO DE VARIÁVEIS
	cXML  := Space(0)
	oFile := FwFileReader():New(cPath + "\" + cFile) // CAMINHO ABAIXO DO ROOTPATH
	// SE FOR POSSÍVEL ABRIR O ARQUIVO, LEIA-O
	// SE NÃO, EXIBA O ERRO DE ABERTURA
	If (oFile:Open())
		cXML := oFile:FullRead() // EFETUA A LEITURA DO ARQUIVO
	Else
		Final("Couldn't find/open file: " + cPath + "\" + cFile)
	EndIf
	// NORMALIZA O XML DA ASSINATURA
	// cXML := XMLSerialize(cXML)
Return (cXML)


Static  Function GrvXml(cXml2Snd,nTip)
	Local cTempPath := '\CPROVA\' // GetTempPath(.T.)
	Local oWriter
	Local cNomXml   := ''
	Local nRetErr   := 0
	Local cMsgErr   := ''
	if nTip ==1
		cNomXml   := cTempPath + "REQUEST_TICKET_"+FWTIMESTAMP(1)+".XML"
	elseif nTip ==2
		cNomXml   := cTempPath + "REQUEST_INCLUSAO_TITULO_"+FWTIMESTAMP(1)+".XML"
	elseif nTip ==3
		cNomXml   := cTempPath + "VOLTA_TK_OBEJTO_XML"+FWTIMESTAMP(1)+".XML"
	elseif nTip ==4
		cNomXml   := cTempPath + "VOLTA_TIT_OBEJTO_XML"+FWTIMESTAMP(1)+".XML"
	elseif nTip ==5
		cNomXml   := cTempPath + "RETORNO_REQUEST_TICKET_"+FWTIMESTAMP(1)+".XML"
	elseif nTip ==6
		cNomXml   := cTempPath + "RETORNO_REQUEST_INCLUSAO_TITULO_"+FWTIMESTAMP(1)+".XML"
	elseif nTip ==7
		cNomXml   := cTempPath + "RETORNO_SONDA_TITULO_"+FWTIMESTAMP(1)+".XML"
	elseif nTip ==8
		cNomXml   := cTempPath + "REQUEST_SONDA_TITULO_"+FWTIMESTAMP(1)+".XML"
	endif
	/*
	fazer schema validade
	*/
	oWriter := FWFileWriter():New( cNomXml, .F.)
	If !oWriter:Create()
		nRetErr:= 1
		cMsgErr:= 'Erro ao criar o arquivo, problema de escrita'
		Return
	Endif
	If !oWriter:Write(cXml2Snd)
		nRetErr:= 1
		cMsgErr:= 'Problema ao escrever'
		Return
	Endif
	oWriter:Close()
	if nRetErr= 0
		//JanAtt('Arquivo ' + cNomXml + ', Foi gerado ! ')
	endif
Return({nRetErr,cMsgErr,cNomXml,cXml2Snd})







Static Function LfcrtPm( cFilePfx, cPass )
	Local cCert  := cCertPEM
	Local cError := ""
	Local lRet
	If !File( cCert )

		lRet := PFXCERT2PEM( cFilePfx, cCert, @cError, cPass )

		If !lRet
			JanAtt("Não foi possível extrair o certificado PEM")
			cCert := ""
		EndIf

	EndIf

Return cCert

//*********************************************************************
// Função que extrai a chave privada PEM do PFX
//*********************************************************************
Static Function LfchvP( cFilePfx, cPass )

	Local cKey   := cPKeyPEM
	Local cError := ""
	Local lRet

	If !File( cKey )

		lRet := PFXKEY2PEM( cFilePfx, cKey, @cError, cPass )

		If !lRet
			JanAtt("Não foi possível extrair a chave privada PEM")
			cKey := ""
		EndIf

	EndIf

Return cKey

//*********************************************************************
// Função que extrai a cadeia de certificação PEM do PFX
//*********************************************************************
Static function LfcaC( cFilePfx, cPass )

	Local cCA    := cCaPEM
	Local cError := ""
	Local lRet

	If !File( cCA )

		lRet := PFXCA2PEM( cFilePfx, cCA, @cError, cPass )

		If !lRet
			JanAtt("Não foi possível extrair a cadeia de certificação PEM")
			cCA := ""
		EndIf

	EndIf

Return cCA


static Function VldCerts
	Local cPFX      := cPathPFX
	Local cKey      := cPKeyPEM
	Local cCert     := cCertPEM
	Local cCA       := cCaPEM
	Local cPass		:= alltrim(Decode64( cPassPFX ))
	Local lRet      :=.t.
	// Verifica o arquivo PEM com o corpo do certificado
	If Empty( cCert ) .Or. !File( cCert )
		If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
			cCert    := LfcrtPm( cPFX, cPass )
			cCertPEM := cCert
			SX6->( DbGOTOP())
			If SX6->( DbSeek( xFilial("SX6") + "LF_SNT001" ) )
				IF SX6->(Reclock("SX6",.F.))
					SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCertPEM
				endif
			endif
			SX6->(MSUNLOCK())
			SX6->( DbGOTOP())
			If SX6->( DbSeek( xFilial("SX6") + "LF_SNT004" ) )
				IF SX6->(Reclock("SX6",.F.))
					SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPassPFX
				endif
			endif
			SX6->(MSUNLOCK())

//			PutMv( "LF_SNT001", cCertPEM )
		Else
			JanAtt("Não foi possível gerar o certificado digital ")
			lRet      :=.f.
		EndIf
	else
		aInfCert    	:= PFXInfo( cPFX, cPass )
		dEmiCert		:= stod('20'+left(aInfCert[1,4],6))
		dVctCert		:= stod('20'+left(aInfCert[1,5],6))
		cDestina 		:= cvaltochar(aInfCert[1,2])
		nDiaVct:=(date() - dVctCert)
		l30d :=( nDiaVct  <= 30 .and. nDiaVct > 0 )
		l15d :=(nDiaVct  <= 15 .and. nDiaVct > 0 )
		l07d :=(nDiaVct  <= 7 .and. nDiaVct > 0 )
		lExpirado:= dVctCert < date()
		if (l07d .or.l15d .or.l30d .or. lExpirado)
			cMsg        := 'Emitido em    : ' + dtoc(dEmiCert) + CRLF
			cMsg        += 'Validade      : <b>' + dtoc(dVctCert) +'</b>' + CRLF
			cMsg        += 'Destinatário  : ' + cDestina
			FWAlertWarning("Cerificado Digital "+iif(lExpirado,"EXPIRADO!","está próximo de Expirar") + CRLF +  cMSG, "AVISO - CERTIFICADO DIGITAL")
		endif
	EndIf

	// Verifica o arquivo PEM com a chave privada
	If Empty( cKey ) .Or. !File( cKey )
		If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
			cKey     := LfchvP( cPFX, cPass )
			cPKeyPEM := cKey
			SX6->( DbGOTOP())
			If SX6->( DbSeek( xFilial("SX6") + "LF_SNT002" ) )
				IF SX6->(Reclock("SX6",.F.))
					SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPKeyPEM
				endif
			endif
			SX6->(MSUNLOCK())
			//PutMv( "LF_SNT002", cPKeyPEM )
		Else
			JanAtt("Não foi possível gerar a chave privada do certificado digital ")
			lRet      :=.f.
		EndIf
	EndIf

	// Verifica o arquivo PEM com a cadeia de autoridades de certificação (Certificate Authority)
	If Empty( cCA ) .Or. !File( cCA )
		If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
			cCA    := LfcaC( cPFX, cPass )
			cCaPEM := cCA
			SX6->( DbGOTOP())
			If SX6->( DbSeek( xFilial("SX6") + "LF_SNT003" ) )
				IF SX6->(Reclock("SX6",.F.))
					SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCaPEM
				endif
			endif
			SX6->(MSUNLOCK())
			PutMv( "LF_SNT003", cCaPEM )
		Else
			JanAtt("Não foi possível extrair a autoridade certificadora do certificado digital ")
			lRet      :=.f.
		EndIf
	EndIf
Return(lRet)

static function JanAtt(cMSgt,ntipo)
	default nTipo := 1
	if lUnqTit
		if nTipo == 1
			MsgAlert(cMSgt)
		elseif nTipo ==2

			Aviso('Atenção',cMSgt, {'Ok'}, 03)
		endif

	endif
return

Static Function XCO33MV
	// Path do certificado pfx exportado
	dbSelectArea("SX6")
	If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT000" ) )
		RecLock("SX6", .T.)
		//SX6->X6_FIL 	:= xFilial("SE1")
		SX6->X6_VAR     := "LF_SNT000"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path do certificado pfx exportado"
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPathPFX
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf

	cPathPFX := iif(len(AllTrim( SuperGetMv("LF_SNT000",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT000",.F.,"") ),cPathPFX)

	// Senha do certificado em base64
	dbSelectArea("SX6")
	If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT004" ) )
		RecLock("SX6", .T.)
		//SX6->X6_FIL 	:= xFilial("SE1")
		SX6->X6_VAR     := "LF_SNT004"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Senha do certificado em base64"
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPassPFX
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf

	cPassPFX := AllTrim( SuperGetMv("LF_SNT004",.F.,"") )

	// Path do certificado em formato PEM
	dbSelectArea("SX6")
	If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT001" ) )
		RecLock("SX6", .T.)
		//SX6->X6_FIL 	:= xFilial("SE1")
		SX6->X6_VAR     := "LF_SNT001"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path do certificado em formato PEM"
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCertPEM
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf

	cCertPEM := iif(len(AllTrim( SuperGetMv("LF_SNT001",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT001",.F.,"") ),cCertPEM)

	// Path da chave privada em formato PEM
	dbSelectArea("SX6")
	If !SX6->( DbSeek( xFilial("SX6")+ "LF_SNT002" ) )
		RecLock("SX6", .T.)
//		SX6->X6_FIL 	:= xFilial("SE1")
		SX6->X6_VAR     := "LF_SNT002"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path da chave privada em formato PEM"
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPKeyPEM
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf

	cPKeyPEM := iif(len(AllTrim( SuperGetMv("LF_SNT002",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT002",.F.,"") ),cPKeyPEM)

	// Path da autoridade certificadora em formato PEM
	dbSelectArea("SX6")
	If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT003" ) )
		RecLock("SX6", .T.)
		//	SX6->X6_FIL 	:= xFilial("SE1")
		SX6->X6_VAR     := "LF_SNT003"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path da autoridade certificadora em formato PEM"
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCaPem
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf

	cCaPEM := iif(len(AllTrim( SuperGetMv("LF_SNT003",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT003",.F.,"") ),cCaPem)
	// NSU at
	dbSelectArea("SX6")
	DBSetorder(1)
	If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT005" ) )
		RecLock("SX6", .T.)
		SX6->X6_VAR     := "LF_SNT005"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "NSU "
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := repl('0',19) + "1"
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf
	dbSelectArea("SX6")
	If !SX6->( DbSeek(xFilial("SX6") + "LF_SNT006" ) )
		RecLock("SX6", .T.)
		//	SX6->X6_FIL 	:= xFilial("SE1")
		SX6->X6_VAR     := "LF_SNT006"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "NOSSO NUMERO"
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := repl('0',12) + "4"
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf
	dbSelectArea("SX6")
	If !SX6->( DbSeek(xFilial("SX6") + "LF_SNT007" ) )
		RecLock("SX6", .T.)
		//	SX6->X6_FIL 	:= xFilial("SE1")
		SX6->X6_VAR     := "LF_SNT007"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Ambiente C.O.XML (T)este (P)rodução"
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "T"
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf
return

Static Function TktErr(nCodErr)
	Local aErros:={}
	aadd(aErros,{0,"Ticket validado ok"})
	aadd(aErros,{1,"Erro, dados de entrada inválidos"})
	aadd(aErros,{2,"Erro interno de criptografia"})
	aadd(aErros,{3,"Erro, Ticket já utilizado anteriormente"})
	aadd(aErros,{4,"Erro, Ticket gerado para outro sistema"})
	aadd(aErros,{5,"Erro, Ticket expirado"})
	aadd(aErros,{6,"Erro interno (dados)"})
	aadd(aErros,{7,"Erro interno (timestamp)"})
return(aErros[nCodErr+1,2])

static Function BnkErrs(cCodErr)
	Local aErros:={}

	aadd(aErros,{"@ERYKE0001","Título existente"})
	aadd(aErros,{"@ERYKE0411","Título Inexistente"})
	aadd(aErros,{"00000","Título registrado em cobrança"})
	aadd(aErros,{"00001","Nosso número inválido / incompatível"})
	aadd(aErros,{"00007","Espécie do documento inválida"})
	aadd(aErros,{"00016","Data de vencimento inválida"})
	aadd(aErros,{"00026","Data de vencimento maior que 10 anos"})
	aadd(aErros,{"00057","CEP do sacado incorreto"})
	aadd(aErros,{"00058","CPF / CNPJ incorreto"})\
	aadd(aErros,{"00059","Abatimento + Segundo Desconto deve ser menor que o valor do título"})
	aadd(aErros,{"00060","Abatimento + Terceiro Desconto deve ser menor que o valor do título"})
	aadd(aErros,{"00075","Segundo Desconto maior ou igual ao valor do título"})
	aadd(aErros,{"00076","Terceiro Desconto maior ou igual ao valor do título"})
	aadd(aErros,{"00086","Data do segundo Desconto inválido"})
	aadd(aErros,{"00087","Data do terceiro Desconto inválido"})
	aadd(aErros,{"00093","Valor do título não informado"})
	aadd(aErros,{"00098","Data emissão inválida"})
	aadd(aErros,{"00100","Data emissão maior que a data vencimento"})
	aadd(aErros,{"00101","Formato do campo TITULO.TIPO-CHAVE-DICT inválido."})
	aadd(aErros,{"00102","Endereço do sacado não informado"})
	aadd(aErros,{"00103","Município do sacado não informado"})
	aadd(aErros,{"00107","Unidade da federação incorreta"})
	aadd(aErros,{"00113","Valor desconto inválido"})
	aadd(aErros,{"00124","CEP do sacado não encontrado"})
	aadd(aErros,{"00128","Código protesto inválido"})
	aadd(aErros,{"00145","Tipo de documento inválido"})
	aadd(aErros,{"00147","Quantidade de dias para protesto inválido"})
	aadd(aErros,{"00160","Bairro do sacado não informado"})
	aadd(aErros,{"00176","Registro não encontrado"})
	aadd(aErros,{"00199","Tipo de documento do sacador/avalista inválido"})
	aadd(aErros,{"00200","CPF/CNPJ do sacador/avalista não numérico"})
	aadd(aErros,{"00201","CPF/CNPJ do sacador/avalista inválido"})
	aadd(aErros,{"00202","Nome do sacador/avalista inválido"})
	aadd(aErros,{"00391","Valor do segundo desconto não numérico"})
	aadd(aErros,{"00393","Valor do terceiro desconto não numérico"})
	aadd(aErros,{"00398","Segundo desconto não permitido"})
	aadd(aErros,{"00399","Terceiro desconto não permitido"})
	aadd(aErros,{"00408","Valor da primeira partilha inválida"})
	aadd(aErros,{"00409","Código emitente da primeira partilha inválido"})
	aadd(aErros,{"00410","Valor da segunda partilha inválida"})
	aadd(aErros,{"00411","Código emitente da segunda partilha inválido"})
	aadd(aErros,{"00412","Valor da terceira partilha inválida"})
	aadd(aErros,{"00413","Código emitente da terceira partilha inválido"})
	aadd(aErros,{"00414","Valor da quarta partilha inválida"})
	aadd(aErros,{"00415","Código emitente da quarta partilha inválido"})
	aadd(aErros,{"00416","Valor total da partilha diferente do valor do título"})
	aadd(aErros,{"00422","Certificado inconsistente"})
	aadd(aErros,{"00423","Estação não é do convênio"})
	aadd(aErros,{"00424","Convênio não marcado para troca de mensagem para entrada online"})
	aadd(aErros,{"00425","Ambiente marcado como teste e NSU não é de teste"})
	aadd(aErros,{"00426","Ambiente marcado como produção com NSU de teste"})
	aadd(aErros,{"00427","Valor nominal inválido para o tipo de pagamento"})
	aadd(aErros,{"00428","Convenio não está ativo"})
	aadd(aErros,{"00429","Tipo desconto inválido"})
	aadd(aErros,{"00430","Isento com valor de desconto"})
	aadd(aErros,{"00431","Campo nosso número não numérico"})
	aadd(aErros,{"00432","Tipo de pagamento inválido"})
	aadd(aErros,{"00433","Data limite desconto inválida"})
	aadd(aErros,{"00434","Quantidade de pagamentos parciais inválido"})
	aadd(aErros,{"00444","Tipo de valor inválido"})
	aadd(aErros,{"00464","Percentual mínimo inválido, menor que mínimo permitido"})
	aadd(aErros,{"00465","Percentual mínimo inválido, menor que máximo permitido"})
	aadd(aErros,{"00468","Percentual máximo inválido, menor que mínimo permitido"})
	aadd(aErros,{"00469","Percentual máximo inválido, maior que o máximo permitido"})
	aadd(aErros,{"00470","Percentual máximo inválido, menor que o mínimo informado"})
	aadd(aErros,{"00473","Valor mínimo inválido para o valor nominal zerado"})
	aadd(aErros,{"00474","Valor mínimo inválido, maior que o valor do título"})
	aadd(aErros,{"00475","Valor mínimo inválido, maior que o permitido"})
	aadd(aErros,{"00479","Valor máximo inválido, menor que o valor do título"})
	aadd(aErros,{"00480","Valor máximo inválido, menor que o valor mínimo informado"})
	aadd(aErros,{"00482","Valor mínimo deve ser maior que zeros"})
	nPos := aScan(aErros,{|x| x[1] == cCodErr })
RETURN(aErros[nPos,2])



Static Function VisXml(cXmlFile)
	Local cTempPath := GetTempPath(.T.)
	Local cFile := cTempPath +'teste.xml'
	Local oDlg
	Local oXml
	Local ofileXML
	if !file(cXmlFile)
		ofileXML := FCREATE(cFile)
		If ofileXML>0
			FWrite(ofileXML, cXmlFile)
			FClose(ofileXML)
		else
			cFile := cXmlFile
		EndIf
	endif
	oDlg := TDialog():New(150,130,500,500,'',,,,,,,,,.T.)
	oXml := TXMLViewer():New(10, 10, oDlg , cFile, 150, 150, .T. )
	if oXml:setXML(cFile)
		Alert("Arquivo não encontrado")
	EndIf
	oDlg:Activate()
Return



static Function easyvld(Schm2vld,cXml2Vld)
	local lRet :=.T.
	//  esta funcionando, masd no momento não vou validar o schema . (01/06/22)
	Local cError := ''
	Local cWarning := ''
	if XmlSVldSch ( cXml2Vld, Schm2vld, @cError, @cWarning )
		JanAtt("XML Valido")
	else
		JanAtt("XML Invalido. Erro: "+ cError+" Warning "+ cWarning)
		lRet:=.F.
	endif
return(lRet)


Static Function Mod11(cData)
	LOCAL L, D, P := 0
	L := Len(cdata)
	D := 0
	P := 1
	DV:= " "
	nResto := 0
	Do While L > 0
		P := P + 1
		D := D + (Val(SubStr(cData, L, 1)) * P)
		If P = 9  //Volta para o inicio, ou seja comeca a multiplicar por 9,8,7...
			P := 1
		End
		L := L - 1
	EndDo
	nResto := mod(D,11)  //Resto da Divisao
	If nResto = 0 .or. nResto = 1
		DV := 0
	Else
		DV := (11 - nResto)
	EndIf
Return(DV)



/*
Static Function GerXCO33(cStrInf)
	Local cStrCab :=''
	Local cStrRod :=''
	Local cString :=''
	cStrCab +='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:impl="http://impl.webservice.dl.app.bsbr.altec.com/">'
//	cStrCab +='<soapenv:Header/>'
//	cStrCab +='<soapenv:Body>'
//	cStrRod +='</soapenv:Body>'
	cStrRod +='</soapenv:Envelope>'
	cString:= cStrCab+cStrInf+cStrRod
return(cString)
*/



/*
Static Function LFPRPFX(cPFXPath,cPFXPath)
SetPrvt("oDlg1","oGrp1","oSay1","oSay2","oGet1","oGet2","oBtn1","oBtn2")
oDlg1      := MSDialog():New( 092,232,248,856,"Configuração Inicial Leef Gx",,,.F.,,,,,,.T.,,,.T. )
oGrp1      := TGroup():New( 004,004,048,300," Dados do Certificado Digital ",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
oSay1      := TSay():New( 016,008,{||"Arquivo PFX"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
oSay2      := TSay():New( 029,008,{||"Senha :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
oGet1      := TGet():New( 014,044,{|u| If(PCount()>0,cPFXPath:=u,cPFXPath)},oGrp1,232,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPFXPath",,)
oGet2      := TGet():New( 027,044,{|u| If(PCount()>0,cSenhaPFX:=u,cSenhaPFX)},oGrp1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","cSenhaPFX",,)
oBtn1      := TButton():New( 012,280,"...",oGrp1,{||cPFXPath=cGetFile(cTipo," Selecao do Certificado Digital",0,'',.T.,GETF_LOCALHARD+GETF_NETWORKDRIVE+GETF_MULTISELECT,.F.)},012,012,,,,.T.,,"",,,,.F. )
oBtn2      := TButton():New( 052,264,"Fechar",oDlg1,{||cSenhaPFX:=Encode64(cSenhaPFX),oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
oDlg1:Activate(,,,.T.)
Return

*/

Static  Function XCOSANT(cURL,cXml,lSecure)
	Local	lRet   := .F.
	local cError := ''
	Local cSoap := ''
	Local cKey      := cPKeyPEM
	Local cCert     := cCertPEM
	Local cCA       := cCaPEM
	Local cPass     := alltrim(Decode64( cPassPFX ))
	Default lSecure := .T.
	if lAmbTst
		cNsu := "TST" + right(cNsu,17)
	endif
	oWsdl                  := TWsdlManager():New()
	oWsdl:nTimeout         := 120
	oWsdl:lverbose         := .t.
	oWsdl:lSSLInsecure 	   := .T.   // assis 310322 1534
	if lSecure
		oWsdl:cSSLCACERTFILE   := cCA
		oWsdl:cSSLCertFile     := cCert
		oWsdl:cSSLKeyFile      := cKey
		oWsdl:cSSLKeyPwd       := cPass
	endif
	// oWsdl:SetAuthentication(cLgnSpark,cPswSpark)
	xRet                   := oWsdl:ParseURL(cURL+"/ticketendpointservice?wsdl")
	if xRet == .F.
		conout("Erro ParseURL: " + oWsdl:cError)
		Return
	endif
	// Define a operação
	lRet                   := oWsdl:SetOperation("registraTitulo")
	If lRet == .F.
		conout("Erro SetOperation: " + oWsdl:cError)
		return
	EndIf
	oWsdl:SendSoapMsg(EncodeUTF8(cXml))
	cSoap := (oWsdl:GetSoapResponse())
	If Empty(cSoap)
		cError := "Não foi possíel realizar a comunicacao: Operadora Fora do Ar"
		lRet   := .F.
	Else
		//PtLogPTWeb(aParam[6],cSoap,"Resposta do EndPoint","Soap Recebido:")
		Alert("Resposta do EndPoint","Soap Recebido:")
	EndIf
	If !lRet .And. !Empty(oWsdl:cError)
		If (nAt := At('FAULT STRING:',Upper(oWsdl:cError)) ) > 0
			cError := "Não foi possíel realizar a comunicacao: " + Substr(oWsdl:cError,nAt+len('FAULT STRING:'),len(oWsdl:cError)) //"N? foi poss?el realizar a comunicacao: "
		Else
			cError := "Não foi possíel realizar a comunicacao: " + oWsdl:cError // "N? foi poss?el realizar a comunicacao: "
		EndIf
		lRet := .F.
	EndIf
	freeObj(oWsdl)
	oWsdl := nil
	Alert(cError)
return(cSoap)

static Function UltNsu
	Local aArea := GetArea()
	Local ncNSU :=''

	// Define o código a ser utilizado
	cQuery := "SELECT MAX(E1_NSUCOX) NUNICO  FROM "+ RetSqlName("SE1") +" WHERE E1_FILIAL = '"+ xFilial("SE1") +"' AND E1_DTREG = '"+ dtos(date())  +"' "   // AND D_E_L_E_T_ = ' '
	TCQuery cQuery New Alias ( cAliasCad := GetNextAlias() )
	if empty(ncNSU := alltrim((cAliasCad)->NUNICO))
		ncNSU := '1'
	endif
	(cAliasCad)->( DbCloseArea() )
	RestArea( aArea )
return(ncNSU)


User function InCox()
	Local lRet := .F.
	if select("SE1") = 0
		DbSelectarea("SE1")
	endif
	if SE1->(FieldPos("E1_CBBANCO")) > 0
		If !Empty(SE1->E1_CBBANCO)
			lRet     := .T.
		EndIf
	endif
Return(lret)



static function REST33(cUrl,cXml33,aHead33,cPAthWS)
	Local cRetJson      :=""
	local cError := ''
	default cPAthWS:= "/"
	oRestClient   := fwRest():New(cUrl)
	oRestClient:setPath(cPAthWS)
	oRestClient:SetPostParams( cXml33 )
	If oRestClient:POST( aHead33)  // , cXml33
		cError := ""
		nStatus := HTTPGetStatus(@cError)
		R1:= oRestClient:getResult()
		if nStatus == 200
			cRetJson := R1
		else
			if Empty(R1)
				cRetJson := "Erro Desconhecido"
			else
				cRetJson := strtran(r1, '\r\n', chr(13)+chr(10))
			endif
		endif
	Else
		e1:=oRestClient:getLastError()
		e2:=oRestClient:getResult()
		cRetJson := e1 + CRLF + IF(e2==nil, "", E2)
	EndIf
	//Alert("Func:REST33"+CRLF+cRetJson)
	FreeObj(oRestClient)
return(cRetJson)



Static Function ValidPerg()
	local _aArea  := GetArea ()
	local _aRegs  := {}
	_aRegs = {}
//             ORDEM PERGUNT                           PERSPA PERENG VARIAVL    TIPO TAM DEC PRESEL GSC  VALID              VAR01  DEF01        DEFSPA1             DEFENG1             CNT01      VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
	AADD(_aRegs,{"01", "Banco            			  ", "",    "",    "mv_ch1", "C", 03, 0,  0,     "G", "",           "mv_par01", "",				  "",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SEECOX","S",   "",	   "",    ""            })
	AADD(_aRegs,{"02", "Agência:                      ", "",    "",    "mv_ch2", "C", 05, 0,  0,     "G", "",           "mv_par02", "",                "",                 "",                 "",   "",   "",             	 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"03", "Conta:                        ", "",    "",    "mv_ch3", "C", 10, 0,  0,     "G", "",           "mv_par03", "",           	  "",                 "",                 "",   "",   "",    			 "",                "",                "",   "",   "",	   "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"04", "Sub-Conta:                    ", "",    "",    "mv_ch4", "C", 03, 0,  0,     "G", "",           "mv_par04", "",                "",                 "",                 "",   "",   "",         	     "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{"05", "Abrir Boleto (PDF) ?          ", "",    "",    "mv_ch5", "C", 01, 0,  0,     "C", "",           "mv_par05", "1=Sim",           "1=Si",          "1=YES",               "",   "", "2=Não",                "2=No",                "2=No",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	u_LFPerg(_aRegs,cPerg)
	Restarea(_aArea)
Return




Static Function RetVldx(cXml)
	local oXML
	Local iZ,iP := 1
	local aReturn :={}
	oXML := TXMLManager():New()
	If !oXML:Parse( cXML )
		Return .F.
	Endif
	sfDebugXml(oXML,@aReturn,{"return","TicketResponse#ticket","faultcode#faultstring"})

	VarINfo("aReturn",aReturn)
	// Exibe os retornos
	For iZ := 1 To Len(aReturn)
		Aadd(aItemRet,{"","","",0,0,0,0,0,CTOD(""),"",0,0})
		nLinWms	:= Len(aItemRet)
		// {"return","path","",{"advised","path","valor"},""}
		For iP := 4 To Len(aReturn[iZ])
			//MsgAlert(aReturn[iZ,iP,3],"aReturn: "+aReturn[iZ,iP,1])
			// Produto /  Lote / Em Aviso / Disponível / Validade / Bloqueado
			If aReturn[iZ,iP,1] == "advised"							// 7
				aItemRet[nLinWms,7]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "articleRef" 					// 1
				aItemRet[nLinWms,1]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "available" 						// 6
				aItemRet[nLinWms,6]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "lotRef" 						// 3
				aItemRet[nLinWms,3]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "reserved" 						// 5
				aItemRet[nLinWms,5]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "unit" 							// 2
				aItemRet[nLinWms,2]	:= aReturn[iZ,iP,3]
			ElseIf aReturn[iZ,iP,1] == "inStock" 						// 4
				aItemRet[nLinWms,4]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "locked" 						// 8
				aItemRet[nLinWms,8]	:= Val(aReturn[iZ,iP,3])
			ElseIf aReturn[iZ,iP,1] == "bestBeforeEnd"
				aItemRet[nLinWms,9]	:= STOD(StrTran(aReturn[iZ,iP,3],"-",""))
			Endif
		Next
	Next
	VarInfo("aItemRet",aItemRet)
return

Static Function sfDebugXml(oXML,aReturn,aTagSearch)

	// Variáveis Caractere
	Local 	cTextOut	:= ""
	// Variáveis Numéricas
	Local 	nI
	Local	nLen
	// Variável Logica
	Local	lRet1
	Local	lRet2
	Local	lLoop
	// Variável Indefinida
	Local	xRet

	lLoop := .T.
	while lLoop
		cTextOut += "Name: " + oXML:CNAME + CRLF
		cTextOut += "Path: " + oXML:CPATH + CRLF
		cTextOut += "Value: " + oXML:CTEXT + CRLF
		If oXML:CNAME == aTagSearch[1]
			Aadd(aReturn,{ oXML:CNAME,oXML:CPATH,oXML:CTEXT })
		ElseIf oXML:CNAME $ aTagSearch[2]
			Aadd(aReturn[Len(aReturn)],{ oXML:CNAME,oXML:CPATH,oXML:CTEXT})
		Endif
		xRet := oXML:DOMHasAtt() //Retorna verdadeiro (.T.) caso possua algum atributo. Caso contrário, falso (.F.).
		if !xRet
			//cTextOut += "No attributes" + CRLF
		else
			If  oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
				xRet := oXML:DOMGetAttArray()
				nLen := Len( xRet )
				//cTextOut += cValToChar( nLen ) + " attributes:" + CRLF
				for nI := 1 to nLen
					cTextOut += "Attribute " + cValToChar( nI ) + CRLF
					cTextOut += "Name: " + xRet[nI][1] + CRLF
					cTextOut += "Value: " + xRet[nI][2] + CRLF
					cTextOut += ""
				next nI
			Endif
		endif
		xRet := oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
		cTextOut += "Next node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasPrevNode()
		cTextOut += "Previous node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasParentNode()
		cTextOut += "Parent node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMHasChildNode()
		cTextOut += "Children node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

		xRet := oXML:DOMChildCount()
		cTextOut += "# of Children: " + cValToChar( xRet ) + CRLF

		if oXML:DOMHasChildNode()
			xRet := oXML:DOMChildNode()
		elseif oXML:DOMHasNextNode()
			xRet := oXML:DOMNextNode()
		else
			lRet1 := oXML:DOMParentNode()
			if lRet1
				lRet2 := oXML:DOMNextNode()

				while !lRet2
					lRet1 := oXML:DOMParentNode()
					lRet2 := oXML:DOMNextNode()

					if !lRet1 .And. !lRet2
						Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
						Return
					endif
				enddo

				loop
			else
				cTextOut += "Error not possible, once it came from a parent" + CRLF
				Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
				Return
			endif
		endif

		if xRet == .F.
			cTextOut += "Error: " + oXML:Error() + CRLF
			Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
			Return
		endif
	enddo
	//Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)

Return


// 	oWsdl:lUseNSPrefix := .T.
// //
// 	aComplex := oWsdl:ComplexInput()
// 	oWsdl:SetComplexOccurs( aComplex[1][1],1 )
// 	aSimple := oWsdl:simpleInput()

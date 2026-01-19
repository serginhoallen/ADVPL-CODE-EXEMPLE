
#Include "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶
¶¶+-----------------------------------------------------------------------+¶¶
¶¶¶Funcao    ¶ SIREF01	  ¶ Autor ¶Jo„o Elso      ¶ Data ¶ 2020/11/17	  ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶E-mail	 ¶ joaoelsovieira@godados.com								  ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶Descricao ¶Funcao que constroi e envia o JSON dos balancetes para a 	  ¶¶¶
¶¶¶ANTT																 	  ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶ Uso      ¶Concebra                                                    ¶¶¶
¶¶+-----------------------------------------------------------------------+¶¶
¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶
*/
user function SIREF01(gdAlias,gdRecNo)
	local aArea := getArea()

	local cToken := alltrim(GetMv("MV_XSTOK",,"PRD 8366395D68CDAC28A8T98731ACA60FEB8EDA0092"))//"HML 98QA23EDG678UJU7654RTGG8909OLKMGBFW2234L"))
	local cBaseURL := alltrim(GetMv("MV_XSURL",,"https://sirefrodservices.antt.gov.br"))//"https://appservices-hml.antt.gov.br/sirefrodServices"))
	local cEndPoint := "/receberBalancetes"
	local cURL := cBaseURL + cEndPoint
	local cCertificate := alltrim(GetMv("MV_XSCER",,"\certificado\Cert_PEM\cert.pem"))
	local cPrivKey := alltrim(GetMv("MV_XSCHV",,"\certificado\Cert_PEM\key.pem"))
	local cPassWord := alltrim(GetMv("MV_XSPSSD",,"concebra1902"))
	local cPostParms := ""
	Local nTimeOut := 120
	Local aHeadOut := {}
	Local cHeadRet := ""
	Local cPostRet := ""
	local lClient := .F. //Servidor
	Local cStatus := ""
	local cDescricao := ""
	Local cEoL   := chr(13)+chr(10)

	//Envio
	local jPeriod
	local jConta
	local jDesc
	local jSldAnt
	local jDebito
	local jCredito
	local jNatOP

	//Resposta
	local rPeriodo
	local rConta
	local rCodigo
	local rSucesso
	local rMensagem
	local cErr

	DbSelectArea('ZZK')
	ZZK->(DbGoTo(gdRecNo))

	cPeriod := alltrim(ZZK->ZZK_PERIOD)
	cConta := alltrim(ZZK->ZZK_CONTA)
	cVersao := alltrim(ZZK->ZZK_VERSAO)
	cData := DtoS(date())
	cTime := Time()

	jPeriod := alltrim(substr(cPeriod,5,2)+substr(cPeriod,1,4))
	jConta := u_fMascara(cConta)
	jDesc := alltrim(ZZK->ZZK_DESC)
	jSldAnt := ZZK->ZZK_SLDANT
	jDebito := ZZK->ZZK_DEBITO
	jCredito := ZZK->ZZK_CREDIT
	jNatOP := ZZK->ZZK_NATOP


	aadd(aHeadOut,'Content-Type: application/json')
	aadd(aHeadOut,'Authorization:'+cToken)


	cPostParms := '[{' + cEoL
	cPostParms += '"mesAnoReferencia": "'+jPeriod+'",' + cEoL
	cPostParms += '"contaContabil": "'+jConta+'",' + cEoL
	cPostParms += '"descricao": "'+jDesc+'",' + cEoL
	cPostParms += '"saldoAnterior": '+transform(jSldAnt,'@R 99999999999999.99')+',' + cEoL
	cPostParms += '"debito": '+transform(jDebito,'@R 99999999999999.99')+',' + cEoL
	cPostParms += '"credito": '+transform(jCredito,'@R 99999999999999.99')+',' + cEoL
	cPostParms += '"naturezaOperacao": "'+jNatOP+'"' + cEoL
	cPostParms += '}]'

	cPostParms := EncodeUtf8( cPostParms, "cp1252" )

	cPostRet := HTTPSPost( cURL, cCertificate, cPrivKey, cPassWord, "", cPostParms, nTimeOut, aHeadOut, @cHeadRet,lClient )

	cStatus := HttpGetStatus(@cDescricao)

	cStatus := cValtoChar(cStatus)

	cPostRet := DecodeUTF8(cPostRet, "cp1252")


	oJson := JSonObject():New()
	cErr  := oJSon:fromJson(cPostRet)

	If ValType(cErr) == 'C'
		MsgStop(cErr,"JSON PARSE ERROR")
		Return
	Endif

	if cStatus != '200'

		rPeriodo := oJson[1]['mesAnoReferencia']
		rConta := oJson[1]['contaContabil']

		oErros := oJson[1]['erros']
		rCodigo := cValtoChar(oErros[1]['codigo'])
		rSucesso := oErros[1]['success']
		rMensagem := oErros[1]['mensagem']
	elseif cStatus == '200'
		rCodigo := cValtoChar(oJson['codigo'])
		rSucesso :=	oJson['success']
		rMensagem := oJson['mensagem']
	endif
	//HTTPSPost( < cURL >, < cCertificate >, < cPrivKey >, < cPassword >, [ cGETParms ], [ cPOSTParms ], [ nTimeOut ], [ aHeadStr ], [ @cHeaderRet ], [ lClient ] )
    /*
    cURL _ caractere _ Indica o endereÁo HTTP com a pasta e o documento solicitado
    cCertificate _ caractere _ Indica o path do arquivo, em formato PEM (modelo Apache), do arquivo que contÈm o certificado digital
    cPrivKey _ caractere _ Indica o path da chave privada, em formato PEM (modelo Apache), do arquivo que contÈm a chave privada, referente ao certificado digital
    cPassword _ caractere _ Indica a senha que sera utilizada para a abertura da chave privada. Para uma chave privada que nao possua senha deve ser informada uma string vazia
    cGETParms _ caractere _ Indica uma string de parametros, do tipo GET, que serao enviados ao servidor HTTP atravÈs da URI. Caso nao seja especificado, este parametro e considerado vazio ("")
    cPOSTParms _ caractere _ Indica uma string de parametros, do tipo POST, que serao enviados ao servidor HTTP atravÈs do pacote HTTP. Caso nao seja especificado, este parametro e considerado vazio ("").
    nTimeOut _ numerico _ Indica o tempo, em segundos, maximo de inatividade permitido durante a recepcao do documento. Caso nao seja especificado, o valor assumido sera de 120 segundos
    aHeadStr _ vetor _ Indica o array que contem as strings que serao acrescentadas no header da requisicao HTTP que sera realizada
    cHeaderRet _ caractere _ Indica a string que contera o header de resposta HTTP enviado pelo servidor requisitado. Observacao: A vari·vel deve ser declarada antes da chamada da funcao
    lClient _ logico _ Indica se o POST sera feito pelo SmartClient (.T.) ou pelo AppServer (.F.). Valor padrao: .F.
    */
	Begin Transaction
		if rSucesso
			RecLock("ZZL",.T.)
			ZZL->ZZL_FILIAL := xFilial()
			ZZL->ZZL_PERIOD := cPeriod
			ZZL->ZZL_CONTA := cConta
			ZZL->ZZL_VERSAO := cVersao
			ZZL->ZZL_DATA := StoD(cData)
			ZZL->ZZL_HORA := cTime
			ZZL->ZZL_CODERR := rCodigo
			ZZL->ZZL_MENSG := rMensagem
			ZZL->ZZL_CODRET := alltrim(cStatus)
			ZZL->ZZL_MSGRET := alltrim(cDescricao)
			ZZL->ZZL_STATUS := iif(alltrim(cStatus)=='200','0','1')
			ZZL->ZZL_JSENV := cPostParms
			ZZL->ZZL_JSRET := cPostRet
			MsUnlock()
		endif

		RecLock("ZZK",.F.)
		ZZK_STATUS := iif(alltrim(cStatus)=='200','0','1')
		MsUnlock()

		u_fAtuPer(cPeriod)

	End Transaction



	restArea(aArea)
return


user function SIREF01A(gdAlias,gdRecNo)
	local aArea := getArea()

	Local oButton1
	Local oButton2
	//Local oButton3
	Local oButton4
	Local oGet1

	Local oGet2

	Local oGet3

	Local oGroup1
	Local oSay1
	Local oSay2
	Local oSay3

	//Declarando os objetos de cores para usar na coluna de status do grid
	Private oVerde  	:= LoadBitmap( GetResources(), "BR_VERDE")
	Private oAzul  	:= LoadBitmap( GetResources(), "BR_AZUL")
	Private oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO")
	Private oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO")
	//Dados aCols
	Private oLista                    //Declarando o objeto do browser
	Private aCabecalho  := {}         //Variavel que montar√° o aHeader do grid
	Private aColsEx 	:= {}         //Vari√°vel que receber√° os dados

	Private oDlg

	Private cPeriod := ""
	Private cConta := ""
	Private  cVersao := ""

	DbSelectArea('ZZK')
	ZZK->(DbGoTo(gdRecNo))

	cPeriod := ZZK->ZZK_PERIOD
	cConta := alltrim(ZZK->ZZK_CONTA)
	cVersao := alltrim(ZZK->ZZK_VERSAO)

	DEFINE MSDIALOG oDlg TITLE "STATUS" FROM 000, 000  TO 500, 750 COLORS 0, 16777215 PIXEL

	@ 000, 000 GROUP oGroup1 TO 250, 375 PROMPT "Status Envio" OF oDlg COLOR 0, 16777215 PIXEL
	@ 020, 017 SAY oSay1 PROMPT "Periodo" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 017, 090 SAY oSay2 PROMPT "Conta" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 017, 180 SAY oSay3 PROMPT "Vers„o" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 032, 017 MSGET oGet1 VAR cPeriod SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL WHEN .F.
	@ 032, 090 MSGET oGet2 VAR cConta SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL WHEN .F.
	@ 033, 180 MSGET oGet3 VAR cVersao SIZE 025, 010 OF oDlg COLORS 0, 16777215 PIXEL WHEN .F.
	@ 209, 017 BUTTON oButton1 PROMPT "Enviar" SIZE 037, 012 OF oDlg PIXEL ACTION u_SIREF01(gdAlias,gdRecNo)
	@ 230, 017 BUTTON oButton2 PROMPT "Atualizar" SIZE 037, 012 OF oDlg PIXEL ACTION Carregar()
	//@ 210, 300 BUTTON oButton3 PROMPT "Atualizar" SIZE 037, 012 OF oDlg PIXEL ACTION Carregar()
	@ 230, 300 BUTTON oButton4 PROMPT "Fechar" SIZE 037, 012 OF oDlg PIXEL ACTION oDlg:end()
	fMSNewGe1()

	ACTIVATE MSDIALOG oDlg CENTERED

	restArea(aArea)
return


Static Function fMSNewGe1()
//------------------------------------------------ 
	Local aaCampos  	:= {} //variavel contendo o campo editavel no Grid
	Local aBotoes	:= {}         //variavel onde sera incluido o bot√£o para a legenda

	//chamar a funcao que cria a estrutura do aHeader
	CriaCabec()

	//Monta o browser com inclus√£o, remo√ß√£o e atualiza√ß√£o
	oLista := MsNewGetDados():New(    050, 012, 200, 362,, "AllwaysTrue", "AllwaysTrue", "AllwaysTrue", aACampos,1, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aCabecalho, aColsEx)

	//Carregar aCols
	Carregar()
Return


Static Function CriaCabec()
	Aadd(aCabecalho, {;
		"",;//X3Titulo()
	"IMAGEM",;  //X3_CAMPO
	"@BMP",;		//X3_PICTURE
	3,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	".F.",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"V",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	"",;			//X3_WHEN
	"V"})			//
	Aadd(aCabecalho, {;
		"Dt Envio",;//X3Titulo()
	"ZZL_DATA",;  //X3_CAMPO
	"",;		//X3_PICTURE
	8,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"D",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	Aadd(aCabecalho, {;
		"Hora",;//X3Titulo()
	"ZZL_HORA",;  //X3_CAMPO
	"",;		//X3_PICTURE
	8,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aCabecalho, {;
		"Cod Retorno",;//X3Titulo()
	"ZZL_CODERR",;  //X3_CAMPO
	"",;		//X3_PICTURE
	3,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})

	Aadd(aCabecalho, {;
		"Mensagem Retorno",;//X3Titulo()
	"ZZL_MENSG",;  //X3_CAMPO
	"",;		//X3_PICTURE
	254,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})

	Aadd(aCabecalho, {;
		"Cod HTTP",;//X3Titulo()
	"ZZL_CODRET",;  //X3_CAMPO
	"",;		//X3_PICTURE
	3,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})

	Aadd(aCabecalho, {;
		"Msg HTTP",;//X3Titulo()
	"ZZL_MSGRET",;  //X3_CAMPO
	"",;		//X3_PICTURE
	254,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})




Return


Static Function Carregar()

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	local Legenda
	local dData
	local cHora
	local cCodRet
	local cMensagem
	local cCodHTTP
	local cMsgHTTP

	//Limpar array
	aColsEx := {}

	cQuery := "SELECT *" + cEoL
	cQuery += "FROM "+RetSqlName("ZZL") +" ZZL"+ cEoL
	cQuery += "WHERE ZZL.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND ZZL.ZZL_FILIAL = '"+xFilial("ZZL")+"'"+ cEoL
	cQuery += "AND ZZL.ZZL_PERIOD = '"+cPeriod+"'"+ cEoL
	cQuery += "AND ZZL.ZZL_CONTA = '"+cConta+"' AND ZZL.ZZL_CONTA <> '*'"+ cEoL
	cQuery += "AND ZZL.ZZL_VERSAO = '"+cVersao+"'"+ cEoL
	cQuery += "ORDER BY ZZL.ZZL_DATA, ZZL.ZZL_HORA"+ cEoL

	MemoWrite("C:\temp\Carregar.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZL") > 0
		XZZL->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZL"

	XZZL->(DbGoTop())
	while !XZZL->(EoF())

		Legenda := iif(XZZL->ZZL_STATUS == '0',oVerde,oVermelho)
		dData := XZZL->ZZL_DATA
		cHora := XZZL->ZZL_HORA
		cCodRet := XZZL->ZZL_CODERR
		cMensagem := XZZL->ZZL_MENSG
		cCodHTTP := XZZL->ZZL_CODRET
		cMsgHTTP := XZZL->ZZL_MSGRET

		aadd(aColsEx,{Legenda,dData,cHora,cCodRet,cMensagem,cCodHTTP,cMsgHTTP,.F.})
		XZZL->(DbSkip())
	enddo

	//Setar array do aCols do Objeto.
	oLista:SetArray(aColsEx,.T.)

	//Atualizo as informa√ß√µes no grid
	oLista:ForceRefresh()
	//refresh da tela
	oDlg:Refresh()
Return

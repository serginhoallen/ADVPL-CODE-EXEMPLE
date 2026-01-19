
#Include "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶
¶¶+-----------------------------------------------------------------------+¶¶
¶¶¶Funcao    ¶ SIREF03	  ¶ Autor ¶Jo„o Elso      ¶ Data ¶ 2020/11/17	  ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶E-mail	 ¶ joaoelsovieira@godados.com								  ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶Descricao ¶Funcao que constroi e envia o JSON dos balancetes anuais 	  ¶¶¶
¶¶¶para a ANTT															  ¶¶¶
¶¶+----------+------------------------------------------------------------¶¶¶
¶¶¶ Uso      ¶Concebra                                                    ¶¶¶
¶¶+-----------------------------------------------------------------------+¶¶
¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶¶
*/
user function SIREF03(gdAlias,gdRecNo)
	local aArea := getArea()

	local cToken := alltrim(GetMv("MV_XSTOK",,"PRD 8366395D68CDAC28A8T98731ACA60FEB8EDA0092"))//"HML 98QA23EDG678UJU7654RTGG8909OLKMGBFW2234L"))
	local cBaseURL := alltrim(GetMv("MV_XSURL",,"https://sirefrodservices.antt.gov.br"))//"https://appservices-hml.antt.gov.br/sirefrodServices"))
	local cEndPoint := "/receberBalancetesEncerramento"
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
	local jAno
	local jConta
	local jDesc
	local jSldAnt
	local jDebito
	local jCredito
	local jNatOP

	//Resposta
	local rAno
	local rConta
	local rCodigo
	local rSucesso
	local rMensagem

	DbSelectArea('ZZN')
	ZZN->(DbGoTo(gdRecNo))

	cAno:= alltrim(ZZN->ZZN_ANO)
	cConta := alltrim(ZZN->ZZN_CONTA)
	cVersao := alltrim(ZZN->ZZN_VERSAO)
	cData := DtoS(date())
	cTime := Time()

	jAno := alltrim(substr(cAno,5,2)+substr(cAno,1,4))
	jConta := u_fMascara(cConta)
	jDesc := alltrim(ZZN->ZZN_DESC)
	jSldAnt := ZZN->ZZN_SLDANT
	jDebito := ZZN->ZZN_DEBITO
	jCredito := ZZN->ZZN_CREDIT
	jNatOP := ZZN->ZZN_NATOP


	aadd(aHeadOut,'Content-Type: application/json')
	aadd(aHeadOut,'Authorization:'+cToken)


	cPostParms := '[{' + cEoL
	cPostParms += '"anoReferencia": "'+jAno+'",' + cEoL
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

	If !empty(cErr)
		MsgStop(cErr,"JSON PARSE ERROR")
		Return
	Endif

	if cStatus != '200'
		rAno := oJson[1]['anoReferencia']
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
			RecLock("ZZO",.T.)
			ZZO->ZZO_FILIAL := xFilial()
			ZZO->ZZO_ANO := cAno
			ZZO->ZZO_CONTA := cConta
			ZZO->ZZO_VERSAO := cVersao
			ZZO->ZZO_DATA := StoD(cData)
			ZZO->ZZO_HORA := cTime
			ZZO->ZZO_CODERR := rCodigo
			ZZO->ZZO_MENSG := rMensagem
			ZZO->ZZO_CODRET := alltrim(cStatus)
			ZZO->ZZO_MSGRET := alltrim(cDescricao)
			ZZO->ZZO_STATUS := iif(alltrim(cStatus)=='200','0','1')
			ZZO->ZZO_JSENV := cPostParms
			ZZO->ZZO_JSRET := cPostRet
			MsUnlock()
		endif

		RecLock("ZZN",.F.)
		ZZN_STATUS := iif(alltrim(cStatus)=='200','0','1')
		MsUnlock()

		u_fAtuAno(cAno)

	End Transaction



	restArea(aArea)
return


user function SIREF03A(gdAlias,gdRecNo)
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

	Private cAno := ""
	Private cConta := ""
	Private  cVersao := ""

	DbSelectArea('ZZN')
	ZZN->(DbGoTo(gdRecNo))

	cAno := ZZN->ZZN_ANO
	cConta := alltrim(ZZN->ZZN_CONTA)
	cVersao := alltrim(ZZN->ZZN_VERSAO)

	DEFINE MSDIALOG oDlg TITLE "STATUS" FROM 000, 000  TO 500, 750 COLORS 0, 16777215 PIXEL

	@ 000, 000 GROUP oGroup1 TO 250, 375 PROMPT "Status Envio" OF oDlg COLOR 0, 16777215 PIXEL
	@ 020, 017 SAY oSay1 PROMPT "Ano" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 017, 090 SAY oSay2 PROMPT "Conta" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 017, 180 SAY oSay3 PROMPT "Vers„o" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 032, 017 MSGET oGet1 VAR cAno SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL WHEN .F.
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
	"ZZO_DATA",;  //X3_CAMPO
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
	"ZZO_HORA",;  //X3_CAMPO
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
	"ZZO_CODERR",;  //X3_CAMPO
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
	"ZZO_MENSG",;  //X3_CAMPO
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
	"ZZO_CODRET",;  //X3_CAMPO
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
	"ZZO_MSGRET",;  //X3_CAMPO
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
	cQuery += "FROM "+RetSqlName("ZZO") +" ZZO"+ cEoL
	cQuery += "WHERE ZZO.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND ZZO.ZZO_FILIAL = '"+xFilial("ZZO")+"'"+ cEoL
	cQuery += "AND ZZO.ZZO_ANO = '"+cAno+"'"+ cEoL
	cQuery += "AND ZZO.ZZO_CONTA = '"+cConta+"' AND ZZO.ZZO_CONTA <> '*'"+ cEoL
	cQuery += "AND ZZO.ZZO_VERSAO = '"+cVersao+"'"+ cEoL
	cQuery += "ORDER BY ZZO.ZZO_DATA, ZZO.ZZO_HORA"+ cEoL

	MemoWrite("C:\temp\Carregar.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZO") > 0
		XZZO->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZO"

	XZZO->(DbGoTop())
	while !XZZO->(EoF())

		Legenda := iif(XZZO->ZZO_STATUS == '0',oVerde,oVermelho)
		dData := XZZO->ZZO_DATA
		cHora := XZZO->ZZO_HORA
		cCodRet := XZZO->ZZO_CODERR
		cMensagem := XZZO->ZZO_MENSG
		cCodHTTP := XZZO->ZZO_CODRET
		cMsgHTTP := XZZO->ZZO_MSGRET

		aadd(aColsEx,{Legenda,dData,cHora,cCodRet,cMensagem,cCodHTTP,cMsgHTTP,.F.})
		XZZO->(DbSkip())
	enddo

	//Setar array do aCols do Objeto.
	oLista:SetArray(aColsEx,.T.)

	//Atualizo as informa√ß√µes no grid
	oLista:ForceRefresh()
	//refresh da tela
	oDlg:Refresh()
Return

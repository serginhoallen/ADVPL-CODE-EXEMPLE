#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'fwlibversion.ch'

#define BANCOSANTANDER    '033'
#define BANCODOBRASIL     '001'
#define BANCOITAU         '341'
#define BANCOREAL         '356'
#define BANCOCITIBANK     '745'
#define BANCOCAIXA        '104'
#define BANCOSAFRA        '422'
#define BANCODAYCOVAL     '707'

User Function ECBLTS()
	Private cCadastro := "Reimpressão de Boletos de Cobrança"
	Private aRotina   := {{"Pesquisar",  "AxPesqui",   0, 1 },;
		{"Visualisar", "AxVisual",   0, 8 },;
		{"Boleto",     "u_ecimpbl", 0, 8 } }
	Private cPerg     := 'ECBLTS0   '
	dbSelectArea('SX1')
	If !DbSeek(cPerg+'01')
		RecLock("SX1",.T.)
		Replace X1_GRUPO   With cPerg                ,;
			X1_ORDEM   With "01"                    ,;
			X1_PERGUNT With "Instrução para o Boleto?" ,;
			X1_VARIAVL With "mv_ch1"                ,;
			X1_TIPO    With "C"                     ,;
			X1_TAMANHO With 60                      ,;
			X1_VAR01   With "MV_PAR01"              ,;
			X1_GSC     With "G"
		MsUnlock()
		RecLock("SX1",.T.)
		Replace X1_GRUPO   With cPerg                ,;
			X1_ORDEM   With "02"                    ,;
			X1_PERGUNT With "Instrução para o Boleto?" ,;
			X1_VARIAVL With "mv_ch2"                ,;
			X1_TIPO    With "C"                     ,;
			X1_TAMANHO With 60                      ,;
			X1_VAR01   With "MV_PAR02"              ,;
			X1_GSC     With "G"
		MsUnlock()
	Endif

	If !DbSeek(cPerg+'03')
		RecLock("SX1",.T.)
		Replace X1_GRUPO   With cPerg           ,;
			X1_ORDEM   With "03"                    ,;
			X1_PERGUNT With "Enviar para Banco?"    ,;
			X1_VARIAVL With "mv_ch3"                ,;
			X1_TIPO    With "C"                     ,;
			X1_TAMANHO With 3                       ,;
			X1_VAR01   With "MV_PAR03"              ,;
			X1_GSC     With "G"                     ,;
			X1_F3      With "SEE"
		MsUnlock()
	EndIf
	If !DbSeek(cPerg+'04')
		RecLock("SX1",.T.)
		Replace X1_GRUPO   With cPerg           ,;
			X1_ORDEM   With "04"                    ,;
			X1_PERGUNT With "Agencia ?     "        ,;
			X1_VARIAVL With "mv_ch4"                ,;
			X1_TIPO    With "C"                     ,;
			X1_TAMANHO With 5                       ,;
			X1_VAR01   With "MV_PAR04"              ,;
			X1_GSC     With "G"
		MsUnlock()
	EndIf
	If !DbSeek(cPerg+'05')
		RecLock("SX1",.T.)
		Replace X1_GRUPO   With cPerg           ,;
			X1_ORDEM   With "05"                    ,;
			X1_PERGUNT With "Conta ?     "    ,;
			X1_VARIAVL With "mv_ch5"                ,;
			X1_TIPO    With "C"                     ,;
			X1_TAMANHO With 10                       ,;
			X1_VAR01   With "MV_PAR05"              ,;
			X1_GSC     With "G"
		MsUnlock()
	EndIf
	If !DbSeek(cPerg+'06')
		RecLock("SX1",.T.)
		Replace X1_GRUPO   With cPerg           ,;
			X1_ORDEM   With "06"                    ,;
			X1_PERGUNT With "Sub Conta?"    ,;
			X1_VARIAVL With "mv_ch6"                ,;
			X1_TIPO    With "C"                     ,;
			X1_TAMANHO With 03                       ,;
			X1_VAR01   With "MV_PAR06"              ,;
			X1_GSC     With "G"
		MsUnlock()
	EndIf

	dbSelectArea('SE1')
	mBrowse( 6, 1,22,75,"SE1")
Return



// funcao executada somente a partir do mBrowse de reimpressao de boletos
User Function ecimpbl()

	If Empty(SE1->E1_PORTADO)
		If ! Pergunte( cPerg, .t. )
			Return
		EndIf

		cE1_PORTADO := MV_PAR03
		cE1_AGEDEP  := MV_PAR04
		cE1_CONTA   := MV_PAR05
		cE1_SUBCTA  := MV_PAR06
	Else
		cE1_PORTADO := SE1->E1_PORTADO
		If SE1->(FieldPos("E1_AGEBOL")) > 0
			cE1_AGEDEP  := SE1->E1_AGEBOL     // campo especifico A Criar
		endif
		If SE1->(FieldPos("E1_CTABOL")) > 0
			cE1_CONTA   := SE1->E1_CTABOL     // campo especifico A Criar
		endif
		If SE1->(FieldPos("E1_SUBBOL")) > 0
			cE1_SUBCTA  := SE1->E1_SUBBOL     // campo especifico A Criar
		endif
	EndIf

	cPrefixo := SE1->E1_PREFIXO
	cTitulo  := SE1->E1_NUM
	cTipo    := SE1->E1_TIPO
	cParcela := SE1->E1_PARCELA

	// executa a rotina de impressao do boleto
	u_LFBOL01(cPrefixo, cTitulo, cTipo, cParcela, .t., {MV_PAR01, MV_PAR02},Nil , cE1_PORTADO, cE1_AGEDEP, cE1_CONTA, cE1_SUBCTA, {0, 0, ''/*SE1->E1_OBSDESC*/},iif(SE1->(FieldPos("E1_CBBANCO")) > 0 ,SE1->E1_QRPIX,''))
//   u_LFBOL01(aBoletos[nStart,2], aBoletos[nStart,1], 'NF ',         , lPreview , {cMens1, cMens2},     , _cBancoCobr, _cAgenciaCobr, _cContaCobr, _cSubCtaCobr, {aBoletos[nStart,3][1], aBoletos[nStart,3][2], ''}, lImprime  )  // adicionei o .F. (assis 160819-17:22)


Return


//---------------------------------------------------------------------------------------------------------------------------------------
// Funcao executada a partir da impressao da nota fiscal e DANFe
// Definicao de aDESC:  [1]=PERCENTUAL, [2]=VALOR, [3]=MENSAGEM DE DESCONTO
User Function LFBOL01( cPrefixo, cTitulo, cTipo, cParcela, lPrint, aMsg, oPrn, cBanTar, cAgenTar, cConTar, cSubCta, aDesc, cQrCodePix)
	Local aArBol 		:= getarea()
	LOCAL lPrimVez   	:= .T.
	LOCAL aDadosEmp  	:= {}
	Local cArqBol 		:=''
	Local lPrn       	:= .f.
	Local CB_RN_NN 		:={}
	Local lCOX033 		:= (cEmpAnt $  '01;05' .and. cBanTar == '033' .and. SEE->EE_REGONL=='1')
	Local cBolDir 		:='\BankTemplates\'+iif(cEmpAnt == '01', '01','05') + '\boletos\'
	//Local cPathPDF		:= iif(lCOX033,cBolDir,GetTempPath())
	if lCOX033
		If !ExistDir( cBolDir )
			MakeDir( cBolDir )
		endif
	endif
	Default cQrCodePix := ''
	Default lPrint := .T.
	PRIVATE aDadosBanco
	PRIVATE lGravaNn   := .F.
	PRIVATE oPrint
	Private cLibVer:= alltrim(cvaltochar(FwLibVersion()))
	PRIVATE nTaxaDia   := 0
	PRIVATE nVlAtraso  := 0
	PRIVATE xBanco
	PRIVATE xNumBanco  := ""
	PRIVATE xOperacao  := ""
	PRIVATE xNomeBanco := ""
	PRIVATE xAgencia   :=''
	PRIVATE xConta     :=''
	PRIVATE ySubCta    :=''
	PRIVATE xDvConta   := ""
	PRIVATE xCartCob   := ""
	PRIVATE xCodCedente:= ""
	PRIVATE yNumBanco  := ""
	PRIVATE yAgencia   := ""
	PRIVATE yConta     := ""
	PRIVATE xNossoNum  := ""
	PRIVATE yNossoNum  := ""
	PRIVATE xDvNossoNum:= ""
	PRIVATE xMsg1      := ""
	PRIVATE xMsg2      := ""
	PRIVATE cCartNnDvDv:= ""
	PRIVATE cFaixaAtu  := ""
	PRIVATE nTxPer     := GetMv("MV_TXPER")
	PRIVATE cBcoCli
	Private cDigitaoC  := Space(1)
	Private lConferencia := .F.

	// valores default
	Default aDesc  := Nil  // para impedir/permitir impressao
	Default cSubCta := ''  // para impedir/permitir impressao

	// testa se o objeto oPrint veio por passagem de parametro
	If oPrn <> nil
		oPrint := oPrn
		lPrn   := .t.
	EndIf
	SM0->(DbSeek(cEmpAnt+cFilAnt))
	aDadosEmp  := { alltrim(SM0->M0_FULNAME),;           //[1]Nome da Empresa
	SM0->M0_ENDCOB,;           //[2]Endereço
	AllTrim(SM0->M0_BAIRCOB) + ", " + ;
		AllTrim(SM0->M0_CIDCOB)  + ", " + ;
		SM0->M0_ESTCOB,;         //[3]Complemento
	"CEP: " + Transform(SM0->M0_CEPCOB,"@R 99.999-999"),;  //[4]CEP
	"PABX/FAX: " + SM0->M0_TEL,;        //[5]Telefones
	Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),;    //[6]CNPJ
	"I.E.: " + Transform(SM0->M0_INSC,"@R 999/99999999999")}//[7]Insc Estadual
	cQuery := "SELECT E1_FILIAL,E1_TIPO, E1_VALOR, E1_SALDO, E1_PREFIXO, E1_NUM, E1_CLIENTE, E1_LOJA, E1_PARCELA, E1_MOEDA, E1_FILORIG,
	cQuery +=       " E1_EMISSAO, E1_VENCTO, E1_VENCREA, E1_NUMBCO, E1_PORTADO, "
	cQuery +=       " E1_IRRF, E1_ISS, E1_INSS, E1_PIS, E1_COFINS, E1_CSLL, E1_PORTADO, E1_AGEDEP, E1_CONTA, "
	cQuery +=       " A1_BCO1, A1_NOME, A1_COD, A1_END, A1_MUN, A1_EST, A1_CEP, A1_CGC, "
	cQuery +=       " A1_ENDCOB, A1_MUNC, A1_ESTC, A1_CEPC, A1_BAIRRO, A1_LOJA"  // , A1_BCOCOB, A1_AGECOB, A1_CTACOB, E1_OBSDESC "
	cQuery += "FROM " + RetSqlName("SE1") + " SE1 (NOLOCK), "
	cQuery +=           RetSqlName("SA1") + " SA1 (NOLOCK) "
	//cQuery += "WHERE E1_FILIAL  = '" + xFilial("SE1") + "' "
	cQuery += "WHERE E1_FILIAL <> ' ' "
	cQuery += "AND   E1_PREFIXO = '" + cPrefixo       + "' "
	cQuery += "AND   E1_NUM     = '" + cTitulo        + "' "
	cQuery += "AND   E1_TIPO    = '" + cTipo          + "' "
	If cParcela <> nil
		cQuery += "AND   E1_PARCELA = '" + cParcela       + "' "
	EndIf
	cQuery += "AND   SE1.D_E_L_E_T_ = ' '  "
	cQuery += "AND   A1_COD     = E1_CLIENTE "
	cQuery += "AND   A1_LOJA    = E1_LOJA "
	cQuery += "AND   SA1.D_E_L_E_T_ = ' '  "
	cQuery += "ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "

	//MemoWrite("JMHR100",cQuery)
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SE1",.T.,.T.)
	TCSetField("T_SE1","E1_EMISSAO","D",8,0)
	TCSetField("T_SE1","E1_VENCTO" ,"D",8,0)
	TCSetField("T_SE1","E1_VENCREA","D",8,0)

	DbSelectArea("T_SE1")
	Count to nReg
	DbGoTop()

	Do While !EOF()
		If !Empty(T_SE1->A1_ENDCOB)
			aDatSacado :=  {AllTrim(T_SE1->A1_NOME),;                          // [1]Razão Social
			AllTrim(T_SE1->A1_COD )+"-"+T_SE1->A1_LOJA,;                  // [2]Código
			AllTrim(T_SE1->A1_ENDCOB )+" - "+AllTrim(T_SE1->A1_BAIRRO),;  // [3]Endereço
			AllTrim(T_SE1->A1_MUNC ),;                                  // [4]Cidade
			T_SE1->A1_ESTC,;                                            // [5]Estado
			"CEP: " + Transform(T_SE1->A1_CEPC,"@R 99.999-999")			,;                                            // [6]CEP
			Transform(T_SE1->A1_CGC,iif(len(alltrim(T_SE1->A1_CGC))>11,"@R 99.999.999/9999-99","@R 999.999.999-99"))}                      // [7]CGC
		Else
			aDatSacado :=  {AllTrim(T_SE1->A1_NOME),;                       // [1]Razão Social
			AllTrim(T_SE1->A1_COD )+"-"+T_SE1->A1_LOJA,;               // [2]Código
			AllTrim(T_SE1->A1_END )+" - "+AllTrim(T_SE1->A1_BAIRRO),;  // [3]Endereço
			AllTrim(T_SE1->A1_MUN ),;                                // [4]Cidade
			T_SE1->A1_EST,;                                          // [5]Estado
			"CEP: " + Transform(T_SE1->A1_CEP,"@R 99.999-999")			,;                                            // [6]CEP
			Transform(T_SE1->A1_CGC,iif(len(alltrim(T_SE1->A1_CGC))>11,"@R 99.999.999/9999-99","@R 999.999.999-99"))}                      // [7]CGC
		EndIf
		//  Senha no chamado
		cPassWord := alltrim(left(T_SE1->A1_CGC,6))
		// atualiza variaveis de tratamento
		xBanco   := cBanTar
		xAgencia := cAgenTar
		yAgencia := cAgenTar
		xConta   := cConTar
		yConta   := cConTar
		ySubCta  := cSubCta

		If ! SA6->( dbSeek(xFilial('SA6')+xBanco+yAgencia+yConta) )
			DbSelectArea("T_SE1")
			T_SE1->(DBSKIP())
			Loop
		EndIf

		yNumBanco  := SA6->A6_COD
		xNomeBanco := AllTrim(Substr(SA6->A6_NOME,1,20))

		If ! Empty(T_SE1->E1_PORTADO) .And. T_SE1->E1_PORTADO <> xBanco
			Alert("Pelo cadastro do Cliente/Risco Titulo: " + T_SE1->E1_NUM + " Não Pertence ao Banco: " + xBanco + " !")
			Set Century Off
			dbSelectArea("T_SE1")
			dbCloseArea()
			restarea(aArBol)
			Return
		EndIf
		xCodCedente:= ""

		If  xBanco == BANCODOBRASIL
			xAgencia   := SubStr(AllTrim(SA6->A6_AGENCIA),1,Len(AllTrim(SA6->A6_AGENCIA))-1)
			xDVAgencia := Right(AllTrim(SA6->A6_AGENCIA),1)
			xConta     := Substr(AllTrim(SA6->A6_NUMCON),1,Len(AllTrim(SA6->A6_NUMCON))-1)
			xDvConta   := Right(AllTrim(SA6->A6_NUMCON),1)
		ElseIf xBanco = BANCOSANTANDER
			xAgencia   := Substr(AllTrim(SA6->A6_AGENCIA),1,Len(AllTrim(SA6->A6_AGENCIA)))
			xDVAgencia := AllTrim(SA6->A6_DVAGE)
			xConta     := Substr(AllTrim(SA6->A6_NUMCON),1,Len(AllTrim(SA6->A6_NUMCON))-1)
			xDvConta   := AllTrim(SA6->A6_DVCTA)
			xCodCedente:=AllTrim(SA6->A6_CODCED)
		ElseIf xBanco = "041"
		ElseIf xBanco = "237"
		ElseIf xBanco = BANCODAYCOVAL
			// Assis  221021
			xAgencia   := AllTrim(SA6->A6_AGENCIA)
			xDVAgencia := SA6->A6_DVAGE
			xConta     := AllTrim(SA6->A6_NUMCON)
			// ,1,Len(AllTrim(SA6->A6_NUMCON))-1)
			xDvConta   := AllTrim(SA6->A6_DVCTA)
		ElseIf xBanco = BANCOITAU
			xAgencia   := AllTrim(SA6->A6_AGENCIA)
			xDVAgencia := ""
			xConta     := Substr(AllTrim(SA6->A6_NUMCON),1,Len(AllTrim(SA6->A6_NUMCON))-1)
			xDvConta   := Right(AllTrim(SA6->A6_NUMCON),1)
		ElseIf xBanco = BANCOREAL
			xAgencia   := Alltrim(SA6->A6_AGENCIA)
			xDVAgencia := ''
			xConta     := Substr(AllTrim(SA6->A6_NUMCON),1,Len(AllTrim(SA6->A6_NUMCON))-1)
			xDvConta   := Right(AllTrim(SA6->A6_NUMCON),1)
		ElseIf xBanco = BANCOSAFRA
			xAgencia   := Alltrim(SA6->A6_AGENCIA)
			xDVAgencia := ''
			xConta     := StrZero(Val(SA6->A6_NUMCON),8)
			xDvConta   := SA6->A6_DVCTA

		ElseIf xBanco = BANCOCITIBANK
			xAgencia   := Alltrim(SA6->A6_AGENCIA)
			xDVAgencia := ''
			xConta     := Substr(AllTrim(SA6->A6_NUMCON),1,Len(AllTrim(SA6->A6_NUMCON))-1)
			xDvConta   := Right(AllTrim(SA6->A6_NUMCON),1)
		ElseIf xBanco = BANCOCAIXA
			xAgencia   := AllTrim(SA6->A6_AGENCIA)
			xDVAgencia := "0"
			xConta     := Substr(AllTrim(SA6->A6_NUMCON),1,Len(AllTrim(SA6->A6_NUMCON))-1)
			xDvConta   := Right(AllTrim(SA6->A6_NUMCON),1)
		EndIf

		DbSelectArea("T_SE1")

		If xBanco = BANCOSAFRA
			xMsg1      := "Ate o vencimento pagavel em qualquer banco. apos o vencimento apenas nas agencias do banco SAFRA"
			xMsg2      := ""
		elseif xBanco = BANCODAYCOVAL
			xMsg1      := "PAGAVEL EM QUALQUER AGÊNCIA BANCÁRIA, MESMO APÓS VENCIMENTO"
			xMsg2      := ""

		Else
			xMsg1      := "PREFERENCIALMENTE NAS CASAS LOTERICAS ATÉ O VALOR LIMITE" // "PAGÁVEL EM QUALQUER BANCO ATÉ O VENCIMENTO"
			xMsg2      := ""
		EndIf
		xMensg1    := ""
		xMensg2    := ""
		xMensg3    := ""
		If aMsg <> nil
			xMensg1 := aMsg[1]
			xMensg2 := aMsg[2]
		EndIf
		If aDesc <> nil
			If ! Empty(aDesc[3])
				xMensg3 := aDesc[3]
			Else
				If aDesc[1]>0 .or. aDesc[2]>0
					If aDesc[1]>0
						xMensg3 := 'DESCONTO DE '+Alltrim(Transform(aDesc[1],'@E 99.99'))+' % ATE O VENCIMENTO.'
					ElseIf aDesc[2]>0
						xMensg3 := 'DESCONTO DE R$ '+Alltrim(Transform(aDesc[2],'@E 9,999,999.99'))+' ATE O VENCIMENTO.'
					EndIf
				Endif
			EndIf
		EndIf
		DbSelectArea("SEE")
		DbSetOrder(1)
		cXFILIA:=iif('0104'$xFilial("SEE"),'0101',xFilial("SEE"))
		If !(SEE->(DbSeek(cXFILIA + xBanco + yAgencia + yConta + ySubCta)))
			Alert("Conta Cobrança Sem Parâmetros !")
			Set Century Off
			dbSelectArea("T_SE1")
			dbCloseArea()
			restarea(aArBol)
			Return
		Else
			RecLock("SEE",.F.)  // Jean Rehermann - Solutio IT - Trava para garantir numeracao unica
		EndIf
		xOperacao   := left(SEE->EE_OPER,7)
		If SEE->(FieldPos("EE_CARTEIR")) > 0
			xCartCob    :=  StrZero(Val(SEE->EE_CARTEIR),3)
		else
			xCartCob    := StrZero(Val(SEE->EE_CODCART),3)
		endif
		If  xBanco = BANCODOBRASIL
			xNumBanco   :=  '0019'
			xCartCob    :=  StrZero(Val(xCartCob),2)  //"42"
		ElseIf xBanco = BANCOSANTANDER
			xNumBanco   :=  "0337"
		ElseIf xBanco = "041"
		ElseIf xBanco = "237"
		ElseIf xBanco = BANCOITAU
			xNumBanco   :=  "3417"
		ElseIf xBanco = BANCODAYCOVAL
			xNumBanco   :=  "7072"
		ElseIf xBanco = BANCOREAL
			xNumBanco   :=  "3565"
			xCartCob    :=  StrZero(Val(xCartCob),2)  //"42"
		ElseIf xBanco = BANCOSAFRA
			xNumBanco   :=  "4227"
			xCartCob    :=  StrZero(Val(SEE->EE_CARTEIR),2)  //"02"

		ElseIf xBanco = BANCOCITIBANK
			xNumBanco   :=  '7455'
			xCartCob    :=  Alltrim(SEE->EE_VARIAC)
		ElseIf xBanco = BANCOCAIXA
			xNumBanco   :=  "1040"
		EndIf
		If xBanco = BANCODOBRASIL
			xCodCedente := AllTrim(SEE->EE_CODEMP)
			cFaixaAtu   := AllTrim(SEE->EE_FAXATU)
		ElseIf xBanco = BANCOSANTANDER
			xCodCedente := AllTrim(SEE->EE_CODEMP)
			cFaixaAtu   := AllTrim(SEE->EE_FAXATU)
		ElseIf xBanco = BANCODAYCOVAL
			xCodCedente := AllTrim(SEE->EE_CODEMP)
			cFaixaAtu   := AllTrim(strzero(val(SEE->EE_FAXATU),10))
		ElseIf xBanco = BANCOITAU
			xCodCedente := AllTrim(SEE->EE_CODEMP)
			cFaixaAtu   := AllTrim(SEE->EE_FAXATU)
		ElseIf xBanco = BANCOREAL
			xCodCedente := AllTrim(SEE->EE_CODEMP)
			cFaixaAtu   := AllTrim(SEE->EE_FAXATU)
		ElseIf  xBanco = BANCOSAFRA
			xCodCedente := AllTrim(SEE->EE_CODEMP)
			cFaixaAtu   := AllTrim(SEE->EE_FAXATU)
		ElseIf xBanco = BANCOCITIBANK
			xCodCedente := AllTrim(SEE->EE_CODEMP)
			cFaixaAtu   := AllTrim(SEE->EE_FAXATU)
		ElseIf xBanco = BANCOCAIXA
			xCodCedente := AllTrim(SEE->EE_CODEMP)
			cFaixaAtu   := AllTrim(SEE->EE_FAXATU)
		EndIf
		aSEEMSG:={}
		if !empty(SEE->EE_FORMEN1)
			aadd(aSEEMSG,alltrim(SEE->EE_FORMEN1))
		endif
		if !empty(SEE->EE_FORMEN2)
			aadd(aSEEMSG,alltrim(SEE->EE_FORMEN2))
		endif
		if !empty(SEE->EE_FOREXT1)
			aadd(aSEEMSG,alltrim(SEE->EE_FOREXT1))
		endif
		if !empty(SEE->EE_FOREXT2)
			aadd(aSEEMSG,alltrim(SEE->EE_FOREXT2))
		endif
		aDadosBanco  := { xNumBanco,;   // [1]Numero do Banco
		xNomeBanco,;  // [2]Nome do Banco
		xAgencia,;    // [3]Agência
		xConta,;      // [4]Conta Corrente
		xDvConta,;    // [5]Dígito da conta corrente
		xCartCob,;    // [6]Codigo da Carteira
		xCodCedente,; // [7]Codigo Cedente
		xOperacao } // [8]Operacao
		lGravaNn := .F.
		// - Verifica se e reimpressao carrega o mesmo conteudo para o Nosso Numero
		_cNossoNum := ''
		If  Empty(T_SE1->E1_NUMBCO) .and. Empty(T_SE1->E1_NUMBCO)
			lGravaNn := .T.
			If   xBanco = BANCODOBRASIL
				xNossoNum := xCodCedente + cFaixaAtu
				yNossoNum := _cNossoNum := xNossoNum
			ElseIf  xBanco = BANCOSANTANDER
				xNossoNum := StrZero(Val(cFaixaAtu),12) //+ xDvNossoNum
				yNossoNum := _cNossoNum := xNossoNum
			ElseIf  xBanco = "041"
			ElseIf  xBanco = "237"
			ElseIf  xBanco = BANCODAYCOVAL
				xNossoNum := strzero(val(cFaixaAtu),10)
				_cNossoNum := xAgencia+xCartCob+xNossoNum
				yNossoNum :=  xNossoNum
			ElseIf  xBanco = BANCOITAU
				yNossoNum := _cNossoNum := xNossoNum := cFaixaAtu
			ElseIf  xBanco = BANCOREAL
				xNossoNum := StrZero(Val(cFaixaAtu),7)
				yNossoNum := _cNossoNum := xNossoNum

			ElseIf  xBanco = BANCOSAFRA
				xNossoNum := StrZero(Val(cFaixaAtu),9)
				yNossoNum := _cNossoNum := xNossoNum
			ElseIf  xBanco = BANCOCITIBANK
				xNossoNum := cFaixaAtu
				yNossoNum := _cNossoNum := xNossoNum
			ElseIf  xBanco = BANCOCAIXA
				xNossoNum := StrZero(Val(cFaixaAtu),15) // Jean Rehermann - Solutio IT - 27/03/2018 - Ajuste numeracao para 15 digitos
				yNossoNum := _cNossoNum := xNossoNum
			EndIf
		Else
			If   xBanco = BANCODOBRASIL
				xNossoNum := xCodCedente + T_SE1->E1_NUMBCO  // xCodCedente + cFaixaAtu
				yNossoNum := _cNossoNum := xNossoNum
			ElseIF  xBanco = BANCOSANTANDER
				If  !(Empty(T_SE1->E1_NUMBCO) )
					xNossoNum := Substr(right(alltrim(T_SE1->E1_NUMBCO),13),1,12)
				elseif !(Empty(T_SE1->E1_NUMBCO) )
					xNossoNum := Substr(right(alltrim(T_SE1->E1_NUMBCO),13),1,12)
				endif
				yNossoNum := _cNossoNum := xNossoNum
			ElseIf  xBanco = "041"
			ElseIf  xBanco = "237"
			ElseIf  xBanco = BANCOITAU
				xNossoNum := Left(T_SE1->E1_NUMBCO,8)
				yNossoNum := _cNossoNum := xNossoNum
			ElseIf  xBanco = BANCODAYCOVAL
				xNossoNum := Left(T_SE1->E1_NUMBCO,10)
				yNossoNum := _cNossoNum := xNossoNum
				_cNossoNum := xAgencia+xCartCob+xNossoNum
			ElseIF  xBanco = BANCOREAL
				xNossoNum := T_SE1->E1_NUMBCO
				yNossoNum := _cNossoNum := xNossoNum
			ElseIF  xBanco = BANCOSAFRA
				xNossoNum := Substr(T_SE1->E1_NUMBCO,1,9)   // 8 posicoes sem o DV
				yNossoNum := _cNossoNum := xNossoNum
			ElseIF  xBanco = BANCODAYCOVAL
				xNossoNum := Substr(T_SE1->E1_NUMBCO,1,9)   // 8 posicoes sem o DV
				yNossoNum := _cNossoNum := xNossoNum
			ElseIF  xBanco = BANCOCITIBANK
				xNossoNum := Substr(T_SE1->E1_NUMBCO,1,11)
				yNossoNum := _cNossoNum := Substr(xNossoNum,1,11)
			ElseIf  xBanco = BANCOCAIXA
				xNossoNum := Right(T_SE1->E1_NUMBCO,15) // Jean Rehermann - Solutio IT - 27/03/2018 - Ajuste numeracao para 15 digitos
				yNossoNum := _cNossoNum := xNossoNum
			EndIf
		EndIf
		cArqBol := "BOLETO_" +alltrim(cPrefixo)+"_"+alltrim(cTitulo)+"_"+alltrim(cParcela)
		If lPrimVez .and. !lPrn
			lPrimVez := .F.
			lAdjustToLegacy := .F.
			lDisableSetup   := .T.
			lViewPDF        := .T.
			lPdfAsPng       := .T.
			lServer :=iif(lPrint,.F.,.T.)
// FWMsPrinter(): New ( < cFilePrintert >, [ nDevice], [ lAdjustToLegacy], [ cPathInServer], [ lDisabeSetup ], [ lTReport], [ @oPrintSetup], [ cPrinter], [ lServer], [ lPDFAsPNG], [ lRaw], [ lViewPDF], [ nQtdCopy] ) --> oPrinter			
// 			oPrint:=FWMSPrinter():New(cArqBol,IMP_PDF,lAdjustToLegacy    , "\SPOOL\"           ,lDisableSetup   ,            , @oPrint        ,            ,  lServer       ,lPdfAsPng    ,       ,lPrint)
// 			oPrint:SetResolution(72)
// 			oPrint:SetPortrait()
// 			oPrint:SetPaperSize(DMPAPER_A4)
// 
// 			// Assis em 27/09/2023 - Chamado
// 			lLibOk:= (cLibVer > "20230806")
// 			if !Empty(cPassword) .and.  lLibOk
// 				oPrint:SetPassword(cPassword)
// 			endif
// 			oPrint:cPathPDF :=GetTempPath()
//			PixelX  := oPrint:nLogPixelX()
//			PixelY  := oPrint:nLogPixelY()
		EndIf
		DbSelectArea("T_SE1")
		_nVlrAbat   :=  SomaAbat(T_SE1->E1_PREFIXO, T_SE1->E1_NUM, T_SE1->E1_PARCELA, "R", T_SE1->E1_MOEDA, dDataBase, T_SE1->E1_CLIENTE, T_SE1->E1_LOJA, T_SE1->E1_FILIAL, dDataBase, T_SE1->E1_TIPO)
		//         Codigo Banco         Agencia C.Corrente     Digito C/C    Carteira
		CB_RN_NN    := Ret_cBarra(Subs(aDadosBanco[1],1,3),aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],aDadosBanco[6],_cNossoNum,T_SE1->E1_VALOR,aDadosBanco[8]) // EM 19/01/24 assis trocou E1_SALDO por E1_VALOR
		if len(alltrim(SE1->E1_CBBANCO)) >0
			CB_RN_NN[1] := alltrim(SE1->E1_CBBANCO)
			CB_RN_NN[2] := TRANSF(alltrim(SE1->E1_LINHAD),'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
			CB_RN_NN[3] := alltrim(SE1->E1_NUMBCO)
		endif
		aDadosTit   := { " " + AllTrim(T_SE1->E1_NUM) + "" + AllTrim(T_SE1->E1_PARCELA),;  // [1] Numero do titulo
		T_SE1->E1_EMISSAO                               ,;  // [2] Data da emissão do título
		Date()                                    ,;  // [3] Data da emissão do boleto
		T_SE1->E1_VENCREA        ,;  // [4] Data do vencimento
		(T_SE1->E1_VALOR - _nVlrAbat)         ,;  // [5] Valor do título  // em 19/01/24 assi trocou E1_SALDO por E1_VALOR
		CB_RN_NN[3]          ,;  // [6] Nosso número (Ver fórmula para calculo)
		T_SE1->E1_PREFIXO                               ,;  // [7] Prefixo da NF
		T_SE1->E1_TIPO                                 ,;  // [8] Tipo do Titulo
		T_SE1->E1_IRRF                              ,;  // [9] IRRF
		T_SE1->E1_ISS                               ,;  // [10] ISS
		T_SE1->E1_INSS                                  ,;  // [11] INSS
		T_SE1->E1_PIS                                   ,;  // [12] PIS
		T_SE1->E1_COFINS                                ,;  // [13] COFINS
		T_SE1->E1_CSLL                                ,;  // [14] CSLL
		_nVlrAbat }           // [15] Abatimentos
		nTaxPer := GetMV('MV_TXPER')
		nVlAtraso := ((aDadosTit[5] * nTaxPer)/100)

		IF  xBanco = BANCOSAFRA
			aBolText  := { "PROTESTAR APOS 10 DIAS DE VENCIDO." ,;      //[1]
			"COBRAR JUROS DE MORA DE 1,5% AO MêS APóS O VENCIMENTO.",; //[2]
			xMensg1,;     //[3]
			xMensg2,;             //[4]
			xMensg3,;           //[5]
			"",;             //[6]
			"ESTE BOLETO REPRESENTA DUPLICATA CEDIDA FIDUCIARIAMENTE AO BANCO SAFRA S/A,",;     //[7]
			"FICANDO VEDADO O PAGAMENTO DE QUALQUER OUTRA FORMA QUE NÃO ATRAVÉS DO PRESENTE BOLETO.",;   //[8]
			"" }            //[9]
		Else
			aBolText  := { "NÃO RECEBER APÓS 7 DIAS DO VENCIMENTO." ,;      //[1]
			"COBRAR JUROS DE MORA DE 1,5% AO MêS APóS O VENCIMENTO.",; //[2]
			"COBRAR MULTA DE 1,5% APóS O VENCIMENTO",;     //[3]
			xMensg3,;           //[4]
			xMensg1,;            //[5]
			xMensg2,;            //[6]
			"",;             //[7]
			"",;             //[8]
			"" }            //[9]
		EndIf

		aBMP := {}
		aImgCode:={}
		cBncLogo := " "
		nArq:=fOpen("\BankTemplates\bmp\lgbco"+xBanco+'.bmp')
		if nArq > -1 // abriu arquivo com sucesso
			cBuffer:=Space(nEof:=Fseek(nArq,0,2))
			Fseek(nArq,0,0)                        // posiciona no inicio do arquivo
			fRead(nArq,@cBuffer,nEof)              // lê o arquivo e armazena em cBuffer
			fClose(nArq)                           // fecha o arquivo
			cBncLogo := Encode64(cBuffer)          // Compacta o arquivo para transmissão WEB
			AADD(aImgCode,{'lgbco'+xBanco+'.bmp',cBncLogo})
		endif
		aAdd(aBMP, "\BankTemplates\bmp\lgbco"+xBanco+'.bmp')					   // logo do banco
		cNomLGBMP:= "LGRL" + cEmpAnt + cFilAnt + ".BMP"
		cLogoD := GetSrvProfString("Startpath","") + cNomLGBMP
		lTemLogo := .T.
		If !File(cLogoD)
			lTemLogo := .F.
			cNomLGBMP:= "LGRL" + cEmpAnt + ".BMP"
			cLogoD	:= GetSrvProfString("Startpath","") + cNomLGBMP
			If File(cLogoD)
				lTemLogo := .T.
				aAdd(aBMP, cLogoD)					   // logo do banco
			EndIf
		EndIf
		if lTemlogo
			cBncLogo := ""
			nArq:=fOpen(cLogoD)
			if nArq > -1 // abriu arquivo com sucesso
				cBuffer:=Space(nEof:=Fseek(nArq,0,2))
				Fseek(nArq,0,0)                        // posiciona no inicio do arquivo
				fRead(nArq,@cBuffer,nEof)              // lê o arquivo e armazena em cBuffer
				fClose(nArq)                           // fecha o arquivo
				cBncLogo := Encode64(cBuffer)           // Compacta o arquivo para transmissão WEB
				AADD(aImgCode,{cNomLGBMP,cBncLogo})
			endif
		endif
		nTotAbat := SomaAbat(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, "R", SE1->E1_MOEDA, dDataBase, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_FILIAL, dDataBase, SE1->E1_TIPO)
		nValorSld:=(SE1->E1_VALOR - (SE1->E1_DECRESC +  nTotAbat))
// 		PrimBol(oPrint,aBMP,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc, cQrCodePix)
		oXBoLeef := xBolLeef():New(cArqBol,aBMP,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc,cQrCodePix,cPassword,nTxPer,nTotAbat,nValorSld,aSEEMSG,aImgCode)
		//oXBoLeef:APIXBOL()
		aRetAPI:=U_APILOCAL(oXBoLeef:cEnvJson)
		if aRetAPI[1]
			oXBoLeef:jRet:=aRetAPI[2]
			oXBoLeef:PDF()
		endif
		if  oXBoLeef:jRet <> Nil
			cTxt:=oXBoLeef:PDFE64
			MEMOWRITE(lower(cBolDir+cArqBol+'.pdf'),cTxt)
			sleep(1000)
		endif
		FreeObj(oXBoLeef)
		DbSelectArea("T_SE1")
		T_SE1->(dbSkip())
	EndDo
	DbSelectArea("T_SE1")
	DbCloseArea()
	restarea(aArBol)
	// _CopyFile(GetTempPath() + cArqBol+'.pdf', cBolDir+cArqBol+'.pdf')
Return(lower(cBolDir+cArqBol+'.pdf'))


Static Function BbMod10() // Banco do Brasil

	Local i := 0

	M->nCont := 0
	M->cPeso := 9

	For i := 11 To 1 Step -1
		M->nCont := M->nCont + (Val(SUBSTR(M->NumBoleta,i,1))) * M->cPeso
		M->cPeso := M->cPeso - 1
		If M->cPeso == 1
			M->cPeso := 9
		Endif
	Next
	M->Resto := ( M->nCont % 11 )
	If M->Resto < 10
		M->DV_NNUM := Str(Resto,1)
	Else
		M->DV_NNUM := "X"
	EndIf

Return


//------------------------------------------------------------------------------------------------------------------
Static Function Modulo10(cData)
	LOCAL L, D, P := 0
	L := Len(cdata)
	D := 0
	P := 2
	N := 0
	Do While L > 0
		N := (Val(SubStr(cData, L, 1)) * P)
		If N > 9
			D := D + (N - 9)
		Else
			D := D + N
		Endif
		If P = 2
			P := 1
		Elseif P = 1
			P := 2
		EndIf
		L := L - 1
	EndDo
	D := Mod(D,10)
	D := 10 - D
	If D == 10
		D:=0
	Endif
Return(D)

Static Function Mod10Day(cData)
	LOCAL L, D, P := 0
	L := Len(cdata)
	D := 0
	P := 2
	N := 0
	Do While L > 0
		N := (Val(SubStr(cData, L, 1)) * P)
		If N > 9
			cN:=str(n)
			N:=val(left(cN,1))+val(right(cN,2))
			D := D + N
		Else
			D := D + N
		Endif
		If P = 2
			P := 1
		Elseif P = 1
			P := 2
		EndIf
		L := L - 1
	EndDo
	D := Mod(D,10)
	D := 10 - D
	If D == 10
		D:=0
	Endif
Return(D)



///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ Modulo11 ³ Autor ³                       ³ Data ³          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ IMPRESSAO DO BOLETO C/ CODIGO DE BARRAS                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ JMHR100                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/

Static Function Modulo11(cData,lCaixa) //Modulo 11 com base 7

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

	If lCaixa == .T.

		DV := (11 - nResto)

		If DV > 9
			DV := 0
		EndIf
	Else

		If   nResto = 0
			DV := 1
		ElseIf nResto = 1
			DV := 0
		Else
			DV := (11 - nResto)
		EndIf

	EndIf

Return(DV)

///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ Mod11Citi ³ Autor ³                      ³ Data ³          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ IMPRESSAO DO BOLETO C/ CODIGO DE BARRAS                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ JMHR100                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/

Static Function Mod11Citi(cData)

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


//-------------------------------------------------------------------------------
// MODULO 11 BASE 9
Static Function Mod11CB(cData) // Modulo 11 com base 9

	LOCAL CBL, CBD, CBP := 0

	CBL := Len(cdata)
	CBD := 0
	CBP := 1

	Do While CBL > 0
		CBP := CBP + 1
		CBD := CBD + (Val(SubStr(cData, CBL, 1)) * CBP)
		If CBP = 9
			CBP := 1
		End
		CBL := CBL - 1
	EndDo

	_nCBResto := Mod(CBD,11)  //Resto da Divisao
	CBD := 11 - _nCBResto
	If (CBD == 0 .Or. CBD == 1 .Or. CBD == 10 .Or. CBD == 11)
		CBD := 1
	End

Return(CBD)


///*
//-------------------------------------------------------------------------------------------------------
//-------------------------------------------------------------------------------------------------------
//*/

Static Function NNumDV(xCampo) //Calculo do Digito Verificador do Nosso Numero

	Local i := 0
	lPeso1  := .F.
	nCont   := 0
	cCampo  := xCampo

	For i := Len( cCampo ) To 1 Step -1
		If lPeso1
			nVal  := Val( SubStr( cCampo, i, 1 ) )
			nCont += nVal
		Else
			nVal  := Val( SubStr( cCampo, i, 1 ) ) * 2
			If nVal > 9
				nCont += ( nVal - 9 )
			Else
				nCont += nVal
			EndIf
		EndIf
		lPeso1 := !lPeso1
	Next
	If nCont < 10
		Resto := nCont
	Else
		Resto := ( nCont % 10 )
	EndIf
	If Resto == 0
		DV_NNUM := "0"
	Else
		Resto := 10 - Resto
		DV_NNUM := Str( Resto, 1 )
	EndIf
	// calcular o segundo digito verificador...
	// calculo atraves do modulo 11
	Do While .t.
		cCampo := xCampo + DV_NNUM
		nCont := 0
		nPeso := 2
		For i := Len( cCampo ) to 1 Step -1
			nCont += Val( SubStr( cCampo, i, 1 ) ) * nPeso
			nPeso ++
			If nPeso == 8
				nPeso := 2
			EndIf
		Next
		If nCont < 11
			Resto := nCont
		Else
			Resto := ( nCont % 11 )
		EndIf
		If Resto == 1
			If DV_NNUM  == "9"
				DV_NNUM := "0"
			Else
				DV_NNUM := Str ( Val( DV_NNUM ) + 1, 1 )
			EndIf
			Loop
		ElseIf Resto == 0
			DV_NNUM += "0"
		Else
			Resto := 11 - Resto
			DV_NNUM += Str( Resto, 1 )
		EndIf
		Exit
	EndDo

Return (DV_NNUM)


//------------------------------------------------------------------------------------------------------------------
Static Function BbBarraDv(B_Campo)

	Local nCont := 0
	Local cPeso := 2
	Local Resto
	Local Result
	Local DV_BARRA
	Local i := 0
	// Banco do Brasil

	For i := 43 To 1 Step -1
		nCont := nCont + ( Val( SUBSTR( B_Campo,i,1 )) * cPeso )
		cPeso := cPeso + 1
		If cPeso >  9
			cPeso := 2
		Endif
	Next
	Resto  := ( nCont % 11 )
	Result := ( 11 - Resto )
	Do Case
	Case Result == 10 .or. Result == 11
		DV_BARRA := "1"
	OtherWise
		DV_BARRA := Str(M->Result,1)
	EndCase

Return(DV_BARRA)

Static Function BbLdDv(cCampo)

	Local i := 0
	// Banco do Brasil
	nCont  := 0
	Peso   := 2

	For i := Len(Pedaco) to 1 Step -1

		If Peso == 3
			Peso := 1
		Endif

		If Val(SUBSTR(Pedaco,i,1))*Peso >= 10
			nVal  := Val(SUBSTR(Pedaco,i,1)) * Peso
			nCont := nCont+(Val(SUBSTR(Str(nVal,2),1,1))+Val(SUBSTR(Str(nVal,2),2,1)))
		Else
			nCont:=nCont+(Val(SUBSTR(Pedaco,i,1))* Peso)
		Endif

		Peso := Peso + 1
	Next

	Dezena  := Substr(Str(nCont,2),1,1)
	Resto   := ( (Val(Dezena)+1) * 10) - nCont
	If Resto   == 10
		nDigito := "0"
	Else
		nDigito := Str(Resto,1)
	Endif

Return(nDigito)

///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³Ret_cBarra³ Autor ³ Fabio Briddi          ³ Data ³ 22/06/07 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Retorna Linha Digitavel, Linha Codigo Barras e Nosso Numero³±±
//±±³          ³ RN = Linha Digitavel                                       ³±±
//±±³          ³ CB = Codigo de Barras                                      ³±±
//±±³          ³ NN = Nosso Numero                                          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ JMHR100                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor,cOper)

	LOCAL bldocnufinal := AllTrim(cNroDoc)
	LOCAL blvalorfinal := strzero(nValor*100,10)
	LOCAL dvnn         := 0
	LOCAL dvcb         := 0
	LOCAL dv           := 0
	LOCAL NN           := ''
	LOCAL RN           := ''
	LOCAL CB           := ''
	Local dDtBase    := ctod("07/10/1997")
	Local cFatorVencto := ""
	Local cBloco1 := cBloco2 := cBloco3 := K := cDgK := cBloco4 := ''

	//Calculo do Fator de Vencimento do Titulo
	if xBanco = BANCODAYCOVAL
		cFatorVencto := Str(T_SE1->E1_VENCREA - dDtBase,4)
	else
		cFatorVencto := Str(T_SE1->E1_VENCREA - dDtBase,4)
	endif

	// - Montagem do Nosso Numero
	If   xBanco = BANCODOBRASIL
		snn  := AllTrim(bldocnufinal)     // Nosso Numero
		NN   := AllTrim(bldocnufinal)
	ElseIf  xBanco = BANCOSANTANDER
		snn  := strzero(val(bldocnufinal),12)
		dvnn := Mod11Citi(snn)
		k := AllTrim(Str(dvnn))
		NN   :=snn
		xDvNossoNum := AllTrim(Str(dvnn))
	ElseIf  xBanco = "041"
	ElseIf  xBanco = "237"
	ElseIf xBanco = BANCOITAU
		snn  := xAgencia + SubStr(xConta,1,5) + cCarteira + bldocnufinal     // Agencia + Conta + Carteira + Nosso Numero
		dvnn := modulo10(snn)    // Digito verificador no Nosso Numero
		NN   := cCarteira + BlDocNuFinal + AllTrim(Str(dvnn))
		xDvNossoNum := AllTrim(Str(dvnn))
	ElseIf xBanco = BANCODAYCOVAL
		snn  := bldocnufinal
		dvnn := modulo10(snn)    // Digito verificador no Nosso Numero
		NN   := right(BlDocNuFinal,10) + AllTrim(Str(dvnn))
		xDvNossoNum := AllTrim(Str(dvnn))
	ElseIf  xBanco = BANCOREAL
		//7 posicoes para cobranca com registro e 13 posicoes para cobranca sem registro
		cNroDoc := StrZero(Val(cNroDoc),7)

	ElseIf  xBanco = BANCOSAFRA
		snn  := bldocnufinal
		dvnn := Modulo11(snn, .f.)
		xDvNossoNum := AllTrim(Str(dvnn))
		NN   := AllTrim(bldocnufinal)

	ElseIf  xBanco = BANCOCITIBANK
		NN   := Substr(xCodCedente,2)
		snn  := AllTrim(bldocnufinal)     // Nosso Numero
		dvnn := Mod11Citi(snn)    // Digito verificador no Nosso Numero
		xDvNossoNum := AllTrim(Str(dvnn))
	ElseIf xBanco = BANCOCAIXA
		snn  := ALLTRIM(SUBSTR(cCarteira, 2, 2)) + ALLTRIM(PADL(BlDocNuFinal, 15 ,"0"))     // Agencia + Conta + Carteira + Nosso Numero
		dvnn := modulo11(snn,.T.)    // Digito verificador no Nosso Numero
		NN   := ALLTRIM(SUBSTR(cCarteira, 2, 2)) + ALLTRIM(PADL(BlDocNuFinal, 15 ,"0")) + AllTrim(Str(dvnn))
		xDvNossoNum := AllTrim(Str(dvnn))
	EndIf


	// - MONTAGEM DOS DADOS PARA O CODIGO DE BARRAS
	xCampoLivre:= cAgencia + cCarteira + cOper +right(NN,11)
	If   xBanco = BANCODOBRASIL
		scb := "001"  + "9" + cFatorVencto + blvalorfinal + "000000" + NN + xCartCob
		//Calculo do Digito do Codigo de Barras
		cDDV := BbBarraDv(scb)
		//Compor a barra com o Digito verificador
		CB := "001"  + "9" + cDDV + cFatorVencto + blvalorfinal + "000000" + NN + xCartCob

	ElseIf  xBanco = BANCOSANTANDER
		scb := "033"  + "9" + cFatorVencto + blvalorfinal + "9" + xCodCedente + NN + xDvNossoNum + "0" + xCartCob
		//Calculo do Digito do Codigo de Barras
		cDDV := Str(Mod11CB(scb),1)
		//Compor a barra com o Digito verificador
		CB := "033"  + "9" + cDDV + cFatorVencto + blvalorfinal + "9" + xCodCedente + NN + xDvNossoNum + "0" + xCartCob

	ElseIf  xBanco = "041" // Banrisul

	ElseIf  xBanco = "237" // Bradesco

	ElseIf  xBanco = BANCOITAU
		scb  := cBanco + "9" + cFatorVencto + blvalorfinal + NN + cAgencia + cConta + cDacCC + "000"
		dvcb := mod11CB(scb) //digito verificador do codigo de barras
		CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
	ElseIf  xBanco = BANCODAYCOVAL
//		scb  := cBanco + "9" + cFatorVencto + blvalorfinal + NN + cAgencia + cConta + cDacCC + "000"

		scb  :=  "7079" + cFatorVencto + blvalorfinal + xCampoLivre
		dvcb := mod11CB(scb) //digito verificador do codigo de barras
		CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)

	ElseIf  xBanco = BANCOREAL
		cInfo   := cNroDoc+Alltrim(cAgencia)+cConta
		cDigitaoC := Alltrim(Str(Digitao(cInfo),1))
		//K = Digitao do codigo de barras
		// para calculo, devo passar o NOSSO NUMERO sempre com 13 posicoes (completados com zeros aa esquerda)
		K    := cBanco + "9" + cFatorVencto + blvalorfinal + Alltrim(cAgencia) + alltrim(cConta) + cDigitaoC + Strzero(Val(cNroDoc),13)
		cDgK := AllTrim(Str(modulo11(K,.F.)))
		CB   := cBanco + "9" + cDgK + cFatorVencto + StrZero((nValor * 100),10) + Alltrim(cAgencia) + cConta + cDigitaoC + Strzero(Val(cNroDoc),13)

	ElseIf  xBanco = BANCOSAFRA // Safra
		scb  := cBanco + "9" + cFatorVencto + blvalorfinal + '7' + cAgencia + cConta + xDvConta + NN + '2'
		dvcb := Mod11CB(scb) //digito verificador do codigo de barras
		CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + cFatorVencto + blvalorfinal + '7' + cAgencia + cConta + xDvConta + NN + '2'

	ElseIf  xBanco = BANCOCITIBANK
		scb := "745" + "9" + cFatorVencto + blvalorfinal + "3" + xCartCob + NN + snn + xDvNossoNum
		//Calculo do Digito do Codigo de Barras
		cDDV := BbBarraDv(scb)
		//Compor a barra com o Digito verificador
		CB := "745" + "9" + cDDV + cFatorVencto + blvalorfinal + "3" + xCartCob + NN + snn + xDvNossoNum

	ElseIf  xBanco = BANCOCAIXA
		scb  := cBanco + "9"
		scb  += cFatorVencto
		scb  += blvalorfinal

		dlv  := "6803830"
		dlv  += SUBSTR(SNN, 3,3)
		dlv  += SUBSTR(SNN, 1,1)
		dlv  += SUBSTR(SNN, 6,3)
		dlv  += SUBSTR(SNN, 2,1)
		dlv  += SUBSTR(SNN, 9,9)

		scb  += dlv
		scb  += alltrim(str(modulo11(dlv,.T.)))

		dvcb := mod11CB(scb) //digito verificador do codigo de barras

		CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
	EndIf

	// - Montagem da Linha Digitavel
	If   xBanco = BANCODOBRASIL
		cDigito := ""
		Pedaco  := ""
		//Primeiro Campo
		//Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
		Pedaco  := Substr(CB,01,03) + Substr(CB,04,01) + Substr(CB,20,5)
		cDigito := BbLdDv(Pedaco)
		cCampo1 :=  Substr(CB,1,3) + Substr(CB,4,1) + Substr(CB,20,1) + "." +;
			Substr(CB,21,4) + cDigito + Space(2)
		//Segundo Campo
		Pedaco  := Substr(CB,25,10)
		cDigito := BbLdDv(Pedaco)
		cCampo2 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
		//Terceiro Campo
		Pedaco  := Substr(CB,35,10)
		cDigito := BbLdDv(Pedaco)
		cCampo3 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
		//Quarto Campo
		cCampo4 := SubStr(CB,5,1) + Space(2)
		//Quinto Campo
		cCampo5  := cFatorVencto + blvalorfinal
		RN := cCampo1 + cCampo2 + cCampo3 + cCampo4 + cCampo5

	ElseIf  xBanco = BANCOSANTANDER
		cDigito := ""
		Pedaco  := ""
		//Primeiro Campo
		//Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
		cGrupo1	:=  Subs(aDadosBanco[1],1,3) + '99'  + left(xCodCedente,4)
		cDvGrp1	:= DvLinhad(cGrupo1)
		cCampo1 := SubStr(cGrupo1, 1, 5) + '.' + SubStr(cGrupo1,6,4) + AllTrim(cDvGrp1) + ' '

		//Segundo Campo
		cGrupo2	:=  substr(xCodCedente,5,3) + left(NN,7)
		cDvGrp2	:= DvLinhad(cGrupo2)
		cCampo2 := Substr(cGrupo2,1,5) + "." + Substr(cGrupo2,6,5) + cDvGrp2 + Space(2)


		//Terceiro Campo
		cGrupo3	:=   right(NN,5) + xDvNossoNum  + "0" + xCartCob
		cDvGrp3	:= DvLinhad(cGrupo3)
		cCampo3 := Substr(cGrupo3,1,5) + "." + Substr(cGrupo3,6,5) + cDvGrp3 + Space(2)

		//Quarto Campo
		cCampo4 := cDDV + Space(2)
		//Quinto Campo
		cCampo5  := cFatorVencto + blvalorfinal
		RN := cCampo1 + cCampo2 + cCampo3 + cCampo4 + cCampo5
	ElseIf  xBanco = "041" // Banrisul
	ElseIf  xBanco = "237" // Bradesco
	ElseIf  xBanco = BANCOITAU
		srn := cBanco + "9" + cCarteira + SubsTr(BlDocNuFinal,1,2)
		dv := modulo10(srn)
		RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
		srn := SubsTr(bldocnuFinal,3) + (AllTrim(Str(DvNN))) + SubsTr(cAgencia,1,3) // posicao 6 a 15 do campo livre
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
		srn := SubsTr(cAgencia,4,1) + cConta + cDacCC + "000" // posicao 16 a 25 do campo livre
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '
		RN := RN + AllTrim(Str(dvcb)) + ' '
		RN := RN + cFatorVencto + StrZero((nValor * 100),10)
	ElseIf  xBanco = BANCODAYCOVAL
		cDigito := ""
		Pedaco  := ""
		//Primeiro Campo
		//Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
		Pedaco  := Substr(CB,01,03) + Substr(CB,04,01) + Substr(CB,20,5)
		cDigito := Str(modulo10(Pedaco),1)
		cCampo1 :=  Substr(CB,1,3) + Substr(CB,4,1) + Substr(CB,20,1) + "." +;
			Substr(CB,21,4) + cDigito + Space(2)
		//Segundo Campo
		Pedaco  := Substr(CB,25,10)
		cDigito := Str(modulo10(Pedaco),1)
		cCampo2 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
		//Terceiro Campo
		Pedaco  := Substr(CB,35,10)
		cDigito := Str(modulo10(Pedaco),1)
		cCampo3 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
		//Quarto Campo
		cCampo4 := SubStr(CB,5,1) + Space(2)
		//Quinto Campo
		cCampo5  := cFatorVencto + blvalorfinal
		RN := cCampo1 + cCampo2 + cCampo3 + cCampo4 + cCampo5

	/*
		srn := cBanco + "9" +SubsTr(cAgencia,4,1) +"9" 
		dv := modulo10(srn)
		RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) 
        		
		srn := substr(xCampoLivre,6,10)  // posicao 6 a 15 do campo livre
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) 

		srn := substr(xCampoLivre,16,10)  // posicao 6 a 15 do campo livre
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) 

		RN := RN + AllTrim(Str(dvcb)) + ' '
		RN := RN + cFatorVencto + StrZero((nValor * 100),10)
		*/
	ElseIf  xBanco = BANCOREAL
		//BLOCO 1 - CODBANCO + COD.MOEDA + COD.AGENCIA          + A PRIMEIRA POSICAO DO NUM DA CONTA CORRENTE + DIGITO VERIFICADOR DESTE BLOCO
		scb     := xBanco    +    "9"    + Alltrim(cAgencia)    + SubStr(cConta,1,1)
		dvcb    := modulo10(scb) //digito verificador do codigo de barras
		cBloco1 := scb + AllTrim(Str(dvcb))
		cBloco1 := SubStr(cBloco1,1,5) + '.' + SubStr(cBloco1,6,5)

		//BLOCO 2 - 2POS CONTA ATE A 7POS + DIGITAO DA COBRANCA + 3PRIMEIRAS POS DO CAMPO NOSSO NUMERO + DIGITO VERIFICADOR DESTE BLOCO
		cInfo   := cNroDoc+Alltrim(cAgencia)+cConta
		cDigitaoC := Alltrim(Str(Digitao(cInfo),1))
		scb     := SubStr(cConta,2,6) + cDigitaoC + SubStr(cNroDoc,1,3)
		dvcb    := modulo10(scb) //digito verificador do codigo de barras
		cBloco2 := scb + AllTrim(Str(dvcb))
		cBloco2 := SubStr(cBloco2,1,5) + '.' + SubStr(cBloco2,6,6)

		//BLOCO 3- da 4pos. ate a 13pos do nosso numero + digito verificado deste bloco
		// para calculo, o NOSSO NUMERO sempre deve ter 13 posicoes (completados com zeros aa esquerda)
		scb     := Strzero(Val(SubStr(cNroDoc,4)),10)
		dvcb    := modulo10(scb) //digito verificador do codigo de barras
		cBloco3 := scb + AllTrim(Str(dvcb))
		cBloco3 := SubStr(cBloco3,1,5) + '.' + SubStr(cBloco3,6,6)

		//BLOCO 4- clculo do digitao do codigo de barras
		//K = Digitao do codigo de barras
		// para calculo, devo passar o NOSSO NUMERO sempre com 13 posicoes (completados com zeros aa esquerda)
		K       := cBanco + "9" + cFatorVencto + blvalorfinal + Alltrim(cAgencia) + alltrim(cConta) + cDigitaoC + Strzero(Val(cNroDoc),13)
		cDgK := AllTrim(Str(modulo11(K,.f.)))
		// fator de vencimento  + vlr titulo
		cBloco4 := cFatorVencto + blvalorfinal
		RN := cBloco1 + ' ' + cBloco2 + ' ' + cBloco3 + ' ' + cDgK + ' ' +cBloco4

	ElseIf  xBanco = BANCOSAFRA // Safra
		srn := cBanco + "9" + '7' + SubsTr(cAgencia,1,4)
		dv := Mod10Saf(srn)
		RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '

		srn := SubStr(cAgencia,5,1) + cConta + xDvConta
		dv := Mod10Saf(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '

		srn := NN + '2'
		dv := Mod10Saf(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '

		RN := RN + AllTrim(Str(dvcb)) + ' '
		RN := RN + cFatorVencto + StrZero((nValor * 100),10)

	ElseIf  xBanco = BANCOCITIBANK
		cDigito := ""
		Pedaco  := ""
		//Primeiro Campo
		//Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
		Pedaco  := Substr(CB,01,03) + Substr(CB,04,01) + Substr(CB,20,5)
		cDigito := BbLdDv(Pedaco)
		cCampo1 :=  Substr(CB,1,3) + Substr(CB,4,1) + Substr(CB,20,1) + "." + Substr(CB,21,4) + cDigito + Space(2)
		//Segundo Campo
		Pedaco  := Substr(CB,25,10)
		cDigito := BbLdDv(Pedaco)
		cCampo2 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
		//Terceiro Campo
		Pedaco  := Substr(CB,35,10)
		cDigito := BbLdDv(Pedaco)
		cCampo3 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
		//Quarto Campo
		cCampo4 := SubStr(CB,5,1) + Space(2)
		//Quinto Campo
		cCampo5  := cFatorVencto + blvalorfinal
		RN := cCampo1 + cCampo2 + cCampo3 + cCampo4 + cCampo5
	ElseIf  xBanco = BANCOCAIXA // REVISAR MOD CAIXA

		cLd1 := SUBSTR(CB, 1,4) + SUBSTR(CB, 20,5)
		dLd1 := modulo10(cLd1)

		cLd2 := SUBSTR(CB, 25,10)
		dLd2 := modulo10(cLd2)

		cLd3 := SUBSTR(CB, 35,10)
		dLd3 := modulo10(cLd3)

		dLdG := dvcb

		tLdF := cLd1 + alltrim(str(dLd1)) + cLd2 + alltrim(str(dLd2)) + cLd3 + alltrim(str(dLd3)) + alltrim(str(dLdG)) + cFatorVencto + blvalorfinal

		tLdF := SUBSTR(tLdF,1,5) + "." + SUBSTR(tLdF,6,5) + "  " + SUBSTR(tLdF,11,5) + "." + SUBSTR(tLdF,16,6) + "  " + SUBSTR(tLdF,22,5) + "." + SUBSTR(tLdF,27,6) + "  " + SUBSTR(tLdF,33,1) + "  " + SUBSTR(tLdF,34,14)

		RN   := tLdF

	EndIf
     /* ATUALIZAR SEE */
Return({CB,RN,NN+xDvNossoNum})






///*
//--------------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------------
//*/

//tarasconi - 04.07.2008
Static Function Digitao(cData)

	Local L, D, P := 0

	L := Len(cData)
	D := 0
	P := 2
	N := 0

	Do While L > 0
		N := (Val(SubStr(cData, L, 1)) * P)
		If N > 9
			D := D + (N - 9)
		Else
			D := D + N
		Endif
		If P = 2
			P := 1
		Elseif P = 1
			P := 2
		EndIf
		L := L - 1
	EndDo

	D := Mod(D,10)
	D := 10 - D

	If D == 10
		D:=0
	Endif

Return(D)





///*
//-------------------------------------------------------------------------------------------
//*/

Static Function Mod10Saf(cData)

	LOCAL L, D, P := 0

	L := Len(cdata)
	D := 0
	P := 2
	N := 0

	Do While L > 0
		N := (Val(SubStr(cData, L, 1)) * P)
		If N > 9
			D := D + (N - 9)
		Else
			D := D + N
		Endif

		If   P = 2
			P := 1
		Elseif  P = 1
			P := 2
		EndIf
		L := L - 1
	EndDo

	nResto := Mod(D,10)

	Dv := 10 - nResto

	If Dv = 10
		Dv := 0
	Endif

Return(Dv)


///*
//------------------------------------------------------------------------------------------
//*/


Static Function ModSaf(cData) // NAO USADO

	LOCAL L, D, P := 0

	L := Len(AllTrim(cdata))
	D := 0
	P := 1
	DV:= " "
	nResto := 0

	Do While L > 0

		P := P + 1
		D := D + (Val(SubStr(cData, L, 1)) * P)
		If P = 7  //Volta para o inicio, ou seja comeca a multiplicar por 2,3,4...
			P := 1
		End
		L := L - 1
	End
	nResto := mod(D,11)  //Resto da Divisao
	If   nResto = 0
		DV := "0"
	ElseIf nResto = 1
		DV := "P"
	Else
		DV := (11 - nResto)
		DV := AllTrim(Str(DV))
	EndIf

Return(DV)

static  Function CBLD033
	local _j := 0
	local i:=0
	i:=1
	Do While i<= 44
		STR_NUM[i] := 0
		i:=i+1
	Enddo

	STR_NUM[1]:=0
	STR_NUM[2]:=3
	STR_NUM[3]:=3
	STR_NUM[4]:=9    // MOEDA
	_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero((SE1->E1_VALOR - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10,0)  // EM 19/01/24 assis trocou E1_SALDO por E1_VALOR
	STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
	STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
	STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
	STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
	STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
	STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
	STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
	STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
	STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
	STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
	STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
	STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
	STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
	STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
	_XX:=left(SE1->E1_NUMBCO,10)  + right(alltrim(SE1->E1_NUMBCO),1)
	STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
	STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
	STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
	STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
	STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
	STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
	STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
	STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
	STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
	STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
	STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))

	_XX:=alltrim(SEE->EE_CODEMP)
	STR_NUM[31]:=VAL(SUBSTR(_XX,1,1))
	STR_NUM[32]:=VAL(SUBSTR(_XX,2,1))
	STR_NUM[33]:=VAL(SUBSTR(_XX,3,1))
	STR_NUM[34]:=VAL(SUBSTR(_XX,4,1))
	STR_NUM[35]:=VAL(SUBSTR(_XX,5,1))
	STR_NUM[36]:=VAL(SUBSTR(_XX,6,1))
	STR_NUM[37]:=VAL(SUBSTR(_XX,7,1))
	STR_NUM[38]:=VAL(SUBSTR(_XX,8,1))
	STR_NUM[39]:=VAL(SUBSTR(_XX,9,1))
	STR_NUM[40]:=VAL(SUBSTR(_XX,10,1))
	STR_NUM[41]:=VAL(SUBSTR(_XX,11,1))
	STR_NUM[42]:=0
	STR_NUM[43]:=0
	STR_NUM[44]:=1
	//--------------------------------- CALCULO DIGITO POS. 5
	_xx:=44
	_yy:=2
	_ZZ:=0
	do while _XX<>0
		if _yy>9
			_YY:=2
		Endif
		IF _XX==5
			_XX:=_XX-1
		ENDIF
		_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
		_YY:=_YY+1
		_XX:=_XX-1
	enddo
	IF _ZZ<11
		_DIG5:=_ZZ
	ELSE
		_DIG5:=MOD(_ZZ,11)
	ENDIF
	IF _DIG5<>0
		_DIG5:=11-_DIG5
	ENDIF
	IF _DIG5==10
		_DIG5:=1
	ENDIF
	IF _DIG5==11
		_DIG5:=1
	ENDIF
	IF _DIG5==0
		_DIG5:=1
	ENDIF
	STR_NUM[5]:=_DIG5

	//----------------------------------- DIGITO VERIFICADOR 1
	_XX:=(3*2)+(8*1)+(9)+(9*1)
	_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
	IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
	ELSE
		_XX:=_XX+_wX1
	ENDIF
	_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
	IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
	ELSE
		_XX:=_XX+_wX1
	ENDIF
	_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
	IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
	ELSE
		_XX:=_XX+_wX1
	ENDIF
	_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
	IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
	ELSE
		_XX:=_XX+_wX1
	ENDIF
	_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
	IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
	ELSE
		_XX:=_XX+_wX1
	ENDIF
	IF _XX<10
		_YY:=_XX
	ELSE
		_YY:=mod(_XX,10)
	ENDIF
	IF _YY==0
		_XX:=0
	ELSE
		_XX:=10-_YY
	ENDIF
	//---------------------------------- DIGITO VERIFICADOR 2
	_AA1:=25
	_XX1:=0
	_BB1:=1
	DO WHILE _AA1<=34
		IF STR_NUM[_AA1]*_BB1>9
			_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
			_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
			_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
		ENDIF
		IF _BB1==1
			_BB1:=2
		ELSE
			_BB1:=1
		ENDIF
		_AA1:=_AA1+1
	ENDDO
	IF _XX1<10
		_YY:=_XX1
	ELSE
		_YY:=mod(_XX1,10)
	ENDIF
	IF _YY==0
		_XX1:=0
	ELSE
		_XX1:=10-_YY
	ENDIF
	//---------------------------------- DIGITO VERIFICADOR 3
	_AA1:=35
	_XX2:=0
	_BB1:=1
	DO WHILE _AA1<=44
		IF STR_NUM[_AA1]*_BB1>9
			_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
			_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
			_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
		ENDIF
		IF _BB1==1
			_BB1:=2
		ELSE
			_BB1:=1
		ENDIF
		_AA1:=_AA1+1
	ENDDO
	IF _XX2<10
		_YY:=_XX2
	ELSE
		_YY:=mod(_XX2,10)
	ENDIF
	IF _YY==0
		_XX2:=0
	ELSE
		_XX2:=10-_YY
	ENDIF

	_Flag1:=1
	_ccodbar:=""
	FOR _j:=1 to 44
		_ccodbar:=_ccodbar+STR(STR_NUM[_j],1,0)
	NEXT

	_cCampo1 := '0339' + substr(_cCodBar,20,5)  	+ _DvDigit('0339' + substr(_cCodBar,20,5))
	_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
	_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
	_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do código de barras
	_cCampo5 := substr(_cCodBar,6,4) + strzero((SE1->E1_VALOR - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)	// valor     // EM 19/01/24 assis trocou E1_SALDO por E1_VALOR

	MEMOWRITE("C:\TEMP\TESTESANT.TXT", _xCodbar + chr(13) + _ccodbar)


	_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
return

Static Function DvLinhad(cGrLnDg)
	Local nSoma    	:=0
	Local nContador	:=0
	Local nDigito  	:=0
	Local nMult		:=0
	Local nTamLD := len(cGrLnDg)
	Local cBaseInd 	:= '12'
	Local cIndice  	:= ''
	local nNleft:=1
	cIndice  	:= repl(cBaseInd,nNleft)
	while  len(cIndice)<nTamLD
		nNLeft++
		cIndice  	:= repl(cBaseInd,nNleft)
	enddo
	cIndice:=right(cIndice,nTamLD)
	for ncontador := 1 to nTamLD
		nMult := val(substr(cGrLnDg,nContador,1)) * val(substr(cIndice,nContador,1))
		if nMult >= 10
			nSoma := nSoma + (val(left(alltrim(str(nMult)),1)) + val(right(alltrim(str(nMult)),1)))
		else
			nSoma := nSoma + nMult
		endif
	Next
	nDigito := fMult10(nSoma) - nSoma
Return(trim(str(nDigito,1)))

Static function fMult10(nSomad)
	do while MOD(nSomad,10) <> 0
		nSomad++
	enddo
return(nSomad)

User Function PreSnt
	Local aAliaSNT   := GetArea()
	Local cTitTela  := "Gerar Boleto Santander Online Xml"
	Local cSeek  	:= ""
	local lTEMCOX := !(SE1->(FieldPos("E1_CBBANCO"))== 0 )
	local lSC5OK  := (Alias() == "SC5")
	local lSF2OK  := (Alias() == "SF2")
	local lTEMSF2 :=.F.
	If !(lTEMCOX)
		msgbox("Boleto Santander Cobrança Online Xml não está implementado",cTitTela, "ALERT")
		Return
	EndIf
	if lSC5OK
		lTEMSF2:=.F.
		If !Empty(SC5->C5_NOTA)
			cC5Fil:=SC5->C5_FILIAL
			SF2->(dbSetOrder(1))
			If SF2->(dbSeek(cC5Fil+SC5->C5_NOTA+SC5->C5_SERIE+SC5->C5_CLIENT+SC5->C5_LOJACLI))
				lTEMSF2:=.T.
				cSeek := cC5Fil
				cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01])
				cSeek += PadR( SF2->F2_LOJA   , TamSX3("E1_LOJA")[01])
				cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
				cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
				cSeek += "  "
				cSeek += "NF"
			ENDIF
		endif
	elseif lSF2OK
		lTEMSF2:=.T.
		cSeek := SF2->F2_FILIAL
		cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01])
		cSeek += PadR( SF2->F2_LOJA   , TamSX3("E1_LOJA")[01])
		cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
		cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
		cSeek += "  "
		cSeek += "NF"
	endif
	if lTEMSF2
		dbSelectArea("SE1")
		dbSetOrder(2)
		If dbSeek(cSeek)
			if (SE1->(FieldPos("E1_TICKET")) > 0 )
				U_SntOnlx(.T.)
			endif
		endif
	endif
	restarea(aAliaSNT)
Return






User Function LFBOLPV()
	Local aAlias    := GetArea()
	Local cTitTela  := "Impressão de Boleto Santander Online Xml"
	Local cSeek  	:= ""
	Local lOk       := .F.
	local lTEMCOX := (SE1->(FieldPos("E1_CBBANCO")) > 0 )
	local lSC5OK  := (Alias() == "SC5")
	local lSF2OK  := (Alias() == "SF2")
	If !(lTEMCOX)
		msgbox("Boleto Santander Cobrança Online Xml não está implementado",cTitTela, "ALERT")
		Return
	EndIf
	if lSC5OK
		lTEMSF2:=.F.
		If !Empty(SC5->C5_NOTA)
			cC5Fil:=SC5->C5_FILIAL
			SF2->(dbSetOrder(1))
			If SF2->(dbSeek(cC5Fil+SC5->C5_NOTA+SC5->C5_SERIE+SC5->C5_CLIENT+SC5->C5_LOJACLI))
				lTEMSF2:=.T.
				cSeek := cC5Fil
				cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01])
				cSeek += PadR( SF2->F2_LOJA   , TamSX3("E1_LOJA")[01])
				cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
				cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
				cSeek += "  "
				cSeek += "NF"
			ENDIF
		EndIf
	elseif lSF2OK
		lTEMSF2:=.T.
		cSeek := SF2->F2_FILIAL
		cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01])
		cSeek += PadR( SF2->F2_LOJA   , TamSX3("E1_LOJA")[01])
		cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
		cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
		cSeek += "  "
		cSeek += "NF"
	endif
	if lTEMSF2
		dbSelectArea("SE1")
		dbSetOrder(2)
		If dbSeek(cSeek)
			lOk := .T.
			U_PrntB33()
		endif
	endif
	If !lOk
		MsgBox("Título não encontrado.", cTitTela, "ALERT")
	EndIf
	RestArea(aAlias)
Return

User Function LFPRTPDF(cArquivo)
	Local nRet := 0
	local lRet := .T.
	Local lHTML := ('HTML'$U_RetSmrtC()) .and. !(U_LFEWebAg())
	cArquivo:=alltrim(cArquivo)
	if !(UPPER(right(cArquivo,4)) = '.PDF')
		cArquivo := cArquivo + '.pdf'
	endif
	if lHTML
		nRet:=CpyS2TW(cArquivo, .T.)
	else
		nRet := ShellExecute("open", cArquivo, "", "", 1)
		If nRet <= 32
			MsgStop("Não foi possível abrir Boleto."+ CRLF + cArquivo, "Atenção")
			lRet:=.F.
		EndIf
	endif
Return(lRet)


user Function PrntB33(lOpenPdf)
	Local cTitTela  := "Impressão de Boleto Santander Online"
	Local cPathBol:= ''
	Local lHTML := ('HTML'$U_RetSmrtC()) .and. !(U_LFEWebAg())

	default lOpenPdf := .T.
	if (SE1->(FieldPos("E1_CBBANCO"))== 0 )
		if lOpenPdf
			msgbox("Santander Cobrança Online Xml não está implementado",cTitTela, "ALERT")
		endif
	else
		if len(alltrim(SE1->E1_TICKET))>0
			cPathBol:=u_LFBOL01( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_TIPO, SE1->E1_PARCELA, lOpenPdf ,{'',''}, Nil , SE1->E1_PORTADO, SE1->E1_AGEDEP, SE1->E1_CONTA, '001',/*aDesc*/,SE1->E1_QRPIX)
			if len(alltrim(cPathBol)) >0
				cNomBol := SUBSTR(cPathBol,(rat('\',cPathBol)+1))
				cPathLoc := GetTempPath() + cNomBol
				cPathLoc := GetTempPath(.T., .F.) + cNomBol
				_CopyFile(cPathBol,cPathLoc )
				if lOpenPdf
					(U_LFPRTPDF(iif(lHTML,cPathBol,cPathLoc)))
				endif
			endif
		else
			if lOpenPdf
				msgbox("Título Sem ticket , Não foi enviado ao Santander ainda.", cTitTela, "ALERT")
			endif
		endif
	endif
return(cPathBol)


//   //WebAgent Ligado
//   user function exWebAgent()
//     local cRet
//     cRet := GetTempPath(.T., .F.)
//     conout("Path pasta temporaria client: " + cRet)         // Resultado: "C:\Users\username\AppData\Local\Temp"
//     cRet := GetTempPath(.F., .F.)
//     conout("Path pasta temporaria server: " + cRet)         // Resultado: "C:\Users\server\AppData\Local\Temp"
//     cRet := GetTempPath(.T., .T.)
//     conout("Path web por usuario temporaria: " + cRet)      // Resultado: "C:\totvs\bin\appserver\20\webapp\user\92dda20cab6e41e5b843e5a33b6d3a92"
//     cRet := GetTempPath(.F., .T.)
//     conout("Path web por environment temporario: " + cRet)  // Resultado: "C:\totvs\bin\appserver\20\webapp\cache\environment"
//   return
//   //WebAgent Desligado
//   user function exWebAgent()
//     local cRet
//      cRet := GetTempPath(.T., .F.)
//     conout("Path pasta temporaria client: " + cRet)         // Resultado: "C:\totvs\bin\appserver\20\webapp\user\92dda20cab6e41e5b843e5a33b6d3a92"
//      cRet := GetTempPath(.F., .F.)
//     conout("Path pasta temporaria server: " + cRet)         // Resultado: "C:\Users\server\AppData\Local\Temp"
//      cRet := GetTempPath(.T., .T.)
//     conout("Path web por usuario temporaria: " + cRet)      // Resultado: "C:\totvs\bin\appserver\20\webapp\user\92dda20cab6e41e5b843e5a33b6d3a92"
//      cRet := GetTempPath(.F., .T.)
//     conout("Path web por environment temporario: " + cRet)  // Resultado: "C:\totvs\bin\appserver\20\webapp\cache\environment"
//    return
//   


User Function BoLeef(cArqBol,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc,cQrPix,cPassword,nTxPer,nTotAbat,nValorSld,aSEEMSG,cPathTemp)
	Local oFont07    	:= TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)	//Fonte Times New Roman 07
	Local oFont07N    	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)	//Fonte Times New Roman 07
	Local oFont08    	:= TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)	//Fonte Times New Roman 08
	Local oFont10    	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)	//Fonte Times New Roman 08
	Local oFont24 	    := TFont():New("Arial",,20,,.T.,,,,,.F.)
	Local oFont12  		:= TFont():New("Arial",,12,,.T.,,,,,.F.)
	Local _x 			:= 0
	Local _j 			:= 0
	Local lOk := .T.
	Local lHTML := ('HTML'$U_RetSmrtC()) .and. !(U_LFEWebAg())
	//Local lPrint := .T.
	Private lConferencia := .F.
	Default  nTotAbat := 0
	Default  nValorSld:= 0
	Default cArqBol := "BOLETO_" +fWTIMESTAMP(1)
	Default cQrPix :=''
	PRIVATE STR_NUM[99]
	AFILL(STR_NUM,0)
	PRIVATE _XXA[5]
	PRIVATE _XXB[5]
	AFILL(_XXA,"A")
	AFILL(_XXB,"A")
	PRIVATE oPrint
	Private cLibVer:= alltrim(cvaltochar(FwLibVersion()))
	if len(aDadosBanco) > 0
		aDadosBanco[1]:=Transform(aDadosBanco[1],"@R 999-9")
	endif
	lAdjustToLegacy := .F.
	lDisableSetup := .T.
	lPDFAsPNG := .F.
	lRaw := .T.
	lServer := .F.
	lTReport := .F.
	lViewPDF := .F.
	oPrint:=FWMSPrinter():New( cArqBol    ,IMP_PDF   ,lAdjustToLegacy   , iif(lHTML,'','\SPOOL\'),lDisableSetup , , @oPrint , , , lPdfAsPng ,  ,lViewPDF)
//	oPrint:=FWMSPrinter():New( cArqBol    ,IMP_PDF   ,lAdjustToLegacy   , /*"\SPOOL\"*/              ,lDisableSetup   ,  lTReport    , @oPrint        ,   ,  lServer       ,lPdfAsPng    ,       ,/*lPrint*/)
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)

	// Assis em 27/09/2023 - Chamado
	lLibOk:= (cLibVer > "20230806")
	if !Empty(cPassword) .and.  lLibOk
		oPrint:SetPassword(cPassword)
	endif
	oPrint:cPathPDF :=cPathTemp
	PixelX  := oPrint:nLogPixelX()
	PixelY  := oPrint:nLogPixelY()

	oPrint:StartPage()
	oPrint:Box(0030 + _x, 0015, 0130 + _x, 0550)
	oPrint:Box(0160 + _x, 0015, 0430 + _x, 0550)
	oPrint:Box(0490 + _x, 0015, 0765 + _x, 0550)
	for _j := 15 to 550 step 2
		oPrint:Say( 0135 + _x ,_j + _x, "-",oFont07)
	next _j

	//Recibo Sacado
	for _j := 15 to 550 step 2
		oPrint:Say( 0470 + _x ,_j + _x, "-",oFont07)
	next _j
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ?
	//ã BOX: Comprovante de Entrega                         				  ã
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ
	oPrint:Line(0013+ _x, 0120, 0030+ _x, 0120)
	oPrint:Line(0013+ _x, 0170, 0030+ _x, 0170)
	oPrint:Line(0105+ _x, 0350, 0105+ _x, 0550)
	oPrint:Line(0030+ _x, 0350, 0130+ _x, 0350)
	oPrint:Line(105+ _x, 0430, 0130+ _x, 0430)
	oPrint:Line(105+ _x, 0480, 0130+ _x, 0480)
	oPrint:SayBitMap(0008+ _x,0018,aBitMap[2], 50, 20)
	oPrint:Say(0025+ _x, 0470, "Comprovante de Entrega",oFont07N)
	oPrint:Say(0040+ _x, 0018, "Beneficiario",oFont07)
	oPrint:Say(0040+ _x, 0270 ,aDadosEmp[6]   ,oFont10)
	oPrint:Say(0050+ _x, 0018 ,aDadosEmp[1]  ,oFont10)
	oPrint:Say(0060+ _x, 0018, "Pagador",oFont07)
	oPrint:Say(0070+ _x, 0018 ,left(aDatSacado[1],55) + " (" + aDatSacado[2] + ")" 		,oFont10)
	oPrint:Say(0080+ _x, 0018, "Data de Vencimento",oFont07)
	oPrint:Say(0090+ _x, 0018 ,substr(aDadosTit[4],9,2)+"/"+substr(aDadosTit[4],6,2)+"/"+substr(aDadosTit[4],1,4),oFont10)
//	oPrint:Say(0090+ _x, 0018 ,substr(Dtos(aDadosTit[4]),9,2)+"/"+substr(Dtos(aDadosTit[4]),6,2)+"/"+substr(Dtos(aDadosTit[4]),1,4),oFont10)
	oPrint:Say(0080+ _x, 0100, "Nro. Documento",oFont07)
	oPrint:Say(0090+ _x, 0100 ,aDadosTit[1],oFont10)
	oPrint:Say(0080+ _x, 0200, "Moeda",oFont07)
	oPrint:Say(0090+ _x, 0200 ,"R$"                              		,oFont10)
	oPrint:Say(0080+ _x, 0280, "Valor",oFont07)
	oPrint:Say(0090+ _x, 0280 ,alltrim(Transform(aDadosTit[5],"@E 9,999,999.99")) 	,oFont10)
	oPrint:Say(0100+ _x, 0018, "Agencia/ Cod. Beneficiario",oFont07)
	oPrint:Say(0110+ _x, 0018 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
	oPrint:Say(0100+ _x, 0150, "Nosso Numero",oFont07)
	oPrint:Say(0110+ _x, 0150,left(aDadosTit[6],(len(alltrim(aDadosTit[6]))-1))+'-'+right(aDadosTit[6],1),oFont10)//oPrint:Say(0110+ _x, 0150 ,alltrim(see->ee_codcart)+'/'+aDadosTit[6],oFont10)
	oPrint:Say(0040+ _x, 0355, "MOTIVOS DE NÃO ENTREGA(para uso do entregador)",oFont07)
	oPrint:Say(0060+ _x, 0355, "[  ] Mudou-se",oFont07)
	oPrint:Say(0080+ _x, 0355, "[  ] Recusado",oFont07)
	oPrint:Say(0100+ _x, 0355, "[  ] Desconhecido",oFont07)
	oPrint:Say(0060+ _x, 0400, "[  ] Ausente",oFont07)
	oPrint:Say(0080+ _x, 0400, "[  ] Não Procurado",oFont07)
	oPrint:Say(0100+ _x, 0400, "[  ] Endereço Insuficiente",oFont07)
	oPrint:Say(0060+ _x, 0465, "[  ] Não Existe o Nãmero",oFont07)
	oPrint:Say(0080+ _x, 0465, "[  ] Falecido",oFont07)
	oPrint:Say(0100+ _x, 0465, "[  ] Outros (anotar no verso)",oFont07)
	oPrint:Say(0110+ _x, 0355, "Recebí(emos) o bloqueto",oFont07)
	oPrint:Say(0120+ _x, 0355, "com os dados ao lado.",oFont07)
	oPrint:Say(0110+ _x, 0435, "Data",oFont07)
	oPrint:Say(0110+ _x, 0485, "Assinatura",oFont07)
	oPrint:Say(0028 + _x , 0125, aDadosBanco[1] ,oFont24 )
	oPrint:Say(0158 + _x , 0125, aDadosBanco[1] ,oFont24 )
	oPrint:Say(0488 + _x , 0125, aDadosBanco[1] ,oFont24 )
	oPrint:Say(0158 + _x, 0250 ,CB_RN_NN[2]    ,oFont12)
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ?
	//ã  BOX: Recibo do Sacado                           				  ã
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ
	oPrint:Line(0143+ _x, 0120, 0160+ _x, 0120)
	oPrint:Line(0143+ _x, 0170, 0160+ _x, 0170)
	oPrint:Line(0180+ _x, 0015, 0180+ _x, 0550)
	oPrint:Line(0200+ _x, 0015, 0200+ _x, 0550)
	oPrint:Line(0240+ _x, 0100, 0200+ _x, 0100)
	oPrint:Line(0240+ _x, 0150, 0220+ _x, 0150)
	oPrint:Line(0220+ _x, 0270, 0200+ _x, 0270)
	oPrint:Line(0240+ _x, 0320, 0200+ _x, 0320)
	oPrint:Line(0240+ _x, 0210, 0200+ _x, 0210)
	oPrint:Line(0220+ _x, 0015, 0220+ _x, 0550)
	oPrint:Line(0240+ _x, 0015, 0240+ _x, 0550)
	oPrint:Line(0260+ _x, 0420, 0260+ _x, 0550)
	oPrint:Line(0280+ _x, 0420, 0280+ _x, 0550)
	oPrint:Line(0300+ _x, 0420, 0300+ _x, 0550)
	oPrint:Line(0320+ _x, 0420, 0320+ _x, 0550)
	oPrint:Line(0160+ _x, 0420, 0340+ _x, 0420)
	oPrint:Line(0340+ _x, 0015, 0340+ _x, 0550)
	oPrint:Line(0200+ _x, 0045, 0180+ _x, 0045)
	oPrint:SayBitMap(0140+ _x,0017,aBitmap[1], 60, 18)
	oPrint:Say(0140+ _x, 0470, "Recibo do Pagador",oFont07N)
	oPrint:Say(0165+ _x, 0017, "Local de Pagamento",oFont07)
	oPrint:Say(0175+ _x, 0017 ,"Pagável em Qualquer Banco até o Vencimento" 	,oFont10)
	oPrint:Say(0165+ _x, 0423, "Vencimento",oFont07)
	oPrint:Say(0175+ _x, 0423 ,substr(aDadosTit[4],9,2)+"/"+substr(aDadosTit[4],6,2)+"/"+substr(aDadosTit[4],1,4),oFont10)
	oPrint:Say(0193+ _x, 0017, "Beneficiario",oFont07)
	oPrint:Say(0188+ _x, 0050 ,aDadosEmp[1] +" "+ aDadosEmp[6]              ,oFont10)

	oPrint:Say(0198+ _x, 0050 , alltrim(aDadosEmp[2]) +",  "+ AllTrim(aDadosEmp[3]) + ' ' +AllTrim(aDadosEmp[4]) 	,oFont08)

	oPrint:Say(0185+ _x, 0423, "Agencia/Cod. Beneficiario",oFont07)
	oPrint:Say(0195+ _x, 0423 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
	oPrint:Say(0205+ _x, 0017, "Data Documento",oFont07)
	oPrint:Say(0215+ _x, 0017 ,substr(aDadosTit[2],9,2)+"/"+substr(aDadosTit[2],6,2)+"/"+substr(aDadosTit[2],1,4)                        		,oFont10)
	oPrint:Say(0205+ _x, 0103, "Nro. Documento",oFont07)
	oPrint:Say(0215+ _x, 0103 ,aDadosTit[1],oFont10)
	oPrint:Say(0205+ _x, 0215, "Espécie Doc.",oFont07)
	oPrint:Say(0215+ _x, 0215 ,'DM'		                                	,oFont10)
	oPrint:Say(0205+ _x, 0277, "Aceite",oFont07)
	oPrint:Say(0215+ _x, 0277 ,"N"                                       ,oFont10)
	oPrint:Say(0205+ _x, 0323, "Data do Processamento",oFont07)
//	oPrint:Say(0215+ _x, 0323 ,substr(Dtos(aDadosTit[7]),9,2)+"/"+substr(Dtos(aDadosTit[7]),6,2)+"/"+substr(Dtos(aDadosTit[7]),1,4)                        		,oFont10)
	oPrint:Say(0215+ _x, 0323 ,dtoc(date())                        		,oFont10)
	oPrint:Say(0205+ _x, 0423, "Nosso Numero",oFont07)
	oPrint:Say(0215+ _x, 0423 ,/*aDadosTit[6]*/ left(aDadosTit[6],(len(alltrim(aDadosTit[6]))-1))+'-'+right(aDadosTit[6],1) ,oFont10)
	oPrint:Say(0225+ _x, 0017, "Uso do Banco",oFont07)
	oPrint:Say(0225+ _x, 0103, "Carteira",oFont07)
	oPrint:Say(0235+ _x , 0103 ,aDadosBanco[6] ,oFont10)
	oPrint:Say(0225+ _x, 0153, "Moeda",oFont07)
	oPrint:Say(0235+ _x, 0153 ,"R$",oFont10)
	oPrint:Say(0225+ _x, 0213, "Quantidade",oFont07)
	oPrint:Say(0225+ _x, 0323, "Valor",oFont07)
	oPrint:Say(0225+ _x, 0423, "(=) Valor do Documento",oFont07)
	oPrint:Say(0235+ _x, 0423 ,Transform(aDadosTit[5],"@E 9,999,999.99")   	,oFont10)
	oPrint:Say(0245+ _x, 0017, "Instruções (Todas as informações deste bloqueto são de exclusiva responsabilidade do Benefeciário)",oFont07n)
	oPrint:Say(0265+ _x, 0017, "ESTE BOLETO REPRESENTA DUPLICATA CEDIDA FIDUCIARIAMENTE AO BANCO, FICANDO",oFont07n)
	// QRCODE PIX
	if len(alltrim(cQrPix))>0
		oPrint:QRCode(0265+ _x+70,320,cQrPix,95)
	endif
	oPrint:Say(0274+ _x, 0017,"VEDADO O PAGAMENTO DE QUALQUER OUTRA FORMA QUE NãO ATRAVÉS DO PRESENTE BOLETO.",oFont07n)
	oPrint:Say(0290+ _x, 0017, "Não dispensar mora de: R$"+ Transform(((nValorSld*  nTxPer) /100),"@E 9,999,999.99") + " por dia de atraso.",oFont07n)
	oPrint:Say(0280+ _x, 0017, alltrim('MSG EXTRA'),oFont07n)
	if len(aSEEMSG)> 0
		oPrint:Say(0295+ _x, 0017, aSEEMSG[1],oFont07n)
	endif
	if len(aSEEMSG)> 1
		oPrint:Say(0305+ _x, 0017,aSEEMSG[2],oFont07n)
	endif
	if len(aSEEMSG)> 2
		oPrint:Say(0315+ _x, 0017, aSEEMSG[3],oFont07n)
	endif
	if len(aSEEMSG)> 3
		oPrint:Say(0325+ _x, 0017, aSEEMSG[4],oFont07n)
	endif

	oPrint:Say(0245+ _x, 0423, "(-) Desconto/Abatimanto",oFont07)
	oPrint:Say(0265+ _x, 0423, "(-) Outras Deduções",oFont07)
	oPrint:Say(0285+ _x, 0423, "(+) Mora/Multa",oFont07)
	oPrint:Say(0305+ _x, 0423, "(+) Outros Acréscimos",oFont07)
	oPrint:Say(0325+ _x, 0423, "(=) Valor Cobrado",oFont07)

	oPrint:Say(0345+ _x, 0017, "Pagador",oFont07)
	oPrint:Say(0355+ _x, 0017 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont10)
	oPrint:Say(0365+ _x, 0017 ,aDatSacado[3]                                                ,oFont10)
	oPrint:Say(0375+ _x, 0017 ,aDatSacado[4]+" - "+aDatSacado[5]                            ,oFont10)
	oPrint:Say(0385+ _x, 0017 ,aDatSacado[6]                                                ,oFont10)

	oPrint:Say(0425+ _x, 0017, "Sacador/Avalista",oFont07)


	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ?
	//ã  BOX: Ficha de Compensaçõo                             				  ã
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ
	oPrint:Line(0473+ _x, 0120, 0490+ _x, 0120)
	oPrint:Line(0473+ _x, 0170, 0490+ _x, 0170)


	oPrint:Line(0510+ _x, 0015, 0510+ _x, 0550)
	oPrint:Line(0530+ _x, 0015, 0530+ _x, 0550)
	oPrint:Line(0550+ _x, 0015, 0550+ _x, 0550)
	oPrint:Line(0570+ _x, 0015, 0570+ _x, 0550)

	oPrint:Line(0570+ _x, 0100, 0530+ _x, 0100)

	oPrint:Line(0570+ _x, 0320, 0530+ _x, 0320)
	oPrint:Line(0570+ _x, 0210, 0530+ _x, 0210)
	oPrint:Line(0570+ _x, 0150, 0550+ _x, 0150)
	oPrint:Line(0550+ _x, 0270, 0530+ _x, 0270)
	oPrint:Line(0590+ _x, 0420, 0590+ _x, 0550)
	oPrint:Line(0610+ _x, 0420, 0610+ _x, 0550)
	oPrint:Line(0630+ _x, 0420, 0630+ _x, 0550)
	oPrint:Line(0650+ _x, 0420, 0650+ _x, 0550)
	oPrint:Line(0490+ _x, 0420, 0670+ _x, 0420)
	oPrint:Line(0670+ _x, 0015, 0670+ _x, 0550)
	oPrint:Line(0530+ _x, 0045, 0510+ _x, 0045)
	oPrint:SayBitMap(0470+ _x,0017,aBitmap[1], 60, 18)
	oPrint:Say(0495+ _x, 0017, "Local de Pagamento",oFont07)
	oPrint:Say(0488 + _x, 0250 ,CB_RN_NN[2]    ,oFont12)
	oPrint:Say(0505+ _x, 0017 ,"Pagável em Qualquer Banco até o Vencimento" 	,oFont10)
	oPrint:Say(0495+ _x, 0423, "Vencimento",oFont07)
	oPrint:Say(0505+ _x, 0423 ,substr(aDadosTit[4],9,2)+"/"+substr(aDadosTit[4],6,2)+"/"+substr(aDadosTit[4],1,4),oFont10)
	oPrint:Say(0523+ _x, 0017, "Beneficiario",oFont07)
	oPrint:Say(0518+ _x, 0050 ,aDadosEmp[1] +" "+ aDadosEmp[6],oFont10)

	oPrint:Say(0528+ _x, 0050 , alltrim(aDadosEmp[2]) +",  "+ AllTrim(aDadosEmp[3]) + ' ' +AllTrim(aDadosEmp[4]) 	,oFont08)
	oPrint:Say(0515+ _x, 0423, "Agencia/Cod. Beneficiario",oFont07)
	oPrint:Say(0525+ _x, 0423 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
	oPrint:Say(0535+ _x, 0017, "Data Documento",oFont07)
	oPrint:Say(0545+ _x, 0017 ,substr(aDadosTit[2],9,2)+"/"+substr(aDadosTit[2],6,2)+"/"+substr(aDadosTit[2],1,4)                        		,oFont10)
	oPrint:Say(0535+ _x, 0103, "Nro. Documento",oFont07)
	oPrint:Say(0545+ _x, 0103 ,aDadosTit[1],oFont10)
	oPrint:Say(0535+ _x, 0213, "Espãcie Doc.",oFont07)
	oPrint:Say(0545+ _x, 0213 ,'DM'		                                	,oFont10)
	oPrint:Say(0535+ _x, 0277, "Aceite",oFont07)
	oPrint:Say(0545+ _x, 0277 ,"N"                                        ,oFont10) //Aqui
	oPrint:Say(0535+ _x, 0323, "Data do Processamento",oFont07)
	oPrint:Say(0545+ _x, 0323 ,dtoc(date())                        		,oFont10)
	oPrint:Say(0535+ _x, 0423, "Nosso Numero",oFont07)
	oPrint:Say(0545+ _x, 0423 ,/*aDadosTit[6]*/ left(aDadosTit[6],(len(alltrim(aDadosTit[6]))-1))+'-'+right(aDadosTit[6],1) ,oFont10)
	oPrint:Say(0555+ _x, 0017, "Uso do Banco",oFont07)
	oPrint:Say(0555+ _x, 0103, "Carteira",oFont07)
	oPrint:Say(0565+ _x, 0103 ,aDadosBanco[6],oFont10)
	oPrint:Say(0555+ _x, 0153, "Moeda",oFont07)
	oPrint:Say(0565+ _x, 0153 ,"R$"                                        	,oFont10)
	oPrint:Say(0555+ _x, 0213, "Quantidade",oFont07)
	oPrint:Say(0555+ _x, 0323, "Valor",oFont07)
	oPrint:Say(0555+ _x, 0423, "(=) Valor do Documento",oFont07)
	oPrint:Say(0565+ _x, 0423 ,Transform(aDadosTit[5],"@E 9,999,999.99")   	,oFont10)
	oPrint:Say(0575+ _x, 0017, "Instruções (Todas as informações deste bloqueto são de exclusiva responsabilidade do Benefeciário)",oFont07n)
	if len(alltrim(cQrPix))>0
		oPrint:QRCode(0585+ _x+80,320,cQrPix,95)
	endif
	oPrint:Say(0620+ _x, 0017, "Não dispensar mora de: R$"+ Transform(((nValorSld *  nTxPer) /100),"@E 9,999,999.99") + " por dia de atraso.",oFont07n)
	oPrint:Say(0610+ _x, 0017, alltrim('MSG EXTRA'),oFont07n)
	if len(aSEEMSG)> 0
		oPrint:Say(0625+ _x, 0017, aSEEMSG[1],oFont07n)
	endif
	if len(aSEEMSG)> 1
		oPrint:Say(0635+ _x, 0017,aSEEMSG[2],oFont07n)
	endif
	if len(aSEEMSG)> 2
		oPrint:Say(0645+ _x, 0017, aSEEMSG[3],oFont07n)
	endif
	if len(aSEEMSG)> 3
		oPrint:Say(0655+ _x, 0017, aSEEMSG[4],oFont07n)
	endif
	oPrint:Say(0575+ _x, 0423, "(-) Desconto/Abatimanto",oFont07)
	oPrint:Say(0595+ _x, 0423, "(-) Outras Deduções",oFont07)
	oPrint:Say(0615+ _x, 0423, "(+) Mora/Multa",oFont07)
	oPrint:Say(0635+ _x, 0423, "(+) Outros Acrãscimos",oFont07)
	oPrint:Say(0655+ _x, 0423, "(=) Valor Cobrado",oFont07)
	oPrint:Say(0675+ _x, 0017, "Pagador",oFont07)
	oPrint:Say(0685+ _x, 0017 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont10)
	oPrint:Say(0695+ _x, 0017 ,aDatSacado[3]                                                ,oFont10)
	oPrint:Say(0705+ _x, 0017 ,aDatSacado[4]+" - "+aDatSacado[5]                            ,oFont10)
	oPrint:Say(0715+ _x, 0017 ,aDatSacado[6]                                                ,oFont10)
	oPrint:Say(0755+ _x, 0017, "Sacador/Avalista",oFont07)
	oPrint:Say(0770+ _x, 0470, "Ficha de Compensaçõo",oFont07N)
	oPrint:Say(0770+ _x, 0380, "Autenticaçõo Mecãnica",oFont07)
	oPrint:Code128C(0820+ _x,020,CB_RN_NN[1], 38 )
	//MSBAR3("INT25",25.5,1,CB_RN_NN[1],oPrint,.F.,,,,1.3,,,,.F.)
	If lConferencia
		oPrint:Say  (0870+ _x,017,CB_RN_NN[1],oFont12C)
	endif
	oPrint:EndPage()
	oPrint:Print()
	FreeObj(oPrint)
	// cBolDir:= "C:\leef\"
	cArqOri := cPathTemp + cArqBol+'.pdf'
//	cArqDst :=	cBolDir+cArqBol+'.pdf'
	CONOUT('[REST_XBOLEEF]#######################################')
	CONOUT('[REST_XBOLEEF]#### VERIFICANDO SE GEROU O BOLETO ####')
	CONOUT('[REST_XBOLEEF]#### Boleto API/REST               ####')
	CONOUT('[REST_XBOLEEF]#### '+cArqOri)
	CONOUT('[REST_XBOLEEF]#######################################')
	oResponse:={}
	if !(File(cArqOri))
		lOk:=.F.
		CONOUT('[REST_XBOLEEF][FALHA]###################################')
		CONOUT('[REST_XBOLEEF][FALHA]##### ARQUIVO PDF NÃO GERADO  #####')
		CONOUT('[REST_XBOLEEF][FALHA]###################################')
	else
		cImagem := " "
		nArq:=fOpen(cArqOri)
		if nArq > -1 // abriu arquivo com sucesso
			cBuffer:=Space(nEof:=Fseek(nArq,0,2))
			Fseek(nArq,0,0)                        // posiciona no inicoResponseio do arquivo
			fRead(nArq,@cBuffer,nEof)              // lê o arquivo e armazena em cBuffer
			fClose(nArq)                           // fecha o arquivo
			cImagem := Encode64(cBuffer)           // Compacta o arquivo para transmissão WEB
			AADD(oResponse,cImagem)
		else
			lOk:=.F.
		endif
	endif
return({lOk,oResponse})

#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"

/*/{Protheus.doc} CNABNSN
Gera o c�digo denominado "Nosso N�mero" conforme regras estabelecidas pelo banco.
@author Wemerson Randolfo Bastos - Maximus Consultoria
@since 10/12/2018
@return cNossNum, c�digo nosso n�mero
@param cBanco, characters, c�digo do banco.
@type function
/*/
User Function CNABNSN(cBanco)

	Local aArea     := GetArea()
	Local cNumero   := ''
	Local cNossoNum := ''
	Local cCarteira := ''

	Default cBanco := ''

	// Obtem o c�digo do banco quando n�o informado via par�metro
	If Empty(cBanco) .And. FUNNAME() == 'FINA150' // Arquivo de Cobrancas
		If !SEE->(EOF())
			If !Empty(SEE->EE_CODIGO)
				cBanco := SEE->EE_CODIGO
			EndIf
		EndIf
	EndIf

	// Obtem o C�digo da carteira conforme cadastro de Par�metros dos bancos
	If !Empty(SEE->EE_CODCART)
		cCarteira := SEE->EE_CODCART
	EndIf

	Do Case

		// Banco do Brasil
		// Conv�nio de 7 posi��es
		// Nosso Numero: CCCCCCCNNNNNNNNNN
		// C = C�digo do Conv�nio (A6_NUMBCO), N = Numero sequencial, X = Digito verificador
		Case cBanco == '001'
			If Empty(SE1->E1_NUMBCO) .Or. (SE1->E1_PORTADO <> cBanco)
				cNumero := Soma1(StrZero(Val(GetMV("MV_YNSNBRA")),10))
				PutMV("MV_YNSNBRA", cNumero)
				cNossoNum := AllTrim(SA6->A6_NUMBCO) + cNumero //+ BrasCDigV(cNumerok)
			Else
				cNossoNum := SE1->E1_NUMBCO
			EndIf

		//Banco Banestes
		Case cBanco == '021'
			If Empty(SE1->E1_NUMBCO) .Or. (SE1->E1_PORTADO <> cBanco)
				cNumero := Soma1(StrZero(Val(GetMV("MV_YNSNBES")),8))
				PutMV("MV_YNSNBES", cNumero)
				cNossoNum := cNumero + BaneCDigV(cNumero)
			Else
				cNossoNum := SE1->E1_NUMBCO
			EndIf

		//Banco Nordeste
		Case cBanco == '004'
			If Empty(SE1->E1_NUMBCO) .Or. (SE1->E1_PORTADO <> cBanco)
				cNumero := Soma1(StrZero(Val(GetMV("MV_YNSNNOR")),7))
				PutMV("MV_YNSNNOR", cNumero)
				cNossoNum := cNumero + BnbCDigV(cNumero)
			Else
				cNossoNum := SE1->E1_NUMBCO
			EndIf

		//Banco Santander
		Case cBanco == '033'
			If Empty(SE1->E1_NUMBCO) .Or. (SE1->E1_PORTADO <> cBanco)
				cNumero := Soma1(StrZero(Val(GetMV("MV_YNSNSTD")),12))
				PutMV("MV_YNSNSTD", cNumero)
				cNossoNum := cNumero + SanCDigV(cNumero)
			Else
				cNossoNum := SE1->E1_NUMBCO
			EndIf

		//Caixa Econ�mica
		Case cBanco == '104'
			If Empty(SE1->E1_NUMBCO) .Or. (SE1->E1_PORTADO <> cBanco)
				cNumero := Soma1(StrZero(Val(GetMV("MV_YNSNCEF")),9))
				PutMV("MV_YNSNCEF", cNumero)
				cNumero := "9" + cNumero
				cNossoNum := cNumero + CEFCDigV(cNumero)
			Else
				cNossoNum := SE1->E1_NUMBCO
			EndIf

		// Bradesco
		// Homologado em 12/2018
		Case cBanco = '237'
			If Empty(SE1->E1_NUMBCO) .Or. (SE1->E1_PORTADO <> cBanco)
				cNumero := Soma1(StrZero(Val(GetMV("MV_YNSNBRD")),11))
				PutMV("MV_YNSNBRD", cNumero)
				cNossoNum := cNumero + BradeDigV(cCarteira,cNumero)
			Else
				cNossoNum := SE1->E1_NUMBCO
			EndIf

		// Ita�
		Case cBanco = '341'
			If Empty(SE1->E1_NUMBCO) .Or. (SE1->E1_PORTADO <> cBanco)
				cNumero := Soma1(StrZero(Val(GetMV("MV_YNSNITA")),8))
				PutMV("MV_YNSNITA", cNumero)
				cNossoNum := cNumero + ItauDigV(cCarteira,cNumero)
			Else
				cNossoNum := SE1->E1_NUMBCO
			EndIf

		//Outros Bancos
		Otherwise
			cNossoNum := NossoNum()

	EndCase

	//Grava nosso numero no titulo e nos parametros banco
	DbSelectArea("SE1")
	RecLock("SE1",.F.)
	SE1->E1_NUMBCO := cNossoNum
	SE1->(MsUnlock())

	dbSelectArea("SEE")
	RecLock("SEE",.F.)
	SEE->EE_FAXATU := cNossoNum
	SEE->(MsUnlock())

	RestArea(aArea)

Return(cNossoNum)

/*/{Protheus.doc} BradeDigV
Faz o Calculo dos digitos verificadores do Banco Bradesco
@author Wemerson Randolfo Bastos - Maximuls Consultoria
@since 16/12/2016
@param cCarteira, characters, c�digo da carteria
@param cNossoNum, characters, descri��o
@type function
/*/
Static Function BradeDigV(cCarteira,cNossoNum)

	Local aConstCalc := {2, 3, 4, 5, 6, 7}

	Local nI := 0
	Local nRet := 0
	Local nCount := 0
	Local nValComp := 0
	Local nValorMod := 0

	Local cRet := ""
	Local cLinha := ""

	cLinha := Right(cCarteira,2) + cNossoNum

	For nI:= Len(cLinha) to 1 Step -1

		nCount++
		nValComp += aConstCalc[nCount] * Val(SubStr(cLinha, nI, 1))

		If nCount == Len(aConstCalc)
			nCount := 0
		EndIf

	Next

	nRet := nValComp%11
	nValorMod := 11 - nRet

	cRet := IIf(nValorMod>=11,"0",IIf(nValorMod>=10,"P",AllTrim(cValToChar(nValorMod))))

Return cRet

/*/{Protheus.doc} ItauDigV
Calcula o DAC (D�gito de Auto-Confer�ncia) do Nosso-N�mero pertencente ao banco Ita�.
Obs.:
	String: AG = 0057 / CONTA = 12345-X / CARTEIRA = 110 / Nosso N�mero = 12345678-?
		0 0 5 7 1 2 3 4 5 1 1 0 1 2 3 4 5 6 7 8
	M�dulo 10
		1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2

@author Wemerson Randolfo Bastos - Maximus Consultoria
@since 11/02/2019
@param cCarteira, characters, c�digo da carteria
@param cNossoNum, characters, descri��o
@type function
/*/
Static Function ItauDigV(cCarteira,cNossoNum)

	Local aResult := {}

	Local nI := 0
	Local nY := 0
	Local nRet := 0
	Local nMult := 0
	Local nSoma := 0
	Local nValor := 0
	Local nResult := 0

	Local cRet := ""
	Local cString := ""
	Local cResult := ""

	// Monta String
	cString := StrZero(Val(SA6->A6_AGENCIA),4) + StrZero(Val(SA6->A6_NUMCON),5) + cCarteira + cNossoNum

	nMult := 1
	For nI:=1 to Len(cString)

		// Obtem o valor da string que ser� multiplicado
		// conforme sequ�ncia do m�dulo 10
		nValor := Val(SubStr(cString,nI,1))

		// Realiza multiplica��o do d�gito obtido da String conforme sequ�ncia do m�dulo 10
		nResult := nValor*nMult

		// Converte o resultado num�rico em caractere
		cResult := cValToChar(nResult)

		// Adiciona em aResult o resultado da multiplica��o
		// Obs.: caso o resultado possua 2 (dois) d�gidos, ambos devem ser
		// considerados. Exemplo: 8*2 = 16, logo ser�o adicionados 1 e 6 individualmente.
		For nY:=1 to Len(cResult)
			aAdd(aResult,SubStr(cResult,nY,1))
		Next nY

		// Alterna o multiplicador entre 1 e 2
		// Conforme sequ�ncia do m�dulo 10
		Do Case
			Case nMult == 1 ; nMult := 2
			Case nMult == 2 ; nMult := 1
		EndCase

	Next nI

	// Soma todos os valores de aResult
	If Len(aResult) > 0
		For nI:=1 to Len(aResult)
			nSoma := nSoma+Val(aResult[nI])
		Next nI
	EndIf

	nRet := Mod(nSoma,10)

	If nRet > 0
		cRet := cValToChar(abs(10-nRet))
	Else
		cRet := "0"
	EndIf

Return cRet


/*/
{Protheus.doc} BrasCDigV
Gera d�gito verificador Banco do Brasil
@author Wemerson Randolfo Bastos - Maximus COnsultoria
@since 07/12/2007
@return cDigito, d�gito verificador
@param cNossoNum, characters, description
@type function
/*/ /*
Static Function BrasCDigV(cNossoNum)

	Local aPeso   := {}
	Local nCnt    := 0
	Local nLin    := 0
	Local nTam    := Len(cNossoNum)
	Local nSoma   := 0
	Local cDigito := 0

	aPeso := GeraPeso(nTam, 9)

	For nCnt := nTam To 1 Step -1
		nLin ++
		nSoma += Val(SUBS(cNossoNum, nCnt, 01)) * aPeso[nLin, 1]
	Next nCnt

	cDigito := 11 - (nSoma % 11)

	If cDigito <= 0 .Or. cDigito > 10
		 cDigito :=  0
	EndIf

	If (cDigito >= 10, cDigito := "X", cDigito := STR(cDigito, 1, 0))

Return(cDigito) */


/*/{Protheus.doc} BaneCDigV
Gera d�gito verificador banco Banestes
@author  Wemerson Randolfo Bastos - Maximus COnsultoria
@since 15/02/2008
@return cDigito, d�gito verificador
@param cNossoNum, characters, description
@type function
/*/
Static Function BaneCDigV(cNossoNum)

	Local aPeso    := {}
	Local nCnt     := 0
	Local nLin     := 0
	Local nTam     := Len(cNossoNum)
	Local nSoma    := 0
	Local cDigito1 := 0
	Local cDigito2 := 0

	// Calculo Digito 1
	aPeso := GeraPeso(nTam, 9)

	For nCnt := nTam To 1 Step -1
		nLin ++
		nSoma += Val(SUBS(cNossoNum, nCnt, 01)) * aPeso[nLin, 1]
	Next nCnt

	cDigito1 := nSoma % 11

	If (cDigito1 <= 1, cDigito1 := 0, cDigito1 := 11 - (nSoma % 11))

	// Calculo digito 2
	nTam ++

	GeraPeso(nTam, 10)
	nLin := 0
	nSoma	:= 0
	cNossoNum := cNossoNum + STR(cDigito1, 1, 0)

	For nCnt := nTam To 1 Step -1
		nLin ++
		nSoma += Val(SUBS(cNossoNum, nCnt, 01)) * aPeso[nLin, 1]
	Next nCnt

	cDigito2 := nSoma % 11

	If (cDigito2 <= 1, cDigito2 := 0, cDigito2 := 11 - (nSoma % 11))

Return(STR(cDigito1, 1, 0) + STR(cDigito2, 1, 0))


/*/{Protheus.doc} BnbCDigV
Gera d�gito verificador Banco Nordeste
@author Wemerson Randolfo Bastos - Maximus COnsultoria
@since 22/07/2008
@return cDigito, d�gito verificador
@param cNossoNum, characters, description
@type function
/*/
Static Function BnbCDigV(cNossoNum)

	Local aPeso    := {}
	Local nCnt     := 0
	Local nLin     := 0
	Local nTam     := Len(cNossoNum)
	Local nSoma    := 0
	Local cDigito  := 0

	//Calculo digito 1
	aPeso := GeraPeso(nTam, 9)

	For nCnt := nTam To 1 Step -1
		nLin ++
		nSoma += Val(SUBS(cNossoNum, nCnt, 01)) * aPeso[nLin, 1]
	Next nCnt

	If nSoma  < 11
		//Caso somatorio for menor que 11, o resultado sera 0 e o resto a ser subtraido de 11, sera o proprio somatorio
		cDigito := 11 - nSoma
	ElseIf (nSoma % 11) <= 1
		//Caso resto da divisao for 0 ou 1, o digito verificador sera 0
	   cDigito := 0
	Else
		 cDigito := 11 - (nSoma % 11)
	EndIf

Return(STR(cDigito, 1, 0))


/*/{Protheus.doc} SanCDigV
Gera d�gito verificador banco Santander
@author Wemerson Randolfo Bastos - Maximus COnsultoria
@since 25/08/2008
@return cDigito, d�gito verificador
@param cNossoNum, characters, description
@type function
/*/
Static Function SanCDigV(cNossoNum)

	Local aPeso    := {}
	Local nCnt     := 0
	Local nLin     := 0
	Local nTam     := Len(cNossoNum)
	Local nSoma    := 0
	Local cDigito  := 0

	//Calculo digito 1
	aPeso := GeraPeso(nTam, 9)

	For nCnt := nTam To 1 Step -1
		nLin ++
		nSoma += Val(SUBS(cNossoNum, nCnt, 01)) * aPeso[nLin, 1]
	Next nCnt

	//cDigito := 11 - (nSoma % 11)
	cDigito := (nSoma % 11)
	If cDigito  >= 10
		//Se o resto igual 10 digito = 1
		cDigito := 1
	ElseIf cDigito <= 1
	   //Caso resto da divisao for 0 ou 1, o digito verificador sera 0
	   cDigito := 0
	Else
		 cDigito := 11 - (nSoma % 11)
	EndIf

Return(Alltrim(STR(cDigito)))


/*/{Protheus.doc} CEFCDigV
Gera d�gito verificador banco Caixa Econ�mica Federal - CEF
@author Wemerson Randolfo Bastos - Maximus COnsultoria
@since 25/08/2008
@return cDigito, d�gito verificador
@param cNossoNum, characters, description
@type function
/*/
Static Function CEFCDigV(cNossoNum)

	Local aPeso    := {}
	Local nCnt     := 0
	Local nLin     := 0
	Local nTam     := Len(cNossoNum)
	Local nSoma    := 0
	Local cDigito  := 0

	//Calculo digito 1
	aPeso := GeraPeso(nTam, 9)

	For nCnt := nTam To 1 Step -1
		nLin ++
		nSoma += Val(SUBS(cNossoNum, nCnt, 01)) * aPeso[nLin, 1]
	Next nCnt

	cDigito := 11 - (nSoma % 11)
	If cDigito  >= 10
		//Se o resto igual 10 digito = 1
		cDigito := 0
	ElseIf cDigito <= 1
	   //Caso resto da divisao for 0 ou 1, o digito verificador sera 0
	   cDigito := 0
	Else
		 cDigito := 11 - (nSoma % 11)
	EndIf

Return(STR(cDigito, 1, 0))


/*/{Protheus.doc} GeraPeso
Gera peso para composi��o do c�lculo do d�gito verificador.
@author TOTVS
@since 10/12/2018
@return aPeso, array de pesos gerados
@param nTamNSN, numeric, description
@param nBase, numeric, description
@type function
/*/
Static Function GeraPeso(nTamNSN, nBase)

	Local aPeso  := {}
	Local nVal   := 1
	Local nCount := 0
	Local nTam   := nTamNSN

	For nCount := 1 to nTam
		nVal++
  		If nVal <= nBase
  			aAdd(aPeso,{nVal})
  		Else
  			aAdd(aPeso,{2})
  			nVal := 2
  		EndIf
	Next nCount

Return(aPeso)

#Include "Protheus.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: F200VAR.PRW                                                               ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight   						##
// Data......: 28/07/2020                                                           ##
// Objetivo..: Altera a conta na SE1 para títulos do Itaú para poderem ser 			##
// 			   baixados em uma conta diferente do envio ao banco.					##
//																					##
// ###################################################################################
//³ o array aValores vai permitir  ##	
//³ que qualquer necessidade       ##
//³ seja tratado no ponto          ##
//³ de entrada em PARAMIXB         ##
// ##################################
// Estrutura de aValores           ##
// Numero do T¡tulo	    - 01       ##
// data da Baixa		- 02       ##
// Tipo do T¡tulo		- 03       ##
// Nosso Numero			- 04       ##
// Valor da Despesa		- 05       ##
// Valor do Desconto	- 06       ##
// Valor do Abatiment	- 07       ##
// Valor Recebido    	- 08       ##
// Juros				- 09       ##
// Multa				- 10       ##
// Outras Despesas		- 11       ##
// Valor do Credito		- 12       ##
// Data Credito			- 13       ##
// Ocorrencia			- 14       ##
// Motivo da Baixa 		- 15       ##
// Linha Inteira		- 16       ##
// Data de Vencto	   	- 17       ##
// ###########################################################################################################################################################################
// aValores := ( { cNumTit, dBaixa, cTipo, cNsNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nOutrDesp, nValCc, dDataCred, cOcorr, cMotBan, xBuffer,dDtVc,{} })  ##
// ###########################################################################################################################################################################

User Function F200VAR()
	
	//O que estava no F200AVL
	Local cContaBx   := '00829'
	Local cBancoBx   := AllTrim(cBANCO)
	Local cOCorBx   := AllTrim (cOcorr)	 
	Local cEmails    := SUPERGETMV("MV_F200AVL", .T., "eduardo.sampaio@sosys.com.br;vinicios.freitas@sosys.com.br")
	Local lSaida := .F.
	Local nI
	Static nJ 		 := 1
	Static aOcorr    := {}
	Private dDatatmp

	If cBancoBx == '341' // Valida se for banco Itau
		nValRec := nDespes + nValRec
		nDespes := 0

		dbSelectArea("SE1") 
		DbSetOrder(19) // B-usca o registro na SE1 pelo IDCNAB
		If dbSeek( AllTrim(cNumTit) ) 
			RecLock("SE1",.F.) // Altera a conta na E1 para baixar na conta correta
				SE1->E1_CONTA := cContaBx
			MsUnlock()
		EndIf 
		SE1->(dbCloseArea())

		If !(cOCorBx $ '02|06|09|14') .and.  !Empty(cOCorBx)
			dbSelectArea("SEB")
			DbSetOrder(1)
			If dbSeek( XfILIAL("SEB")+cBancoBx+ cOCorBx + " R")
				cDescOco := SEB->EB_DESCRI
				aadd(aOcorr, {cNumTIT,cTipo,cNsNum,cOCorBx,cDescOco,cBancoBx } )
			Else 
				aadd(aOcorr, {cNumTIT,cTipo,cNsNum,cOCorBx,"ERRO DESCONHECIDO ",cBancoBx } )
			endif
		Endif
		
		//mensagem de aviso cnab
		nLinha := nTamarq/402  //aqui eu vejo quantas linhas tem o arquivo itau
		nItem := nlinha -2 //aqui vejo quantos itens tem no arquivo
	ElseIf cBancoBx == '104' // Valida se for banco Caixa
		If dDataCred > dBaixa // Data de crédito no arquivo do dia não é valido pela Caixa, então d+1 sem final de semana ou feriado
			dDataCred := DaySum(dBaixa,1)
			dDataCred := DataValida(dDataCred,.T.)
		EndIf

		If !(cOCorBx $ '01|02|21|35|14') .and.  !Empty(cOCorBx)
			dbSelectArea("SEB")
			DbSetOrder(1)
			If dbSeek( XfILIAL("SEB")+cBancoBx+ cOCorBx + " R")
				cDescOco := SEB->EB_DESCRI
				aadd(aOcorr, {cNumTIT,cTipo,cNsNum,cOCorBx,cDescOco,cBancoBx } )
			Else 
				aadd(aOcorr, {cNumTIT,cTipo,cNsNum,cOCorBx,"ERRO DESCONHECIDO " ,cBancoBx } )
			endif
		Endif
		//mensagem de aviso cnab
		nLinha := nTamarq/402  //aqui eu vejo quantas linhas tem o arquivo itau
		nItem := nlinha -2 //aqui vejo quantos itens tem no arquivo
	ElseIf cBancoBx == "033" //santander


		If !(cOCorBx $ '02|06|93|14') .and.  !Empty(cOCorBx)
			dbSelectArea("SEB")
			DbSetOrder(1)
			If dbSeek( XfILIAL("SEB")+cBancoBx+ cOCorBx + " R")
				cDescOco := SEB->EB_DESCRI
				aadd(aOcorr, {cNumTIT,cTipo,cNsNum,cOCorBx,cDescOco,cBancoBx } )
			Else 
				aadd(aOcorr, {cNumTIT,cTipo,cNsNum,cOCorBx,"ERRO DESCONHECIDO "  ,cBancoBx } )
			endif
		Endif

		nLinha := nTamarq/242  //aqui eu vejo quantas linhas tem o arquivo santander
		nItem := (nlinha-4)/2 //aqui vejo quantos itens tem no arquivo
	
	ElseIf cBancoBx = "001" 
		If !(cOCorBx $ '02|06|09|14') .and.  !Empty(cOCorBx)
			dbSelectArea("SEB")
			DbSetOrder(1)
			If dbSeek( XfILIAL("SEB")+cBancoBx+ cOCorBx + " R")
				cDescOco := SEB->EB_DESCRI
				aadd(aOcorr, {cNumTIT,cTipo,cNsNum,cOCorBx,cDescOco,cBancoBx } )
			Else 
				aadd(aOcorr, {cNumTIT,cTipo,cNsNum,cOCorBx,"ERRO DESCONHECIDO "  ,cBancoBx } )
			endif
		Endif

		nLinha := nTamarq/402  //aqui eu vejo quantas linhas tem o arquivo santander
		nItem := (nlinha-4)/2 //aqui vejo quantos itens tem no arquivo
	EndIf 

	dDataBase := dBaixa // Data da E5 fica a mesma da CT2

	While nJ < nItem
		nJ++
		Return lSaida
	End
	lSaida := .T.
	nJ := 0
	//dDataBase := dBaixa

	If !Empty(aOcorr) .and. lSaida
		cCorpo := " Os titulos a seguir nao foram baixados pois possuem alguma ocorrencia: "

		For nI :=1 to LEN(aOcorr)
			cCorpo += "Retorno do Banco "+ AOCORR[nI][6]+ " Numero : " +AOCORR[nI][1]+ " Tipo: " +AOCORR[nI][2] + " ERRO: " + AOCORR[1][5] + chr(13)+chr(10) 
		Next nI

		cAssunto := "TITULOS ERRO CNAB"
		lUsaTLS       := .T.
		lMostraLog    := .F.
		aAnexos       := {}

		U_zzEnvMail(cEmails, CAssunto, cCorpo, aAnexos, lMostraLog, lUsaTLS)

	Endif
Return

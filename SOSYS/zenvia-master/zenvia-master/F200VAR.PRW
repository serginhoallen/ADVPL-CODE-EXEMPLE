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

	Local cContaBx := '00829'
	Local cBancoBx := AllTrim(cBANCO)

	If cBancoBx == '341' // Valida se for banco Itau
		nValRec := nDespes + nValRec
		nDespes := 0

		dbSelectArea("SE1") 
		DbSetOrder(19) // Busca o registro na SE1 pelo IDCNAB
		If dbSeek( AllTrim(cNumTit) )
			RecLock("SE1",.F.) // Altera a conta na E1 para baixar na conta correta
				SE1->E1_CONTA := cContaBx
			MsUnlock()
		EndIf 
		SE1->(dbCloseArea())
	ElseIf cBancoBx == '104' // Valida se for banco Caixa
		If dDataCred > dBaixa
			dDataCred := DaySum(dBaixa,1)
		EndIf 
	EndIf
Return

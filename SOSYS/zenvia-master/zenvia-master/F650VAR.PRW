#Include "Protheus.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: F650VAR.PRW                                                               ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 22/07/2020                                                      	 	##
// Objetivo..: Considera as despesas bancarias para o valor recebido e              ##
// 			   em seguida zera para nao gerar Desp na SE5							##
// 																					##
// ###################################################################################
// o array aValores ir  permitir  que qualquer exce‡„o ou necessidade seja tratado  ##
// no ponto de entrada em PARAMIXB                                                  ##
// ###################################################################################
//                                                                                  ##
// Estrutura de aValores                                                            ##
// Numero do T¡tulo	  - 01                                                          ##
// data da Baixa	  - 02                                                          ##
// Tipo do T¡tulo	  - 03                                                          ##
// Nosso Numero		  - 04                                                          ##
// Valor da Despesa	  - 05                                                          ##
// Valor do Desconto  - 06                                                          ##
// Valor do Abatiment - 07                                                          ##
// Valor Recebido     - 08                                                          ##
// Juros			  - 09                                                          ##
// Multa			  - 10                                                          ##
// Valor do Credito	  - 11                                                          ##
// Data Credito		  - 12                                                          ##
// Ocorrencia		  - 13                                                          ##
// Linha Inteira	  - 14                                                          ##
//                                                                                  ##
// ###########################################################################################################################################################################
// aValores := ( { cNumTit, dBaixa, cTipo, cNossoNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nValCc, dCred, cOcorr, xBuffer })                                ##
// ###########################################################################################################################################################################
User Function F650VAR()

	dbSelectArea("SE1") 
	DbSetOrder(19) // Busca o registro na SE1 pelo IDCNAB
	If dbSeek( AllTrim(cNumTit) )
		If AllTrim(SE1->E1_PORTADO) == '341' // Valida se for banco Itau
			nValRec := nDespes + nValRec
			nDespes := 0
		elseif AllTrim(SE1->E1_PORTADO) == '104' // Valida se for banco Caixa
			If dCred > dBaixa
				dCred := DaySum(dBaixa,1)
			EndIf 
		EndIf 
	EndIf 
	SE1->(dbCloseArea())
Return
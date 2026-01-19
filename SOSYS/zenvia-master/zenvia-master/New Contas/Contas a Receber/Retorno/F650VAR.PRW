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
			nValRec := nDespes + nValRec // Corrige o valor da baixa para não baixar parcial
			nDespes := 0
		ElseIf AllTrim(SE1->E1_PORTADO) == '104' // Valida se for banco Caixa
			If dCred > dBaixa // Data de crédito no arquivo do dia não é valido pela Caixa, então d+1 sem final de semana ou feriado
				dCred := DaySum(dBaixa,1)
				dCred := DataValida(dCred,.T.)
			EndIf 
		ElseIf AllTrim(SE1->E1_PORTADO) == '033' // Valida se for banco Santander
			If AllTrim(cOcorr) == '93' // Retorno 93 é colocado para pagos em todos os bancos e repetido no arquivo da noite
				cOcorr := '02 ' // Altera a ocorrência para não baixar repetido ou errado caso pago em outro banco
			EndIf 
		EndIf 
	EndIf 
	SE1->(dbCloseArea())
Return

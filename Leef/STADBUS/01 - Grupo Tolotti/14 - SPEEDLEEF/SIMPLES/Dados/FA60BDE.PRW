#include "protheus.ch"

/*
	O ponto de entrada FA60BDE será executado apos a gravação dos arquivos SE1/ SE5/ SEA 
	na transferência de contas a receber
*/

// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF 		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: FA60BDE.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 25/11/2019                                                          ##
// Objetivo..: Incluir boleto no SPEEDLEEF no momento da geração de bordero        ##
//           : de titulos                                                          ##
// ##################################################################################

User Function FA60BDE()
	Local aAlias   := GetArea()
	Local speedRet := Nil
	
	If Empty(SE1->E1_NUMBOR) 
		Return
	EndIf

	If Empty(SE1->E1_IDSPEED)
		// PASS: Fazer filtro para o títulos que serão transmitidos
		speedRet := U_SPEED01(4)
		If VALTYPE((speedRet)) != "U"
			U_SPEEDGTMP(speedRet) // Foi necessario criar tabela temporaria para armazenar o retorno, 
								  // pois pode haver mais de um titulo no bordero e o PE é executado para cada título

			If ValType(speedRet) == "A" .And. !Empty(speedRet[1][3])

				If AllTrim(speedRet[1][3]) $ "S1|S3" // ## S1 = SALVO / S3 = EMITIDO
					U_SPEEDGRE(speedRet) // ## GRAVA TITULO PARA O ENVIO DA REMESSA
				EndIf
			EndIf
		EndIf
	EndIf
	
	RestArea(aAlias)
Return
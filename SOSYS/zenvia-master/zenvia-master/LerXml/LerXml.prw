#INCLUDE "PROTHEUS.CH"
#Include "RestFul.CH"
#include "rwmake.ch"
#include "TbiConn.ch"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: LerXml.PRW                                                                      ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight       		                  ##
// Data......: 08/06/2021                                                                 ##
// Objetivo..: Implementa a leitura de XML para TotalVoice e Zenvia México                ##
// 																					      ##
// #########################################################################################

User Function LerXml()

    If cPaisLoc == 'BRA' .AND. cFilAnt == "0601  "
		Processa({|| U_SOLerXML()}, "Importando...")
	ElseIf cPaisLoc == 'MEX' .AND. cFilAnt == "0101  " 
      	Processa({|| U_LerXmlMex()}, "Importando...")
    else
		Alert("Importação do XML deve ser feito pela Filial 0601 ou 0701")
	EndIf
Return 


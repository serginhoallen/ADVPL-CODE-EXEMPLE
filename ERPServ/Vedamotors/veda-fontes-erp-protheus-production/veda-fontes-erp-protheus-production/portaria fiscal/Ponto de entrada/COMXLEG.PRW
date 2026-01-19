#INCLUDE "RWMAKE.CH"
#Include 'Protheus.ch'
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  COMXLEG  บAutor  Willian Wamser    บ Data ณ  04/09/20        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada utilizado no monitor TOTVS Colabora็ใo    บฑฑ
ฑฑบDesc.     ณ para manipular o array com as descri็๕es das legendas dos  บฑฑ
ฑฑบDesc.     ณ registros.LOCALIZAวรO: Fun็ใo Legenda - Exibe uma janela   บฑฑ
ฑฑบDesc.     ณ contendo a legenda do browse.EM QUE PONTO: Ap๓s a montagem บฑฑ
ฑฑบDesc.     ณ do array contendo as legendas padrใo da rotina.            บฑฑ
ฑฑบObs.      ณ Deve ser utilizado em conjunto com o ponto de entrada      บฑฑ
ฑฑบObs.      ณ COMXACOR que manipula o array com as regras e cores do     บฑฑ
ฑฑบObs.      ณ browse.                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*

OBSERVAวรO: Removido as altera็๕es para nใo afetar o sistema.

*/

User Function COMXLEG()

    Local aCoresNew := Paramixb[1]

    // Inclusใo de legendas customizadas

    //aAdd(aCoresNew,{'BR_CANCEL','Documento Rej. Importa็ใo'})	// -- "Documento Rejeitado"

Return aCoresNew

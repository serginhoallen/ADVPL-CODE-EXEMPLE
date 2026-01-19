#INCLUDE "RWMAKE.CH"
#Include 'Protheus.ch'
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  COMXACOR  บAutor  Willian Wamser    บ Data ณ  04/09/20       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de Entrada utilizado no monitor TOTVS Colabora็ใo     ฑฑ
ฑฑบDesc.     ณ para manipular o array com as regras para apresenta็ใo das  ฑฑ
ฑฑบDesc.     ณ cores dos status na Mbrowse.LOCALIZAวรO: Fun็ใo COMXCOL     ฑฑ
ฑฑบDesc.     ณ Monitor de Compras para Totvs Colaboracao.EM QUE PONTO:     ฑฑ
ฑฑบDesc.     ณ No inํcio da rotina COMXCOL, antes da Mbrowse do Monitor    ฑฑ
ฑฑบDesc.     ณ TOTVS Colabora็ใo.                                          ฑฑ
ฑฑบObs.     ณ Deve ser utilizado em conjunto com o ponto de entrada        ฑฑ
ฑฑบObs.     ณ COMXLEG que tem o objetivo de adicionar legendas na          ฑฑ
ฑฑบObs.     ณ dialog Brwlegenda.                                           ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*

OBSERVAวรO: Removido as altera็๕es para nใo afetar o sistema.

*/

User Function COMXACOR()

Local aCoresNew := {}
/*Local aRetorno:={}
Local i:=1*/
//Local j:=1

aCoresNew:=Paramixb[1]

// Inclusใo de regras e cores de status customizadas

//aAdd(aCoresNew,{'DS_STATUS == "R"','BR_CANCEL'})	// -- "Documento Rejeitado"

/*While (i<=len(aCoresNew))

        If(i=3)
            aAdd(aRetorno,{'DS_STATUS == "R"','BR_CANCEL'})	// -- "Documento Rejeitado"
        EndIf

        aAdd(aRetorno,{aCoresNew[i][1],aCoresNew[i][2]})

    i+=1

EndDo*/

Return aCoresNew

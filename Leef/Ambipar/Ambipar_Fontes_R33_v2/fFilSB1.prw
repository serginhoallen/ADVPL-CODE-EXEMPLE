#INCLUDE "PROTHEUS.CH"
#include 'topconn.ch'

/*
* Funcao			: fFilSB1 
* Autor				: DANIEL TORNISIELO
* Data				: 31/10/2016
* Descrição			: Retorna os produtos do grupo
* Observacoes		: 
*/                 
USER Function fFilSB1()
	Local cAliasCLA := GetNextAlias()
	Local cGrupo    := ''
	Local cFiltrar  := {}
	Local lPed	    := AllTrim(FunName()) == 'MATA121' //Se for a rotina de Pedido de Compra
	Local cStrFil	:= ''
	local aBkpArea := GetArea()                  
	        
	if (AllTrim(FunName()) == 'MATA121' .Or. AllTrim(FunName()) == 'MATA103' .Or. AllTrim(FunName()) == 'MATA140')
	 
		cGrupo 	:= iif(lPed,GdFieldGet("C7_ZZGRUPO",N),GdFieldGet("D1_ZZGRUPO",N))
              	
		cStrFil := "@# AllTrim(SB1->B1_ZZGRUCT) $ '" + cGrupo + "' @#"  
	Else
		cStrFil := "@# SB1->B1_MSBLQL == '2' @#"
	EndIf
			                           
	RestArea(aBkpArea)                                                                              
RETURN(cStrFil) 

#Include "Protheus.ch"
#Include "Restful.ch"
#Include "Totvs.ch"
#INCLUDE "RWMAKE.CH" 
#include "tbiconn.ch"

//---------------------------------------------------------------------------|    
// Nome:     SOSYS Sérgio Simões                                             |                                                                                         
// Dia:      13/08/2024                                                      |                                                                                                                                      
// Objetivo: Função para gravar os LOGS das API's do aplicativo da Fullsoft  |
//---------------------------------------------------------------------------|


User Function FELZRS(cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)

	dbSelectArea("ZRS")

	RecLock( "ZRS", .T. )
		ZRS->ZRS_FILIAL	:= ''//xFilial('ZRS')
		ZRS->ZRS_ID		:= cId
		ZRS->ZRS_ROTINA	:= cRotina
		ZRS->ZRS_DATA	:= dData
		ZRS->ZRS_HORA	:= cHora
		ZRS->ZRS_DESC	:= cDesc
		ZRS->ZRS_OBS	:= cObs
		ZRS->ZRS_TIPO	:= cTipo
		ZRS->ZRS_STATUS	:= cStatus
		ZRS->ZRS_JSON   := cJson  
	ZRS->(MsUnLock())

	Conout("Registro de id:"+alltrim(cId)+" incluso com sucesso")

Return .T.

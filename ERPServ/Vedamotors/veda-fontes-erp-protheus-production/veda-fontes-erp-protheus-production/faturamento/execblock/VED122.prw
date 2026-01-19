#include "rwmake.ch"

User Function VED122()

/**********************************************************************************************************************************************************
Data...........: 30/09/2006
Descricao…: GATILHO PARA CONTROLAR CLIENTE RISCO E EXIBINDO MENSAGEM CAMPO C5_CLIENTE / CJ_CLIENTE
***********************************************************************************************************************************************************/
cFuncao := FunName()

if cFuncao == "MATA410" .OR. cFuncao = "VED911" 
	cRet := M->C5_CLIENTE
	DbSelectArea("SA1")
	DbSetOrder(1)
	if DbSeek(xFilial("SA1")+M->C5_CLIENTE+M->C5_LOJACLI)
		if SA1->A1_RISCO == "E"
			MsgBox("ATENÇÃO. Cliente RISCO E.","VEDAMOTORS","INFO")
		endif
	endif
elseif cFuncao == "MATA415"
	cRet := M->CJ_CLIENTE
	DbSelectArea("SA1")
	DbSetOrder(1)
	if DbSeek(xFilial("SA1")+M->CJ_CLIENTE+M->CJ_LOJA)
		if SA1->A1_RISCO == "E"
			MsgBox("ATENÇÃO. Cliente RISCO E.","VEDAMOTORS","INFO")
		endif
	endif	    
elseif cFuncao != "RPC"
	cRet := M->UA_CLIENTE
	DbSelectArea("SA1")
	DbSetOrder(1)
	if DbSeek(xFilial("SA1")+M->UA_CLIENTE+M->UA_LOJA)
		if SA1->A1_RISCO == "E"
			MsgBox("ATENÇÃO. Cliente RISCO E.","VEDAMOTORS","INFO")
		endif
	endif	  		
endif

U_VED461("VED122")

Return(cRet)

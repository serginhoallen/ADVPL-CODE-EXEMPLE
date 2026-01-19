#include "rwmake.ch"

User Function VED123()

/**********************************************************************************************************************************************************
Data...........: 30/09/2006
Descricao…: GATILHO PARA CONTROLAR QDO PRODUTO ESTIVER NA LISTA NEGRA. B1_LN = B
***********************************************************************************************************************************************************/
Local aArea :=  GetArea()   
cRet:=" "
cFuncao := FunName()

if cFuncao == "MATA410" .OR. cFuncao = "VED911"
	cRet := M->C6_PRODUTO
	DbSelectArea("SB1")
	DbSetOrder(1)
	if DbSeek(xFilial("SB1")+M->C6_PRODUTO)
		if SB1->B1_LN == "B"
			MsgBox("ATENÇÃO. Produto BLOQUEADO. Falar com P&D.","VEDAMOTORS","INFO")
			cRet := " "
		endif
	endif
elseIF cFuncao == "MATA415"
	cRet := M->CK_PRODUTO
	DbSelectArea("SB1")
	DbSetOrder(1)
	if DbSeek(xFilial("SB1")+M->CK_PRODUTO)
		if SB1->B1_LN == "B"
			MsgBox("ATENÇÃO. Produto BLOQUEADO. Falar com P&D.","VEDAMOTORS","INFO")
			cRet := " "
		endif
	endif
elseIf !cFuncao == "RPC"
	cRet := M->UB_PRODUTO
	DbSelectArea("SB1")
	DbSetOrder(1)
	if DbSeek(xFilial("SB1")+M->UB_PRODUTO)
		if SB1->B1_LN == "B"
			MsgBox("ATENÇÃO. Produto BLOQUEADO. Falar com P&D.","VEDAMOTORS","INFO")
			cRet := " "
		endif
	endif 	
endif

RestArea(aArea)

Return(cRet)

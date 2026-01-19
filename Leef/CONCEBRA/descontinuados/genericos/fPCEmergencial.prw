#INCLUDE "TOPCONN.CH"
#Include 'Protheus.ch'
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fPCEmergencial  ¦ Autor ¦ Joao Elso  ¦ Data ¦ 2018/08/08   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Fonte para verificar se o pedido de compras é emergencial  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
/*
User Function fPCEmergencial(cFil,cPedido)
	Local lRet := .F.
	Local aArea := getArea()
	Local cSolic := ""
	Local cItemSC := ""
	Default cFil := ""
	Default cPedido := ""
	
	if Empty(cFil) .OR. Empty(cPedido)
		 MsgStop("Erro Filial/Num Pedido vazio.","Parametros da funcao fPCEmergencial incompletos (fPCEmergencial)")
		 return .F.
	endif
	
	DbSelectArea("SC7")
	SC7->(DbSetOrder(1))//C7_FILIAL, C7_NUM, C7_ITEM, C7_SEQUEN, R_E_C_N_O_, D_E_L_E_T_
	
	if SC7->(DbSeek(cFil + alltrim(cPedido)))
		cSolic  := SC7->C7_NUMSC
		cItemSC := SC7->C7_ITEMSC
	endif
	
	if Empty(cSolic)
		return .F.
	endif
	
	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))//C1_FILIAL, C1_NUM, C1_ITEM, C1_ITEMGRD, R_E_C_N_O_, D_E_L_E_T_
	
	if SC1->(DbSeek(cFil + cSolic + cItemSC ))
		if(alltrim(SC1->C1_XTPSOLI) == '2')
			return .T.
		else
			return .F.
		endif
	endif
	restArea(aArea)
return lRet
*/
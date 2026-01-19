#Include "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CBRA020 ³ Autor ³ Tarcisio Silva Miranda³ Data ³ 26/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Usuarios x Produtos.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Concebra.                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function CBRA020(_cFilial,_cProduto,_cUser)
Local _cSQL 	  := ""
Local aArea		  := GetArea()
Local aAreaZ11	  := Z11->(GetArea())
Local aAreaSB1	  := SB1->(GetArea())

Default _cFilial  := ""
Default _cProduto := ""
Default _cUser 	  := ""

if ! empty(_cProduto) .And. ! empty(_cUser) .And. ( Funname() $ "MATA120/MATA121" )	
	DbSelectArea("SB1")
	SB1->(DbSetOrder(1))
	SB1->(DbGotop())
	SB1->(DbSeek(xFilial("SB1")+_cProduto))
	
	DbSelectArea("Z11")
	Z11->(DbSetOrder(1))
	Z11->(DbGotop())
	If Z11->(DbSeek(xFilial("Z11")+_cUser)) // Ha restricoes cadastradas para o usuario
		
		_cSQL := " SELECT COUNT(*) NumReg "
		_cSQL += " FROM "+RetSqlName("Z11")+" Z11 "
		_cSQL += " WHERE D_E_L_E_T_ <> '*' "
		_cSQL += " AND Z11_GRUPO = '"+SB1->B1_GRUPO+"' "
		_cSQL += " AND Z11_CODUSR = '"+_cUser+"'    "
			
		If Select("PERMISSAO") > 0
			PERMISSAO->(dbCloseArea())
		EndIf
	
		dbUseArea(.T.,"TOPCONN", TCGenQry(,,_cSQL), "PERMISSAO", .F., .T.)
	
		if PERMISSAO->NumReg == 0
			MsgInfo("Usuario sem permissão para comprar produtos do grupo " + AllTrim(Posicione("SBM",1,xFilial("SBM") + SB1->B1_GRUPO,"BM_DESC")) + "!")
			RestArea(aAreaZ11)
			RestArea(aAreaSB1)
			RestArea(aArea)
			Return(.F.)
		endif		
		If Select("PERMISSAO") > 0
			PERMISSAO->(dbCloseArea())
		EndIf
	endif
endif
RestArea(aAreaZ11)
RestArea(aAreaSB1)
RestArea(aArea)
Return(.T.) 
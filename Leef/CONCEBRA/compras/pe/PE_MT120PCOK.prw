#Include "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT120PCOK³ Autor ³ Tarcisio Silva Miranda³ Data ³ 27/02/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Usuarios x Produtos.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Concebra.                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function MT120PCOK()
	Local aArea		:= GetArea()
	Local aAreaZ11	:= Z11->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea())
	Local nPos  	:= aScan(aHeader,{|x| Upper(AllTrim(x[2])) == "C7_PRODUTO"}) 
	Local lRet 		:= .T.
	Local nUsado 	:= len(aHeader)+1
	
	if ! aCols[n][nUsado]		
		lRet := U_CBRA020(cFilAnt,aCols[n][nPos],__cUserId)
	endif
	
	/*Validacoes aprovacao SC*/
	if lRet
		lRet := fVldSC()
	endif
	
	RestArea(aAreaZ11)
	RestArea(aAreaSB1)
	RestArea(aArea)

Return(lRet)

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fVldSC  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para validar se a Solicitacao de Compras foi aprovada ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fVldSC()
	local lRet := .T.
	Local nPosISC := aScan(aHeader,{|x| Upper(AllTrim(x[2])) == "C7_ITEMSC"})
	Local nPosSC := aScan(aHeader,{|x| Upper(AllTrim(x[2])) == "C7_NUMSC"})
	local aAreaSC1 := SC1->(GetArea())
	local aArea := GetArea()
	
	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))//C1_FILIAL, C1_NUM, C1_ITEM, C1_ITEMGRD, R_E_C_N_O_, D_E_L_E_T_
	SC1->(DbGoTop())
	
	for xCount := 1 to len(aCols)
		if !Empty(aCols[xCount][nPosSC])
			if SC1->(DbSeek(xFilial("SC1") +aCols[xCount][nPosSC]+aCols[xCount][nPosISC] ))
				if SC1->C1_XSTAP <> '0'
					lRet := .F.
				endif
			endif
		endif
	next xCount
	
	if !lRet
		Aviso( "Solicitacao de Compras nao Aprovada!", "Nao e possivel utilizar uma Solicitacao de Compra sem aprovacao.", { "Ok" }, 2 )
	endif
	
	restArea(aAreaSC1)
	restArea(aArea)
return lRet 

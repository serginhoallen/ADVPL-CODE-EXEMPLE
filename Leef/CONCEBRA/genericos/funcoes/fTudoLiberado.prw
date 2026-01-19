#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fTudoLiberado  ³ Autor ³ Diego Bueno     ³ Data ³ 10/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna se o pedido de compras foi totalmente liberado.    ³±±
±±³          ³                                       			          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
user Function fTudoLiberado(cFilPC,cNumPC,cTipoPC)   
	Local aArea  := GetArea()
	Local cQuery := ""
	Local nTotal := 0


	Default cFilPC := ""
	Default cNumPC := ""
	Default cTipoPC:= ""

	cQuery := "	SELECT COUNT(*) QUANTIDADE FROM "+RetSQLName("SCR")+" SCR "
	cQuery += "	WHERE SCR.D_E_L_E_T_ <> '*' AND CR_FILIAL = '"+cFilPC+"'  "
	cQuery += "		AND CR_TIPO = '" + cTipoPC + "' AND CR_NUM = '"+cNumPC+"'  "
	cQuery += "		AND ( CR_STATUS = '01' OR CR_STATUS = '02' OR CR_STATUS = '04' ) " //Bloqueado p/ sistema(aguardando outros niveis), 
	//Aguardando Liberacao do usuario ou 															                     //Pedido Bloqueado pelo usuario
	cQuery := ChangeQuery(cQuery)

	if Select("BLOQUEADOS") > 0
		BLOQUEADOS->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "BLOQUEADOS" 
	TcSetField("BLOQUEADOS","QUANTIDADE","N",17,2)
	nTotal := BLOQUEADOS->QUANTIDADE
	BLOQUEADOS->(DbCloseArea())
	RestArea(aArea)
Return( nTotal == 0 )   
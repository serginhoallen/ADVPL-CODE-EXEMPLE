#include "RWMAKE.CH"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldPed     ºAutor  ³Samuel Schneider   º Data ³  02/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida numero do pedido de compra do cliente informado     º±±                                                      
±±º          ³ para ver se o mesmo ja não se encontra cadastrado para o   º±±
±±º			 ³ cliente informado                                          º±±                 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Quisvi                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VldPed(cNum)

Local cPed := cNum
Local cQuery := ""
Local lControl := .T. 
Local _aArea := GetArea()
Local _aAreaSC5 := SC5->(GetArea())

If INCLUI
If !Empty(cPed)

	cQuery := " SELECT * FROM "+ RetSqlName("SC5") +" "
	cQuery += " WHERE C5_PEDCOMP = '"+ ALLTRIM(cPed) +"' "
	cQuery += " AND C5_CLIENTE = '" + M->C5_CLIENTE +"' "
	cQuery += " AND C5_LOJACLI = '" + M->C5_LOJACLI +"' "
	cQuery += " AND D_E_L_E_T_ = '' "

		If Select("TMPC5") <> 0
			TMPC5->(DbCloseArea())
		EndIf

	TcQuery cQuery New Alias "TMPC5"

	DbSelectArea("TMPC5")
	TMPC5->(DbGoTop())
	Do While TMPC5->(!Eof())
	
	
		lControl := .F.
	
	
	TMPC5->(DbSkip())
	
	EndDo

	If !lControl
		
		MsgInfo("Numero do pedido de compra ja existente para o cliente informado","Atenção")
	
	EndIf	
	
	TMPC5->(DbCloseArea())

	

EndIf

RestArea(_aArea)
RestArea(_aAreaSC5)


Return (lControl)

ElseIf ALTERA

If  SC5->C5_PEDCOMP <>  cPed

If !Empty(cPed)

	cQuery := " SELECT * FROM "+ RetSqlName("SC5") +" "
	cQuery += " WHERE C5_PEDCOMP = '"+ ALLTRIM(cPed) +"' "
	cQuery += " AND C5_CLIENTE = '" + M->C5_CLIENTE +"' "
	cQuery += " AND C5_LOJACLI = '" + M->C5_LOJACLI +"' "
	cQuery += " AND D_E_L_E_T_ = '' "

		If Select("TMPC5") <> 0
			TMPC5->(DbCloseArea())
		EndIf

	TcQuery cQuery New Alias "TMPC5"

	DbSelectArea("TMPC5")
	TMPC5->(DbGoTop())
	Do While TMPC5->(!Eof())
	

		lControl := .F.
	
	
	TMPC5->(DbSkip())
	
	EndDo

	If !lControl
		
		MsgInfo("Numero do pedido de compra ja existente para o cliente informado","Atenção")
	
	EndIf	
	
	TMPC5->(DbCloseArea())

	

EndIf
EndIf
RestArea(_aArea)
RestArea(_aAreaSC5)


Return (lControl)

EndIf
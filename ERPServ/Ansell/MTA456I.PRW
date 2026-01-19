#include "rwmake.ch"
#include "totvs.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MTA456I  ºAutor  ³ Amedeo D. P. Filho º Data ³  27/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  P.E. Na liberacao Manual de Pedidos                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SP / HERCULES                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION MTA456I
	Local aArea 	:= GetArea()
	Local cPedido	:= SC9->C9_PEDIDO
	Local cFil		:= SC9->C9_FILIAL
	Local cCliente	:= SC9->C9_CLIENTE
	Local cLojaCli	:= SC9->C9_LOJA

    //Ajsute chamado 44582
	cC5XLOGCI := "" 
	cC5XLOGCI += "DT. Liberação: " + dToC(dDataBase) + " " + time() + CRLF
	cC5XLOGCI += "Usuário: (" + retCodUsr() + ") " + SUBSTR(cUsuario,7,15)      + CRLF
	cC5XLOGCI += replicate("-", 100)                                + CRLF
	cC5XLOGCI += SC5->C5_XLOGCI

	If Empty(SC9->C9_BLCRED)
		
		Reclock("SC9",.F.)
		SC9->C9_USUARIO := SUBSTR(cUsuario,7,15)
		SC9->C9_DATA    := DATE()
		SC9->C9_HORA    := TIME()
		MsUnlock()
		
		Reclock("SC5",.F.) //Ajsute chamado 44582
		SC5->C5_XLOGCI := cC5XLOGCI
		MsUnlock()
	
	EndIf

	RestArea(aArea)

Return Nil

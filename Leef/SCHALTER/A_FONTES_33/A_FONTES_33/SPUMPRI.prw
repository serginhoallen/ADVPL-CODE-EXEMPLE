#include "rwmake.ch"     
#include "ap5mail.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SPUMPRI  ºAutor  ³Josue Valente       º Data ³ 07/JUN/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para aviso por e-mail de produto requer instalacao  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER Ltda.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SPUMPRI()

	Local aArea     := GetArea()
	
	Private _cAcc	:= GetMV("MV_RELACNT")
	Private _cServ	:= GetMv("MV_RELSERV")
	Private _cPass	:= GetMv("MV_RELPSW")

	Private _nPosProd	:= aScan(aHeader,{|_xCpo| AllTrim(_xCpo[2]) == "C6_PRODUTO"})
	Private _nPosEntr	:= aScan(aHeader,{|_xCpo| AllTrim(_xCpo[2]) == "C6_ENTREG"})
	Private _nPosIns	:= aScan(aHeader,{|_xCpo| AllTrim(_xCpo[2]) == "C6_SREQINS"})

		CONNECT SMTP SERVER _cServ ACCOUNT _cAcc PASSWORD _cPass RESULT lResult	

			lResult := MailAuth( _cAcc,_cPass )

			SEND MAIL FROM "suporte@schalter.com.br" TO "suporte@schalter.com.br" BCC "josuev@proupper.com.br" ;
			SUBJECT "SCHALTER - Instalação de Produto - PEDIDO " + AllTrim(M->C5_NUM) + " - " + dToc(dDatabase) ;
	        BODY	"AVISO: Pedido de Vendas <B>" + M->C5_NUM + "</B> requer Instalação de Produto. <BR>" + ;
					"Cliente: <B>" + AllTrim(SA1->A1_NOME) + "</B><BR>" + ;
					"Produto: <B>" + AllTrim(aCols[n,_nPosProd]) + " - " + AllTrim(SB1->B1_DESC) + "</B><BR>" + ;
	             	"Data prevista de Faturamento: <B>" + dToc(aCols[n,_nPosEntr]) + "</B><BR><BR>" + ;
					"Usuario: " + SubStr(cUsuario,7,15) + " - " + AllTrim(SM0->M0_NOME) + " - FATURAMENTO (SPUMPRI)"

			If !lResult
				GET MAIL ERROR cError
				MsgInfo( cError, OemToAnsi( "Nao foi possivel enviar o email, erro de Conexao. Avisar T.I." ) )
			EndIf

		DISCONNECT SMTP SERVER

	RestArea(aArea)

Return(aCols[n,_nPosIns])

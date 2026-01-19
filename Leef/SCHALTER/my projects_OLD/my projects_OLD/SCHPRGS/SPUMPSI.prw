#include "rwmake.ch"     
#include "ap5mail.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SPUMPSI  ºAutor  ³Josue Valente       º Data ³ 13/MAR/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para aviso por e-mail de produto solicita instala-  º±±
±±º          ³ cao - na Emissao da NF                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER Ltda.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SPUMPSI()

	Local aArea     := GetArea()
	
	Private _cAcc	:= GetMV("MV_RELACNT")
	Private _cServ	:= GetMv("MV_RELSERV")
	Private _cPass	:= GetMv("MV_RELPSW")

	Private _nPosProd	:= aScan(aHeader,{|_xCpo| AllTrim(_xCpo[2]) == "C6_PRODUTO"})
	Private _nPosEntr	:= aScan(aHeader,{|_xCpo| AllTrim(_xCpo[2]) == "C6_ENTREG"})
	Private _nPosIns	:= aScan(aHeader,{|_xCpo| AllTrim(_xCpo[2]) == "C6_SREQINS"})
	Private _nPosLib	:= aScan(aHeader,{|_xCpo| AllTrim(_xCpo[2]) == "C6_QTDLIB"})
	
	If	aCols[n,_nPosLib] > 0 .and. ;
		aCols[n,_nPosIns] == "S"
	
		IF MsgYesNo("Confirma envio de e-mail solicitando Instalação de Produto? <BR>Será enviado para suporte@schalter.com.br.")

			CONNECT SMTP SERVER _cServ ACCOUNT _cAcc PASSWORD _cPass RESULT lResult	

				lResult := MailAuth( _cAcc,_cPass )

//				SEND MAIL FROM "suporte@schalter.com.br" TO "josuev@proupper.com.br" ;

				SEND MAIL FROM "suporte@schalter.com.br" TO "suporte@schalter.com.br" BCC "josuev@proupper.com.br" ;
				SUBJECT "SCHALTER - Instalação de Produto - EMISSÃO DE NOTA FISCAL - " + dToc(dDatabase) ;
		        BODY	"AVISO: Pedido de Vendas <B>" + M->C5_NUM + "</B> será faturado e requer Instalação de Produto. <BR>" + ;
						"Cliente: <B>" + AllTrim(SA1->A1_NOME) + "</B><BR>" + ;
						"Produto: <B>" + AllTrim(aCols[n,_nPosProd]) + " - " + AllTrim(SB1->B1_DESC) + "</B><BR>" + ;
		             	"Data de Faturamento: <B>" + dToc(dDatabase) + "</B><BR><BR>" + ;
						"Usuario: " + SubStr(cUsuario,7,15) + " - " + AllTrim(SM0->M0_NOME) + " - FATURAMENTO (SPUMPSI)"

				If !lResult
					GET MAIL ERROR cError
					MsgInfo( cError, OemToAnsi( "Nao foi possivel enviar o e-mail, erro de Conexao. Avisar T.I." ) )
				EndIf

			DISCONNECT SMTP SERVER

		Else
			
			MsgAlert("Nao foi confirmado envio de e-mail.","ATENCAO")

		Endif


	Endif

	RestArea(aArea)

Return(aCols[n,_nPosLib])

#include "protheus.ch"   
#include "ap5mail.ch"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M030INC  ³ Autor ³ Josue Valente         ³ Data ³ 16.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao de log de Inclusao de Clientes                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| 1 = Confirma / 3 = Cancela                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function M030INC()

	Local 	lAcao	:= PARAMIXB

		If lAcao == 1

			RecLock("SA1",.F.)

				SA1->A1_SCHLOG	:= dTos(dDatabase) + SubStr(Time(),1,2) + SubStr(Time(),4,2) + "I"
			
			MsUnlock()

//			Manda_Email()

		EndIf     

Return()

Static Function Manda_Email()

	CONNECT SMTP SERVER "smtp......" ACCOUNT "......" PASSWORD "....."

		SEND MAIL FROM "cadastro.cliente@schalter.com.br" TO "cadastro.cliente@schalter.com.br" BCC "josuev@proupper.com.br" ;
		SUBJECT "Cadastramento de Cliente - " + dToc(dDatabase) ;
        BODY "Codigo: " + SA1->A1_COD + " " + SA1->A1_LOJA + " - " + AllTrim(SA1->A1_NOME) + "<BR>" + ;
		"C.N.P.J.: " + SA1->A1_CGC + " - I.E.: " + SA1->A1_INSCR + "<BR>" + ;
        "Usuario: " + SubStr(cUsuario,7,15) + " - Empresa: " + AllTrim(SM0->M0_FILIAL)

	DISCONNECT SMTP SERVER

Return
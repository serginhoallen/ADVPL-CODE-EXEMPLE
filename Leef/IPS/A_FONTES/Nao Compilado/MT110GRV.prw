#Include "rwmake.ch"
#include "tbiconn.ch"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MT110GRV ³ Autor ³ Reiner Trennepohl    ³ Data ³  10/03/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de Entrada na confirmacao da Solicitacao de Compra, se ³±±
±±³            Parametro MV_EMAILCOM == S, envia email para aprovador verif-³±±
±±³            icar SC qdo da inclusao de uma solicitação. Qdo da aprovação ³±±
±±³            da SC pelo usuário responsável, usando para isso a Opção de  ³±±
±±³            Alteração da SC, será enviado ao comprador um email informando³±±
               a aprovação dessa SC                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void MT110GRV()                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT110GRV()

Local aArea    := GetArea()
Local cEnvMail := GETMV("MV_ENVMAIL")
Local cEmailApr:= GETMV("MV_MAILAPR")
Local lEnvMail := .F.
Local lUsuApro := .F.

SetPrvt("cServer, cAccount, cPassword, lAuth")
SetPrvt("cEmailTo, cRemete, cEmailBcc, lResult, cError ")
SetPrvt("cSubject, cArqAttach, cBody, NumSoli")

If cEnvMail == "S" .And. (Inclui .Or. Altera)
	MT110User := RetCodUsr() 
	
	dbSelectArea("SAI")   // Cad. Solicitantes
	dbSetOrder(2)
	If dbSeek(xFilial()+MT110User) 
		        
	    If AI_USER == AI_USRAPRO
	       lUsuApro := .T.
	    Else
	       lEnvMail := .T.
	    EndIf     
	    If !lUsuApro   
		    
		    dbSelectArea("SAK")  // Cad. Aprovadores
		    dbSetOrder(2)
		    If dbSeek(xFilial()+SAI->AI_USRAPRO)   
		       cEmailApr := AllTrim(AK_EMAIL)
		       If Empty(cEmailApr)
			      lEnvMail := .F.
			      ALERT( substr(cUsuario,7,13) + ", não foi encontrado o Aprovador da Solicitação, portanto, o Email nao será enviado ao responsável!")
		       EndIf
		    Else  
		       ALERT( substr(cUsuario,7,13) + ", não foi encontrado o Aprovador no Cad. de Aprovadores, portanto, o Email nao será enviado ao responsável!")
		       lEnvMail := .F.
		    EndIf   
		EndIf	
	Else
		ALERT( substr(cUsuario,7,13) + ", não foi encontrado o Solicitante no Cad. de Solicitantes, portanto, o Email nao será enviado ao responsável!")
	EndIf	
	If lEnvMail
		If INCLUI
		   fMail110(cEmailApr, Iif(Val(SC1->C1_ITEM)<2,.T.,.F. ) )
		Else
		   fMail110(cEmailApr, Iif(Val(SC1->C1_ITEM)<2,.T.,.F. ) )
		EndIf 
	EndIf	
EndIf

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fMail110 ³ Autor ³ Reiner                ³ Data ³ 10.03.09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envio dos e-mail                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMail110(cEmail, lMail)

//  cArqAttach := cArqEmail  // arq. attachado no email
//  cBody := MemoRead(cArqEmail)  // Qdo o arq. vai no corpo do email
If INCLUI
	cBody     := "Favor aprovar a Solicitacao de no. "+SC1->C1_NUM+"."
	cSubject  := "Aprovacao da Solicitacao de Compra"
Else
   cBody     := "A Solicitação de Compra de no. "+SC1->C1_NUM+", foi alterada pelo usuário "+AllTrim(substr(cUsuario,7,13))+"."
   cSubject  := "Alteração de Solicitação de Compra"	
EndIf

cEmailTo  := cEmail
//cEmailBcc := "rp.bit@ig.com.br"
cEmailBcc := ""

cServer   := GetMV('MV_RELSERVE')  // GetMV('MV_SNDMAIL')
cAccount  := AllTrim(Substr(cUsuario,7,15)) //GetMV('MV_WFMAIL')  // wkfcal@terra.com.br
cRemete   := AllTrim(Substr(cUsuario,7,15))  //GetMV('MV_WFREM')   // calabria --> OU CUSUARIO
cPassword := " " //GetMV('MV_WFPASSW') // wkf01c
lAuth     := .T. //Getmv("MV_RELAUTH") // Com Senha ou sem senha
lResult   := .F.
cError    := ""

// conectando-se com o servidor de e-mail
CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult

If !lResult .And. lMail
	
	//Erro na conexao com o SMTP Server
	GET MAIL ERROR cError
	MsgInfo( cError, OemToAnsi( "Nao foi possivel enviar o email para Aprovacao da Solicitacao, Erro de Conexao" ) )
	
EndIf

// enviando e-mail
If lResult .And. lMail
	//     email com arquivo atachado
	//	   SEND MAIL FROM cAccount TO cEmailTo BCC cEmailBcc SUBJECT cSubject BODY cBody ATTACHMENT cArqAttach RESULT lResult
	//     email sem arquivo atachado
	SEND MAIL FROM cAccount TO cEmailTo BCC cEmailBcc SUBJECT cSubject BODY cBody RESULT lResult
	
	If !lResult
		
		//Erro no envio do email
		GET MAIL ERROR cError
		Help(" ",1,"ATENCAO",,cError,4,5)
		
	EndIf
	
	DISCONNECT SMTP SERVER
	
EndIf

Return( lResult )


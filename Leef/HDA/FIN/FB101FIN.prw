#include 'totvs.ch'
#include 'protheus.ch'
#Include 'RwMake.ch'

/*/{Protheus.doc} FB101FIN
Funcção que faz o envio dos boletos por e-mail.
A rotina recebe os recnos dos titulos e o caminho do PDF gerado.
@type function
@author bruno.silva
@since 25/01/2017
@version 1.0
@param cPathPDF, character, Caminho do PDF gerado
@param aRecBolEnv, array, Numeros do Recnos da SE1 que deverao ser enviados.
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB101FIN(cPathPDF, cNomeArq, aRecBolEnv)
	Local aAreaSE1 := SE1->(GetArea())
	Local oProcess := nil 
	Local nI	
	Local cRazSocial := ""
	Local cNumNF := ""
	Local cSerie := ""
	Local cParcelas := ""
	Local cCpoMail := Alltrim(GetMV("FB_ENVBOLC"))
	Local cEndMail := ""
	Local cMsgLog := ""	
	Local cAnexo := ""
	Local lEnviou := .F.
	Local lContinua := .T.
	
	Local cNomeEmp := Alltrim(SM0->M0_NOMECOM) 
	Local cEndEmp  := Alltrim(SM0->M0_ENDENT) + " - " + Alltrim(SM0->M0_CIDENT) + "/" + Alltrim(SM0->M0_ESTENT)
	Local cCNPJEmp := Transform(Alltrim(SM0->M0_CGC) , "@R 99.999.999/9999-99")
	Local cIEEmp   := Alltrim(SM0->M0_INSC)
	Local cTelEmp  := Alltrim(SM0->M0_TEL)
	
	Default cPathPDF := "C:\TEMP"
	Default cNomeArq   := "boleto_000006017001_20170201.pdf"
	Default aRecBolEnv := {1423}		
	
	/*
	Envio do boleto por e-maail

	Parametros:
	FB_ENVBOLE (E-mail interno que receberá cópia do envio de boleto para clientes: exemplo: financeiro@hda.ind.br)
	FB_ENVBOLC (Campo do cadastro de clientes (SA1) que contém os e-mails dos destinatários do Boleto: exemplo: A1_EMAIL).
	
	Campo:
	E1_LOGMAIL - Campo memo para gravar o usuário, data, hora e quais endereços o boleto foi enviado.
	quando houve um reenvio, descrever abaixo uma nova linha de log.
	
	O boleto poderá ser enviado apenas quando for gerado apena uma nota, ou seja os paramentros 'Titulo De' e 'Titulo Ate', devem ser iguais.	
	*/
	
	cPathPDF += IIF(SubStr(cPathPDF,Len(cPathPDF),1)!= '\','\','')	
	
	// Faz a copia do arquivo PDF para o Protheus Data
	// Cria pasta no servidor
	If ! ExistDir( "\BOLETOS_EMAIL\" + Alltrim(UsrRetName(__CUSERID)) )
		MakeDir( "\BOLETOS_EMAIL\" + Alltrim(UsrRetName(__CUSERID)) )
	EndIf
	
	// Apaga arquivo se tiver um com o mesmo nome
	If File("\BOLETOS_EMAIL\" + Alltrim(UsrRetName(__CUSERID))+"\"+cNomeArq)
		fErase("\BOLETOS_EMAIL\" + Alltrim(UsrRetName(__CUSERID))+"\"+cNomeArq)
	EndIf
		
	If ! CpyT2S(cPathPDF + cNomeArq, "\BOLETOS_EMAIL\" + Alltrim(UsrRetName(__CUSERID))+"\")
		MsgAlert("Ocorreu uma falha na cópia do arquivo para o servidor. O boleto não será enviado. Contate o suporte TOTVS.","Envio de Boletos")
		Return
	EndIf
	
	cAnexo := "\BOLETOS_EMAIL\" + Alltrim(UsrRetName(__CUSERID))+ "\" + cNomeArq	
	cAnxLogo := "\workflow\htm\hda.jpg"
								
	dbSelectArea("SE1")		
	For nI := 1 To Len(aRecBolEnv)	
		SE1->(dbGoTo(aRecBolEnv[nI]))
		If SE1->(RecNo()) == aRecBolEnv[nI]				
			If SA1->(FieldPos(cCpoMail)) > 0
				cEndMail := Alltrim(Posicione("SA1",1,xFilial("SA1") + SE1->(E1_CLIENTE + E1_LOJA),cCpoMail))	 // Alltrim(&("SA1->"+cCpoMailA2))						
			EndIf
						
			cRazSocial := Alltrim(Posicione("SA1",1,xFilial("SA1") + SE1->(E1_CLIENTE + E1_LOJA),"A1_NOME"))
			cNumNF := Alltrim(SE1->E1_NUM)
			cSerie := Alltrim(SE1->E1_PREFIXO)
			cPedido:= Alltrim(SE1->E1_PEDIDO)
			If ! Empty(SE1->E1_PARCELA)
				cParcelas += Alltrim(SE1->E1_PARCELA) + IIF(nI < Len(aRecBolEnv),"-","")
			ELse
				cParcelas := "1"
			EndIf	
						
			If ! Empty(SE1->E1_LOGMAIL)
				lContinua := MsgYesNo("O e-mail com o boleto do Título " +cNumNF+ " - Prefixo " +cSerie+ " - Parcela " + SE1->E1_PARCELA + " já foi enviado:"+CHR(13)+CHR(10)+;
				 Alltrim(SE1->E1_LOGMAIL)+CHR(13)+CHR(10)+;
				 "Deseja realizar o reenvio?","Reenviar E-mail?")				 
			EndIf
			
		EndIf
	Next nI
	
	If ! Empty(cEndMail)
	
		oProcess := TWFProcess():New( "ENVIA_BOLETO", "ENVIO DE BOLETO EMAIL" )
		oProcess:NewTask( "ENVIO BOLETO", "\workflow\htm\EnviaBoleto.htm" )		
		oProcess:cSubject := "HDA ILUMINACAO LED - Boleto NF: "+ cNumNF +"-" + cSerie
		oProcess:AttachFile(cAnexo)
		oProcess:AttachFile(cAnxLogo)
		oHtml := oProcess:oHTML
	
		oHtml:ValByName( "cNomeEmp" , cNomeEmp )
		oHtml:ValByName( "cEndEmp"  , cEndEmp )					
		oHtml:ValByName( "cCNPJEmp" , cCNPJEmp )
		oHtml:ValByName( "cIEEmp"   , cIEEmp )
		oHtml:ValByName( "cTelEmp"  , cTelEmp )
		
		//oHtml:ValByName( "RazSocial"    , cRazSocial    )
		oHtml:ValByName( "NumNF" , cNumNF )
		oHtml:ValByName( "NumPed" , cPedido )
		//oHtml:ValByName( "Serie", cSerie   )
		//oHtml:ValByName( "Parcelas"   , cParcelas   )	

		cEndMail += ";" + Alltrim(GetMv("FB_ENVBOLE"))
		
		//cEndMail := "bruno.fernando@totvs.com.br"	
				
		oProcess:cTo := cEndMail
		oProcess:Start()			
		//oProcess:Start("\workflow\copia_boleto_mail")
		OProcess:Free()
		oProcess:Finish()
		
		// Atualiza campos da SE1
		
		For nI := 1 To Len(aRecBolEnv)
			lEnviou := .T.	
			cMsgLog := "Boleto enviado por e-mail por " + Alltrim(UsrRetName(__CUSERID)) + ;
			           " para os e-mails: '"+ cEndMail +"' em " + DTOC(dDatabase) + " às " + Left(Time(),5)+ ";"+ CHR(13) + CHR(10) 
			SE1->(dbGoTo(aRecBolEnv[nI]))
			If SE1->(RecNo()) == aRecBolEnv[nI]	.and. SE1->(FieldPos("E1_LOGMAIL")) > 0	
				RecLock("SE1",.F.)
				SE1->E1_LOGMAIL := Alltrim(SE1->E1_LOGMAIL) + cMsgLog   
				MsUnlock()
			EndIf
		Next nI
	
	EndIf
			
	RestArea(aAreaSE1)
Return lEnviou

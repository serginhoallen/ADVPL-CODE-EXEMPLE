#include 'totvs.ch'

/*/{Protheus.doc} FB107FAT
Rotina pra envio de Workflow de reprovação de pedido de venda.
@type function
@author Bruno Silva
@since 08/12/2016
@version 1.0
@param cNumPed, character, Numero do pedido de venda
@param cStatus, character, Status para qual o pedido foi atualizado.
@param cJust, character, Código da justificativa de reprovação
@param cDescJustif, character, Descrição do Código da justificativa de reprovação
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB107FAT(cNumPed,cStatus,cJust,cDescJustif)
	Local cDescStatus := Alltrim(Posicione("SZ4",1,xFilial("SZ4")+ "1" + cStatus, "Z4_DESCRIC"))		
	Local oProcess	
	Local _aArea	:= GetArea()	
	Local cNomeEmp   
	Local cEndEmp 
	Local cCNPJEmp 
	Local cIEEmp 
	Local cTelEmp	
	Local cEndMail := ""
	Local NumPed 	
	Local RazSocial
	Local cCodCli
	Local cLojCli
	Local cStatus
	Local cMotRep
	Local aEmails := Separa(Alltrim(Posicione("SZ4",1,xFilial("SZ4")+ "1" + cStatus, "Z4_USERREP")),";",.F.)
		
	cNomeEmp := Alltrim(SM0->M0_NOMECOM) 
	cEndEmp  := Alltrim(SM0->M0_ENDENT) + " - " + Alltrim(SM0->M0_CIDENT) + "/" + Alltrim(SM0->M0_ESTENT)
	cCNPJEmp := Transform(Alltrim(SM0->M0_CGC) , "@R 99.999.999/9999-99")
	cIEEmp   := Alltrim(SM0->M0_INSC)
	cTelEmp  := Alltrim(SM0->M0_TEL)
	
	dbSelectArea("SC5")
	SC5->(dbSetOrder(1))
	SC5->(dbSeek(xFilial("SC5") + cNumPed))
		
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1") + SC5->(C5_CLIENTE + C5_LOJACLI)))
	
	NumPed := SC5->C5_NUM	
	RazSocial := Alltrim(SA1->A1_NOME)
	cCodCli   := Alltrim(SA1->A1_COD)
	cLojCli   := Alltrim(SA1->A1_LOJA)
	cStatus   := cDescStatus
	cMotRep   := cJust +" - "+ cDescJustif
		
	oProcess := TWFProcess():New( "REPROCACAO_PED", "NOTIFICACAO DE REPROVACAO" )
	oProcess:NewTask( "REPROVACAO PEDIDO VENDA", "\workflow\htm\PedReprov.htm" )		
	oProcess:cSubject := "HDA - Pedido de Venda "+ NumPed +" - " + cDescStatus
	oHtml := oProcess:oHTML

	oHtml:ValByName( "cNomeEmp" , cNomeEmp )
	oHtml:ValByName( "cEndEmp"  , cEndEmp )					
	oHtml:ValByName( "cCNPJEmp" , cCNPJEmp )
	oHtml:ValByName( "cIEEmp"   , cIEEmp )
	oHtml:ValByName( "cTelEmp"  , cTelEmp )
	
	oHtml:ValByName( "NumPed"    , NumPed    )
	oHtml:ValByName( "RazSocial" , RazSocial )
	oHtml:ValByName( "cCodCli"   , cCodCli   )	
	oHtml:ValByName( "cLojCli"   , cLojCli   )	
	oHtml:ValByName( "cStatus"   , cStatus   )	
	oHtml:ValByName( "cMotRep"   , cMotRep   )
	
	oHtml:ValByName( "cNomeUsr"   , Alltrim(UsrFullName(__CUSERID)))
	oHtml:ValByName( "cMailUsr"   , Lower(Alltrim(UsrRetMail(__CUSERID))))
	
	
	// Adiciono os cod de usuário dos Vendedor e do Gestor
	// para que eles também recebam o e-mail
	
	//-- DEFINIDO PELA HDA QUE GESTORES E REPRESENTANTES NÃO RECEBERÃO OS EMAILS - 16/12/16	
	//aAdd(aEmails, Posicione("SA3",1,xFilial("SA3")+SA1->A1_VEND,"A3_CODUSR"))
	//aAdd(aEmails, Posicione("SA3",1,xFilial("SA3")+SA1->A1_HVEND2,"A3_CODUSR"))	
	
	cEndMail := fRetEmail(aEmails) // Retorna os e-mail que receberão o WF
	//u_ShowArray(aEmails)
	//Alert(cEndMail)
	
	//cEndMail := "bruno.fernando@totvs.com.br"	
			
	oProcess:cTo := cEndMail
	oProcess:Start()
	OProcess:Free()
	oProcess:Finish()	

	RestArea( _aArea )
Return

/*/{Protheus.doc} fRetEmail
Rotina que recebe array com códigos de usuários, e retorna string com os e-mails separados por ;
@type function
@author Bruno Silva
@since 12/12/2016
@version 1.0
@param aEmails, array, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fRetEmail(aEmails)
	Local cEmails := ""
	Local nI 
	
	For nI := 1 To Len(aEmails)
		If ! Empty(aEmails[nI])
			cEmails += UsrRetMail(aEmails[nI]) +";"
		EndIf	
	Next nI
	
Return cEmails




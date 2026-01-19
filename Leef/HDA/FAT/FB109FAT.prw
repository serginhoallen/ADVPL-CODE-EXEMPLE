#include 'totvs.ch'


/*/{Protheus.doc} FB109FAT
Envia email ao representando do pedido de venda avisando sobre alteração da data de saída.
@type function
@author Bruno Silva
@since 03/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function FB109FAT()	
	Local oProcess  := nil	
	Local oHtml := nil
	Local _aArea	:= GetArea()	
	Local cNomeEmp   
	Local cEndEmp 
	Local cCNPJEmp 
	Local cIEEmp 
	Local cTelEmp	
	Local cEndMail := ""
	Local cNumPed 	
	Local RazSocial
	Local cCodCli
	Local cLojCli
	Local cNomGes := ""
	Local cDtSaida := ""
	Local cDtProd := ""
	
	//SC5->(dbSetOrder(1))
	//SC5->(dbSeek(xFilial("SC5") + "000422"))
	
	cNomGes := Alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND2,"A3_NOME"))
	cDtSaida := DTOC(SC5->C5_FECENT)
	cDtProd := DTOC(SC5->C5_HDTLIBP)
		
	// Adiciona e-mail do Representante
	cEndMail := Alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND2,"A3_EMAIL")) + ';'
	If cEndMail $ Alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND1,"A3_EMAIL"))
		cEndMail += Alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND1,"A3_EMAIL")) + ';'
	EndIf	
	cEndMail += Alltrim(GetMV("FB_COPDTSA"))
	//cEndMail := 'ketelen@leef.com.br'
	//Alert("Está enviando e-mail para "+ cEndMail)
	If ! Empty(cEndMail)	
		cNomeEmp := Alltrim(SM0->M0_NOMECOM) 
		cEndEmp  := Alltrim(SM0->M0_ENDENT) + " - " + Alltrim(SM0->M0_CIDENT) + "/" + Alltrim(SM0->M0_ESTENT)
		cCNPJEmp := Transform(Alltrim(SM0->M0_CGC) , "@R 99.999.999/9999-99")
		cIEEmp   := Alltrim(SM0->M0_INSC)
		cTelEmp  := Alltrim(SM0->M0_TEL)
			
		dbSelectArea("SA1")
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial("SA1") + SC5->(C5_CLIENTE + C5_LOJACLI)))
		
		cNumPed := SC5->C5_NUM	
		RazSocial := Alltrim(SA1->A1_NOME)
		cCodCli   := Alltrim(SA1->A1_COD)
		cLojCli   := Alltrim(SA1->A1_LOJA)		
			
		oProcess:= TWFProcess():New( "ALTERACAO_PED", "NOTIFICACAO DE ALTERACAO" )
		oProcess:NewTask( "ALTERACAO_PEDVEN", "\workflow\htm\PedDtSai.htm" )		
		oProcess:cSubject := "HDA - Pedido de Venda "+ cNumPed + " Aprovado para Produção"
		oHtml   := oProcess:oHTML
		
		//oHtml:ValByName( "cNomeEmp" , cNomeEmp )
		oHtml:ValByName( "cEndEmp"  , cEndEmp  )
		oHtml:ValByName( "cCNPJEmp" , cCNPJEmp )
		oHtml:ValByName( "cIEEmp"   , cIEEmp   )
		oHtml:ValByName( "cTelEmp"  , cTelEmp  )
		
		oHtml:ValByName( "cNumPed"    , cNumPed  )
		oHtml:ValByName( "RazSocial" , RazSocial )
		//oHtml:ValByName( "cCodCli"   , cCodCli   )
		//oHtml:ValByName( "cLojCli"   , cLojCli   )
		
		//oHtml:ValByName( "DtProd" , cDtProd   )
		oHtml:ValByName( "DtSaida" , cDtSaida   )
		
		//cEndMail := "bruno.fernando@totvs.com.br"	
				
		oProcess:cTo := cEndMail
		oProcess:Start("\workflow\copia_ped_ven_Prod")
		Sleep(500)
		oProcess:Free()
		oProcess:Finish()	
	EndIf	

	RestArea( _aArea )
Return

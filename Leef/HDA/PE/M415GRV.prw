#Include 'Protheus.ch'

/*/{Protheus.doc} M415GRV
Ponto de entrada para determinar o status do ORÇAMENTO analisando os itens.
@type function
@author Everson da Costa Almeida
@since 26/08/2016
@version 1.0
@return nil, Nulo
/*/
User Function M415GRV()
	Local aArea := GetArea()
	Local cNumero := SCJ->CJ_NUM
	Local cStatus := "1" // 1=Liberado 2=BLoqueado 3=Recusado 4=Aprovado
	Local lSair :=  .F.
	Local n
	
	dbSelectArea( "SCK" )
	SCK->( dbSetOrder( 1 ) )
	
	If SCK->( MsSeek( xFilial( "SCK" ) + cNumero ) )
		While !SCK->(EOF()) .AND. SCK->(CK_FILIAL + CK_NUM) == xFilial( "SCK" ) + cNumero .And. !lSair	
		
			// Se o item estiver Recusado, grava "Recusado" no cabecalho e sai da rotina
			If SCK->CK_XSTATUS == "3" 
				cStatus := SCK->CK_XSTATUS
				RecLock("SCJ", .F.)	
				SCJ->CJ_XSTATU := cStatus	
				SCJ->( MsUnlock() )
				lSair := .T.
			ElseIf SCK->CK_XSTATUS == "2"
				cStatus := SCK->CK_XSTATUS
				RecLock("SCJ", .F.)	
				SCJ->CJ_XSTATU := cStatus	
				SCJ->( MsUnlock() )
			ElseIf SCK->CK_XSTATUS == "4" .And. ! cStatus $ "2,3" // Aprovado
				cStatus := SCK->CK_XSTATUS
				RecLock("SCJ", .F.)	
				SCJ->CJ_XSTATU := cStatus	
				SCJ->(MsUnlock())
			ElseIf SCK->CK_XSTATUS == "1" .And. cStatus == "1" // Liberado
				cStatus := SCK->CK_XSTATUS
				RecLock("SCJ", .F.)	
				SCJ->CJ_XSTATU := cStatus	
				SCJ->(MsUnlock())	
			EndIf	 
				
			SCK->(dbSkip())
		End			
	Endif	
	/*
	RecLock("SCJ", .F.)	
		SCJ->CJ_XSTATU := cStatus	
	SCJ->( MsUnlock() )
	*/			
	
	RestArea( aArea )

Return


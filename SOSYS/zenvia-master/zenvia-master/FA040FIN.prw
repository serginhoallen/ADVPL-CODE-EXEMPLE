#INCLUDE "TOTVS.CH" 
#DEFINE ALTERACAO  .F.

User Function FA040FIN()
Local cFormaRec := "9"

    QOut( "------>>> FA040FIM" )
    QOut( "------>>> " + POSICIONE( "SZ1", 1, xFilial("SZ1") + SE1->( E1_ZENCTRO + E1_CLIENTE ), "SZ1->Z1_FORMPAG" ) )

	// Luciano Souza - 18/04/17 - 20:25	
	// Titulos pre-pago via Ws são inseridos de forma manual usando o ExecAuto FINA040
	If AllTrim( SE1->E1_ORIGEM ) == "FINA040"

		SZ1->( dbSelectArea("SZ1")	)
		SZ1->( dbSetOrder(1) )
		If SZ1->( dbSeek( SZ1->( xFilial("SZ1") + SE1->E1_ZENCTRO + SE1->E1_CLIENTE ) ) )
			cFormaRec := SZ1->Z1_FORMPAG
		Endif
		
		// SE1->E1_ZENFMRC := POSICIONE( "SZ1", 1, xFilial("SZ1") + SE1->( E1_ZENCTRO + E1_CLIENTE ), "SZ1->Z1_FORMPAG" )	    
		SE1->( RecLock("SE1", ALTERACAO ) )
		SE1->E1_ZENFMRC := cFormaRec	
		SE1->( MsUnlock() )
	
	Endif

/*

	RecMoeda(m->e1_emissao,m->e1_moeda)
	ConvMoeda( E1_EMISSAO, E1_VENCTO, Moeda( E1_VALOR, 2, "R" ), AllTrim(STR(nMoeda)) ) 
	
	// Moeda()

    // Apenas lembrar dos outros  Gatilhos que tem no E1_MOEDA, E1_TSMOEDA e E1_VALOR
    
    // E quando não tiver sido atualizado a moeda na data de emissao ?
    
    // Somente para titulos vindo da integração - E1_ZENIMP = "S"  .and.  E1_ZEMNINCL = "I" 
    

     se (nao existe PV && TIPO=BOL)
        
     	se for http - como fica
     	vou usar o artefato ja disponivel pra criar o pdf do boleto (impprimir)
   	
     	vaer com Jefo mesmo a liberação deste artefato
     
     fimse                           
    



*/

	
Return 


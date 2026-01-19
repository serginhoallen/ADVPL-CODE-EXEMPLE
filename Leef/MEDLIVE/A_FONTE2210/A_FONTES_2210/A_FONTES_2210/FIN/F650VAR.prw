#INCLUDE "PROTHEUS.CH"

User Function F650VAR()
	
	/*Local lNewIndice := FaVerInd()  //Verifica a existencia dos indices de IDCNAB sem filial
	Local cChave
	Local lAchouTit
	
	Local nPos := 0
	
	Local nValEmis := GetNewPar("MV_ZVLRCBR", 0)
	
	Local aAreaSE1 := SE1->( GetArea() )
	Local aAreaSE2 := SE2->( GetArea() )
	Local aAreaSA1 := SA1->( GetArea() )
	
	If lNewIndice .and. !Empty(xFilial(IIF(mv_par07==1,"SE1","SE2")))
		//Busca por IDCNAB sem filial no indice
		dbSelectArea(IIF(mv_par07==1,"SE1","SE2"))
		dbSetOrder(IIF(mv_par07==1,19,13))
		cChave := Substr(cNumTit,1,10)
	Else		
		//Busca por IDCNAB com filial no indice
		dbSelectArea(IIF(mv_par07==1,"SE1","SE2"))
		dbSetOrder(IIF(mv_par07==1,16,11))
		cChave := xFilial(IIF(mv_par07==1,"SE1","SE2"))+Substr(cNumTit,1,10)
	Endif

	lAchouTit := .F.
	
	// Busca pelo IdCnab
	
	If !Empty(cNumTit) .And. MsSeek(cChave)
		
		lAchouTit := .T.
		nPos   	  := 1
		
	Endif
	
	If nPos == 1 .And. mv_par07==1
		
		//dbSelectArea("SA1")
		//SA1->( dbSetOrder(1) )
		//If SA1->( dbSeek(xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA) )
			
			//If SA1->( FieldPos("A1_ZCBREMS") ) > 0 .And. SA1->A1_ZCBREMS
			If SE1->E1_ZTITTAR
					
				nDespes += SE1->E1_ACRESC
				nValrec -= SE1->E1_ACRESC
				
			EndIf
			
		//EndIf
		
	EndIf
	
	RestArea(aAreaSA1)
	RestArea(aAreaSE1)
	RestArea(aAreaSE2)*/
	
Return

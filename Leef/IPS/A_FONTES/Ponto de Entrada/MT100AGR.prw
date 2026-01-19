#INCLUDE 'RWMAKE.CH'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MT100AGR ºAutor  ³ Fernando Mazzarolo º Data ³  23/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apos a Inclusao da NF Entrada                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS|COLETA                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MT100AGR()

	Local aArea := GetArea()
	Local aAreaSF3 := SF3->( GetArea() )

	Local cNF    := SD1->D1_SERIE + SD1->D1_DOC 

	If !INCLUI  .And. !ALTERA // Se nao eh Inclusao nem Alteracao, entao eh exclusao.
	
		//verifica o NUmero da Coleta no Registro Deletado
	    cQuery := "SELECT R_E_C_N_O_ ZF5_RECNO "
		cQuery += "FROM " + RetSQLName("ZF5") 
		cQuery += "     WHERE  ZF5_NFDECE = '" + cNf + "'"
		cQuery += "       AND D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)                       
		While !EOF() 
		
			DbSelectArea("ZF5") 
			DbGoto( TB2->ZF5_RECNO )
				           
			RecLock("ZF5",.f.)
			ZF5->ZF5_NFDECE := Space( Len( cNF ) ) 
			MsUnlock()
                 
			DbSelectArea("TB2")
			DbSkip()		
		EndDo
		TB2->( DbCloseArea() )         
		
		If SF1->F1_Tipo == "C"
		     
			//verifica se esta vinculado a NF Saida
		    cQuery := "SELECT R_E_C_N_O_ SF2_RECNO "
			cQuery += "FROM " + RetSQLName("SF2") 
			cQuery += "     WHERE F2_HAWB = '" + SF1->F1_SERIE + SF1->F1_DOC + "'"
			cQuery += "       AND D_E_L_E_T_ <> '*' " 
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)                       
			While !EOF() 
			
				DbSelectArea("SF2") 
				DbGoto( TB2->SF2_RECNO )
					           
				RecLock("SF2",.f.)
				SF2->F2_HAWB := Space( 15 )
				MsUnlock()
	                 
				DbSelectArea("TB2")
				DbSkip()		
			EndDo
			TB2->( DbCloseArea() )         
		
		EndIf
		
		
	ElseIf SF1->F1_Tipo == "C" .And. Inclui  .And. FunName() == "MATA103" //Inclusao NF tipo frete
	
	
		IF MsgYesNo( "Deseja vincular esta NF de tipo Frete as NF de Saida ? ")
		
		
			U_IPSF650( SF1->F1_DOC , SF1->F1_SERIE ) //vincula nf frete com  a NF SAida
		      
			DbSelectArea("SF3")
			DbSetOrder(5) // F3_FILIAL + F3_SERIE + F3_NFISCAL + F3_CLIEFOR + F3_LOJA + F3_IDENTFT
			If DbSeek(xFilial("SF3") + SF1->F1_SERIE + SF1->F1_DOC + SF1->F1_FORNECE + SF1->F1_LOJA )

				RecLock("SF3",.f.)
				SF3->F3_OBSERV := Space(Len(SF3->F3_OBSERV))
				MsUnLock()
			EndIf        
		EndIf
	EndIf
       
	RestArea(aAreaSF3)
	RestArea(aArea)
	    
Return .t.


User Function A020DELE()
             
	
 	Local lExecuta := .T.
    Local aArea := GetArea()   
 
 	
	cQuery := "SELECT ZF6_CNPJ , ZF6_CODFOR  " 
	cQuery += "FROM " + RetSqlName("ZF6") + " ZF6 " 
	cQuery += "WHERE ZF6_FILIAL   = '" + xFilial("ZF6") + "' "        
	cQuery += "  AND ZF6_CODFOR   = '" + SA2->A2_COD    + "' " 
	cQuery += "  AND ZF6_CNPJ     = '" + SA2->A2_CGC    + "' " 
	cQuery += "  AND ZF6.D_E_L_E_T_   = ' ' "                
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01",.F.,.T.)
	DbSelectArea("TRB01")
	If !Eof() 

		If !Empty( TRB01->ZF6_CODFOR )
		
			lExecuta := .f.
			Alert( "Este fornecedor nao pode ser excluido pois ja possui certificados de coleta registrado! Verifique! " )
			
        EndIf
	EndIf
	TRB01->( DbCloseArea() )
	
 	
 	DbSelectArea("SA2")
 	         
 	             
 	RestArea(aArea)
 
Return(lExecuta)
#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

User Function VERNOTAS()
		Local cDeData:='20190117'

		IIF( Select('TMPSF2')  !=0, TMPSF2->(DbCLoseArea()  ), ) 
		cQuery := " SELECT D2_DOC, F2_DOC, D2_PEDIDO FROM SD2010 D2 " 
		cQuery += " INNER JOIN SF2010 F2 ON D2_DOC=F2_DOC AND F2_SERIE=D2_SERIE AND D2_FILIAL=F2_FILIAL "
		cQuery += " WHERE " 
		cQuery += " F2_EMISSAO > '"+cDeData+"' "
		cQuery += " AND F2_NFELETR<>'' "
		cQuery += " AND D2_PEDIDO NOT IN (SELECT ZZ_PEDIDO FROM SZZ010 ZZ WHERE ZZ.D_E_L_E_T_<>'*') "
		cQuery += " AND D2.D_E_L_E_T_ <>'*' "
		cQuery += " AND F2.D_E_L_E_T_ <>'*' " 
		cQuery += " GROUP BY D2_DOC, F2_DOC, D2_PEDIDO "
		cQuery += " ORDER BY D2_PEDIDO "
		
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSF2", .T., .T. )        
        
		While TMPSF2->(!EOF())
	   		dbselectarea("SZZ")
			dbsetorder(1)
			If !DbSeek(xFilial("SZZ") + TMPSF2->D2_PEDIDO)
				RecLock("SZZ",.T.)
					SZZ->ZZ_FILIAL  := xFilial("SZZ")
					SZZ->ZZ_PEDIDO  := TMPSF2->D2_PEDIDO
					SZZ->ZZ_STATUS  := "PENDENTE"
					SZZ->ZZ_DATAHR  := strtran(DTOC(date()),"/","-")+" "+time()
				MsUnLock()
			EndIf
			TMPSF2->(dbskip())
		EndDo
Return			 
#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

User Function GERAARQUIS()
		Local cDeData:='20190117'
		Local cNota:=''
		Local cXml:=''
		Local cBoleto:=''        

		IIF( Select('GERAARQ')  !=0, GERAARQ->(DbCLoseArea()  ), ) 
		cQuery := " SELECT D2_DOC, F2_DOC, F2_SERIE, D2_PEDIDO, ZZ_LINKNOT, ZZ_LINKXML, ZZ_LINKBOL, F2_ZENCHVU FROM SD2010 D2 " 
		cQuery += " INNER JOIN SF2010 F2 ON D2_DOC=F2_DOC AND F2_SERIE=D2_SERIE AND D2_FILIAL=F2_FILIAL "
		cQuery += " INNER JOIN SZZ010 ZZ ON ZZ_PEDIDO=D2_PEDIDO AND ZZ_STATUS='PENDENTE' "
		cQuery += " WHERE " 
		cQuery += " F2_EMISSAO > '"+cDeData+"' "
		cQuery += " AND F2_NFELETR<>'' "
		cQuery += " AND D2.D_E_L_E_T_<>'*' "
		cQuery += " AND F2.D_E_L_E_T_<>'*' "
		cQuery += " AND ZZ.D_E_L_E_T_<>'*' "
		cQuery += " GROUP BY D2_DOC, F2_DOC, F2_SERIE, D2_PEDIDO, ZZ_LINKNOT, ZZ_LINKXML, ZZ_LINKBOL, F2_ZENCHVU "
		cQuery += " ORDER BY D2_PEDIDO " 
		 
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "GERAARQ", .T., .T. )        
        
		While GERAARQ->(!EOF())
	   		dbselectarea("SZZ")
			dbsetorder(1)
			If DbSeek(xFilial("SZZ") + GERAARQ->D2_PEDIDO)
				RecLock("SZZ",.F.)
					SZZ->ZZ_STATUS  := "PROCESSANDO"
					SZZ->ZZ_DATAHR  := strtran(DTOC(date()),"/","-")+" "+time()
				MsUnLock()
			Else
				RecLock("SZZ",.T.)
					SZZ->ZZ_FILIAL  := xFilial("SZZ")
					SZZ->ZZ_PEDIDO  := GERAARQ->D2_PEDIDO
					SZZ->ZZ_STATUS  := "PROCESSANDO"
					SZZ->ZZ_DATAHR  := strtran(DTOC(date()),"/","-")+" "+time()
				MsUnLock()
			EndIf	
			
			If Empty(GERAARQ->ZZ_LINKNOT)
				cNota:= U_AMATR968(GERAARQ->F2_DOC, GERAARQ->F2_SERIE, .T.)+".pdf"
			EndIf
			
			If Empty(GERAARQ->ZZ_LINKBOL)
				//(lBord, cNumNota, cNumSerie, cPorOnde, cParcelas)
				cBoleto:=U_SANTANDER(.T., GERAARQ->F2_DOC, GERAARQ->F2_SERIE, GERAARQ->F2_ZENCHVU)+".pdf"
			EndIf
			
			If Empty(GERAARQ->ZZ_LINKXML)
				cXml:=U_GERAXMLNFSE(GERAARQ->F2_DOC, GERAARQ->F2_SERIE, .T.)+".xml"
			EndIf
			  
			dbselectarea("SC5")
			dbsetorder(1)
			DbSeek(xFilial("SC5") + GERAARQ->D2_PEDIDO)
			
			RecLock("SC5",.F.)
				SC5->C5_LINKNOT  := cNota
				SC5->C5_LINKBOL  := cBoleto
				SC5->C5_LINKXML  := cXml
			MsUnLock()  
			
			dbselectarea("SZZ")
			dbsetorder(1)
			If DbSeek(xFilial("SZZ") + GERAARQ->D2_PEDIDO)
				RecLock("SZZ",.F.)
					SZZ->ZZ_LINKNOT  := cNota
					SZZ->ZZ_LINKBOL  := cBoleto
					SZZ->ZZ_LINKXML  := cXml
					SZZ->ZZ_STATUS  := "GERADO"
					SZZ->ZZ_DATAHR  := strtran(DTOC(date()),"/","-")+" "+time()
				MsUnLock()
			Else
				RecLock("SZZ",.T.)
					SZZ->ZZ_FILIAL  := xFilial("SZZ")
					SZZ->ZZ_PEDIDO  := GERAARQ->D2_PEDIDO
					SZZ->ZZ_STATUS  := "GERADO"
					SZZ->ZZ_DATAHR  := strtran(DTOC(date()),"/","-")+" "+time()
				MsUnLock()					
			EndIf
			GERAARQ->(dbskip())	
		EndDo
		

Return		
		
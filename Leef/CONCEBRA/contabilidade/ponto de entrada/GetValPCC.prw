#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GETVALPCC ºAutor  ³Carlos Galimberti   º Data ³  08/25/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Fonte para calcular valor para contabilizacao das baixas   º±±
±±º          ³ contas a pagar LPs 530 e 532                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GetValPCC(cChave)
aArea := GetArea()
nRet := 0                      

if ("FINA750"  $ FUNNAME())
	if mv_par04 == 1
		MsgAlert("Contabilizacao On line esta ativada, por favor desative a contabilizacao On Line no F12.","Erro parametrizacao (GetValPCC)")
	endif
	return 'Erro valor para lançamento padrao!!!'
endif

IF ( ALLTRIM(SE5->E5_TIPODOC) $ "VL" .AND. (!SE5->E5_MOTBX $ "PCC/FAT/CEC") .AND. SE5->E5_TIPO # "NDF/TX ") .and. ! ("GPEM650" $ FUNNAME() ) 
	
	
	    cStmt := "SELECT SUM(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL) ACM_PCC "
	    cStmt += " FROM " + RetSQLName("SE5")+ " SE5, " +  RetSQLName("SE2") + " SE2 "
	    cStmt += "  WHERE E5_FILIAL + E5_PREFIXO + E5_NUMERO + E5_PARCELA + E5_TIPO + E5_CLIFOR + E5_LOJA = '" + cChave + "' " 
	    cStmt += "    AND E5_PREFIXO = E2_PREFIXO "
	    cStmt += "    AND E5_NUMERO = E2_NUM "
	    cStmt += "    AND E5_PARCELA = E2_PARCELA "
	    cStmt += "    AND E5_TIPO = E2_TIPO "
	    cStmt += "    AND E5_CLIFOR = E2_FORNECE "
	    cStmt += "    AND E5_LOJA = E2_LOJA "
	    cStmt += "    AND E5_SITUACA <> 'C' "
	    cStmt += "    AND E5_TIPODOC IN ('VL','BA') " 
	    cStmt += "    AND E5_MOTBX IN ('PCC','DEB','NOR') "
	    cStmt += "   AND E5_DATA LIKE '" + left(dtos(mv_par04),6) + "%' "
	    cStmt += "    AND SE2.D_E_L_E_T_ = ' ' "
	    cStmt += "    AND SE5.D_E_L_E_T_ = ' ' "
	    
		/*cStmt := "SELECT E2_VRETPIS + E2_VRETCOF + E2_VRETCSL ACM_PCC"
		cStmt += " FROM " + RetSQLName("SE2")
		cStmt += " WHERE E2_FILIAL + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE+ E2_LOJA = '" + cChave + "' AND D_E_L_E_T_ = ' ' "*/
		cStmt :=  ChangeQuery(cStmt)
		
		//MSGINFO(cStmt)
		if Select("TRBPCC") <>  0
			TRBPCC->( DBCloseArea())
		endif
		
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cStmt), "TRBPCC", .F., .T.)
		TCSetField("TRBPCC", "ACM_PCC", "N",12,2)
		
		nRet := SE5->E5_VALOR-SE5->E5_VLMULTA-SE5->E5_VLJUROS+SE5->E5_VLDESCO+ TRBPCC->ACM_PCC
		TRBPCC->( DBCloseArea() )
endif            
RestArea( aArea )
Return nRet

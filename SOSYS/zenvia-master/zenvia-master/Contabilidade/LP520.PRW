#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"


user function Lp520 (cLp, cSeq)

Local nValor := 0
Local nRet :=0 
Local cSql := ""
Local nPorcent := 0
Default cLp := ' '

	nPorcent := round(SE5->E5_VLMOED2/SE1->E1_VALOR,2)
 	if cSeq $ '019#020'
 
 		cSql := "SELECT SUM (E5_VALOR ) as valor FROM "+RETSQLNAME('SE5')+" "
    	cSql +=" WHERE  E5_NUMERO = '"+SE1->E1_NUM+"' "
    	cSql +=" AND E5_PARCELA  = '"+SE1->E1_PARCELA+"' "
    	cSql +=" AND E5_TIPO  = '"+SE1->E1_TIPO+"' "
    	cSql +=" AND E5_PREFIXO = '"+SE1->E1_PREFIXO+"' "
    	cSql +=" AND E5_TIPODOC   = 'VM' "
    	cSql+=" AND D_E_L_E_T_=' '  "
    
    elseif cSeq == '021'
    
 		cSql := "SELECT SUM (E5_VALOR ) as valor FROM "+RETSQLNAME('SE5')+" "
    	cSql +=" WHERE  E5_NUMERO = '"+SE1->E1_NUM+"' "
    	cSql +=" AND E5_PARCELA  = '"+SE1->E1_PARCELA+"' "
    	cSql +=" AND E5_TIPO  = '"+SE1->E1_TIPO+"' "
    	cSql +=" AND E5_PREFIXO = '"+SE1->E1_PREFIXO+"' "
    	cSql +=" AND E5_TIPODOC   = 'VM' "
		if SE1->E1_TIPO <> "RA "
    		cSql +=" AND E5_VALOR   < 0 "
		else
			cSql +=" AND E5_VALOR   > 0 "
		endif
    	cSql +=" AND D_E_L_E_T_=' '  "
   
    elseif cSeq == '022'
    	
    	cSql := "SELECT SUM (E5_VALOR ) as valor FROM "+RETSQLNAME('SE5')+" "
    	cSql +=" WHERE  E5_NUMERO = '"+SE1->E1_NUM+"' "
    	cSql +=" AND E5_PARCELA  = '"+SE1->E1_PARCELA+"' "
		cSql +=" AND E5_TIPO  = '"+SE1->E1_TIPO+"' "
    	cSql +=" AND E5_PREFIXO = '"+SE1->E1_PREFIXO+"' "
    	cSql +=" AND E5_TIPODOC   = 'VM' "
		if SE1->E1_TIPO <> "RA "
    		cSql +=" AND E5_VALOR > 0 "
		else 
			cSql +=" AND E5_VALOR < 0 "
		endif
    	cSql +=" AND D_E_L_E_T_=' '  "
    	
	elseif cSeq == '015' .or. cSeq == '017' .or. ( cSeq == '018' .and. SE1->E1_PREFIXO <> 'MKM')
		
		IF SE1->E1_MOEDA <> 1 
			cSql :=" SELECT isnull( "
			cSql +=" (SELECT isnull(SUM(E5_VALOR),0) *"+CValToChar(nPorcent)+" "
			cSql +=" FROM "+RETSQLNAME('SE5')+" AS E5C "
    		cSql +=" WHERE  E5_NUMERO = '"+SE1->E1_NUM+"' "
    		cSql +=" AND E5_PARCELA  = '"+SE1->E1_PARCELA+"' "
    		cSql +=" AND E5_TIPO  = '"+SE1->E1_TIPO+"' "
    		cSql +=" AND E5_PREFIXO = '"+SE1->E1_PREFIXO+"' "
			cSql +=" AND E5_CLIFOR = '"+SE1->E1_CLIENTE+"' "
    		cSql +=" AND E5_TIPODOC  = 'VM' "
			cSql +=" AND E5C.D_E_L_E_T_=' ' ) "
			cSql +=" + "
			cSql +=" (SELECT TOP 1(E5_VALOR) " 
			cSql +=" FROM "+RETSQLNAME('SE5')+" AS E5C " 
 			cSql +=" WHERE E5_NUMERO = '"+SE1->E1_NUM+"' "
			cSql +=" AND E5_PARCELA  = '"+SE1->E1_PARCELA+"' "
    		cSql +=" AND E5_TIPO  = '"+SE1->E1_TIPO+"' "
    		cSql +=" AND E5_PREFIXO = '"+SE1->E1_PREFIXO+"' "
			cSql +=" AND E5_CLIFOR = '"+SE1->E1_CLIENTE+"' "
    		cSql +=" AND E5_TIPODOC IN ('CM') "
			cSql +=" AND E5_SITUACA = ' ' "
			cSql +=" AND E5C.D_E_L_E_T_=' ' ORDER BY E5C.R_E_C_N_O_ DESC),0) as valor "
		endif

    endif

    If Len(cSql) > 0
    	if select ('TMP1') > 0
        	TMP1->(DbcloseArea())
    	endif
    	//TCQUERY cSql ALIAS TMP1 NEW
		
        DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "TMP1", .T., .T. )
		DbSelectArea("TMP1")

		if !TMP1->(eof())
			IF cSeq == '015' .or. cSeq == '017'  
        		nValor := TMP1->valor
				If SE1->E1_TIPO == "RA "
					IF nValor < 0 .and. cSeq =='017
						nValor := 0
					elseif  nvalor > 0 .and. cSeq =='015'
						nValor:= 0
					ENDIF
				else 
					If nValor > 0 .and. cSeq =='017' 
						nValor := 0
					elseif nvalor < 0 .and. cSeq =='015'
						nValor:= 0
					ENDIF
				endif
			elseif cSeq =='018'
				If (SE5->E5_MOTBX  == "BRA" ) //.or. SE5->E5_MOTBX == "PD2")
					nValor := 0
				else
					nValor := TMP1->valor - SE5->E5_VALOR - SE5->E5_VLDESCO + SE5->E5_VLJUROS + SE5->E5_VLMULTA
				endif
			else
				nValor := TMP1->valor * nPorcent
			endif
				
        	TMP1->(DbcloseArea())
    	endif

		
	endif
		
    
    if cLp == '520' .and. cSeq == '019' 
		if SE1->E1_TIPO == "RA "
			if nValor < 0
				nRet := abs(nValor)
			endif
		else 
			if nValor > 0
        		nRet := abs(nValor)
			endif
		endif
    elseif cLp == '520' .and. cSeq == '020' 
		if SE1->E1_TIPO == "RA "
			if nValor > 0
				nRet := abs(nValor)
			endif
		else 
			if nValor < 0
        		nRet := abs(nValor)
			endif
		endif
    elseif cSeq == '021'
        nRet := abs(nValor)
    elseif  cSeq == '022'
        nRet := nValor 
	elseif cLp = '520' .and. (cSeq == '015' .or. cSeq == '017' .or. cSeq == '018')
		nRet := nValor 
	elseif cSeq == '005' 
			
    endif
            

return ABS(nRet)

User Function OM320GRV

  /*
      
Local  aPar := PARAMIXB
Local _cQuery := ""
Local _cStatus := ""
                                                    
_cQuery += "select F2_DOC,  F2_CARGA, F2_CANHOTO 
_cQuery += " from "+ RetSqlName("SF2")+ " SF2"
_cQuery += " where SF2.F2_CANHOTO <> ' ' "
_cQuery += " and SF2.F2_CARGA = '"+DAK->DAK_COD+"'  "
_cQuery += " and SF2.F2_CANHOTO <> '1'  "
_cQuery += " and SF2.D_E_L_E_T_ = ' '  "
                      
aFaltaCan = U_Qry2Array(_cQuery)

if Len(aFaltaCan) > 0
	_cStatus := '2'
Endif
     
Reclock("DAK", .F.)
  
  DAK->DAK_SITCAN := _cStatus      

MsUnlock()
*/
                                 

Return
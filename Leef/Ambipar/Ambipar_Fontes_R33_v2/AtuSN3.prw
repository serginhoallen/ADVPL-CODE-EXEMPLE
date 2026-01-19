#Include 'Protheus.ch'

User Function AtuSN3()

Local cTmp    := GetNextAlias()
Local cQuery  := ""
Local xValor  := ""
Local cCampo  := ""
Local nCntFor := 0

If !MsgYesNo('Confirma Atualização da tabela SN3?')
	Return
EndIf	

cQuery := "SELECT * FROM SN31 A"
cQuery += " WHERE A.D_E_L_E_T_ = ' '"
cQuery += "   AND NOT EXISTS ( SELECT 1 FROM SN3000 B"
cQuery += "                     WHERE B.N3_FILIAL  = A.N3_FILIAL"
cQuery += "            			    AND B.N3_CBASE   = A.N3_CBASE "
cQuery += "      					    AND B.N3_ITEM    = A.N3_ITEM  " 
cQuery += "      					    AND B.D_E_L_E_T_ = ' ' )      "
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
While (cTmp)->(!Eof())
	dbSelectArea('SN3') 
	RecLock('SN3',.T.)
	For nCntFor := 1 To FCount() 
		If (cTmp)->(FieldName( nCntFor )) == 'D_E_L_E_T_' .Or. ;
		   (cTmp)->(FieldName( nCntFor )) == 'R_E_C_N_O_' .Or. ;
		   (cTmp)->(FieldName( nCntFor )) == 'R_E_C_D_E_L_' 
		   (cTmp)->(dbSkip())
		   Loop
		EndIf
		cCampo := (cTmp)->(Field(nCntFor))
		xValor := (cTmp)->(&cCampo) 		   
		FieldPut( nCntFor, xValor )
	Next nCntFor     
	MsUnLock()
	(cTmp)->(dbSkip())
EndDo

(cTmp)->(dbCloseArea())
dbSelectArea('SN3')

Return

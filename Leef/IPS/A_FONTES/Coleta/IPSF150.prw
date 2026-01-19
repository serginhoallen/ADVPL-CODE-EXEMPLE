#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ IPSF150  ³ Autor ³ Jeferson Dambros      ³ Data ³ Nov/2013 ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Schedule Disque coleta                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_IPSF150()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico IPS                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function IPSF150(aParam)

	Local cQuery	:= "" 
	Local cUpdate	:= ""
	Local dDataCert	:= CToD("//")	
	Local aTexto	:= {}
	Local lAuto		:= ( ValType(aParam) = "A" )


	If lAuto                            
		RpcClearEnv()
		RpcSetEnv(aParam[1],aParam[2],,,,"IPSF150",{"ZZL"} )
		SetModulo("SIGACOM","COM")
	EndIf
	
	cQuery := " SELECT	ZZL_COLETA,"
	cQuery += "			ZZL_CODMOT," 
	cQuery += "			ZZL_LOJMOT," 
	cQuery += " 		ZZL_PLACA,"
	cQuery += "			ZZL_CNPJ,"  
	cQuery += " 		ZZL_FORNEC," 
	cQuery += " 		ZZL_LOJFOR,"
	cQuery += " 		ZZL_DATA,"
	cQuery += " 		DA3_IDAUTR" 
	cQuery += " FROM 		" + RetSQLName("ZZL") 		+ " ZZL"
	cQuery += " INNER JOIN	" + RetSQLName("DA3") 		+ " DA3"  
	cQuery += " 		ON	DA3_FILIAL	= '" + xFilial("DA3")	+ "'"
	cQuery += " 		AND	DA3_PLACA 	= ZZL_PLACA"				
	cQuery += " WHERE	ZZL_FILIAL = '" + xFilial("ZZL")	+ "'"	 
	cQuery += " 	AND	ZZL_STATUS = '2'" //2=Em Andamento
	cQuery += " 	AND	ZZL.D_E_L_E_T_ <> '*'"
	cQuery += " 	AND	DA3.D_E_L_E_T_ <> '*'"
	cQuery += " ORDER BY ZZL_DATA"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "COLETA", .F., .T.)
	
	TCSetField("COLETA","ZZL_DATA","D",8,0)
	
	COLETA->(dbGoTop())

	While COLETA->(!Eof())
	
		cQuery := " SELECT *, "
		cQuery += "		   CONVERT( CHAR(10), CONVERT( DATETIME, IIRTN_PositionTime, 103), 103) DATACERTIFICADO, " 
		cQuery += "		   CONVERT( CHAR(10), CONVERT( DATETIME, IIRTN_PositionTime, 108), 108) HORACERTIFICADO "
		cQuery += "  FROM ReturnMessage_IIRTN "
		cQuery += "  WHERE IIRTN_MCTADDRES = '" + Trim(COLETA->DA3_IDAUTR) + "' "  
		cQuery += "    AND Substring(IIRTN_TEXT,9,"+cValToChar(Len(AllTrim(COLETA->ZZL_CNPJ)))+") = '"+ Trim(COLETA->ZZL_CNPJ) +"' "     
		cQuery += "    AND Substring(IIRTN_TEXT,1,1) = '_' "     
		//cQuery += "    AND IIRTN_IMPSIGA Is Null "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "CERTIF", .F., .T.) 
                       
		CERTIF->(dbGoTop())

		While CERTIF->(!Eof())                   
		
			dDataCert := CToD(CERTIF->DATACERTIFICADO)
		
			If dDataCert >= COLETA->ZZL_DATA
		
				// aTexto :=  U_DesmText ( "_243618_92647023000291_400_0_20" , "_" ) 
				//
				// 1) NRO CERTIFICADO
				// 2) CNPJ ou CPF DO FORNECEDOR
				// 3) QUANTIDADE DE LITROS (INTEIRO)
				// 4  VALOR INTEIRO
				// 5) VALOR DECIMAL
	
				aTexto := U_DesmText( CERTIF->IIRTN_Text, "_" )
				
				If Len(aTexto) >= 3
	
					If ( aScan(aTexto, {|x| AllTrim( x[1] ) = AllTrim( COLETA->ZZL_CNPJ )}) ) > 0
						
						dbSelectArea("ZZL")
						dbSetOrder(1)	

						If dbSeek(xFilial("ZZL")+COLETA->ZZL_COLETA)
						
							/*
							RecLock("ZZL",.F.)
								ZZL->ZZL_STATUS := "3"//3=Encerrada
								ZZL->ZZL_VOLCOL := Val(aTexto[3][1])
								ZZL->ZZL_CODATA := dDataCert
								ZZL->ZZL_COHORA := CERTIF->HORACERTIFICADO
							MsUnLock()
							*/
			
							cUpdate := "UPDATE " + RetSqlName("ZZL")
							cUpdate += " SET 	ZZL_STATUS  = '3'," //3=Encerrada
							cUpdate += "		ZZL_VOLCOL  = "+ aTexto[3][1] + ","
							cUpdate += "		ZZL_CODATA  = '"+ DToS(dDataCert) + "',"
							cUpdate += "		ZZL_COHORA  = '"+ CERTIF->HORACERTIFICADO + "'"
							cUpdate += " WHERE	ZZL_FILIAL 	= '"+ xFilial("ZZL") +"'"
							cUpdate += " 	AND ZZL_COLETA 	= '"+ COLETA->ZZL_COLETA +"'"
							cUpdate += " 	AND D_E_L_E_T_ <> '*'"
							
							TcSqlExec(cUpdate)
						
						EndIf
													
						Exit
						
					EndIf		
				EndIf	
			EndIf
						
			dbSelectArea("CERTIF")
			dbSkip()

		EndDo
		CERTIF->(dbCloseArea())
		
		dbSelectArea("COLETA")
		dbSkip()

	EndDo
	COLETA->(dbCloseArea())
		
	If lAuto
		RpcClearEnv()
	EndIf

Return
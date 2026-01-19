// -- Gera NF dos itens da SZ7, com interface de usuário
USER FUNCTION STLJMO01()
	Local cQry
	Local aSZ7
	
	cQry := " SELECT R_E_C_N_O_ "
 	cQry += " FROM "+ RetSQLName("SZ7") + " "
 	cQry += " WHERE Z7_FILIAL = '010100' "
 	cQry += " AND D_E_L_E_T_ = '' "
 	cQry += " AND Z7_PROCESS <> 'S' "
 	cQry += " AND	( Z7_NOTA + Z7_SERNOTA = '' OR	Z7_NFS IS NULL )"
 	//cQry += " AND Z7_DATA BETWEEN '" + TRANSFORM(YEAR(dDataBase),'@!')+STRZERO(MONTH(dDataBase)-1,2)+'01' + "' AND '" + DTOS(LASTDAY(dDataBase)) + "'"
	 cQry += " AND Z7_DATA BETWEEN '" + TRANSFORM(YEAR(dDataBase),'@!')+STRZERO(MONTH(dDataBase)-1,2)+'01' + "' AND '" + DTOS(LASTDAY(dDataBase)) + "'"
 	cQry += " AND Z7_PROCESS <> 'E' "
	 cQry += " AND Z7_SERIE <> 'A25' "
 	cQry += " AND Z7_PSG = 'R' "
 	cQry += " AND Z7_SIT <> 'C' "
 	cQry += " ORDER BY Z7_COD " 	 	
 	
 	aSZ7 := U_Qry2Array(cQry)
 	If Len(aSZ7) > 0 .and. MsgYesNo("Processar " + cValToChar(Len(aSZ7)) + " registros,Periodo entre 01 a " + DTOS(LASTDAY(dDataBase)) + "de" + STRZERO(MONTH(dDataBase)-1,2) + " a " + STRZERO(YEAR(dDataBase),2) + "?","Escolha")
	 	Processa({|| STLJMO01A(aSZ7) }, "Aguarde Processamento","Preparação do Processamento",.F.) 
 	EndIf
 	
 	MsgInfo("Processo Finalizado.","Concluido")
	
RETURN
/************************************************************************************/
/************************************************************************************/
STATIC FUNCTION STLJMO01A(aSZ7)
ProcRegua(Len(aSZ7))
For nI := 1 To Len(aSZ7)
	IncProc("Processando Registro: " + Strzero(nI,4) + "/" + StrZero(Len(aSZ7),4))  
	U_GeraSF2(aSZ7[nI,1],"SZ7", .F.)
Next
RETURN
/************************************************************************************/

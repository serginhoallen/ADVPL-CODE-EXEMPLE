//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"


User Function FBEST004( )
	Local cFilialold:=' '
	Local cFilialNova:=' '

	If !(FWIsAdmin( __cUserID ) )
		FWAlertInfo(' O usuário ' + __cUserID + ' não pertence ao grupo de administradores!', 'ATENÇÃO')
		Return nil
	Endif
	If Pergunte( "FBEST004", .T. )
		cFilialold:=MV_PAR01
		cFilialNova:=MV_PAR02
		If Empty(cFilialold).OR.Empty(cFilialNova)
			FWAlertInfo("Preecha os campos do filtro", "ATENÇÃO")
			Return nil
		EndIf

		If FWAlertNoYes('Esta execução vai copiar todos os produtos da filial ' + cFilialold + ' para a filial ' + cFilialNova + ' , deseja executar esta ação?','ATENÇÃO')

			if SELECT("QRYPRO")>0
				dbselectarea("QRYPRO")
				QRYPRO->(DbCloseArea())
			endif
			cQuery:="SELECT SB1. B1_COD AS B1_COD  FROM  " +  RetSqlName("SB1") + " SB1 "
			cQuery+=" WHERE SB1.B1_MSBLQL <>'1'"
			cQuery+=" AND  SB1.D_E_L_E_T_ =' '"
			cQuery+=" AND  SB1.B1_FILIAL ='"+  cFilialold +"'"
			cQuery+=     " AND SB1.B1_COD NOT IN( "
			cQuery+="SELECT _SB1.B1_COD FROM  " +  RetSqlName("SB1") + " _SB1 "
			cQuery+=" WHERE _SB1.B1_MSBLQL <>'1'"
			cQuery+=" AND  _SB1.D_E_L_E_T_ =' '"
			cQuery+=" AND  _SB1.B1_FILIAL ='"+  cFilialNova +"'"
			cQuery+=" ) "

			TCQuery cQuery New Alias "QRYPRO"
			//Percorre todos os registros da query
			QRYPRO->(DbGoTop())
			While !(QRYPRO->(EoF()))
				Begin Transaction
					RptStatus({|| U_COMZ001('SB1','B1_COD',cFilialold,QRYPRO->B1_COD,cFilialNova,QRYPRO->B1_COD)}, "Aguarde...", "Copiando produto "+  QRYPRO->B1_COD +"  SB1 ...")
					RptStatus({|| U_COMZ001('SB5','B5_COD',cFilialold,QRYPRO->B1_COD,cFilialNova,QRYPRO->B1_COD)}, "Aguarde...", "Copiando produto "+  QRYPRO->B1_COD +" SA5 ...")
					RptStatus({||U_COMZ001('F2Q','F2Q_PRODUT',cFilialold,QRYPRO->B1_COD,cFilialNova,QRYPRO->B1_COD)}, "Aguarde...", "Copiando produto "+ QRYPRO->B1_COD +" F2Q ...")


				End Transaction
				QRYPRO->(DbSkip())
			EndDo
		EndIf

       /*#################################################################################################################################################
                                                        Copia condição de pagamento
       ###################################################################################################################################################*/
       cQuery:=" "
       If FWAlertNoYes('Esta execução vai copiar todos as condições de pagamento  da filial ' + cFilialold + ' para a filial ' + cFilialNova + ' , deseja executar esta ação?','ATENÇÃO')
			if SELECT("QRYPRO")>0
				dbselectarea("QRYPRO")
				QRYPRO->(DbCloseArea())
			endif
            cQuery:="SELECT E4_CODIGO FROM  " +  RetSqlName("SE4") + " SE4 "
			cQuery+=" WHERE E4_MSBLQL <>'1'"
			cQuery+=" AND  D_E_L_E_T_ =' '"
			cQuery+=" AND  E4_FILIAL ='"+  cFilialold +"'"
			TCQuery cQuery New Alias "QRYPRO"
			//Percorre todos os registros da query
			QRYPRO->(DbGoTop())
			While !(QRYPRO->(EoF()))
				Begin Transaction
					RptStatus({|| U_COMZ001('SE4','E4_CODIGO',cFilialold,QRYPRO->E4_CODIGO,cFilialNova,QRYPRO->E4_CODIGO)}, "Aguarde...", "Copiando condição de pagamento "+  QRYPRO->E4_CODIGO +"  SB1 ...")
				End Transaction
				QRYPRO->(DbSkip())
			EndDo
		EndIf


	EndIf

    FWAlertSuccess("Cadastros realizados com sucesso", "SUCESSO")
Return nil

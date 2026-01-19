#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#Include "Totvs.ch"

// ------------------------------------------------------------------------
// |  Desenvolvido por: SÈrgio OrtÛria Simıes                             |
// |  Data: 15/06/2025                                                    |
// |  " Bom dia! VocÍ ta bem? "                                           |
// |  Linkedin: http://shre.ink/sergiosimoes                              |
// ------------------------------------------------------------------------ 


user Function ImpDataPesado()

	Local cQry    := ""
	Local cQryDad := ""
	Local cQuery  := ""
	Local cNotExist  := ""
	Local cAliasNew  := GetNextAlias()
	Local cAliasIN  := GetNextAlias()
	Local cAliasnew2  := GetNextAlias()
	Local nRec    := 0
	Local nErro    := 0
	Local lIdent  := .F.
	Local cBase   := ""
	Local cAliAtu := ""
	Local cTabGrup := "020"
	Local aTabC   := {}
	Local cHora   :=  Time()
	local cSQLRec1  := ", D_E_L_E_T_, R_E_C_N_O_, R_E_C_D_E_L_"

	cQry += "SELECT " + CRLF
	cQry += "esquemas.Name AS Esquema_Nome, " + CRLF
	cQry += "tabelas.Name AS Tabela_Nome, " + CRLF
	cQry += "particoes.Rows AS Numero_Linhas, " + CRLF
	cQry += "SUM(alocacao.total_pages) * 8 AS Espaco_KB_Total, " + CRLF
	cQry += "SUM(alocacao.used_pages) * 8 AS Espaco_KB_Usado, " + CRLF
	cQry += "(SUM(alocacao.total_pages) - SUM(alocacao.used_pages)) * 8 AS Espaco_KB_Sem_Uso " + CRLF
	cQry += "FROM " + CRLF
	cQry += "PROTHEUS_HOMOLOG.sys.tables tabelas " + CRLF
	cQry += "INNER JOIN PROTHEUS_HOMOLOG.sys.schemas esquemas ON esquemas.schema_id = tabelas.schema_id " + CRLF
	cQry += "INNER JOIN PROTHEUS_HOMOLOG.sys.indexes indices ON tabelas.OBJECT_ID = indices.object_id " + CRLF
	cQry += "INNER JOIN PROTHEUS_HOMOLOG.sys.partitions particoes ON indices.object_id = particoes.OBJECT_ID AND indices.index_id = particoes.index_id " + CRLF
	cQry += "INNER JOIN PROTHEUS_HOMOLOG.sys.allocation_units alocacao ON particoes.partition_id = alocacao.container_id " + CRLF
	cQry += "WHERE " + CRLF
	cQry += "tabelas.Name NOT LIKE 'dt%' " + CRLF
	cQry += "AND tabelas.is_ms_shipped = 0 " + CRLF
	cQry += "AND indices.OBJECT_ID > 255 " + CRLF
	cQry += "AND alocacao.used_pages != 0 " + CRLF
	cQry += "AND particoes.Rows > 0 -- << Aqui est· o novo filtro importante " + CRLF
	cQry += "AND tabelas.NAME >= 'A00010' " + CRLF
	cQry += "AND tabelas.NAME <= 'ZYX010' " + CRLF
	cQry += "AND tabelas.NAME <> 'SIX010' " + CRLF
	cQry += "AND tabelas.NAME <> 'SIX990' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%990%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%GR0%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%PCOTMP%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%XAT%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%SX%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%TOP_SP%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%SL1BCK%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%XX%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%XA%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%XXA%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%XX3010%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%XB%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%SL2BCK%' " + CRLF
	cQry += " AND tabelas.NAME > 'FK1010'  " + CRLF // Se der erro em alguma tabela, defina o range que parou, compile e rode novamente
	cQry += "AND particoes.Rows >= 600000 " + CRLF
	cQry += "AND LEN(tabelas.Name) = 6 " + CRLF
	cQry += "GROUP BY " + CRLF
	cQry += "tabelas.Name, esquemas.Name, particoes.Rows " + CRLF
	cQry += "ORDER BY " + CRLF
	cQry += "Esquema_Nome, Tabela_Nome " + CRLF
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAliasIN,.T.,.T.)

	conout("----------- Inicio do processo -----------------")

	Do While ! (cAliasIN)->(EoF())
		nRec := (cAliasIN)->(RecNo())
		cAliAtu := SubStr((cAliasIN)->Tabela_Nome, 1, 3)
		cCampos := TableFields(cAliAtu,1,",")
		cBase   := "PROTHEUS_HOMOLOG"  // Define a a base como PROTHEUS_HOMOLOG para importar os dados do grupo 02                                                                  //
		if 	cAliAtu <> "SC7" .AND. cAliAtu <> "SCR" .AND. cAliAtu <> "AKD" .AND. cAliAtu <> "CTK" // Tabelas que n„o podem ser posicionadas para fechar
			DbSelectarea(cAliAtu)                                                                          //                                                                        //
			DbGotop()                                                                                      //                                                            //
			DbCloseArea()
		endif                                                                                 //

		//if cAliAtu == "CTK"
		//	cDropQry := " DROP TABLE "+alltrim(cAliAtu)+ "020 "  //LIMPA A TABELA PARA IMPORTA«√O                                             //                                                                                                     //
		//	nErro := Tcsqlexec(cDropQry) //entra na query                                                      //                                                                                                //
		//	If nErro <> 0                                                                                      //                                                                //
		//		Conout("Erro na execuÁ„o da query: "+TcSqlError(), "AtenÁ„o")                                  //                                                                                                                    //
		//		DisarmTransaction()                                                                   //                                                                          //
		//	EndIf
		//	aTabC := {cAliAtu}
		//	CHECKFILE(aTabC[ll],RetSQLName(aTabC[ll]))                                                                                                                                           //
		//	conout("Tabela " + aTabC[ll] + ' OK !')                                                                                                                                                      //
		//	(aTabC[ll])->(dbclosearea())
		//endif
		//	if cAliAtu <> "CTK"                                          //
		cDropQry := " TRUNCATE TABLE "+alltrim(cAliAtu)+ "020 "  //LIMPA A TABELA PARA IMPORTA«√O                                             //                                                                                                     //
		nErro := Tcsqlexec(cDropQry) //entra na query                                                      //                                                                                                //
		If nErro <> 0                                                                                      //                                                                //
			Conout("Erro na execuÁ„o da query: "+TcSqlError(), "AtenÁ„o")                                  //                                                                                                                    //
			DisarmTransaction()                                                                   //                                                                          //
		EndIf
		//	endif                                                                                        //                                                        //
		if nErro == 0                                                                                      //                                                                //

			cQryDad := " BEGIN TRAN;"  + CRLF

			cQryDad += " INSERT INTO PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+"( "  + CRLF
			cQryDad +=  cCampos+cSQLRec1+")"  + CRLF
			cQryDad += " SELECT "  + CRLF
			cQryDad +=  cCampos+cSQLRec1  + CRLF
			cQryDad += " FROM " + CRLF
			cQryDad += "     "+ALLTRIM(cBase)+"."+ALLTRIM((cAliasIN)->Esquema_Nome)+"."+ALLTRIM((cAliasIN)->Tabela_Nome)+" TAB " + CRLF
			cQryDad += " WHERE "
			cQryDad += "     TAB.D_E_L_E_T_ = ' ' " + CRLF

			cQryDad += "  COMMIT; "  + CRLF      // Confirma todas as alteraùùes feitas dentro de uma transaùùo.
			cQryDad += "  CHECKPOINT;  "  + CRLF // Forùa a gravaùùo em disco das alteraùùes que estùo sù na memùria
			cQryDad += "  WAITFOR DELAY '00:00:05'; "  + CRLF // Delay para aliviar o log

			conout("                                                    ")
			cHora   :=  Time()
			CONOUT("-----------COMECO DA IMPORTACAO DA TABELA "+cAliAtu+"--- HORA: "+cHora+" --------------------")

			nErro := Tcsqlexec(cQryDad) // Executa a query

			CONOUT("-----------------")
			If nErro <> 0 .AND. !("PRIMARY KEY" $ SUBSTR(TcSqlError(),108,19)) // se n„o der erro e n„o for erro de chave primaria
				IF ("OFF" $  SUBSTR(TcSqlError(),200,19))
					//CONOUT("-----------------")
					conout("Re-Importando (OFF) "+cAliAtu )
					cQryDad := " BEGIN TRAN;"  + CRLF

					//Seleciona os dados da origem
					cQryDad += " SET IDENTITY_INSERT PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+" ON; "  + CRLF
					cQryDad += " INSERT INTO PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+"( "  + CRLF
					cQryDad +=  cCampos+cSQLRec1+")"  + CRLF
					cQryDad += " SELECT "  + CRLF
					cQryDad +=  cCampos+cSQLRec1 + CRLF
					cQryDad += " FROM "  + CRLF
					cQryDad += "     "+cBase+"."+QRY_ORI->Esquema_Nome+"."+(cAliasIN)->Tabela_Nome+" TAB "  + CRLF
					cQryDad += " WHERE " + CRLF
					cQryDad += "     TAB.D_E_L_E_T_ = ' ' " + CRLF
					cQryDad += " SET IDENTITY_INSERT PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+" OFF; "  + CRLF

					cQryDad += "  COMMIT; "  + CRLF      // Confirma todas as alteraùùes feitas dentro de uma transaùùo.
					cQryDad += "  CHECKPOINT;  "  + CRLF // Forùa a gravaùùo em disco das alteraùùes que estùo sù na memùria
					cQryDad += "  WAITFOR DELAY '00:00:05'; "  + CRLF // Delay para aliviar o log
					nErro := Tcsqlexec(cQryDad) // Executa a query
					CONOUT("-----------------")
				Else
					Conout("Erro na execuÁ„o da query: "+TcSqlError(), "AtenÁ„o")
					DisarmTransaction()
					conout("Last Range "+cAliAtu )
					(cAliasIN)->(DbCloseArea())
					return
				endif
			endif

			// Conout com as horas de importaÁ„o
//			CONOUT(cQryDad)
			CONOUT("----------------------------------")
			If nErro <> 0 .AND. !("PRIMARY KEY" $ SUBSTR(TcSqlError(),108,19))
				Conout("Erro na execuÁ„o da query: "+TcSqlError(), "AtenÁ„o")
				cHora   :=  Time()
				DisarmTransaction()
				Conout("---------------------- REVISAR A TABELA "+cAliAtu+ " "+cHora+" ---------------------- ")
				(cAliasIN)->(DbCloseArea())
			EndIf
			if nErro == 0
				cHora   :=  Time()
				conout("Tabela " + cAliAtu + ' Importada ! Hora do termino: '+cHora+' ' )
			endif
			IF nErro <> 0 .AND. ("PRIMARY KEY" $ SUBSTR(TcSqlError(),108,19))
				cHora   :=  Time()
				CONOUT(cAliAtu+" PRIMARY KEY")
				Conout("---------------------- REVISAR A TABELA "+cAliAtu+ " Termino: "+cHora+" ---------------------- ")
			ENDIF
			CONOUT("----------------------------------")
			cAliasnew := GetNextAlias()
			cAliasnew2 := GetNextAlias()
		endif

		(cAliasIN)->(dbgoto(nRec))
		(cAliasIN)->(DbSkip())
	enddo

	conout("------------ Fim do processo ----------------")

Return

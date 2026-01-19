#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#Include "Totvs.ch"

// ------------------------------------------------------------------------
// |  Desenvolvido por: Sérgio Ortória Simões                             |
// |  Data: 15/06/2025                                                    |
// |  " Bom dia! Você ta bem? "                                           |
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
	cQry += "AND particoes.Rows > 0 -- << Aqui está o novo filtro importante " + CRLF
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
	cQry += "AND tabelas.NAME NOT LIKE '%XB%' " + CRLF
	cQry += "AND tabelas.NAME NOT LIKE '%SL2BCK%' " + CRLF
	cQry += " AND tabelas.NAME = 'CTK010'  " + CRLF // Se der erro em alguma tabela, defina o range que parou, compile e rode novamente
	cQry += "AND particoes.Rows >= 90000 " + CRLF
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
		if 	cAliAtu <> "SC7" .AND. cAliAtu <> "SCR" .AND. cAliAtu <> "AKD" .AND. cAliAtu <> "CTK" // Tabelas que não podem ser posicionadas para fechar
			DbSelectarea(cAliAtu)                                                                          //                                                                        //
			DbGotop()                                                                                      //                                                            //
			DbCloseArea()
		endif                                                                                 //

		//if cAliAtu == "CTK"
		//	cDropQry := " DROP TABLE "+alltrim(cAliAtu)+ "020 "  //LIMPA A TABELA PARA IMPORTAÇÃO                                             //                                                                                                     //
		//	nErro := Tcsqlexec(cDropQry) //entra na query                                                      //                                                                                                //
		//	If nErro <> 0                                                                                      //                                                                //
		//		Conout("Erro na execução da query: "+TcSqlError(), "Atenção")                                  //                                                                                                                    //
		//		DisarmTransaction()                                                                   //                                                                          //
		//	EndIf
		//	aTabC := {cAliAtu}
		//	CHECKFILE(aTabC[ll],RetSQLName(aTabC[ll]))                                                                                                                                           //
		//	conout("Tabela " + aTabC[ll] + ' OK !')                                                                                                                                                      //
		//	(aTabC[ll])->(dbclosearea())
		//endif
	//	if cAliAtu <> "CTK"                                          //
			cDropQry := " TRUNCATE TABLE "+alltrim(cAliAtu)+ "020 "  //LIMPA A TABELA PARA IMPORTAÇÃO                                             //                                                                                                     //
			nErro := Tcsqlexec(cDropQry) //entra na query                                                      //                                                                                                //
			If nErro <> 0                                                                                      //                                                                //
				Conout("Erro na execução da query: "+TcSqlError(), "Atenção")                                  //                                                                                                                    //
				DisarmTransaction()                                                                   //                                                                          //
			EndIf
	//	endif                                                                                        //                                                        //
		if nErro == 0                                                                                      //                                                                //
			// Realiza o insert do IMPDATA
			cQuery := " SELECT COUNT(COLUMN_NAME) AS FAZIDENT " + CRLF
			cQuery += " FROM INFORMATION_SCHEMA.COLUMNS " + CRLF
			cQuery += " WHERE TABLE_NAME = '"+cAliAtu+"020' AND COLUMNPROPERTY(OBJECT_ID(TABLE_NAME), COLUMN_NAME, 'IsIdentity') = 1; " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
			IF (cAliasNew)->FAZIDENT == 1
				lIdent := .T.
			endif
			IF (cAliasNew)->FAZIDENT == 0
				lIdent := .F.
			endif

			cQuery := ""
			cQuery += " SELECT " + CRLF
			cQuery += " 'AND NOT EXISTS (SELECT 1 FROM PROTHEUS_UNIFICADO.dbo."+cAliAtu+"020 DEST WHERE ' + " + CRLF
			cQuery += " STRING_AGG('DEST.' + c.name + ' = TAB.' + c.name, ' AND ') + ')' AS FiltroComparacao " + CRLF
			cQuery += " FROM " + CRLF
			cQuery += " sys.indexes i " + CRLF
			cQuery += " INNER JOIN sys.index_columns ic ON i.object_id = ic.object_id AND i.index_id = ic.index_id " + CRLF
			cQuery += " INNER JOIN sys.columns c ON ic.object_id = c.object_id AND c.column_id = ic.column_id " + CRLF
			cQuery += " WHERE " + CRLF
			cQuery += " i.is_unique = 1 " + CRLF
			cQuery += " AND i.name = '"+cAliAtu+"020_UNQ' " + CRLF
			cQuery += " AND c.name NOT LIKE '%FILIAL%' " + CRLF
			cQuery += " AND c.name NOT LIKE '%R_E_C_D_E_L_%' " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew2,.T.,.T.)

			cNotExist := (cAliasnew2)->FiltroComparacao

			//cQryDad := " DECLARE @MinRecno INT = (SELECT MIN(R_E_C_N_O_) FROM PROTHEUS_HOMOLOG.dbo."+cAliAtu+"010 WHERE D_E_L_E_T_ = ' ') "  + CRLF
			//cQryDad += " DECLARE @MaxRecno INT = (SELECT MAX(R_E_C_N_O_) FROM PROTHEUS_HOMOLOG.dbo."+cAliAtu+"010 WHERE D_E_L_E_T_ = ' ') "  + CRLF
			//cQryDad += " DECLARE @Lote INT = 100000 "  + CRLF
			//cQryDad += " WHILE @MinRecno <= @MaxRecno "  + CRLF
			//cQryDad += " BEGIN "  + CRLF
			cQryDad := " BEGIN TRAN;"  + CRLF

			//Seleciona os dados da origem
			if lIdent
				cQryDad += " SET IDENTITY_INSERT PROTHEUS_UNIFICADO.dbo."+cAliAtu+"020 ON; "
				cQryDad += " INSERT INTO PROTHEUS_UNIFICADO.dbo."+cAliAtu+"020( "
				cQryDad +=  cCampos+cSQLRec1+")"
				cQryDad += " SELECT "
				cQryDad +=  cCampos+cSQLRec1
				cQryDad += " FROM "
				cQryDad += "     "+cBase+"."+(cAliasIN)->Esquema_Nome+"."+(cAliasIN)->Tabela_Nome+" TAB "
				cQryDad += " WHERE "
				cQryDad += "     TAB.D_E_L_E_T_ = ' ' "
				//cQryDad += "     AND TAB.R_E_C_N_O_ >= @MinRecno " + CRLF
				//cQryDad += "     AND TAB.R_E_C_N_O_ < @MinRecno + @Lote " + CRLF
				//cQryDad += cNotExist
				cQryDad += " SET IDENTITY_INSERT PROTHEUS_UNIFICADO.dbo."+cAliAtu+"020 OFF; "
			endif

			if !lIdent
				cQryDad += " INSERT INTO PROTHEUS_UNIFICADO.dbo."+cAliAtu+"020( "  + CRLF
				cQryDad +=  cCampos+cSQLRec1+")"  + CRLF
				cQryDad += " SELECT "  + CRLF
				cQryDad +=  cCampos+cSQLRec1  + CRLF
				cQryDad += " FROM " + CRLF
				cQryDad += "     "+ALLTRIM(cBase)+"."+ALLTRIM((cAliasIN)->Esquema_Nome)+"."+ALLTRIM((cAliasIN)->Tabela_Nome)+" TAB " + CRLF
				cQryDad += " WHERE "
				cQryDad += "     TAB.D_E_L_E_T_ = ' ' " + CRLF
				//cQryDad += "     AND TAB.R_E_C_N_O_ >= @MinRecno " + CRLF
				//cQryDad += "     AND TAB.R_E_C_N_O_ < @MinRecno + @Lote " + CRLF
				//cQryDad += cNotExist + CRLF
			endif

			cQryDad += "  COMMIT; "  + CRLF
			cQryDad += "  CHECKPOINT;  "  + CRLF
			cQryDad += "  WAITFOR DELAY '00:00:05'; "  + CRLF

			//cQryDad += "  SET @MinRecno = @MinRecno + @Lote "  + CRLF
			//cQryDad += "  END "  + CRLF
			// Conout com as horas de importação
			CONOUT(cQryDad)
			conout("                                                    ")
			cHora   :=  Time()
			CONOUT("-----------COMECO DA IMPORTACAO DA TABELA "+cAliAtu+"--- HORA: "+cHora+" --------------------")
			nErro := Tcsqlexec(cQryDad) // Realiza a query
			CONOUT("----------------------------------")
			If nErro <> 0 .AND. !("PRIMARY KEY" $ SUBSTR(TcSqlError(),108,19))
				Conout("Erro na execução da query: "+TcSqlError(), "Atenção")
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




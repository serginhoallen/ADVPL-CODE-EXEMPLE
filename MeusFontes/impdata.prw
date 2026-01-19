#Include "Protheus.ch"
#Include "TopConn.ch"
// ------------------------------------------------------------------------
// |  Desenvolvido por: Sérgio Ortória Simões                             |
// |  Data: 14/05/2025                                                    |
// |  Ultimo ajuste: 16/05/2025                                           |
// |  "Esse fonte levou mais tempo do que deveria."                       |
// |  Linkedin: http://shre.ink/sergiosimoes                              | 
// ------------------------------------------------------------------------
User Function impdata()

	Local   aArea     := GetArea()
	Local   cPerg     := PadR("X_ZAPPEND", 10)
	Private cDBOrigem := ""
	Private cTabDe    := ""
	Private cTabAt    := ""
	//Se a pergunta for confirmada (com o schema de origem, ex.: P11)
	If Pergunte(cPerg, .T.)
		cDbOrigem := MV_PAR01
		cTabDe    := MV_PAR02
		cTabAt    := MV_PAR03

		//Chama a rotina de cópia
		If !Empty(cDbOrigem)
			Processa({|| importa()}, "Processando...")
		EndIf
	EndIf

	RestArea(aArea)
Return

Static Function importa()

	Local cQry    := ""
	Local cQryDad := ""
	Local cQuery  := ""
	Local cQueryBin  := ""
	Local cQueryVar  := ""
	Local cNotExist  := ""
	Local cAliasNew  := GetNextAlias()
	Local cAliasnew2  := GetNextAlias()
	Local cAliasnew3 := GetNextAlias()
	Local nTotal  := 0
	Local nAtual  := 0
	Local ll      := 0
	Local nRec    := 0
	Local lIdent  := .F.
	Local cBase   := cDbOrigem
	Local cAliAtu := ""
	local cTabGrup := ""
	Local aTabC   := {}
	Local cLogErr := ""
	local cSQLRec1  := ", D_E_L_E_T_, R_E_C_N_O_, R_E_C_D_E_L_"

// Define para qual tabela ele vai enviar os arquivos de acordo com o grupo
	IF Alltrim(SM0->M0_CODIGO) == "01"
		cTabGrup := "010"
	ENDIF

	IF Alltrim(SM0->M0_CODIGO) == "02"
		cTabGrup := "020"
	ENDIF

// Valida caso esteja selecionando o banco do 01 para importar para o 02, ele para o processo
	IF Alltrim(SM0->M0_CODIGO) == "02" .AND. ALLTRIM(cBase) == "CPE7XC_129811_PR_PD_23772444"
		ALERT("Voce esta importando a base tcloud pro grupo errado")
		return
	ENDIF

	IF Alltrim(SM0->M0_CODIGO) == "01" .AND. ALLTRIM(cBase) == "PROTHEUS_HOMOLOG"
		ALERT("Voce esta importando a base Local pro grupo errado")
		return
	ENDIF

	//Faz consulta das tabelas que tem dados
	cQry += " SELECT    " + CRLF
	cQry += "     esquemas.Name AS Esquema_Nome,   " + CRLF
	cQry += "     tabelas.Name AS Tabela_Nome,   " + CRLF
	cQry += "     particoes.Rows AS Numero_Linhas,   " + CRLF
	cQry += "     SUM(alocacao.total_pages) * 8 AS Espaco_KB_Total,   " + CRLF
	cQry += "     SUM(alocacao.used_pages) * 8 AS Espaco_KB_Usado,   " + CRLF
	cQry += "     (SUM(alocacao.total_pages) - SUM(alocacao.used_pages)) * 8 AS Espaco_KB_Sem_Uso   " + CRLF
	cQry += " FROM    " + CRLF
	cQry += "     "+ cBase +" .sys.tables tabelas   " + CRLF
	cQry += "     INNER JOIN "+cBase+".sys.schemas esquemas ON esquemas.schema_id = tabelas.schema_id   " + CRLF
	cQry += "     INNER JOIN "+cBase+".sys.indexes indices ON tabelas.OBJECT_ID = indices.object_id   " + CRLF
	cQry += "     INNER JOIN "+cBase+".sys.partitions particoes ON indices.object_id = particoes.OBJECT_ID AND indices.index_id = particoes.index_id   " + CRLF
	cQry += "     INNER JOIN "+cBase+".sys.allocation_units alocacao ON particoes.partition_id = alocacao.container_id   " + CRLF
	cQry += " WHERE    " + CRLF
	cQry += " tabelas.Name NOT LIKE 'dt%' " + CRLF
	cQry += " AND tabelas.is_ms_shipped = 0 " + CRLF
	cQry += " AND indices.OBJECT_ID > 255 " + CRLF
	cQry += " AND alocacao.used_pages != 0 " + CRLF
	cQry += " AND particoes.Rows > 0 -- << Aqui está o novo filtro importante " + CRLF
	cQry += " AND tabelas.NAME >= '"+cTabDe+"010' " + CRLF
	cQry += " AND tabelas.NAME <= '"+cTabAt+"010' " + CRLF
	cQry += " AND tabelas.NAME <> 'SIX010' " + CRLF
	cQry += " AND tabelas.NAME <> 'SIX990' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%990%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%GR0%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%PCOTMP%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%XAT%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%SX%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%TOP_SP%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%SL1BCK%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%XX%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%XA%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%XXA%' " + CRLF
	cQry += " AND tabelas.NAME NOT LIKE '%XB%' " + CRLF
	cQry += " AND LEN(tabelas.Name) = 6 " + CRLF

	cQry += " GROUP BY    " + CRLF
	cQry += "     tabelas.Name, esquemas.Name, particoes.Rows   " + CRLF
	cQry += " ORDER BY    " + CRLF
	cQry += "     Esquema_Nome, Tabela_Nome   " + CRLF

	TCQuery cQry New Alias "QRY_ORI"
	Count To nTotal
	nAtual := 0
	ProcRegua(nTotal)

	Begin Transaction
		QRY_ORI->(DbGoTop())
		While ! QRY_ORI->(EoF())
			nRec := QRY_ORI->(RecNo())                    // Pega o recno para se posicionar na tabela novamente
			nAtual++
			cAliAtu := SubStr(QRY_ORI->Tabela_Nome, 1, 3) // Pega o nome do alias da tabela
			cCampos := TableFields(cAliAtu,1,",")         // Pega os campos da tabela
			IncProc("Processando "+cAliAtu+" ("+cValToChar(nAtual)+" de "+cValToChar(nTotal)+")...")
			If !("SX" $ cAliAtu)  // Valida se a tabela n�o � uma tabela SX (Dicionario)
				//REMOVE QUANDO FOR FAZER MERGE         -----------------------------------------------------------//                                                                   //                                                                   //
				//	DbSelectarea(cAliAtu)                                                                          //                                                                        //
				//	DbGotop()                                                                                      //                                                            //
				//	DbCloseArea()                                                                                  //
				//	//                                                                                             //
				cDropQry := "TRUNCATE TABLE "+RetSQLName(cAliAtu)+" "                                          //                                                                                                     //
				nErro := Tcsqlexec(cDropQry) //entra na query                                                  //                                                                                                //
				If nErro <> 0                                                                                  //                                                                //
					Conout("Erro na execução da query: "+TcSqlError(), "Atenção")                          //                                                                                                                    //
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")                         //                                                                                                                     //
					DisarmTransaction()                                                                        //
					QRY_ORI->(DbCloseArea())                                                                   //
					return                                                                                     //                                                                          //
				EndIf                                                                                          //                                                        //
				//if nErro == 0                                                                                  //                                                                //
				//	aTabC := {cAliAtu}                                                                         //                                                                         ///
				//	For ll:=1 to len(aTabC)                                                                                                                                                      //
				//		//CHKFILE(aTabC[ll])                                                                                                                                                      //
				//		//
				//		CHECKFILE(aTabC[ll],RetSQLName(aTabC[ll]))                                                                                                                                           //
				//		conout("Tabela " + aTabC[ll] + ' OK !')                                                                                                                                                      //
				//		(aTabC[ll])->(dbclosearea())                                                                                                                                                      //
				//	Next local
				//endif                                                                                                                                     //
				//	REMOVE QUANDO IMPORTA A BASE LOCAL
//--------------------------------------------------------------------------------------------------------------------------------------------------------------------


//            Verifica se a tabela precisa fazer o SET IDENTITY_INSERT para a identifica��o do RECNO no campo
				cQuery := " SELECT COUNT(COLUMN_NAME) AS FAZIDENT " + CRLF
				cQuery += " FROM INFORMATION_SCHEMA.COLUMNS " + CRLF
				cQuery += " WHERE TABLE_NAME = '"+cAliAtu+cTabGrup+"' AND COLUMNPROPERTY(OBJECT_ID(TABLE_NAME), COLUMN_NAME, 'IsIdentity') = 1; " + CRLF
				DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
				IF (cAliasNew)->FAZIDENT == 1
					lIdent := .T.
				endif
				IF (cAliasNew)->FAZIDENT == 0
					lIdent := .F.
				endif


//              Monta um campo em uma query se baseando nos campos UNICOS daquela tabela, e adiciona no NOT EXIST da query
				cQuery := ""
				cQuery += " SELECT " + CRLF
				cQuery += " 'AND NOT EXISTS (SELECT 1 FROM PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+" DEST WHERE ' + " + CRLF
				cQuery += " STRING_AGG('DEST.' + c.name + ' = TAB.' + c.name, ' AND ') + ')' AS FiltroComparacao " + CRLF
				cQuery += " FROM " + CRLF
				cQuery += " sys.indexes i " + CRLF
				cQuery += " INNER JOIN sys.index_columns ic ON i.object_id = ic.object_id AND i.index_id = ic.index_id " + CRLF
				cQuery += " INNER JOIN sys.columns c ON ic.object_id = c.object_id AND c.column_id = ic.column_id " + CRLF
				cQuery += " WHERE " + CRLF
				cQuery += " i.is_unique = 1 " + CRLF
				cQuery += " AND i.name = '"+cAliAtu+cTabGrup+"_UNQ' " + CRLF
				cQuery += " AND c.name NOT LIKE '%FILIAL%' " + CRLF
				cQuery += " AND c.name NOT LIKE '%R_E_C_D_E_L_%' " + CRLF
				DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew2,.T.,.T.)

				cNotExist := (cAliasnew2)->FiltroComparacao


				// Seleciona o menor e o maior recno da tabela da origem e define um lote de 100000 para inserir na tabela
				//cQryDad := " DECLARE @MinRecno INT = (SELECT MIN(R_E_C_N_O_) FROM "+alltrim(cBase)+".dbo."+cAliAtu+"010 WHERE D_E_L_E_T_ = ' ') "  + CRLF
				//cQryDad += " DECLARE @MaxRecno INT = (SELECT MAX(R_E_C_N_O_) FROM "+alltrim(cBase)+".dbo."+cAliAtu+"010 WHERE D_E_L_E_T_ = ' ') "  + CRLF
				//cQryDad += " DECLARE @Lote INT = 100000 "  + CRLF
				//cQryDad += " WHILE @MinRecno <= @MaxRecno "  + CRLF
				//cQryDad += " BEGIN "  + CRLF
				cQryDad := " BEGIN TRAN;"  + CRLF

				//Seleciona os dados da origem
				if lIdent
					cQryDad += " SET IDENTITY_INSERT PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+" ON; "  + CRLF
					cQryDad += " INSERT INTO PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+"( "  + CRLF
					cQryDad +=  cCampos+cSQLRec1+")"  + CRLF
					cQryDad += " SELECT "  + CRLF
					cQryDad +=  cCampos+cSQLRec1 + CRLF
					cQryDad += " FROM "  + CRLF
					cQryDad += "     "+cBase+"."+QRY_ORI->Esquema_Nome+"."+QRY_ORI->Tabela_Nome+" TAB "  + CRLF
					cQryDad += " WHERE " + CRLF
					cQryDad += "     TAB.D_E_L_E_T_ = ' ' " + CRLF
					//	cQryDad += "     AND TAB.R_E_C_N_O_ >= @MinRecno " + CRLF
					//	cQryDad += "     AND TAB.R_E_C_N_O_ < @MinRecno + @Lote " + CRLF
					//	cQryDad += cNotExist + CRLF
					cQryDad += " SET IDENTITY_INSERT PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+" OFF; "  + CRLF
				endif

				if !lIdent
					cQryDad += " INSERT INTO PROTHEUS_UNIFICADO.dbo."+cAliAtu+cTabGrup+"( "  + CRLF
					cQryDad +=  cCampos+cSQLRec1+")"  + CRLF
					cQryDad += " SELECT "  + CRLF
					cQryDad +=  cCampos+cSQLRec1  + CRLF
					cQryDad += " FROM " + CRLF
					cQryDad += "     "+ALLTRIM(cBase)+"."+ALLTRIM(QRY_ORI->Esquema_Nome)+"."+ALLTRIM(QRY_ORI->Tabela_Nome)+" TAB " + CRLF
					cQryDad += " WHERE "
					cQryDad += "     TAB.D_E_L_E_T_ = ' ' " + CRLF
					//	cQryDad += "     AND TAB.R_E_C_N_O_ >= @MinRecno " + CRLF
					//	cQryDad += "     AND TAB.R_E_C_N_O_ < @MinRecno + @Lote " + CRLF
					//	cQryDad += cNotExist + CRLF
				endif


				cQryDad += "  COMMIT; "  + CRLF      // Confirma todas as altera��es feitas dentro de uma transa��o.
				cQryDad += "  CHECKPOINT;  "  + CRLF // For�a a grava��o em disco das altera��es que est�o s� na mem�ria
				cQryDad += "  WAITFOR DELAY '00:00:05'; "  + CRLF // Delay para aliviar o log

				//cQryDad += "  SET @MinRecno = @MinRecno + @Lote "  + CRLF  // define o Recno minimo como o ultimo do lote para realizar o proximo lote
				//cQryDad += "  END "  + CRLF
				nErro := Tcsqlexec(cQryDad) // Executa a query

				CONOUT("-----------------")
				If nErro <> 0 .AND. !("PRIMARY KEY" $ SUBSTR(TcSqlError(),108,19)) // se não der erro e não for erro de chave primaria
					Conout("Erro na execução da query: "+TcSqlError(), "Atenção")
					DisarmTransaction()
					conout("Last Range "+cAliAtu )
					QRY_ORI->(DbCloseArea())
					return

				EndIf
				if nErro == 0
					conout("Tabela " + cAliAtu + ' Importada !')
				endif
				IF nErro <> 0 .AND. ("PRIMARY KEY" $ SUBSTR(TcSqlError(),108,19))
					CONOUT(cAliAtu+" PRIMARY KEY") // diz qual tabela deu erro de chave primaria
				ENDIF
				CONOUT("-----------------")
				cAliasnew  := GetNextAlias() // Redefine as querys com nov alias
				cAliasnew2 := GetNextAlias() // Redefine as querys com nov alias
				cAliasnew3 := GetNextAlias() // Redefine as querys com nov alias

			EndIf
			//endif

			QRY_ORI->(DbGoTo(nRec)) // volta para o recno da query origem
			QRY_ORI->(DbSkip())     // pula pra proxima tabela de importação
		EndDo
		QRY_ORI->(DbCloseArea())
	End Transaction

//Se houve erro
	If !Empty(cLogErr)
		Aviso('Atenção', "Houveram erros nas tabelas: "+Chr(13)+Chr(10)+cLogErr, {'Ok'}, 03)

	Else
		MsgInfo("Processo terminado!", "Atenção")
	EndIf

Return

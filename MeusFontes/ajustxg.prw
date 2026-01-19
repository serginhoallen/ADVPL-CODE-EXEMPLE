#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#Include "Totvs.ch"

// ------------------------------------------------------------------------
// |  Desenvolvido por: Sérgio Ortória Simões                             |
// |  Data: 14/05/2025                                                    |
// |  "To doente, não repara se eu espirrar."                             |
// |  Ultimo ajuste: 16/05/2025                                           |
// |  Linkedin: http://shre.ink/sergiosimoes                              | 
// ------------------------------------------------------------------------

User function AjustXG()

	local cQuery := ""
//	local nErro  := 0


	cQuery := " Erro na execução da query: Error : 257 (37000) (RC=-1) - [Microsoft][ODBC Driver 18 for SQL Server][SQL Server] A conversão implícita do tipo de dados varchar(max) em varbinary(max) não é permitida. Use a função CONVERT para executar essa consulta. "

	//alert(cQuery)

Return




User function ajustx3()

	local cQuery    := ""
	local cAliasNew := GetNextAlias()
	local cX3VALID  := ""
	local cX3REL    := ""
	local cX3INIBR  := ""
	local cX3CBOX   := ""
	local cX3F3     := ""
	local nRec      := ""
	local cGrupo    := ALLTRIM(SM0->M0_CODIGO)  // Pega o grupo de empresa


//------------------------------------------------------------------------------------------------------------------------------------|
// Dependendo do grupo de empresa que voce tiver ele determina qual base ele vai buscar a base de dados respectiva ao grupo dela      |
//|-----------------------------------------------------------------------------------------------------------------------------------|
//| Grupo 01 = CPE7XC_129811_PR_PD_23772444 |
//| Grupo 02 = PROTHEUS_HOMOLOG             |
//|-----------------------------------------|
	IF cGrupo == "01"
		cQuery := " Select * " + CRLF
		cQuery += " from CPE7XC_129811_PR_PD_23772444.dbo.SX3010  " + CRLF
	ENDIF

	IF cGrupo == "02"
		cQuery := " Select * " + CRLF
		cQuery += " from PROTHEUS_HOMOLOG.dbo.SX3010  " + CRLF
	ENDIF

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	While ! (cAliasnew)->(EoF())  // enquanto nao for o final da query

		nRec := (cAliasNew)->(RecNo())  // Pega o  recno da query

		cX3CAMP     := alltrim((cAliasNew)->X3_CAMPO) // campo para se posicionar na tabela

		// Campos da base origem para ser populados no destino
		cX3VALID    := alltrim((cAliasNew)->X3_VALID)
		cX3REL      := alltrim((cAliasNew)->X3_RELACAO)
		cX3F3       := alltrim((cAliasNew)->X3_F3)
		cX3CBOX     := alltrim((cAliasNew)->X3_CBOX)
		cX3INIBR    := alltrim((cAliasNew)->X3_INIBRW)

		if !Empty(cX3INIBR)
			DBSelectArea("SX3")
			DbSetOrder(2)
			if DbSeek(cX3CAMP)
				reclock("SX3",.F.) // Popula no destino
				SX3->X3_VALID   := cX3VALID
				SX3->X3_RELACAO := cX3REL
				SX3->X3_F3      := cX3F3
				SX3->X3_CBOX    := cX3CBOX
				SX3->X3_INIBRW  := cX3INIBR
				MSUNLOCK()
				("SX3")->(dbclosearea())
				CONOUT(cX3CAMP +" Ajustado")
			ENDIF
		endif

		(cAliasnew)->(DbGoTo(nRec)) // volta pro registro da origem
		(cAliasnew)->(DbSkip())     // pula pro proximo

	ENDDO

	U_ajustx2()  // chama o ajuste de compartilhamento da SX2

Return



user function ajustx2()


	local cQuery := ""
	local cAliasNew := GetNextAlias()
	local cX2CHAVE := ""
	local cX2MODO := ""
	local cX2MODUN := ""
	local cX2MODEMP := ""
	local nRec := ""
	local cGrupo := ALLTRIM(SM0->M0_CODIGO)

//------------------------------------------------------------------------------------------------------------------------------------|
// Dependendo do grupo de empresa que voce tiver ele determina qual base ele vai buscar a base de dados respectiva ao grupo dela      |
//|-----------------------------------------------------------------------------------------------------------------------------------|
//| Grupo 01 = CPE7XC_129811_PR_PD_23772444 |
//| Grupo 02 = PROTHEUS_HOMOLOG             |
//|-----------------------------------------|

	IF cGrupo == "01"
		cQuery := " Select * " + CRLF
		cQuery += " from CPE7XC_129811_PR_PD_23772444.dbo.SX2010  " + CRLF
	ENDIF

	IF cGrupo == "02"
		cQuery := " Select * " + CRLF
		cQuery += " from PROTHEUS_HOMOLOG.dbo.SX2010  " + CRLF
	ENDIF

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	While ! (cAliasnew)->(EoF()) // Enquanto nao for o final da query

		nRec := (cAliasNew)->(RecNo()) // Seleciona o recno da origem


		cX2CHAVE  := alltrim((cAliasNew)->X2_CHAVE) // Pega a chave para se posicionar na tabela
		//Campos da origem para popular o destino
		cX2MODO   := alltrim((cAliasNew)->X2_MODO)
		cX2MODUN  := alltrim((cAliasNew)->X2_MODOUN)
		cX2MODEMP := alltrim((cAliasNew)->X2_MODOEMP)

		if !Empty(cX2CHAVE)
			DbSelectArea("SX2")
			DbSetOrder(1)
			if DBSEEK(cX2CHAVE)
				reclock("SX2",.F.) // Popula no destino
				SX2->X2_MODO    := cX2MODO
				SX2->X2_MODOUN  := cX2MODUN
				SX2->X2_MODOEMP := cX2MODEMP
				MSUNLOCK()
				("SX2")->(dbclosearea())
				CONOUT(cX2CHAVE +" Ajustado")
			endif
		endif

		(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
		(cAliasnew)->(DbSkip())     // Pula pro proximo

	ENDDO
	U_ajustx6()  // chama o ajuste de compartilhamento da SX2

Return

user function ajustx6()


	local cQuery := ""
	local cAliasNew := GetNextAlias()
	local cX2CHAVE := ""
	local cX2MODO := ""
	local cX2MODUN := ""
	local cX2MODEMP := ""
	local nRec := ""
	local cGrupo := ALLTRIM(SM0->M0_CODIGO)

//------------------------------------------------------------------------------------------------------------------------------------|
// Dependendo do grupo de empresa que voce tiver ele determina qual base ele vai buscar a base de dados respectiva ao grupo dela      |
//|-----------------------------------------------------------------------------------------------------------------------------------|
//| Grupo 01 = CPE7XC_129811_PR_PD_23772444 |
//| Grupo 02 = PROTHEUS_HOMOLOG             |
//|-----------------------------------------|

	IF cGrupo == "01"
		cQuery := " Select * " + CRLF
		cQuery += " from CPE7XC_129811_PR_PD_23772444.dbo.SX6010  " + CRLF
	ENDIF

	IF cGrupo == "02"
		cQuery := " Select * " + CRLF
		cQuery += " from PROTHEUS_HOMOLOG.dbo.SX6010  " + CRLF
	ENDIF

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	While ! (cAliasnew)->(EoF()) // Enquanto nao for o final da query

		nRec := (cAliasNew)->(RecNo()) // Seleciona o recno da origem

		cX6VAR  := alltrim((cAliasNew)->X6_VAR) // Pega a chave para se posicionar na tabela
		//Campos da origem para popular o destino
		IF !Empty((cAliasNew)->X6_FIL)
			cX6FIL   := ALLTRIM((cAliasNew)->X6_FIL)
		else
			cX6FIL   := (cAliasNew)->X6_FIL
		endif
		cX6CONT := alltrim((cAliasNew)->X6_CONTEUD)
		cX6SPA := alltrim((cAliasNew)->X6_CONTSPA)
		cX6ENG := alltrim((cAliasNew)->X6_CONTENG)

		if !Empty(cX6VAR)
			DbSelectArea("SX6")
			DbSetOrder(1)
			if DBSEEK(cX6FIL+cX6VAR)
				reclock("SX6",.F.) // Popula no destino
				SX6->X6_CONTEUD := cX6CONT
				SX6->X6_CONTSPA := cX6SPA
				SX6->X6_CONTENG := cX6ENG
				MSUNLOCK()
				("SX6")->(dbclosearea())
				CONOUT(cX6VAR +" Ajustado")
			endif
		endif

		(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
		(cAliasnew)->(DbSkip())     // Pula pro proximo

	ENDDO

Return


//user function redroptab()
//
//
//	Local cAliasNew := GetNextAlias()
//	Local cQuery := ""
//	Local cDropQry := ""
//	local aTabC := {}
//	Local nRec      := 0
//	Local nErro    := 0
//	Local ll    := 0
//
//	cQuery := ""
//	cQuery += " SELECT " + CRLF
//	cQuery += " esquemas.Name AS Esquema_Nome, " + CRLF
//	cQuery += " tabelas.Name AS Tabela_Nome, " + CRLF
//	cQuery += " particoes.Rows AS Numero_Linhas, " + CRLF
//	cQuery += " SUM(alocacao.total_pages) * 8 AS Espaco_KB_Total, " + CRLF
//	cQuery += " SUM(alocacao.used_pages) * 8 AS Espaco_KB_Usado, " + CRLF
//	cQuery += " (SUM(alocacao.total_pages) - SUM(alocacao.used_pages)) * 8 AS Espaco_KB_Sem_Uso " + CRLF
//	cQuery += " FROM " + CRLF
//	cQuery += " PROTHEUS_HOMOLOG.sys.tables tabelas " + CRLF
//	cQuery += " INNER JOIN PROTHEUS_HOMOLOG.sys.schemas esquemas ON esquemas.schema_id = tabelas.schema_id " + CRLF
//	cQuery += " INNER JOIN PROTHEUS_HOMOLOG.sys.indexes indices ON tabelas.OBJECT_ID = indices.object_id " + CRLF
//	cQuery += " INNER JOIN PROTHEUS_HOMOLOG.sys.partitions particoes ON indices.object_id = particoes.OBJECT_ID AND indices.index_id = particoes.index_id " + CRLF
//	cQuery += " INNER JOIN PROTHEUS_HOMOLOG.sys.allocation_units alocacao ON particoes.partition_id = alocacao.container_id " + CRLF
//	cQuery += " WHERE " + CRLF
//	cQuery += " tabelas.Name NOT LIKE 'dt%' -- Ignora temporárias " + CRLF
//	cQuery += " AND tabelas.is_ms_shipped = 0 -- Ignora tabelas do sistema " + CRLF
//	cQuery += " AND indices.OBJECT_ID > 255 -- Objetos de usuário " + CRLF
//	cQuery += " AND alocacao.used_pages != 0 -- Somente tabelas com dados " + CRLF
//	cQuery += " AND tabelas.NAME >= 'AA0010' " + CRLF
//	cQuery += " AND tabelas.NAME <= 'WFQ010' " + CRLF
//	cQuery += " AND tabelas.NAME <> 'SIX010' " + CRLF
//	cQuery += " AND tabelas.NAME <> 'SIX990' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%990%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%GR0%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%PCOTMP%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%XAT%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%SX%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%TOP_SP%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%020%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%CKOCOL%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%SL2BCK%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%TMPCTA%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%Server%' " + CRLF
//	cQuery += " AND tabelas.NAME not like '%Schema%' " + CRLF
//	//cQuery += " AND tabelas.NAME > 'CT5' " + CRLF
//	cQuery += " AND LEN(tabelas.Name) = 6 " + CRLF
//	cQuery += " GROUP BY " + CRLF
//	cQuery += " tabelas.Name, esquemas.Name, particoes.Rows " + CRLF
//	cQuery += " ORDER BY " + CRLF
//	cQuery += " Esquema_Nome, Tabela_Nome " + CRLF
//	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
//
//	Do While !(cAliasnew)->(EoF())
//		nRec := (cAliasnew)->(RECNO())
//
//		cTabela := SubStr( (cAliasnew)->Tabela_Nome, 1, 3)
//
//		IF  !("SX" $ cTabela) .AND. !("FK7" $ cTabela) .AND. !("SZ1" $ cTabela)
//			DbSelectarea(cTabela)
//			DbGotop()
//			DbCloseArea()
//
//			cDropQry := "DROP TABLE "+RetSQLName(cTabela)+ " "                                                 //                                                                                                     //
//			nErro := Tcsqlexec(cDropQry) //entra na query                                                      //                                                                                                //
//			If nErro <> 0                                                                                      //                                                                //
//				Conout("Erro na execução da query: "+TcSqlError(), "Atenção")                                  //                                                                                                                    //
//				MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")                                 //                                                                                                                     //
//				DisarmTransaction()                                                                            //                                                                          //
//			EndIf
//
//			aTabC := {cTabela}
//
//			For ll:=1 to len(aTabC)
//				//CHKFILE(aTabC[ll])
//				//DbSelectarea(aTabC[ll])
//				//DbGotop()
//				//conout("Tabela " + aTabC[ll] + ' OK !')
//				//(aTabC[ll])->(dbclosearea())
//				CHECKFILE(aTabC[ll],RetSQLName(aTabC[ll]))                                                                                                                                           //
//				conout("Tabela " + aTabC[ll] + ' Re-criada !')                                                                                                                                                      //
//				(aTabC[ll])->(dbclosearea())
//			Next local
//
//
//		EndIf
//		(cAliasnew)->(dbGoto(nRec))
//
//		(cAliasnew)->(DbSkip())
//
//	enddo
//Return

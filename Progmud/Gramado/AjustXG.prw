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

	DbSelectArea("XB5")
	alert("abriu")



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
//	U_ajustx3()  // chama o ajuste de compartilhamento da SX2

Return


User function ajustx3()

	local cQuery    := ""
	local cAliasNew := GetNextAlias()
	local cX3VALID  := ""
	local cX3REL    := ""
	local cX3INIBR  := ""
	local cX3CBOX   := ""
	local cX3F3     := ""
	local cX3TAB    := ""
	local cVALTAB    := ""
	local nRec      := ""
	local lRet      := .F.
	local aTabX3    := {}
	local cSQLGroup := ""
	local cSQLDROP  := ""
	local cGrupo    := ALLTRIM(SM0->M0_CODIGO)  // Pega o grupo de empresa


//------------------------------------------------------------------------------------------------------------------------------------|
// Dependendo do grupo de empresa que voce tiver ele determina qual base ele vai buscar a base de dados respectiva ao grupo dela      |
//|-----------------------------------------------------------------------------------------------------------------------------------|
//| Grupo 01 = CPE7XC_129811_PR_PD_23772444 |
//| Grupo 02 = PROTHEUS_HOMOLOG             |
//|-----------------------------------------|
	IF cGrupo == "01"
		cSQLGroup := "010"
		cQuery := " Select * " + CRLF
		cQuery += " from CPE7XC_129811_PR_PD_23772444.dbo.SX3010  " + CRLF
	ENDIF

	IF cGrupo == "02"
		cSQLGroup := "020"
		cQuery := " Select * " + CRLF
		cQuery += " from PROTHEUS_HOMOLOG.dbo.SX3010  " + CRLF
	ENDIF

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	While ! (cAliasnew)->(EoF())  // enquanto nao for o final da query

		nRec := (cAliasNew)->(RecNo())  // Pega o  recno da query

		cX3CAMP    := alltrim((cAliasNew)->X3_CAMPO) // campo para se posicionar na tabela

		// Campos da base origem para ser populados no destino
		cSQLDROP   := alltrim((cAliasNew)->X3_ARQUIVO)+cSQLGroup
		cX3TAB     := alltrim((cAliasNew)->X3_ARQUIVO	)
		cX3ORDEM   := alltrim((cAliasNew)->X3_ORDEM	)
		cX3CAMPO   := alltrim((cAliasNew)->X3_CAMPO	)
		cX3TIPO    := alltrim((cAliasNew)->X3_TIPO	)
		cX3TAMAN   := (cAliasNew)->X3_TAMANHO
		cX3DECIM   := (cAliasNew)->X3_DECIMAL
		cX3TITUL   := alltrim((cAliasNew)->X3_TITULO	)
		cX3TITSP   := alltrim((cAliasNew)->X3_TITSPA	)
		cX3TITEN   := alltrim((cAliasNew)->X3_TITENG	)
		cX3DESCR   := alltrim((cAliasNew)->X3_DESCRIC	)
		cX3DESCS   := alltrim((cAliasNew)->X3_DESCSPA	)
		cX3DESCE   := alltrim((cAliasNew)->X3_DESCENG	)
		cX3PICTU   := alltrim((cAliasNew)->X3_PICTURE	)
		cX3VALID   := alltrim((cAliasNew)->X3_VALID	)
		cX3USADO   := alltrim((cAliasNew)->X3_USADO	)
		cX3REL     := alltrim((cAliasNew)->X3_RELACAO	)
		cX3F3      := alltrim((cAliasNew)->X3_F3	)
		cX3NIVEL   := (cAliasNew)->X3_NIVEL
		cX3RESERV  := alltrim((cAliasNew)->X3_RESERV	)
		cX3CHECK   := alltrim((cAliasNew)->X3_CHECK	)
		cX3TRIGG   := alltrim((cAliasNew)->X3_TRIGGER	)
		cX3PROPRI  := alltrim((cAliasNew)->X3_PROPRI	)
		cX3BROWSE  := alltrim((cAliasNew)->X3_BROWSE	)
		cX3VISUAL  := alltrim((cAliasNew)->X3_VISUAL	)
		cX3CONTEX  := alltrim((cAliasNew)->X3_CONTEXT	)
		cX3OBRIGA  := alltrim((cAliasNew)->X3_OBRIGAT	)
		cX3VLDUSE  := alltrim((cAliasNew)->X3_VLDUSER	)
		cX3CBOX    := alltrim((cAliasNew)->X3_CBOX	)
		cX3CBOXSP  := alltrim((cAliasNew)->X3_CBOXSPA	)
		cX3CBOXEN  := alltrim((cAliasNew)->X3_CBOXENG	)
		cX3PICTVA  := alltrim((cAliasNew)->X3_PICTVAR	)
		cX3WHEN    := alltrim((cAliasNew)->X3_WHEN	)
		cX3INIBRW  := alltrim((cAliasNew)->X3_INIBRW	)
		cX3GRPSXG  := alltrim((cAliasNew)->X3_GRPSXG	)
		cX3FOLDER  := alltrim((cAliasNew)->X3_FOLDER	)
		cX3PYME    := alltrim((cAliasNew)->X3_PYME	)
		cX3CONDS   := alltrim((cAliasNew)->X3_CONDSQL	)
		cX3CHKSQ   := alltrim((cAliasNew)->X3_CHKSQL	)
		cX3IDXSR   := alltrim((cAliasNew)->X3_IDXSRV	)
		cX3ORTOG   := alltrim((cAliasNew)->X3_ORTOGRA	)
		cX3IDXFL   := alltrim((cAliasNew)->X3_IDXFLD	)
		cX3TELA    := alltrim((cAliasNew)->X3_TELA	)
		cX3PICBRV  := alltrim((cAliasNew)->X3_PICBRV	)
		cX3AGRUP   := alltrim((cAliasNew)->X3_AGRUP	)
		cX3POSLGT  := alltrim((cAliasNew)->X3_POSLGT	)
		cX3MODAL   := alltrim((cAliasNew)->X3_MODAL	)

		if !Empty(cX3INIBR)
			DBSelectArea("SX3")
			DbSetOrder(2)
			if DbSeek(cX3CAMPO)
				reclock("SX3",.F.) // Popula no destino
				SX3->X3_ARQUIVO := cX3TAB   
				SX3->X3_ORDEM := cX3ORDEM 
				SX3->X3_CAMPO := cX3CAMPO 
				SX3->X3_TIPO := cX3TIPO  
				SX3->X3_TAMANHO := cX3TAMAN 
				SX3->X3_DECIMAL := cX3DECIM 
				SX3->X3_TITULO := cX3TITUL 
				SX3->X3_TITSPA := cX3TITSP 
				SX3->X3_TITENG := cX3TITEN 
				SX3->X3_DESCRIC := cX3DESCR 
				SX3->X3_DESCSPA := cX3DESCS 
				SX3->X3_DESCENG := cX3DESCE 
				SX3->X3_PICTURE := cX3PICTU 
				SX3->X3_VALID := cX3VALID 
				SX3->X3_USADO := cX3USADO 
				SX3->X3_RELACAO := cX3REL   
				SX3->X3_F3 := cX3F3    
				SX3->X3_NIVEL := cX3NIVEL 
				SX3->X3_RESERV := cX3RESERV
				SX3->X3_CHECK := cX3CHECK 
				SX3->X3_TRIGGER := cX3TRIGG 
				SX3->X3_PROPRI := cX3PROPRI
				SX3->X3_BROWSE := cX3BROWSE
				SX3->X3_VISUAL := cX3VISUAL
				SX3->X3_CONTEXT := cX3CONTEX
				SX3->X3_OBRIGAT := cX3OBRIGA
				SX3->X3_VLDUSER := cX3VLDUSE
				SX3->X3_CBOX := cX3CBOX  
				SX3->X3_CBOXSPA := cX3CBOXSP
				SX3->X3_CBOXENG := cX3CBOXEN
				SX3->X3_PICTVAR := cX3PICTVA
				SX3->X3_WHEN := cX3WHEN  
				SX3->X3_INIBRW := cX3INIBRW
				SX3->X3_GRPSXG := cX3GRPSXG
				SX3->X3_FOLDER := cX3FOLDER
				SX3->X3_PYME := cX3PYME  
				SX3->X3_CONDSQL := cX3CONDS 
				SX3->X3_CHKSQL := cX3CHKSQ 
				SX3->X3_IDXSRV := cX3IDXSR 
				SX3->X3_ORTOGRA := cX3ORTOG 
				SX3->X3_IDXFLD := cX3IDXFL 
				SX3->X3_TELA := cX3TELA  
				SX3->X3_PICBRV := cX3PICBRV
				SX3->X3_AGRUP := cX3AGRUP 
				SX3->X3_POSLGT := cX3POSLGT
				SX3->X3_MODAL := cX3MODAL 
				MSUNLOCK()
				("SX3")->(dbclosearea())
				CONOUT(cX3CAMP +" Ajustado")
			ENDIF
		endif


		(cAliasnew)->(DbGoTo(nRec)) // volta pro registro da origem
		(cAliasnew)->(DbSkip())     // pula pro proximo

	ENDDO

	(cAliasnew)->(DbCloseArea())

	lRet := recdroptab()

	IF lRet
		//	U_ajustx6()  // chama o ajuste de compartilhamento da SX2
	ENDIF

	IF !lRet
		return
	ENDIF
Return


static function recdroptab()

	local cGrupo := ALLTRIM(SM0->M0_CODIGO)  // Pega o grupo de empresa
	local cX3TAB := "" // Pega o grupo de empresa
	local cQuery := "" // Pega o grupo de empresa
	local cDropQry := "" // Pega o grupo de empresa
	local nErro  := 0 // Pega o grupo de empresa
	local cAliasnew  := GetNextAlias()// Pega o grupo de empresa


//------------------------------------------------------------------------------------------------------------------------------------|
// Dependendo do grupo de empresa que voce tiver ele determina qual base ele vai buscar a base de dados respectiva ao grupo dela      |
//|-----------------------------------------------------------------------------------------------------------------------------------|
//| Grupo 01 = CPE7XC_129811_PR_PD_23772444 |
//| Grupo 02 = PROTHEUS_HOMOLOG             |
//|-----------------------------------------|
	IF cGrupo == "01"
		cSQLGroup := "010"
		cQuery := " select  DISTINCT X3_ARQUIVO " + CRLF
		cQuery += " from CPE7XC_129811_PR_PD_23772444.dbo.SX3010  " + CRLF
	ENDIF

	IF cGrupo == "02"
		cSQLGroup := "020"
		cQuery := " select  DISTINCT X3_ARQUIVO " + CRLF
		cQuery += " from PROTHEUS_HOMOLOG.dbo.SX3010  " + CRLF
	ENDIF
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	While ! (cAliasnew)->(EoF())  // enquanto nao for o final da query

		nRec := (cAliasNew)->(RecNo())  // Pega o  recno da query
		cSQLDROP := alltrim((cAliasNew)->X3_ARQUIVO)+cSQLGroup
		cX3TAB   := alltrim((cAliasNew)->X3_ARQUIVO)

		DbSelectarea(cX3TAB)                                                                       //                                                                        //
		DbGotop()                                                                                  //                                                            //
		DbCloseArea()                                                                              //
		cDropQry := "DROP TABLE "+cSQLDROP+" "                                                     //                                                                                                     //
		nErro := Tcsqlexec(cDropQry) //entra na query                                            //                                                                                                //
		If nErro <> 0                                                                              //                                                                //
			Conout("Erro na execução da query: "+TcSqlError(), "Atenção")                          //                                                                                                                    //
			MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")                         //                                                                                                                     //
			DisarmTransaction()                                                                    //
			QRY_ORI->(DbCloseArea())                                                               //
			return .F.                                                                              //                                                                          //
		EndIf                                                                                      //                                                        //
		if nErro == 0                                                                              //                                                                //
			CHKFILE(cX3TAB)
			DbSelectArea(cTabela)
			DbGotop()                                                                                                                                                            //
			conout("Tabela " + cX3TAB + ' Recriada!')                                                                                                                                                      //
			(cX3TAB)->(dbclosearea())                                                                                                                                                      //
		endif

		(cAliasnew)->(DbGoTo(nRec)) // volta pro registro da origem
		(cAliasnew)->(DbSkip())     //

	ENDDO

	(cAliasnew)->(DbCloseArea())

return .T.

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
		cX6TIPO := alltrim((cAliasNew)->X6_TIPO)
		cX6SPA := alltrim((cAliasNew)->X6_CONTSPA)
		cX6ENG := alltrim((cAliasNew)->X6_CONTENG)

		if !Empty(cX6VAR)
			DbSelectArea("SX6")
			DbSetOrder(1)
			if DBSEEK(avkey(cX6FIL,"X6_FIL")+avkey(cX6VAR,"X6_VAR"))
				reclock("SX6",.F.) // Popula no destino
				SX6->X6_CONTEUD := cX6CONT
				SX6->X6_TIPO    := cX6TIPO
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

//	u_ajustx7()

Return

user function ajustx7()


	local cQuery := ""
	local cAliasNew := GetNextAlias()
	local cX7CHAVE := ""
	local cX7MODO := ""
	local cX7MODUN := ""
	local cX7MODEMP := ""
	local nRec := ""
	local cGrupo := ALLTRIM(SM0->M0_CODIGO)

//-----------------------------------------------------------------------------------------------------
// Dependendo do grupo de empresa que voce tiver ele determina qual base ele vai buscar a base de dados
//|----------------------------------------------------------------------------------------------------
//| Grupo 01 = CPE7XC_129811_PR_PD_23772444 |
//| Grupo 02 = PROTHEUS_HOMOLOG             |
//|-----------------------------------------|

	IF cGrupo == "01"
		cQuery := " Select * " + CRLF
		cQuery += " from CPE7XC_129811_PR_PD_23772444.dbo.SX7010  " + CRLF
	ENDIF

	IF cGrupo == "02"
		cQuery := " Select * " + CRLF
		cQuery += " from PROTHEUS_HOMOLOG.dbo.SX7010  " + CRLF
	ENDIF

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	While ! (cAliasnew)->(EoF()) // Enquanto nao for o final da query

		nRec := (cAliasNew)->(RecNo()) // Seleciona o recno da origem
		cX7CAMPO  :=  alltrim((cAliasNew)->X7_CAMPO)
		cX7SEQ    :=  alltrim((cAliasNew)->X7_SEQUENC)
		cX7REGRA  :=  alltrim((cAliasNew)->X7_REGRA)
		cX7CDOM   :=  alltrim((cAliasNew)->X7_CDOMIN)
		cX7TIPO	  :=  alltrim((cAliasNew)->X7_TIPO)
		cX7SEEK	  :=  alltrim((cAliasNew)->X7_SEEK)
		cX7ALIAS  :=  alltrim((cAliasNew)->X7_ALIAS)
		cX7ORDEM  :=  (cAliasNew)->X7_ORDEM
		cX7CHAVE  :=  alltrim((cAliasNew)->X7_CHAVE)
		cX7CONDIC :=  alltrim((cAliasNew)->X7_CONDIC)

		if !Empty(cX7CAMPO)
			DbSelectArea("SX7")
			DbSetOrder(1)
			if DBSEEK(cX7CAMPO+cX7SEQ)
				reclock("SX7",.F.) // Popula no destino
				SX7->X7_CAMPO  := cX7CAMPO
				SX7->X7_SEQUENC:= cX7SEQ
				SX7->X7_REGRA  := cX7REGRA
				SX7->X7_CDOMIN := cX7CDOM
				SX7->X7_TIPO   := cX7TIPO
				SX7->X7_SEEK   := cX7SEEK
				SX7->X7_ALIAS  := cX7ALIAS
				SX7->X7_ORDEM  := cX7ORDEM
				SX7->X7_CHAVE  := cX7CHAVE
				SX7->X7_CONDIC := cX7CONDIC
				MSUNLOCK()
				("SX7")->(dbclosearea())
				CONOUT(cX7CAMPO +" Ajustado na SX7")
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

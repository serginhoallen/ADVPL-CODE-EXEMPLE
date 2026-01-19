#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#Include "Totvs.ch"

// ------------------------------------------------------------------------
// |  Desenvolvido por: Sérgio Ortória Simões                             |
// |  Data: 20/05/2025                                                    |
// |  " Bom dia! Você ta bem? "                                           |
// |  Linkedin: http://shre.ink/sergiosimoes                              |
// ------------------------------------------------------------------------ 


user Function altfil()

	Local cQuery    := ""
	Local nRec      := 0
	Local nErro     := 0
	//Local cCmpAlias := ""
	Local cQry      := ""
	Local cQryCamp  := ""
	Local cTabView  := ""
	Local cFilCamp  := ""
	Local cAliasTab := GetNextAlias()
	Local cAliasCam := GetNextAlias()
	Local cAliasFil := GetNextAlias()

	// Query para buscar as tabelas padrão que possuem campo filial
	cQuery := " SELECT " + CRLF
	cQuery += " ROW_NUMBER() OVER (ORDER BY t.name, c.name) AS RECNO, " + CRLF
	cQuery += " t.name AS Tabela, " + CRLF
	cQuery += " c.name AS Campo " + CRLF
	cQuery += " FROM " + CRLF
	cQuery += " PROTHEUS_UNIFICADO.sys.tables t " + CRLF
	cQuery += " INNER JOIN PROTHEUS_UNIFICADO.sys.columns c ON t.object_id = c.object_id " + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " t.is_ms_shipped = 0 " + CRLF
	cQuery += " AND LEN(t.name) <= 6 " + CRLF
	cQuery += " AND c.name LIKE '%_FILIAL' " + CRLF
	cQuery += " ORDER BY " + CRLF
	cQuery += " t.name; " + CRLF
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTab,.T.,.T.)

	Do While !(cAlizsTab)->(EoF())

		nRec      := (cAliasTab)->RECNO           // Pego o recno para me reposicionar na tabela posteriormente
		cTabView  := Alltrim((cAliasTab)->Tabela) // Tabela do campo filial
		cFilCamp  := Alltrim((cAliasTab)->Campo)  // Campo filial

		// Verifica se tem campos filial na tabela (Ve se tem registro)
		cQuery := "SELECT COUNT("+cFilCamp+") AS COUNTFIL FROM PROTHEUS_UNIFICADO.dbo."+cTabView+" "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCam,.T.,.T.)

		if (cAliasCam)->COUNTFIL > 1

			// Ve quantos registros tem na tabela com a filial 0101
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0101';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				// Faz a troca dos campos filial = 0101 para 010101 da tabela posicionada
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '012001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0101'; " + CRLF
				nErro := Tcsqlexec(cQryCamp) //Roda o update na query
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção") // Se der erro
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0102
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0102';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '012002' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0102'; " + CRLF
				nErro := Tcsqlexec(cQryCamp) 
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção") // Se der erro
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0103
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0103';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '012003' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0103'; " + CRLF
				nErro := Tcsqlexec(cQryCamp)  
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção") 
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias
		
			// Ve quantos registros tem na tabela com a filial 0201
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0201';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '022001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0201'; " + CRLF
				nErro := Tcsqlexec(cQryCamp) 
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")  
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0301
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0301';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '032001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0301'; " + CRLF
				nErro := Tcsqlexec(cQryCamp)  
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")  
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0401
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0401';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '042001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0401'; " + CRLF
				nErro := Tcsqlexec(cQryCamp)  
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")  
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0501
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0501';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '052001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0501'; " + CRLF
				nErro := Tcsqlexec(cQryCamp)  
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção") // Se der erro
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0601
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0601';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '062001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0601'; " + CRLF
				nErro := Tcsqlexec(cQryCamp) 
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")  
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0701
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0701';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '072001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0701'; " + CRLF
				nErro := Tcsqlexec(cQryCamp)  
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")  
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0801
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0801';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '082001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0801'; " + CRLF
				nErro := Tcsqlexec(cQryCamp) 
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção") 
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 0901
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '0901';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
 				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '092001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '0901'; " + CRLF
				nErro := Tcsqlexec(cQryCamp)  
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")  
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			// Ve quantos registros tem na tabela com a filial 1001
			cQry := " SELECT COUNT(*) AS Registros_Alteraveis  " + CRLF
			cQry += " FROM  "  + cTabView + " " + CRLF
			cQry += " WHERE "  + cFilCamp + " = '1001';  " + CRLF
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
			if (cAliasFil)->Registros_Alteraveis > 1
				cQryCamp := " UPDATE "+cTabView+" " + CRLF
				//cQryCamp += " SET "+cFilCamp+  " = '102001' " + CRLF  // TEM QUE DEFINIR A UNIDADE DE NEGOCIO
				cQryCamp += " WHERE "+cFilCamp+" = '1001'; " + CRLF
				nErro := Tcsqlexec(cQryCamp) 
				If nErro <> 0
					MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção")  
					DisarmTransaction()
				EndIf

			endif

			cAliasFil := GetNextAlias() // Pego um novo alias

			DBSelectArea(cAliasTab)     // Volto pra tabela de campos
			(cAliasTab)->(dbGoto(nRec)) // Me posiciono onde parou

		EndIf

		cAliasCam := GetNextAlias() // Pego um novo alias

		(cAliasTab)->(DbSkip())     // Pulo pro proximo registro

	EndDo

Return

#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#include 'tbiconn.ch'
#Include "TopConn.ch"


//--------------------------------------------------------------------
/*
/{Protheus.doc} F677FilBrw
Ponto de entrada para filtro de tela FINA677
Manutenção de prestação de contas de viagem.

@author Isaias Gravatal
@since  09/03/2024
@obs    
@version 1.0
/
*/
//--------------------------------------------------------------------


user function F677FilBrw()

	Local cQuery  := ""
	Local cViagem := ""
	Local cTmp 	  := GetNextAlias()

	cQuery += "SELECT DISTINCT "									+ CRLF
	cQuery += "  RD0.RD0_CODIGO " 									+ CRLF
	cQuery += ", FLD.FLD_VIAGEM " 									+ CRLF
	cQuery += ", FLD.FLD_PARTIC " 									+ CRLF
	cQuery += ", FLD.FLD_SOLIC " 									+ CRLF
	cQuery += " FROM " + RetSqlName("RD0") + " RD0 "				+ CRLF
	cQuery += " INNER JOIN " + RetSqlName("FLD") + " FLD "			+ CRLF
	cQuery += " 	ON 1 = 1 "										+ CRLF
	cQuery += " 	AND FLD.FLD_FILIAL = '" + xFilial("FLD") + "'" 	+ CRLF
	cQuery += " 	AND FLD.FLD_SOLIC = RD0.RD0_CODIGO"				+ CRLF
	cQuery += " WHERE 1 = 1	"										+ CRLF
	cQuery += "		AND RD0.RD0_USER = '"+ __cUserId+"' "			+ CRLF
	cQuery += "		AND RD0.D_E_L_E_T_ = ' '  "						+ CRLF

	cQuery := ChangeQuery(cQuery)

	//Verifica se há conexão em aberto, caso haja feche.
	IF Select(cTmp)>0
		dbSelectArea(cTmp)
		(cTmp)->(dbCloseArea())
	EndIf

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),(cTmp),.T.,.T.)

	While !(cTmp)->(EoF())
		If Empty(cViagem)
			cViagem += (cTmp)->FLD_VIAGEM
		Else
			cViagem += "|" + (cTmp)->FLD_VIAGEM
		EndIf
		(cTmp)->(dbSkip())
	EndDo

	(cTmp)->(dbCloseArea())

	cRetFil :=  "( FLF_FILIAL == '" + xFilial('FLF') + "'  .And. FLF_VIAGEM $ '" + cViagem + "' ).Or. (" + cFiltro + ")"

Return(cRetFil)

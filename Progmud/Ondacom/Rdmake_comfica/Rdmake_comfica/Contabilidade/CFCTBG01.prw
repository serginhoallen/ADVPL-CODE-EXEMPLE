#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "Report.ch"
#Include "Rwmake.ch"
#Include "Topconn.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"

User Function CFCTBG01(cTipoImp)
	Local nValor := 0
	Local cQuery := ""

	cQuery := "SELECT E1_VALOR FROM "+RetSqlName("SE1")+" SE1 WHERE SE1.D_E_L_E_T_ <> '*' "
	cQuery += "AND E1_FILIAL = '"+SE1->E1_FILIAL+"'"
	cQuery += "AND E1_NUM = '"+SE1->E1_NUM+"'"
	cQuery += "AND E1_PREFIXO = '"+SE1->E1_PREFIXO+"'"
	cQuery += "AND E1_CLIENTE = '"+SE1->E1_CLIENTE+"'"
	cQuery += "AND E1_LOJA = '"+SE1->E1_LOJA+"'"
	cQuery += "AND E1_TIPO = '"+cTipoImp+"'"

	Iif(Select("WRKSE1")>0,WRKSE1->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"WRKSE1",.F.,.T.)
	WRKSE1->(dbGoTop())

	If WRKSE1->(!EoF())
		nValor := WRKSE1->E1_VALOR
	EndIf

Return(nValor)

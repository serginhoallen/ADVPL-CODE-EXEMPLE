#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

user function DWPAUX03()

	Local cAliasZY := GetNextAlias()

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"	
	

	cQuery := " SELECT * "
	cQuery += " FROM " + RetSqlTab("SD2") 
	cQuery += " WHERE D_E_L_E_T_ = '' "
	cQuery += "   AND D2_CLIENTE = '010942' "
	cQuery += "   AND D2_EMISSAO between '20170101' and '20171231' "	 

	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasZY,.F.,.F.)
	Do While !(cAliasZY)->(Eof())
		DbSelectArea("SZY")
		If Reclock("SZY", .T.)
			szy -> zy_filial := xFilial("SZY")
		   	szy -> zy_cli    := (cAliasZY)->D2_CLIENTE
			szy -> zy_loja   := (cAliasZY)->D2_LOJA
			szy -> zy_ano    := strzero(year(stod((cAliasZY)->D2_EMISSAO)),4)
			szy -> zy_mes    := strzero(month(stod((cAliasZY)->D2_EMISSAO)),2)
			szy -> zy_grupo  := (cAliasZY)->D2_GRUPO
			szy -> zy_subgpo := FBUSCACPO("SB1",1,xFilial("SB1")+(cAliasZY)->d2_cod,"B1_SUBGPO")
			szy -> zy_nomcli := posicione("SA1",1,xFilial("SA1")+(cAliasZY)->D2_CLIENTE+(cAliasZY)->D2_LOJA,"A1_NOME")
			szy -> zy_litros := (cAliasZY)->D2_QTSEGUM
			szy -> zy_valor  := (cAliasZY)->D2_TOTAL
			szy -> zy_ref    := "S"
			msunlock("SZY")
			MsUnlock()
		EndIf
		(cAliasZY)->(DbSkip())
	End Do
	RESET ENVIRONMENT
return
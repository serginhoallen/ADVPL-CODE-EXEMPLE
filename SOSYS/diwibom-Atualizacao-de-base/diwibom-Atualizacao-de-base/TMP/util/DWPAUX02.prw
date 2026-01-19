#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

user function DWPAUX02()

	Local cAliasZY := GetNextAlias()

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"	
	
	cQuery := " SELECT ZY_CLI, ZY_LOJA, SUM(ZY_LITROS) ZY_LITROS "
	cQuery += " FROM " + RetSqlTab("SZY") 
	cQuery += " WHERE D_E_L_E_T_ = '' "
	//cQuery += "   AND ZY_ANO = '2019'"
	//cQuery += "   AND ZY_ANO = '2020'" 
	//cQuery += "   AND ZY_ANO = '2021'" //20210210 - Marchi
	//cQuery += "   AND ZY_ANO = '2022'" //20220414 - Marcelo
	//cQuery += "   AND ZY_ANO = '2023'" //20230214 - Marcelo
	cQuery += "   AND ZY_ANO = '2024'" //20240102
	cQuery += "   AND ZY_CLI = '005136' "
	cQuery += " GROUP BY ZY_CLI, ZY_LOJA "

	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasZY,.F.,.F.)
	Do While !(cAliasZY)->(Eof())
		DbSelectArea("SA1")
		DbSeek(xFilial("SA1") + (cAliasZY)->ZY_CLI + (cAliasZY)->ZY_LOJA)
		If SA1->A1_COD + SA1->A1_LOJA == (cAliasZY)->ZY_CLI + (cAliasZY)->ZY_LOJA
			If Reclock("SA1", .F.)
				//SA1->A1_LITRAGN := (cAliasZY)->ZY_LITROS
				//SA1->A1_LITRAG3 := (cAliasZY)->ZY_LITROS
				//SA1->A1_LITRAG2 := (cAliasZY)->ZY_LITROS  //20210210 - Marchi
				//SA1->A1_LITRAG1 := (cAliasZY)->ZY_LITROS  //20220414 - Marcelo
				//SA1->A1_LITRAG4 := (cAliasZY)->ZY_LITROS  //20230214 - Marcelo
				SA1->A1_LITRAG5 := (cAliasZY)->ZY_LITROS //20240102
				MsUnlock()
			EndIf
		EndIf
		(cAliasZY)->(DbSkip())
	End Do
	
RESET ENVIRONMENT

return

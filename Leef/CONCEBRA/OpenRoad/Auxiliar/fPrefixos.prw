#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào  ¦ fPrefixos¦ Autor ¦ Joao Elso          ¦ Data ¦ 2019/12/16 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para retornar os prefixos e descricoes (ZZE)     	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fPrefixos(cPreDe,cPreAte)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local Prefixo := ""
	local Descricao := ""
	
	local aPrefixos := {}
	
	cQuery := "SELECT ZZF.ZZF_PREFIX, ZZF.ZZF_DESC " + cEoL
	cQuery += "FROM "+RetSqlName("ZZF")+" ZZF" + cEoL
	cQuery += "WHERE ZZF.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND ZZF.ZZF_PREFIX BETWEEN '"+cPreDe+"' AND '"+cPreAte+"'" + cEoL
	cQuery += "ORDER BY ZZF_ORDEM"+ cEoL

	MemoWrite("C:\temp\fPrefixos.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZF") > 0                       
		XZZF->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZF" 
	
	while XZZF->(!Eof())
		Prefixo := XZZF->ZZF_PREFIX
		Descricao := XZZF->ZZF_DESC
		
		aAdd(aPrefixos,{Prefixo,Descricao})

		XZZF->(DbSkip())
	enddo
	
	
return aPrefixos

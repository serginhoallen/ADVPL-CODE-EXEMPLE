#INCLUDE "TOTVS.CH"

User Function MTA103MNU
//.Customizações do cliente 
// SetKey(K_SH_F9, {|| U_P3gaJ5on() })
//	local lUsrLeef := ('leef'$lower(PswChave(RetCodUsr()))) //Retorna o nome do usuário
	Local lPegJson := Findfunction("U_P3gaJ5on")
	Local lPegXml  := Findfunction("U_XMLeef")
	if lPegXml
		aAdd(aRotina,{ "(e)Importar XML(Pre-Nota)", "U_XMLeef()", 0 , 2, 0, .F.})
	endif
	if (cEmpAnt == '05' .or.  cEmpAnt == '01' .or.  cEmpAnt == '02') .and. lPegJson
		aAdd(aRotina,{ "(e)Importar Json", "U_P3gaJ5on(.T.)", 0 , 2, 0, .F.})
		//if lUsrLeef
	//		aAdd(aRotina,{ "(e)Excel 33", "U_fwprtxlsx()", 0 , 2, 0, .F.})
//		Endif'
	endif
Return

/*
User Function MA103OPC()
Local aRet := {}
SetKey(K_SH_F9, {|| U_P3gaJ5on() })
//aAdd(aRet,{"Import Json", "U_P3gaJ5on", 0, 5})
Return aRet
*/


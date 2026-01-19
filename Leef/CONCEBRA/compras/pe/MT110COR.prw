/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT110COR  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Manipula o Array com as regras e cores da Mbrowse			  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


User function MT110COR 
	local gwCores := PARAMIXB[1]
	local lRAprSC := GetMV("MV_XAPRSC",,.F.)

	if	!lRAprSC
		return gwCores
	endif

	for xCount := 1 to len(gwCores)
		if alltrim(gwCores[xCount][2]) =  'ENABLE'
			gwFiltro := gwCores[xCount][1]
			gwFiltro += '.AND. (alltrim(C1_XSTAP) == "0" .OR. Empty(C1_XSTAP))'
			gwCores[xCount][1] := gwFiltro
		endif
	next xCount

	aAdd(gwCores,{ 'alltrim(C1_XSTAP) == "1"' , "BR_MARRON_OCEAN"})
	aAdd(gwCores,{ 'alltrim(C1_XSTAP) == "2"' , "BR_CANCEL"})
return gwCores
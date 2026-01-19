

user function fVerMoeda(gwData,gwMoeda)
	local aArea := getArea()
	local SM2Moeda := "M2_MOEDA" + cValtoChar(gwMoeda)
	local NomeMoeda := getMv("MV_MOEDA" + cValtoChar(gwMoeda))
	local lRet := .T.
	
	if Type("gwDLast") <> 'D'
		public gwDLast := StoD("")
	endif
	
	if gwDLast == gwData
		restArea(aArea)
		return .T.
	endif
	
	DbSelectArea("SM2")
	SM2->(DbSetOrder(1))//M2_DATA, R_E_C_N_O_, D_E_L_E_T_
	
	if SM2->(DbSeek(gwData))
	if &SM2Moeda <> 0
		lRet := .T.
	else
		MsgInfo("Moeda "+cValtoChar(gwMoeda)+"-"+NomeMoeda+" não cadastrada no dia "+DtoC(gwData),"Moeda nao Cadastrada (fVerMoeda)")
		gwDLast := gwData
		lRet := .F.
	endif
	
	else
		MsgInfo("Moeda "+cValtoChar(gwMoeda)+"-"+NomeMoeda+" não cadastrada no dia "+DtoC(gwData),"Moeda nao Cadastrada (fVerMoeda)")
		gwDLast := gwData
		lRet := .F.
	endif
	restArea(aArea)
return lRet
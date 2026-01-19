User Function FA100TRF
	local lRet := .T.
	local gwBcoOrg 	:= PARAMIXB[1]
	local gwAgOrg 	:= PARAMIXB[2]
	local gwCtOrg 	:= PARAMIXB[3]
	local gwNatOrg	:= PARAMIXB[12]
	local gwBcoDst 	:= PARAMIXB[4]
	local gwAgDst 	:= PARAMIXB[5]
	local gwCtDst	:= PARAMIXB[6]
	local gwNatDst	:= PARAMIXB[13]
	local gwTipo 	:= PARAMIXB[7]
	local gwDoc		:= PARAMIXB[8]
	local gwValor	:= PARAMIXB[9]
	local gwHist	:= PARAMIXB[10]
	local gwDtMov	:= PARAMIXB[16]
	local gwBenef	:= PARAMIXB[11]




	lRet := U_ValTsr(PARAMIXB)


return lRet
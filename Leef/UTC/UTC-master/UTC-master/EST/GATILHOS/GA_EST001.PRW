//Bibliotecas
#Include "Protheus.ch"
User Function gA2_LOJA()
	Local lRet := .T.
	Local oModel    := FWModelActive()
	Local cA2_LOJA    := oModel:GetValue('SA2MASTER','A2_LOJA')
	oModel:SetValue('SA2MASTER','A2_LOJA',PadL(Alltrim(cA2_LOJA), 2, '0'))
Return lRet
User Function gA2_INDCP()
	Local lRet := .T.
	Local oModel    := FWModelActive()
	Local cA2_INDCP   := oModel:GetValue('SA2MASTER','A2_INDCP')

	If Empty(cA2_INDCP)
		cA2_INDCP='1'
	EndIf
	oModel:SetValue('SA2MASTER','A2_INDCP',cA2_INDCP)
Return lRet
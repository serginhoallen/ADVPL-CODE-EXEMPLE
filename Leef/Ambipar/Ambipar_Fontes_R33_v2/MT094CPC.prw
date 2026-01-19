#include 'protheus.ch'
#include 'parmtype.ch'

user function MT094CPC()

	Local cCampos := SuperGetMV('ZZ_CPCMT94',,'C7_CC|C7_ITEMCTA|C7_CLVL|C7_CONTA|C7_OBS' )
	
return (cCampos)
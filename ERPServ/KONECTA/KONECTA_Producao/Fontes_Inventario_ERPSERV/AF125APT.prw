#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} AF125APT
Ponto de Entrada para manipulação dos aprovadores na Transferência
@author  Totvs
@since   21/05/2024
@obs 	 Konecta
@version P12
/*/
//-------------------------------------------------------------------

User Function AF125APT()

Local aEmailEsp := {}
Local cAprAFT		:= GETMV('MV_XAPRAFT')
Local aAllusers := FWSFALLUSERS({cAprAFT})

aADD(aEmailEsp,{aAllusers[1][5],cAprAFT})

return aEmailEsp

#Include "Totvs.ch"
#Include "FWMVCDef.ch"
#include "protheus.ch"


User Function MT140COR()
	Local aLegenda  := aClone(PARAMIXB[1])//..Customização do cliente

	AINS(aLegenda,1)
	aLegenda[1]:={'BR_PRETO','TESTE GURIS','Alltrim(F1_FORNECE)=="002"'}


Return( aLegenda )


User Function MT103LEG()

	Local aLegenda  := aClone(PARAMIXB[1])//..Customização do cliente

	AINS(aLegenda,1)
	aLegenda[1]:={'BR_PRETO','TESTE GURIS'}


Return( aLegenda )

User Function MT103COR()
 
  Local aNewCores := PARAMIXB[1]
   
  aAdd(aNewCores,{ 'Alltrim(SF1->F1_FORNECE)=="002" ', 'BR_PRETO'}) //Documento Nova cor
 
Return aNewCores

User Function M103BROW()
	alert("oi")
Return

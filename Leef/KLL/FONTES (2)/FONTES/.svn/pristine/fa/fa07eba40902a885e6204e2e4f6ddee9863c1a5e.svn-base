#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLF040
Rotinas auxiliares da KLLR040

@type function
@author Rafael Scheibler
@since 23/03/2020
@version P12.1.25

@return nil
/*/

user function TrbCria()

Local cRet 		:= ""
Local cParam	:= UPPER(GETMV("ES_CRIAT"))

if empty(cParam)
	cParam := "SCK0000001"
	PUTMV("ES_CRIAT",cParam)
	cRet := cParam
else
	cParam := UPPER(soma1(cParam))
	PUTMV("ES_CRIAT",cParam)
	cRet := cParam
endif

return cRet
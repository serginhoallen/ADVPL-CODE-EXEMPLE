#include 'totvs.ch'
#include "rwmake.ch"

User Function Ct102Carr()

//retorno da rotina nOpc,dDataLanc,cLote,cSubLote,cDoc
	Local nOpcRot  := PARAMIXB[1]
	// Local dDataLancRot  := PARAMIXB[2]
	// Local cLoteRot  := PARAMIXB[3]
	// Local cSubLoteRot  := PARAMIXB[4]
	// Local cDocRot  := PARAMIXB[5]

	if nOpcRot == 7
		TMP->CT2_TPSALD := '9'
	endif
Return

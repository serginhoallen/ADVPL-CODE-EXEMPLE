#include 'protheus.ch'
#include 'RPTDEF.ch'
 
/*/{Protheus.doc} SPDNFDANF
Ponto foi criado para atender a necessidade de impressão da DANFE automático após monitoramento e caso a NFe esteja autorizada.
@since 26/08/2020
/*/
// MACHADO 27/05/21
user function SPDNFDANF
    local cNota      := ParamIXB[1]
    local cSerie     := ParamIXB[2]
    local cChaveNfe  := ParamIXB[3]
    local cIdEnt     := ParamIXB[4]
    local cClieFor   := ParamIXB[5]
    local cLoja      := ParamIXB[6]
	local aSpdArea   := getarea()
	Local lEntra:=.T.
	Local nlk:=0
	//
	for nlk:=1 to len(ProcName())
		if 'MONITORUPD' $ ProcName(nlk)
			lEntra:=.F.
		endif
	NExt nlk
	if lEntra
		U_ENVEMAIL()
	endif
	restarea(aSpdArea)
return nil

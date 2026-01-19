#include 'protheus.ch'
#include 'RPTDEF.ch'
 
/*/{Protheus.doc} SPDNFDANF
Ponto foi criado para atender a necessidade de impressão da DANFE automático após monitoramento e caso a NFe esteja autorizada.
@since 26/08/2020
/*/
// MACHADO 27/05/21
user function SPDNFDANF
	Local lEntra:=.T.
	Local nlk:=0
	for nlk:=1 to len(ProcName())
		if 'MONITORUPD' $ ProcName(nlk)
			lEntra:=.F.
		endif
	NExt nlk
	//CONOUT('[BOL+DFE] SPDNFDANF '+TIME())
	if lEntra
		U_ENVEMAIL()
	endif
return nil

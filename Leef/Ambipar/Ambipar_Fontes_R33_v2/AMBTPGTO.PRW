#include "protheus.ch"

User Function TSTPGTO(cModelo)
	cModelo := Alltrim(cModelo)
Return( IIf(cModelo $ "01", "CC ", IIf(cModelo $ "13", "CCS", IIf(cModelo $ "11", "FGT", IIf(cModelo $ "31", "COB", IIf(cModelo $ "03", "DOC", "ERR"))))) )
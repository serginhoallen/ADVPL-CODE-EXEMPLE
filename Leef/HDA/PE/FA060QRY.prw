#include 'totvs.ch'

User Function FA060Qry()
Local aAreaAnt := GETAREA()

Local cRet := ""
Local nI

// Expressao SQL de filtro que sera adicionada a clausula WHERE da Query.
cRet := " E1_PORTADO NOT IN " + FormatIn(GetMV("FB_BORDERO"),";")

RestArea(aAreaAnt)

Return cRet
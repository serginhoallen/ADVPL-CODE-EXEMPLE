#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

USER FUNCTION CN120VENC
Local aInfQry := GetLastQuery()
If Len(aInfQry) > 0
   cAliQry := aInfQry[1]
   If Select(cAliQry) > 0
      (cAliQry)->(dbCloseArea())
   EndIf
EndIf
RETURN .T.


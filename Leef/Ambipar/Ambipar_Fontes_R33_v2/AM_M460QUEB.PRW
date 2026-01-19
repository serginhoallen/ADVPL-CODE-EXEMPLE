#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/**********************************************************************************
Funcao      : M460QUEB
Objetivos   : PE na execução do faturamento a fim de checar se mudou o contrato
              para forçar a quebra da NF
EOB - Logithink - 30/03/2021
***********************************************************************************/ 
User Function M460QUEB
Local cAliQry := PARAMIXB[1]
Local aPVsNFs := PARAMIXB[2]
Local cFilAgl := GetMV("AM_AGLPVNF",,"")
Local nTamNFs := 0
Local lRetQueb := .F.
Local aAreaSC9 := SC9->(GetArea())

If !EMPTY(cFilAgl) .AND. ALLTRIM(cFilAnt) $ cFilAgl
   Pergunte("MT460",.F.)
   If MV_PAR11==1    // Se aglutina PVs na NF
      nTamNFs := LEN(aPVsNFs)
      SC9->(dbGoto(aPVsNFs[nTamNFs,8]))
      cCtrAnt := SC9->C9_XCONTRA
      SC9->(dbGoto((cAliQry)->C9RECNO))
      cCtrAtu := SC9->C9_XCONTRA
      If cCtrAnt <> cCtrAtu   // Se contrato for diferente, quebra a NF
         lRetQueb := .T.
      EndIf
   EndIf
EndIf
SC9->(RestArea(aAreaSC9))
RETURN lRetQueb

   
   IF aPVsNFs[nTamNFs,9] 
   cOrdPed += "+C5_MDCONTR"
ENDIF
RETURN cOrdPed

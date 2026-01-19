#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User Function MSD2460()
// PE. APOS GRAVACAO DO ITEM NA SD2
Local aAreaSD2 := SD2->(GetArea())
if SD2->D2_DFABRIC=ctod("  /  /    ") .and. len(alltrim(SD2->D2_LOTECTL))>0
   SB8->( dbSetOrder(5) )   // B8_FILIAL+B8_PRODUTO+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
   SB8->( dbGoTop() )
   if SB8->( dbSeek(xFilial('SB8')+SD2->D2_COD+SD2->D2_LOTECTL) )
      if RECLOCK("SD2",.F.)
         SD2->D2_DFABRIC := SB8->B8_DFABRIC
         MSUNLOCK()
      endif
   endif
endif
RestArea(aAreaSD2)
if RECLOCK("SC9",.F.)
   SC9->C9_USRFAT := U_UsuDtHr()
   MSUNLOCK()
endif
RestArea(aAreaSD2)
return



#INCLUDE "PROTHEUS.CH"
User Function LfAtC5
Local cTPBLQ := ''
Local cAreaAnt  := GetArea()
Local cCodCli  := SC5->C5_CLIENTE
Local cLoja    := SC5->C5_LOJACLI
Local cCndPag  := SC5->C5_CONDPAG
cTPBLQ:=U_LFCFRGNG(cCodCli,cLoja,cCndPag)
reclock("SC5", .f.)
SC5->C5_TPBLQ := cTPBLQ
msunlock()                                     
restarea(cAreaAnt)
return .T.

User Function LFCFRGNG(cCodCli,cLoja,cCndPag)
   Local filAcs:=xFilial("ACS")
   Local cRegRgr := ""
   Local _cTPBLQ := ''
   Local TaRGNG := GetArea()
   CursorWait()
   dbselectarea("ACS")
   dbsetorder(2)  // filial+cliente+loja
   dbseek(filAcs+cCodCli+cLoja)
   if found()
      cRegRgr := ACS->ACS_CODREG
      _cTPBLQ := ACS->ACS_TPBLQ
   endif
   CursorArrow()
   restarea(TaRGNG)
Return(_cTPBLQ)




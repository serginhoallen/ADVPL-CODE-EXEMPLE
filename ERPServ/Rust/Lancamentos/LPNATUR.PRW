#include "rwmake.ch"

user function LPNATUR()

  dbSelectArea("SED")

  Do Case
     case SI5->I5_CODIGO == "510"
          dbSeek(xFilial("SED")+SE2->E2_NATUREZ)
          _cCont := SED->ED_CONTA
     case Substr(SI5->I5_CODIGO,1,3) $"562|563|564|565"
          dbSeek(xFilial("SED")+SE5->E5_NATUREZ)
          _cCont := SED->ED_CONTA
  EndCase
return (_cCont)
#include "rwmake.ch"

user function LP660()

  dbSelectArea("SED")
  dbSeek(xFilial("SED")+SE2->E2_NATUREZ)
  _cCont := SED->ED_CONTA

return (_cCont)
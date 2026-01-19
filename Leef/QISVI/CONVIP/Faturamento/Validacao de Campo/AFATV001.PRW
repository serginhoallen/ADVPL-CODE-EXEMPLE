#include "rwmake.ch"

user function AFATV001()
Local _cAlias:= Alias()

dbSelectArea("SZ7")
dbSetOrder(2)
dbSeek(xFilial("SZ7")+M->C5_VEND1)
If !Eof()
	_lRet := .F.
Else
	_lRet := .T.
EndIf
dbSelectArea(_cAlias)

Return(_lRet)

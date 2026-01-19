#include "rwmake.ch"

* ------------------------------------------------------------------------- *
* Programa..: EV_SA1CONF.PRW                                                *
* Autor.....: Maira                                                         *
* Data......: Outubro, 2010                                                 *
* Nota......: Gatilho que valida se cadastro do cliente já foi conferido    *
* ------------------------------------------------------------------------- *

User Function EV_SA1CONF()

SetPrvt("_cAlias,_Retorno,")

_cAlias   := Alias()

DbSelectArea("SA1")
_xAliasSA1 := { Alias(), IndexOrd(), RecNo()}

_xCLIENTE  := M->C5_CLIENTE
_xLOJACLI  := M->C5_LOJACLI
_Retorno   := .T.

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+_xCLIENTE+_xLOJACLI)

If SA1->A1_CONFER != "S"
	MsgAlert("Cliente não conferido ! Revise cadastro.")
	_Retorno := .F.
EndIf

DbSelectArea(_xAliasSA1[1])
DbSetOrder(_xAliasSA1[2])
DBGoto(_xAliasSA1[3])

DbSelectArea(_cAlias)

Return(_Retorno)

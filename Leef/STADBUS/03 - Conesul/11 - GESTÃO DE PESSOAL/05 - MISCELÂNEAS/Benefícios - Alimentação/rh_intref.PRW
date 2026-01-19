#include "rwmake.ch"
#include "topconn.ch"

user function RH_INTREF()

_cAlias :=Alias()

_cMat:=SRA->RA_MAT
_MesAno:=GETMV("MV_FOLMES")

DbselectArea("SZV")
DbSetOrder(5)
DbSeek(xFilial("SZV")+_cMat+_MesAno,.f.)

If Found()
	_cCalc:=SZV->ZV_RECAL
	_nValor:=SZV->ZV_DESC
Else
	_cCalc:="N"
	_nValor:=0
Endif

If  _nValor > 0
	fGeraVerba("424",_nValor,,,,,,,,,.T.)
Endif

DbselectArea(_cAlias)
Return

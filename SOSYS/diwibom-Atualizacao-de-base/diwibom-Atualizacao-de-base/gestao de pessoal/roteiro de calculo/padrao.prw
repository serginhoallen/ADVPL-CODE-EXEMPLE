#include "rwmake.ch"

User Function PADRAO()

_cAlias:=Alias()

_xHrs102:=0
_xVal102:=0
_xHrs101:=0
_xVal101:=0
_xHrs130:=0
_xVal130:=0
_xHrsPdr:=0
_xValPdr:=0

_xHrsMes:=SRA->RA_HRSMES
_xHrs130:=fBuscaPD("315","H")  // total de HOras Atestado
_xVal130:=fBuscaPD("315")      //total do valor da Verba de Atestado 

If SRA->RA_CATFUNC == "M"
	_xHrs101:=fBuscaPD("101","H")
	_xVal101:=fBuscaPD("101")
    _xPadrao:=((_xHrsMes/30)*_xHrs101)
    _xHrsPdr:=(_xPadrao - _xHrs130 )
    _xValPdr:=(_xVal101 - _xVal130 )
    fDelPD("101")
    fGeraVerba("101",_xValPdr,_xHrsPdr,,,,,,,,.T.)
ElSeIf SRA->RA_CATFUNC == "H"
	_xHrs102:=fBuscaPD("102","H")
	_xVal102:=fBuscaPD("102")
    _xPadrao:=_xHrs102
    _xHrsPdr:=(_xPadrao - _xHrs130)
    _xValPdr:=(_xVal102 - _xVal130)
    fDelPD("102")
    fGeraVerba("102",_xValPdr,_xHrsPdr,,,,,,,,.T.)    //mv_insalvh
Endif

DbSelectArea(_cAlias)

return (_XValpdr)

#include 'protheus.ch'
#include "rwmake.ch"
#include 'parmtype.ch'


// --------------------------------------------------------------------------
// Monta uma janela com texto e uma linha de get na tela. Usada para solicitar
// algum dado adicional ao usuario.
// Autor: Robert Koch - nov/2002
// Parametros: _sTexto   = texto a ser mostrado antes do get
//             _sTipo    = tipo de dado (C, D, N)
//             _nTamanho = tamanho da variavel a ser lida
//             _sMasc    = mascara (picture) a ser usada
//             _sF3      = para consulta padrao, se tiver. Senao, informar ""
//             _xIni     = inicializador para a variavel
//             _cTitulo  = titulo da tela
User function _Get (_sTexto, _sTipo, _nTamanho, _sMasc, _sF3, _xIni, _cTitulo)
	local _oDlgGet
	local _nLargura := min (max (300, max (len (_sTexto) * 5, _nTamanho * 10)), oMainWnd:nClientwidth / 2)
	_sF3 = iif (_sF3 == NIL, "", _sF3)
	if _xIni != NIL .and. valtype (_xIni) != _sTipo
		msgbox ("Funcao _GET: inicializador incompativel com tipo de dado!")
		return NIL
	endif
	do case
		case _sTipo == "N"
			_xDado := iif (_xIni == NIL, 0, _xIni)
		case _sTipo == "D"
			_xDado := iif (_xIni == NIL, ctod (""), _xIni)
		case _sTipo == "C" .or. _sTipo == "M"
			_xDado := iif (_xIni == NIL, space (_nTamanho), _xIni)
	endcase
	define MSDialog _oDlgGet from 0, 0 to 120, _nLargura of oMainWnd pixel title _cTitulo
	@ 10, 10 say _sTexto
	@ 30, 10 get _xDado picture _sMasc size (_nTamanho * 4), 11 F3 _sF3
	@ 45, 10 bmpbutton type 1 action _oDlgGet:End()
	activate MSDialog _oDlgGet centered
return _xDado


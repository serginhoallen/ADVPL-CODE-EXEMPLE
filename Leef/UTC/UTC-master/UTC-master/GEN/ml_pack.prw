#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ML_PACK   ³ Autor ³ Ricardo Daltoe        ³ Data ³ 22.07.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina para eliminar os registros deletados do banco de dados±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Exemplo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ml_pack()

SetPrvt("NRECNOSX2,CQUERY,NCONT,")

_Get ("Criar a pasta PACK e informar o caminho do arquivo pack.dbf(Ex:\pack\pack.dbf).", "C", 50, "@S50", "DIR", space (50), .F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ML_PACK   ³ Autor ³ Ricardo Daltoe        ³ Data ³ 22.07.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina para eliminar os registros deletados do banco        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Exemplo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunProc(_xArq)

Local _aArea   := GetArea()
Local _xFim    := chr(13)+chr(10)
Local _xMsg    := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do arquivo                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(Alltrim(_xArq))
	MsgInfo("Arquivo: " + Alltrim(_xArq) + " Nao Existe!!!","Processamento Cancelado!")
	Return(nil)
Endif 


use &(Alltrim(_xArq)) new exclusive alias ARQ
Index on ARQ->CHAVE to codarq.ntx

ProcRegua(reccount())

DbSelectArea("ARQ")
DbSetOrder(1)
DbGoTop()
Do While !Eof()
	incproc (ARQ->CHAVE)
	DbSelectArea("SX2")
	DbSetOrder(1)
	DbSeek(ARQ->CHAVE)
	If Found()
		DbSelectArea(ARQ->CHAVE)
		cQuery := 'SELECT MAX(R_E_C_N_O_) RECNO FROM ' + retsqlname (ARQ->CHAVE)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'CONT', .F., .T.)
		
		_xMsg+= Alltrim(ARQ->CHAVE) + " com " + Alltrim(Str(CONT->RECNO)) + " de registros totais na tabela."
		
		nCont := 1
		
		cQuery := 'SELECT COUNT (*) QUANTOS FROM ' + retsqlname (ARQ->CHAVE) + " WHERE D_E_L_E_T_ = '*'"
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'QTIDDEL', .F., .T.)
		
		_xMsg+= " Deletados " + Alltrim(Str(QTIDDEL->QUANTOS)) + " registros." + _xFim
		
		Do While nCont <= CONT->RECNO
			cQuery := "DELETE FROM "+retsqlname (ARQ->CHAVE)
			cQuery := cQuery + " WHERE D_E_L_E_T_ = '*'"
			cQuery := cQuery + "   AND R_E_C_N_O_ between "+Str(nCont)+" AND "+Str(nCont+1024)
			nCont := nCont + 1024
			TCSQLEXEC(cQuery)
		Enddo
		dbSelectArea("CONT")
		dbCloseArea()

		DbSelectArea("QTIDDEL")
		DbCloseArea()
	Else
		alert("Nao achou o " + ARQ->CHAVE + "no SX2." )
	Endif
	DbSelectArea("ARQ")
	DbSkip()
Enddo

MsgInfo(_xMsg)

_Log("Processo realizado por " + GetComputerName () + " dia " + Dtoc(date()) + " as " + time() + " nas tabelas abaixo" + _xFim + _xMsg)

Close (_oDlgGet)

DbSelectArea("ARQ")
DbCloseArea()
fErase("codarq.ntx")

RestArea(_aArea)
Return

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
//             _lPass    = se .T. faz leitura de senha (mostra asteriscos)
// Historico de alteracoes:
// 26/06/2003 - Robert - Implementada leitura de senha
static function _Get (_sTexto, _sTipo, _nTamanho, _sMasc, _sF3, _xIni, _lPass)

local _nLargura := min (max (300, max (len (_sTexto) * 5, _nTamanho * 10)), oMainWnd:nClientwidth / 2)
private _oDlgGet

_sF3   = iif (_sF3   == NIL, "",  _sF3)
_sMasc = iif (_sMasc == NIL, "",  _sMasc)
_lPass = iif (_lPass == NIL, .F., _lPass)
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
define MSDialog _oDlgGet from 0, 0 to 120, _nLargura of oMainWnd pixel title "Entrada de dados"
@ 10, 10 say _sTexto
if _lPass
	@ 30, 10 get _xDado picture _sMasc size (_nTamanho * 4), 11 F3 _sF3 PASSWORD
else
	@ 30, 10 get _xDado picture _sMasc size (_nTamanho * 4), 11 F3 _sF3
endif
@ 45, 10 bmpbutton type 1 action processa ({|| RunProc(_xDado)})
@ 45, 40 bmpbutton type 2 action close (_oDlgGet)
activate MSDialog _oDlgGet centered
return _xDado

// --------------------------------------------------------------------------
// Grava arquivo de log para conferencia
static function _Log (_sTexto)
   local _nHdl    := 0
   local _sArqLog := "\pack\pack"
   if file (_sArqLog + ".log")
      _nHdl = fopen(_sArqLog + ".log", 1)
   else
      _nHdl = fcreate(_sArqLog + ".log", 0)
   endif
   fseek (_nHdl, 0, 2)  // Encontra final do arquivo
   fwrite (_nHdl, _sTexto + chr (13) + chr (10))
   fclose (_nHdl)
return
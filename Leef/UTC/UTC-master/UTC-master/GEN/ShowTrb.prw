// Programa...: Showtrb
// Autor......: Robert Koch
// Data.......: 21/06/2003
// Cliente....: Generico
// Descricao..: Visualizacao de arquivo em browse.
// Parametros.: _sAlias  -> alias do arquivo a exibir
//              _sMsg    -> Mensagem a ser mostrada no titulo da janela.
//              _aCampos -> vetor com o nome dos campos a exibir. Se nao
//                          informado, mostra todos os campos
//
// Historico de alteracoes:            
// 04/06/2005 - Robert - Passa a ser user function
//                     - Possibilidade de filtro e dbseek

#include "rwmake.ch"

// --------------------------------------------------------------------------
user function ShowTRB (_sAlias, _sMsg, _aCampos)
   local _aCpos    := {}
   local _aEstrut  := {}
   local _nCampo   := 0
   local _oShowTrb := NIL
   local _nIndice  := (_sAlias) -> (indexord ())
   local _sChave   := space (100)
   local _sFiltro  := space (100)
   local _aArea    := getarea ()
   _sMsg := iif (_sMsg == NIL, "", _sMsg)

   dbselectarea (_sAlias)

   if _sAlias == NIL
      msgbox ("Funcao _ShowTrb: informe o alias do arquivo a visualizar.")
      return
   endif
   if _aCampos == NIL
      _aEstrut = (_sAlias) -> (dbstruct ())
      for _nCampo = 1 to len (_aEstrut)
         aadd (_aCpos, {_aEstrut [_nCampo, 1], _aEstrut [_nCampo, 1]})
      next
   else
      for _nCampo = 1 to len (_aCampos)
         aadd (_aCpos, {_aCampos [_nCampo], _aCampos [_nCampo]})
      next
   endif
   define MSDialog _oShowTrb from 0,0 to oMainWnd:nClientHeight - 10 , oMainWnd:nClientwidth - 10 of oMainWnd pixel title "Arquivo " + _sAlias + " " + _sMsg
      (_sAlias) -> (dbgotop ())
      @ 0, 0 to (_oShowTrb:nClientHeight / 2 - 60), (_oShowTrb:nClientWidth / 2) browse (_sAlias) fields _aCpos object _oBrwTrb
      @ _oShowTrb:nClientHeight / 2 - 55, 10  say "Indice:"
      @ _oShowTrb:nClientHeight / 2 - 55, 40  get _nIndice picture "99" size 20, 11 valid _ValIndice (_nIndice)
      @ _oShowTrb:nClientHeight / 2 - 55, 70  say "Pesquisar:"
      @ _oShowTrb:nClientHeight / 2 - 55, 120 get _sChave size 100, 11 valid _Pesquisa (_sChave)
      @ _oShowTrb:nClientHeight / 2 - 55, 240 say "Filtro:"
      @ _oShowTrb:nClientHeight / 2 - 55, 290 get _sFiltro size 100, 11 valid _Filtra (_sFiltro)
      @ (_oShowTrb:nClientHeight / 2 - 55), (_oShowTrb:nClientWidth / 2 - 50) bmpbutton type 1 action close (_oShowTrb)
   activate msdialog _oShowTrb centered
   set filter to
   restarea (_aArea)
return



// --------------------------------------------------------------------------
static function _Filtra (_sFiltro)
   set filter to &(_sFiltro)
   _oBrwTrb:oBrowse:Refresh ()
return .T.



// --------------------------------------------------------------------------
static function _Pesquisa (_sChave)
   dbseek (_sChave, .T.)
   _oBrwTrb:oBrowse:Refresh ()
return .T.

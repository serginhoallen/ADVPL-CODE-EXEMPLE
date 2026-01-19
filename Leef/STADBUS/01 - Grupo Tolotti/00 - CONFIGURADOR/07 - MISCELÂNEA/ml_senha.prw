/*
Programa...: ML_Senha
Autor......: Robert Koch
Data.......: 25/01/2005
Descricao..: Abre tela pedindo senha de usuario para liberacao.
Cliente....: Webasto

Historico de alteracoes:

*/
                             

#include "rwmake.ch"

// --------------------------------------------------------------------------
// Abre tela para liberacao de processos por usuario autorizado.
// Recebe os seguintes parametros:
// Param.1: descricao do titulo da janela
// Param.2: mensagem para o usuario
// Param.3: lista (formato string) de usuarios que podem ser aceitos
// Param.4: .T. = exige justificativa; .F. = nao pede justificativa.
// Retorna array com 3 posicoes, sendo:
// pos.1:  .T.=senha aceita; .F.=senha rejeitada / digitacao cancelada pelo usuario.
// pos.2:  Nome do usuario informado para liberacao
// pos.3:  Justificativa informada para liberacao

/*/{Protheus.doc} ML_Senha
Abre tela pedindo senha de usuario para liberacao.
@author Stadtbus
@since 25/01/2005
@version 1.0
@param _sTitulo, String, descricao do titulo da janela
@param _sMsg, String, mensagem para o usuario
@param _sUsersOK,String, lista (formato string) de usuarios que podem ser aceitos
@param _lQuerJust,lógico,.T. = exige justificativa; .F. = nao pede justificativa.
@return _lok, resultado da validação
/*/user function ML_Senha (_sTitulo, _sMsg, _sUsersOK, _lQuerJust)
   local _lOk       := .F.
   local _sSenha    := space (6)
   local _sUser     := space (25)
   local _lFechaDlg := .F.
   local _sJustLib  := ""
   local _oDlgSenha := NIL

   do while ! _lFechaDlg
      define MSDialog _oDlgSenha from 0, 0 to 160, 400 of oMainWnd pixel title _sTitulo
         @ 10, 10 say _sMsg
         @ 25, 10 say "Usuario"
         @ 35, 10 say "Senha"
         @ 25, 60 get _sUser  size 70, 11
         @ 35, 60 get _sSenha size 70, 11 password
         @ 55, 10 bmpbutton type 1 action (_oDlgSenha:End (), _ConfSenha (_sUser, _sSenha, @_lOK, @_lFechaDlg, _sUsersOK, @_sJustLib, _lQuerJust))
         @ 55, 80 bmpbutton type 2 action (_oDlgSenha:End (), _CancSenha (@_lOK, @_lFechaDlg))
      activate MSDialog _oDlgSenha centered
   enddo
return iif (_lOK, {_lOK, _sUser, _sJustLib}, {_lOK, "", ""})



// --------------------------------------------------------------------------
// Verifica a senha informada
static function _ConfSenha (_sUser, _sSenha, _lOK, _lFechaDlg, _sUsersOK, _sJustLib, _lQuerJust)
   local _nUser    := 0
   local _aSenhas  := {}
   local _oDlgJust := NIL

   _lFechaDlg = .F.
   _lOK = .F.

   // Busca usuario
   psworder (2)
   if ! pswseek (_sUser)
      msgalert ("Usuario nao cadastrado")
      return
   endif
   if ! PswName (_sSenha)
      msgalert ("Usuario / Senha invalidos")
      return
   endif

   if upper (alltrim (_sUser)) $ upper (_sUsersOK)
      if _lQuerJust
         do while empty (_sJustLib)
            _sJustLib := space (255)  // Mais que isso eh pra matar...
            define MSDialog _oDlgJust from 0, 0 to 150, 500 of oMainWnd pixel title "Justificativa"
               @ 10, 10 say "Justifique a liberacao"
               @ 30, 10 get _sJustLib size 200, 11
               @ 45, 10 bmpbutton type 1 action close (_oDlgJust)
            activate MSDialog _oDlgJust centered
         enddo
      endif
      _lFechaDlg = .T.
      _lOK = .T.
   else
      msgalert ("Usuario nao autorizado para esta liberacao.")
   endif
return



// --------------------------------------------------------------------------
// Cancela a tela de informacao de senha
static function _CancSenha (_lOK, _lFechaDlg)
   _lFechaDlg = .T.
   _lOK = .F.
return

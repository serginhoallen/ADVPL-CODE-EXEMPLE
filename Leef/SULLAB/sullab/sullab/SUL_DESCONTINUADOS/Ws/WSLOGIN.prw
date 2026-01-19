#INCLUDE "Protheus.ch"
#INCLUDE "APWebSrv.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "APWEBEX.CH"

// WEB SERVICE
// VALIDA LOGIN E SENHA DO USUARIO
//
// Escrito por Marcos Teixeira
// A base deste WS foi pego na internet em pesquisa pelo array de retorno da PSWRET !
// http://www.supeerp.com.br/forum/display_topic_threads.asp?ForumID=1&TopicID=22314


WSSTRUCT oWssUsuario
WSDATA   cid           AS string OPTIONAL
WSDATA   cnome         AS string OPTIONAL
WSDATA   cstatus       AS string OPTIONAL
ENDWSSTRUCT

WSSERVICE WS_USUARIO DESCRIPTION "Servico para login e retorno de dados de usuario " 
// dados de entrada
WSDATA _cLogin        as String
WSDATA _cPassword    as String

// dados de resposta
WSDATA _oWssUsuario    as oWssUsuario OPTIONAL

WSMethod Logar Description "Login de usuario"

ENDWSSERVICE

WSMETHOD     Logar WSRECEIVE  _cLogin, _cPassword WSSEND _oWssUsuario WSSERVICE  WS_USUARIO

Private     _aUser := {}
Private     _aGrupos := {}
//criando o objeto de retorno
::_oWssUsuario := WSClassNew("oWssUsuario")
::_oWssUsuario:cid := ""
::_oWssUsuario:cnome := ""
::_oWssUsuario:cstatus:= ""

// INDICE - ORDER     
// nOrder
// 1 - ID do usuário/grupo
// 2 - Nome do usuário/grupo;
// 3 - Senha do usuário
// 4 - E-mail do usuário
// 
PswOrder(2)
// posiciono no usuario pela senha
	If PswSeek(::_cLogin,.T.)
		// retorna array com dados do usuario
		_aUser := PswRet()
		
		// verifico se a senha esta correta e se login está ativo
		If PswName(::_cPassword) .and. !(_aUser[1,17]) 
			::_oWssUsuario:cid        :=     alltrim(_aUser[1,1])
			::_oWssUsuario:cnome     :=     alltrim(_aUser[1,4])
			//::_oWssUsuario:cemail    :=     alltrim(_aUser[1,14])
			//::_oWssUsuario:cdepto    :=     alltrim(_aUser[1,12])
			//::_oWssUsuario:ccargo    :=     alltrim(_aUser[1,13])
			::_oWssUsuario:cstatus    :=       "[T] OK"  
//					    ::_oWssUsuario:agrupos    := _aUser[1,10,1]
	   //		oGrupo:cnomeg := _aUser[1,10,2]
		Else
			::_oWssUsuario:cid        :=     "ZERO"
			::_oWssUsuario:cnome     :=     "ZERO"
			::_oWssUsuario:cstatus := "[F] NEGADO"
		Endif
	Else
		::_oWssUsuario:cid        :=     "ZERO"
		::_oWssUsuario:cnome     :=     "ZERO"
		::_oWssUsuario:cstatus := "[F] NEGADO"
	Endif

Return .T.
#Include 'Protheus.ch'

// Programa:  Semaforo
// Autor:     Robert Koch - TCX021
// Data:      30/10/2006
// Cliente:   Generico
// Descricao: Implementa semaforo via arquivo texto. Deve ser chamado passando-se
//            uma string de identificacao do processo a ser bloqueado ou o ID
//            (gerado pela propria funcao) para ser desbloqueado. Cuidado com a string 
//            de identificacao, pois serah usada no nome do arquivo de lock.
//
//            Ex.:
//            user function teste ()
//               local _nLock := U_Semaforo ("TESTE_DE_LOCK")
//               // ... procedimentos ...
//               U_Semaforo (_nLock)
//            return
//
// Historico de alteracoes:
//

#include "fileio.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} Semaforo
Implementa semaforo via arquivo texto. Deve ser chamado passando-se uma string de identificacao do processo a ser bloqueado ou o ID(gerado pela propria funcao) para ser desbloqueado. Cuidado com a string de identificacao, pois serah usada no nome do arquivo de lock.
@author Stadtbus
@since 30/10/2006
@version 1.0
@param _xParam, -, -
/*/User Function Semaforo (_xParam)
	local _nHdl      := 0
	local _sArq      := ""
	local _sDados    := ""
	local _nTamDado  := 20
	local _lTenta    := .T.
	local _sProcesso := ""

   // Se o parametro informado for do tipo caracter, entendo que seja a descricao/codigo
   // do processo a ser bloqueado. Usarei esse codigo na criacao do arquivo de bloqueio.
   // Se o parametro informado for do tipo numero, entendo que seja o 'handle' do
   // arquivo de lock criado na chamada anterior e que deverah, portanto, ser desbloqueado.
	if valtype (_xParam) == "C"
		_sProcesso = _xParam
		_sArq := "\semaforo\" + procname () + "_" + alltrim (_xParam) + ".lck"
	elseif valtype (_xParam) == "N"
		FClose (_xParam)
	return 0
	else
		msgalert ("Programa " + procname () + " recebeu parametro incorreto da funcao " + procname (1))
	return 0
	endif

   // Cria o arquivo, caso ainda nao exista.
	if ! file (_sArq)
		_nHdl = FCreate (_sArq)
		if _nHdl == -1
			alert ("Erro na criacao do arquivo de semaforo " + _sArq)
		return 0
		else
			FClose (_nHdl)
		endif
	endif


      // Tenta abrir o arquivo para gravacao
	_lTenta = .T.
	do while _lTenta
		_nHdl = FOpen (_sArq, FO_WRITE + FO_DENYWRITE)
		if _nHdl == -1
//            alert ("Nao consegui abrir para gravacao")
			_nHdl = FOpen (_sArq, FO_READ + FO_SHARED)
			if _nHdl == -1
				msgalert ("Processo '" + _sProcesso + "' bloqueado. Nao foi possivel abrir o arquivo de bloqueio para saber qual o usuario que esta' bloqueando. Nome do arquivo: " + _sArq)
			return 0

			else
			/*
				_lTenta = MsgYesNo ("Processo '" + _sProcesso + "' bloqueado." + chr (13) + chr (10) + chr (13) + chr (10) + ;
					"Usuario: " + alltrim (freadstr (_nHdl, _nTamDado)) + chr (13) + chr (10) + ;
					"Estacao: " + alltrim (fReadStr (_nHdl, _nTamDado)) + chr (13) + chr (10) + ;
					"Data/hora: " + alltrim (fReadStr (_nHdl, _nTamDado)) + chr (13) + chr (10) + chr (13) + chr (10) + ;
					"Deseja tentar novamente?")
					*/
				FClose (_nHdl)
			endif
		else
//            alert ("consegui abrir para gravacao")
			_sDados := padr (left (cUserName,                      _nTamDado), _nTamDado, " ")
			_sDados += padr (left (getcomputername (),             _nTamDado), _nTamDado, " ")
			_sDados += padr (left (dtoc (date ()) + "-" + time (), _nTamDado), _nTamDado, " ")
			_sDados += padr (left (procname (1),                   _nTamDado), _nTamDado, " ")
			fwrite (_nHdl, _sDados)
		return _nHdl
		endif
	enddo
return 0



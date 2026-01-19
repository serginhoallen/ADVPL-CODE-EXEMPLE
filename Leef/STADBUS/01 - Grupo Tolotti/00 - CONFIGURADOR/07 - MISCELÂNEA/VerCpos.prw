// Programa:  VerCpos
// Autor:     Robert Koch - TCX021
// Data:      06/11/2007
// Cliente:   Generico
// Descricao: Verifica compatibilidade entre campos, cfe. processo informado.
//            Usado em casos em que ha varios arquivos envolvidos em determinada
//            rotina, com campos chave que devem ser compativeis.
//
// Historico de alteracoes:
//

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} VerCpos
Verifica compatibilidade entre campos, cfe. processo informado.Usado em casos em que ha varios arquivos envolvidos em determinada
rotina, com campos chave que devem ser compativeis.
@author Stadtbus
@since 06/11/2007
@version 1.0
@param _sProcesso, String, Processo
@return _lRet, Resultado da validação
/*/User Function VerCpos (_sProcesso)
	local _lRet     := .T.
	local _aAreaAnt := U_ML_SRArea ()
	local _aCampos  := {}
	local _nCampo   := 0
	local _sMsg     := ""
	local _aCfg1    := {}
	local _aCfg2    := {}

	// Monta lista de campos a verificar
	do case
		case alltrim (upper (_sProcesso)) == "ESTRUTURAS"
			_aCampos = {"ZZ0_COD", "G1_WIDEENG", "ZZ8_COD", "ZZL_IDE"}
	endcase

	// Verifica configuracoes dos campos
	if len (_aCampos) > 1
		_aCfg1 = tamsx3 (_aCampos [1])
		for _nCampo = 1 to len (_aCampos)
			_aCfg2 = tamsx3 (_aCampos [_nCampo])
			if _aCfg2 [1] != _aCfg1 [1] .or. _aCfg2 [2] != _aCfg1 [2] .or. _aCfg2 [3] != _aCfg1 [3]
				_lRet = .F.
				exit
			endif
		next
		if ! _lRet
			_sMsg = "Os campos "
			for _nCampo = 1 to len (_aCampos)
				_sMsg += _aCampos [_nCampo] + iif (_nCampo < len (_aCampos) - 1, ", ", " e ")
			next
			_sMsg += " devem ter o mesmo tipo, tamanho e decimais para que o processo '" + _sProcesso + "' possa ser executado."
			msgalert (_sMsg, procname ())
		endif
	endif
	U_ML_SRArea (_aAreaAnt)
return _lRet

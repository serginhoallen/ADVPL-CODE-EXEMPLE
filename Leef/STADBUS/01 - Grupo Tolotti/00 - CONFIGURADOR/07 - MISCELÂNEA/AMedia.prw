// Programa..: AMedia
// Autor.....: Robert Koch - TCX021
// Data......: 06/07/2007
// Cliente...: Generico
// Descricao.: Calcula medias de valores em arrays.
//
// Parametros: _aDados: array com os dados para calculo. Quando for media simples,
//                      deve ser uma array de uma dimensao (com elementos simples).
//                      Quando for media ponderada, cada elemento desta array deve
//                      ser uma array de duas posicoes: {valor, peso}
//             _sTipo:  Tipo de media: 'S' = simples; 'P' = ponderada
//
// Historico de alteracoes:
//

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} AMedia
Calcula medias de valores em arrays
@author Robert Koch - TCX021
@since 23/03/2017
@version 1.0
@param _aDados, Array, array com os dados para calculo. Quando for media simples,deve ser uma array de uma dimensao (com elementos simples). Quando for media ponderada, cada elemento desta array deve ser uma array de duas posicoes: {valor, peso}
@param _sTipo, variavel, Tipo de media: 'S' = simples; 'P' = ponderada
@return _nRet, Média dos valores 
/*/User Function AMedia (_aDados, _sTipo)
	local _nRet      := 0
	local _lContinua := .T.
	local _nSoma     := 0
	local _nLinha    := 0
	local _nSomaDado := 0
	local _nSomaPeso := 0

	if _lContinua .and. valtype (_aDados) != "A"
		msgalert ("Programa " + procname () + ": parametro com os dados deve ser do tipo array.")
		_lContinua = .F.
	endif

	if _lContinua
		do case

		
		// Media aritmetica simples
		case _sTipo == "S"
			_nSoma = 0
			for _nLinha = 1 to len (_aDados)
				_nSoma += _aDados [_nLinha]
			next
			_nRet = _nSoma / len (_aDados)
		
		
		// Media ponderada
		case _sTipo == "P"

			// Seja uma coleção formada por n números: x1, x2, x3, ... de forma que cada um esteja sujeito a um peso [Nota: 
			// "peso" é sinónimo de "ponderação"], respectivamente, indicado por: p1, p2, p3, ... A média aritmética 
			// ponderada desses n números é a soma dos produtos de cada um por seu peso, dividida pela soma dos seus pesos:
			//     x1.p1 + x2.p2 + x3.p3
			// M = ---------------------
			//          p1 + p2 + p3
			_nSomaDado = 0
			_nSomaPeso = 0
			for _nLinha = 1 to len (_aDados)
				_nSomaDado += _aDados [_nLinha, 1] * _aDados [_nLinha, 2]
				_nSomaPeso += _aDados [_nLinha, 2]
			next
			_nRet = _nSomaDado / _nSomaPeso

		otherwise
			msgalert ("Programa " + procname () + ": tipo de media solicitada (" + _sTipo + ") nao contemplada.")
		endcase
	endif
return _nRet

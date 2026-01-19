// Programa: FormaPrc
// Autor...: Robert Koch
// Data....: 29/06/2006
// Funcao..: Faz a formacao de precos de um produto, semelhante ao MATC010
// Cliente.: Generico
//
// Historico de alteracoes:
//

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} FormaPrc
Faz a formacao de precos de um produto, semelhante ao MATC010
@author FormaPrc
@since 29/06/2006
@version 1.0
@param _sProduto, String, Produto
@param _sArqPlan, String, teste
@param _nQualCus, Numerico, (Descrição do parâmetro)
@param _nQtBasica,Numerico, (Descrição do parâmetro)
@param _sChave, Numerico, (Descrição do parâmetro)
@return _nRet,Preço
/*/User Function FormaPrc (_sProduto, _sArqPlan, _nQualCus, _nQtBasica, _sChave)
local _lContinua := .T.
local _aAreaAnt  := U_ML_SRArea ()
local _aAmbAnt   := U_SalvaAmb ()
local _nRet      := 0

//³ Custo a ser considerado nos calculos                           ³
//³ 1 = STANDARD    2 = MEDIO     3 = MOEDA2     4 = MOEDA3        ³
//³ 5 = MOEDA4      6 = MOEDA5    7 = ULTPRECO   8 = PLANILHA      ³
PRIVATE nQualCusto := iif (_nQualCus == NIL, 1, _nQualCus)

//³ Vetor declarado para inversao do calculo do Valor Unitario   					  ³
//³ Utilizado no MATC010X -> M010Forma e CalcTot                 					  ³
//PRIVATE aAuxCusto

//³ Nome do arquivo que contem a memoria de calculo desta planilha ³
PRIVATE cArqMemo := _sArqPlan

//³ Direcao do calculo .T. para baixo .F. para cima                ³
PRIVATE lDirecao := .T.

// Se deve ou nao considerar quantidade negativa na estrutura
private lConsNeg := .T.

// Para o MC010Forma saber qual o programa que o esta chamando.
PRIVATE cProg     := "C010"

If _lContinua .and. !File(AllTrim(cArqMemo)+".PDV")
   msgalert ("Programa " + procname () + ": Arquivo de planilha de formacao de precos '" + cArqMemo + "' nao existe.")
	_lContinua = .F.
EndIf

if _lContinua
	sb1 -> (dbsetorder (1))
	if ! sb1 -> (dbseek (xfilial ("SB1") + _sProduto, .F.))
		   alert ("Programa " + procname () + ": Produto nao cadastrado: " + _sProduto)
		_lContinua = .F.
	endif
endif

if _lContinua
	dbselectarea ("SB1")
	PERGUNTE("MTC010", .F.)
	_aArray := MC010Forma ("SB1", sb1 -> (RecNo()), 99, _nQtBasica)
	if valtype (_aArray) != "A"
	   _nRet = 0
	else
		_aArray := aclone (_aArray [2])

		// Procurar na array devolvido pela linha com a chave solicitada.
		For _nLinha := 1 To Len (_aArray)
			_nPos := At(alltrim (upper (_sChave)), upper (_aArray [_nLinha, 3]))
			if _nPos > 0
				_nRet = _aArray [_nLinha, 6]
				exit
			EndIf
		Next
		if _nPos == 0
		   alert ("Programa " + procname () + ;
		          ": Foi-me solicitado que montasse a formacao de precos do produto '" + alltrim (_sProduto) + ;
		          "' a partir da planilha '" + _sArqPlan + ;
		          "' e buscando o dado identificado pela chave '" + _sChave + ;
		          "', porem, nao encontrei essa chave na planilha.")
		endif
	endif
endif

U_SalvaAmb (_aAmbAnt)
U_ML_SRArea (_aAreaAnt)
return _nRet

/*
  **************************************************************************
  Programa : F240AFIL.PRW
  Tipo     : Ponto de Entrada
  Autor    : William Campana
  Data     : 18/06/2025
  Descricao: Disponibiliza a posicao de memoria que armazena os criterios 
             de filtragem para a selecao de titulos podendo o utilizador 
             efetuar as mudancas que desejar.
  Ticket   : #41134             
  **************************************************************************
*/

#include "totvs.ch"
#Include "Protheus.ch"
#Include "RwMake.ch"

/*/{Protheus.doc} F240AFIL
Chamada principal da funcao
@type function
@version  1.0
@author william.campana
@since 18/06/2025
@return character, filtro adicional
/*/
user function F240FIL()
	local   cReturn as character
//
//	static _aStack as array
//
//	cReturn := paramIXB[01]
//
//	init()
//
//	if (inputFilter())
//		cReturn += " AND E2_NATUREZ = '" + _aStack[01] + "' "
//	endIf
return (cReturn)


/*/{Protheus.doc} init
Inicializacao 
@type function
@version  1.0
@author william.campana
@since 18/06/2025
/*/
static function init()
	static _aStack := {}

	aadd(_aStack, space(fwTamSX3("E2_NATUREZ")[1]))
return


/*/{Protheus.doc} inputFilter
Entrada dos filtros adicionais
@type function
@version  1.0
@author william.campana
@since 18/06/2025
@return logical, .t., .f.
/*/
static function inputFilter()
	local lReturn    := .t.       as logical
	local lCentered  := .t.       as logical
	local lCanSave   := .f.       as logical
	local lUserSave  := .f.       as logical
	local nCount     := 0         as numeric
	local nPosX      := nil       as numeric
	local nPosY      := nil       as numeric
	local aParamBox  := {}        as array
	local aRet       := {}        as array
	local aButtons   := {}        as array
	local bOk        := {|| .t.}  as block
	local cLoad      := ""        as character
	local oDlgWizard := nil       as object

	aadd(aParamBox, {1, "Cod. Natureza",  _aStack[1], "", "", "SED", "", 60, .t.})

	lReturn := paramBox(aParamBox,            ; //Array: Array contendo as perguntas
	"Informe os Filtros", ; //Caracter: Título da tela
	aRet,                 ; //Array: Array contendo as respostas
	bOk,                  ; //Array: Code block para validar o botão Ok
	aButtons,             ; //Array: Array contendo definições dos botões opcionais, além dos botões de Ok e Cancel
	lCentered,            ; //Lógico: Indica se será centralizada a janela
	nPosX,                ; //Numérico: Se não centralizar janela, coordenada X da janela
	nPosY,                ; //Numérico: Se não centralizar janela, coordenada Y da janela
	oDlgWizard,           ; //Objeto: Objeto referente à janela ativa
	cLoad,                ; //Caracter: Nome arquivo para gravar respostas
	lCanSave,             ; //Lógico: Indica se pode salvar o arquivo com respostas
	lUserSave)

	if (lReturn)
		for nCount := 1 to len(aRet)
			_aStack[nCount] := aRet[nCount]
		next nCount
	endIf
return (lReturn)

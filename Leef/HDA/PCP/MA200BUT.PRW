#include "rwmake.ch"
#include "totvs.ch"
#include "protheus.ch"

// --------------------------------------------------------------------------
User Function MA200But()
	local _aRet := {}

	aadd (_aRet, {"Documentos", {|| u_HDFFAT02 ()}, "Documentos"})

Return _aRet

#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"   

user function POAprovalsEmail(_pcgrupo,_pcNivel)
local _cemail	 := ''  
local _cfiltro	 := ''

_cFiltro := "AL_FILIAL = '"+cFilAnt+"' .and. AL_COD = '" +_pcgrupo+ "'"
if !empty(_pcNivel)
	_cFiltro += " .and. AL_NIVEL = '"+_pcNivel+"'"
endif

dbselectarea("SAL")
dbsetfilter({|| &_cFiltro }, _cFiltro)
dbgotop()
do while !eof()
	if PswSeek(SAL->AL_USER,.t.)
		if !empty(_cemail)
			_cemail += ";"+alltrim(PswRet(1)[1][14])
		else
			_cemail := alltrim(PswRet(1)[1][14])
		endif
	endif 

	dbskip()
enddo    
return(_cemail)
#Include 'Protheus.ch'

// Programa...: MyPCham
// Descricao..: Retorna pilha de chamadas de funcoes (formato string)

User Function MyPCham()
	
	local _i      := 0
	local _sPilha := ""
	do while procname (_i) != ""
		_sPilha += chr (13) + chr (10) + procname (_i)
		_i++
	enddo
	
return UPPER(_sPilha)

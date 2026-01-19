#include "protheus.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ vZZ9INC  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/12/18	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para validar o campo Usuario de Inclusao do cadastro ¦¦¦
¦¦¦ZZ9	 	  															  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function vZZ9INC()
	local lRet := .T.
	local aArea := getArea()
	local gwUsrInc := M->ZZ9_USRINC
	
	if DtoS(Date()) <= '20190201'
		return .T.
	endif
	
	if Empty(gwUsrInc)
		restArea(aArea)
		return .F.
	endif

	DbSelectArea("ZZ9")
	ZZ9->(DbSetOrder(1))

	if ZZ9->(DbSeek(gwUsrInc))
		if altera .AND. ZZ9->ZZ9_USRINC == M->ZZ9_USRINC
		else
			Aviso("Usuario ja foi cadastrado!","Usuario ja cadastrado.",{"Fechar"},1)
			lRet := .F.
		endif
	endif

	if lRet
		if alltrim(gwUsrInc) == '*'
			M->ZZ9_NOMINC := 'TODOS OS OUTROS USUARIOS'
		else
			M->ZZ9_NOMINC := UsrFullName(gwUsrInc)
		endif
	endif
	restArea(aArea)
return lRet
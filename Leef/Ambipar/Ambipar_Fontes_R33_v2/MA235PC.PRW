#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"


/*/{Protheus.doc} MA235PC
Possibilita a eliminação de resíduos

@type		function
@author		Eurai Rapelli
@since 		2021.03.31

@obs		Atualização 2021.03.31. Eurai Rapelli - #67217 - PEDIDO ELIMINADO
/*/
User Function MA235PC()
	Local lRet 		:= .T.



	Begin Sequence


		If FUNNAME() == 'MATA235'
			Help(NIL, NIL, 'MA235PC', NIL, 'Não pode ser utilizado a rotina padrão de eliminação de resíduo diretamente. Favor acionar pelo menu de Pedido de compra > Outras acoes > Eliminar resíduo', 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
            lRet 		:= .F.; Break
		Endif



	End Sequence


Return(lRet)


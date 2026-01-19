#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: ArgF190      || Autor: Luciano Corrêa        || Data: 31/08/13  ||
||-------------------------------------------------------------------------||
|| Descrição: Função para validar uso do Tipo de Movimentação              ||
||-------------------------------------------------------------------------||
|| Uso: Validação de usuário X3_VLDUSER = U_ArgF190()                      ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function ArgF190()

Local lRet	:= .t.
Local cTM


cTM	:= &( ReadVar() )   // machado 06/12/19
if empty(cTM)
   cTM	:= m->d3_tm
endif   

if empty(cTM)
   cTM:="??"
endif

SF5->( dbSetOrder( 1 ) )
SF5->( dbSeek( xFilial( 'SF5' ) + cTM, .f. ) )

If !Empty( SF5->F5_USRAUT ) .and. !( cUserName $ SF5->F5_USRAUT )
	
	If !IsBlind()
		
		ApMsgStop( 'O Tipo de Movimento ' + cTM + ' possui restrição de uso e o usuário '+ cUserName+ ' não está autorizado!', cCadastro )
	EndIf
	
	lRet	:= .f.
EndIf

Return( lRet )

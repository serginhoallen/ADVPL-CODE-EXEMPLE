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
Local cTM	:= &( ReadVar() ) 
//Local cTM	:= M->D3_TM //&( ReadVar() ) TARASCONI EM 15/01/2018 - ANTES EXISTIA VAR CTM, MAS PARECE QUE AGORA NAO, MAS TEMOS ISSO CORRETO NO FONTE

SF5->( dbSetOrder( 1 ) )
SF5->( dbSeek( xFilial( 'SF5' ) + cTM, .f. ) )

If !Empty( SF5->F5_USRAUT ) .and. !( cUserName $ SF5->F5_USRAUT )
	
	If !IsBlind()
		
		ApMsgStop( 'O Tipo de Movimento ' + cTM + ' possui restrição de uso e o usuário atual não está autorizado!', cCadastro )
	EndIf
	
	lRet	:= .f.
EndIf

Return( lRet )

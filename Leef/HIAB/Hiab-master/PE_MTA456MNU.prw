#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: MTA456Mnu    || Autor: Luciano Corrêa        || Data: 08/07/14  ||
||-------------------------------------------------------------------------||
|| Descrição: PE para tratar menu da rotina Liberação Crédito/Estoque      ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function MTA456MNU()

Local nPos
Local nNewTam

If cUserName <> 'Administrador'
	
	// exclui opção de liberação manual...
	If ( nPos	:= aScan( aRotina, { |x| x[ 2 ] == 'A456LibMan' } ) ) > 1
		
		nNewTam	:= Len( aRotina ) - 1
		aRotina	:= aSize( aDel( aRotina, nPos ), nNewTam )
	EndIf
	
EndIf	

Return

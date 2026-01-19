#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: MA455Mnu     || Autor: Luciano Corrêa        || Data: 08/07/14  ||
||-------------------------------------------------------------------------||
|| Descrição: PE para tratar menu da rotina Liberação de Estoque           ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function MA455MNU()

Local nPos
Local nNewTam

If cUserName <> 'Administrador'
	
	// exclui opção de liberação manual...
	If ( nPos	:= aScan( aRotina, { |x| x[ 2 ] == 'A455LibMan' } ) ) > 1
		
		nNewTam	:= Len( aRotina ) - 1
		aRotina	:= aSize( aDel( aRotina, nPos ), nNewTam )
	EndIf
	
EndIf	

Return

#Include 'Protheus.ch'
#include "shell.ch"
#include "rwmake.ch"
#INCLUDE "COLORS.CH"
///////////////////////////////////////////////////////////
// Desenvolvedor: 	Adaljan Marques
// Data:  			20170830
// Descrição:       PE no menu da função de desmonte
///////////////////////////////////////////////////////////
User Function MA242BUT()
	Local aBotoes := aClone(PARAMIXB[2])
	
	aAdd( aBotoes, { 'WEB', { || U_HDPEST03() }, OemtoAnsi('Carregar OP') } )
	
Return( aClone( aBotoes ) )


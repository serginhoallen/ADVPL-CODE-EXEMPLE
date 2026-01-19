#include "protheus.ch"

User Function VEDWMSC1()
**********************
Private aRotina	  := {}
PRIVATE cAlias   := 'D14'
PRIVATE cCadastro := "Saldos Por Endereço WMS"

aRotina := {{"Pesquisar"      ,"AxPesqui"  		,0,1},;
            {"Visualizar"      ,"AxVisual"   	,0,3}}

D14->(DbSetOrder(1))

mBrowse(,,,,"D14")

Return

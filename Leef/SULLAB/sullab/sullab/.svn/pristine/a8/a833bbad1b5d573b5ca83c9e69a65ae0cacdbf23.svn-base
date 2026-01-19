
#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"
/**
* @Programa: OM010SC6
* @Descrição: Ponto de entrada executado durante o reajuste de tabelas de preços, na atualização dos pedidos de venda. 
* É executado logo após a atualização de cada item do pedido de vendas (SC6), permitindo que sejam feitas alterações nesse arquivo, 
* como a atualização de campos definidos pelo usuário.
*/

User Function OM010SC6()

local oNewDialog
local _sc6_cod := ""
local _sc6_preco := 0.00
local _sc6_PEDIDO := ""
local nopcao:=0


DEFINE MSDIALOG oNewDialog TITLE " PEDIDO  " + _sc6_PEDIDO + " " FROM 000, 000  TO 250, 300 COLORS 0, 16777215 PIXEL

_sc6_cod := SC6->C6_COD
_sc6_preco := SC6->C6_PRCVEN
_sc6_PEDIDO := SC6->C6_NUM
nopcao:=0

@ 010,010 SAY "Codigo.....:" OF oNewDialog PIXEL SIZE 060,007
@ 010,070 MSGET _sc6_cod PICTURE PesqPict("SC6","C6_COD") OF oNewDialog PIXEL SIZE 040,006

@ 020,010 SAY "Preco Venda:" OF oNewDialog PIXEL SIZE 060,007
@ 020,070 MSGET _sc6_preco PICTURE PesqPict("SC6","C6_PRCVEN") OF oNewDialog PIXEL SIZE 040,006



@ 070,010 BUTTON "&Sair sem Gravar" SIZE 55 ,15 ACTION  oNewDialog:End() Of oNewDialog PIXEL
@ 070,070 BUTTON "&Grava" SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL


ACTIVATE MSDIALOG oNewDialog CENTERED

if nopcao =1 
else
 MsgStop("Saindo de Boa :D ")
endif
Return

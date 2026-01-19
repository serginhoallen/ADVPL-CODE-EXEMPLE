#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

/*----------------------------------------------------------------------------+
* Programa  * MT120BRW º  Compras                       * Data ³  06/07/2007 *
*-----------------------------------------------------------------------------*
* Objetivo  * Programa que envia e-mail no pedido de compras                  *
*                                                                             *
*-----------------------------------------------------------------------------*
* Uso       * WorkFlow/AP8 - IPS                                              *
*-----------------------------------------------------------------------------+
| Starting  |                                                                 |
+-----------------------------------------------------------------------------*/

User Function MT120BRW() 

AAdd( aRotina,     { OemToAnsi('Email'),"U_IPS025()",0,10})
//AAdd( aRotina, { "Emails", 'MsDocument('SC7', "SC7->(recno()"), 4)', 0, 4 } )
//AAdd( aRotina, { 'Documento', 'MsDocument('SC7', SC7->(recno()), 4)', 0, 4 } )

Return 


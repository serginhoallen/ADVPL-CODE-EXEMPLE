#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User function MA050ROT()   
// Insere um SetKey


// Apaga um SetKey
//SetKey(VK_F12, {||})
Local aRetorno := {}
SetKey(VK_F12, {|| U_VCNTT("SA4")})
AAdd( aRetorno, { "Contatos.", "U_VCNTT('SA4')", 2, 0 } )
AAdd( aRetorno, { "Etiqueta", "U_SLBET02('SA4')", 2, 0 } )
// AAdd( aRetorno, { "Marca Pedido.", "U_MIPD", 2, 0 } )
// AADD( aRetorno, { "Ret.Lib.Estoque", 'U_RL440', 2, 0 } )                  // AINDA NAO ESTA OK.
Return( aRetorno ) 


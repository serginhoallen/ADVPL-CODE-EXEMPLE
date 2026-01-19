#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User function MT140ROT()   
// Ponto de entrada gera item no menu para rodar rotina na preparação do documento de saida.

// Insere um SetKey


// Apaga um SetKey
//SetKey(VK_F12, {||})
Local aRetorno := {}
SetKey(VK_F11, {|| U_PreNotaXML()})
AAdd( aRetorno, { "Importa XML", "U_PreNotaXML", 2, 0 } )
// AAdd( aRetorno, { "Marca Pedido.", "U_MIPD", 2, 0 } )
// AADD( aRetorno, { "Ret.Lib.Estoque", 'U_RL440', 2, 0 } )                  // AINDA NAO ESTA OK.
Return( aRetorno ) 

return
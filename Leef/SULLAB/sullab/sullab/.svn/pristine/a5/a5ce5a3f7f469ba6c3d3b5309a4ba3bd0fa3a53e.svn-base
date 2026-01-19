#include "PROTHEUS.CH"
#include "RWMAKE.CH"
//Verifica campos especificos para edicao - SIGAGCT  - pontos para substituir/adicionar campos editáveis no Pedido de Venda, quando origem GCT
User Function GCTPEDCPO()
Local X_SC5 := 1
//Local X_SC6 := 2

//Esses são os campos padrões do istema que constam no campo aPedCpo, que não está acessível por ter sido declarado local
aCampos := {{"C5_MENNOTA","C5_TRANSP", "C5_MENPAD", "C5_NATUREZ", "C5_ESTPRES", "C5_MUNPRES","C5_RECISS","C5_CONDPAG","C5_PARC1","C5_DATA1"},{"C6_TES"}}

//Adição do cambo de data de entrega como editável
aAdd(aCampos[X_SC5],"C5_FECENT")

Return aCampos

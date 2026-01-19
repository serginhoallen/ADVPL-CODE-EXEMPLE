#include "protheus.ch"

User function MA410COR

Local aCores 	:=	{	{ "Empty(C5_LIBEROK).And.Empty(C5_NOTA) .And. Empty(C5_BLQ)"	,	'ENABLE'		,	"Pedido em Aberto"	},;		//Pedido em Aberto
						{ "!Empty(C5_NOTA).Or.C5_LIBEROK=='E' .And. Empty(C5_BLQ)"		,	'DISABLE'		,	"Pedido Encerrado"	},;		//Pedido Encerrado
						{ "!Empty(C5_BLCRED).And.Empty(C5_NOTA).And. Empty(C5_BLQ)"	    ,	'BR_CINZA'	    ,	"Bloqueio por Credito"	},;		
						{ "!Empty(C5_BLEST).And.Empty(C5_NOTA).And. Empty(C5_BLQ)"  	,	'BR_BRANCO'	    ,	"Bloqueio por Estoque"	},;		
						{ "!Empty(C5_LIBEROK).And.Empty(C5_NOTA).And. Empty(C5_BLQ)"	,	'BR_AMARELO'	,	"Pedido Liberado"	},;		//Pedido Liberado
						{ "C5_BLQ == '1'"												,	'BR_AZUL'		,	"Pedido Bloquedo por regra"	},;		//Pedido Bloquedo por regra
						{ "C5_BLQ == '2'"												,	'BR_LARANJA'	,	"Pedido Bloquedo por verba"	}}		//Pedido Bloquedo por verba

Return aCores

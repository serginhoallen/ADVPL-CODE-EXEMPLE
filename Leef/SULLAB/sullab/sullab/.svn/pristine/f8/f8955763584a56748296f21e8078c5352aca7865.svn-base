#include "rwmake.ch"

User Function MA415COR()
Local wCores  := PARAMIXB
// u_zArrToTxt(wCores, .T., "E:\wCoresMA415COR.txt")
aCores := { {"SCJ->CJ_STATUS=='B'"  , "DISABLE"   },;   //Orcamento Baixado            
            {"SCJ->CJ_STATUS=='C'"  , "BR_PRETO"  },;   //Orcamento Cancelado            
            {"SCJ->CJ_VALIDA<date()", "BR_PINK"   },;    //Validade Expirada
            {"SCJ->CJ_STATUS=='A'"  , "ENABLE"    },;   //Orcamento em Aberto            
            {"SCJ->CJ_STATUS=='D'"  , "BR_AMARELO"},;   //Orcamento nao Orcado            
            {"SCJ->CJ_STATUS=='F'"  , "BR_MARROM" },;   //Orcamento Bloqueado
            {"SCJ->CJ_STATUS=='E'"  , "BR_AZUL"   }}   //Orcamento aprovado Parâmetros
Return(aCores)

User Function MA415LEG()
Local wLegenda := PARAMIXB
// u_zArrToTxt(wLegenda, .T., "E:\wLegendaMA415LEG.txt")
aLegenda := {{'BR_PINK'    , 'Validade Expirada'   },;
			 {'ENABLE'     , 'Orcamento em Aberto' },;              
             {'DISABLE'    , 'Orcamento Baixado'   },;              
             {'BR_PRETO'   , 'Orcamento Cancelado' },;              
             {'BR_AMARELO' , 'Orcamento nao Orcado'},;
             {'BR_MARROM'  , 'Orcamento bloqueado' },;
             {'BR_AZUL'    , 'Orcamento aprovado'  }}
Return(aLegenda)
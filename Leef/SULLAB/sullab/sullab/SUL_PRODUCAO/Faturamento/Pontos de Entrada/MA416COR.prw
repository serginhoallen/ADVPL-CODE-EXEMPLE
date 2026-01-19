#include "rwmake.ch"

User Function MA416COR()
Local wCores  := PARAMIXB
// u_zArrToTxt(wCores, .T., "E:\wCoresMA416COR.txt")
aCores := { {"SCJ->CJ_STATUS=='B'"  , "DISABLE"   },; //Orcamento Baixado            
            {"SCJ->CJ_STATUS=='C'"  , "BR_PRETO"  },; //Orcamento Cancelado            
            {"SCJ->CJ_VALIDA<date()", "BR_PINK"   },; //Validade Expirada
            {"SCJ->CJ_STATUS=='A'"  , "ENABLE"    },; //Orcamento em Aberto            
            {"SCJ->CJ_STATUS=='D'"  , "BR_AMARELO"},; //Orcamento nao Orcado            
            {"SCJ->CJ_STATUS=='F'"  , "BR_MARROM" },; //Orcamento aprovado Parâmetros
            {"SCJ->CJ_STATUS=='E'"  , "BR_AZUL"   }}  //Orcamento aprovado Parâmetros

return(aCores)            
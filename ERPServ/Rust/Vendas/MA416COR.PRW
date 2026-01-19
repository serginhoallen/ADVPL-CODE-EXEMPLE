#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MA416COR º Autor ³Cesar Chena         º Data ³ 19/02/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada para tratamento das cores de Status na    º±±
±±º          ³ Efetivacao de Propostas/Orcamentos de Venda.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10 Rust / Resinar                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MA416COR

//Local _aArea    := GetArea()
//Local _aAreaSCJ := SCJ->(GetArea())
//Local _aAreaSCK := SCK->(GetArea())
Local aCores    := {}

//msgstop(_aRotina)
                      
/*
aLegenda := { {'ENABLE'    , 'Proposta Em Aberto' },;
              {'DISABLE'   , 'Proposta Fechada'   },;
              {'BR_PRETO'  , 'Proposta Nao Efetivada' },;
              {'BR_AMARELO', 'Proposta Nao Enviada'},;
              {'BR_BRANCO' , 'Proposta Revisada'  },;
              {'BR_CINZA'  , 'Proposta em Duplicidade'  } }       
*/              
              
aCores := { {"SCJ->CJ_STATUS=='A'" , "ENABLE"    },;   //Proposta Em Aberto
            {"SCJ->CJ_STATUS=='B'" , "DISABLE"   },;   //Proposta Fechada
            {"SCJ->CJ_STATUS=='C'" , "BR_PRETO"  },;   //Proposta Nao Efetivada
            {"SCJ->CJ_STATUS=='D'" , "BR_AMARELO"},;   //Proposta Nao Enviada
            {"SCJ->CJ_STATUS=='R'" , "BR_BRANCO"},;    //Proposta Revisada
            {"SCJ->CJ_STATUS=='P'" , "BR_CINZA"   } }  //Proposta em Duplicidade              
             
//SCJ->(RestArea(_aAreaSCJ))
//SCK->(RestArea(_aAreaSCK))
//RestArea(_aArea)

Return(aCores)

//{IX} ================================================================================
//{IX} 000022 = User Function FINALEG()
//{IX} ================================================================================
#include "protheus.ch"
///*
//O ponto de entrada FINALEG é utilizado para customizar as legendas de Mbrowse do módulo Financeiro.
//O resultado deste ponto de entrada substitui as legendas padrões do sistema.
//*/
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: FINALEG.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 14/01/2019                                                          ##
// Objetivo..: Montar legenda módulo financeiro                                    ##
//           :                                                                     ##
// ##################################################################################
User Function FINALEG()
   Local nReg     := PARAMIXB[1]
   Local cAlias   := PARAMIXB[2]
   Local uRetorno := {}
   Local aLegenda := {;
   {"BR_VERDE"   , "Titulo em aberto"       },;  // 1
   {"BR_AZUL"    , "Baixado parcialmente"   },;
   {"BR_VERMELHO", "Titulo baixado"         },;
   {"BR_PRETO"   , "Titulo em bordero"      },;
   {"BR_BRANCO"  , "Adiantamento com saldo" },;
   {"BR_CINZA"   , "Titulo baixado parcialmente e em bordero" },;  //6
   {"BR_MARROM"  , "Adiantamento de Imp. Bx. com saldo"},; //7 
   {"BR_PINK"    , "Boleto Speed Leef Registrado em Banco"},; //8 
   {"BR_LARANJA" , "Titulo em Speed Leef"},;  //9
   {"BR_VIOLETA"   , "Titulo Vencido"} }  //10
   If nReg = Nil
      If cAlias = "SE1"
         Aadd(aLegenda, {"BR_AMARELO", "Titulo protestado"}) //1
         Aadd(uRetorno, { '((E1_VENCREA < dDataBase) .and. ROUND(E1_SALDO,2) > 0)', aLegenda[10][1] } ) //3
         Aadd(uRetorno, { '(AllTrim(E1_ITSSIT) $ "S5")', aLegenda[8][1] } ) //3
         Aadd(uRetorno, { 'ROUND(E1_SALDO,2) = 0', aLegenda[3][1] } ) //2
         Aadd(uRetorno, { 'AllTrim(E1_ITSSIT) $ "S9|S3|S8"', aLegenda[9][1] } )  //4
         Aadd(uRetorno, { '!Empty(E1_NUMBOR) .and.(ROUND(E1_SALDO,2) # ROUND(E1_VALOR,2))', aLegenda[6][1] } )  //5
         Aadd(uRetorno, { 'E1_TIPO == "'+MVRECANT+'".and. ROUND(E1_SALDO,2) > 0', aLegenda[5][1] } ) //6 
         Aadd(uRetorno, { '!Empty(E1_NUMBOR)', aLegenda[4][1] } ) //7 
         Aadd(uRetorno, { 'ROUND(E1_SALDO,2) # ROUND(E1_VALOR,2)', aLegenda[2][1] } ) //8
         Aadd(uRetorno, { 'ROUND(E1_SALDO,2) == ROUND(E1_VALOR,2) .and. E1_SITUACA == "F"', aLegenda[6][1] } )   //9
         Aadd(uRetorno, { '.T.', aLegenda[1][1] } )
      Else
         IF !Empty(GetMv("MV_APRPAG")) .or. GetMv("MV_CTLIPAG")
            Aadd(aLegenda, {"BR_AMARELO", "Titulo aguardando liberacao"})
            Aadd(uRetorno, { ' EMPTY(E2_DATALIB) .AND. (SE2->E2_SALDO+SE2>E2_SDACRES-SE2->E2_SDDECRE) > GetMV("MV_VLMINPG") .AND. E2_SALDO > 0', aLegenda[6][1] } )
         EndIf
         Aadd(uRetorno, { 'E2_TIPO == "'+MVPAGANT+'" .and. ROUND(E2_SALDO,2) > 0', aLegenda[5][1] } )
         Aadd(uRetorno, { 'ROUND(E2_SALDO,2) + ROUND(E2_SDACRES,2) = 0', aLegenda[3][1] } )
         Aadd(uRetorno, { '!Empty(E2_NUMBOR)', aLegenda[4][1] } )
         Aadd(uRetorno, { 'ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2)', aLegenda[2][1] } )
         Aadd(uRetorno, { 'E2_TIPO $ "INA/'+MVTXA+'" .and. ROUND(E2_SALDO,2) > 0 .And. E2_OK == "TA"  ', aLegenda[7][1] } )
         Aadd(uRetorno, { '!Empty(E2_NUMBOR) .and.(ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2))', aLegenda[6][1] } )
         Aadd(uRetorno, { '.T.', aLegenda[1][1] } )
      Endif
   Else
      If cAlias = "SE1"
         Aadd(aLegenda, {"BR_AMARELO", "Titulo protestado"})
      Else
         IF !Empty(GetMv("MV_APRPAG")) .or. GetMv("MV_CTLIPAG")
            Aadd(aLegenda, {"BR_AMARELO",  "Titulo aguardando liberacao"})
         EndIf
      Endif
      BrwLegenda(cCadastro, "Teste", aLegenda)
   Endif
Return uRetorno

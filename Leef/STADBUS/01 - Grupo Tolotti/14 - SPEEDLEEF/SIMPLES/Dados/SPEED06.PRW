//{IX} ================================================================================
//{IX} 000028 = User function SPEED06()
//{IX} 000035 = Static Function BAIXARFIN()
//{IX} 000075 = Static Function cSQLDados(lLiqds)
//{IX} 000106 = Static Function ValidPerg()
//{IX} 000120 = Static Function REALIZAB(cNextTrb)
//{IX} ================================================================================
#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED06.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 09/01/2020                                                          ##
// Objetivo..: Programa responsavel por Baixar (Protheus), de forma manual os      ##
//           : títulos enviados para a SpeedLeef.                                  ##
//           : > Chamada via "Outras ações" do Funções contas a Receber            ##
//           : (Baixar Manual)                                                     ##
// ##################################################################################
User function SPEED06()
   Private cPerg      := "SPEED06"
   ValidPerg()
   If Pergunte(cPerg, .T.)
      BAIXARFIN()
   EndIf
Return
Static Function BAIXARFIN()
   Local cNextTrb   := GetNextAlias()
   Local aAtualiza  := {}
   Local cSitTitSL  := ""
   Local aBaixas    := {}
   dbUseArea(.T., "TOPCONN", TCGenQry(,,cSQLDados()), cNextTrb, .F., .T.)
   While !(cNextTrb)->(EOF())
      Aadd(aAtualiza, AllTrim((cNextTrb)->E1_IDSPEED))
      (cNextTrb)->(DbSkip())
   EndDo
   If Len(aAtualiza) > 0
         MsgInfo(VARINFO("aAtualiza",aAtualiza),"nO baixafin")
          (cNextTrb)->(DbGotop())
         While !(cNextTrb)->(EOF())
            cSitTitSL := AllTrim(Posicione("YA1", 3, xFilial("YA1")+(cNextTrb)->YA1_NRDOC,"YA1_ITSSIT"))
            If cSitTitSL $ "S3|S5|S8"
               If REALIZAB(cNextTrb)
                  Aadd(aBaixas, { (cNextTrb)->E1_FILIAL, (cNextTrb)->E1_PREFIXO, (cNextTrb)->E1_NUM, (cNextTrb)->E1_PARCELA,;
                  (cNextTrb)->E1_TIPO, (cNextTrb)->E1_VALOR, STOD((cNextTrb)->E1_EMISSAO), STOD((cNextTrb)->E1_VENCTO),;
                  (cNextTrb)->E1_NUMBOR, (cNextTrb)->E1_CLIENTE, (cNextTrb)->A1_LOJA, (cNextTrb)->A1_NOME } )
               EndIf
            EndIf
            (cNextTrb)->(DbSkip())
         EndDo
   EndIf
   (cNextTrb)->(DBCloseArea())
   If Len(aBaixas) > 0
      U_SPEED07(aBaixas)
      Return .T.
   Else
      MsgBox("Não foram encontrados títulos para Baixa", "Baixa SPEED Leef", "INFO")
      Return .F.
   EndIf
Return .T.
Static Function cSQLDados(lLiqds)
   Local cQuery := ''
   cQuery := "Select SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_VALOR, SE1.E1_EMISSAO, " + CRLF
   cQuery += "   SE1.E1_VENCTO, SE1.E1_NUMBOR, SE1.E1_CLIENTE, SE1.E1_IDSPEED, SE1.E1_ITSSIT, " + CRLF
   cQuery += "   YA1.YA1_NRDOC, YA1.YA1_ITSSIT, YA1.YA1_PORTAD, YA1.YA1_AGEDEP, YA1.YA1_CONTA, " + CRLF
   cQuery += "   SA1.A1_LOJA, SA1.A1_NOME " + CRLF
   cQuery += "From " + RetSqlName("SE1") + " SE1 " + CRLF
   cQuery += "   Inner Join " + RetSqlName("YA1") + " YA1 On YA1.YA1_FILIAL = SE1.E1_FILIAL " + CRLF
   cQuery += "      And YA1.YA1_PREFIX = SE1.E1_PREFIXO " + CRLF
   cQuery += "      And YA1.YA1_NUM = SE1.E1_NUM " + CRLF
   cQuery += "      And YA1.YA1_PARCEL = SE1.E1_PARCELA " + CRLF
   cQuery += "      And YA1.YA1_TIPO = SE1.E1_TIPO " + CRLF
   cQuery += "      And YA1.YA1_SPEED = SE1.E1_IDSPEED " + CRLF
   cQuery += "   Inner Join " + RetSqlName("SA1") + " SA1 On SA1.A1_COD = SE1.E1_CLIENTE And SA1.A1_LOJA = SE1.E1_LOJA "
   cQuery += "Where SE1.E1_IDSPEED <> ' ' " + CRLF
   cQuery += "   And SE1.E1_ITSSIT In ('S9','S5','S6') " + CRLF // ## S9 - REMESSA/S5 - REGISTRADO/S6 - LIQUIDADO
   cQuery += "   And SE1.E1_NUMBOR Between '" + MV_PAR01 + "' And '" + MV_PAR02 + "' " + CRLF
   cQuery += "   And SE1.E1_FILIAL Between '" + MV_PAR06 + "' And '" + MV_PAR07 + "' " + CRLF
   cQuery += "   And SE1.E1_VENCTO Between '" + DTOS(MV_PAR08) + "' And '" + DTOS(MV_PAR09) + "' " + CRLF
   cQuery += "   And SE1.D_E_L_E_T_ <> '*' " + CRLF
   cQuery += "   And YA1.D_E_L_E_T_ <> '*' " + CRLF
   If !Empty(MV_PAR03)
      cQuery += "   And YA1.YA1_PORTAD = '" + MV_PAR03 + "' " + CRLF
   EndIf
   If !Empty(MV_PAR04)
      cQuery += "   And YA1.YA1_AGEDEP = '" + MV_PAR04 + "' " + CRLF
   EndIf
   If !Empty(MV_PAR05)
      cQuery += "   And YA1.YA1_CONTA = '" + MV_PAR05 + "' " + CRLF
   EndIf
Return cQuery
Static Function ValidPerg()
   Local aPerg := {}
   aadd(aPerg, {'01','Do Bordero?'       ,'','','mv_ch01','C',06,0,,'G','','MV_PAR01','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'02','Ate o Bordero?'    ,'','','mv_ch02','C',06,0,,'G','','MV_PAR02','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'03','Codigo do Banco?'  ,'','','mv_ch03','C',03,0,,'G','','MV_PAR03','','','','','','','','','','','','','','SA6','S','','',''})
   aadd(aPerg, {'04','Codigo da Agencia?','','','mv_ch04','C',05,0,,'G','','MV_PAR04','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'05','Codigo da Conta?'  ,'','','mv_ch05','C',10,0,,'G','','MV_PAR05','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'06','Da Filial?'       ,'','','mv_ch06','C',02,0,,'G','','MV_PAR06','','','','','','','','','','','','','','SM0_01','S','','',''})
   aadd(aPerg, {'07','Ate Filial?'       ,'','','mv_ch07','C',02,0,,'G','','MV_PAR07','','','','','','','','','','','','','','SM0_01','S','','',''})
   aadd(aPerg, {'08','Vencimento De?'    ,'','','mv_ch08','D',10,0,,'G','','MV_PAR08','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'09','Vencimento Ate?'   ,'','','mv_ch09','D',10,0,,'G','','MV_PAR09','','','','','','','','','','','','','','','S','','',''})
   U_SPEEDSX1(aPerg, cPerg)
Return
// ## PASS: Reformular função e passar para User Function, POIS Será utilizada em outras rotinas
Static Function REALIZAB(cNextTrb)
   Local aTitulo    := {}
   lMsErroAuto := .F.
   aTitulo := {{"E1_PREFIXO" , (cNextTrb)->E1_PREFIXO , Nil    },;
   {"E1_NUM"      , (cNextTrb)->E1_NUM        , Nil    },;
   {"E1_PARCELA"  , (cNextTrb)->E1_PARCELA    , Nil    },;
   {"E1_TIPO"     , (cNextTrb)->E1_TIPO       , Nil    },;
   {"AUTMOTBX"    , "NOR"                     , Nil    },;
   {"AUTBANCO"    , (cNextTrb)->YA1_PORTAD    , Nil    },;
   {"AUTAGENCIA"  , (cNextTrb)->YA1_AGEDEP    , Nil    },;
   {"AUTCONTA"    , (cNextTrb)->YA1_CONTA     , Nil    },;
   {"AUTDTBAIXA"  , dDataBase                 , Nil    },;
   {"AUTDTCREDITO", dDataBase                 , Nil    },;
   {"AUTHIST"     , "BAIXA SPEED LEEF"        , Nil    },;
   {"AUTJUROS"    , 0                         , Nil,.T.},;
   {"AUTVALREC"   , (cNextTrb)->E1_VALOR      , Nil    }}
   MSExecAuto({|x,y| Fina070(x,y)}, aTitulo, 3)
   If !lMsErroAuto
      U_SPEEDUPF((cNextTrb)->YA1_NRDOC) // ## Grava Situação na tabela SE1. Busca situacao da YA1 que nesse ponto deve ser S6 = Liquidado
      Return .T.
   else
      ALERT("Erro NA BAIXA do "+(cNextTrb)->E1_NUM)
   EndIf
Return .F.

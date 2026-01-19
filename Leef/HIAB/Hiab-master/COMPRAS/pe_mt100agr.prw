//{IX} ================================================================================
//{IX} 000016 = User Function MT100AGR()
//{IX} ================================================================================
#include 'rwmake.ch'
#Include 'Protheus.ch'
#Define  CRLF    (chr(13)+chr(10))
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ºPrograma  ³PE_MT100AGR ºAutor ³Microsiga           º Data ³  08/11/13  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³PE apos gravacao do documentos de entrada                   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ MP 11                                                      º±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
User Function MT100AGR()
   Local aArea  := GetArea()
   Local aAreaSD1 := SD1->(GetArea())
   Local aAreaSC2 := SC2->(GetArea())
   Local nQtdServ := 0
   If INCLUI .or. ALTERA //ALTERA É USADO NA CLASSIFICAÇÃOINCLUI
      //------------------------------------------------
      // guardiao xml Manifesto destinatario
      // trecho abaixo cfe fonte guardiao de 23/03/2022 14:41hs
      if (FunName() == 'FXREPDFE' .or. FunName() == 'MATA103') .and. upper(alltrim(cEspecie)) == 'SPED' .and. (INCLUI .or. ALTERA) .and. CFORMUL == 'N'
         cCGCEmit := FBUSCACPO("SA2", 1 , xfilial("SA2") + SF1->F1_FORNECE + SF1->F1_LOJA, "A2_CGC")
         cIEEmit := FBUSCACPO("SA2", 1 , xfilial("SA2") + SF1->F1_FORNECE + SF1->F1_LOJA, "A2_INSCR")
         cNomeEmit := FBUSCACPO("SA2", 1 , xfilial("SA2") + SF1->F1_FORNECE + SF1->F1_LOJA, "A2_NOME")
         U_FXMANIFE(1,F1_CHVNFE,cSerie,cNFiscal,dDEmissao,dDEmissao, SF1->F1_VALBRUT, cNomeEmit,cCGCEmit,cIEEmit, .F.,"210200","")
      endif
      //------------------------------------------------
      //Testa se NF de entrada é de serviço de BN
      SD1->( dbSetOrder(1) )
      SD1->( dbSeek(xFilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA,.f.) )
      While SD1->( !Eof() ) .And. SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA == SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA
         // alterado por Luciano Correa em 31/01/14, a cobranca do servico e no CFOP 1124, as mercadorias que retornam no CFOP 1902 e 1925....
         //If !Empty(SD1->D1_OP) .and. Alltrim(SD1->D1_CF) $ "1902/2902/1925/2925" //Se for retorno de Beneficiamento, devemos trocar o local padrão para o do fornecedor.
         If !Empty(SD1->D1_OP) .and. Alltrim(SD1->D1_CF) $ "1124/2124/1125/2125"
            SC2->( dbSetOrder( 1 ) )
            SC2->( dbSeek( xFilial( 'SC2' ) + SD1->D1_OP, .f. ) )
            If !Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA)
               nQtdServ := SD1->D1_QUANT
               // inserido por Luciano Correa em 15/01/14...
               // JP ele verifica a operação 01 baseada no roteiro é 01 e faz o execauto com a 01
               SG2->( dbSetOrder( 1 ) ) // G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
               SG2->( dbSeek( xFilial( 'SG2' ) + SC2->C2_PRODUTO + If( !Empty( SC2->C2_ROTEIRO ), SC2->C2_ROTEIRO, '01' ) + '01', .f. ) )
               aMata680 := {}
               aadd(aMata680,{"H6_FILIAL"   ,  xFilial("SH6")      ,Nil})
               aadd(aMata680,{"H6_OP"       ,  SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)    ,Nil})
               aadd(aMata680,{"H6_PRODUTO"  ,  SC2->C2_PRODUTO   ,Nil})
               aadd(aMata680,{"H6_LOCAL"    ,  SC2->C2_LOCAL     ,Nil})
               aadd(aMata680,{"H6_CODROT"   ,  SC2->C2_ROTEIRO     ,Nil})
               aadd(aMata680,{"H6_OPERAC"   ,  '01'             ,Nil})
               // substituido por Luciano Correa em 15/01/14...
               //aadd(aMata680,{"H6_RECURSO"  ,  '699'            ,Nil})
               aadd(aMata680,{"H6_RECURSO"  ,  SG2->G2_RECURSO    ,Nil})
               aadd(aMata680,{"H6_QTDPROD"  ,  NQtdServ      ,Nil})
               // inserido por Luciano Correa em 08/08/14...
               aadd(aMata680,{"H6_DATAFIN"  ,  dDataBase     ,Nil})
               lMsErroAuto := .F.
               msExecAuto({|x,y|MATA681(x,y)},aMata680, 3 )
               If lMsErroAuto
                  Mostraerro()
               EndIf
               //tenho de saber a ultima operação para fazer o apontamento
               cQuery := " SELECT MAX(G2_OPERAC) ULTOPER "
               cQuery += " FROM " + RetSqlName("SG2") + CRLF
               cQuery += " WHERE G2_FILIAL   = '" + xFilial("SG2")   + "' " + CRLF
               cQuery += " AND   G2_PRODUTO  = '" + SC2->C2_PRODUTO  + "' " + CRLF
               // substituido por Luciano Correa em 15/01/14...
               //cQuery += " AND   G2_CODIGO   = '" + SC2->C2_ROTEIRO  + "' " + CRLF
               cQuery += " AND   G2_CODIGO   = '" + If( !Empty( SC2->C2_ROTEIRO ), SC2->C2_ROTEIRO, '01' )  + "' " + CRLF
               cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
               dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.)
               cUltOper := TW1->ULTOPER
               TW1->( dbCloseArea() )
               // inserido por Luciano Correa em 15/01/14...
               If cUltOper <> '01'
                  // inserido por Luciano Correa em 15/01/14...
                  SG2->( dbSetOrder( 1 ) ) // G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
                  SG2->( dbSeek( xFilial( 'SG2' ) + SC2->C2_PRODUTO + If( !Empty( SC2->C2_ROTEIRO ), SC2->C2_ROTEIRO, '01' ) + cUltOper, .f. ) )
                  aMata680 := {}
                  aadd(aMata680,{"H6_FILIAL"   ,  xFilial("SH6")      ,Nil})
                  aadd(aMata680,{"H6_OP"       ,  SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)    ,Nil})
                  aadd(aMata680,{"H6_PRODUTO"  ,  SC2->C2_PRODUTO   ,Nil})
                  aadd(aMata680,{"H6_LOCAL"    ,  SC2->C2_LOCAL     ,Nil})
                  aadd(aMata680,{"H6_CODROT"   ,  SC2->C2_ROTEIRO     ,Nil})
                  aadd(aMata680,{"H6_OPERAC"   ,  cUltOper            ,Nil})
                  // substituido por Luciano Correa em 15/01/14...
                  //aadd(aMata680,{"H6_RECURSO"  ,  '699'            ,Nil})
                  aadd(aMata680,{"H6_RECURSO"  ,  SG2->G2_RECURSO    ,Nil})
                  aadd(aMata680,{"H6_QTDPROD"  ,  NQtdServ      ,Nil})
                  // inserido por Luciano Correa em 08/08/14...
                  aadd(aMata680,{"H6_DATAFIN"  ,  dDataBase     ,Nil})
                  lMsErroAuto := .F.
                  msExecAuto({|x,y|MATA681(x,y)},aMata680, 3 )
                  If lMsErroAuto
                     Mostraerro()
                  EndIf
               EndIf
            EndIf
         EndIf
         SD1->( dbSkip() )
      End
   EndIf
   RestArea(aAreaSC2)
   RestArea(aAreaSD1)
   RestArea(aArea)
Return

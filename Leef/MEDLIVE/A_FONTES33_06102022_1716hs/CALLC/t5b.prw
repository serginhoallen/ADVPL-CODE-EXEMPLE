//{IX} ================================================================================
//{IX} 000017 = User Function T5b(_cOr)// Gera PDF - Gera PDF da cotação
//{IX} 000027 = Static Function fImprime()// Imprime cotação
//{IX} 000214 = Static Function fImpCabec( xoPrinter )///  Imprime cabeçalho
//{IX} 000274 = Static Function fImpRoda( xoPrinter, nLinhaAtu, lUltima, nTotal ,nTotSayT,nTotSayS ) //Imprime rodapé
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "ap5mail.ch"
#DEFINE IMP_DISCO 1
#DEFINE IMP_SPOOL 2
#DEFINE IMP_EMAIL 3
#DEFINE IMP_EXCEL 4
#DEFINE IMP_HTML  5
#DEFINE IMP_PDF   6
User Function T5b(_cOr)// Gera PDF - Gera PDF da cotação
   // Leef Tecnologia - Diógnes Barazzutti - Fevereiro/2019
   // ------------------------------------------------ --
   Private nPagina := 0
   Private cOrPDF  :=_cOr
   CursorWait()
   fImprime()
   CursorArrow()
Return
// -----------------------------------------------
Static Function fImprime()// Imprime cotação
   // -----------------------------------------------
   Local xoPrinter  := nil
   Local nTotal   := 0
   Local nTotSayT   := 0
   Local nTotSayS   := 0
   Local cPathInServer := "C:\ACOTACAO"
   Local nQtditens   := 0
   Private nMaxLin   := 520
   //
   PRIVATE nLargura := 189
   PRIVATE nAltura  := 67
   PRIVATE nLargura2:= 46
   PRIVATE nAltura2 := 72
   PRIVATE nLinIni  := 30
   PRIVATE nColIni  := 12
   PRIVATE nLinFim  := 580//830
   PRIVATE nColFim  := 830//580
   //
   PRIVATE nColSecCli  := 15
   PRIVATE nColItem    := nColSecCli +  40
   PRIVATE nColCod     := nColItem   +  40
   PRIVATE nColDesc    := nColCod    +  40
   PRIVATE nColUN      := nColDesc   + 350
   PRIVATE nColQuant   := nColUn     +  45  // 50
   PRIVATE nColPrUnit  := nColQuant  +  70
   PRIVATE nColTotal   := nColPrUnit +  90
   PRIVATE nColICMST   := nColTotal  +  30
   PRIVATE nColTitulo := 420
   PRIVATE nLinAux
   Private _oFont18N := TFont():New( "ARIAL", , -18, .T. )
   Private _oFont14N := TFont():New( "ARIAL", , -14, .T. )
   Private _oFont12N := TFont():New( "ARIAL", , -12, .T. )
   Private _oFont12  := TFont():New( "ARIAL", , -12, .F. )
   Private _oFont10  := TFont():New( "ARIAL", , -10, .F. )
   Private _oFont9   := TFont():New( "ARIAL", , -9, .F. )
   Private _oFont9N  := TFont():New( "ARIAL", , -9, .T. )
   Private _oFont8   := TFont():New( "ARIAL", , -8, .F. )
   Private _oFont7N  := TFont():New( "ARIAL", , -7, .T. )
   Private _oFont7   := TFont():New( "ARIAL", , -7, .F. )
   Private _oFont6N  := TFont():New( "ARIAL", , -6, .T. )
   Private _oFont6   := TFont():New( "ARIAL", , -6, .F. )
   Private cSUB5 := ''
   If IsInCallStack ("U_T5A")
      cSUB5 := 'Preped'
      dbselectarea('SUBH')
   Else
      cSUB5:= 'Cota'
      dbselectarea('SUB5')
   EndIf
   dbgotop()
   If xoPrinter == nil
      If cOrPDF == 'pdf'
         xoPrinter:=FWMSPrinter():New( c5Codigo, IMP_PDF, .F., cPathInServer, .F. )
      elseIf cOrPDF == 'email'
         xoPrinter:=FWMSPrinter():New( c5Codigo, IMP_PDF, .F., cPathInServer, .T. )
      EndIf
   EndIf
   if !ExistDir("C:\ACOTACAO")
      MakeDir("C:\ACOTACAO")
   endif
   xoPrinter:SetResolution(72)
   xoPrinter:SetLandScape()
   xoPrinter:SetPaperSize( 9 )//-- 620 x 876 A4
   xoPrinter:SetMargin( 10, 10, 10, 10 )
   //
   if xoPrinter:nModalResult <> PD_OK
      FreeObj(xoPrinter)
      RETURN
   endif
   //xoPrinter:cPathPDF :="C:\ACOTACAO"
   // Imprime cabeçalho
   nLinAux := fImpCabec(@xoPrinter)
   If cSUB5== 'Cota'
      dbselectarea("SUB5")
      dbgotop()
   Else
      dbselectarea("SUBH")
      dbgotop()
   EndIf
   nSizeSay := xoPrinter:GetTextWidth(Transform( SUB5->UBQUANT, "@E 99,999,999"  ), _oFont14N)
   //
   //*********************************************
   cTipo := Posicione("SA1",1,filsa1+ c5CodCli + c5Loja,"A1_TIPO")
   //-------------------------------------
   MaFisIni(c5CodCli,;                      // 01 - Codigo Cliente/Fornecedor
   c5loja,;                                 // 02 - Loja do Cliente/Fornecedor
   "C",;                                    // 03 - C:Cliente , F:Fornecedor
   "N",;                                    // 04 - Tipo da NF
   cTipo,;                                  // 05 - Tipo do Cliente/Fornecedor
   MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
   ,;                                       // 07 - Tipo de complemento
   ,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
   "SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
   "MATA461")                               // 10 - Nome da rotina que esta utilizando a funcao
   //*********************************************
   //
   do while !eof()
      If nLinAux >= nMaxLin
         nLinAux := fImpRoda(@xoPrinter, nLinAux, .F.,0)
      EndIf
      // (  Todos  )  ou  ( Selecionados  e marcados OK )  ou  (não selecionados e não marcados)
      If cSUB5== 'Cota'
         //If (nOpc == 1) .OR. (nOpc==2 .AND. SUB5->OK==cMark) .OR.pm ( nOpc==3 .AND. SUB5->OK!=cMark )
         If !empty(SUB5->OK)  // machado 13/05/20 imprimir so os marcados chamado `48004
            nLinAux += 12
            //
            cBCodIte  :=SUB5->UBPRODUTO
            nBQuantid :=SUB5->UBQUANT
            nBPrUniven:=SUB5->UBVRUNIT
            nBTotal   :=SUB5->UBQUANT*SUB5->UBVRUNIT
            nValSaySt :=u_valst(.f.,c5CodCli,c5Loja,SUB5->UBPRODUTO)
            nValSaySt :=u_valst(.f.,c5CodCli,c5Loja,SUB5->UBPRODUTO)  // repete, a primeira vez tem um delay e pode dar resultado errado.
            //
            SayAl1:=Alltrim(SUB5->UBITEMPC                                                      )
            SayAl2:=Alltrim(SUB5->UBITEM                                                        )
            SayAl3:=Alltrim(SUB5->UBPRODUTO                                                     )
            SayAl4:=Alltrim(POSICIONE("SB1",1,filSB1+SUB5->UBPRODUTO,"B1_DESC")                 )
            SayAl6:=Alltrim(SUB5->UBUM               )
            SayAl7:=Alltrim(Transform( SUB5->UBQUANT,       "@E 999,999.999")                    )
            SayAl8:=Alltrim(Transform( SUB5->UBVRUNIT, "@E 99,999,999.9999")                    )
            SayAl9:=Alltrim(Transform( SUB5->UBQUANT*SUB5->UBVRUNIT, "@E 999,999,999.99")       )
            SayAl5:=Alltrim(Transform( nValSaySt,"@E 999,999.99")        )
            xoPrinter:SayAlign(nLinAux, nColSecCli    , SayAl1, _oFont10, xoPrinter:GetTextWidth(SayAl1    , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColItem      , SayAl2, _oFont10, xoPrinter:GetTextWidth(SayAl2    , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColCod       , SayAl3, _oFont10, xoPrinter:GetTextWidth(SayAl3     , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColDesc      , SayAl4, _oFont10, xoPrinter:GetTextWidth(SayAl4    , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColUN   +55  , SayAl6, _oFont10, xoPrinter:GetTextWidth(SayAl6    , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColQuant-65  , SayAl7, _oFont10, xoPrinter:GetTextWidth("99,999.999"  , _oFont10), ,CLR_BLACK , 1, 2)
            xoPrinter:SayAlign(nLinAux, nColPrUnit-155, SayAl8, _oFont10, xoPrinter:GetTextWidth("99,999,999.9999" , _oFont10), ,CLR_BLACK , 1, 2)
            xoPrinter:SayAlign(nLinAux, nColTotal -155, SayAl9, _oFont10, xoPrinter:GetTextWidth("999,999,999.99" , _oFont10), ,CLR_BLACK , 1, 2)
            xoPrinter:SayAlign(nLinAux, nColICMST -135, SayAl5, _oFont10, xoPrinter:GetTextWidth("999,999,999.99" , _oFont10), ,CLR_BLACK , 1, 2)
            nTotSayT +=(SUB5->UBQUANT * SUB5->UBVRUNIT)
            nTotSayS += nValSaySt
            nTotal  +=(SUB5->UBQUANT * SUB5->UBVRUNIT) + nValSaySt
            nQtditens++
         EndIf
      Else
         If !empty(SUBH->OK)
            nLinAux += 12
            //
            cBCodIte  :=SUBH->UBPRODUTO
            nBQuantid :=SUBH->UBQUANT
            nBPrUniven:=SUBH->UBVRUNIT
            nBTotal   :=SUBH->UBQUANT*SUBH->UBVRUNIT
            nValSaySt :=u_valst(.f.,c5CodCli,c5Loja,SUBH->UBPRODUTO)
            nValSaySt :=u_valst(.f.,c5CodCli,c5Loja,SUBH->UBPRODUTO)  // repete, a primeira vez tem um delay e pode dar resultado errado.
            //
            SayAl1:=Alltrim(SUBH->UBITEMPC                                )
            SayAl2:=Alltrim(SUBH->UBITEM                                  )
            SayAl3:=Alltrim(SUBH->UBPRODUTO                               )
            SayAl4:=Alltrim(POSICIONE("SB1",1,filSB1+SUBH->UBPRODUTO,"B1_DESC")    )
            SayAl6:=Alltrim(SUBH->UBUM                                   )
            SayAl7:=Alltrim(Transform( SUBH->UBQUANT,  "@E 99,999.999")                  )
            SayAl8:=Alltrim(Transform( SUBH->UBVRUNIT, "@E 99,999,999.9999")             )
            SayAl9:=Alltrim(Transform( SUBH->UBQUANT*SUBH->UBVRUNIT, "@E 999,999,999.99") )
            SayAl5:=Alltrim(Transform(nValSaySt,"@E 999,999.99")       )
            xoPrinter:SayAlign(nLinAux, nColSecCli  , SayAl1, _oFont10, xoPrinter:GetTextWidth(SayAl1       , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColItem   , SayAl2, _oFont10, xoPrinter:GetTextWidth(SayAl2       , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColCod   , SayAl3, _oFont10, xoPrinter:GetTextWidth(SayAl3       , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColDesc   , SayAl4, _oFont10, xoPrinter:GetTextWidth(SayAl4       , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColUN   +55, SayAl6, _oFont10, xoPrinter:GetTextWidth(SayAl6    , _oFont10), ,CLR_BLACK , 0, 2)
            xoPrinter:SayAlign(nLinAux, nColQuant  -65, SayAl7, _oFont10, xoPrinter:GetTextWidth("99,999.999"  , _oFont10), ,CLR_BLACK , 1, 2)
            xoPrinter:SayAlign(nLinAux, nColPrUnit -155, SayAl8, _oFont10, xoPrinter:GetTextWidth("99,999,999.9999" , _oFont10), ,CLR_BLACK , 1, 2)
            xoPrinter:SayAlign(nLinAux, nColTotal -155, SayAl9, _oFont10, xoPrinter:GetTextWidth("999,999,999.99" , _oFont10), ,CLR_BLACK , 1, 2)
            xoPrinter:SayAlign(nLinAux, nColICMST -135, SayAl5, _oFont10, xoPrinter:GetTextWidth("999,999,999.99" , _oFont10), ,CLR_BLACK , 1, 2)
            nTotSayT +=(SUBH->UBQUANT * SUBH->UBVRUNIT)
            nTotSayS += nValSaySt
            nTotal  +=(SUBH->UBQUANT * SUBH->UBVRUNIT) + nValSaySt
            nQtditens++
         EndIf
      EndIf
      If cSUB5== 'Cota'
         dbselectarea("SUB5")
      Else
         dbselectarea("SUBH")
      EndIf
      dbskip()
   end
   MaFisEnd()
   If nQtditens == 0
      msgInfo('Não há dados para imprimir','Atenção')
      Return
   EndIf
   fImpRoda( xoPrinter, nLinAux, .T., nTotal,nTotSayT,nTotSayS)
   xoPrinter:EndPage()
   xoPrinter:Print()
   FreeObj(xoPrinter)
   If ( cOrPDF == 'email')
      //    u_envEm("C:\TEMP\")
   EndIf
Return
//-------------------------------------------------------
//-------------------------------------------------------
Static Function fImpCabec( xoPrinter )///  Imprime cabeçalho
   //-------------------------------------------------------
   Local cBitmap  := GetSrvProfString("StartPath", "") + "LogoCota.bmp"
   Local cBitmap2 := GetSrvProfString("StartPath", "") + "LogoCota2.bmp"
   Local oBrush1 := TBrush():New( , CLR_BLACK)
   Local cPDFEnd := ''
   Local cPDFMun := ''
   xoPrinter:StartPage()
   nPagina += 1
   nLinAux := nLinIni
   xoPrinter:Box( nLinIni, nColIni, nLinFim, nColFim )
   xoPrinter:SayBitmap( nLinIni + 10, nColIni + 5, cBitmap, nLargura, nAltura )
   m0nomecom:=alltrim(sm0->m0_nomecom)              // "MEDILAR IMPORTACAO E DISTRIBUICAO DE PRODUTOS MEDICO HOSPITALARES S/A"
   m0cgc    :="CNPJ: "    +sm0->m0_cgc              // "CNPJ:     07.752.236/0001-23"
   m0endcob :="Endereço: "+alltrim(sm0->m0_endcob)  // "Endereço: R NORBERTO OTTO WILD"
   m0cidcob :="Cidade/UF: "+alltrim(sm0->m0_cidcob)+"/"+sm0->m0_estcob //"Cidade/UF: VERA CRUZ/RS"
   m0tel    :="Telefone: " +alltrim(sm0->m0_tel)    // "Telefone: (51)3718-7600"
   xoPrinter:Say( nLinIni + 10, nLargura +10, m0nomecom, _oFont12N, 50, CLR_BLACK )
   xoPrinter:Say( nLinIni + 30, nLargura +10, m0cgc    , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinIni + 45, nLargura +10, m0endcob , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinIni + 60, nLargura +10, m0cidcob , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinIni + 75, nLargura +10, m0tel    , _oFont12, 50, CLR_BLACK )
   xoPrinter:SayBitmap( nLinIni +  7 , nColFim - nLargura2 - 5, cBitmap2, nLargura2, nAltura2 )
   xoPrinter:FillRect({ nLinIni + 80 /*TOP*/, nColIni  /*LEFT*/, nLinIni + 80 /*BOTTOM*/, nColFim /*RIGHT*/ }, oBrush1, "-2" )
   nLinAux +=  90
   ///**/
   If cSUB5== 'Cota'
      xoPrinter:Say( nLinAux +5, nColTitulo,  "COTAÇÃO "+IF(EMPTY(SUA->UA_CODBION),"","- ID: "+SUA->UA_CODBION), _oFont14N, 50, CLR_BLACK )
   Else
      xoPrinter:Say( nLinAux +5, nColTitulo,  "PRÉ-PEDIDO ", _oFont14N, 50, CLR_BLACK )
   EndIf
   nLinAux += 20
   ///**/
   xoPrinter:Say( nLinAux +5, nColIni +10, "NR. COTAÇÃO: " + c5Codigo, _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux +5, nColDesc   , "VALIDADE : "   + dToC(d5DtVal),_oFont12,50,CLR_BLACK )
   nLinAux += 20
   If nPagina == 1
      cPDFEnd := POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_END")
      cPDFMun := alltrim(POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_MUN"))+ ' / ' + alltrim(POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_EST"))
      xoPrinter:Say( nLinAux   , nColIni + 10, "Cód./Cliente:  "+ c5Cliente + c5RazSoc  , _oFont12, 50, CLR_BLACK )
      xoPrinter:Say( nLinAux+15, nColIni + 10, "CNPJ:             "+ c5cnpj           , _oFont12, 50, CLR_BLACK )
      xoPrinter:Say( nLinAux+30, nColIni + 10, "Endereço:       "+ cPDFEnd      , _oFont12, 50, CLR_BLACK )
      xoPrinter:Say( nLinAux+45, nColIni + 10, "Cidade/UF:     "+ cPDFMun     , _oFont12, 50, CLR_BLACK )
      nLinAux += 55
   EndIf
   xoPrinter:FillRect( { nLinAux /*TOP*/, nColIni  /*LEFT*/, nLinAux /*BOTTOM*/, nColFim  /*RIGHT*/ }, oBrush1, "-2" )
   nLinAux += 15
   xoPrinter:Say( nLinAux, nColSecCli     ,"Seq.Cli."   , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux, nColItem     ,"Item"       , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux, nColCod      ,"Código"     , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux, nColDesc          ,"Descrição " , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux, nColICMST +30 +50 ,"ST."        , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux, nColUN      +50 ,"UN."        , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux, nColQuant   +50 ,"Quantidade" , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux, nColPrUnit  +50 ,"Preço Unit" , _oFont12, 50, CLR_BLACK )
   xoPrinter:Say( nLinAux, nColTotal   +50 ,"Total"      , _oFont12, 50, CLR_BLACK )
   nLinAux += 15
   dbselectarea('SUB5')
Return nLinAux
//-------------------------------------------------------
Static Function fImpRoda( xoPrinter, nLinhaAtu, lUltima, nTotal ,nTotSayT,nTotSayS ) //Imprime rodapé
   //-------------------------------------------------------
   // ch 53477 - machado - 30/03/21 - correção das observações.
   //-------------------------------------------------------
   Local cTexto1 := "Dúvidas sobre esta cotação, por gentileza entrar em contato com seu vendedor, tendo em mãos o número da cotação."
   Local nLinAux := 0
   Local nTam := 0
   Local i
   // Rodapé do rodapé
   xoPrinter:Say( nLinFim -5 , nColIni + 10, cTexto1, _oFont7N, 100, CLR_BLACK )
   If lUltima
      nTam := len(c5Obs)
      nLin := mlcount(c5Obs,80)
      nLinhaAtu+=25
      xoPrinter:Say( nLinhaAtu, nColIni + 10, "Obs:"                , _oFont10   , 100, CLR_BLACK )
      xoPrinter:SayAlign(nLinhaAtu, nColQuant ,"TOTAL: R$", _oFont12, xoPrinter:GetTextWidth("TOTAL: R$", _oFont12), ,CLR_BLACK , 0, 2)
      xoPrinter:SayAlign(nLinhaAtu, nColTotal  -155,Transform( nTotSayT, "@E 999,999,999.99" ) , _oFont12, xoPrinter:GetTextWidth("999,999,999.99" , _oFont12), ,CLR_BLACK , 1, 2)
      xoPrinter:SayAlign(nLinhaAtu, nColICMST  -135,Transform( nTotSayS, "@E 999,999,999.99" ) , _oFont12, xoPrinter:GetTextWidth("999,999,999.99" , _oFont12), ,CLR_BLACK , 1, 2)
      if nlin>0
         xoPrinter:Say( nLinhaAtu+12, nColIni + 10, memoline(c5Obs,80,1) ,_oFont10   , 200, CLR_BLACK )
      endif   
      nLinhaAtu+=20
      xoPrinter:SayAlign(nLinhaAtu, nColQuant ,"TOTAL FINAL DO PEDIDO: R$", _oFont12, xoPrinter:GetTextWidth("TOTAL FINAL DO PEDIDO: R$", _oFont12), ,CLR_BLACK , 0, 2)
      xoPrinter:SayAlign(nLinhaAtu, nColTotal -105,Transform( nTotal, "@E 999,999,999.99" )  , _oFont12, xoPrinter:GetTextWidth("999,999,999.99" , _oFont12), ,CLR_BLACK , 1, 2)
      nLinhaAtu-=8
      if nlin>1
         For i := 2 to nLin
             nLinhaAtu +=12
             If nLinhaAtu >= nMaxLin
                xoPrinter:EndPage()
                nLinhaAtu:=fImpCabec( @xoPrinter )
                xoPrinter:Say( nLinFim -5 , nColIni + 10, cTexto1, _oFont7N, 100, CLR_BLACK )
                xoPrinter:Say( nLinhaAtu, nColIni + 10, "Obs: (...Cont)" ,_oFont10   , 100, CLR_BLACK )
                nLinhaAtu+=12
             EndIf
             xoPrinter:Say( nLinhaAtu, nColIni + 10, memoline(c5Obs,80,i) , _oFont10   , 1000, CLR_BLACK )
         Next
      endif   
      xoPrinter:Say( nLinFim -25, nColIni + 10, "Data e Local: " + dToC(date()) + " VERA CRUZ / RS" , _oFont9   , 100, CLR_BLACK )
      xoPrinter:Say( nLinFim -15, nColIni + 10, "Vendedor: "     +posicione("SA3",1,filSA3+SUA->UA_VEND ,"A3_NOME"), _oFont9   , 100, CLR_BLACK )
   Else
      xoPrinter:EndPage()
      nLinAux := fImpCabec( @xoPrinter )
   EndIf
Return nLinAux

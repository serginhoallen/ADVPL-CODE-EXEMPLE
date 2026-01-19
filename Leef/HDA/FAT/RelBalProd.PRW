//{IX} ================================================================================
//{IX} 000009 = user function balprod
//{IX} 000496 = static function trimestre  // retorna o inicio e fim do trimestre passado
//{IX} 000508 = static function criadados  // cria tabela temporaria
//{IX} ================================================================================
#include 'protheus.ch'
#include 'topconn.ch'

user function balprod
   // leef - machado - 23/12/20 - chamado 50339
   // relatorio de balanceamento de produção
   // ----------------------------------------------
   local filsb1  := xfilial("SB1")
   local filsd3  := xfilial("SD3")
   local filsb2  := xfilial("SB2")
   local filsc2  := xfilial("SC2")
   local filsc6  := xfilial("SC6")
   local filsf4  := xfilial("SF4")
   local filsd2  := xfilial("SD2")
   Local _cDir   := "C:\TEMP\"
   Local cArquivo:= 'BalProd.xml'
   local wsheet  := "BalDeProducao"
   local ctable  := "Balanceamento de Produção"
   local qry     := ""
   local crlf    := chr(13)+chr(10)
   local iniano  := str(year(date()),4,0)+"0101"  // se for 12 meses use monthsub(date(),12)
   local initri  := trimestre()[1]
   local fimtri  := trimestre()[2]
   local iniman  := date()   // será populado com o inicio do mes anterior
   local aFields := {}
   local tmptbl  := ""
   local filtmp
   local nn
   Local oReport as Object
   Local oSection as Object
   Private oExcel
   Private cPerg:= "BALPRODUCA"
   Private aPerg:={}
   //------------------------------
   If !Existdir(_cDir)
      MakeDir(_cDir)
   Endif
   cArquivo := _cDir+cArquivo
   //------------------------------
   //              1      2                3         4     5        6        7           8    9        0          1       2       3
   //..   Grupo    Ordem, Pergunt        , Variavl , Tipo, Tamanho, Decimal, Var01     , GSC, F3      ,valid    , presel, def01 , def02   .....
   aAdd( aPerg , { "01" , "Produto de ", "mv_ch1", "C" ,  30     , 0      , "MV_PAR01", "G", "SB1"   ,""       , 0     , ""    , "" })
   aAdd( aPerg , { "02",  "Produto Ate", "mv_ch2", "C" ,  30     , 0      ," MV_PAR02", "G", "SB1"   ,""       , 0     , ""    , "" })
   aAdd( aPerg , { "03" , "Data de    ", "mv_ch3", "D" ,  8      , 0      , "MV_PAR03", "G", ""      ,""       , 0     , ""    , "" })
   aAdd( aPerg , { "04" , "Data Ate   ", "mv_ch4", "D" ,  8      , 0      , "MV_PAR04", "G", ""      ,""       , 0     , ""    , "" })
   aAdd( aPerg , { "05" , "Saida      ", "mv_ch5", "C" ,  1      , 0      , "MV_PAR05", "C", ""      ,""       , 1     , "Relatorio"    , "Excel" })

   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         SX1->X1_GRUPO   := cPerg
         SX1->X1_ORDEM   := aPerg[nn,01]
         SX1->X1_PERGUNT := aPerg[nn,02]
         SX1->X1_VARIAVL := aPerg[nn,03]
         SX1->X1_TIPO    := aPerg[nn,04]
         SX1->X1_TAMANHO := aPerg[nn,05]
         SX1->X1_DECIMAL := aPerg[nn,06]
         SX1->X1_VAR01   := aPerg[nn,07]
         SX1->X1_GSC     := aPerg[nn,08]
         SX1->X1_F3      := APERG[nn,09]
         SX1->X1_VALID   := APERG[nn,10]
         SX1->X1_PRESEL  := APERG[nn,11]
         SX1->X1_DEF01   := APERG[nn,12]
         SX1->X1_DEF02   := APERG[nn,13]
         MsUnlock()
      Endif
   Next
   If !Pergunte(cPerg,.T.,"Balanceamento de Producao")
      Return
   Endif
   //------------------------------
   filtmp:=CRIAdados()
   //------------------------------
   // obtenção de dados
   // OPs abertas do mes anterior ate a data do relatorio e com saldo em aberto
   iniman:=left(dtos(MonthSub(Date(),1)),6)+"01" 
   qry:="SELECT C2_PRODUTO, SUM(C2_QUANT-C2_QUJE) AS C2QUANT"+crlf
   qry+=" FROM "+RETSQLNAME("SC2")+" C2"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND C2_PRODUTO=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE C2_EMISSAO>='"+INIMAN+"' AND C2_EMISSAO<='"+DTOS(MV_PAR04)+"'"+crlf
   qry+=" AND C2_PRODUTO>='"+MV_PAR01+"' AND C2_PRODUTO<='"+MV_PAR02+"'"+crlf
   qry+=" AND C2_FILIAL='"+FILSC2+"'"+crlf
   qry+=" AND C2.D_E_L_E_T_=' '"+crlf
   qry+=" GROUP BY C2_PRODUTO"+crlf
   qry+=" HAVING SUM(C2_QUANT-C2_QUJE)>0"
   qry+=" ORDER BY C2_PRODUTO"+crlf
   //MEMOWRITE("C:\TEMP\OPABE.TXT", QRY)
   TCQUERY qry NEW ALIAS "OPABE"
   dbgotop()
   do while !eof()
      DBSELECTAREA("DADOS")
      RECLOCK("DADOS",.T.)   
      DADOS->CODIGO:=opabe->c2_produto
      DADOS->OPABER:=opabe->c2quant
      DBSELECTAREA("OPABE")
      dbskip()
   enddo
   dbclosearea()
   //------------------------------
   // OPs apontadas  - CORRETO
   qry:="SELECT D3_COD, SUM(D3_QUANT) AS D3QUANT"+crlf
   qry+=" FROM "+RETSQLNAME("SD3")+" D3"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND D3_COD=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE (D3_CF='PR0' OR D3_CF='PR1')"+crlf  // apontadas no periodo
   qry+=" AND D3_EMISSAO>='"+dtos(mv_par03)+"' AND D3_EMISSAO<='"+DTOS(MV_PAR04)+"'"+crlf
   qry+=" AND D3_COD>='"+MV_PAR01+"' AND D3_COD<='"+MV_PAR02+"'"+crlf
   qry+=" AND D3_FILIAL='"+FILSD3+"'"+crlf
   qry+=" AND D3.D_E_L_E_T_=' '"+crlf
   qry+=" GROUP BY D3_COD"+crlf
   qry+=" ORDER BY D3_COD"+crlf
   //MEMOWRITE("C:\TEMP\OPAPO.TXT", QRY)
   TCQUERY qry NEW ALIAS "OPAPO"
   dbgotop()
   do while !eof()
      DBSELECTAREA("DADOS")
      DBSEEK(opapo->D3_COD)
      IF FOUND()
         DADOS->OPREPO:=INT(opapo->D3QUANT)
      else
         RECLOCK("DADOS",.T.)
         DADOS->CODIGO:=opapo->D3_COD
         DADOS->OPREPO:=INT(opapo->D3QUANT)
      Endif
      DBSELECTAREA("OPAPO")
      dbskip()
   enddo
   dbclosearea()
   //------------------------------
   // OPs extornadas CORRETO
   qry:="SELECT D3_COD, SUM(D3_QUANT) AS D3QUANT"+crlf
   qry+=" FROM "+RETSQLNAME("SD3")+" D3"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND D3_COD=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE (D3_CF='ER0' OR D3_CF='ER1')"+crlf    // extornadas no periodo
   qry+=" AND D3_EMISSAO>='"+dtos(mv_par03)+"' AND D3_EMISSAO<='"+DTOS(MV_PAR04)+"'"+crlf
   qry+=" AND D3_COD>='"+MV_PAR01+"' AND D3_COD<='"+MV_PAR02+"'"+crlf
   qry+=" AND D3_FILIAL='"+FILSD3+"'"+crlf
   qry+=" AND D3.D_E_L_E_T_=' '"+crlf
   qry+=" GROUP BY D3_COD"+crlf
   qry+=" ORDER BY D3_COD"+crlf
   //MEMOWRITE("C:\TEMP\OPEXT.TXT", QRY)
   TCQUERY qry NEW ALIAS "OPEXT"
   dbgotop()
   do while !eof()
      DBSELECTAREA("DADOS")
      DBSEEK(opext->D3_COD)
      IF FOUND()
         DADOS->OPREPO:=INT(DADOS->OPREPO)-INT(opext->D3QUANT)
      Endif
      DBSELECTAREA("OPEXT")
      dbskip()
   enddo
   dbclosearea()
   //------------------------------
   // estoque atual
   // -----PEGA NA HORA--------
   //------------------------------
   // carteira aprovada  = c5_hdessti = "AF = APROVADO FINANCEIRO      "
   qry:="SELECT C6_PRODUTO, SUM(C6_QTDVEN) AS C6QTDVEN"+crlf
   qry+=" FROM "+RETSQLNAME("SC6")+" C6"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SC5")+" C5 ON (C6_FILIAL=C5_FILIAL AND C6_NUM=C5_NUM "+crlf
   qry+="   AND C5_HDESSIT='AF = APROVADO FINANCEIRO'"+crlf
   qry+="   AND C5_EMISSAO>='"+dtos(mv_par03)+"' AND C5_EMISSAO<='"+DTOS(MV_PAR04)+"' AND C5_HFINPED<>'C')"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND C6_PRODUTO=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE C6_PRODUTO>='"+MV_PAR01+"' AND C6_PRODUTO<='"+MV_PAR02+"'"+crlf
   qry+=" AND C6_FILIAL='"+FILSC6+"'"+crlf
   qry+=" AND C6.D_E_L_E_T_=' '"+crlf
   qry+=" GROUP BY C6_PRODUTO"+crlf
   qry+=" ORDER BY C6_PRODUTO"+crlf
   //MEMOWRITE("C:\TEMP\CTAPV.TXT", QRY)
   TCQUERY qry NEW ALIAS "CTAPV"
   dbgotop()
   do while !eof()
      DBSELECTAREA("DADOS")
      DBSEEK(ctapv->C6_PRODUTO)
      IF FOUND()
         DADOS->CTAPRO:=INT(ctapv->C6QTDVEN)
      else
         RECLOCK("DADOS",.T.)
         DADOS->CODIGO:=ctapv->C6_PRODUTO
         DADOS->CTAPRO:=INT(ctapv->C6QTDVEN)
      Endif
      DBSELECTAREA("CTAPV")
      dbskip()
   enddo
   dbclosearea()
   //------------------------------
   // carteira nao aprovada  = c5_hdessti <> "AF = APROVADO FINANCEIRO      "
   // Conversa com Machado (18/03/21) - Possibilidade de somente o Saldo de Pedido(fat. parcial)
   qry:="SELECT C6_PRODUTO, SUM(C6_QTDVEN) AS C6QTDVEN"+crlf
   qry+=" FROM "+RETSQLNAME("SC6")+" C6"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SC5")+" C5 ON (C6_FILIAL=C5_FILIAL AND C6_NUM=C5_NUM "+crlf
   qry+="   AND C5_HDESSIT<>'AF = APROVADO FINANCEIRO'"+crlf
   qry+="   AND C5_EMISSAO>='"+dtos(mv_par03)+"' AND C5_EMISSAO<='"+DTOS(MV_PAR04)+"' AND C5_HFINPED<>'C')"+crlf
   qry+="   AND C5_NOTA = ''"+crlf   // Incluido por Assi em 18/03/21  - 53202
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND C6_PRODUTO=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE C6_PRODUTO>='"+MV_PAR01+"' AND C6_PRODUTO<='"+MV_PAR02+"'"+crlf
   qry+=" AND C6_FILIAL='"+FILSC6+"'"+crlf
   qry+=" AND C6.D_E_L_E_T_=' '"+crlf
   qry+=" GROUP BY C6_PRODUTO"+crlf
   qry+=" ORDER BY C6_PRODUTO"+crlf
   MEMOWRITE("C:\TEMP\CTNAPV.TXT", QRY)
   TCQUERY qry NEW ALIAS "CTNAPV"
   dbgotop()
   do while !eof()
      DBSELECTAREA("DADOS")
      DBSEEK(ctnapv->C6_PRODUTO)
      IF FOUND()
         DADOS->CTNAPR:=INT(ctnapv->C6QTDVEN)
      else
         RECLOCK("DADOS",.T.)
         DADOS->CODIGO:=ctnapv->C6_PRODUTO
         DADOS->CTNAPR:=INT(ctnapv->C6QTDVEN)
      Endif
      DBSELECTAREA("CTNAPV")
      dbskip()
   enddo
   dbclosearea()
   //------------------------------
   // estoque - carteira aprovada
   // --------CALCULADO----------
   //------------------------------
   // faturado no mês
   qry:="SELECT D2_COD, SUM(D2_QUANT) AS D2QUANT"+crlf
   qry+=" FROM "+RETSQLNAME("SD2")+" D2"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SF4")+" F4 ON ( F4_FILIAL='"+filsf4+"' AND D2_TES=F4_CODIGO AND F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE D2_COD>='"+MV_PAR01+"' AND D2_COD<='"+MV_PAR02+"'"+crlf
   qry+=" AND D2_EMISSAO>='"+dtos(mv_par03)+"' AND D2_EMISSAO<='"+DTOS(MV_PAR04)+"'"+crlf
   qry+=" AND D2_FILIAL='"+FILSD2+"'"+crlf
   qry+=" AND D2.D_E_L_E_T_=' '"+crlf
   qry+=" GROUP BY D2_COD"+crlf
   qry+=" ORDER BY D2_COD"+crlf
   //MEMOWRITE("C:\TEMP\FTMES.TXT", QRY)
   TCQUERY qry NEW ALIAS "FTMES"
   dbgotop()
   do while !eof()
      DBSELECTAREA("DADOS")
      DBSEEK(FTMES->D2_COD)
      IF FOUND()
         DADOS->FATMES:=INT(FTMES->D2QUANT)
      else
         RECLOCK("DADOS",.T.)
         DADOS->CODIGO:=FTMES->D2_COD
         DADOS->FATMES:=INT(FTMES->D2QUANT)
      Endif
      DBSELECTAREA("FTMES")
      dbskip()
   enddo
   dbclosearea()
   //------------------------------
   // faturado no ano
   oTempTable := FWTemporaryTable():New( "FTANO")
   aadd(aFields,{"D2COD"  ,"C",30,0})
   aadd(aFields,{"D2QUANT","N",18,5})
   oTemptable:SetFields( aFields )
   oTempTable:AddIndex("D2COD", {"D2COD"} )
   oTempTable:Create()
   tmptbl:=oTempTable:GetRealName()
   qry:="INSERT INTO "+tmptbl+" (D2COD, D2QUANT) "+crlf
   qry+=" (SELECT D2_COD AS D2COD, SUM(D2_QUANT) AS D2QUANT"+crlf
   qry+=" FROM "+RETSQLNAME("SD2")+" D2"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SF4")+" F4 ON (F4_FILIAL='"+filsf4+"' AND D2_TES=F4_CODIGO AND F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE D2_COD>='"+MV_PAR01+"' AND D2_COD<='"+MV_PAR02+"'"+crlf
   qry+=" AND D2_EMISSAO>='"+iniano+"' AND D2_EMISSAO<='"+DTOS(DATE())+"'"+crlf
   qry+=" AND D2_FILIAL='"+FILSD2+"'"+crlf
   qry+=" AND D2.D_E_L_E_T_=' '"+crlf
   qry+=" GROUP BY D2_COD)"+crlf
   //MEMOWRITE("C:\TEMP\FTANO.TXT", QRY)
   TCSqlExec(QRY)
   DbSelectArea("FTANO")
   dbgotop()
   DBSELECTAREA("DADOS")
   dbgotop()
   do while !eof()
      DbSelectArea("FTANO")
      DBSEEK(dados->codigo)
      IF FOUND()
         DBSELECTAREA("DADOS")
         DADOS->FATANO:=INT(FTANO->D2QUANT)
         //else
         //   DBSELECTAREA("DADOS")
         //   RECLOCK("DADOS",.T.)
         //   DADOS->CODIGO:=FTANO->D2COD
         //   DADOS->FATANO:=FTANO->D2QUANT
      Endif
      DBSELECTAREA("DADOS")
      dbskip()
   enddo
   DbSelectArea("FTANO")
   dbclosearea()
   oTempTable:Delete()
   //------------------------------
   // media ultimos 3 meses exceto corrente
   qry:="SELECT D2_COD AS D2COD, AVG(D2_QUANT) AS D2QUANT"+crlf
   qry+=" FROM "+RETSQLNAME("SD2")+" D2"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SF4")+" F4 ON ( F4_FILIAL='"+filsf4+"' AND D2_TES=F4_CODIGO AND F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE D2_COD>='"+MV_PAR01+"' AND D2_COD<='"+MV_PAR02+"'"+crlf
   qry+=" AND D2_EMISSAO>='"+initri+"' AND D2_EMISSAO<='"+fimtri+"'"+crlf
   qry+=" AND D2_FILIAL='"+FILSD2+"'"+crlf
   qry+=" AND D2.D_E_L_E_T_=' '"+crlf
   qry+=" GROUP BY D2_COD"+crlf
   qry+=" ORDER BY D2_COD"+crlf
   //MEMOWRITE("C:\TEMP\MTRIM.TXT", QRY)
   TCQUERY qry NEW ALIAS "MTRIM"
   dbgotop()
   do while !eof()
      DBSELECTAREA("DADOS")
      DBSEEK(MTRIM->D2COD)
      IF FOUND()
         DADOS->MEDTRI:=INT(MTRIM->D2QUANT)
         //else
         //   RECLOCK("DADOS",.T.)
         //   DADOS->CODIGO:=MTRIM->D2COD
         //   DADOS->MEDTRI:=MTRIM->D2QUANT
      Endif
      DBSELECTAREA("MTRIM")
      dbskip()
   enddo
   dbclosearea()
   //------------------------------
   // ped>10dias   SO OS APROVADOS  FINANCEIRO
   qry:="SELECT C6_PRODUTO, SUM(C6_QTDVEN-C6_QTDENT) AS C6QTDVEN"+crlf
   qry+=" FROM "+RETSQLNAME("SC6")+" C6"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SC5")+" C5 ON (C6_FILIAL=C5_FILIAL AND C6_NUM=C5_NUM "+crlf
   qry+="   AND C5_NOTA='' AND C5_LIBEROK<>'E'"+crlf
   qry+="   AND C5_EMISSAO<='"+dtos(DATE()-10)+"')"+crlf
   qry+="   AND C5_HDESSIT='AF = APROVADO FINANCEIRO'"+crlf
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND C6_PRODUTO=B1_COD AND B1.D_E_L_E_T_=' ' AND (B1_TIPO='PA' OR B1_TIPO='SP') AND B1_MSBLQL<>'1')"+crlf
   qry+=" WHERE C6_PRODUTO>='"+MV_PAR01+"' AND C6_PRODUTO<='"+MV_PAR02+"'"+crlf
   qry+=" AND C6_FILIAL='"+FILSC6+"'"+crlf
   qry+=" AND C6.D_E_L_E_T_=' '"+crlf
   qry+=" AND C6_QTDENT<C6_QTDVEN "+crlf
   qry+=" GROUP BY C6_PRODUTO"+crlf
   qry+=" ORDER BY C6_PRODUTO"+crlf
   //MEMOWRITE("C:\TEMP\PD10D.TXT", QRY)
   TCQUERY qry NEW ALIAS "PD10D"
   dbgotop()
   do while !eof()
      DBSELECTAREA("DADOS")
      DBSEEK(PD10D->C6_PRODUTO)
      IF FOUND()
         DADOS->PED10D:=INT(PD10D->C6QTDVEN)
      else
         RECLOCK("DADOS",.T.)
         DADOS->CODIGO:=PD10D->C6_PRODUTO
         DADOS->PED10D:=INT(PD10D->C6QTDVEN)
      Endif
      DBSELECTAREA("PD10D")
      dbskip()
   enddo
   dbclosearea()
   //------------------------------
   // percorre o coletado completando campos que faltam
   DBSELECTAREA("SB1")
   DBSETORDER(1)  // FILIAL+CODIGO
   DBSELECTAREA("SB2")
   DBSETORDER(1)  // FILIAL+CODIGO+LOCAL
   DBSELECTAREA("DADOS")
   dbgotop()
   do while !eof()
      DBSELECTAREA("SB1")
      dbseek(filsb1+dados->codigo)
      DBSELECTAREA("SB2")
      dbseek(filsb2+dados->codigo+'10')
      DBSELECTAREA("DADOS")
      dados->descri:=sb1->b1_desc
      dados->estoqu:=INT(sb2->b2_qatu)
      dados->est_ap:=INT(sb2->b2_qatu)-INT(dados->CTAPRO)
      dbskip()
   enddo
   dbgotop()
   if mv_par05==1  // relatorio
      oReport := TReport():New(wsheet     ,cTable    ,/*cPerg*/ ,{|oReport| PrintReport(oReport)},                ,.T.           ,              , .F.            ,              , .F.            ,               , 3)
      //         TReport():New( <cReport> , <cTitle> , <uParam> , <bAction>                      , <cDescription> , <lLandscape> , <uTotalText> , <lTotalInLine> , <cPageTText> , <lPageTInLine> , <lTPageBreak> , <nColSpace> )
      oReport:SetLeftMargin(5)
      oSection := TRSection():New(oReport,'Balanceamento de Produção')
      TRCell():New(oSection, "CODIGO" , "DADOS", "Cod Prod"      , /*Picture*/ , 032, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "DESCRI" , "DADOS", "Descricao Prod", /*Picture*/ , 120, /*lPixel*/, /*{|| code-block de impressao }*/)
      //TRCell():New(oSection, "OPABER" , "DADOS", "Op Aberta"     , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "OPREPO" , "DADOS", "Op Report"     , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "ESTOQU" , "DADOS", "Estoque"       , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "CTAPRO" , "DADOS", "Crt Aprov"     , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "CTNAPR" , "DADOS", "Crt NAprv"     , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "EST_AP" , "DADOS", "Est-CtApv"     , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "FATMES" , "DADOS", "Fat Mes"       , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "FATANO" , "DADOS", "Fat Ano"       , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "MEDTRI" , "DADOS", "Med. Trim"     , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      TRCell():New(oSection, "PED10D" , "DADOS", "Pd>10Dias"     , "@E 999,999", 008, /*lPixel*/, /*{|| code-block de impressao }*/)
      //                                          123456789
      oBreak := TRBreak():New(oSection,{||LEFT(dados->CODIGO,3)},"SOMATORIO",.F.)
      //
      //TRFunction():New(oSection:Cell("OPABER"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      TRFunction():New(oSection:Cell("OPREPO"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      TRFunction():New(oSection:Cell("ESTOQU"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      TRFunction():New(oSection:Cell("CTAPRO"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      TRFunction():New(oSection:Cell("CTNAPR"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      TRFunction():New(oSection:Cell("EST_AP"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      TRFunction():New(oSection:Cell("FATMES"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      TRFunction():New(oSection:Cell("FATANO"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      TRFunction():New(oSection:Cell("PED10D"),""   ,"SUM",oBreak,,"@E 999,999",,.F.,.F.)
      //
      //TRFunction():New(oSection:Cell("OPABER"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      TRFunction():New(oSection:Cell("OPREPO"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      TRFunction():New(oSection:Cell("ESTOQU"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      TRFunction():New(oSection:Cell("CTAPRO"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      TRFunction():New(oSection:Cell("CTNAPR"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      TRFunction():New(oSection:Cell("EST_AP"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      TRFunction():New(oSection:Cell("FATMES"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      TRFunction():New(oSection:Cell("FATANO"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      TRFunction():New(oSection:Cell("PED10D"),"TOTAL"   ,"SUM",,,"@E 999,999",,.F.,.T.)
      oReport:Print()
   else  // excel
      //------------------------------
      oExcel:=FWMsExcelEx():New()
      oExcel:AddworkSheet(wsheet)
      oExcel:AddTable(wsheet,ctable)
      oExcel:AddColumn(wsheet,ctable,"Cod Prod"      ,1,1)  // 1
      oExcel:AddColumn(wsheet,ctable,"Descricao Prod",1,1)  // 2
      oExcel:AddColumn(wsheet,ctable,"Op Aberta"     ,3,2)  // 3
      oExcel:AddColumn(wsheet,ctable,"OP Report"     ,3,2)  // 4
      oExcel:AddColumn(wsheet,ctable,"Estoque"       ,3,2)  // 5
      oExcel:AddColumn(wsheet,ctable,"Crt Aprov"     ,3,2)  // 6
      oExcel:AddColumn(wsheet,ctable,"Crt NAprv"     ,3,2)  // 7
      oExcel:AddColumn(wsheet,ctable,"Est-CrtAprv"   ,3,2)  // 8
      oExcel:AddColumn(wsheet,ctable,"Fat Mes"       ,3,2)  // 9
      oExcel:AddColumn(wsheet,ctable,"Fat Ano"       ,3,2)  // 10
      oExcel:AddColumn(wsheet,ctable,"Media Trim"    ,3,2)  // 11
      oExcel:AddColumn(wsheet,ctable,"Ped>10Dias"    ,3,2)  // 12
      oExcel:SetCelBold(.T.)
      oExcel:SetCelFont('Arial')
      oExcel:SetCelUnderLine(.T.)
      oExcel:SetCelSizeFont(10)
      //------------------------------
      // carga da tabela
      DBSELECTAREA("DADOS")
      dbgotop()
      familia:=left(dados->codigo,3)
      SOPABER:=0
      SOPREPO:=0
      SESTOQU:=0
      SCTAPRO:=0
      SCTNAPR:=0
      SEST_AP:=0
      SFATMES:=0
      SFATANO:=0
      SPED10D:=0
      //----------
      TOPABER:=0
      TOPREPO:=0
      TESTOQU:=0
      TCTAPRO:=0
      TCTNAPR:=0
      TEST_AP:=0
      TFATMES:=0
      TFATANO:=0
      TPED10D:=0
      acolunas:={"","",0,0,0,0,0,0,0,0,0,0}
      do while !eof()
         //         1  2  3 4 5 6 7 8 9 0 1 2
         acolunas:={"","",0,0,0,0,0,0,0,0,0,0}
         if familia<>left(dados->codigo,3)
            familia:=left(dados->codigo,3)
            acolunas[01]:="Somatorio"
            acolunas[03]:=SOPABER
            acolunas[04]:=SOPREPO
            acolunas[05]:=SESTOQU
            acolunas[06]:=SCTAPRO
            acolunas[07]:=SCTNAPR
            acolunas[08]:=SEST_AP
            acolunas[09]:=SFATMES
            acolunas[10]:=SFATANO
            acolunas[12]:=SPED10D
            SOPABER:=0
            SOPREPO:=0
            SESTOQU:=0
            SCTAPRO:=0
            SCTNAPR:=0
            SEST_AP:=0
            SFATMES:=0
            SFATANO:=0
            SPED10D:=0
            oExcel:AddRow(wsheet,ctable,acolunas,{1,2,3,4,5,6,7,8,9,10,11,12})
            oExcel:SetCelBold(.T.)
            oExcel:SetCelFrColor("#FFFFFF")  // 
            oExcel:SetCelBgColor("#008000")  // 
            loop
         endif
         SOPABER+=dados->OPABER
         SOPREPO+=dados->OPREPO
         SESTOQU+=dados->ESTOQU
         SCTAPRO+=dados->CTAPRO
         SCTNAPR+=dados->CTNAPR
         SEST_AP+=dados->EST_AP
         SFATMES+=dados->FATMES
         SFATANO+=dados->FATANO
         SPED10D+=dados->PED10D
         //--------------------
         TOPABER+=dados->OPABER
         TOPREPO+=dados->OPREPO
         TESTOQU+=dados->ESTOQU
         TCTAPRO+=dados->CTAPRO
         TCTNAPR+=dados->CTNAPR
         TEST_AP+=dados->EST_AP
         TFATMES+=dados->FATMES
         TFATANO+=dados->FATANO
         TPED10D+=dados->PED10D
         //--------------------
         acolunas[01]:=dados->CODIGO
         acolunas[02]:=dados->DESCRI
         acolunas[03]:=dados->OPABER
         acolunas[04]:=dados->OPREPO
         acolunas[05]:=dados->ESTOQU
         acolunas[06]:=dados->CTAPRO
         acolunas[07]:=dados->CTNAPR
         acolunas[08]:=dados->EST_AP
         acolunas[09]:=dados->FATMES
         acolunas[10]:=dados->FATANO
         acolunas[11]:=dados->MEDTRI
         acolunas[12]:=dados->PED10D
         oExcel:AddRow(wsheet,ctable,acolunas)
         dbskip()
      enddo
      // ULTIMO SUBTOTAL
      acolunas:={"","",0,0,0,0,0,0,0,0,0,0}
      acolunas[01]:="Somatorio"
      acolunas[03]:=SOPABER
      acolunas[04]:=SOPREPO
      acolunas[05]:=SESTOQU
      acolunas[06]:=SCTAPRO
      acolunas[07]:=SCTNAPR
      acolunas[08]:=SEST_AP
      acolunas[09]:=SFATMES
      acolunas[10]:=SFATANO
      acolunas[12]:=SPED10D
      oExcel:AddRow(wsheet,ctable,acolunas,{1,2,3,4,5,6,7,8,9,10,11,12})
      oExcel:SetCelBold(.T.)
      oExcel:SetCelFrColor("#FFFFFF")
      oExcel:SetCelBgColor("#008000")
      // TOTAL
      acolunas:={"","",0,0,0,0,0,0,0,0,0,0}
      acolunas[01]:="Total"
      acolunas[03]:=TOPABER
      acolunas[04]:=TOPREPO
      acolunas[05]:=TESTOQU
      acolunas[06]:=TCTAPRO
      acolunas[07]:=TCTNAPR
      acolunas[08]:=TEST_AP
      acolunas[09]:=TFATMES
      acolunas[10]:=TFATANO
      acolunas[12]:=TPED10D
      oExcel:AddRow(wsheet,ctable,acolunas)
      //------------------------------
      // apresentacao
      oExcel:Activate()
      oExcel:GetXMLFile(cArquivo)
      oExcel := MsExcel():New()
      oExcel:WorkBooks:Open(cArquivo)
      oExcel:SetVisible(.T.)
      oExcel:Destroy()
   endif
   dbselectarea("DADOS")
   DbCloseArea()
   Iif(File(filtmp + GetDBExtension()),FErase(filtmp  + GetDBExtension()) ,Nil)
return
//**************************************************
static function trimestre  // retorna o inicio e fim do trimestre passado
   local aRet:={"", ""}
   local base
   local mini, aini
   base:=MonthSub(Date(),3)
   mini:=month(base)
   aini:=year(base)
   aRet[1]:=str(aini,4,0)+padl(mini,2,'0')+'01'
   base:=MonthSum(base,2)
   aret[2]:=dtos(LastDate(base))
return aRet
//**************************************************
static function criadados  // cria tabela temporaria
   Local aFds := {}
   Local ctbl
   // area pode ter ficado aberta desde a ultima utilização, testa e fecha para recriar.
   if SELECT("DADOS")>0
      dbselectarea("DADOS")
      dbclosearea()
   endif
   Aadd( aFds , {"CODIGO" ,"C",30,0})    // 1
   Aadd( aFds , {"DESCRI" ,"C",120,0})   // 2
   Aadd( aFds , {"OPABER" ,"N",9,0})    // 3
   Aadd( aFds , {"OPREPO" ,"N",9,0})    // 4
   Aadd( aFds , {"ESTOQU" ,"N",9,0})    // 5
   Aadd( aFds , {"CTAPRO" ,"N",9,0})    // 6
   Aadd( aFds , {"CTNAPR" ,"N",9,0})    // 7
   Aadd( aFds , {"EST_AP" ,"N",9,0})    // 8
   Aadd( aFds , {"FATMES" ,"N",9,0})    // 9
   Aadd( aFds , {"FATANO" ,"N",9,0})    // 10
   Aadd( aFds , {"MEDTRI" ,"N",9,0})    // 11
   Aadd( aFds , {"PED10D" ,"N",9,0})    // 12
   cTBL := CriaTrab( aFds, .T. )
   Use (cTBL) Alias DADOS New Exclusive
   DBCREATEINDEX(cTBL ,"CODIGO",{ || CODIGO })
   dbClearind()
   dbSetIndex( cTBL)
   DBGoTop()
return cTBL
//**************************************************
static function PrintReport(oReport)
   Local oSection1 := oReport:Section(1)
	oSection1:Init()
	oSection1:SetHeaderSection(.T.)
 	DbSelectArea('DADOS')
	dbGoTop()
	oReport:SetMeter(DADOS->(RecCount()))
	do While !eof()
		If oReport:Cancel()
			Exit
		EndIf
 		oReport:IncMeter()
 		oSection1:Cell("CODIGO"):SetValue(DADOS->CODIGO)
      oSection1:Cell("DESCRI"):SetValue(DADOS->DESCRI)
      //oSection1:Cell("OPABER"):SetValue(DADOS->OPABER)
      oSection1:Cell("OPREPO"):SetValue(DADOS->OPREPO)
      oSection1:Cell("ESTOQU"):SetValue(DADOS->ESTOQU)
      oSection1:Cell("CTAPRO"):SetValue(DADOS->CTAPRO)
      oSection1:Cell("CTNAPR"):SetValue(DADOS->CTNAPR)
      oSection1:Cell("EST_AP"):SetValue(DADOS->EST_AP)
      oSection1:Cell("FATMES"):SetValue(DADOS->FATMES)
      oSection1:Cell("FATANO"):SetValue(DADOS->FATANO)
      oSection1:Cell("MEDTRI"):SetValue(DADOS->MEDTRI)
      oSection1:Cell("PED10D"):SetValue(DADOS->PED10D)
      oSection1:PrintLine()
 		dbSelectArea("DADOS")
		dbSkip()
	EndDo
	oSection1:Finish()
return
//**************************************************

//{HT} ================================================================================
//{HT} 000007 = User Function CP_CORR
//{HT} 000080 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000256 = Static Function IMPITECORR(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
User Function CP_CORR
   //=====================================================//
   //NOMEAR: CP_CORR.PRW
   //NOMEFU: CP_CORR
   //INICIO: 24/04/12
   //APL001: relatorio de notas de contrato, com dados de extrato, por período.
   //CHM001: menu relatorios.
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Extratod de Contrato por Período"
   Local cPict          := ""
   Local nLin       := 80
   Local imprime       := .T.
   Local aOrd     := {}
   Private titulo       := "Extrato de Contrato por Período"
   Private Cabec1       := ""
   Private Cabec2       := "                  Fiscal      Entrada   Origem    Corrigido   Nota F.      |     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg|     %     Kg"
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "CP_CORR"
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "CP_CORR"
   Private aperg   :={}
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "CP_CORR"
   Private cString   := "SC3"
   Private cEol   := chr(13)+chr(10)
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      //..             Ordem Pergunt            Variavl  Tipo  Tam  Dec   Var01        GSC
      aAdd( aPerg , { "01"  ,"Produto Contratado:" , "mv_ch1", "C"   ,15  ,0   ,"MV_PAR01" ,"G","SB1" ,"","",""})
      aAdd( aPerg , { "02"  ,"Contratado De.....:" , "mv_ch2", "D"   ,8   ,0   ,"MV_PAR02" ,"G",""  ,"","",""})
      aAdd( aPerg , { "03"  ,"Contratado Ate....:" , "mv_ch3", "D"   ,8   ,0   ,"MV_PAR03" ,"G",""  ,"","",""})
      aAdd( aPerg , { "04"  ,"Do/Pelo Contato...:" , "mv_ch4", "C"   ,15  ,0   ,"MV_PAR04" ,"G",""  ,"","",""})
      aAdd( aPerg , { "05"  ,"Fornecedor........:" , "mv_ch5", "C"   ,6   ,0   ,"MV_PAR05" ,"G","SA2" ,"","",""})
      aAdd( aPerg , { "06"  ,"Organizado Por....:" , "mv_ch6", "N"   ,1   ,0   ,"MV_PAR06" ,"C",""  ,"Num CP","Contato","Emissao"})
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         Replace  X1_GRUPO   With cPerg   , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08] , X1_F3  with aperg[nn,09],;
         X1_DEF01 WITH APERG[NN,10] ,X1_DEF02 WITH APERG[NN,11] ,X1_DEF03 WITH APERG[NN,12]
         MsUnlock()
      Next
   endif
   pergunte(cPerg,.F.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: CP_CORR.PRW
   //NOMEFU: RUNREPORT(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local vFornece:=""
   Private aDescontos  := {}
   Private cTitulo  := "Extrato Fornecedores"
   // MV_PAR01 = produto
   // mv_par02 = de
   // mv_par03 = ate
   // coleta numeros de contrato que se encaixam nos filtros
   cQuery:="SELECT C3_NUM FROM SC3010 WHERE D_E_L_E_T_=' ' AND C3_FILIAL='"+xFilial("SC3")+"'"
   cQuery+=" AND C3_PRODUTO='"+MV_PAR01+"' AND C3_EMISSAO>='"+DTOS(MV_PAR02)+"' AND C3_EMISSAO<='"+DTOS(MV_PAR03)+"'"
   if !empty(mv_par04)
      cQuery+=" AND C3_CONTATO='"+MV_PAR04+"'"
   ENDIF
   if !empty(mv_par05)
      cQuery+=" AND C3_FORNECE='"+MV_PAR05+"'"
   ENDIF
   IF MV_PAR06==3
      cQuery+=" ORDER BY C3_EMISSAO, C3_NUM"
   ELSEIF MV_PAR06==2
      cQuery+=" ORDER BY C3_CONTATO, C3_EMISSAO, C3_NUM"
   ELSE
      cQuery+=" ORDER BY C3_NUM"
   ENDIF
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CP01",.T.,.T.)
   dbgotop()
   Count To nRecCP01
   DBGOTOP()
   // DAQUI EM DIANTE, O MV_PAR01 PASSA A SER O NUMERO DO CONTRATO
   do while !eof()
      mv_par01:=cp01->c3_num
      ***************************
      dbselectarea("SC3")
      dbsetorder(1)
      dbseek(xfilial("SC3")+mv_par01)
      if found()
         nquje:=0
         vFornece:=sc3->c3_fornece
         do while !eof() .and. mv_par01==sc3->c3_num
            nquje:=nquje+sc3->c3_quje
            dbskip()
         enddo
         if nquje<=0
            // O Contrato ainda não teve movimento !
            dbselectarea("CP01")
            dbskip()
            loop
         endif
      else
         //O Contrato não encontrado !
         dbselectarea("CP01")
         dbskip()
         loop
      endif
      ***************************
      // verifica se existem NFs de devolucao para deduzir do contrato - machado 30/09/09
      cQuery:="SELECT D2.D2_EMISSAO, D2.D2_PEDIDO, D2.D2_DOC, D2.D2_QUANT, D2.D2_TOTAL, D2.D2_SERIE, D2.D2_CLIENTE, D2.D2_LOJA"
      cQuery+=" FROM SD2010 D2"
      cQuery+=" WHERE D2.D_E_L_E_T_<>'*'"
      cQuery+=" AND D2.D2_FILIAL='"+xFilial("SD2")+"'"
      cQuery+=" AND D2.D2_TIPO='D'"    // DEVOLUCAO
      cQuery+=" AND D2.D2_CLIENTE='"+vFornece+"'"
      cQuery+=" AND D2.D2_NFORI IN"
      cQuery+="  (SELECT D1.D1_DOC FROM SD1010 D1"
      cQuery+="  INNER JOIN SC7010 C7 ON (D1.D1_PEDIDO+D1.D1_ITEMPC=C7.C7_NUM+C7.C7_ITEM)"
      cQuery+="  WHERE D1.D_E_L_E_T_<>'*'"
      cQuery+="  AND C7.C7_NUMSC='"+mv_par01+"'"
      cQuery+="  AND D1.D1_FILIAL='"+xFilial("SD1")+"')"
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"MAC01",.T.,.T.)
      cQuery:="SELECT "
      CQUERY+=" D1_FORNECE, D1_SERIE, D1_DOC, D1_ITEM, D1_EMISSAO, D1_TOTAL"
      CQUERY+=" ,C7_NUM, C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_QUANT, C7_QTDORIG, C7_QTDNF, C7_QTDENT, C7_QTDCOR"
      CQUERY+=" ,C3_NUM, C3_ITEM, C3_EMISSAO,  C3_QUANT"
      CQUERY+=" ,F1_VALBRUT"
      CQUERY+=" ,A2_COD, A2_LOJA, A2_NOME, A2_MUN"
      CQUERY+=" FROM SD1010 SD1"
      CQUERY+=" INNER JOIN SC7010 SC7 ON D1_PEDIDO=C7_NUM"
      CQUERY+=" INNER JOIN SC3010 SC3 ON C7_NUMSC=C3_NUM"
      CQUERY+=" INNER JOIN SF1010 F1  ON (D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE=F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE)"
      CQUERY+=" INNER JOIN SA2010 SA2 ON D1_FORNECE=A2_COD"
      CQUERY+=" WHERE D1_FILIAL='"+xfilial("SD1")+"'"
      CQUERY+=" AND C3_FILIAL='" +xfilial("SC3")+"'"
      CQUERY+=" AND C7_FILIAL='" +xfilial("SC7")+"'"
      CQUERY+=" AND C7_TIPO='2'"
      CQUERY+=" AND C3_NUM ='" +mv_par01+"'"
      CQUERY+=" AND SD1.D_E_L_E_T_=''"
      CQUERY+=" AND SC7.D_E_L_E_T_=''"
      CQUERY+=" AND SC3.D_E_L_E_T_=''"
      CQUERY+=" AND F1.D_E_L_E_T_ =''"
      CQUERY+=" AND SA2.D_E_L_E_T_=''"
      CQUERY+=" ORDER BY A2_COD, A2_LOJA, C3_EMISSAO, C3_NUM, C3_ITEM, C3_PRODUTO, D1_EMISSAO, D1_SERIE, D1_DOC, D1_ITEM"
      // memowrite("c:\CP_CORR.txt", cquery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB01",.T.,.T.)
      TcSetField("TRB01","C3_EMISSAO" ,"D",08,00)
      TcSetField("TRB01","D1_EMISSAO" ,"D",08,00)
      DbSelectArea("TRB01")
      Count To nRecTrb01
      if nRecTrb01==0
         // Parametros inválidos !
         dbclosearea()
         DbSelectArea("MAC01")
         dbclosearea()
         dbselectarea("CP01")
         dbskip()
         loop
      endif
      ProcRegua(nRecTrb01)
      DbGoTop()
      aDados := {}
      aNotas := {}
      aTitulos:= {}
      nQtdCon := 0
      If !TRB01->(EOF())
         AAdd(aDados,{ TRB01->A2_COD,TRB01->A2_LOJA,TRB01->A2_NOME,TRB01->A2_MUN,TRB01->C3_NUM,TRB01->C3_ITEM,;
         TRB01->C3_EMISSAO,TRB01->C7_PRODUTO, TRB01->C7_DESCRI,TRB01->D1_TOTAL })
         nQtdCon := TRB01->C3_QUANT
         Do While !TRB01->(EOF())
            cMsg:=transform(TRB01->f1_valbrut,"@E 9,999,999.99")
            If TRB01->C3_NUM <> aDados[01,05] .Or. TRB01->C3_ITEM <> aDados[01,06]
               IMPITECORR(Cabec1,Cabec2,Titulo,nLin)
               aDados  := {}
               aNotas  := {}
               nQtdCon := 0
               AAdd(aDados,{ TRB01->A2_COD, TRB01->A2_LOJA, TRB01->A2_NOME, TRB01->A2_MUN, TRB01->C3_NUM,;
               TRB01->C3_ITEM,TRB01->C3_EMISSAO,TRB01->C7_PRODUTO,TRB01->C7_DESCRI,TRB01->D1_TOTAL})
            EndIf
            adescontos:={}
            cQuery := "SELECT * " + cEol
            cQuery += "FROM " + RetSqlName("SZ9") + " SZ9 " + cEol
            cQuery += "WHERE Z9_FILIAL  = '" + xFilial("SD1") + "' " + cEol
            cQuery += "AND Z9_PEDIDO  = '" + TRB01->C7_NUM  + "' " + cEol
            cQuery += "AND Z9_ITEMPC  = '" + TRB01->C7_ITEM + "' " + cEol
            cQuery += "AND SZ9.D_E_L_E_T_ = '' " + cEol
            DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB02",.T.,.T.)
            Do While !TRB02->(EOF())
               AAdd(aDescontos,{TRB02->Z9_TITULO,TRB02->Z9_MEDICAO,TRB02->Z9_DESCONT})
               TRB02->(DbSkip())
            EndDo
            DBSELECTAREA("TRB02")
            DbCloseArea()
            Cabec1 := "Emissao   Pedido  Nota        Peso      Peso      Peso        Vlr          |"
            For nX := 1 To Max(10,Len(aDescontos))
               If nX <= Len(aDescontos) .AND. Len(aDescontos)>0
                  cabec1 += PadC(alltrim(aDescontos[nX,01]),13,"-")+"|"
               Else
                  cabec1 += Space(13)+"|"
               EndIf
            Next
            AAdd(aNotas,{  TRB01->D1_SERIE, TRB01->D1_DOC , TRB01->D1_ITEM , TRB01->D1_EMISSAO , TRB01->C7_NUM, TRB01->C7_QUANT, TRB01->C7_QTDORIG,;
            TRB01->C7_QTDNF, TRB01->C7_QTDENT, TRB01->C7_QTDCOR, aDescontos   , cMsg    , TRB01->D1_TOTAL})
            TRB01->(DbSkip()) // Avanca o ponteiro na Area Selecionada
         EndDo
      EndIf
      IMPITECORR(Cabec1,Cabec2,Titulo,nLin)
      DBSELECTAREA("TRB01")
      DbCloseArea()
      DBSELECTAREA("MAC01")
      DbCloseArea()
      dbselectarea("CP01")
      dbskip()
   enddo
   dbselectarea("CP01")
   DBCLOSEAREA()
   If aReturn[5]==1
      DbCommitAll()
      OurSpool(wnrel)
   Endif
   Ms_Flush()
Return()
*******************************************************************
Static Function IMPITECORR(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: CP_CORR.PRW
   //NOMEFU: IMPITECORR()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Static myLin
   Static myCtr
   if myLin==NIL
      myLin:=80
   endif
   if myCtr==NIL
      myCtr:=""
   endif
   declare aTotDesc[Len(aNotas[1,11])] //Totalizador de Descontos
   for nx:= 1 to Len(aNotas[1,11])
      aTotDesc[nx]:={0,0,0,0}
   next
   nTotEnt := 0 // Totalizador de Peso Entrada
   nTotOri := 0 // Totalizador de Peso de Origem
   nTotCor := 0 // Totalizador do Peso Corrigido
   nTotNEnt:= 0 // Valor total notas de entrada
   // SE HOUVERAM DEVOLUCOES, INCLUI NO ARRAY
   DBSelectArea("MAC01")
   DbGotop()
   VVALDEV:=0
   ntotdev:=0
   do while !MAC01->(EOF())
      AAdd(aNotas,{ ""  , MAC01->D2_DOC , "" , stod(MAC01->D2_EMISSAO) , MAC01->D2_PEDIDO   ,;
      MAC01->D2_QUANT*-1  ,  MAC01->D2_QUANT*-1  ,  MAC01->D2_QUANT*-1  ,  0 , 0 , {} ,  "Devolucao" , MAC01->D2_TOTAL*-1 })
      MAC01->(DbSkip())
   enddo
   DBSELECTAREA("SC3")
   dbsetorder(1)
   dbseek(xfilial("SC3")+mv_par01)
   dbselectarea("SA2")
   dbsetorder(1)
   dbseek(xfilial("SA2")+sc3->c3_fornece)
   //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
   //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //Contrato : 999999 de S01400-Fulando de Tal.............................  Emissão : 88/88/88     Contratado : 999.999 Kg   Entregue: 999.999 Kg      Contato : 123456789012345
   For nI := 1 To Len(aNotas)
      If myLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         myLin:=9
      EndIf
      if myCtr<>mv_par01
         myCtr:=mv_par01
         myLin++
         @myLin,000 psay "*****    Contrato : "+sc3->c3_num+" de "+sc3->c3_fornece+"-"+left(sa2->a2_nome,40)+"    Emissão : "+dtoc(sc3->c3_Emissao)+"    Contratado : "+;
         transform(sc3->c3_quant,"999,999")+"   Entregue : "+transform(sc3->c3_quje,"999,999")+"     Contato : "+sc3->c3_contato+;
         "   Vlr. Unit : R$ "+transform(sc3->c3_preco,"@E 99,999.999999")
         myLin++
         nI--
         loop
      endif
      @ myLin  , 000 PSay DTOC(aNotas[nI,04])
      @ myLin  , 010 PSay aNotas[nI,05]
      @ myLin  , 018 PSay padl(alltrim(aNotas[nI,02]),9)
      @ myLin  , 030 PSay TransForm(aNotas[nI,09],"@E 999,999")
      @ myLin  , 040 PSay TransForm(aNotas[nI,08],"@E 999,999")
      @ myLin  , 050 PSay TransForm(aNotas[nI,10],"@E 999,999")
      @ myLin  , 062 PSay aNotas[nI,12]+" |"
      notamae:=.f.
      IF ANOTAS[NI,09]+ANOTAS[NI,10]==0 // peso de entrada + corrigido = 0
         dbselectarea("SF4")
         dbsetorder(1)
         notamae:=.t.
      endif
      if !notamae
         nTotCor += aNotas[nI,10]
         nTotEnt += aNotas[nI,09]
         nTotOri += aNotas[nI,08]
         nTotNEnt+= aNotas[nI,13]
      endif
      nCol := 77
      For nX := 1 To Len(aNotas[nI,11])
         @ myLin , nCol PSay TransForm(aNotas[nI,11][nX,02],"@E 99.99")
         aTotdesc[nx,1]:=ncol
         aTotdesc[nx,2]:=aTotdesc[nx,2]+aNotas[nI,11][nX,02]
         nCol += 6
         @ myLin , nCol PSay TransForm(aNotas[nI,11][nX,03],"@E 99,999")+"|"
         aTotdesc[nx,3]:=ncol
         aTotdesc[nx,4]:=aTotdesc[nx,4]+aNotas[nI,11][nX,03]
         nCol += 8
      Next
      myLin++
   Next
   @ mylin,000 psay "Médias/Totais"
   @ myLin, 030 PSay TransForm(ntotent,"@E 999,999")
   @ myLin, 040 PSay TransForm(ntotori,"@E 999,999")
   @ myLin, 050 PSay TransForm(ntotcor,"@E 999,999")
   qtdnotas:=len(anotas)
   for nX:= 1 to len(atotdesc)
      @mylin,atotdesc[nx,1] psay TransForm(atotdesc[nx,2]/qtdnotas,"@E 99.99")
      @mylin,atotdesc[nx,3] psay TransForm(atotdesc[nx,4],"@E 99,999")+"|"
   next
   mylin++
Return
//********************************************************
User Function FARELOGRD
   //=====================================================//
   //NOMEAR: RL_CPCORR.PRW
   //NOMEFU: FARELOGRD
   //INICIO: 29/12/17
   //APL001: Resumo de compras e médias de farelo gordo '1120007','1120005','2010033'
   //CHM001: menu principal
   //DEP001: 
   //PAR001: 
   //ALT001: 
   //=====================================================//
	Local cDesc1         := "Resumo de compras e médias de farelo gordo"
	Local cDesc2         := "1120007,1120005,2010033"
	Local cDesc3         := "Compras Farelo Gordo -FARELOGRD"
	Local cPict          := ""
	Local titulo         := "Compras Farelo Gordo -FARELOGRD"
	Local nLin           := 80
	Local Cabec1         := SPACE(10)+"Fornecedor                                        Quantidade    PrecoMed    FreteMed   Preco+Frete  $FreteTotal     $Prod+Frete      Valor Total    Part%"
	Local Cabec2         := SPACE(10)+"    A                                                  B            D           E           F            G              H                 I           J"
	Local imprime        := .T.
	Local aOrd           := {}
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private CbTxt        := ""
	Private limite       := 220
	Private tamanho      := "G"
	Private nomeprog     := "FARELOGRD"
	Private nTipo        := 18
	Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
	Private nLastKey     := 0
	Private cPerg        := "FARELOGORD"
	Private aPerg			:={}
	Private cbtxt        := Space(10)
	Private cbcont       := 00
	Private CONTFL       := 01
	Private m_pag        := 01
	Private wnrel        := "FARELOGRD"
	Private cString      := ""
   //..    Grupo    Ordem Perguntas             Variavel  Tipo Tam Dec Variavel  GSC  F3       Def01       Def02          
   //..             1     2                        3         4    5   6   7          8   9        10          11             
   aAdd( aPerg , { "01", "Fornecedor De....?"   , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA2" , "       "  ,"          "})
   aAdd( aPerg , { "02", "Fornecedor Ate...?"   , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA2" , "       "  ,"          "})
   aAdd( aPerg , { "03", "Data Descarga De....?", "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G" ,""    , "       "  ,"          "})
   aAdd( aPerg , { "04", "Data Descarga Ate...?", "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,""    , "       "  ,"          "})
   aAdd( aPerg , { "05", "Detalhar Notas......?", "mv_ch5", "C",  1 , 0 ,"MV_PAR05","C" ,""    , "Nao    "  ,"Sim       "})
   aAdd( aPerg , { "06", "Imprime Criterios...?", "mv_ch6", "C",  1 , 0 ,"MV_PAR06","C" ,""    , "Nao    "  ,"Sim       "})
   DbSelectArea("SX1")
   DbSetOrder(1)
   cPerg := Left( cPerg + Space(Len( SX1->X1_GRUPO )) , Len( SX1->X1_GRUPO ))
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
         X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11]
         MsUnlock()
      End
   Next
	pergunte(cPerg,.F.)
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
	If nLastKey == 27
		Return
	Endif
	SetDefault(aReturn,cString)
	If nLastKey == 27
	   Return
	Endif
	nTipo := If(aReturn[4]==1,15,18)
	RptStatus({|| RunFarelo(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunFarelo(Cabec1,Cabec2,Titulo,nLin)
	Local cf:=""
	Local aRes:={}                 
	local CodFarelos:="('1120007','1120005','2010033')"
	Local ValFrtFixo:=12.44
	Local ForFrtFixo:="('S00403','M01459')"
	// seta fretes padrão para alguns fornecedores
   cQuery := "UPDATE SD1010"
   cQuery += " SET D1_HTFRETE=("+ALLTRIM(STR(ValFrtFixo))+"*(D1_TICKET/1000))"
   cQuery += " WHERE D1_FILIAL = '" + xFilial('SD1') + "'"
   cQuery += " AND D1_DTDESC>='"+dtos(mv_par03)+"'"
   cQuery += " AND D1_DTDESC<='"+dtos(mv_par04)+"'"
   cQuery += " AND D1_FORNECE IN " + ForFrtFixo
   cQuery += " AND D1_HTFRETE=0"               
   cQuery += " AND D1_COD IN " + CodFarelos
   TcSqlExec(cQuery)
	// PESQUISA MOVIMENTO NO PERIODO
   cQuery:="SELECT D1_FORNECE, A2_NOME, D1_DOC, D1_SERIE, D1_DTDESC, D1_QUANT, ISNULL(D1_TICKET,0) AS PESOBAL"
   cQuery+=" , D1_TOTAL, D1_VUNIT AS PRECO, ISNULL(D1_HTFRETE,0) AS FRETED1, ISNULL(F1_VALBRUT,0) AS FRETECT"
   cQuery+=" FROM SD1010 D1"
   cQuery+=" INNER JOIN SA2010 A2 ON (D1_FORNECE=A2_COD AND A2.D_E_L_E_T_=' ')"
   cQuery+=" LEFT JOIN SF8010 F8 ON (D1_FILIAL=F8_FILIAL AND D1_DOC=F8_NFORIG AND D1_SERIE=F8_SERORIG AND D1_FORNECE=F8_FORNECE AND F8.D_E_L_E_T_=' ')"
   cQuery+=" LEFT JOIN SF1010 F1 ON (F8_FILIAL=F1_FILIAL AND F8_NFDIFRE=F1_DOC AND F8_SEDIFRE=F1_SERIE AND F8_TRANSP=F1_FORNECE AND F1.D_E_L_E_T_=' ')"
   cQuery+=" WHERE D1_FILIAL='"+xFilial("SD1")+"'"
   cQuery+=" AND D1_FORNECE>='"+mv_par01+"'"
   cQuery+=" AND D1_FORNECE<='"+mv_par02+"'"
   cQuery+=" AND D1_DTDESC>='"+dtos(mv_par03)+"'"
   cQuery+=" AND D1_DTDESC<='"+dtos(mv_par04)+"'"
   cQuery+=" AND D1_QUANT>0"
   cQuery+=" AND D1.D_E_L_E_T_=' '"
   cQuery+=" AND D1_COD IN "+CodFarelos
   cQuery+=" ORDER BY A2_NOME, D1_DOC	"
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"RES",.T.,.T.)
	SetRegua(RecCount())
	dbGoTop()
	// PROCESSAMENTO
	controle:=''
	notas   :={}
	vTotB:=0
	vTotD:=0
	vTotE:=0
	vTotF:=0
	vTotG:=0
	vTotH:=0
	vTotI:=0
	do while !eof()
		if controle<>res->d1_fornece
			controle:=res->d1_fornece
			vB:=0	// soma da quantidade de balanca
			vD:=0 // vH/vB
			vE:=0 // vG/vB
			vF:=0 // vD+vE
			vG:=0 // soma dos fretes
			vH:=0 // soma da qtbalanca * vunit nota
			vI:=0 // vG+vH
		endif	
		cf:=ascan(aRes, {|x| x[1]==RES->d1_fornece})
		if cf==0                //     q p f t t t v p
			aadd(aRes,{res->d1_fornece, 0,0,0,0,0,0,0,0,.f.})
			cf:=ascan(aRes, {|x| x[1]==RES->d1_fornece})
		endif            
		// geral
		vTotB+=res->pesobal             
		vTotH:=vTotH+(res->pesobal*res->preco)
		vTotG:=vTotG+if(res->fretect>0,res->fretect,res->freted1)
      // por fornecedor
		vB:=ares[cf][2]+res->pesobal
		vH:=vH+(res->pesobal*res->preco)
		if res->fretect>0
			vG:=vG+res->fretect
		elseif res->freted1>0 
			vG:=vG+res->freted1
		else    
			aRes[cf][10]:=.t.
		endif	
		vD:=vH/vB
		vE:=vG/vB
		vF:=vD+vE
		vI:=vG+vH
		ares[cf][2]:=vB	// soma quantidade balanca
		ares[cf][3]:=vD	// preco medio ponderado pelo peso da balanca
		ares[cf][4]:=vE	// frete medio ponderado pelo peso da nota
		ares[cf][5]:=vF	// soma do preco medio ponderado pelo peso da balanca + frete medio ponderado pelo peso da nota
	   ares[cf][6]:=vG	// soma dos fretes pagos
	   ares[cf][7]:=vH	// preco total do produto := balanca * preco medio
	   ares[cf][8]:=vI	// preco total da compra
	   if mv_par05==2
	   	aadd(notas, {res->d1_fornece, res->d1_doc, res->d1_serie, res->freted1, res->fretect, res->pesobal, res->d1_dtdesc, res->d1_total})
	   endif
	   dbskip()
	enddo
	// calculo participacao
	for cf:=1 to len(ares)
		ares[cf][9]:=(ares[cf][2]/vTotB)*100
	next	
	// imprime
	for cf:=1 to len(ares)
	   If lAbortPrint
	      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
	      Exit
	   Endif        
	   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 9
	   Endif                   
	   @NLIN,010 psay ares[cf][1]																	// A
	   @NLIN,017 psay left(posicione("SA2",1,"  "+ares[cf][1],"A2_NOME"),40)		// A1
	   @NLIN,060 psay ares[cf][2] picture "@E 99,999,999"									// B QUANT
	   @NLIN,074 psay ares[cf][3]*1000 picture "@E 9,999.99"								// D PRECO
	   @NLIN,086 psay ares[cf][4]*1000 picture "@E 9,999.99"								// E FRETE
	   @NLIN,098 psay ares[cf][5]*1000 picture "@E 9,999.99"								// F PR.TOT
	   @NLIN,111 psay ares[cf][6] picture "@E 999,999.99"									// G TOT.FRT
	   @NLIN,125 psay ares[cf][7] picture "@E 99,999,999.99"								// H TOTAL PRODUTO
	   @NLIN,142 psay ares[cf][8] picture "@E 99,999,999.99"								// I VALOR TOTAL
	   @NLIN,158 psay ares[cf][9] picture "@E 99.999%"										// J PART
	   @nlin,170 psay if(ares[cf][10],"Falta Frete","")
	   nLin := nLin + 1 // Avanca a linha de impressao
	   
	   if mv_par05==2
	      for cn:=1 to len(notas)
			   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	      		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			      nLin := 9
			   Endif                   
	      	if notas[cn][1]==ares[cf][1]
	      		@nlin,030 psay "Doc: "+notas[cn][2]+"/"+notas[cn][3]
	      		@nlin,051 psay "FreteD1: "+transform(notas[cn][4],"@E 999,999.99")
	      		@nlin,074 psay "FreteCt: "+transform(notas[cn][5],"@E 999,999.99")
	      		@nlin,096 psay "PesoBal: "+transform(notas[cn][6],"@E 99,999")
	      		@nlin,114 psay "DtDesc: "+dtoc(stod(notas[cn][7]))
	      		@nlin,133 psay "R$: "+transform(notas[cn][8],"@E 999,999.99")
         	   nLin := nLin + 1 // Avanca a linha de impressao
         	endif   
      	next    
      endif	
	   
	   
//          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0          1
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//          Fornecedor                                        Quantidade    PrecoMed    FreteMed   Preco+Frete  $FreteTotal     $Prod+Frete      Valor Total    Part%
//          M00123 1234567890123456789012345678901234567890   99,999,999    9,999,99    9,999,99    9,999,99     999,999,99    99,999,999,99    99,999,999.99   99,999%
//                                                                2B           3D          4E         5F              6G             7H            8I             9J
//                              Doc: 123456789/123   FreteD1: 999,999.99    FreteCt: 999,999.99   PesoBal: 99,999   DtDesc: 88/88/88   R$ 999,999.99
//                                                            Quantidade    PrecoMed    FreteMed   Preco+Frete  $FreteTotal     $Prod+Frete      Valor Total    Part%
	   
	next
	dbselectarea("RES")
	dbclosearea() 
	// resumo do resumo
	vTotD:=vTotH/vTotB
	vTotE:=vTotG/vTotB
	vTotF:=vTotD+vTotE
	vTotI:=vTotG+vTotH
	if nlin>50
  		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9
   Endif                   
   @nlin,000 psay replicate("-",220); nlin:=nlin+1
   @NLIN,060 psay vtotB picture "@E 99,999,999"								// B QUANT
   @NLIN,074 psay vTotD*1000 picture "@E 9,999.99"								// D PRECO
   @NLIN,086 psay vTotE*1000 picture "@E 9,999.99"								// E FRETE
   @NLIN,098 psay vTotF*1000 picture "@E 9,999.99"								// F PR.TOT
   @NLIN,111 psay vTotG picture "@E 999,999.99"								// G TOT.FRT
   @NLIN,125 psay vTotH picture "@E 99,999,999.99"							// H TOTAL PRODUTO
   @NLIN,142 psay vTotI picture "@E 99,999,999.99"							// I VALOR TOTAL
	nlin:=nlin+1                                   
	@nlin,000 psay replicate("-",220); nlin:=nlin+1  
	IF MV_PAR06==2
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9
      @NLIN,010 psay "Critérios Internos utilizados neste relatório"; nlin:=nlin+1
      @nlin,010 psay "Para os fornecedores :"+ForFrtFixo; nlin:=nlin+1
      @nlin,010 psay "Quando não imformado frete em D1 ou via Cte, utilizou-se o valor de "+transform(ValFrtFixo,"@E 999,999.99")+" por tonelada."; nlin:=nlin+1
      @nlin,010 psay "Foram relacionados apenas o produtos codigo :"+CodFarelos; nlin:=nlin+1
      @nlin,010 psay "Formulas utilizadas de acordo com planilha de compras de farelo gordo (2017)"; nlin:=nlin+1
		@nlin,015 psay "B = soma dos pesos de balanca"; nlin:=nlin+1
		@nlin,015 psay "H = soma dos (pesos de balanca * preço de nf )"; nlin:=nlin+1
		@nlin,015 psay "D = H/B"; nlin:=nlin+1
		@nlin,015 psay "E = G/B"; nlin:=nlin+1
		@nlin,015 psay "F = D+E"; nlin:=nlin+1
		@nlin,015 psay "I = G+H"; nlin:=nlin+1
	endif	

	SET DEVICE TO SCREEN
	If aReturn[5]==1
	   dbCommitAll()
	   SET PRINTER TO
	   OurSpool(wnrel)
	Endif
	MS_FLUSH()
Return
//********************************************************
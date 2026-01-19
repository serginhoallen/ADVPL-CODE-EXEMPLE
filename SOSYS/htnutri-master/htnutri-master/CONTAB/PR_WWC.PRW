//{HT} ================================================================================
//{HT} 000011 = user function wwcweb
//{HT} 000075 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000164 = static function gravaPROD
//{HT} 000194 = static function gravaESTR
//{HT} 000226 = static function gravaCUSTO
//{HT} 000254 = static Function GeraArq
//{HT} 000273 = user function fatwwc
//{HT} ================================================================================
#include "Protheus.ch"
user function wwcweb
   Local cDesc1         := "Compõe arquivo de exportação de dados para o sistema"
   Local cDesc2         := "wwcWeb - Gestão de Custos."
   Local cDesc3         := "Cadastros = Versão 1.2 de Julho de 2014"
   Local cPict          := ""
   Local titulo        := "Arquivo de Exportacao para wwcWeb"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "WWCWEB"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "WWCWEB    "
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "WWCWEB"
   Private cString   := ""
   Private aPerg     :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Arquivo Destino :" , "mv_ch1", "C",  30 , 0 ,"MV_PAR01","G","","","",0 })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  ,  X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_DEF01   WITH APERG[nn,09],;
         X1_DEF02   WITH APERG[nn,10], X1_DEF03   WITH APERG[nn,11],;
         X1_PRESEL  WITH APERG[nn,12]
         MsUnlock()
      End
   Next
   pergunte(cPerg,.f.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   mv_par01:=alltrim(mv_par01)
   if empty(mv_Par01)
      alert("Informe um nome de arquivo de destino !")
      return
   endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   aStru := {}
   AADD(aStru,{ "WWC_IDSQ"  , "C",  9, 0})
   AADD(aStru,{ "WWC_IDLI"  , "C",  20, 0})
   AADD(aStru,{ "WWC_LINHA" , "C",  200, 0})
   cArqTrab := CriaTrab(aStru, .T.)
   dbUseArea(.t., "DBFCDX", cArqTrab, "WWC", .T., .F.)
   IndRegua("WWC", "WWCSQ", "WWC->WWC_IDSQ")
   IndRegua("WWC", "WWCLI", "WWC->WWC_IDLI")
   DBSETINDEX("WWCSQ"+OrdBagExt()) // 2
   DBSETINDEX("WWCLI"+OrdBagExt()) // 1
   dbselectarea("WWC")
   dbsetorder(2)
   cont  :=1
   tab   :=chr(9)
   vfilial :=xFilial("SG1")
   //todos PAs
   cQuery:="SELECT G1_COD AS CODIGO, B1_ESPECIF, B1_TIPO, B1_UM"
   cQuery+=" FROM SG1010 G1"
   cQuery+=" INNER JOIN SB1010 B1 ON (B1_COD=G1_COD AND B1_FILIAL=G1_FILIAL AND B1_TIPO<>'OT' AND B1.D_E_L_E_T_=' ' )"
   cQuery+=" WHERE G1_FILIAL='"+vFilial+"' AND G1.D_E_L_E_T_=' '"
   cQuery+=" GROUP BY G1_COD, B1_ESPECIF, B1_TIPO, B1_UM"
   cQuery+=" ORDER BY G1_COD, B1_ESPECIF, B1_TIPO, B1_UM"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   dbGoTop()
   gravaPROD()
   //Todos componentes
   cQuery:="SELECT G1_COMP AS CODIGO, B1_ESPECIF, B1_TIPO, B1_UM"
   cQuery+=" FROM SG1010 G1"
   cQuery+=" INNER JOIN SB1010 B1 ON (B1_COD=G1_COMP AND B1_FILIAL=G1_FILIAL AND B1_TIPO<>'OT' AND B1.D_E_L_E_T_=' ' )"
   cQuery+=" WHERE G1_FILIAL='"+vFilial+"' AND G1.D_E_L_E_T_=' '"
   cQuery+=" GROUP BY G1_COMP, B1_ESPECIF, B1_TIPO, B1_UM"
   cQuery+=" ORDER BY G1_COMP, B1_ESPECIF, B1_TIPO, B1_UM"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   dbGoTop()
   gravaPROD()
   //estruturas
   cQuery:="SELECT G1_COD, G1_COMP, G1_QUANT, B1_TIPO"
   cQuery+=" FROM SG1010 G1"
   cQuery+=" INNER JOIN SB1010 B1 ON (B1_COD=G1_COD AND B1_FILIAL=G1_FILIAL AND B1_TIPO<>'OT' AND B1.D_E_L_E_T_=' ' )"
   cQuery+=" WHERE G1_FILIAL='"+vFilial+"' AND G1.D_E_L_E_T_=' '"
   cQuery+=" ORDER BY G1_COD, G1_COMP"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   dbGoTop()
   gravaESTR()
   // custos
   cQuery:="SELECT G1_COMP "
   cQuery+=" FROM SG1010 G1 "
   cQuery+=" INNER JOIN SB1010 B1 ON (B1_COD=G1_COMP AND B1_FILIAL=G1_FILIAL AND B1_TIPO<>'OT' AND B1.D_E_L_E_T_=' ' )"
   cQuery+=" WHERE G1_FILIAL='"+vFilial+"'"
   cQuery+=" AND G1.D_E_L_E_T_=' ' GROUP BY G1_COMP ORDER BY G1_COMP"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   dbGoTop()
   gravaCUSTO()
   DBSELECTAREA("WWC")
   dbgotop()
   geraArq()
   DBSELECTAREA("WWC")
   DBSETORDER(2)
   dbgotop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,000 psay "2 "+alltrim(WWC->WWC_linha)
      nLin := nLin + 1
      dbSkip()
   EndDo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
   DBSELECTAREA("WWC")
   DBCLOSEAREA()
return .t.
//=========================================================================
static function gravaPROD
   dbselectarea("TMP")
   do while !eof()
      vlinha:=left(tmp->CODIGO+SPACE(12),12)+tab+tab+left(tmp->B1_ESPECIF,60)+tab+tab+'S'+tab+tmp->b1_um+tab
      vlinha:=vlinha+if(tmp->b1_tipo=='PA','S','N')+tab // venda
      vlinha:=vlinha+if(tmp->b1_tipo=='PA','S','N')+tab // final
      vlinha:=vlinha+if(tmp->b1_tipo=='PI','S','N')+tab // componente intermediario
      vlinha:=vlinha+if(tmp->b1_tipo=='MP' .OR. tmp->b1_tipo=='EM','S','N')+tab // materia prima/insumo
      vlinha:=vlinha+if(tmp->b1_tipo=='MC','S','N')+tab  // consumo
      vlinha:=vlinha+if(tmp->b1_tipo=='MC' .or. tmp->b1_tipo=='EM' .or. tmp->b1_tipo=='MP','S','N')+tab  // comprado
      vlinha:=vlinha+if(tmp->b1_tipo=='PI','S','N')+tab  // fabricacao propria
      vlinha:=vlinha+'N' // fabricação por terceiros
      dbselectarea("WWC")
      DBSETORDER(1)
      DBSEEK(LEFT("PROD"+TAB+vlinha,20))
      IF !found()
         reclock("WWC",.t.)
         WWC->WWC_idSQ :=STR(cont,9,0)
         WWC->WWC_idLI :=LEFT("PROD"+TAB+vlinha,20)
         WWC->WWC_linha :="PROD"+TAB+vlinha
         msunlock()
         cont:=cont+1
      endif
      dbselectarea("TMP")
      dbskip()
   enddo
   dbselectarea("TMP")
   dbclosearea()
return
//=========================================================================
static function gravaESTR
   dbselectarea("TMP")
   do while !eof()
      //cabecario
      vlinha:=left(tmp->g1_cod+SPACE(12),12)
      dbselectarea("WWC")
      reclock("WWC",.t.)
      WWC->WWC_linha :="ESTCAB"+TAB+vlinha
      WWC->WWC_idLI :=LEFT("PROD"+TAB+vlinha,20)
      WWC->WWC_idSQ :=STR(cont,9,0)
      cont:=cont+1
      msunlock()
      // itens
      dbselectarea("TMP")
      codpa:=tmp->g1_cod
      do while !eof() .and. codpa==tmp->g1_cod
         vlinha:=left(tmp->g1_cod+SPACE(12),12)+tab+'P'+tab+left(tmp->G1_COMP+space(12),12)+tab+str(tmp->g1_quant,13,6)
         dbselectarea("WWC")
         reclock("WWC",.t.)
         WWC->WWC_linha :="ESTIT"+TAB+vlinha
         WWC->WWC_idLI :=LEFT("PROD"+TAB+vlinha,20)
         WWC->WWC_idSQ :=STR(cont,9,0)
         cont:=cont+1
         msunlock()
         dbselectarea("TMP")
         dbskip()
      enddo
   enddo
   dbselectarea("TMP")
   dbclosearea()
return
//=========================================================================
static function gravaCUSTO
   dbselectarea("TMP")
   do while !eof()
      cquery:="SELECT TOP 1 (D1_TOTAL+D1_VALFRE-D1_VALICM-D1_VALIMP5-D1_VALIMP6)/D1_QUANT AS CUSTO, D1_DTDIGIT"
      cquery+=" FROM SD1010 D1 "
      cquery+=" WHERE D1_COD='"+tmp->g1_comp+"'"
      cquery+=" AND D1.D_E_L_E_T_=' ' AND D1_QUANT>0 "
      cquery+=" ORDER BY D1_DTDIGIT DESC "
      cQuery := ChangeQuery( cQuery )
      dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP2', .t., .t. )
      dbGoTop()
      vlinha:=left(tmp->G1_COMP+SPACE(12),12)+tab+STR(TMP2->CUSTO,13,6)+tab+TMP2->D1_DTDIGIT
      dbselectarea("TMP2")
      dbclosearea()
      dbselectarea("WWC")
      reclock("WWC",.t.)
      WWC->WWC_linha :="CUSTOPROD"+TAB+vlinha
      WWC->WWC_idLI :=LEFT("PROD"+TAB+vlinha,20)
      WWC->WWC_idSQ :=STR(cont,9,0)
      cont:=cont+1
      msunlock()
      dbselectarea("TMP")
      dbskip()
   enddo
   dbselectarea("TMP")
   dbclosearea()
return
//=========================================================================
static Function GeraArq
   dbselectarea("WWC")
   DBSETORDER(2)
   dbgotop()
   cBuffer:=space(512)
   nOutFile:=FCREATE(alltrim(MV_PAR01))
   cstring:="IMP"+TAB+DTOS(DATE())+TAB+TIME()+TAB+SM0->M0_CGC+CHR(13)+CHR(10)
   fwrite(nOutFile,cstring)
   do while !eof()
      cstring:=alltrim(WWC->WWC_linha)+CHR(13)+CHR(10)
      fwrite(nOutFile,cstring)
      dbskip()
   enddo
   fclose(nOutFile)
   alert("O arquivo foi gerado em "+alltrim(mv_par01))
return
//=========================================================================
//=========================================================================
//=========================================================================
user function fatwwc
   Private cPerg        := "FATWWC0000"
   Private aPerg     :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Arquivo Destino :" , "mv_ch1", "C",  30 , 0 ,"MV_PAR01","G","","","",0 })
   aAdd( aPerg , { "02", "NF Emitidas de  :" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0 })
   aAdd( aPerg , { "03", "NF Emitidas Ate :" , "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G","","","",0 })    
   aAdd( aPerg , { "04", "Inclui Y e 0 ?. :" , "mv_ch4", "N",  1 , 0 ,"MV_PAR04","C","Nao","Sim","",0 })    
   
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  ,  X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_DEF01   WITH APERG[nn,09],;
         X1_DEF02   WITH APERG[nn,10], X1_DEF03   WITH APERG[nn,11],;
         X1_PRESEL  WITH APERG[nn,12]
         MsUnlock()
      End
   Next
   pergunte(cPerg,.t.,'Exportação de Faturamento para WWC')
   if LASTKEY()==27
      RETURN .T.
   ENDIF
   mv_par01:=alltrim(mv_par01)
   if empty(mv_Par01)
      alert("Informe um nome de arquivo de destino !")
      return
   endif
   TAB:=CHR(9)
   aStru := {}
   AADD(aStru,{ "WWC_ANVDOC" , "C",  300, 0})
   AADD(aStru,{ "WWC_ANVIT" , "C",  300, 0})
   cArqTrab := CriaTrab(aStru, .T.)
   dbUseArea(.t., "DBFCDX", cArqTrab, "WWC", .T., .F.)
   dbselectarea("WWC")
   cont  :=1
   tab   :=chr(9)
   vfilial :=xFilial("SF2")
   //todos PAs
   cQuery:="SELECT F2_FILIAL, F2_SERIE, F2_DOC, F2_EMISSAO, F2_CLIENTE, F2_TPFRETE, F2_VEND1, "
   cQuery+=" FT_CFOP, FT_PRODUTO, FT_QUANT, FT_VALCONT, FT_TOTAL, FT_FRETE, FT_SEGURO, FT_DESPESA, FT_VALPIS, FT_VALCOF, FT_VALICM,"
   cquery+=" A1_CGC, A1_MUN, A1_EST, CASE WHEN A1_EST='EX' THEN 'EXTERIOR' ELSE 'BRASIL' END AS PAIS"
   cQuery+=" FROM SF2010 F2 "
   cQuery+=" LEFT JOIN SFT010 FT ON (F2_FILIAL=FT_FILIAL AND F2_SERIE=FT_SERIE AND F2_DOC=FT_NFISCAL AND F2_CLIENTE=FT_CLIEFOR AND FT.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN SA1010 A1 ON (F2_CLIENTE=A1_COD AND A1.D_E_L_E_T_=' ')"
   cQuery+=" WHERE F2_FILIAL='"+vFilial+"' AND F2.D_E_L_E_T_=' ' AND F2_DUPL<>'' AND F2_TIPO<>'D'"
   if MV_PAR04<>2  // não inclui Y e 0 - 30/01/18 - vitor/machado
      cQuery+=" AND F2_SERIE<>'Y  ' AND F2_SERIE<>'0  '"
   endif   
   cQuery+=" AND F2_EMISSAO>='"+DTOS(MV_PAR02)+"' AND F2_EMISSAO<='"+DTOS(MV_PAR03)+"'"
   cQuery+=" ORDER BY F2_FILIAL, F2_SERIE, F2_DOC"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   //MEMOWRITE('C:\TMP\FATWWC.SQL', CQUERY)
   dbGoTop()
   DO WHILE !EOF()
      tipocf:=substr(tmp->FT_CFOP,2,1)
      if tipocf=="9"
         dbskip()
         loop
      endif
      // calculo do prazo medio
      cQuery:="SELECT E1_EMISSAO, E1_VENCTO, E1_FRTINC, E1_COMIS1, E1_VALOR FROM SE1010"
      cQuery+=" WHERE E1_FILIAL='"+TMP->F2_FILIAL+"'"
      cQuery+=" AND E1_NUM='"+TMP->F2_DOC+"'"
      cQuery+=" AND E1_PREFIXO='"+TMP->F2_SERIE+"'"
      cQuery+=" AND E1_CLIENTE='"+TMP->F2_CLIENTE+"'"
      cQuery+=" AND D_E_L_E_T_=' '"
      cQuery := ChangeQuery( cQuery )
      dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'PRZ', .t., .t. )
      dbgotop()
      numparc:=0
      totdias:=0
      dtemiss:=stod(prz->e1_emissao)
      valfat :=0
      percom :=prz->e1_comis1
      frtinc :=0
      do while !eof()
         dtvenc:=stod(prz->e1_vencto)
         numparc:=numparc+1
         totdias:=totdias+(dtvenc-dtemiss)
         valfat :=valfat+PRZ->e1_valor
         frtinc :=frtinc+prz->e1_frtinc
         dbskip()
      enddo
      prazo :=alltrim(str(totdias/numparc,3,0))
      valcom:=(((valfat-frtinc)*percom)/100)/(valfat-frtinc)
      dbselectarea("PRZ")
      dbclosearea()
      nomevend:=alltrim(posicione("SA3",1,xFilial("SA3")+tmp->f2_vend1 ,"A3_NOME"))
      nomecli :=alltrim(posicione("SA1",1,xFilial("SA1")+tmp->f2_cliente,"A1_NOME"))
      dbselectarea("WWC")
      reclock("WWC",.t.)
      WWC->WWC_ANVDOC:=alltrim(str(val(tmp->f2_doc),9))+tab+alltrim(tmp->f2_serie)+tab+tmp->f2_emissao+tab+;
      alltrim(tmp->f2_cliente)+tab+alltrim(tmp->a1_cgc)+tab+nomecli+tab+alltrim(tmp->a1_mun)+tab+tmp->a1_est+tab+tmp->pais+tab+;
      tmp->f2_vend1+tab+nomevend+tab+prazo
      WWC->WWC_ANVIT :=alltrim(tmp->ft_cfop)+;
      tab+alltrim(tmp->ft_produto)+;
      tab+alltrim(str(tmp->ft_quant,14,4))+;
      tab+alltrim(str(tmp->ft_valcont,14,4))+  /*total da nota*/;
      tab+alltrim(str(tmp->ft_total,14,4))+   /*total da mercadoria*/;
      tab+alltrim(str(tmp->ft_frete,14,4))+   /*frete destacado na nota*/;
      tab+alltrim(str(tmp->ft_seguro,14,4))+   /*seguro*/;
      tab+alltrim(str(tmp->ft_valcont-tmp->ft_total-tmp->ft_frete-tmp->ft_seguro,14,4))+ /*outras despesas*/;
      tab+tmp->f2_tpfrete+;
      tab+alltrim(str(tmp->FT_valicm,14,4))+;
      tab+alltrim(str(tmp->FT_valpis,14,4))+;
      tab+alltrim(str(tmp->FT_valcof,14,4))+;
      tab+alltrim(str(valcom*tmp->ft_valcont,14,4))
      msunlock()
      dbselectarea("TMP")
      dbskip()
   ENDDO
   dbselectarea("TMP")
   dbclosearea()
   //DEVOLUÇÕES  // 13/07/2016
   cQuery:="SELECT D2_CLIENTE, D2_DOC, D2_SERIE, D2_CF, D2_COD, D2_QUANT, "
   cQuery+="       D1_DOC, D1_SERIE, D1_CF, D1_QUANT,"
   cQuery+="       FT_CFOP, FT_PRODUTO, FT_QUANT, FT_VALCONT, FT_TOTAL, FT_FRETE, FT_SEGURO, FT_DESPESA, FT_VALPIS, FT_VALCOF, FT_VALICM, FT_EMISSAO,"
   cQuery+="       A1_NOME, A1_CGC, A1_MUN, A1_EST, CASE WHEN A1_EST='EX' THEN 'EXTERIOR' ELSE 'BRASIL' END AS PAIS"
   cQuery+=" FROM SD2010 D2 "
   cQuery+=" INNER JOIN SD1010 D1 ON (D2_FILIAL=D1_FILIAL AND D2_DOC=D1_NFORI AND D2_SERIE=D1_SERIORI AND D2_COD=D1_COD AND D1.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN SF4010 F4 ON (D2_FILIAL=F4_FILIAL AND D2_TES=F4_CODIGO AND F4.D_E_L_E_T_=' ' AND F4_DUPLIC='S')"
   cQuery+=" INNER JOIN SFT010 FT ON (D1_FILIAL=FT_FILIAL AND D1_DOC=FT_NFISCAL AND D1_SERIE=FT_SERIE AND FT_NFORI=D2_DOC AND FT_PRODUTO=D1_COD AND FT.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN SA1010 A1 ON (D2_CLIENTE=A1_COD AND A1.D_E_L_E_T_=' ')"
   cQuery+=" WHERE D2.D_E_L_E_T_=' '"
   cQuery+=" AND D2_FILIAL='"+vFilial+"'"
   cQuery+=" AND D2_EMISSAO>='"+DTOS(MV_PAR02)+"'"
   cQuery+=" AND D2_EMISSAO<='"+DTOS(MV_PAR03)+"'"
   cQuery+=" AND D2_SERIE='4'"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   //MEMOWRITE('C:\TMP\FATWWC.SQL', CQUERY)
   dbGoTop()
   DO WHILE !EOF()
      numparc:=0
      totdias:=0
      dtemiss:=stod(tmp->ft_emissao)
      valfat :=0
      percom :=0
      frtinc :=0
      dtvenc:=stod(TMP->FT_EMISSAO)
      numparc:=1
      totdias:=0
      valfat :=TMP->FT_VALCONT
      frtinc :=0
      prazo :='0'
      valcom:='0'
      nomevend:=''
      nomecli :=alltrim(TMP->A1_NOME)
      dbselectarea("WWC")
      reclock("WWC",.t.)
      WWC->WWC_ANVDOC:=alltrim(str(val(tmp->D1_doc),9))+tab+alltrim(tmp->D1_serie)+tab+tmp->FT_emissao+tab+;
      alltrim(tmp->D2_cliente)+tab+alltrim(tmp->a1_cgc)+tab+nomecli+tab+alltrim(tmp->a1_mun)+tab+tmp->a1_est+tab+tmp->pais+tab+;
      ''+tab+nomevend+tab+prazo
      WWC->WWC_ANVIT :=alltrim(tmp->ft_cfop)+;
      tab+alltrim(tmp->ft_produto)+;
      tab+alltrim(str(tmp->ft_quant,14,4))+;
      tab+alltrim(str(tmp->ft_valcont,14,4))+  /*total da nota*/;
      tab+alltrim(str(tmp->ft_total,14,4))+   /*total da mercadoria*/;
      tab+alltrim(str(tmp->ft_frete,14,4))+   /*frete destacado na nota*/;
      tab+alltrim(str(tmp->ft_seguro,14,4))+   /*seguro*/;
      tab+alltrim(str(tmp->ft_valcont-tmp->ft_total-tmp->ft_frete-tmp->ft_seguro,14,4))+ /*outras despesas*/;
      tab+'S'+;
      tab+alltrim(str(tmp->FT_valicm,14,4))+;
      tab+alltrim(str(tmp->FT_valpis,14,4))+;
      tab+alltrim(str(tmp->FT_valcof,14,4))+;
      tab+alltrim(str(0,14,4))
      msunlock()
      dbselectarea("TMP")
      dbskip()
   ENDDO
   dbselectarea("TMP")
   dbclosearea()
   DBSELECTAREA("WWC")
   dbgotop()
   cBuffer:=space(512)
   nOutFile:=FCREATE(MV_PAR01)
   cstring:="ANV"+TAB+DTOS(DATE())+TAB+TIME()+TAB+SM0->M0_CGC+CHR(13)+CHR(10)
   fwrite(nOutFile,cstring)
   do while !eof()
      cstring:=alltrim(WWC->WWC_ANVDOC)+TAB+alltrim(WWC->WWC_ANVIT)+CHR(13)+CHR(10)
      fwrite(nOutFile,cstring)
      dbskip()
   enddo
   fclose(nOutFile)
   alert("O arquivo foi gerado em "+mv_par01)
   DBSELECTAREA("WWC")
   DBCLOSEAREA()
return .t.
//=========================================================================

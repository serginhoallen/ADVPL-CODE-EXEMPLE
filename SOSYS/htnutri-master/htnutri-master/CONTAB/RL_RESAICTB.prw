//{HT} ================================================================================
//{HT} 000012 = User Function RESAICTB
//{HT} 000073 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000291 = Static function linha(dados,nlin,car,Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
//{HT} 000323 = Static Function ValidPerg()
//{HT} 000349 = static function leftof(s,c)
//{HT} 000358 = User Function NFFPNAO
//{HT} 000411 = Static Function RunFPNAO(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000494 = Static Function PergFPNAO()
//{HT} ================================================================================
#Include "PROTHEUS.CH"
User Function RESAICTB
   //=====================================================//
   //NOMEAR: RL_RESAICTB
   //NOMEFU: RESAICTB
   //INICIO: 20/02/2017
   //APL001: Resumo de Saidas para Contabilidade -CLAUDIO
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cPict        := ""
   Local imprime      := .T.
   Local aOrd     := {}
   Local nLin         := 80
   Local cDesc1       := "HT-Resumo de Saidas para Contabilidade "
   Local cDesc2       := ""
   Local cDesc3       := "Resumo de Saidas"
   Local titulo       := "Resumo de Saidas"
   Local Cabec1       := "Produto                                                               | Mercado Interno          | Mercado Externo          | Total                    | Preco Medio | Impostos"
   Local Cabec2       := "Fam              Codigo           Descricao                           | Peso       Valor         | Peso       Valor         | Peso       Valor         | Valor       | ICMS          COFINS        PIS           IPI"
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 220
   Private tamanho    := "G"
   Private nomeprog   := "RESAICTB"
   Private nTipo      := 15
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "RLRESAICTB"
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "RESAICTB"
   Private cString   := ""
   ValidPerg()
   If !Pergunte(cPerg,.t.)
      Return
   EndIf
   IF mv_par03==1
      titulo:='Resumo de Saidas - VENDAS DE PRODUTOS E MERCADORIAS (COM FINANCEIRO)'
   elseif mv_par03==2
      titulo:='Resumo de Saidas - DOACOES, BONIFICACOES E AMOSTRAS GRATIS (CFOP 910,911,912 E 7949<50)'
   elseif mv_par03==3
      titulo:='Resumo de Saidas - DEVOLUCOES'
   endif
   titulo:=titulo+" - de "+dtoc(mv_par01)+" ate "+dtoc(mv_par02)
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
   Local nOrdem
   if mv_par03<3 .or. mv_par03==4
      // saidas com e sem financeiro ou servicos
      cQuery := "SELECT D2_COD AS COD, D2_QUANT AS QUANT, D2_PRCVEN AS VUNIT, D2_TOTAL+D2_VALFRE+D2_SEGURO AS VTOTAL, D2_VALICM AS VALICM "
      cquery += "  ,D2_VALIPI AS VALIPI, D2_VALIMP5 AS VALIMP5, D2_VALIMP6 AS VALIMP6, D2_SERIE AS SERIE, D2_ITEM AS ITEM"
      cQuery += "  ,B1_ESPECIF, B1_PESO, B1_GRPVEN"
      cQuery += "  ,MERCADO=CASE A1_EST WHEN 'EX' THEN 'EXT' ELSE 'INT' END"
      cQuery += "  ,F4_DUPLIC"
      cQuery += " FROM SD2010 D2"
      cQuery += " INNER JOIN SB1010 B1 ON (D2_FILIAL=B1_FILIAL AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
      cQuery += " INNER JOIN SA1010 A1 ON (D2_CLIENTE=A1_COD AND A1.D_E_L_E_T_=' ')"
      cQuery += " INNER JOIN SF4010 F4 ON (D2_FILIAL=F4_FILIAL AND D2_TES=F4_CODIGO AND F4.D_E_L_E_T_=' ')"
      cQuery += " WHERE D2_FILIAL='"+xfilial("SD2")+"'"
      cQuery += " AND D2_EMISSAO>='"+dtos(mv_par01)+"'"
      cQuery += " AND D2_EMISSAO<='"+dtos(mv_par02)+"'"
      cQuery += " AND D2_CF<>'5206'"
      if mv_par03==4
         cQuery += " AND D2_SERIE IN ('0','RF','Z','Y')"  // apenas serviços
      else
         cQuery += " AND D2_SERIE='4' AND (D2_CF NOT IN ('5201','6201'))"  // ignora devoluções de soja/acerto de contrato mesmo que gerem financeiro
      endif
      cQuery += " AND D2.D_E_L_E_T_=' '"
      IF mv_par03==1 .or. mv_par03==4
         cQuery += " AND F4_DUPLIC='S'"
      elseIF mv_par03==2
         cQuery += " AND F4_DUPLIC<>'S' AND ((D2_CF IN ('5910','5911','5912','6910','6911','6912','7910','7911','7912')) OR (D2_QUANT<=50 AND D2_CF='7949'))"
      endif
   else
      //COLETA NOTAS DE ENTRADA DE DEVOLUCAO
      cQuery := "SELECT D2_COD AS COD, D2_SERIE AS SERIE, D2_ITEM AS ITEM"
      cQuery += " ,D1_QUANT AS QUANT, D1_VUNIT AS VUNIT, D1_TOTAL AS VTOTAL, D1_VALICM AS VALICM, D1_VALIPI AS VALIPI"
      cQuery += " ,D1_VALIMP5 AS VALIMP5, D1_VALIMP6 AS VALIMP6 "
      cQuery += " ,B1_ESPECIF, B1_PESO, B1_GRPVEN"
      cQuery += " ,MERCADO=CASE A1_EST WHEN 'EX' THEN 'EXT' ELSE 'INT' END "
      cQuery += " ,F4_DUPLIC"
      cQuery += " FROM SD2010 D2 "
      cQuery += " INNER JOIN SD1010 D1 ON (D2_FILIAL=D1_FILIAL AND D2_DOC=D1_NFORI AND D2_SERIE=D1_SERIORI AND D2_COD=D1_COD AND D1.D_E_L_E_T_=' ' AND D2_ITEM=D1_ITEMORI AND D1_QUANT>0) "
      cQuery += " INNER JOIN SF4010 F4 ON (D2_FILIAL=F4_FILIAL AND D2_TES=F4_CODIGO AND F4.D_E_L_E_T_=' ' AND F4_DUPLIC='S') "
      cQuery += " INNER JOIN SA1010 A1 ON (D2_CLIENTE=A1_COD AND A1.D_E_L_E_T_=' ') "
      cQuery += " INNER JOIN SB1010 B1 ON (D2_FILIAL=B1_FILIAL AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ') "
      cQuery += " INNER JOIN SF1010 F1 ON (D1_DOC=F1_DOC AND D1_SERIE=F1_SERIE AND D1_FORNECE=F1_FORNECE AND F1.D_E_L_E_T_=' ') "
      cQuery += " WHERE D2.D_E_L_E_T_=' ' "
      cQuery += " AND D2_FILIAL='"+xfilial("SD2")+"'"
      cQuery += " AND D1_DTDIGIT>='"+dtos(mv_par01)+"'"
      cQuery += " AND D1_DTDIGIT<='"+dtos(mv_par02)+"'"
      cQuery += " AND D2_SERIE='4' "
      cQuery += " AND D2_CF<>'5206'"
      cQuery += " UNION"          // para pegar as notas de entrada emitidas contra nos mesmos (gilsiana) - machado 08/08/17
      cQuery += " SELECT D1_COD AS COD, D1_SERIE AS SERIE, D1_ITEM AS ITEM"
      cQuery += " ,D1_QUANT AS QUANT, D1_VUNIT AS VUNIT, D1_TOTAL AS VTOTAL, D1_VALICM AS VALICM, D1_VALIPI AS VALIPI"
      cQuery += " ,D1_VALIMP5 AS VALIMP5, D1_VALIMP6 AS VALIMP6 "
      cQuery += " ,B1_ESPECIF, B1_PESO, B1_GRPVEN"
      cQuery += " ,MERCADO=CASE A1_EST WHEN 'EX' THEN 'EXT' ELSE 'INT' END "
      cQuery += " ,F4_DUPLIC"
      cQuery += " FROM SD1010 D1 "
      cQuery += " INNER JOIN SF4010 F4 ON (D1_FILIAL=F4_FILIAL AND D1_TES=F4_CODIGO AND F4.D_E_L_E_T_=' ') "
      cQuery += " INNER JOIN SA1010 A1 ON (D1_FORNECE=A1_COD AND A1.D_E_L_E_T_=' ') "
      cQuery += " INNER JOIN SB1010 B1 ON (D1_FILIAL=B1_FILIAL AND D1_COD=B1_COD AND B1.D_E_L_E_T_=' ') "
      cQuery += " INNER JOIN SF1010 F1 ON (D1_DOC=F1_DOC AND D1_SERIE=F1_SERIE AND D1_FORNECE=F1_FORNECE AND F1.D_E_L_E_T_=' ') "
      cQuery += " WHERE D1.D_E_L_E_T_=' ' "
      cQuery += " AND D1_FILIAL='"+xfilial("SD1")+"'"
      cQuery += " AND D1_DTDIGIT>='"+dtos(mv_par01)+"'"
      cQuery += " AND D1_DTDIGIT<='"+dtos(mv_par02)+"'"
      cQuery += " AND D1_TIPO='D' "
      cQuery += " AND D1_NFORI=''"
   endif
   cQuery += " ORDER BY B1_GRPVEN, COD"
   cQuery := ChangeQuery(cQuery)
   //MEMOWRITE('C:\TMP\RESAICTB.TXT', CQUERY)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TWD" )
   dbGoTop()
   //1    2    3     4       5        6       7        8       9     10      11   12
   //fam, cod, desc, mipeso, mivalor, mepeso, mevalor, pmedio, icms, cofins, pis, ipi
   ares:={}
   tfat:=0
   do while !eof()
      if twd->serie=='0  ' .and. twd->item=='02'  // tratamento especial para pedagios
         e:=ascan(ares, {|x| x[1]=='PEDAGIO'})
         if e==0
            aadd(ares,{'PEDAGIO',twd->cod,left(twd->b1_especif,35),0,0,0,0,0,0,0,0,0})
            e:=ascan(ares, {|x| x[1]=='PEDAGIO'})
         endif
      elseif twd->serie=='Y  '
         e:=ascan(ares, {|x| x[1]=='FRETE RETORNO'})
         if e==0
            aadd(ares,{'FRETE RETORNO',twd->cod,left(twd->b1_especif,35),0,0,0,0,0,0,0,0,0})
            e:=ascan(ares, {|x| x[1]=='FRETE RETORNO'})
         endif
      else
         e:=ascan(ares, {|x| x[2]==twd->cod})
         if e==0
            aadd(ares,{twd->b1_grpven,twd->cod,left(twd->b1_especif,35),0,0,0,0,0,0,0,0,0})
            e:=ascan(ares, {|x| x[2]==twd->cod})
         endif
      endif
      ares[e][8]:=(((ares[e][6]+ares[e][4])*ares[e][8])+twd->Vtotal) / (ares[e][6]+ares[e][4]+(twd->quant*twd->b1_peso))
      if twd->mercado=="EXT"
         ares[e][6]:=ares[e][6]+(twd->quant*twd->b1_peso)
         ares[e][7]:=ares[e][7]+(twd->Vtotal)
      else
         ares[e][4]:=ares[e][4]+(twd->quant*twd->b1_peso)
         ares[e][5]:=ares[e][5]+(twd->Vtotal)
      endif
      ares[e][ 9]:=ares[e][ 9]+twd->valicm
      ares[e][10]:=ares[e][10]+twd->VALIMP5
      ares[e][11]:=ares[e][11]+twd->VALIMP6
      ares[e][12]:=ares[e][12]+twd->valipi
      tfat:=tfat+(twd->Vtotal+twd->valipi)
      dbskip()
   enddo
   lenares:=len(ares)
   IF LENARES==0
      SET DEVICE TO SCREEN
      If aReturn[5]==1
         dbCommitAll()
         SET PRINTER TO
         OurSpool(wnrel)
      Endif
      MS_FLUSH()
      dbselectarea("TWD")
      dbclosearea()
      alert('Sem dados para exibir.')
      Return
   ENDIF
   ctrSub:=ares[01][01]
   ctrFam:=leftof(ares[01][01],'-')
   sub   :={ctrSub,0,0,0,0,0,0,0,0,0,0,0}
   fam   :={ctrFam,0,0,0,0,0,0,0,0,0,0,0}
   tot   :={'Geral',0,0,0,0,0,0,0,0,0,0,0}
   for e:=1 to lenares
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      if ctrSub<>ares[e][01]
         nlin:=linha(sub,nlin,'-',Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         ctrSub:=ares[e][01]
         sub:={ctrSub,0,0,0,0,0,0,0,0,0,0,0}
      endif
      if ctrFam <>leftof(ares[e][01],'-')
         nlin:=linha(fam,nlin,'*',Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nlin:=nlin+1
         ctrFam :=leftof(ares[e][01],'-')
         fam:={ctrFam,0,0,0,0,0,0,0,0,0,0,0}
      endif
      @nlin, 000 psay ares[e][01]  // fam
      @nlin, 017 psay ares[e][02]  // cod
      @nlin, 034 psay ares[e][03]  // des
      @nlin, 072 psay ares[e][04]  picture "@E 9,999,999" // pmi
      @nlin, 083 psay ares[e][05]  picture "@E 99,999,999.99" // vmi
      @nlin, 099 psay ares[e][06]  picture "@E 9,999,999" // pme
      @nlin, 110 psay ares[e][07]  picture "@E 99,999,999.99" // vme
      @nlin, 126 psay ares[e][04]+ares[e][6]  picture "@E 9,999,999" // tpe
      @nlin, 137 psay ares[e][05]+ares[e][7]  picture "@E 99,999,999.99" // tvl
      @nlin, 153 psay ares[e][08]  picture "@E 99,999.9999" // pmd
      @nlin, 167 psay ares[e][09]  picture "@E 9,999,999.99" // icm
      @nlin, 181 psay ares[e][10]  picture "@E 9,999,999.99" // cof
      @nlin, 195 psay ares[e][11]  picture "@E 9,999,999.99" // pis
      @nlin, 209 psay ares[e][12]  picture "@E 9,999,999.99" // ipi
      nLin := nLin + 1
      sub[02]+=ares[e][04]
      sub[03]+=ares[e][05]
      sub[04]+=ares[e][06]
      sub[05]+=ares[e][07]
      sub[06]+=(ares[e][04]+ares[e][6])
      sub[07]+=(ares[e][05]+ares[e][7])
      sub[08]:=(sub[07]/sub[06])
      sub[09]+=ares[e][09]
      sub[10]+=ares[e][10]
      sub[11]+=ares[e][11]
      sub[12]+=ares[e][12]
      tot[02]+=ares[e][04]
      tot[03]+=ares[e][05]
      tot[04]+=ares[e][06]
      tot[05]+=ares[e][07]
      tot[06]+=(ares[e][04]+ares[e][6])
      tot[07]+=(ares[e][05]+ares[e][7])
      tot[08]:=(tot[07]/tot[06])
      tot[09]+=ares[e][09]
      tot[10]+=ares[e][10]
      tot[11]+=ares[e][11]
      tot[12]+=ares[e][12]
      fam[02]+=ares[e][04]
      fam[03]+=ares[e][05]
      fam[04]+=ares[e][06]
      fam[05]+=ares[e][07]
      fam[06]+=(ares[e][04]+ares[e][6])
      fam[07]+=(ares[e][05]+ares[e][7])
      fam[08]:=(fam[07]/fam[06])
      fam[09]+=ares[e][09]
      fam[10]+=ares[e][10]
      fam[11]+=ares[e][11]
      fam[12]+=ares[e][12]
   next
   nlin:=linha(sub,nlin,'-',Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nlin:=linha(fam,nlin,'*',Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nlin:=linha(tot,nlin,'=',Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   if mv_par03==1
      cQuery :="SELECT SUM(E1_VALOR) AS TOTAL FROM SE1010
      cQuery +=" WHERE E1_FILIAL='"+XFILIAL("SE1")+"' AND E1_EMISSAO>='"+DtoS(Mv_Par01)+"' AND E1_EMISSAO<='"+DtoS(Mv_Par02)+"' AND D_E_L_E_T_=' '"
      cQuery +=" AND E1_PREFIXO='4'"
      cQuery := ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TWF" )
      dbGoTop()
      tote1:=twf->total
      dbselectarea("TWF")
      dbclosearea()
      @nlin,72 psay "Total Duplicatas a Receber : "+transform(tote1,"@E 999,999,999.99")+"                Mercadorias+IPI= R$ "+transform(tfat, "@E 999,999,999.99")
   endif
   dbselectarea("TWD")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
Static function linha(dados,nlin,car,Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   //**********************************************************
   //          0         0         0         0         0         0         0         0         0         1         1         1         1         1         1         1         1         1         1         2         2         2
   //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
   //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //Produto                                                               | Mercado Interno          | Mercado Externo          | Total                    | Preco Medio | Impostos
   //Fam              Codigo           Descricao                           | Peso       Valor         | Peso       Valor         | Peso       Valor         | Valor       | ICMS          COFINS        PIS           IPI
   //123456789012345  123456789012345  12345678901234567890123456789012345 | 9,999,999  99,999,999.99 | 9,999,999  99,999,999.99 | 9,999,999  99,999,999.99 | 99,999.9999 | 9,999,999.99  9,999,999.99  9,999,999.99  9,999,999.99
   If nLin > 55
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9
   Endif
   @nlin, 017 psay "Total "+dados[01]
   @nlin, 072 psay dados[02] picture "@E 9,999,999" // pmi
   @nlin, 083 psay dados[03] picture "@E 99,999,999.99" // vmi
   @nlin, 099 psay dados[04] picture "@E 9,999,999" // pme
   @nlin, 110 psay dados[05] picture "@E 99,999,999.99" // vme
   @nlin, 126 psay dados[06] picture "@E 9,999,999" // tpe
   @nlin, 137 psay dados[07] picture "@E 99,999,999.99" // tvl
   @nlin, 153 psay dados[08] picture "@E 99,999.9999" // pmd
   @nlin, 167 psay dados[09] picture "@E 9,999,999.99" // icm
   @nlin, 181 psay dados[10] picture "@E 9,999,999.99" // cof
   @nlin, 195 psay dados[11] picture "@E 9,999,999.99" // pis
   @nlin, 209 psay dados[12] picture "@E 9,999,999.99" // ipi
   nlin+=1
   @nlin, 017 psay replicate(car,202)
   nlin+=1
   If nLin > 55
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9
   Endif
return nlin
Static Function ValidPerg()
   Local nn
   Local aPerg :={}
   //..    Grupo    Ordem Perguntas             Variavel  Tipo Tam Dec Variavel  GSC  F3       Def01       Def02          Def03             Def04          Def05    Valid
   //..             1     2                     3         4    5   6   7          8   9        10          11             12                13             14      15   16    17
   aAdd( aPerg , { "01", "Data Emissao DE..?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "02", "Data Emissao ATE.?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "03", "Lista Notas......?", "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C" ,""    , "Com Financ","Sem Financ" ,"Devoluções"    ,"Servicos"    ," "  , " "   ,""   ,""   })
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
         X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
         X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
         X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15]
         MsUnlock()
      End
   Next
Return
static function leftof(s,c)
   // retorna o substrig a esquerda de [c]
   local r:=s
   local p:=at(c,s)
   if p>1
      r:=left(s,p-1)
   endif
return r
//************************************************************************************
User Function NFFPNAO
   //=====================================================//
   //NOMEAR: RL_RESAICTB
   //NOMEFU: NPPFPNAO
   //INICIO: 26/05/17
   //APL001: Notas Por Produto - Formulario Proprio NAO
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cPict        := ""
   Local imprime      := .T.
   Local aOrd     := {}
   Local nLin         := 80
   Local cDesc1       := "HT-Notas Por Produto - Formulario Proprio NAO"
   Local cDesc2       := ""
   Local cDesc3       := "Notas Por Produto - Formulario Proprio NAO"
   Local titulo       := "Notas Por Produto - Formulario Proprio NAO"
   Local Cabec1       := "   Documento Serie  Produto          Desc. Produto                    Quantidade   Unid   Merc+Frete      Vlr.ICMS       Desconto       Razao Social                                Municipio                       Codigo"
   Local Cabec2       := ""
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 220
   Private tamanho    := "G"
   Private nomeprog   := "NFPP_FPNAO"
   Private nTipo      := 15
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "NFPP_FPNAO"
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "NFPP_FPNAO"
   Private cString   := ""
   PergFPNAO()
   If !Pergunte(cPerg,.t.)
      Return
   EndIf
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunFPNAO(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return .t.
Static Function RunFPNAO(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   Local cQuery
   cQuery := "SELECT D1_DOC, D1_SERIE, D1_COD, B1_DESC, D1_QUANT, D1_UM, D1_TOTAL+D1_VALFRE AS D1VALOR, D1_VALICM, D1_VALDESC, A2_NOME, A2_MUN, D1_FORNECE"
   cQuery += " FROM SD1010 D1"
   cQuery += " INNER JOIN SB1010 B1 ON (D1_FILIAL=B1_FILIAL AND D1_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SA2010 A2 ON (D1_FORNECE=A2_COD AND A2.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SF1010 F1 ON (D1_FILIAL=F1_FILIAL AND D1_SERIE=F1_SERIE AND D1_DOC=F1_DOC AND D1_FORNECE=F1_FORNECE AND F1.D_E_L_E_T_=' ')"
   cQuery += " WHERE D1_FILIAL='"+xfilial("SD1")+"'"
   cQuery += " AND D1_FORMUL<>'S' AND D1.D_E_L_E_T_=' '"
   cQuery += " AND F1_ESPECIE NOT IN ('RF  ','CTE ','CTR ')
   cQuery += " AND D1_QUANT>="+STR(mv_par01)
   cQuery += " AND (D1_DTDIGIT>='"+dtos(mv_par04)+"' AND D1_DTDIGIT<='"+dtos(mv_par05)+"')"
   cQuery += " AND (D1_FORNECE>='"+mv_par02+"' AND D1_FORNECE<='"+mv_par03+"')"
   cQuery += " AND (D1_COD>='"+mv_par06+"' AND D1_COD<='"+mv_par07+"')"
   cQuery += " ORDER BY A2_NOME, D1_FORNECE, D1_DTDIGIT, D1_DOC"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TWD" )
   dbGoTop()
   tfor:={twd->d1_fornece, 0,0,0,0}
   TGER:={0,0,0,0}
   do while !eof()
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      //          0         0         0         0         0         0         0         0         0         1         1         1         1         1         1         1         1         1         1         2         2         2
      //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      //   Documento Serie  Produto          Desc. Produto                    Quantidade   Unid   Merc+Frete      Vlr.ICMS       Desconto       Razao Social                                Municipio                       Codigo
      //   123456789  123   123456789012345  123456789012345678901234567890   999,999.99    123   99,999,999.99   9,999,999.99   9,999,999.99   1234567890123456789012345678901234567890    123456789012345678901234567890  123456
      @nlin, 003 psay twd->d1_doc
      @nlin, 014 psay twd->d1_serie
      @nlin, 020 psay twd->d1_cod
      @nlin, 037 psay left(twd->b1_desc,30)
      @nlin, 070 psay twd->d1_quant  picture "@E 999,999.99"
      @nlin, 084 psay twd->d1_um
      @nlin, 090 psay twd->d1valor   picture "@E 99,999,999.99"
      @nlin, 106 psay twd->d1_valicm picture "@E 9,999,999.99"
      @nlin, 121 psay twd->d1_VALdesc   picture "@E 9,999,999.99"
      @nlin, 136 psay left(twd->a2_nome,40)
      @nlin, 180 psay twd->a2_mun
      @nlin, 212 psay twd->d1_fornece
      tfor[2]:=tfor[2]+twd->d1_quant
      tfor[3]:=tfor[3]+twd->d1valor
      tfor[4]:=tfor[4]+twd->d1_valicm
      tfor[5]:=tfor[5]+twd->d1_VALdesc
      tger[1]:=tger[1]+twd->d1_quant
      tger[2]:=tger[2]+twd->d1valor
      tger[3]:=tger[3]+twd->d1_valicm
      tger[4]:=tger[4]+twd->d1_VALdesc
      nLin := nLin + 1
      DBSKIP()
      if tfor[1]<>twd->d1_fornece
         nLin := nLin + 1
         @nlin, 037 psay "***  SUB TOTAL :"
         @nlin, 063 psay tfor[2] picture "@E 99,999,999.99"
         @nlin, 090 psay tfor[3] picture "@E 99,999,999.99"
         @nlin, 106 psay tfor[4] picture "@E 9,999,999.99"
         @nlin, 121 psay tfor[5] picture "@E 9,999,999.99"
         tfor:={twd->d1_fornece, 0,0,0,0}
         nLin := nLin + 2
      endif
   ENDDO
   If nLin > 55
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   @nlin, 037 psay "***  TOTAL GERAL :"
   @nlin, 063 psay tger[1] picture "@E 99,999,999.99"
   @nlin, 090 psay tger[2] picture "@E 99,999,999.99"
   @nlin, 106 psay tger[3] picture "@E 9,999,999.99"
   @nlin, 121 psay tger[4] picture "@E 9,999,999.99"
   dbselectarea("TWD")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
Static Function PergFPNAO()
   Local nn
   Local aPerg :={}
   //..    Grupo    Ordem Perguntas             Variavel  Tipo Tam Dec Variavel  GSC  F3       Def01       Def02          Def03             Def04          Def05    Valid
   //..             1     2                     3         4    5   6   7          8   9        10          11             12                13             14      15   16    17
   aAdd( aPerg , { "01", "Quant. Minima....?", "mv_ch1", "N",  2 , 0 ,"MV_PAR01","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "02", "Fornecedor De....?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA2" , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "03", "Fornecedor Ate...?", "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G" ,"SA2" , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "04", "Data Digit De....?", "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "05", "Data Digit Ate...?", "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "06", "Produto De.......?", "mv_ch6", "C", 15 , 0 ,"MV_PAR06","G" ,"SB1" , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "07", "Produto Ate......?", "mv_ch7", "C", 15 , 0 ,"MV_PAR07","G" ,"SB1" , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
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
         X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
         X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
         X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15]
         MsUnlock()
      End
   Next
Return
//          0         0         0         0         0         0         0         0         0         1         1         1         1         1         1         1         1         1         1         2         2         2
//          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//   Documento Serie  Produto          Desc. Produto                    Quantidade   Unid   Merc+Frete      Vlr.ICMS       Desconto       Razao Social                                Municipio
//   123456789  123   123456789012345  123456789012345678901234567890   999,999.99    123   99,999,999.99   9,999,999.99   9,999,999.99   1234567890123456789012345678901234567890    123456789012345678901234567890

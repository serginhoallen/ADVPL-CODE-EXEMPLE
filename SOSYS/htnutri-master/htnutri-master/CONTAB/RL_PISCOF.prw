//{HT} ================================================================================
//{HT} 000008 = User Function PISCOFDIA
//{HT} 000079 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000168 = User Function ct2pdata
//{HT} 000239 = Static Function Runct2Dat(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "protheus.ch"
User Function PISCOFDIA
   //=====================================================//
   //NOMEAR: RL_PISCOF.PRW
   //NOMEFU: PISCOFDIA
   //INICIO: 17/06/13
   //APL001: relatorio de PIS/COFINS por dia - pedido por vitor.
   //CHM001: menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Relatorio de PIS/COFINS/ICM/IPI base SFT (Fiscal) e"
   Local cDesc2         := "D1/D2 para CFOPs 000 e 999"
   Local cDesc3         := "Pis/Cofins/Icm/Ipi Diário"
   Local cPict          := ""
   Local titulo        := "Pis/Cofins/Icm/Ipi Diário"
   Local nLin          := 80
   Local Cabec1        := "Digitaçã  Emissão   Numero      Ser  Tp  Cli/For  Razão Social                              Base P/C       COFINS        PIS           ICM           IPI           DIF.ALQ.      CFOP"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd      := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "PISCOFDIA"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "PISCOFDIA "
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "PISCOFDIA"
   Private cString   := "SD1"
   Private aPerg   :={}
   //               1          2                     3       4   5    6      7    8   9          0       1         2      3
   //..   Grupo    Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel GSC DEF01      DEF02   DEF03    PRESEL   F3
   aAdd( aPerg , { "01", "Do Dia .......?"  , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G",""      ,""      ,"" ,0 ,""})
   aAdd( aPerg , { "02", "Ate o Dia.....?"  , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G",""      ,""      ,"" ,0 ,""})
   aAdd( aPerg , { "03", "Tipo..........?"  , "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C","Entradas","Saidas","" ,1 ,""})     
   aAdd( aPerg , { "04", "CFOP..........?"  , "mv_ch4", "C",  5 , 0 ,"MV_PAR04","G",""        ,""      ,"" ,0 ,""})     
   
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
         X1_PRESEL  WITH APERG[nn,12], X1_F3      WITH APERG[nn,13]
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
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   Local acfop:={{" Total por CFOP",0,0,0,0,0,0}}
   if mv_par03==1
      cQuery:="SELECT ORIG.FILIAL AS FILIAL, ORIG.DTDIGIT AS DTDIGIT, ORIG.EMISSAO AS EMISSAO, ORIG.TIPO AS TIPO, ORIG.DOC AS DOC, ORIG.SERIE AS SERIE, ORIG.CLIFOR AS CLIFOR, "
      cQuery+=" SUM(ORIG.VALBRUT) AS VALBRUT, SUM(ORIG.VALIMP5) AS VALIMP5, SUM(ORIG.VALIMP6) AS VALIMP6, "
      cQuery+=" SUM(ORIG.VALICM) AS VALICM, SUM(ORIG.VALIPI) AS VALIPI, SUM(ORIG.DIFAL) AS DIFAL, ORIG.CFOP AS CFOP"
      cQuery+=" FROM (SELECT FT_FILIAL AS FILIAL, FT_ENTRADA AS DTDIGIT, FT_EMISSAO AS EMISSAO, FT_TIPO AS TIPO, FT_NFISCAL AS DOC, FT_SERIE AS SERIE, FT_CLIEFOR AS CLIFOR,"
      cQuery+=" FT_BASECOF AS VALBRUT, FT_VALCOF AS VALIMP5, FT_VALPIS AS VALIMP6, FT_VALICM AS VALICM, FT_VALIPI AS VALIPI, FT_ICMSCOM AS DIFAL, FT_CFOP AS CFOP"
      cQuery+=" FROM SFT010 FT"
      cQuery+=" WHERE FT.D_E_L_E_T_=' ' AND FT_FILIAL='"+xFilial("SFT")+"' "
      cQuery+=" AND FT_ENTRADA>='"+DTOS(MV_PAR01)+"' "
      cQuery+=" AND FT_ENTRADA<='"+DTOS(MV_PAR02)+"' "
      cQuery+=" AND FT_CFOP<'5000' "
      IF !EMPTY(MV_PAR04)           
	      cQuery+=" AND FT_CFOP='"+MV_PAR04+"'"
      ENDIF
      cQuery+=" UNION "
      cQuery+=" SELECT D1_FILIAL AS FILIAL, D1_DTDIGIT AS DTDIGIT, D1_EMISSAO AS EMISSAO, D1_TIPO AS TIPO, D1_DOC AS DOC, D1_SERIE AS SERIE, D1_FORNECE AS CLIFOR,"
      cQuery+=" D1_BASIMP5 AS VALBRUT, D1_VALIMP5 AS VALIMP5, D1_VALIMP6 AS VALIMP6, ISNULL(F3_VALICM,0) AS VALICM, ISNULL(F3_VALIPI,0) AS VALIPI, ISNULL(F3_ICMSCOM,0) AS DIFAL, "
      cQuery+=" D1_CF AS CFOP "
      cQuery+=" FROM SD1010 D1"
      cQuery+=" LEFT JOIN SF3010 F3 ON (D1_FILIAL=F3_FILIAL AND D1_DOC=F3_NFISCAL AND D1_SERIE=F3_SERIE AND D1_FORNECE=F3_CLIEFOR AND D1_CF=F3_CFO AND F3.D_E_L_E_T_=' ')"
      cQuery+=" WHERE D1.D_E_L_E_T_=' ' AND D1_FILIAL='"+xFilial("SD1")+"' "
      cQuery+=" AND D1_DTDIGIT>='"+DTOS(MV_PAR01)+"' "
      cQuery+=" AND D1_DTDIGIT<='"+DTOS(MV_PAR02)+"' "
      IF MV_PAR04='000  ' .or. empty(MV_PAR04)
	      cQuery+=" AND D1_CF='000 '" // INCLUI SOMENTE SE ESPECIFICA OU TODAS
	   ELSE
         cQuery+=" AND D1_CF='XXXX'"	   	   
      ENDIF   
      cQuery+=" ) AS ORIG"
      cQuery+=" GROUP BY ORIG.FILIAL, ORIG.DTDIGIT, ORIG.EMISSAO, ORIG.TIPO, ORIG.DOC, ORIG.SERIE, ORIG.CLIFOR, ORIG.CFOP"
      cQuery+=" ORDER BY ORIG.DTDIGIT, ORIG.DOC"
   else                              
      cQuery:="SELECT ORIG.FILIAL AS FILIAL, ORIG.DTDIGIT AS DTDIGIT, ORIG.EMISSAO AS EMISSAO, ORIG.TIPO AS TIPO, ORIG.DOC AS DOC, ORIG.SERIE AS SERIE, ORIG.CLIFOR AS CLIFOR, "
      cQuery+=" SUM(ORIG.VALBRUT) AS VALBRUT, SUM(ORIG.VALIMP5) AS VALIMP5, SUM(ORIG.VALIMP6) AS VALIMP6, "
      cQuery+=" SUM(ORIG.VALICM) AS VALICM, SUM(ORIG.VALIPI) AS VALIPI, SUM(ORIG.DIFAL) AS DIFAL, ORIG.CFOP AS CFOP"
      cQuery+=" FROM (SELECT FT_FILIAL AS FILIAL, FT_ENTRADA AS DTDIGIT, FT_EMISSAO AS EMISSAO, FT_TIPO AS TIPO, FT_NFISCAL AS DOC, FT_SERIE AS SERIE, FT_CLIEFOR AS CLIFOR,"
      cQuery+=" FT_BASECOF AS VALBRUT, FT_VALCOF AS VALIMP5, FT_VALPIS AS VALIMP6, FT_VALICM AS VALICM, FT_VALIPI AS VALIPI, FT_ICMSCOM AS DIFAL, FT_CFOP AS CFOP"
      cQuery+=" FROM SFT010 FT"
      cQuery+=" WHERE FT.D_E_L_E_T_=' ' AND FT_FILIAL='"+xFilial("SFT")+"' "
      cQuery+=" AND FT_ENTRADA>='"+DTOS(MV_PAR01)+"' "
      cQuery+=" AND FT_ENTRADA<='"+DTOS(MV_PAR02)+"' "
      cQuery+=" AND FT_CFOP>'5000' "
      IF !EMPTY(MV_PAR04)
	      cQuery+=" AND FT_CFOP='"+MV_PAR04+"'"
      ENDIF
      cQuery+=" UNION"
      cQuery+=" SELECT D2_FILIAL AS FILIAL, D2_EMISSAO AS DTDIGIT, D2_EMISSAO AS EMISSAO, D2_TIPO AS TIPO, D2_DOC AS DOC, D2_SERIE AS SERIE, D2_CLIENTE AS CLIFOR,"
      cQuery+=" D2_BASIMP5 AS VALBRUT, D2_VALIMP5 AS VALIMP5, D2_VALIMP6 AS VALIMP6,"
      cQuery+=" F3_VALICM AS VALICM, F3_VALIPI AS VALIPI, F3_ICMSCOM AS DIFAL, D2_CF AS CFOP"
      cquery+=" FROM SD2010 D2"
      cquery+=" LEFT JOIN SF3010 F3 ON (D2_FILIAL=F3_FILIAL AND D2_DOC=F3_NFISCAL AND D2_SERIE=F3_SERIE AND D2_CLIENTE=F3_CLIEFOR AND D2_CF=F3_CFO AND F3.D_E_L_E_T_=' ')"
      cquery+=" WHERE D2.D_E_L_E_T_=' ' AND D2_FILIAL='"+xfilial("SD2")+"'"
      cquery+=" AND D2_EMISSAO>='"+DTOS(MV_PAR01)+"'"
      cquery+=" AND D2_EMISSAO<='"+DTOS(MV_PAR02)+"'"         
      IF MV_PAR04='999  ' .or. empty(MV_PAR04)
	      cQuery+=" AND D2_CF='999'" // INCLUI SOMENTE SE ESPECIFICA OU TODAS
	   ELSE
         cQuery+=" AND D2_CF='XXXX'"	   	   
      ENDIF   
      cquery+=" AND D2_VALIMP5>0 ) AS ORIG"
      cQuery+=" GROUP BY ORIG.FILIAL, ORIG.DTDIGIT, ORIG.EMISSAO, ORIG.TIPO, ORIG.DOC, ORIG.SERIE, ORIG.CLIFOR, ORIG.CFOP"
      cQuery+=" ORDER BY ORIG.DTDIGIT, ORIG.DOC"
   endif                                
   memowrit('c:\temp\piscof.txt', cQuery)
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   ACUDIA:={0,0,0,0,0,0}
   ACUTOT:={0,0,0,0,0,0}
   HOJE :=TMP->DTDIGIT
   dbselectarea("SF3")
   dbsetorder(5) // FILIAL+SERIE+NFISCAL+CLIEFOR
   dbselectarea("TMP")
   dbGoTop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      if hoje<>tmp->dtdigit
         hoje:=tmp->dtdigit
         @nlin,050 psay "TOTAL DO DIA"
         @nlin,092 psay acudia[1] picture"@E 99,999,999.99"
         @nlin,107 psay acudia[2] picture"@E 9,999,999.99"
         @nlin,120 psay acudia[3] picture"@E 9,999,999.99"
         @nlin,133 psay acudia[4] picture"@E 9,999,999.99"
         @nlin,146 psay acudia[5] picture"@E 9,999,999.99"
         @nlin,159 psay acudia[6] picture"@E 9,999,999.99"
         ACUDIA:={0,0,0,0,0,0}
         nlin+=2
         loop
      endif
      @nlin,000 psay stod(tmp->dtdigit)
      @nlin,010 psay stod(tmp->emissao)
      @nlin,020 psay tmp->doc
      @nlin,032 psay tmp->serie
      @nlin,038 psay tmp->tipo
      @nlin,041 psay tmp->clifor
      vnome:=posicione("SA2",1,"  "+tmp->CLIFOR,"A2_NOME")
      IF empty(vnome)
         vnome:=posicione("SA1",1,"  "+tmp->CLIFOR,"A1_NOME")
      endif
      @nlin,050 psay left(vnome,40)
      @nlin,092 psay tmp->valbrut picture"@E 99,999,999.99"
      @nlin,107 psay tmp->valimp5 picture"@E 9,999,999.99"
      @nlin,120 psay tmp->valimp6 picture"@E 9,999,999.99"
      @nlin,133 psay tmp->valicm  picture"@E 9,999,999.99"
      @nlin,146 psay tmp->valipi  picture"@E 9,999,999.99"
      @nlin,159 psay tmp->difal   picture"@E 9,999,999.99"
      @nlin,175 psay tmp->cfop

	   acudia[1]+=tmp->valbrut
      acudia[2]+=tmp->valimp5
      acudia[3]+=tmp->valimp6
      acudia[4]+=tmp->valicm
      acudia[5]+=tmp->valipi
      acudia[6]+=tmp->difal

      acutot[1]+=tmp->valbrut
      acutot[2]+=tmp->valimp5
      acutot[3]+=tmp->valimp6
      acutot[4]+=tmp->valicm
      acutot[5]+=tmp->valipi
      acutot[6]+=tmp->difal

      tmpcfop:=TMP->cfop
      pos:=ascan(acfop,{|X|x[1]==tmpcfop})
      if pos==0
         aadd(acfop,{tmpcfop,0,0,0,0,0,0})
         pos:=ascan(acfop,{|X|x[1]==tmpcfop})
      endif   
      IF TMP->VALIMP5+TMP->VALIMP6>0
	      acfop[pos][2]+=tmp->valbrut
	   ENDIF   
      acfop[pos][3]+=tmp->valimp5
      acfop[pos][4]+=tmp->valimp6
      acfop[pos][5]+=tmp->valicm
      acfop[pos][6]+=tmp->valipi
      acfop[pos][7]+=tmp->difal
      
      //          1         2         3         4         5         6         7         8         9         0         1         2         3
      //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
      //Digitaçã  Emissão   Numero      Ser  Tp  Cli/For  Razão Social                              Vlr. Bruto     COFINS        PIS
      //88/88/88  88/88/88  1234567890  123   x  123456   1234567890123456789012345678901234567890  99,999,999.99  9,999,999.99  9,999,999.99
      nLin := nLin + 1
      dbSkip()
   EndDo
   If nLin > 58
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   @nlin,050 psay "TOTAL DO DIA"
   @nlin,092 psay acudia[1] picture"@E 99,999,999.99"
   @nlin,107 psay acudia[2] picture"@E 9,999,999.99"
   @nlin,120 psay acudia[3] picture"@E 9,999,999.99"
   @nlin,133 psay acudia[4] picture"@E 9,999,999.99"
   @nlin,146 psay acudia[5] picture"@E 9,999,999.99"
   @nlin,159 psay acudia[6] picture"@E 9,999,999.99"
   NLIN:=NLIN+1
   If nLin > 58
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   @nlin,050 psay "TOTAL DO RELATORIO"
   @nlin,092 psay acuTOT[1] picture"@E 99,999,999.99"
   @nlin,107 psay acuTOT[2] picture"@E 9,999,999.99"
   @nlin,120 psay acuTOT[3] picture"@E 9,999,999.99"
   @nlin,133 psay acuTOT[4] picture"@E 9,999,999.99"
   @nlin,146 psay acuTOT[5] picture"@E 9,999,999.99"
   @nlin,159 psay acuTOT[6] picture"@E 9,999,999.99"
   NLIN:=NLIN+2
   ASORT(ACFOP,,,{|X,Y| X[1]<Y[1]})
   FOR I:=1 TO LEN(ACFOP)
      If nLin > 58
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   	   nLin := 8
	   Endif
	   @nlin,050 psay ACFOP[I][1]
	   if i==1          
		   @nlin,092 psay replicate("-",85)
	   else
	   	@nlin,092 psay acfop[i][2] picture"@E 99,999,999.99"
		   @nlin,107 psay acfop[i][3] picture"@E 9,999,999.99"
   		@nlin,120 psay acfop[i][4] picture"@E 9,999,999.99"
	   	@nlin,133 psay acfop[i][5] picture"@E 9,999,999.99"
		   @nlin,146 psay acfop[i][6] picture"@E 9,999,999.99"
   		@nlin,159 psay acfop[i][7] picture"@E 9,999,999.99"
   	endif	
   	NLIN:=NLIN+1
   next	
   DBSELECTAREA("TMP")
   DBCLOSEAREA()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//***********************************************************************************
//***********************************************************************************
//***********************************************************************************
User Function ct2pdata
   //=====================================================//
   //NOMEAR: RL_PISCOF.PRW
   //NOMEFU: CT2PDATA
   //INICIO: 19/12/14
   //APL001: valores acumulados por data - vitor
   //CHM001: menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Relatorio valores acumulados por data/conta (CT2)-HTNUTRI"
   Local cDesc2         := ""
   Local cDesc3         := ""
   Local cPict          := ""
   Local titulo        := "Relatorio valores acumulados por data/conta (CT2)-HTNUTRI"
   Local nLin          := 80
   Local Cabec1        := "          Emissão        Debito             Credito            SubTotal"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd      := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "P"
   Private nomeprog     := "CT2PORDAT"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "CT2PORDAT "
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "CT2PORDAT"
   Private cString   := "CT2"
   Private aPerg   :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Do Dia .....?" , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","",0,"" })
   aAdd( aPerg , { "02", "Ate o Dia...?" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0,"" })
   aAdd( aPerg , { "03", "Da conta....?" , "mv_ch3", "C", 20 , 0 ,"MV_PAR03","G","","","",0,"CT1" })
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
         X1_PRESEL  WITH APERG[nn,12], X1_F3   WITH APERG[nn,13]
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
   RptStatus({|| Runct2dat(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function Runct2Dat(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cQuery:="SELECT CT2_DATA, "
   cQuery+=" SUM(CASE WHEN CT2_DEBITO='"+MV_PAR03+"' THEN CT2_VALOR ELSE 0 END) AS DEBITO,"
   cQuery+=" SUM(CASE WHEN CT2_CREDIT='"+MV_PAR03+"' THEN CT2_VALOR ELSE 0 END) AS CREDITO"
   cQuery+=" FROM CT2010"
   cQuery+=" WHERE D_E_L_E_T_=' '"
   cQuery+=" AND CT2_FILIAL='"+xFilial("CT2")+"'"
   cQuery+=" AND CT2_DATA>='"+dtos(MV_PAR01)+"' AND CT2_DATA<='"+DTOS(MV_PAR02)+"'"
   cQuery+=" GROUP BY CT2_DATA"
   cQuery+=" ORDER BY CT2_DATA"
   ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   VDEB:=0
   VCRE:=0
   SUBTOT:=0
   dbGoTop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
         @nlin,10 psay "Conta : "+mv_par03+"   de "+dtoc(mv_par01)+" ate "+dtoc(mv_par02)
         nLin := nLin + 1
      Endif
      @nlin,010 psay stod(tmp->CT2_DATA)
      @nlin,025 psay tmp->DEBITO  picture"@E 99,999,999.99"
      @nlin,045 psay tmp->CREDITO picture"@E 99,999,999.99"
      VDEB :=VDEB+TMP->DEBITO
      VCRE :=VCRE+TMP->CREDITO
      SUBTOT:=SUBTOT+TMP->CREDITO-TMP->DEBITO
      @nlin,065 psay SUBTOT       picture"@E 99,999,999.99"
      nLin := nLin + 1
      dbSkip()
   EndDo
   @nlin,010 psay "TOTAIS"
   @nlin,025 psay VDEB picture"@E 99,999,999.99"
   @nlin,045 psay VCRE picture"@E 99,999,999.99"
   DBSELECTAREA("TMP")
   DBCLOSEAREA()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//***********************************************************************************

//{IX} ================================================================================
//{IX} 000010 = User Function GTLFRE01
//{IX} 000053 = Static Function ReportDef()
//{IX} 000083 = Static Function PrintReport(oReport)
//{IX} 000142 = Static Fucntion LtoLS(pS)
//{IX} ================================================================================
#Include "TopConn.CH"
#Include "Protheus.CH"
#Include "TOTVS.CH"
User Function GTLFRE01
   // Leef Tecnologia - Paulo Machado - 04/12/18
   // Relatorio de Notas Fiscais x TES
   // Chamado 34317 - Dario
   // ------------------------------------------------
   Local oReport
   Local cQuery
   Private cPerg     := "GTLFRE01__"
   Private aPerg   :={}
   //               1          2                 3       4   5    6      7      8   9     0     1     2    3
   //..   Grupo    Ordem    Perguntas        Variavel  Tipo Tam Dec  Variavel   GSC DEF01 DEF02 DEF03 PRES F3
   aAdd( aPerg , { "01", "Da Filial.....?"  , "mv_ch1", "C",  6  , 0 ,"MV_PAR01","G",""   ,""   ,""   ,0   ,""})
   aAdd( aPerg , { "02", "Ate a Filial..?"  , "mv_ch2", "C",  6  , 0 ,"MV_PAR02","G",""   ,""   ,""   ,0   ,""})
   aAdd( aPerg , { "03", "Lista TES.....?"  , "mv_ch3", "C",  50 , 0 ,"MV_PAR03","G",""   ,""   ,""   ,0   ,""})
   aAdd( aPerg , { "04", "Cont.Lista TES?"  , "mv_ch4", "C",  50 , 0 ,"MV_PAR04","G",""   ,""   ,""   ,0   ,""})
   aAdd( aPerg , { "05", "Ano...........?"  , "mv_ch5", "N",  4  , 0 ,"MV_PAR05","G",""   ,""   ,""   ,0   ,""})
   aAdd( aPerg , { "06", "Mes...........?"  , "mv_ch6", "N",  2  , 0 ,"MV_PAR06","G",""   ,""   ,""   ,0   ,""})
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
   pergunte(cPerg,.T.)
   oReport := ReportDef()
   oReport:PrintDialog()
Return                                                   
//*******************************************************
Static Function ReportDef()
   Local oReport
   Local oSection
   Local oBreak
   Local aOrdem      := {}
   oReport := TReport():New(cPerg,"Relacao de NF x TES",cPerg,{|oReport| PrintReport(oReport)},"Relacao de NF x TES")
   oReport:SetLandscape()
   oReport:SetTotalInLine(.F.)
   oSection := TRSection():New(oReport,"Relaco de NF x TES",{},/*aOrdem*/)    
   TRCell():New(oSection,"FTFILIAL"  ,"","Filial" ,					,6)
   TRCell():New(oSection,"FTNFISCAL" ,"","Nota" ,					,9)
   TRCell():New(oSection,"FTSERIE"   ,"","Serie" ,					,3)
   TRCell():New(oSection,"FTCLIEFOR" ,"","Cod.Forn" ,				,8)
   TRCell():New(oSection,"A2NOME"    ,"","Razao Social" ,			,25)  // 
   TRCell():New(oSection,"A2CGC"     ,"","CNPJ" ,					,14)
   TRCell():New(oSection,"ANO"       ,"","Ano" ,      				,8)   
   TRCell():New(oSection,"A2EST"     ,"","UF" ,						,2)
   TRCell():New(oSection,"FTCFOP"    ,"","CFOP" ,					,5)
   TRCell():New(oSection,"FTPRODUTO" ,"","Cod.Prod." ,				,15)
   TRCell():New(oSection,"B1DESC"    ,"","Desc.Produto" ,        	,25)  //
   TRCell():New(oSection,"FTQUANT"   ,"","Qtde.","@E 999,999.999"	,12)
   TRCell():New(oSection,"FTVALCONT" ,"","Valor","@E 999,999.99" 	,12)
   TRCell():New(oSection,"FTALIQIRR" ,"","Aliq.IR.","@E 999.99"  	,7)
   TRCell():New(oSection,"FTCONTA"   ,"","Conta CTB" ,				,15)
   TRCell():New(oSection,"CT1DESC01" ,"","Nome Conta CTB" ,			,25)  //
   TRCell():New(oSection,"D1CC"      ,"","C.Custo" ,				,9)
   TRCell():New(oSection,"CTTDESC01" ,"","Nome C.Custo" ,			,25)  //
Return oReport
//*******************************************************
Static Function PrintReport(oReport)
   Local oSection := oReport:Section(1)
   Local cQuery
   // converte listas de TES em sentença SQL.
   listates:=LtoLS(alltrim(mv_par03)+alltrim(mv_par04))
   MvANOMES:=padl(mv_par05,4,'0')+padl(mv_par06,2,'0')
   cQuery:="SELECT FT_FILIAL AS FTFILIAL, FT_NFISCAL AS FTNFISCAL, FT_SERIE AS FTSERIE, FT_CLIEFOR AS FTCLIEFOR"
   cQuery+=",  SUBSTRING(FT_EMISSAO,1,4) AS ANO, SUBSTRING(FT_EMISSAO,5,2) AS MES, FT_CFOP AS FTCFOP"
   cQuery+=",  FT_PRODUTO AS FTPRODUTO, FT_QUANT AS FTQUANT, FT_VALCONT AS FTVALCONT, FT_ALIQIRR AS FTALIQIRR, FT_CONTA AS FTCONTA"
   cQuery+=",  LTRIM(RTRIM(B1_DESC)) AS B1DESC"
   cQuery+=",  A2_NOME AS A2NOME, A2_CGC AS A2CGC, A2_EST AS A2EST"
   cQuery+=",  LTRIM(RTRIM(CT1_DESC01)) AS CT1DESC01"
   cQuery+=",  LTRIM(RTRIM(CTT_DESC01)) AS CTTDESC01"
   cQuery+=",  D1_CC AS D1CC "
   cQuery+=" FROM SFT010"
   cQuery+=" INNER JOIN SA2010 A2 ON (A2_COD = FT_CLIEFOR AND A2_LOJA = FT_LOJA AND A2.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN SB1010 B1 ON (B1_COD = FT_PRODUTO AND B1.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN CT1010 CT ON (CT1_FILIAL = SUBSTRING(FT_FILIAL,1,2) AND CT1_CONTA = FT_CONTA AND CT.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN SD1010 D1 ON (D1_FILIAL = FT_FILIAL AND D1_FORNECE = FT_CLIEFOR AND D1_LOJA = FT_LOJA AND D1_EMISSAO = FT_EMISSAO"
   cQuery+="    AND D1_SERIE = FT_SERIE AND D1_DOC = FT_NFISCAL AND D1_ITEM = FT_ITEM AND D1.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN CTT010 CTT ON (CTT_FILIAL = SUBSTRING(FT_FILIAL,1,2) AND CTT_CUSTO = D1_CC AND CTT.D_E_L_E_T_=' ')"
   cQuery+=" WHERE FT_FILIAL>='"+mv_par01+"' AND FT_FILIAL<='" +MV_PAR02+"'"
   cQuery+="    AND FT_ENTRADA LIKE '"+mvanomes+"%'"
   cQuery+="    AND FT_OBSERV = ''"
   cQuery+="    AND FT_TES IN "+listates
   cQuery+="    AND SFT010.D_E_L_E_T_ = ''"
   cQuery+=" ORDER BY FT_FILIAL, FT_SERIE, FT_NFISCAL"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'T01', .t., .t. )
   //memowrite('c:\temp\sql.sql', cQuery)
   oSection:Init()
   DO While !oReport:Cancel() .And. !T01->(EOF())
      oReport:IncMeter()
      If oReport:Cancel()
         Exit
      EndIf                                                     
      oSection:Cell("FTFILIAL"  ):SetBlock( { || T01->FTFILIAL})
      oSection:Cell("FTNFISCAL" ):SetBlock( { || T01->FTNFISCAL})
      oSection:Cell("FTSERIE"   ):SetBlock( { || T01->FTSERIE})
      oSection:Cell("FTCLIEFOR" ):SetBlock( { || T01->FTCLIEFOR})
      oSection:Cell("A2NOME"    ):SetBlock( { || T01->A2NOME})
      oSection:Cell("A2CGC"     ):SetBlock( { || T01->A2CGC})
      oSection:Cell("ANO"       ):SetBlock( { || T01->ANO+" "+T01->MES})        
      oSection:Cell("A2EST"     ):SetBlock( { || T01->A2EST})
      oSection:Cell("FTCFOP"    ):SetBlock( { || T01->FTCFOP})
      oSection:Cell("FTPRODUTO" ):SetBlock( { || T01->FTPRODUTO})
      oSection:Cell("B1DESC"    ):SetBlock( { || T01->B1DESC})
      oSection:Cell("FTQUANT"   ):SetBlock( { || T01->FTQUANT})
      oSection:Cell("FTVALCONT" ):SetBlock( { || T01->FTVALCONT})
      oSection:Cell("FTALIQIRR" ):SetBlock( { || T01->FTALIQIRR})
      oSection:Cell("FTCONTA"   ):SetBlock( { || T01->FTCONTA})
      oSection:Cell("CT1DESC01" ):SetBlock( { || T01->CT1DESC01})
      oSection:Cell("D1CC"      ):SetBlock( { || T01->D1CC})
      oSection:Cell("CTTDESC01" ):SetBlock( { || T01->CTTDESC01})
      oSection:PrintLine()
      dbselectarea("T01")
      dbSkip()
   ENDDO
   oSection:PrintLine()  
   dbselectarea("T01")
   DbCloseArea()
   oSection:Finish()
Return
//*******************************************************
Static Function LtoLS(pS)
   Local sRet:=""
   Local tStr:=""
   Local i, x
   // extrai os algarismos
   For i:=1 to len(Ps)
      x:=substr(ps,i,1)
      if x$"0123456789"
         tstr:=tstr+x
      endif
   Next
   // separa em grupos de 3
   i:=1
   do while i<len(tstr)
      x:=substr(tstr,i,3)
      if !empty(x)
         if empty(sret)
            sret:="'"+x+"'"
         else
            sret:=sret+",'"+x+"'"
         endif
      endif
      i:=i+3
   enddo
   if !empty(sRet)
      sRet:="("+sRet+")"
   endif
return sRet
//*******************************************************

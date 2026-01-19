#INCLUDE "PROTHEUS.CH"
#include "TOPCONN.CH"

//************************************************
User Function LF57068 
   // machado - leef - 17/11/21
   // chamado 57068
   // relata data de faturamento solicitada x data de emissao da NF
   Local oReport
   local nn
   Private cPerg:= "LF57068   "
   Private aPerg:={}
   //              1      2                3         4     5        6        7           8    9        0          1       2       3
   //..   Grupo    Ordem, Pergunt          , Variavl , Tipo, Tamanho, Decimal, Var01     , GSC, F3      ,valid    , presel, def01 , def02   .....
   aAdd( aPerg , { "01",  "Dt.Entrega De " , "mv_ch1", "D" ,  8     , 0      ," MV_PAR01", "G", ""      ,""       , 0     , ""    , ""      })
   aAdd( aPerg , { "02",  "Dt.Entrega Ate" , "mv_ch2", "D" ,  8     , 0      ," MV_PAR02", "G", ""      ,""       , 0     , ""    , ""      })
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
   If !Pergunte(cPerg,.T.,"Notas x Dt.Entrega")
      Return
   Endif
   If FindFunction("TRepInUse") .And. TRepInUse()
	  oReport := ReportDef()
	  oReport:PrintDialog()
      dbselectarea("DADOS")
      dbclosearea()
   EndIf
Return
//************************************************
static function ReportDef
   local oReport
   local cPerg := "LF57068"
   local wsheet:= "LF57068"
   local cTable:= "Notas x Dt.Entrega"
   //
   oReport := TReport():New(wsheet     ,cTable    ,cPerg     ,{|oReport| PrintReport(oReport)},                ,.F.           ,              , .F.            ,              , .F.            ,               , 3)
   //         TReport():New( <cReport> , <cTitle> , <uParam> , <bAction>                      , <cDescription> , <lLandscape> , <uTotalText> , <lTotalInLine> , <cPageTText> , <lPageTInLine> , <lTPageBreak> , <nColSpace> )
   oSection := TRSection():New(oReport,'Balanceamento de Produção')
   TRCell():New(oSection, "FORNECE" , "DADOS", "Fornecedor"  , /*Picture*/ , 120, /*lPixel*/, /*{|| code-block de impressao }*/)
   TRCell():New(oSection, "PEDCOMP" , "DADOS", "Pedido"      , /*Picture*/ , 032, /*lPixel*/, /*{|| code-block de impressao }*/)
   TRCell():New(oSection, "DTENTRE" , "DADOS", "Dt.Entrega"  , /*Picture*/ , 032, /*lPixel*/, /*{|| code-block de impressao }*/)
   TRCell():New(oSection, "NOTAFIS" , "DADOS", "Nota Fiscal" , /*Picture*/ , 032, /*lPixel*/, /*{|| code-block de impressao }*/)
   TRCell():New(oSection, "EMINOTA" , "DADOS", "Dt.Em.NotaF" , /*Picture*/ , 032, /*lPixel*/, /*{|| code-block de impressao }*/)
return (oreport)
//************************************************
static function PrintReport(oReport)
   local qry   := ""
   local filSD1:= xFilial("SD1")
   local filsc7:= xFilial("SC7")
   local filsa2:= xFilial("SA2")
   Local oSection1 := oReport:Section(1)
   oSection1:Init()
   oSection1:SetHeaderSection(.T.)
   qry:="SELECT DISTINCT CONCAT(C7_FORNECE,'-',C7_LOJA,' ', A2_NOME) AS FORNECE, C7_NUM AS PEDCOMP, CAST(C7_DATPRF AS DATETIME) AS DTENTRE, CONCAT(D1_DOC,' / ', D1_SERIE) AS NOTAFIS, CAST(D1_EMISSAO AS DATETIME) AS EMINOTA"
   qry+=" , C7_DATPRF, D1_DOC"
   qry+=" FROM "+retsqlname("SC7")+" C7"
   qry+=" INNER JOIN "+retsqlname("SD1")+" D1 ON (D1_FILIAL='"+filsd1+"' AND D1_PEDIDO=C7_NUM AND D1_FORNECE=C7_FORNECE AND D1_LOJA=C7_LOJA AND D1.D_E_L_E_T_=' ')"
   qry+=" INNER JOIN "+retsqlname("SA2")+" A2 ON (A2_FILIAL='"+filsa2+"' AND C7_FORNECE=A2_COD AND C7_LOJA=A2_LOJA AND A2.D_E_L_E_T_=' ')"
   qry+=" WHERE C7_FILIAL='"+filsc7+"' AND C7.D_E_L_E_T_=' '"
   qry+=" AND C7_DATPRF>='"+dtos(mv_par01)+"' AND C7_DATPRF<='"+dtos(mv_par02)+"'"
   qry+=" ORDER BY C7_DATPRF, D1_DOC"
   //memowrite("c:\temp\qry.txt", qry)
   TCQUERY qry new alias DADOS
   DbSelectArea('DADOS')
   dbGoTop()
   oReport:SetMeter(DADOS->(RecCount()))
   do While !eof()
	  If oReport:Cancel()
		Exit
	  EndIf
 	  oReport:IncMeter()
 	  oSection1:Cell("FORNECE"):SetValue(DADOS->FORNECE)
      oSection1:Cell("PEDCOMP"):SetValue(DADOS->PEDCOMP)
      oSection1:Cell("DTENTRE"):SetValue(DADOS->DTENTRE)
      oSection1:Cell("NOTAFIS"):SetValue(DADOS->NOTAFIS)
      oSection1:Cell("EMINOTA"):SetValue(DADOS->EMINOTA)
      oSection1:PrintLine()
 	  dbSelectArea("DADOS")
	dbSkip()
	EndDo
	oSection1:Finish()
return
//**************************************************


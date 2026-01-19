//{HT} ================================================================================
//{HT} 000015 = User Function HELF550()
//{HT} 000099 = Static Function ValidPerg()
//{HT} 000154 = static function CabCliProDup
//{HT} 000215 = static function quantids(ptitulo, pvetor, pdesc)
//{HT} 000286 = Static Function RelFat()
//{HT} 000733 = static function fatitem
//{HT} 000749 = static function fatresumo
//{HT} 000840 = User Function PrdCfop
//{HT} 000928 = static Function PrdCfop1
//{HT} 001181 = User Function PrdCf_E
//{HT} 001291 = static Function PrdCf_E1
//{HT} ================================================================================
#Include "PROTHEUS.CH"
User Function HELF550()
   //=====================================================//
   //NOMEAR: HELF550.PRW
   //NOMEFU: HELF550()
   //INICIO: 08/07/09
   //APL001: Relacao de NF, Produtos e Duplicatas
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001: 15/07/2016 - machado = mudei toda logica
   //=====================================================//
   Private aLinha       := {}
   Private cDesc1       := "Emitir Relacao de NF, Produtos e Duplicatas"
   Private cDesc2       := ""
   Private cDesc3       := ""
   Private cPict        := ""
   Private titulo       := "Relacao de NF, Produtos e Duplicatas"
   Private Imprime      := .T.
   Private aOrd    := {}
   Private nLin         := 80
   Private Li           := 80
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "HELF550"
   Private nTipo        := 18
   Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 }
   Private nLastKey     := 0
   Private cPerg        := "HELF550N"
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private M_Pag        := 01
   Private wnrel        := "HELF550"
   Private cString      := "SF2"
   Private Cabec1       := ""
   Private Cabec2       := ""
   PRIVATE ARQLISTA  :=""
   PRIVATE LISTAPROD  :={"ESTE RELATORIO INCLUI APENAS OS SEGUINTES PRODUTOS","--------------------------------------------------"}
   DbSelectArea(cString)
   ValidPerg()
   If !Pergunte(cPerg,.t.)
      Return
   EndIf
   if MV_PAR19==2
      TAMANHO:="G"
   ENDIF
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   EndIf
   MV_PAR05:=ALLTRIM(MV_PAR05)
   IF !EMPTY(MV_PAR05)
      arqlista:=alltrim(mv_par05)
      if !file(arqlista)
         alert("Arquivo de lista não localizado !")
         alert(arqlista)
         return
      endif
      arqlista:=memoread(arqlista)
      for i:=1 to mlcount(arqlista)
         AADD(LISTAPROD,memoline(arqlista,7,i))
      next
      MsgAlert("Seräo incluidas apenas as NF que contenham o produto "+;
      "mas os valores considerados seräo da nota como um todo "+;
      "e näo do produto individualizado !")
   endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   DbSelectArea("SF2")
   DbSetOrder(1)
   //RptStatus({|| FImpre() },"Imprimindo.. ","Aguarde.." )  // relatorio velho Denis 2009
   RptStatus({|| RelFat() },"Imprimindo.. ","Aguarde.." )  // relatorio novo machado 15/07/2016
   If aReturn[5] == 1
      ourspool(wnrel)
   Endif
   MS_FLUSH()
Return
//*****************************************************************
Static Function ValidPerg()
   //=====================================================//
   //NOMEAR: HELF550.PRW
   //NOMEFU: VALIDPERG()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nn
   Local aPerg :={}
   //..    Grupo    Ordem Perguntas             Variavel  Tipo Tam Dec Variavel  GSC  F3       Def01       Def02          Def03             Def04          Def05    Valid
   //..             1     2                     3         4    5   6   7          8   9        10          11             12                13             14      15   16    17
   aAdd( aPerg , { "01", "Data Emissao DE..?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "02", "Data Emissao ATE.?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "03", "CFOP ............?", "mv_ch3", "C",  5 , 0 ,"MV_PAR03","G" ,"13"  , "       "  ,"    "    ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "04", "Cliente..........?", "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,"CLI" , "       "  ,"          " ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "05", "Local da lista de Produtos?", "mv_ch5", "C",  99, 0 ,"MV_PAR05","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , "fDir()"  ,""   ,""   })
   aAdd( aPerg , { "06", "Representante....?", "mv_ch6", "C",  6 , 0 ,"MV_PAR06","G" ,"SA3" , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "07", "Transportador....?", "mv_ch7", "C",  6 , 0 ,"MV_PAR07","G" ,"SA4" , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "08", "Estado/BR/EX.....?", "mv_ch8", "C",  2 , 0 ,"MV_PAR08","G" ,"12"  , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "09", "Cidade...........?", "mv_ch9", "C",  20, 0 ,"MV_PAR09","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "10", ".................?", "mv_cha", "C",  1 , 0 ,"MV_PAR10","G" ,""    , ""      ,""     ,""      ,""        ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "11", "Valores..........?", "mv_chb", "N",  1 , 0 ,"MV_PAR11","C" ,""    , "Liquidos" ,"Brutos"    ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "12", "Lista Notas......?", "mv_chc", "N",  1 , 0 ,"MV_PAR12","C" ,""    , "Com Duplic","Sem Duplic" ,"Todas"       ,""            ," "  , " "   ,""   ,""   })
   //
   aAdd( aPerg , { "13", "Vencimento de....?", "mv_chd", "D",  8 , 0 ,"MV_PAR13","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "14", "Vencimento Ate...?", "mv_che", "D",  8 , 0 ,"MV_PAR14","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "15", "Pagamento  de....?", "mv_chf", "D",  8 , 0 ,"MV_PAR15","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "16", "Pagamento  Ate...?", "mv_chg", "D",  8 , 0 ,"MV_PAR16","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "17", "Inclui Devolucoes?", "mv_chh", "N",  1 , 0 ,"MV_PAR17","C" ,""    , "Sim"      ,"Nao"       ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "18", "Imprime Itens....?", "mv_chi", "N",  1 , 0 ,"MV_PAR18","C" ,""    , "Sim"      ,"Nao"       ,"            "  ,""            ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "19", "Finalidade.......?", "mv_chj", "N",  1 , 0 ,"MV_PAR19","C" ,""    , "Comercial","Contabil"    ,"            "  ,""          ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "20", "Tipo.............?", "mv_chk", "N",  1 , 0 ,"MV_PAR20","C" ,""    , "Completo" ,"Exceto CTE/Y",""               ,""        ," "  , " "   ,""   ,""   })
   aAdd( aPerg , { "21", "Quanto ao Frete..?", "mv_chl", "N",  1 , 0 ,"MV_PAR21","C" ,""    , "Todos   " ,"C I F       ","F O B"          ,""  ," "  , " "   ,""   ,""   })
   
   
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
//**********************************************************
static function CabCliProDup
   //=====================================================//
   //NOMEAR: HELF550.PRW
   //NOMEFU: CABCLIPRODUP
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   if alltrim(mv_par04)<>''
      VCODFORN:=POSICIONE("SA1",1,xfilial("SA1")+Mv_Par04,"A1_FORNECE")
   endif
   //          1         2         3         4         5         6         7         8         9         0         1         2         3
   //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
   // [DOCUMENTOS DE SAIDA COMPLETO (EXCETO Z)]           [Somente com Fin]                          [Emissao de: 88/88/88 Ate: 88/88/88]
   // [Devoluções: Não Inclui]               [Lista de intens incluidos: (VER NO FINAL)]             [Valores: Merc-Frete] [CFOP.: TODAS]
   // [Vencim De: 88/88/88 Ate: 88/88/88]    [Pagmto De: 88/88/88 Ate 88/88/88]
   // [Cliente:  F:S00123]                   [Representante: 1234567] [Transportador: 1234567]   [Estado: RS]   [Cidade: 123456789012345]
   @LI,001 PSAY if(mv_par20==1,"[DOCUMENTOS DE SAIDA COMPLETO (EXCETO Z)]", "[DOCUMENTOS DE SAIDA EXCETO SERIES 0, Y e Z]")
   @li,053 psay "["+if(mv_par12==1,"Somente Com Fin",if(mv_par12==2,"Somente Sem Fin","Com e Sem Fin"))+"]"
   @LI,096 PSAY "[Emissao De: " + DTOC(MV_PAR01)+" Ate: "+ DTOC(MV_PAR02)+"]"
   li+=1
   @Li,001 psay "[Devolucoes: " +if(mv_par17=1,"Inclui","Não Inclui")+"]"
   @li,040 psay "[Lista de Itens Incluidos: "+IF(EMPTY(MV_PAR10), "TODOS","(VER NO FINAL)")+"]"
   @li,096 psay "[Valores: "+ IF(MV_PAR11==1,"Merc-Frete","Brutos")+"]"
   @li,118 psay "[CFOP: "+ IF(EMPTY(MV_PAR03),"TODAS",MV_PAR03)+"]"
   li+=1
   @li,001 psay "[Vencim De: " + DTOC(MV_PAR13)+" Ate: "+ DTOC(MV_PAR14)+"]"
   @li,040 psay "[Pagmto De: " + DTOC(MV_PAR15)+" Ate: "+ DTOC(MV_PAR16)+"]"
   @li,096 psay "[Estado.: " + IF(EMPTY(MV_PAR08),"TODOS",MV_PAR08)+"]"
   li+=1
   @li,001 psay "[Cliente: " + IF(EMPTY(MV_PAR04),"TODOS",MV_PAR04+" F:"+vCodForn)+"]"
   @li,040 psay "[Representante: " + IF(EMPTY(MV_PAR06),"TODOS",MV_PAR06)+"]"
   @li,065 psay "[Transportador: " + IF(EMPTY(MV_PAR07),"TODOS",MV_PAR07)+"]"
   @li,092 psay "[Cidade..: "   + IF(EMPTY(MV_PAR09),"TODAS",MV_PAR09)+"]"
   Li+=1                                    
   sTpFrete:="[Frete: "
   IF MV_PAR21==1
     stpfrete+="TODOS"
   elseif mv_par21==2
     stpfrete+="C I F"
	elseif mv_par21==3
     stpfrete+="F O B"
	elseif mv_par21==4
     stpfrete+="OUTROS"
   ENDIF
   STPFRETE+="]"  
   @li,001 psay  STPFRETE
   Li+=1
   //============================================================================
   @ Li,00 PSay Replicate("=",132)
   Li += 1
   @ Li, 001 PSay "Nota"
   @ Li, 011 PSay "Destinatario"
   @ Li ,052 PSay "Valor NF"
   @ Li ,067 PSay "ICM NF"
   @ Li ,081 PSay "Emissao"
   li+=1
   @ Li, 001 PSay "CodProd"
   @ Li, 010 PSay "Descricao"
   @ Li ,042 PSay "Quantid"
   @ Li ,057 PSay "VlrUnit"
   @ Li ,070 PSay "VlrTotal"
   @ Li ,087 PSay "Peso Tot"
   @ Li ,100 PSay "CFOP"
   @ Li ,107 PSay "TES"
   @ Li ,112 PSay "LOTE"
   Li += 1
   @ Li,00 PSay Replicate("-",132)
   Li += 1
return
//**********************************************************
static function quantids(ptitulo, pvetor, pdesc)
   local np3:=np4:=np5:=np6:=np7:=np8:=np9:=np10:=0
   if len(pvetor)>0
      If Li > 54
         Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
         cabcliprodup()
      EndIf
      Li += 2
      @ Li, 005 PSay "Produto"
      @ Li, 020 PSay "Descricao"
      @ Li, 079 PSay "Quantidade"
      @ Li, 094 PSay "Vlr Total"
      @ Li, 109 PSay "Peso Total"
      @ Li, 122 PSay "Frete"
      Li += 1
      @Li,05 PSAY padr(ptitulo,70,"-")+">"
      For nI := 1 To Len( pvetor  )
         np3+=pvetor[nI,3]
         np4+=pvetor[nI,4]
         np5+=pvetor[nI,5]
         np10+=pvetor[nI,10]
         if mv_par19==2
            np6+=pvetor[nI,6]
            np7+=pvetor[nI,7]
            np8+=pvetor[nI,8]
            np9+=pvetor[nI,9]
         endif
      next
      @ Li, 079 PSay np3    Picture "@E 999,999,999.99"
      @ Li, 094 PSay np4    Picture "@E 999,999,999.99"
      @ Li, 108 PSay np5    Picture "@E 999,999,999.99"
      if mv_par19==2
         @ Li, 132 PSay np6    Picture "@E 999,999,999.99"
         @ Li, 148 PSay np7    Picture "@E 999,999,999.99"
         @ Li, 164 PSay np8    Picture "@E 999,999,999.99"
         @ Li, 180 PSay np9    Picture "@E 999,999,999.99"
      else
         @ Li, 122 PSay np10    Picture "@E 999,999.99"
      endif
      aSort( pvetor ,,,{ |X,Y| X[2] < Y[2] } )
      //----------------------------------------
      For nI := 1 To Len( pvetor )
         IF pvetor[nI,3]<>0
            if empty(pdesc)
               cDescProd:=Left(pvetor[nI,2],60)
            else
               cDescProd:= Posicione("SZ4",1,xfilial("SZ4") + pvetor[nI,1] ,"Z4_DESCGRP" )
            endif
            Li += 1
            If Li > 60
               Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
               cabCliProDup()
            EndIf
            @ Li, 005 PSay pvetor[nI,1]
            @ Li, 020 PSay cDescProd
            @ Li, 079 PSay pvetor[nI,3]    Picture "@E 999,999,999.99"
            @ Li, 094 PSay pvetor[nI,4]    Picture "@E 999,999,999.99"
            @ Li, 108 PSay pvetor[nI,5]    Picture "@E 999,999,999.99"
            if mv_par19==2
               @ Li, 132 PSay pvetor[nI,6]    Picture "@E 999,999,999.99"  // icms
               @ Li, 148 PSay pvetor[nI,7]    Picture "@E 999,999,999.99"  // pis
               @ Li, 164 PSay pvetor[nI,8]    Picture "@E 999,999,999.99"  // cofins
               @ Li, 180 PSay pvetor[nI,9]    Picture "@E 999,999,999.99"  // ipi
            else
               @ Li, 122 PSay pvetor[nI,10]    Picture "@E 999,999,999.99"  // frete
            endif
         ENDIF
      Next
   endif
return
//***************************************************************
Static Function RelFat()
   //=====================================================//
   //NOMEAR: RL_NFPRODUP.PRW
   //NOMEFU: RELFAT()
   //INICIO: 14/07/2016 - MACHADO
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private aProd    := {}
   Private aProdr   := {}
   Private aPrdEx   := {}
   Private aPrdBr   := {}
   Private nRegTW1  := 0
   Private ttt:={ {""               ,"Quantidade" ,"Valor Bruto" ,"Frt Inc" ,"Frt Dest" ,"Valor Liquido" ,"ICM","IPI"},;
   {"Vendas.......:" ,0     ,0     ,0    ,0    ,0      ,0  ,0},;
   {"Remessas.....:" ,0     ,0     ,0    ,0    ,0      ,0  ,0},;
   {"(-)Devoluções:" ,0     ,0     ,0    ,0    ,0      ,0  ,0},;
   {"Total........:" ,0     ,0     ,0    ,0    ,0      ,0  ,0},;
   {""               ,""    ,""    ,""   ,""   ,""     ,"" ,""},;
   {""               ,"Pagas"   ,"A Receber" ,"Total"  ,"Devolução","Valor Liquido" ,"" ,""},;
   {"Duplicatas...:" ,0     ,0     ,0    ,0    ,0      ,"" ,""} }
   Private vCodForn:=""
   // ==============================COLETA NOTAS DE ENTRADA DE DEVOLUCAO
   cQuery := "SELECT D2_CLIENTE, D2_DOC, D2_SERIE, D2_CF, D2_COD, D2_QUANT "
   cQuery += " ,D1_COD, D1_DOC, D1_SERIE, D1_CF, D1_QUANT, D1_VUNIT, D1_TOTAL, (D1_QUANT*B1_PESO) AS PTOTAL, D1_TES, D1_NFORI, D1_SERIORI, D1_FILIAL"
   cQuery += " ,A1_NOME, A1_EST"
   cQuery += " ,B1_ESPECIF, B1_FAMILI, B1_GRUP"
   cQuery += " ,F1_VALMERC, F1_VALICM, F1_DTDIGIT"
   cQuery += " FROM SD2010 D2 "
   cQuery += " INNER JOIN SD1010 D1 ON (D2_FILIAL=D1_FILIAL AND D2_DOC=D1_NFORI AND D2_SERIE=D1_SERIORI AND D2_COD=D1_COD AND D1.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SF4010 F4 ON (D2_FILIAL=F4_FILIAL AND D2_TES=F4_CODIGO AND F4.D_E_L_E_T_=' ' AND F4_DUPLIC='S')"
   cQuery += " INNER JOIN SA1010 A1 ON (D2_CLIENTE=A1_COD AND A1.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SB1010 B1 ON (D2_FILIAL=B1_FILIAL AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SF1010 F1 ON (D1_DOC=F1_DOC AND D1_SERIE=F1_SERIE AND D1_FORNECE=F1_FORNECE AND F1.D_E_L_E_T_=' ')"
   cQuery += " WHERE D2.D_E_L_E_T_=' '"
   cQuery += " AND D2_FILIAL='"+xFilial("SD2")+"'"
   cQuery += " AND D2_EMISSAO>='"+DtoS(Mv_Par01)+"'"
   cQuery += " AND D2_EMISSAO<='"+DtoS(Mv_Par02)+"'"
   cQuery += " AND D2_SERIE='4'"
   if alltrim(mv_par04)<>''
      // se informado cliente, retorna somente as devoluções dele
      cQuery += "  AND (D2_CLIENTE = '" + Mv_Par04+ "' OR D2_CLIENTE='"+VCODFORN+"')"
   endif
   IF MV_PAR08<>''
      if mv_par08=='EX'
         cQuery += "  AND A1_EST='EX'"
      ELSEif mv_par08=='BR'
         cQuery += "  AND A1_EST<>'EX'"
      ELSE
         cQuery += "  AND A1_EST='"+MV_PAR08+"'"
      ENDIF
   ENDIF
   If MV_PAR12 == 1 //Faturados
      cQuery += "  AND F4_DUPLIC='S' "
   Elseif MV_PAR12 == 2 //Nao Faturados
      cQuery += "  AND F4_DUPLIC<>'S'"
   ENDIF
   cQuery += " ORDER BY D1_DTDIGIT, D1_DOC, D1_SERIE"
   //Memowrite("c:\temp\sql_RELFATDEV.txt",cQuery)
   //alert("gravei SQL DEVOL")
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TWD" )
   DBGOTOP()
   // ==============================COLETA NOTAS DE SAIDA
   cQuery := "SELECT D2_FILIAL, D2_DOC, D2_SERIE, D2_CLIENTE, D2_PEDIDO, D2_COD, D2_EMISSAO, D2_TOTAL, D2_VALFRE, D2_SEGURO"
   cQuery += " ,D2_VALIMP5, D2_VALIMP6, D2_VALICM, D2_QUANT, D2_PRCVEN, D2_VALIPI, D2_CF, D2_TES, D2_LOTECTL, D2_DESPESA"
   cQuery += " ,A1_NOME, A1_EST, B1_ESPECIF, B1_PESO, B1_FAMILI, B1_GRUP, F4_DUPLIC, F4_ESTOQUE"
   cQuery += " ,F2_VALBRUT, F2_VALICM, F2_EMISSAO, F2_FRTINC, F2_FRETE, F2_DESPESA, F2_SEGURO"
   cQuery += " FROM SD2010 D2"
   cQuery += " INNER JOIN SF2010 F2 ON ( F2_FILIAL=D2_FILIAL AND F2_DOC=D2_DOC AND F2_SERIE=D2_SERIE AND F2_CLIENTE=D2_CLIENTE AND F2.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SA1010 A1 ON ( A1_FILIAL='" + xFilial("SA1")+ "' AND A1_COD=D2_CLIENTE AND A1.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SF4010 F4 ON ( D2_FILIAL=F4_FILIAL AND D2_TES=F4_CODIGO AND F4.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SB1010 B1 ON ( D2_FILIAL=B1_FILIAL AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
   cQuery += " WHERE D2_FILIAL = '" + xFilial("SD2") + "'"
   cQuery += "  AND D2_EMISSAO >= '" + DtoS(Mv_Par01) + "'"
   cQuery += "  AND D2_EMISSAO <= '" + DtoS(Mv_Par02) + "'"
   cQuery += "  AND D2_SERIE<>'Z  '"
//   cQuery += "  AND D2_TIPO='N'"      // MACHADO 22/08/17
   cQuery += "  AND D2_CF NOT IN ('5201','6201')" // PAULO 03/05/17
   if mv_par20==2  // Exceto CTE/Y
      cQuery += "  AND D2_SERIE<>'Y  '"
      cQuery += "  AND D2_SERIE<>'0  '"
   endif
   if alltrim(mv_par03)<>''
      cQuery += "  AND D2_CF = '" + Mv_Par03+ "'"
   endif
   if alltrim(mv_par04)<>''
      cQuery += "  AND D2_CLIENTE = '" + Mv_Par04+ "'"
   endif
   if alltrim(mv_par06)<>''
      cQuery += "  AND F2_VEND1   = '" + Mv_Par06+ "'"
   endif
   if alltrim(mv_par07)<>''
      cQuery += "  AND F2_TRANSP  = '" + Mv_Par07+ "'"
   endif
   if alltrim(mv_par08)<>''
      if alltrim(mv_par08)=='BR'
         cQuery += "  AND A1_EST     <>'EX'"
      else
         cQuery += "  AND A1_EST     = '" + Mv_Par08+ "'"
      endif
   endif
   if alltrim(mv_par09)<>''
      cQuery += "  AND A1_MUN     = '" + Mv_Par09+ "'"
   endif
   If MV_PAR12 == 1 //Faturados
      cQuery += "  AND F4_DUPLIC='S'"
   Elseif MV_PAR12 == 2 //Nao Faturados
      cQuery += "  AND F4_DUPLIC<>'S'"
   ENDIF     
   if MV_PAR21==2  // CIF
	   cQuery += "  AND F2_TPFRETE='C'"
   ELSEIF MV_PAR21==3  // FOB E OUTROS
	   cQuery += "  AND F2_TPFRETE<>'C'"
   ENDIF
   cQuery += "  AND D2.D_E_L_E_T_=' '"
   cQuery += " ORDER BY D2_FILIAL, D2_DOC, D2_SERIE "
   cQuery := ChangeQuery(cQuery)
   //Memowrite("c:\temp\RELFATSAI.txt",cQuery)
   //alert("gravei SQL SAIDAS")
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1" )
   Count To nTotReg
   ProcRegua( nTotReg )
   DbGotop()
   aMEx:={}
   aMBr:={}
   While !Eof("TW1")
      IncProc("Imprimindo " )
      If Li > 60
         Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
         CabCliProDup()
      EndIf
      cDocNF    := TW1->D2_DOC
      cSerie    := TW1->D2_SERIE
      cCliente  := TW1->D2_CLIENTE
      cLoja     := '01'
      cEx     := (TW1->A1_EST=="EX")
      notaincluida:=.f. // caso !empty(mv_par5) indica se a nota contemo item pesquisado
      finVENOK  :=.F. // se pagamentos e vencimentos no intervalo especificado
      FINPAGOK  :=.F.
      lPri    := .t.
      cNum      := cCliente + cLoja + cSerie + cDocNF
      DbSelectArea("TW1")
      // pré filtra pelos vencimentos e pagamentos
      DbSelectArea("SE1")
      DbSetOrder(2)
      DbSeek(xFilial("SE1") + cNum )
      temfin:=.f.
      if !found()
         // como nao tem financeiro, considera que esteja ok.
         FINVENOK:=.T.
         FINPAGOK:=.T.
      else
         While !Eof("SE1") .And. SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_Prefixo + SE1->E1_Num == cNum
            temfin:=.t.
            If SE1->E1_TIPO == "NF "  .or. se1->e1_tipo=="NFF"
               if se1->e1_VENCTO>=MV_PAR13 .AND. SE1->E1_VENCTO<=MV_PAR14
                  FINVENOK:=.T.
               ENDIF
               if se1->e1_BAIXA>=MV_PAR15 .AND. SE1->E1_BAIXA<=MV_PAR16
                  FINPAGOK:=.T.
               ENDIF
            EndIf
            IF FINVENOK .AND. FINPAGOK
               EXIT
            ENDIF
            DbSkip()
         EndDo
      endif
      DbSelectArea("TW1")
      // percorre os itens
      LPRI:=.T.
      While !Eof("TW1") .And. cDocNF == TW1->D2_DOC .And. cSerie == TW1->D2_SERIE .And. cCliente == TW1->D2_CLIENTE
         IF FINVENOK .AND. FINPAGOK
            if !EMPTY(mv_par05)
               IF ASCAN(LISTAPROD,ALLTRIM(TW1->D2_COD))==0
                  DBSelectArea("TW1")
                  DBSkip()
                  loop
               endif
            endif
            IF !EMPTY(TW1->D2_PEDIDO) .and. TW1->d2_filial>'60'
               // nas fazendas, usa a observacao do pedido como descritivo do item vendido.
               // para jonathan - machado 18/01/13
               dbselectarea("SC5")
               dbsetorder(1)  //  filial+num
               dbseek(TW1->d2_filial+TW1->d2_pedido)
               if !empty(sc5->c5_obs)
                  cDescProd  := LEFT('*'+alltrim(sc5->c5_obs),33)
               endif
            endif
            If lPri
               lPri    := .f.
               @ Li, 001 PSay TW1->D2_DOC
               @ Li, 011 PSay Left( TW1->A1_Nome , 40 )
               @ Li ,052 PSay TW1->F2_VALBRUT                 Picture "@E 999,999,999.99"
               @ Li ,067 PSay TW1->F2_VALICM                  Picture "@E 9,999,999.99"
               @ Li ,081 PSay stod(TW1->D2_Emissao)
               @ Li ,095 Psay "Frete+Outros: " +transform(TW1->F2_FRTINC+TW1->F2_FRETE+TW1->F2_SEGURO+TW1->F2_DESPESA ,"@E 999,999.99")
               Li += 1      
            EndIf
            If Li > 58
               Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
               cabcliprodup()
            EndIf
            cDescProd := LEFT(TW1->B1_ESPECIF,30)
            nPeso    := TW1->B1_PESO
            notaincluida:=.t.
            nValItem   := TW1->D2_Total+TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_VALIPI
            movest:=(TW1->F4_ESTOQUE=="S")
            movfin:=(TW1->F4_DUPLIC=="S")
            if mv_par18==1
               FATITEM()
            endif
            FATRESUMO()
         ENDIF
         DbSelectArea("TW1")
         DbSkip()
      EndDo
      if notaincluida .and. MV_PAR12<>2  //Faturados ou todos
         aTit       := {}
         cNum       := cCliente + cLoja + cSerie + cDocNF
         lPriTit    := .t.
         DbSelectArea("SE1")
         DbSetOrder(2)
         DbSeek(xFilial("SE1") + cNum )
         temfin:=.f.
         While !Eof("SE1") .And. SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_Prefixo + SE1->E1_Num == cNum
            If SE1->E1_TIPO == "NF "  .or. se1->e1_tipo=="NFF"
               temfin:=.t.
               If lPriTit
                  Li += 1
                  lPriTit := .f.
               EndIf
               ttt[8][4]+=SE1->E1_Vlcruz      //alberto e1_valor
               ttt[8][3]+=SE1->E1_VALLIQ
               ttt[8][2]+=SE1->E1_Vlcruz - SE1->E1_VALLIQ // e1_valor  - E1_SALDO
               @ Li, 004 PSay "Duplicata: " + SE1->E1_Prefixo + " " + SE1->E1_Num + "-"+ SE1->E1_Parcela
               @ Li, 035 PSay "Valor: "     + Transform( SE1->E1_Vlcruz ,"@E 9,999,999.99" )         // e1_valor
               @ Li, 055 PSay "Vencimento: " + Dtoc( SE1->E1_VencRea )
               @ Li, 076 PSay "Pagamento:  " + Dtoc( SE1->E1_Baixa   )
               @ Li, 099 PSay "Saldo a Receber : "  + Transform( SE1->E1_VLCRUZ-SE1->E1_VALLIQ,"@E 9,999,999.99" )   //SALDO
               If SE1->E1_FrtInc > 0
                  @ Li, 130 PSay "F"
               EndIf
               Li += 1
            EndIf
            DbSkip()
         EndDo
      endif
      if notaincluida .and. MV_PAR12<>2
         @Li, 000 PSay Replicate("-",132)
         LI+=1
      endif
      DbSelectArea("TW1")
   EndDo
   TW1->( DbCloseArea() )
   //==================================[ TRATAMENTO DAS DEVOLUCOES FINANCEIRO ]==================================================================================
   if (alltrim(mv_par03)=='' .and. alltrim(mv_par04)=='' .and. alltrim(mv_par06)=='' .and. ;
      alltrim(mv_par07)=='' .and. alltrim(mv_par08)=='' .and. alltrim(mv_par09)=='' .and. MV_PAR12<>2)
      // mostra as devolução no período somente se não houver filtro pois não é possivel filtrar as devoluções. e1_valor
      cQuery := "SELECT SUM(E1_VLCRUZ) AS VALDEV FROM SE1010"
      cQuery += "  WHERE E1_FILIAL='" + xFilial("SE1")  + "'"
      cQuery += "  AND E1_TIPO='NCC'"
      cQuery += "  AND E1_EMISSAO>='"+dtos(mv_par01) +"'"
      cQuery += "  AND E1_EMISSAO<='"+dtos(mv_par02) +"'"
      cQuery += "  AND D_E_L_E_T_=' '"
      cQuery := ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW9" )
      ttt[8][5]:=tw9->valdev
      ttt[8][6]:=ttt[8][4]-tw9->valdev
      TW9->( DbCloseArea() )
   endif
   //==================================[ TRATAMENTO DAS DEVOLUCOES ]=============================================================================================
   if mv_par17==1
      DBSELECTAREA("twd")
      controle:=""
      do while !eof()
         If Li > 58
            Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
            cabcliprodup()
         EndIf
         if controle<>twd->d1_doc
            IF !EMPTY(MV_PAR03)
               dbselectarea("SD2")
               DBSETORDER(3) // FILIAL+DOC+SERIE
               DBSEEK(TWD->D1_FILIAL+TWD->D1_NFORI+TWD->D1_SERIORI)
               IF MV_PAR03<>SD2->D2_CF
                  DBSELECTAREA("twd")
                  DBSKIP()
                  LOOP
               ENDIF
               DBSELECTAREA("twd")
            ENDIF
            //AVALIA ESCOPO NAS DEVOLUÇÕES - (SOLIC EVERTON) - MACHADO 02/01/13
            if !EMPTY(mv_par05)
               IF ASCAN(LISTAPROD,ALLTRIM(TWD->D1_COD))==0
                  DBSelectArea("TWD")
                  DBSkip()
                  loop
               endif
            endif
            controle:=twd->d1_doc
            cEx  := (twd->A1_EST=="EX")
            @ Li, 001 PSay left(twd->d1_doc,9)
            @ Li, 011 PSay left(twd->a1_nome,40)
            @ Li ,052 PSay twd->f1_valmerc  Picture "@E 999,999,999.99"
            @ Li ,067 PSay twd->f1_valicm   Picture "@E 9,999,999.99"
            @ Li ,081 PSay stod(twd->f1_dtdigit)
            @ Li, 099 PSay "[ DEVOLUCAO  DA NF "+TWD->D1_NFORI+"/"+TWD->D1_SERIORI+" ]"
            ttt[4][3]+= TWD->F1_VALMERC
            ttt[4][7]+= TWD->F1_VALICM
            Li += 1
         endif
         If Li > 58
            Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
            cabcliprodup()
         EndIf
         @ Li, 001 PSay left(twd->d1_cod,7 )
         @ Li, 010 PSay LEFT(twd->b1_ESPECIF,30)
         @ Li ,042 PSay twd->d1_quant  Picture "@E 999,999,999.99"
         @ Li ,057 PSay twd->d1_vunit  Picture "@E 999,999,999.99"
         @ Li ,070 PSay twd->d1_total  Picture "@E 999,999,999.99"
         @ Li ,087 PSay twd->ptotal  Picture "@E 999,999,999.99"
         @ Li ,100 PSay SD2->D2_CF
         @ Li ,107 PSay SD2->D2_TES
         Li += 1
         ttt[4][2]+= twd->d1_Quant
         //ajusta Mov/Não Mov
         //-------------------
         nPos := aScan( aProd, {|x| x[1] == twd->d1_cod })
         If nPos <= 0
            aAdd( aProd, {twd->d1_cod , LEFT(twd->b1_ESPECIF,30) , 0 , 0 , 0,0 })  //Codigo, descrição, quantidade, valor total, peso total, frete
            nPos := Len( aProd)
         EndIf
         aProd[nPos,3] -= twd->d1_quant
         aProd[nPos,4] -= twd->d1_total
         aProd[nPos,5] -= twd->ptotal
         //ajusta por grupo
         //-----------------
         cGrp:=TWD->B1_FAMILI+TWD->B1_GRUP
         nPoG := aScan( aMEx, {|x| x[1] == cGrp })
         if nPog<=0
            aAdd( aMEx , {cGrp , "" , 0 , 0 , 0 , 0,0,0,0,0})
            aAdd( aMBr , {cGrp , "" , 0 , 0 , 0 , 0,0,0,0,0})
            nPoG := Len( aMEx)
         EndIf
         if cEx
            aMEx[nPog,3] -= twd->d1_quant
            aMEx[nPog,4] -= twd->d1_total
            aMEx[nPog,5] -= twd->ptotal
         else
            aMBr[nPog,3] -= twd->d1_quant
            aMBr[nPog,4] -= twd->d1_total
            aMBr[nPog,5] -= twd->ptotal
         endif
         //ajusta interno/externo
         //----------------------
         if cEx
            nPos := aScan( aPrdEx, {|x| x[1] == twd->d1_cod })
            if npos>0
               aPrdEx[nPos,3] -= twd->d1_quant
               aPrdEx[nPos,4] -= twd->d1_total
               aPrdEx[nPos,5] -= twd->ptotal
            endif
         else
            nPos := aScan( aPrdBr, {|x| x[1] == twd->d1_cod })
            if npos>0
               aPrdBr[nPos,3] -= twd->d1_quant
               aPrdBr[nPos,4] -= twd->d1_total
               aPrdBr[nPos,5] -= twd->ptotal
            endif
         endif
         DbSelectArea("TWd")
         DbSkip()
         if li==58 .or. eof() .or. controle<>twd->d1_doc
            @Li, 000 PSay Replicate("-",132)
            li+=1
         endif
      EndDo
   endif
   //=====================================================================================================================================================
   If Li > 50
      Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
      cabcliprodup()
   EndIf
   Li += 1
   @ Li, 050 PSay "<< TOTAL RELATORIO >> "
   Li += 1
   ttt[2][6]:=ttt[2][3]-ttt[2][4]-ttt[2][5]
   ttt[3][6]:=ttt[3][3]-ttt[3][4]-ttt[3][5]
   ttt[4][6]:=ttt[4][3]-ttt[4][4]-ttt[4][5]
   for a:=1 to 8
      vcol:=05
      for b:=1 to 8
         if valtype(ttt[a][b])=="N"
            if a==5
               ttt[5][b]:=ttt[2][b]+ttt[3][b]-ttt[4][b]
            endif
            @li,vcol psay ttt[a][b] picture "@E 99,999,999.99"
         else
            @li,vcol psay ttt[a][b]
         endif
         vcol+=16
      next
      li+=1
   next
   @ Li, 015 PSay "LEIA NO FIM DO RELATORIO quais critérios são utilizados."
   li+=1
   quantids("NAO MOVIMENTARAM ESTOQUE" , aProdR ,"")
   quantids("MOVIMENTARAM ESTOQUE"  , aProd ,"")
   quantids("PARA MERCADO EXTERNO POR GRUPO"  , aMEx ,"SZ4")
   quantids("PARA MERCADO INTERNO POR GRUPO"  , aMBr ,"SZ4")
   quantids("PARA MERCADO EXTERNO POR ITEM"  , aPrdEx ,"")
   quantids("PARA MERCADO INTERNO POR ITEM"  , aPrdBr ,"")
   If !EMPTY(MV_PAR05)
      LI+=2
      FOR E:=1 TO LEN(LISTAPROD)
         If Li > 58
            Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
            cabcliprodup()
         EndIf
         @LI, 15 PSAY LISTAPROD[E]+IF(E<3,""," - "+LEFT(POSICIONE("SB1",1,"  "+LISTAPROD[E],"B1_ESPECIF"),30))
         Li += 1
      NEXT
   ENDIF
   criterio:={}
   aadd(criterio,"********************************************************************************************************")
   aadd(criterio,"* Devolução ocorrida ->no periodo listado<- , obedece a data de EMISSAO da nota de ORIGEM.             *")
   aadd(criterio,"* Notas com e sem financeiro só serão apresentadas na totalidade quando opção for [TODAS].             *")
   aadd(criterio,"* Notas de DEVOLUÇAO só serão apresentadas na opção [COM DUPL]                                         *")
   aadd(criterio,"* Na opção [TODAS] os resumos de movimento consideram as NOTAS relacionadas independente de financeiro.*")
   if mv_par17==1
      aadd(criterio,"* "+padr("Consideradas devolucoes da CFOP "+if(empty(mv_par03),"T O D A S",mv_par03),101," ")+"*")
   endif
   aadd(criterio,"********************************************************************************************************")
   li+=2
   FOR E:=1 TO LEN(criterio)
      If Li > 58
         Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
         cabcliprodup()
      EndIf
      @LI, 15 PSAY criterio[e]
      Li += 1
   NEXT
   dbselectarea("TWD")
   dbclosearea()
   Roda(0,"",Tamanho)
Return
//*********************************************************************
static function fatitem
   @ Li, 001 PSay Left( TW1->D2_COD ,7 )
   @ Li, 010 PSay cDescProd
   @ Li ,042 PSay TW1->D2_Quant            Picture "@E 999,999,999.99"
   @ Li ,057 PSay TW1->D2_PrcVen+(TW1->D2_VALIPI/TW1->D2_QUANT)  Picture "@E 999,999,999.99"
   @ Li ,070 PSay nValItem                 Picture "@E 999,999,999.99"
   if TW1->d2_valfre>0
      @li,85 psay "F"
   endif
   @ Li ,087 PSay TW1->D2_Quant * nPeso  Picture "@E 999,999,999.99"
   @ Li ,100 PSay TW1->D2_CF
   @ Li ,107 PSay TW1->D2_TES
   @ Li ,112 PSay TW1->D2_LOTECTL
   Li += 1
return
//*********************************************************************
static function fatresumo
   if movfin
      ttt[2][2]+= TW1->D2_Quant
      ttt[2][3]+=(TW1->D2_TOTAL+TW1->D2_SEGURO+TW1->D2_VALFRE+TW1->D2_DESPESA+TW1->D2_VALIPI)
      ttt[2][4]+=(TW1->F2_FRTINC/(TW1->F2_VALBRUT-(TW1->F2_DESPESA+TW1->F2_SEGURO+TW1->F2_FRETE)))*(TW1->D2_TOTAL+TW1->D2_VALIPI)
      ttt[2][5]+=(TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_DESPESA)
      ttt[2][7]+= TW1->D2_VALICM
      ttt[2][8]+= TW1->D2_VALIPI
   else
      ttt[3][2]+= TW1->D2_Quant
      ttt[3][3]+=(TW1->D2_TOTAL+TW1->D2_SEGURO+TW1->D2_VALFRE+TW1->D2_DESPESA+TW1->D2_VALIPI)
      ttt[3][4]+=(TW1->F2_FRTINC/(TW1->F2_VALBRUT-(TW1->F2_DESPESA+TW1->F2_SEGURO+TW1->F2_FRETE)))*(TW1->D2_TOTAL+TW1->D2_VALIPI)
      ttt[3][5]+=(TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_DESPESA)
      ttt[3][7]+= TW1->D2_VALICM
      ttt[3][8]+= TW1->D2_VALIPI
   endif
   //**************************************************
   // quantidades por produto que movimentam ou não estoque
   nPos := aScan( aProd, {|x| x[1] == TW1->D2_COD })
   If nPos <= 0
      aAdd( aProd,  {TW1->D2_COD , cDescProd ,0,0,0,0,0,0,0,0})  //Codigo, descrição, quantidade, valor total, peso total, icms,pis,cofins,ipi,FRETE
      aAdd( aProdr, {TW1->D2_COD , cDescProd ,0,0,0,0,0,0,0,0})  //Codigo, descrição, quantidade, valor total, peso total, icms,pis,cofins,ipi,FRETE
      aAdd( aPrdEx, {TW1->D2_COD , cDescProd ,0,0,0,0,0,0,0,0})  //Codigo, descrição, quantidade, valor total, peso total, icms,pis,cofins,ipi,FRETE
      aAdd( aPrdBr, {TW1->D2_COD , cDescProd ,0,0,0,0,0,0,0,0})  //Codigo, descrição, quantidade, valor total, peso total, icms,pis,cofins,ipi,FRETE
      nPos := Len( aProd)
   EndIf
   if movest
      aProd[nPos, 3] += TW1->D2_Quant
      aProd[nPos, 4] += nValItem
      aProd[nPos, 5] += TW1->D2_Quant * nPeso
      aProd[nPos, 6] += TW1->D2_VALICM
      aProd[nPos, 7] += TW1->D2_VALIMP5
      aProd[nPos, 8] += TW1->D2_VALIMP6
      aProd[nPos, 9] += TW1->D2_VALIPI
      aProd[nPos,10] += TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_DESPESA+((TW1->F2_FRTINC/(TW1->F2_VALBRUT-(TW1->F2_DESPESA+TW1->F2_SEGURO+TW1->F2_FRETE)))*(TW1->D2_TOTAL+TW1->D2_VALIPI))
   else
      aProdr[nPos,3] += TW1->D2_Quant
      aProdr[nPos,4] += nValItem
      aProdr[nPos,5] += TW1->D2_Quant * nPeso
      aProdr[nPos,6] += TW1->D2_VALICM
      aProdr[nPos,7] += TW1->D2_VALIMP5
      aProdr[nPos,8] += TW1->D2_VALIMP6
      aProdr[nPos,9] += TW1->D2_VALIPI
      aProdr[nPos,10] += TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_DESPESA+((TW1->F2_FRTINC/(TW1->F2_VALBRUT-(TW1->F2_DESPESA+TW1->F2_SEGURO+TW1->F2_FRETE)))*(TW1->D2_TOTAL+TW1->D2_VALIPI))
   endif
   //**************************************************
   // mercado interno e externo por grupo de produto
   cGrp :=TW1->B1_FAMILI+TW1->B1_GRUP
   nPoG := aScan( aMEx, {|x| x[1] == cGrp })
   if nPog<=0
      aAdd( aMEx , {cGrp , "" ,0,0,0,0,0,0,0,0 })
      aAdd( aMBr , {cGrp , "" ,0,0,0,0,0,0,0,0 })
      nPoG := Len( aMEx)
   EndIf
   if cEx
      aMEx[nPog,3] += TW1->D2_Quant
      aMEx[nPog,4] += nValItem
      aMEx[nPog,5] += TW1->D2_Quant * nPeso
      aMEx[nPog,6] += TW1->D2_VALICM
      aMEx[nPog,7] += TW1->D2_VALIMP5
      aMEx[nPog,8] += TW1->D2_VALIMP6
      aMEx[nPog,9] += TW1->D2_VALIPI
      aMEx[nPog,10] += TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_DESPESA+((TW1->F2_FRTINC/(TW1->F2_VALBRUT-(TW1->F2_DESPESA+TW1->F2_SEGURO+TW1->F2_FRETE)))*(TW1->D2_TOTAL+TW1->D2_VALIPI))
      aPrdEx[nPos,3] += TW1->D2_Quant
      aPrdEx[nPos,4] += nValItem
      aPrdEx[nPos,5] += TW1->D2_Quant * nPeso
      aPrdEx[nPos,6] += TW1->D2_VALICM
      aPrdEx[nPos,7] += TW1->D2_VALIMP5
      aPrdEx[nPos,8] += TW1->D2_VALIMP6
      aPrdEx[nPos,9] += TW1->D2_VALIPI
      aPrdEx[nPos,10] += TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_DESPESA+((TW1->F2_FRTINC/(TW1->F2_VALBRUT-(TW1->F2_DESPESA+TW1->F2_SEGURO+TW1->F2_FRETE)))*(TW1->D2_TOTAL+TW1->D2_VALIPI))
   else
      aMBr[nPog,3] += TW1->D2_Quant
      aMBr[nPog,4] += nValItem
      aMBr[nPog,5] += TW1->D2_Quant * nPeso
      aMBr[nPog,6] += TW1->D2_VALICM
      aMBr[nPog,7] += TW1->D2_VALIMP5
      aMBr[nPog,8] += TW1->D2_VALIMP6
      aMBr[nPog,9] += TW1->D2_VALIPI
      aMBr[nPog,10] += TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_DESPESA+((TW1->F2_FRTINC/(TW1->F2_VALBRUT-(TW1->F2_DESPESA+TW1->F2_SEGURO+TW1->F2_FRETE)))*(TW1->D2_TOTAL+TW1->D2_VALIPI))
      aPrdBr[nPos,3] += TW1->D2_Quant
      aPrdBr[nPos,4] += nValItem
      aPrdBr[nPos,5] += TW1->D2_Quant * nPeso
      aPrdBr[nPos,6] += TW1->D2_VALICM
      aPrdBr[nPos,7] += TW1->D2_VALIMP5
      aPrdBr[nPos,8] += TW1->D2_VALIMP6
      aPrdBr[nPos,9] += TW1->D2_VALIPI
      aPrdBr[nPos,10] += TW1->D2_VALFRE+TW1->D2_SEGURO+TW1->D2_DESPESA+((TW1->F2_FRTINC/(TW1->F2_VALBRUT-(TW1->F2_DESPESA+TW1->F2_SEGURO+TW1->F2_FRETE)))*(TW1->D2_TOTAL+TW1->D2_VALIPI))
   endif
return
//***************************************************************
User Function PrdCfop
   //=====================================================//
   //NOMEAR: HELF550.PRW
   //NOMEFU: PRDCFOP
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // machado 02/08/09
   // RELACAO DE PRODUTOS POR CFOP
   Private cDesc1       := "Relacao Produtos Por CFOP - PrdCFOP()"
   Private cDesc2       := ""
   Private cDesc3       := ""
   Private cPict        := ""
   Private titulo       := cDesc1
   Private Imprime      := .T.
   Private aOrd    := {}
   Private nLin         := 80
   Private Li           := 80
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "PRDCFOP"
   Private nTipo        := 18
   Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
   Private nLastKey     := 0
   Private cPerg        := padr("PRDCFOP",len(SX1->X1_GRUPO))       
   Private aPerg        :={}
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private M_Pag        := 01
   Private wnrel        := "PRDCFOP" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString      := "SD2"
   Private Cabec1       := ""
   Private Cabec2       := ""
   DbSelectArea(cString)
   DbSelectArea("SX1")
   DbSetOrder(1)                   
   aAdd( aPerg , { "01", "Emit/Digit de   :" , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","",0 })
   aAdd( aPerg , { "02", "Emit/Digit Ate  :" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0 })    
   aAdd( aPerg , { "03", "Tipo E / S...?. :" , "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C","Entradas","Saidas","",0 })    
   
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
   If !Pergunte(cPerg,.t.)
      Return
   EndIf
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   EndIf
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   DbSelectArea("SF2")
   DbSetOrder(1)
   RptStatus({|| PrdCfop1() },"Imprimindo.. ","Aguarde.." )
   If aReturn[5] == 1
      ourspool(wnrel) //Chamada do Spool de Impressao
   Endif
   MS_FLUSH() //Libera fila de relatorios em spool
Return
//**********************************************************************
static Function PrdCfop1
   //=====================================================//
   //NOMEAR: HELF550.PRW
   //NOMEFU: PRDCFOP1
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: 06/02/14 - passou a pegar icmouts e icmisen de SFT
   //        04/01/17 - passou a considerar D2_VALIPI (martiele)
   //=====================================================//
   cabec1:="Periodo relatado de : "+dtoc(mv_par01)+" Ate : "+dtoc(mv_par02)
   //-----------TOTAIS POR CFOP
   cQuery:="SELECT D2.D2_FILIAL, D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_DOC, D2.D2_SERIE, D2.D2_CF, D2.D2_COD, D2.D2_CF, D2.D2_QUANT, D2.D2_VALIPI,"
   cQuery+=" B1.B1_ESPECIF, D2.D2_QUANT, D2.D2_TOTAL, D2.D2_VALICM, D2.D2_VALFRE, D2.D2_SEGURO, D2.D2_DESCON, D2.D2_DESPESA,"
   cQuery+=" FT.FT_ISENICM, FT.FT_OUTRICM"
   cQuery+=" FROM SD2010 D2"
   cQuery+=" INNER JOIN SB1010 B1 ON (D2.D2_COD=B1.B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
   cQuery+=" LEFT JOIN SFT010 FT ON (D2.D2_FILIAL=FT_FILIAL AND D2_DOC=FT_NFISCAL AND D2_SERIE=FT_SERIE AND D2_COD=FT_PRODUTO AND D2_ITEM=FT_ITEM)"
   cQuery+=" WHERE D2.D_E_L_E_T_<>'*'"
   CQUERY+=" AND B1.D_E_L_E_T_<>'*'"
   CQUERY+=" AND FT.D_E_L_E_T_<>'*'"
   cQuery+=" AND D2.D2_FILIAL='"+xFilial("SD2")+"'"
   cQuery+=" AND D2.D2_EMISSAO>='"+Dtos(mv_par01)+"'"
   cQuery+=" AND D2.D2_EMISSAO<='"+Dtos(mv_par02)+"'"
   cQuery+=" AND D2.D2_CF>'5000'"
   cQuery+=" ORDER BY D2.D2_CF, D2.D2_COD"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW2" )
   //-----------TOTAIS POR PRODUTO
   cQuery:="SELECT D2.D2_COD, B1.B1_ESPECIF, D2.D2_QUANT, D2.D2_TOTAL, D2.D2_VALICM, D2.D2_FILIAL, D2.D2_CLIENTE, D2.D2_VALIPI,"
   cQuery+=" D2.D2_LOJA, D2.D2_DOC, D2.D2_SERIE, D2.D2_VALFRE, D2.D2_SEGURO, D2.D2_DESCON, D2.D2_DESPESA, D2.D2_QUANT, D2.D2_CF"
   cQuery +=" FROM SD2010 D2"
   cQuery +=" INNER JOIN SB1010 B1 ON (D2.D2_COD=B1.B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
   cQuery +=" WHERE D2.D_E_L_E_T_<>'*'"
   cQuery +=" AND B1.D_E_L_E_T_<>'*'"
   cQuery +=" AND D2.D2_FILIAL='"  +xFilial("SD2")+"'"
   cQuery +=" AND D2.D2_EMISSAO>='"+Dtos(Mv_par01)+"'"
   cQuery +=" AND D2.D2_EMISSAO<='"+Dtos(Mv_par02)+"'"
   cQuery +=" ORDER BY D2.D2_COD"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1" )
   DBGOtop()
   vapqtd:=vapvlr:=vapicm:=0
   do while !eof()
      dbselectarea("SF3")
      dbsetorder(4)  // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
      IF dbseek(TW1->D2_FILIAL+TW1->D2_CLIENTE+TW1->D2_LOJA+TW1->D2_DOC+TW1->D2_SERIE)
         IF "CANCEL"$SF3->F3_OBSERV
            DBSELECTAREA("TW1")
            DBSKIP()
            LOOP
         ENDIF
      ELSE
         DBSELECTAREA("TW1")
         DBSKIP()
         LOOP
      ENDIF
      DBSELECTAREA("TW1")
      if eof()
         exit
      endif
      If Li > 60
         Cabec(Titulo,cabec1,cabec2, wnrel,Tamanho)
         @li,010 PSAY "Totais por produto :"
         @li,060 PSAY "Quantid"
         @li,080 PSAY "-----Valor-----"
         @li,100 PSAY "---Icms---"
         li++
      EndIf
      VQUANTID:=0
      VVALOR:=0
      VICMS:=0
      VCONTR:=TW1->D2_COD
      @li,005 PSAY alltrim(TW1->D2_COD)
      @li,020 PSAY LEFT(TW1->B1_ESPECIF,30)
      DO WHILE !EOF() .AND. VCONTR==TW1->D2_COD
         dbselectarea("SF3")
         dbsetorder(4)  // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
         IF dbseek(TW1->D2_FILIAL+TW1->D2_CLIENTE+TW1->D2_LOJA+TW1->D2_DOC+TW1->D2_SERIE)
            IF "CANCEL"$SF3->F3_OBSERV
               DBSELECTAREA("TW1")
               DBSKIP()
               LOOP
            ENDIF
         ELSE
            DBSELECTAREA("TW1")
            DBSKIP()
            LOOP
         ENDIF
         VQUANTID +=TW1->D2_QUANT
         IF TW1->D2_CF='5601 ' .AND. TW1->D2_QUANT=0
            // TRANSF DE CREDITO DE ICMS - MARTIELE - 001/06/15
            VVALOR:=0
            VICMS :=0
         ELSE
            //VVALOR +=(IF(TW1->D2_QUANT==0,0,TW1->D2_TOTAL)+TW1->D2_VALFRE+TW1->D2_DESPESA-TW1->D2_DESCON+TW1->D2_SEGURO+TW1->D2_VALIPI)
            VVALOR +=(IF(TW1->D2_QUANT==0,0,TW1->D2_TOTAL)+TW1->D2_VALFRE+TW1->D2_DESPESA               +TW1->D2_SEGURO+TW1->D2_VALIPI)
            VICMS  +=TW1->D2_VALICM
         ENDIF
         DBSELECTAREA("TW1")
         DBSKIP()
      ENDDO
      @li,060 PSAY VQUANTID PICTURE "@E 99999,999.99"
      @li,080 PSAY VVALOR   PICTURE "@E 999,999,999.99"
      @li,100 PSAY VICMS    PICTURE "@E 9999,999.99"
      vapqtd+=VQUANTID
      vapvlr+=VVALOR
      vapicm+=VICMS
      LI++
   enddo
   @li,014 PSAY "TOTAIS ========>"
   @li,060 PSAY VAPQTD PICTURE "@E 99999,999.99"
   @li,080 PSAY VAPVLR PICTURE "@E 999,999,999.99"
   @li,100 PSAY VAPICM PICTURE "@E 9999,999.99"
   roda()
   li:=80
   //+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
   DBSelectArea("TW2")
   DBGotop()
   contr:=""
   vapqtd:=vapvlr:=vapicm:=vapise:=vapout:=0
   vgeqtd:=vgevlr:=vgeicm:=vgeise:=vgeout:=0
   do while !eof()
      If Li > 58
         Cabec(Titulo,cabec1,cabec2, wnrel,Tamanho)
         @li,010 PSAY "Totais por Natureza de Operacao :"
         @li,050 PSAY "Quantid"
         @li,067 PSAY "-----Valor-----"
         @li,084 PSAY "---Icms---"
         @li,101 PSAY "-Icm Isen-"
         @li,118 PSAY "-Icm Outs-"
         li++
      endif
      dbselectarea("SF3")
      dbsetorder(4)  // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
      IF dbseek(TW2->D2_FILIAL+TW2->D2_CLIENTE+TW2->D2_LOJA+TW2->D2_DOC+TW2->D2_SERIE)
         IF "CANCEL"$SF3->F3_OBSERV
            DBSELECTAREA("TW2")
            DBSKIP()
            LOOP
         ENDIF
      ELSE
         DBSELECTAREA("TW2")
         DBSKIP()
         LOOP
      ENDIF
      DBSELECTAREA("TW2")
      if contr<>tw2->d2_cf
         contr:=tw2->d2_cf
         if vapqtd+vapvlr>0
            @li,016 Psay "TOTAIS =========>"
            @li,050 Psay VAPQTD picture "@E 999,999,999.99"
            @li,067 Psay VAPVLR picture "@E 999,999,999.99"
            @li,084 Psay VAPICM picture "@E 999,999,999.99"
            @li,101 Psay VAPISE picture "@E 999,999,999.99"
            @li,118 Psay VAPOUT picture "@E 999,999,999.99"
            li++
         ENDIF
         vgeqtd+=vapqtd
         vgevlr+=vapvlr
         vgeicm+=vapicm
         vgeise+=vapise
         vgeout+=vapout
         vapqtd:=0
         vapvlr:=0
         vapicm:=0
         vapise:=0
         vapout:=0
         li++
         @li,01 Psay tw2->d2_cf
      else
         @li,01 Psay "   "
      endif
      vprod:=tw2->d2_cod+tw2->d2_cf
      @li,007 psay alltrim(tw2->d2_cod)
      @li,016 psay LEFT(tw2->b1_ESPECIF,30)
      vqua:=0
      vvlr:=0
      vicm:=0
      vise:=0
      vout:=0
      do while !eof() .and. vprod==tw2->d2_cod+tw2->d2_cf
         dbselectarea("SF3")
         dbsetorder(4)  // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
         IF !dbseek(TW2->D2_FILIAL+TW2->D2_CLIENTE+TW2->D2_LOJA+TW2->D2_DOC+TW2->D2_SERIE)
            DBSELECTAREA("TW2")
            DBSKIP()
            LOOP
         ENDIF
         IF "CANCEL"$SF3->F3_OBSERV
            DBSELECTAREA("TW2")
            DBSKIP()
            LOOP
         ENDIF
         DBSELECTAREA("TW2")
         vqua+= tw2->d2_quant
         IF TW2->D2_CF='5601 ' .AND. TW2->D2_QUANT=0
            vvlr+=0
            vicm+=0
         ELSE
            //vvlr+= (IF(TW2->D2_QUANT==0,0,TW2->D2_TOTAL)+TW2->D2_VALFRE+TW2->D2_DESPESA-TW2->D2_DESCON+TW2->D2_SEGURO+TW2->D2_VALIPI)
            vvlr+= (IF(TW2->D2_QUANT==0,0,TW2->D2_TOTAL)+TW2->D2_VALFRE+TW2->D2_DESPESA               +TW2->D2_SEGURO+TW2->D2_VALIPI)
            vicm+= tw2->d2_valicm
         ENDIF
         vise+= tw2->ft_isenicm
         vout+= tw2->ft_outricm
         dbskip()
      enddo
      @li,050 psay vqua picture "@E 999,999,999.99"
      @li,067 psay vvlr picture "@E 999,999,999.99"
      @li,084 psay vicm picture "@E 999,999,999.99"
      @li,101 psay vise picture "@E 999,999,999.99"
      @li,118 psay vout picture "@E 999,999,999.99"
      li++
      vapqtd+=vqua
      vapvlr+=vvlr
      vapicm+=vicm
      vapise+=vise
      vapout+=vout
   enddo
   If Li > 50
      Cabec(Titulo,cabec1,cabec2, wnrel,Tamanho)
      li:=8
   endif
   @li,016 Psay "TOTAIS =========>"
   @li,050 Psay VAPQTD picture "@E 999,999,999.99"
   @li,067 Psay VAPVLR picture "@E 999,999,999.99"
   @li,084 Psay VAPICM picture "@E 999,999,999.99"
   @li,101 Psay VAPISE picture "@E 999,999,999.99"
   @li,118 Psay VAPOUT picture "@E 999,999,999.99"
   li+=2
   vgeqtd+=vapqtd
   vgevlr+=vapvlr
   vgeicm+=vapicm
   vgeise+=vapise
   vgeout+=vapout
   @li,016 Psay "TOTAL  GERAL ===>"
   @li,050 Psay VgeQTD picture "@E 999,999,999.99"
   @li,067 Psay VgeVLR picture "@E 999,999,999.99"
   @li,084 Psay VgeICM picture "@E 999,999,999.99"
   @li,101 Psay VgeISE picture "@E 999,999,999.99"
   @li,118 Psay VgeOUT picture "@E 999,999,999.99"
   roda()
   DBSelectarea("TW1")
   DBCloseArea()
   DBSelectarea("TW2")
   DBCloseArea()
Return
//**********************************************************
//**********************************************************
//**********************************************************
User Function PrdCf_E
   //=====================================================//
   //NOMEAR: HELF550.PRW
   //NOMEFU: PRDCF_e
   //INICIO: 18/04/12
   //APL001: Relatorio por CFOP notas entrada
   //CHM001: menu principal
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Private cDesc1       := "Relacao Produtos Por CFOP - PrdCF_E()"
   Private cDesc2       := ""
   Private cDesc3       := ""
   Private cPict        := ""
   Private titulo       := cDesc1
   Private Imprime      := .T.
   Private aOrd    := {}
   Private nLin         := 80
   Private Li           := 80
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "PRDCF_E"
   Private nTipo        := 18
   Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 }
   Private nLastKey     := 0
   Private cPerg        := "PRDCF_E"
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private M_Pag        := 01
   Private wnrel        := "PRDCF_E"
   Private cString      := "SD2"
   Private Cabec1       := ""
   Private Cabec2       := ""
   DbSelectArea(cString)
   DbSelectArea("SX1")
   DbSetOrder(1)
   cPerg := Left( cPerg + Space(Len( SX1->X1_GRUPO )) , Len( SX1->X1_GRUPO ))
   If !DbSeek(cPerg + "01" )
      RecLock("SX1",.t.)
      SX1->X1_GRUPO :=cPerg
      SX1->X1_ORDEM   :="01"
      SX1->X1_PERGUNT :="Emitidas de :"
      SX1->X1_VARIAVL :="mv_ch1"
      SX1->X1_TIPO    :="D"
      SX1->X1_TAMANHO :=8
      SX1->X1_DECIMAL :=0
      SX1->X1_VAR01   :="MV_PAR01"
      SX1->X1_GSC     :="G"
      MsUnlock()
      RecLock("SX1",.t.)
      SX1->X1_GRUPO :=cPerg
      SX1->X1_ORDEM   :="02"
      SX1->X1_PERGUNT :=".....Até... :"
      SX1->X1_VARIAVL :="mv_ch2"
      SX1->X1_TIPO    :="D"
      SX1->X1_TAMANHO :=8
      SX1->X1_DECIMAL :=0
      SX1->X1_VAR01   :="MV_PAR02"
      SX1->X1_GSC     :="G"
      MsUnlock()
      RecLock("SX1",.t.)
      SX1->X1_GRUPO :=cPerg
      SX1->X1_ORDEM   :="03"
      SX1->X1_PERGUNT :="Do Produto....:"
      SX1->X1_VARIAVL :="mv_ch3"
      SX1->X1_TIPO    :="C"
      SX1->X1_TAMANHO :=15
      SX1->X1_DECIMAL :=0
      SX1->X1_VAR01   :="MV_PAR03"
      SX1->X1_GSC     :="G"
      SX1->X1_F3      :="SB1"
      MsUnlock()
      RecLock("SX1",.t.)
      SX1->X1_GRUPO :=cPerg
      SX1->X1_ORDEM   :="04"
      SX1->X1_PERGUNT :="Ate o Produto..:"
      SX1->X1_VARIAVL :="mv_ch4"
      SX1->X1_TIPO    :="C"
      SX1->X1_TAMANHO :=15
      SX1->X1_DECIMAL :=0
      SX1->X1_VAR01   :="MV_PAR04"
      SX1->X1_GSC     :="G"
      SX1->X1_F3      :="SB1"
      MsUnlock()
   End
   If !Pergunte(cPerg,.t.)
      Return
   EndIf
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   EndIf
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   DbSelectArea("SF1")
   DbSetOrder(1)
   RptStatus({|| PrdCf_E1() },"Imprimindo.. ","Aguarde.." )
   If aReturn[5] == 1
      ourspool(wnrel) //Chamada do Spool de Impressao
   Endif
   MS_FLUSH() //Libera fila de relatorios em spool
Return
//**********************************************************************
static Function PrdCf_E1
   //=====================================================//
   //NOMEAR: HELF550.PRW
   //NOMEFU: PRDCFOP1
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: 06/02/14 - passou a pegar icmouts e icmisen de SFT
   //=====================================================//
   cabec1:="Periodo relatado de : "+dtoc(mv_par01)+" Ate : "+dtoc(mv_par02)
   //-----------TOTAIS POR CFOP
   cQuery:="SELECT D1.D1_FILIAL, D1.D1_FORNECE, D1.D1_LOJA, D1.D1_DOC, D1.D1_SERIE, D1.D1_CF, D1.D1_COD, B1.B1_ESPECIF, D1.D1_QUANT, D1.D1_TOTAL, D1.D1_VALICM,"
   cQuery+=" D1.D1_FORMUL, FT.FT_ISENICM, FT.FT_OUTRICM, A2_TIPO"
   cQuery+=" FROM SD1010 D1"
   cQuery+=" INNER JOIN SB1010 B1 ON (D1.D1_COD=B1.B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
   cQuery+=" LEFT JOIN SFT010 FT ON (D1_FILIAL=FT_FILIAL AND D1_DOC=FT_NFISCAL AND D1_SERIE=FT_SERIE AND D1_COD=FT_PRODUTO)"
   cquery+=" INNER JOIN SA2010 A2 ON (D1.D1_FORNECE=A2.A2_COD)"
   cQuery+=" WHERE D1.D_E_L_E_T_<>'*'"
   CQUERY+=" AND B1.D_E_L_E_T_<>'*'"
   CQUERY+=" AND FT.D_E_L_E_T_<>'*'"
   cQuery+=" AND D1.D1_FILIAL='"+xFilial("SD1")+"'"
   cQuery+=" AND (D1.D1_DTDIGIT>='"+Dtos(mv_par01)+"' AND D1.D1_DTDIGIT<='"+Dtos(mv_par02)+"')"
   cQuery+=" AND (D1.D1_COD>='"+mv_par03+"' AND D1.D1_COD<='"+MV_PAR04+"')"
   cquery+=" AND ((D1.D1_FORMUL='S' AND A2.A2_TIPO='F') OR (D1.D1_FORMUL<>'S' AND A2.A2_TIPO<>'F'))
   cQuery+=" ORDER BY D1.D1_CF, D1.D1_COD"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW2" )
   //-----------TOTAIS POR PRODUTO
   cQuery:="SELECT D1.D1_COD, B1.B1_ESPECIF, D1.D1_QUANT, D1.D1_TOTAL, D1.D1_VALICM, D1.D1_FILIAL, D1.D1_FORNECE, D1.D1_LOJA, D1.D1_DOC, D1.D1_SERIE, A2_TIPO"
   cQuery +=" FROM SD1010 D1"
   cQuery +=" INNER JOIN SB1010 B1 ON (D1.D1_COD=B1.B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
   cquery +=" INNER JOIN SA2010 A2 ON (D1.D1_FORNECE=A2.A2_COD)"
   cQuery +=" WHERE D1.D_E_L_E_T_<>'*'"
   cQuery +=" AND B1.D_E_L_E_T_<>'*'"
   cQuery +=" AND D1.D1_FILIAL='"  +xFilial("SD1")+"'"
   cQuery +=" AND (D1.D1_DTDIGIT>='"+Dtos(Mv_par01)+"' AND D1.D1_DTDIGIT<='"+Dtos(Mv_par02)+"')"
   cQuery +=" AND (D1.D1_COD>='"+mv_par03+"' AND D1.D1_COD<='"+MV_PAR04+"')"
   cquery +=" AND ((D1.D1_FORMUL='S' AND A2.A2_TIPO='F') OR (D1.D1_FORMUL<>'S' AND A2.A2_TIPO<>'F'))
   cQuery +=" ORDER BY D1.D1_COD"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1" )
   DBGOtop()
   vapqtd:=vapvlr:=vapicm:=0
   do while !eof()
      dbselectarea("SF3")
      dbsetorder(4)  // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
      IF dbseek(TW1->D1_FILIAL+TW1->D1_FORNECE+TW1->D1_LOJA+TW1->D1_DOC+TW1->D1_SERIE)
         IF "CANCEL"$SF3->F3_OBSERV
            DBSELECTAREA("TW1")
            DBSKIP()
            LOOP
         ENDIF
      ELSE
         DBSELECTAREA("TW1")
         DBSKIP()
         LOOP
      ENDIF
      DBSELECTAREA("TW1")
      if eof()
         exit
      endif
      If Li > 60
         Cabec(Titulo,cabec1,cabec2, wnrel,Tamanho)
         @li,010 PSAY "Totais por produto :"
         @li,060 PSAY "Quantid"
         @li,080 PSAY "-----Valor-----"
         @li,100 PSAY "---Icms---"
         li++
      EndIf
      VQUANTID:=0
      VVALOR:=0
      VICMS:=0
      VCONTR:=TW1->D1_COD
      @li,005 PSAY alltrim(TW1->D1_COD)
      @li,020 PSAY LEFT(TW1->B1_ESPECIF,30)
      DO WHILE !EOF() .AND. VCONTR==TW1->D1_COD
         dbselectarea("SF3")
         dbsetorder(4)  // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
         IF dbseek(TW1->D1_FILIAL+TW1->D1_FORNECE+TW1->D1_LOJA+TW1->D1_DOC+TW1->D1_SERIE)
            IF "CANCEL"$SF3->F3_OBSERV
               DBSELECTAREA("TW1")
               DBSKIP()
               LOOP
            ENDIF
         ELSE
            DBSELECTAREA("TW1")
            DBSKIP()
            LOOP
         ENDIF
         VQUANTID +=TW1->D1_QUANT
         VVALOR +=TW1->D1_TOTAL
         VICMS  +=TW1->D1_VALICM
         DBSELECTAREA("TW1")
         DBSKIP()
      ENDDO
      @li,060 PSAY VQUANTID PICTURE "@E 99999,999.99"
      @li,080 PSAY VVALOR   PICTURE "@E 999,999,999.99"
      @li,100 PSAY VICMS    PICTURE "@E 9999,999.99"
      vapqtd+=VQUANTID
      vapvlr+=VVALOR
      vapicm+=VICMS
      LI++
   enddo
   @li,014 PSAY "TOTAIS ========>"
   @li,060 PSAY VAPQTD PICTURE "@E 99999,999.99"
   @li,080 PSAY VAPVLR PICTURE "@E 999,999,999.99"
   @li,100 PSAY VAPICM PICTURE "@E 9999,999.99"
   IF LI>45
      roda()
      Cabec(Titulo,cabec1,cabec2, wnrel,Tamanho)
      @li,010 PSAY "Totais por Natureza de Operacao :"
      @li,050 PSAY "Quantid"
      @li,067 PSAY "-----Valor-----"
      @li,084 PSAY "---Icms---"
      @li,101 PSAY "-Icm Isen-"
      @li,118 PSAY "-Icm Outs-"
      li++
   ELSE
      LI:=LI+3
      @li,010 PSAY "Totais por Natureza de Operacao :"
      @li,050 PSAY "Quantid"
      @li,067 PSAY "-----Valor-----"
      @li,084 PSAY "---Icms---"
      @li,101 PSAY "-Icm Isen-"
      @li,118 PSAY "-Icm Outs-"
      li++
   ENDIF
   //+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
   DBSelectArea("TW2")
   DBGotop()
   contr:=""
   vapqtd:=vapvlr:=vapicm:=vapise:=vapout:=0
   vgeqtd:=vgevlr:=vgeicm:=vgeise:=vgeout:=0
   do while !eof()
      If Li > 60
         Cabec(Titulo,cabec1,cabec2, wnrel,Tamanho)
         @li,010 PSAY "Totais por Natureza de Operacao :"
         @li,050 PSAY "Quantid"
         @li,067 PSAY "-----Valor-----"
         @li,084 PSAY "---Icms---"
         @li,101 PSAY "-Icm Isen-"
         @li,118 PSAY "-Icm Outs-"
         li++
      endif
      dbselectarea("SF3")
      dbsetorder(4)  // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
      IF dbseek(TW2->D1_FILIAL+TW2->D1_FORNECE+TW2->D1_LOJA+TW2->D1_DOC+TW2->D1_SERIE)
         IF "CANCEL"$SF3->F3_OBSERV
            DBSELECTAREA("TW2")
            DBSKIP()
            LOOP
         ENDIF
      ELSE
         DBSELECTAREA("TW2")
         DBSKIP()
         LOOP
      ENDIF
      DBSELECTAREA("TW2")
      if contr<>tw2->D1_cf
         contr:=tw2->D1_cf
         if vapqtd+vapvlr>0
            @li,016 Psay "TOTAIS =========>"
            @li,050 Psay VAPQTD picture "@E 999,999,999.99"
            @li,067 Psay VAPVLR picture "@E 999,999,999.99"
            @li,084 Psay VAPICM picture "@E 999,999,999.99"
            @li,101 Psay VAPISE picture "@E 999,999,999.99"
            @li,118 Psay VAPOUT picture "@E 999,999,999.99"
            li++
         ENDIF
         vgeqtd+=vapqtd
         vgevlr+=vapvlr
         vgeicm+=vapicm
         vgeise+=vapise
         vgeout+=vapout
         vapqtd:=0
         vapvlr:=0
         vapicm:=0
         vapise:=0
         vapout:=0
         li++
         @li,01 Psay tw2->D1_cf
      else
         @li,01 Psay "   "
      endif
      vprod:=tw2->D1_cod+tw2->D1_cf
      @li,007 psay alltrim(tw2->D1_cod)
      @li,016 psay LEFT(tw2->b1_ESPECIF,30)
      vqua:=0
      vvlr:=0
      vicm:=0
      vise:=0
      vout:=0
      do while !eof() .and. vprod==tw2->D1_cod+tw2->D1_cf
         dbselectarea("SF3")
         dbsetorder(4)  // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
         IF !dbseek(TW2->D1_FILIAL+TW2->D1_FORNECE+TW2->D1_LOJA+TW2->D1_DOC+TW2->D1_SERIE)
            DBSELECTAREA("TW2")
            DBSKIP()
            LOOP
         ENDIF
         IF "CANCEL"$SF3->F3_OBSERV
            DBSELECTAREA("TW2")
            DBSKIP()
            LOOP
         ENDIF
         DBSELECTAREA("TW2")
         vqua+=tw2->D1_quant
         vvlr+=tw2->D1_total
         vicm+=tw2->D1_valicm
         vise+= tw2->FT_ISENICM
         vout+= tw2->FT_OUTRICM
         dbskip()
      enddo
      @li,050 psay vqua picture "@E 999,999,999.99"
      @li,067 psay vvlr picture "@E 999,999,999.99"
      @li,084 psay vicm picture "@E 999,999,999.99"
      @li,101 psay vise picture "@E 999,999,999.99"
      @li,118 psay vout picture "@E 999,999,999.99"
      li++
      vapqtd+=vqua
      vapvlr+=vvlr
      vapicm+=vicm
      vapise+=vise
      vapout+=vout
   enddo
   @li,016 Psay "TOTAIS =========>"
   @li,050 Psay VAPQTD picture "@E 999,999,999.99"
   @li,067 Psay VAPVLR picture "@E 999,999,999.99"
   @li,084 Psay VAPICM picture "@E 999,999,999.99"
   @li,101 Psay VAPISE picture "@E 999,999,999.99"
   @li,118 Psay VAPOUT picture "@E 999,999,999.99"
   li+=2
   vgeqtd+=vapqtd
   vgevlr+=vapvlr
   vgeicm+=vapicm
   vgeise+=vapise
   vgeout+=vapout
   @li,016 Psay "TOTAL  GERAL ===>"
   @li,050 Psay VgeQTD picture "@E 999,999,999.99"
   @li,067 Psay VgeVLR picture "@E 999,999,999.99"
   @li,084 Psay VgeICM picture "@E 999,999,999.99"
   @li,101 Psay VgeISE picture "@E 999,999,999.99"
   @li,118 Psay VgeOUT picture "@E 999,999,999.99"
   roda()
   DBSelectArea("TW1")
   DBCloseArea()
   DBSelectArea("TW2")
   DBCloseArea()
Return
//**********************************************************

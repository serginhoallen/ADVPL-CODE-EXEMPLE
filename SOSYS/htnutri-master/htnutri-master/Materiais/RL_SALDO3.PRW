//{HT} ================================================================================
//{HT} 000011 = User Function H00202
//{HT} 000118 = Static Function H0020201()
//{HT} 000183 = User Function SALDOB2
//{HT} 000239 = Static Function SALDOB2R()
//{HT} 000302 = User Function SAIGRPVEN
//{HT} 000360 = Static Function SAIGRPR()
//{HT} 000413 = static function prgsaigrp
//{HT} ================================================================================
#Include "PROTHEUS.CH"
User Function H00202
   //=====================================================//
   //NOMEAR: RL_SALDO3.PRW
   //NOMEFU: H00202
   //INICIO:
   //APL001: SALDO EM PODER DE TERCEIROS SIMPLIFICADO
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private aLinha       := {}
   Private cDesc1       := "Estoque em Poder de Terceiros"
   Private cDesc2       := ""
   Private cDesc3       := ""
   Private cPict        := ""
   Private Imprime      := .T.
   Private aOrd    := {}
   Private nLin         := 80
   Private Li           := 80
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private limite       := 80
   Private tamanho      := "P"
   Private nomeprog     := "H_002"
   Private nTipo        := 18
   Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 }
   Private nLastKey     := 0
   Private cPerg        := "H00202"
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private M_Pag        := 01
   Private wnrel        := "H00202"
   Private cString      := "SB6"
   Private titulo       := "Estoque em Poder de Terceiros"
   Private Cabec1       := ""
   Private Cabec2       := ""
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek( cPerg  )
      RecLock("SX1",.T.)
      Replace X1_GRUPO With cPerg,;
      X1_ORDEM   With "01"       ,X1_PERGUNT With "Filial..........:",X1_VARIAVL With "mv_ch1"           ,;
      X1_TIPO    With "C"        ,X1_TAMANHO With 2                  ,X1_VAR01   With "MV_PAR01"         ,;
      X1_VALID   With "naovazio" ,X1_F3      With ""                 ,X1_GSC     With "G"
      MsUnlock()
      RecLock("SX1",.T.)
      Replace X1_GRUPO With cPerg,;
      X1_ORDEM   With "02"       ,X1_PERGUNT With "Cliente/Terceiro:",X1_VARIAVL With "mv_ch2"           ,;
      X1_TIPO    With "C"        ,X1_TAMANHO With 6                  ,X1_VAR01   With "MV_PAR02"         ,;
      X1_VALID   With "naovazio" ,X1_F3      With "SA1"              ,X1_GSC     With "G"
      MsUnlock()
      RecLock("SX1",.T.)
      Replace X1_GRUPO With cPerg,;
      X1_ORDEM   With "03"       ,X1_PERGUNT With "NF Emitida de...:",X1_VARIAVL With "mv_ch3"           ,;
      X1_TIPO    With "D"        ,X1_TAMANHO With 8                  ,X1_VAR01   With "MV_PAR03"         ,;
      X1_VALID   With "naovazio" ,X1_F3      With ""                 ,X1_GSC     With "G"
      MsUnlock()
      RecLock("SX1",.T.)
      Replace X1_GRUPO With cPerg,;
      X1_ORDEM   With "04"       ,X1_PERGUNT With "NF Emitida Até..:",X1_VARIAVL With "mv_ch4"           ,;
      X1_TIPO    With "D"        ,X1_TAMANHO With 8                  ,X1_VAR01   With "MV_PAR04"         ,;
      X1_VALID   With "naovazio" ,X1_F3      With ""                 ,X1_GSC     With "G"
      MsUnlock()
      RecLock("SX1",.T.)
      Replace X1_GRUPO With cPerg,;
      X1_ORDEM   With "05"       ,X1_PERGUNT With "NF Especifica...:",X1_VARIAVL With "mv_ch5"           ,;
      X1_TIPO    With "C"        ,X1_TAMANHO With 9                  ,X1_VAR01   With "MV_PAR05"         ,;
      X1_VALID   With ""         ,X1_F3      With ""                 ,X1_GSC     With "G"
      MsUnlock()
      RecLock("SX1",.T.)
      Replace X1_GRUPO With cPerg,;
      X1_ORDEM   With "06"       ,X1_PERGUNT With "Produto.........:",X1_VARIAVL With "mv_ch6"           ,;
      X1_TIPO    With "C"        ,X1_TAMANHO With 7                  ,X1_VAR01   With "MV_PAR06"         ,;
      X1_VALID   With ""         ,X1_F3      With "SB1"              ,X1_GSC     With "G"
      MsUnlock()
   EndIF
   Pergunte(cPerg ,.F.)
   cFilial :=mv_par01
   cCodCli :=upper(mv_par02)
   cNomCli :=Posicione("SA1", 1, xFilial("SA1") + cCodCli, "A1_NOME")
   cDataIni:=dtos(mv_par03)
   cDataFim:=dtos(mv_par04)
   cNotaFis:=padl(alltrim(mv_par05),9,"0")
   cCodProd:=padl(alltrim(mv_par06),7,"0")
   Cabec1  :="[Filial "+cFilial+"][De "+cDataIni+" Ate "+cDataFim+"]["+cCodCli+" "+cNomCli+"]"
   DbSelectArea(cString)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   EndIf
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   DbSelectArea("SB6")
   DbSetOrder(1)
   RptStatus({|| H0020201() },"Imprimindo.. ","Aguarde.." )
   If aReturn[5] == 1
      ourspool(wnrel)
   Endif
   MS_FLUSH()
Return
//*******************************************************
Static Function H0020201()
   Local vjafoi, vqtdtod, vvlrtot, vcabnf, vqtdnf:=0
   DbSelectArea("SB6")
   SetRegua( RecCount() )
   cQuery := "SELECT B6.B6_DOC, B6.B6_EMISSAO, B6.B6_PRODUTO, B1.B1_CLASFUM, SUM(B6.B6_QUANT) AS QTD_KG, "
   cQuery += "SUM(B6.B6_QUANT*B6.B6_PRUNIT) AS CUSTOM "
   cQuery += "FROM SB6010 B6 "
   cQuery += "INNER JOIN SB1010 B1 ON (B6.B6_PRODUTO=B1.B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
   cQuery += "WHERE B6.D_E_L_E_T_<>'*' "
   cQuery += " AND B6_FILIAL='"+cFilial+"' "
   if !empty(cCodCli)
      cQuery += " AND B6.B6_CLIFOR='" +cCodCli +"' "
   endif
   if cNotaFis<>"000000000"
      cQuery += " AND B6.B6_DOC='"    +cNotaFis+"' "
   endif
   if cCodProd<>"0000000"
      cQuery += " AND B6.B6_PRODUTO='"+cCodProd+"' "
   endif
   cQuery += " AND B6.B6_EMISSAO>='"+cDataIni+"' "
   cQuery += " AND B6.B6_EMISSAO<='"+cDataFim+"' "
   cQuery += " AND B6.B6_TIPO='E' "
   cQuery += "GROUP BY B6.B6_DOC, B6.B6_EMISSAO, B6.B6_PRODUTO, B1.B1_CLASFUM "
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PHM",.T.,.T.)
   vjafoi:=.f.
   vcabnf:=phm->b6_doc
   cabec2:="Emissao      Nota Fis   Produto   Classe  Quantidade  PrecoM    VlrTotal"
   vvlrtot:=vqtdtot:=vqtdnf:=0
   While !Eof()
      If Li > 60
         Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
         vjafoi:=.f.
      EndIf
      if !vjafoi
         @li, 00 PSAY stod(phm->b6_emissao)
         @li, 12 PSAY phm->b6_doc
         vjafoi:=.t.
      endif
      @li, 24 PSAY phm->b6_produto
      @li, 36 PSAY phm->b1_clasfum
      @li, 41 PSAY phm->qtd_kg    picture "@E 999,999.99"
      @li, 53 PSAY phm->custom/phm->qtd_kg picture "@E 999,999.99"
      @li, 65 PSAY phm->custom    picture "@E 999,999.99"
      vqtdnf +=phm->qtd_kg
      vvlrtot+=phm->custom
      vqtdtot+=phm->qtd_kg
      li++
      dbskip()
      if vcabnf<>phm->b6_doc .or. eof()
         @li, 40 PSAY vqtdnf picture "@E 999,999.99"
         li++
         @li, 00 PSAY __PrtThinLine()
         li++
         vqtdnf:=0
         vcabnf :=phm->b6_doc
         vjafoi :=.f.
      endif
   enddo
   @li, 38 PSAY vqtdtot picture "@E 9,999,999.99"
   @li, 62 PSAY vvlrtot picture "@E 9,999,999.99"
   dbselectarea("PHM")
   dbclosearea()
return
//***************************************************
User Function SALDOB2
   //=====================================================//
   //NOMEAR: RL_SALDO3.PRW
   //NOMEFU: SALDOB2
   //INICIO:
   //APL001: SALDO ATUAL (B2) AGRUPADO POR B1_GRPVEN
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private aLinha       := {}
   Private cDesc1       := "SALDO ATUAL (B2) AGRUPADO POR B1_GRPVEN"
   Private cDesc2       := "LISTA ARMAZENS 01, 02 E 04"
   Private cDesc3       := ""
   Private cPict        := ""
   Private Imprime      := .T.
   Private aOrd    := {}
   Private nLin         := 80
   Private Li           := 80
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private limite       := 80
   Private tamanho      := "M"
   Private nomeprog     := "SALDOB2"
   Private nTipo        := 18
   Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 }
   Private nLastKey     := 0
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private M_Pag        := 01
   Private wnrel        := "SALDOB2"
   Private cString      := "SB2"
   Private titulo       := "SALDO ATUAL (B2) AGRUPADO POR B1_GRPVEN"
   Private Cabec1       := ""
   Private Cabec2       := ""
   Private cPerg   := ""
   DbSelectArea(cString)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   EndIf
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| SALDOB2R() },"Imprimindo.. ","Aguarde.." )
   If aReturn[5] == 1
      ourspool(wnrel)
   Endif
   MS_FLUSH()
Return
//*******************************************************
Static Function SALDOB2R()
   cQuery := "SELECT B1_GRPVEN, B1_COD, B1_ESPECIF, B2_LOCAL, B2_QATU*B1_PESO AS PESO"
   cQuery += " FROM SB2010 B2 "
   cQuery += " INNER JOIN SB1010 B1 ON (B2_FILIAL=B1_FILIAL AND B2_COD=B1_COD AND B1.D_E_L_E_T_=' ') "
   cQuery += " WHERE B2_FILIAL='"+xFilial("SB2")+"' "
   cQuery += " AND B2.D_E_L_E_T_=' ' AND B2_QATU<>0"
   cQuery += " AND B2_LOCAL IN ('01','02','04') AND B1_GRPVEN<>'' "
   cQuery += " ORDER BY B1_GRPVEN, B1_ESPECIF, B2_LOCAL "
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"B2T",.T.,.T.)
   While !Eof()                            // laco do arquivo
      aadd(alinha,{B2T->b1_grpven,0,0,0,0})
      posgrp:=len(alinha)
      vgrpven1:=B2T->b1_grpven
      do while !eof() .and. vgrpven1==B2T->b1_grpven     // laco do grupo
         aadd(alinha,{"   "+left(b2t->b1_cod,10)+LEFT(b2t->b1_ESPECIF,30),0,0,0,0})
         posprd:=len(alinha)
         vgrpven2:=b2t->b1_grpven+LEFT(b2t->b1_ESPECIF,30)
         do while !eof() .and. vgrpven2==b2t->b1_grpven+LEFT(b2t->b1_ESPECIF,30) // laco do produto
            if b2t->b2_local='01'
               alinha[posgrp][2]+=B2T->peso
               alinha[posprd][2]+=B2T->peso
            elseif  b2t->b2_local='02'
               alinha[posgrp][3]+=B2T->peso
               alinha[posprd][3]+=B2T->peso
            elseif  b2t->b2_local='04'
               alinha[posgrp][4]+=B2T->peso
               alinha[posprd][4]+=B2T->peso
            endif
            dbskip()
         enddo
      enddo
   enddo
   for i:=1 to len(alinha)
      If Li > 58
         Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
         li:=8
         @li,005 psay "SALDO ATUAL EM ESTOQUE EM : "+DTOC(date())+" AS "+time()+" HORAS.              >>>>>    EM KG   <<<<<"
         LI++
         @LI,005 PSAY "GRUPO/PRODUTO"
         @LI,052 PSAY "01=PA/MP ATIVO"
         @LI,072 PSAY "02=AMOSTRAS"
         @LI,092 PSAY "04=PRE-EMBALADO"
         @LI,112 PSAY "TOTAL"
         li++
         @LI,00 PSAY REPLICATE("-",130)
         LI++
      EndIf
      if left(alinha[i][1],1)<>" "
         @LI,00 PSAY REPLICATE("-",130)
         LI++
      endif
      @LI,005 PSAY alinha[i][1]
      @LI,052 PSAY alinha[i][2] picture "@E 999,999,999"
      @LI,072 PSAY alinha[i][3] picture "@E 999,999,999"
      @LI,092 PSAY alinha[i][4] picture "@E 999,999,999"
      @LI,112 PSAY alinha[i][2]+alinha[i][3]+alinha[i][4] picture "@E 999,999,999"
      li++
   next
   DBSELECTAREA("B2T")
   dbclosearea()
return
//**************************************************************************************************
User Function SAIGRPVEN
   //=====================================================//
   //NOMEAR: RL_SALDO3.PRW
   //NOMEFU: SALDOB2
   //INICIO:
   //APL001: SAIDAS AGRUPADO POR B1_GRPVEN
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private aLinha       := {}
   Private cDesc1       := "SAIDAS (D2) AGRUPADO POR B1_GRPVEN"
   Private cDesc2       := ""
   Private cDesc3       := ""
   Private cPict        := ""
   Private Imprime      := .T.
   Private aOrd    := {}
   Private nLin         := 80
   Private Li           := 80
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private limite       := 80
   Private tamanho      := "M"
   Private nomeprog     := "SAIGRPVEN"
   Private nTipo        := 18
   Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 }
   Private nLastKey     := 0
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private M_Pag        := 01
   Private wnrel        := "SAIGRPVEN"
   Private cPerg   := "SAIGRPVEN"
   Private cString      := "SD2"
   Private titulo       := "SAIDAS (D2) AGRUPADO POR B1_GRPVEN"
   Private Cabec1       := ""
   Private Cabec2       := ""
   prgsaigrp()
   pergunte(cPerg)
   DbSelectArea(cString)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   EndIf
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| SAIGRPR() },"Imprimindo.. ","Aguarde.." )
   If aReturn[5] == 1
      ourspool(wnrel)
   Endif
   MS_FLUSH()
Return
//*******************************************************
Static Function SAIGRPR()
   cQuery := "SELECT D2_COD, D2_TES, F4_ESTOQUE, B1_GRPVEN, B1_COD, B1_ESPECIF, D2_QUANT*B1_PESO AS PESO"
   cQuery += " FROM SD2010 D2 "
   cQuery += " INNER JOIN SF4010 F4 ON (D2_TES=F4_CODIGO AND D2_FILIAL=F4_FILIAL AND F4_ESTOQUE='S' AND F4.D_E_L_E_T_=' ')"
   cQuery += " INNER JOIN SB1010 B1 ON (D2_FILIAL=B1_FILIAL AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ' AND B1_GRPVEN<>'') "
   cQuery += " WHERE D2_FILIAL='"+xFilial("SD2")+"' "
   cQuery += " AND D2.D_E_L_E_T_=' '"
   cQuery += " AND D2_EMISSAO>='"+DTOS(MV_PAR01)+"'"
   cQuery += " AND D2_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cQuery += " ORDER BY B1_GRPVEN, B1_ESPECIF"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"B2T",.T.,.T.)
   While !Eof()                            // laco do arquivo
      aadd(alinha,{B2T->b1_grpven,0,0,0,0})
      posgrp:=len(alinha)
      vgrpven1:=B2T->b1_grpven
      do while !eof() .and. vgrpven1==B2T->b1_grpven     // laco do grupo
         aadd(alinha,{"   "+B2T->D2_COD+LEFT(B2T->b1_ESPECIF,30),0,0,0,0})
         posprd:=len(alinha)
         vgrpven2:=b2t->b1_grpven+LEFT(b2t->b1_ESPECIF,30)
         do while !eof() .and. vgrpven2==b2t->b1_grpven+LEFT(b2t->b1_ESPECIF,30) // laco do produto
            alinha[posgrp][2]+=B2T->peso
            alinha[posprd][2]+=B2T->peso
            dbskip()
         enddo
      enddo
   enddo
   for i:=1 to len(alinha)
      If Li > 58
         Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
         li:=8
         @li,005 psay "SAIDAS DE : "+DTOC(MV_PAR01)+" ATE "+DTOC(MV_PAR02)+"     -      DEVOLUÇÕES NÃO SÃO DESCONTADAS !"
         LI++
         @LI,005 PSAY "GRUPO/PRODUTO"
         @LI,060 PSAY "01=PA/MP ATIVO"
         li++
         @LI,00 PSAY REPLICATE("-",130)
         LI++
      EndIf
      if left(alinha[i][1],1)<>" "
         @LI,00 PSAY REPLICATE("-",130)
         LI++
      endif
      if MV_PAR03==1 .or. (MV_PAR03==2 .AND. left(alinha[i][1],1)<>" ")
         @LI,005 PSAY alinha[i][1]
         @LI,060 PSAY alinha[i][2] picture "@E 999,999,999"
         li++
      ENDIF
   next
   dbselectarea("B2T")
   dbclosearea()
return
//**************************************************************************************************
static function prgsaigrp
   Local nn
   Local aPerg :={}
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3 Def01       Def02          Def03             Def04     Def05 Validaçao
   aAdd( aPerg , { "01", "Data Emissao DE..?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," ", " " ,""   ,""   })
   aAdd( aPerg , { "02", "Data Emissao ATE.?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,""    , "       "  ,"          "  ,"            "  ,""            ," ", " " ,""   ,""   })
   aAdd( aPerg , { "03", "Detalha ?.........", "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C" ,""    , "Sim    "  ,"Nao       "  ,"            "  ,""            ," ", " " ,""   ,""   })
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
         X1_Def05   With aPerg[nn,14]
         MsUnlock()
      End
   Next
Return
//**********************************************************

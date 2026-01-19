#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE          cEol         CHR(13)+CHR(10)
#DEFINE          cSep         ";"

/*
###################################################################################
##Programa    # BNGPEM82        |Autor  | Adilson Silva      |Data | 25/03/2022  ##
###################################################################################
##Desc.       # Geração do Arquivo de Pedido dos Benefícios do Fornecedor Flash  ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
###################################################################################
*/

User Function BNGPEM82()   // U_BNGPEM82

Local bProcesso  := {|oSelf| fProcessa( oSelf )}

Private cCadastro  := "Pedido Benefícios Flash"
Private cPerg      := "BNGPEM82"
Private cDescricao

fAsrPerg()
Pergunte(cPerg,.F.)

cDescricao := "Rotina para gerar planilha em Excel com as informações do " + Chr(13) + Chr(10)
cDescricao += "pedido de compra dos benefícios do fornecedor Flash."

tNewProcess():New( "SRA" , cCadastro , bProcesso , cDescricao , cPerg,,,,,.T.,.f.  ) 	

Return

/*
###################################################################################
##Programa    # fProcessa       |Autor  | Adilson Silva      |Data | 25/03/2022  ##
###################################################################################
##Desc.       # Processamento Principal da Rotina                                ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### */
Static Function fProcessa( oSelf )

Local bIntegra    := { || MsgMeter( {|oMeter,oText,oDlg,lEnd| U_fMakeXml(aXmlCabec, aXmlDetail, .T.,cArquivo ,Nil , oMeter, oText, oDlg, @lEnd,.F. , , cPath) },"Integrando Planilha ao Excel...","Aguarde",.T.)}
Local lSetCentury := __SetCentury( "on" )
Local cPath       := ""
Local cArquivo    := ""
Local nTotReg     := 0
Local aInfo       := {}
Local aBenef      := {}
Local cOldFil     := "__cOldFil__"
Local cCodBen     := ""
Local nLenBenef   := 0
Local cCnpj       := ""
Local cCpf        := ""
Local cFone       := ""
Local cMatric     := ""
Local nPos        := 0
Local nX

Private cCodForn  := "007"

Private dDtRef, lReproc
Private cFilDe, cFilAte
Private cMatDe, cMatAte
Private cCcDe, cCcAte
Private cBen2Ger, cPerCalc
Private nTpFun

Private aXmlCabec  := {}
Private aXmlDetail := {}

Pergunte(cPerg,.F.)
 dDtRef   := mv_par01
 cFilDe   := mv_par02
 cFilAte  := mv_par03
 cMatDe   := mv_par04
 cMatAte  := mv_par05
 cCcDe    := mv_par06
 cCcAte   := mv_par07
 cPath    := Alltrim( mv_par08 )
 cPerCalc := mv_par09
 cBen2Ger := mv_par10
 lReproc  := mv_par11 == 1
 nTpFun   := mv_par12                        //  1=CLT - 2=PJ

cPath += If(Right(cPath,1) <> "\","\","")
If cFilDe == cFilAte
   cArquivo := "E" + cFilDe + "-PEDIDO_FLASH-"+MesAno(dDtRef) + "-" + If(nTpFun==1,"CLT","PJ") + ".xml"
Else
   cArquivo := "E" + Left(cFilDe,2) + "-PEDIDO_FLASH-"+MesAno(dDtRef) + "-" + If(nTpFun==1,"CLT","PJ") + ".xml"
EndIf

SRA->(dbSetOrder( 1 ))

If Left(cFilDe,2) <> Left(cFilAte,2)
   Aviso("ATENCAO","Somente pode ser gerada uma empresa por processamento. Por favor revise os parametros!",{"Sair"})
   Return
EndIf

// Monta o Cabecalho
fMtaCabec()

// Busca os Beneficios Programados
U_TxpBenef(@aBenef,.F.)

nLenBenef := Len(cBen2Ger)
For nX := 1 To nLenBenef Step 2
    cCodBen := SubStr(cBen2Ger,nX,2)
    If Empty(cCodBen) .Or. cCodBen == "**"
       Loop
    EndIf
    nPos := Ascan(aBenef,{|x| Left(x,2)==cCodBen})
    oSelf:IncRegua1( "Gerando Beneficio " + aBenef[nPos] )

    // Busca as Informacoes para Geracao da Planilha
    MsAguarde( {|| fMtaQuery(dDtRef,cCodBen)}, "Processando...", "Selecionando Registros no Servidor..." )

    If Select("WZT7") <= 0
       Loop
    EndIf

    dbSelectArea( "WZT7" )
    Count To nTotReg
    dbGoTop()
    oSelf:SetRegua2( nTotReg )
    Do While !Eof()
       SRA->(dbSeek( WZT7->(ZT7_FILIAL + ZT7_MAT) ))
       SRJ->(dbSeek( xFilial("SRJ",SRA->RA_FILIAL) + SRA->RA_CODFUNC ))
       CTT->(dbSeek( xFilial("CTT",SRA->RA_FILIAL) + SRA->RA_CC ))
       SRN->(dbSeek( xFilial("SRN",SRA->RA_FILIAL) + WZT7->ZT7_COD ))      
       ZT8->(dbSeek( xFilial("ZT8",SRA->RA_FILIAL) + WZT7->ZT7_COD ))      
       oSelf:IncRegua2( SRA->(RA_FILIAL + " " + RA_MAT + " " + RA_NOME) )

       If cOldFil <> WZT7->ZT7_FILIAL
          fInfo( @aInfo, WZT7->ZT7_FILIAL )
          cOldFil := WZT7->ZT7_FILIAL
       EndIf
      
       // Carrega as Variaveis
       cMatric := SRA->(RA_FILIAL + RA_MAT)
       cCnpj   := Transform(aInfo[8],'@R 99.999.999/9999-99')
       cCpf    := Transform(SRA->RA_CIC,'@R 999.999.999-99')
       cFone   := Alltrim(Str(Val(SRA->RA_DDDFONE),2)) + SRA->RA_TELEFON
       If "/" $ cFone  // Tem Dois Numeros
          cFone := SubStr(cFone,1,At("/",cFone)-1)
       EndIf
       cFone := Alltrim(cFone)
       cFone := If(Len(cFone) < 10, "", cFone)

       // Inclui o Registro no Array do Excel
       If ( nPos := Ascan(aXmlDetail,{|x| x[1]==cCnpj .And. x[4]==cMatric}) ) <= 0
          Aadd(aXmlDetail,{cCnpj,                                 ; // 01 - CNPJ
                           Alltrim(PadR(SRA->RA_NOME,40)),        ; // 02 - Nome
                           cCpf,                                  ; // 03 - CPF
                           cMatric,                               ; // 04 - Filial+Matricula
                           Alltrim(SRA->RA_EMAIL),                ; // 05 - Email
                           Alltrim(cFone),                        ; // 06 - Telefone
                           Alltrim(PadR(SRA->RA_CC,20)),          ; // 07 - Grupo Trabalho (Centro Custo)
                           0,                                     ; // 08 - Flexível
                           0,                                     ; // 09 - Premiacao no Cartão
                           0,                                     ; // 10 - Alimentacao
                           0,                                     ; // 11 - Refeicao
                           0,                                     ; // 12 - Alimentacao e Refeicao
                           0,                                     ; // 13 - Mobilidade
                           0,                                     ; // 14 - Premiacao Virtual
                           0,                                     ; // 15 - MultiBenefícios - Despesas
                           0,                                     ; // 16 - Auxilio Home Office
                           ""}                                    ) // 17 - TAGS
          nPos := Len(aXmlDetail)
       EndIf

       // Inclui os Valores na Planilha
       If cCodBen == "01"          // Vale Refeicao
          aXmlDetail[nPos,12] += WZT7->ZT7_TTVALE
       ElseIf cCodBen == "02"      // Vale Alimentacao
          aXmlDetail[nPos,12] += WZT7->ZT7_TTVALE
       ElseIf cCodBen $ "04"       // Auxilio Mobilidade (Combustivel)
          aXmlDetail[nPos,13] += WZT7->ZT7_TTVALE
       ElseIf cCodBen $ "05"       // Ajuda de Custo
          aXmlDetail[nPos,15] += WZT7->ZT7_TTVALE
       EndIf

       // Realiza Baixa dos Registros Processados     
       If cCodBen $ "01/02"      // Alimentacao / Refeicao
          dbSelectArea( "ZT7" )
          dbGoTo( WZT7->ZT7_RECNO )
          If !Eof() .And. !Bof()
             RecLock("ZT7",.F.)
              ZT7->ZT7_PEDIDO := "5"
             MsUnlock()
          EndIf
       ElseIf cCodBen $ "03/04/05"  // Transporte / Combustivel / Ajuda Custo
          dbSelectArea( "ZTB" )
          dbGoTo( WZT7->ZT7_RECNO )
          If !Eof() .And. !Bof()
             RecLock("ZTB",.F.)
              ZTB->ZTB_PEDIDO := "5"
             MsUnlock()
          EndIf
       EndIf

       dbSelectArea( "WZT7" )
       dbSkip()
    EndDo
    WZT7->(dbCloseArea())

Next nX

// Converte os Campos Numericos (Decimais Separadas por Ponto)
Aeval(aXmlDetail,{|x| x[10] := If(x[10] > 0, Transform(x[10],'@E 9999999.99'), ""),   ;
                      x[11] := If(x[11] > 0, Transform(x[11],'@E 9999999.99'), ""),   ;
                      x[12] := If(x[12] > 0, Transform(x[12],'@E 9999999.99'), ""),   ;
                      x[13] := If(x[13] > 0, Transform(x[13],'@E 9999999.99'), ""),   ;
                      x[14] := If(x[14] > 0, Transform(x[14],'@E 9999999.99'), ""),   ;
                      x[15] := If(x[15] > 0, Transform(x[15],'@E 9999999.99'), ""),   ;
                      x[16] := If(x[16] > 0, Transform(x[16],'@E 9999999.99'), ""),   ;
                      x[17] := If(x[17] > 0, Transform(x[17],'@E 9999999.99'), ""),   ;
                      x[18] := If(x[18] > 0, Transform(x[18],'@E 9999999.99'), ""),   ;
                      x[19] := If(x[19] > 0, Transform(x[19],'@E 9999999.99'), ""),   ;
                      x[20] := If(x[20] > 0, Transform(x[20],'@E 9999999.99'), ""),   ;
                      x[21] := If(x[21] > 0, Transform(x[21],'@E 9999999.99'), ""),   ;
                      x[22] := If(x[22] > 0, Transform(x[22],'@E 9999999.99'), ""),   ;
                      x[23] := If(x[23] > 0, Transform(x[23],'@E 9999999.99'), ""),   ;
                      x[24] := If(x[24] > 0, Transform(x[24],'@E 9999999.99'), "")}   )

If Len( aXmlDetail ) > 0
   Eval( bIntegra )
EndIf

If !lSetCentury
   __SetCentury( "off" )
EndIf

Return

/*
###################################################################################
##Programa    # fMtaCabec       |Autor  | Adilson Silva      |Data | 25/03/2022  ##
###################################################################################
##Desc.       #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### */
Static Function fMtaCabec()

Local cMoeda := "(" + mv_simb1 + ")"

Aadd(aXmlCabec,{ "CNPJ", "" })                                             // 01 - 
Aadd(aXmlCabec,{ "NOME COMPLETO", "" })                                    // 02 - 
Aadd(aXmlCabec,{ "CPF", "" })                                              // 03 - 
Aadd(aXmlCabec,{ "IDENTIFICACAO ADICIONAL", "0000000000" })                // 04 - 
Aadd(aXmlCabec,{ "E-MAIL", "" })                                           // 05 - 
Aadd(aXmlCabec,{ "TELEFONE CELULAR", "" })                                 // 06 - 
Aadd(aXmlCabec,{ "GRUPO DE TRABALHO (OPCIONAL)", "" })                     // 07 - 
Aadd(aXmlCabec,{ "FLEXIVEL "+cMoeda, "" })                                 // 08 - 
Aadd(aXmlCabec,{ "PREMIACAO NO CARTAO "+cMoeda, "" })                      // 09 - 
Aadd(aXmlCabec,{ "ALIMENTACAO "+cMoeda, "" })                              // 10 - 
Aadd(aXmlCabec,{ "REFEICAO "+cMoeda, "" })                                 // 11 - 
Aadd(aXmlCabec,{ "ALIMENTACAO E REFEICAO "+cMoeda, "" })                   // 12 - 
Aadd(aXmlCabec,{ "MOBILIDADE "+cMoeda, "" })                               // 13 - 
Aadd(aXmlCabec,{ "PREMIACAO VIRTUAL "+cMoeda, "" })                        // 14 - 
Aadd(aXmlCabec,{ "MULTIBENEFICIOS - DESPESAS "+cMoeda, "" })               // 15 - 
Aadd(aXmlCabec,{ "AUXILIO HOME OFFICE "+cMoeda, "" })                      // 16 - 
Aadd(aXmlCabec,{ "TAGS", "" })                                             // 17 - 
 
Return

/*
###################################################################################
##Programa    # TxpBenef        |Autor  | Adilson Silva      |Data | 25/03/2022  ##
###################################################################################
##Desc.       # Executa a Query Principal da Rotina                              ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### 
*/

User Function TxpBenef(aBenef, lSelect)

Local cTitulo    := "Beneficios"
Local MvParDef   := ""
Local l1Elem     := .F.
Local MvPar      := Nil

DEFAULT aBenef   := {}
DEFAULT lSelect  := .T.

aAdd( aBenef , "01 - Vale Refeicao" )
aAdd( aBenef , "02 - Vale Alimentacao" )
aAdd( aBenef , "03 - Vale Transporte" )
aAdd( aBenef , "04 - Auxilio Mobilidade" )
aAdd( aBenef , "05 - Ajuda de Custo" )
aAdd( aBenef , "06 - Auxilio Saude" )
aAdd( aBenef , "07 - Auxilio Bem-Estar" )
aAdd( aBenef , "08 - Auxilio Educacao" )
aAdd( aBenef , "09 - Auxilio Cultura" )
aAdd( aBenef , "10 - Premiacao" )
aAdd( aBenef , "11 - Auxilio Home Office" )
MvParDef := "0102030405060708091011"

If lSelect
   MvPar  := &(Alltrim(ReadVar()))
   mvRet  := Alltrim(ReadVar())

   If f_Opcoes(@MvPar,cTitulo,aBenef,MvParDef,12,49,l1Elem,2,999)
      &MvRet := MvPar
   EndIf
EndIf

Return()

/*
###################################################################################
##Programa    # fMtaQuery       |Autor  | Adilson Silva      |Data | 25/03/2022  ##
###################################################################################
##Desc.       # Executa a Query Principal da Rotina                              ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### */
Static Function fMtaQuery(dDtRef,cGerBen)

Local cTpTransp := ""
Local cQuery    := ""

If cGerBen $ "03/04/05"   // Vale Transporte / Auxilio Mobilidade (Combustivel) / Ajuda de Custo
   If cGerBen == "03"          //  03=Vale Transporte (01)
      cTpTransp := "01"
   ElseIf cGerBen == "04"      //  04=Vale Combustivel (03)
      cTpTransp := "03"
   ElseIf cGerBen == "05"      //  05=Ajuda de Custo (05)
      cTpTransp := "05"
   EndIf

   cQuery := " SELECT ZTB.ZTB_FILIAL AS ZT7_FILIAL," + cEol
   cQuery += "        ZTB.ZTB_MAT AS ZT7_MAT," + cEol
   cQuery += "        ZTB.ZTB_COD AS ZT7_COD," + cEol
   cQuery += "        ZTB.ZTB_DIACAL AS ZT7_DIACAL," + cEol
   cQuery += "        ZTB.ZTB_QDEDIA AS ZT7_QDEDIA," + cEol
   cQuery += "        ZTB.ZTB_QDEVAL AS ZT7_QDEVAL," + cEol
   cQuery += "        ZTB.ZTB_VLVALE AS ZT7_VLVALE," + cEol
   cQuery += "        ZTB.ZTB_TTVALE AS ZT7_TTVALE," + cEol
   cQuery += "        ZTB.ZTB_VLDIFE AS ZT7_VLDIFE," + cEol
   cQuery += "        ZTB.ZTB_DESC AS ZT7_DESC," + cEol
   cQuery += "        SRN.RN_FORN AS ZT7_FORN," + cEol
   cQuery += "        SRA.RA_CC AS ZT7_CC," + cEol
   cQuery += "        ZTB.R_E_C_N_O_ AS ZT7_RECNO" + cEol
   cQuery += " FROM " + RetSqlName( "ZTB" ) + " ZTB" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZTB.ZTB_FILIAL AND SRA.RA_MAT = ZTB.ZTB_MAT" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_FILIAL = SRA.RA_FILIAL AND CTT.CTT_CUSTO = SRA.RA_CC" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRN" ) + " SRN ON ZTB.ZTB_COD = SRN.RN_COD AND SRN.RN_FILIAL = SUBSTRING(SRA.RA_FILIAL,1,2)" + cEol
   cQuery += " WHERE  ZTB.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRN.D_E_L_E_T_ <> '*'" + cEol
   If nTpFun == 1       // CLT
      cQuery += "    AND SRA.RA_FILIAL  BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
   ElseIf nTpFun == 2   // PJ
      cQuery += "    AND SRA.RA_FITIPEN BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
   EndIf
   cQuery += "    AND ZTB.ZTB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
   cQuery += "    AND ZTB.ZTB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
   cQuery += "    AND ZTB.ZTB_DATARQ = '" + MesAno(dDtRef) + "'" + cEol
   cQuery += "    AND ZTB.ZTB_STATUS = '1'" + cEol
   cQuery += "    AND ZTB.ZTB_TTVALE > 0" + cEol
   cQuery += "    AND SRA.RA_SITFOLH <> 'D'" + cEol
   cQuery += "    AND SRN.RN_FORN = '" + cCodForn + "'" + cEol
   cQuery += "    AND SRN.RN_TPBEN = '" + cTpTransp + "'" + cEol
   cQuery += "    AND ZTB.ZTB_PERIOD = '" + cPerCalc + "'" + cEol
   If lReproc
      cQuery += " AND ZTB.ZTB_PEDIDO IN ('1','5')" + cEol		// 1=Pedido Compra - 2=Pagto Folha - 3=Pagto Adto - 4=Gerar CNAB - 5=Pedido Efetuado - 6=CNAB Gerado
   Else
      cQuery += " AND ZTB.ZTB_PEDIDO = '1'" + cEol
   EndIf
ElseIf cGerBen $ "01/02"  // Vale Refeicao / Vale Alimentacao
   cQuery := " SELECT ZT7.ZT7_FILIAL," + cEol
   cQuery += "        ZT7.ZT7_MAT," + cEol
   cQuery += "        ZT7.ZT7_COD," + cEol
   cQuery += "        ZT7.ZT7_DIACAL," + cEol
   cQuery += "        0 AS ZT7_QDEDIA," + cEol
   cQuery += "        0 AS ZT7_QDEVAL," + cEol
   cQuery += "        ZT7.ZT7_VLVALE," + cEol
   cQuery += "        ZT7.ZT7_TTVALE," + cEol
   cQuery += "        0 AS ZT7_VLDIFE," + cEol
   cQuery += "        ZT8.ZT8_DESC AS ZT7_DESC," + cEol
   cQuery += "        ZT8.ZT8_FORN AS ZT7_FORN," + cEol
   cQuery += "        SRA.RA_CC AS ZT7_CC," + cEol
   cQuery += "        ZT7.R_E_C_N_O_ AS ZT7_RECNO" + cEol
   cQuery += " FROM " + RetSqlName( "ZT7" ) + " ZT7" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZT7.ZT7_FILIAL AND SRA.RA_MAT = ZT7.ZT7_MAT" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_FILIAL = SRA.RA_FILIAL AND CTT.CTT_CUSTO = SRA.RA_CC" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZT8" ) + " ZT8 ON ZT7.ZT7_COD = ZT8.ZT8_COD" + cEol
   cQuery += " WHERE  ZT7.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZT8.D_E_L_E_T_ <> '*'" + cEol
   If nTpFun == 1       // CLT
      cQuery += "    AND SRA.RA_FILIAL  BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
   ElseIf nTpFun == 2   // PJ
      cQuery += "    AND SRA.RA_FITIPEN BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
   EndIf
   cQuery += "    AND ZT7.ZT7_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
   cQuery += "    AND ZT7.ZT7_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
   cQuery += "    AND ZT7.ZT7_DATARQ = '" + MesAno(dDtRef) + "'" + cEol
   cQuery += "    AND ZT7.ZT7_STATUS = '1'" + cEol
   cQuery += "    AND ZT7.ZT7_TTVALE > 0" + cEol
   cQuery += "    AND SRA.RA_SITFOLH <> 'D'" + cEol
   cQuery += "    AND ZT8.ZT8_FORN = '" + cCodForn + "'" + cEol
   cQuery += "    AND ZT7.ZT7_TIPO = '" + Right(cGerBen,1) + "'" + cEol  		// 1=Vale Refeicao - 2=Vale Alimentacao + cEol
   cQuery += "    AND ZT7.ZT7_PERIOD = '" + cPerCalc + "'" + cEol
   If lReproc
      cQuery += " AND ZT7.ZT7_PEDIDO IN ('1','5')" + cEol		// 1=Pedido Compra - 2=Pagto Folha - 3=Pagto Adto - 4=Gerar CNAB - 5=Pedido Efetuado - 6=CNAB Gerado
   Else
      cQuery += " AND ZT7.ZT7_PEDIDO = '1'" + cEol
   EndIf
EndIf

If !Empty(cQuery)
   cQuery += " ORDER BY 1, 2, 3" + cEol

   cQuery := ChangeQuery( cQuery )
   TCQuery cQuery New Alias "WZT7"
   TcSetField( "WZT7" , "ZT7_QDEDIA" , "N", 03, 0 )
   TcSetField( "WZT7" , "ZT7_DIACAL" , "N", 03, 0 )
   TcSetField( "WZT7" , "ZT7_QDEVAL" , "N", 03, 0 )
   TcSetField( "WZT7" , "ZT7_VLVALE" , "N", 12, 2 )
   TcSetField( "WZT7" , "ZT7_TTVALE" , "N", 12, 2 )
   TcSetField( "WZT7" , "ZT7_VLDIFE" , "N", 12, 2 )
   TcSetField( "WZT7" , "ZT7_RECNO"  , "N", 12, 0 )
EndIf

Return

/*
###################################################################################
##Programa    # fAsrPerg        |Autor  | Adilson Silva      |Data | 25/03/2022  ##
###################################################################################
##Desc.       # Perguntas da Rotina                                              ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
################################################################################### */

Static Function fAsrPerg()

Local aRegs := {}
Local Fi    := FWSizeFilial()

// Verifica a Criacao do Grupo de Consultas F3
// Parametro 1 --> Nome da Consulta Padrao
// Parametro 2 --> Ordem para Retorno do Conteudo (MV_PAR??)
// Parametro 3 --> Tipo do Retorno (1=Arquivos - 2=Pastas)
// Parametro 4 --> Ordem para Retorno do 2o Conteudo (MV_PAR??)
// Parametro 5 --> Indica se Deve Recriar Pergunta da Pesquisa de Arquivos
U_fUPath( "BGPP12" , 08, 2, 00, .T. )

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{ cPerg,'01','Data Referencia ?            ','','','mv_ch1','D',08,0,0,'G','NaoVazio     ','mv_par01','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'02','Filial De ?                  ','','','mv_ch2','C',Fi,0,0,'G','             ','mv_par02','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
aAdd(aRegs,{ cPerg,'03','Filial Ate ?                 ','','','mv_ch3','C',Fi,0,0,'G','NaoVazio     ','mv_par03','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
aAdd(aRegs,{ cPerg,'04','Matricula De ?               ','','','mv_ch4','C',06,0,0,'G','             ','mv_par04','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
aAdd(aRegs,{ cPerg,'05','Matricula Ate ?              ','','','mv_ch5','C',06,0,0,'G','NaoVazio     ','mv_par05','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
aAdd(aRegs,{ cPerg,'06','Centro Custo De ?            ','','','mv_ch6','C',09,0,0,'G','             ','mv_par06','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
aAdd(aRegs,{ cPerg,'07','Centro Custo Ate ?           ','','','mv_ch7','C',09,0,0,'G','NaoVazio     ','mv_par07','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
aAdd(aRegs,{ cPerg,'08','Local Geracao do Arquivo ?   ','','','mv_ch8','C',70,0,0,'G','NaoVazio     ','mv_par08','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'BGPP12','' })
aAdd(aRegs,{ cPerg,'09','Periodo a Processar ?        ','','','mv_ch9','C',01,0,0,'G','U_fBnfPer(1) ','mv_par09','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'10','Beneficios a Gerar  ?        ','','','mv_cha','C',22,0,0,'G','U_TxpBenef() ','mv_par10','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'11','Reprocessa Reg Ja Gerados ?  ','','','mv_chb','N',01,0,0,'C','             ','mv_par11','Sim              ','','','','','Nao              ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'12','Considerar no Pedido ?       ','','','mv_chc','N',01,0,0,'C','             ','mv_par12','CLT              ','','','','','PJ               ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
  
U_fValidPerg(aRegs,cPerg)

Return

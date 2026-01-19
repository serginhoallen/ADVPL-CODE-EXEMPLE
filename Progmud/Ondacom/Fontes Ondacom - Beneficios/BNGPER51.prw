#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE          cEol         Chr(13)+Chr(10)

/*
##################################################################################
##Programa    # BNGPER51        |Autor  | Adilson Silva      |Data | 19/08/2024 ##
##################################################################################
##Desc.       # Impressão dos Relatórios dos Benefícios                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPER51()

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Mapa dos Benefícios"
Local titulo         := "MAPA DOS BENEFÍCIOS"
Local nLin           := 80
Local Cabec1         := " FILIAL   C CUSTO    MAT     NOME                            CPF          TURNO  ESCALA  COD    DESCR VALE                 DIAS   TOTAL           VALOR         TOTAL         TOTAL        VALOR          PARTE"
Local Cabec2         := "                                                                                                                           VALE  DE VALES      UNITARIO     DOS VALES    DIFERENCAS      DESCONTO       EMPRESA"

Private aOrd         := { "Matricula", "Centro Custo", "Nome" } 
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private cPict        := ""
Private imprime      := .T.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "BNGPER51"
Private nTipo        := 15
Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "BNGPER51"
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "BNGPER51"
Private cString      := "SRA"

fAsrPerg()
pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)
If nLastKey == 27
   Return
EndIf

SetDefault(aReturn,cString)
If nLastKey == 27
   Return
EndIf

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*
##################################################################################
##Programa    # BNGPER51        |Autor  | Adilson Silva      |Data | 19/08/2024 ##
##################################################################################
##Desc.       # Impressão dos Relatórios dos Benefícios                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local bIntegra := { || MsgMeter( {|oMeter,oText,oDlg,lEnd| U_fMakeXml(aXmlCabec, aXmlDetail, .T., , , oMeter, oText, oDlg, @lEnd, , , ) },"Integrando Planilha ao Excel...","Aguarde",.T.)}
Local nOrdem   := aReturn[8]
Local lFirst   := .T.
Local nTotReg  := 0
Local dDtRef   := Ctod( "" )
Local cEscala  := ""
Local cDCalc   := ""
Local nDiaCal  := 0
Local nQdeVal  := 0
Local nVlVale  := 0
Local nTtVale  := 0
Local nAdic    := 0
Local nVlDife  := 0
Local nVlFunc  := 0
Local nVlEmpr  := 0
Local cPerCalc := ""

Local lExcel
Local nPos

Local cChaveMat, cChaveCc, cChaveFil
Local cChavQde

// Variaveis para Uso no Excel
Private aXmlCabec  := {}
Private aXmlDetail := {}

Private dAdmDe     := Ctod( "" )
Private dAdmAte    := Ctod( "" )
Private lEscalaSpa := U_fExistSx3( "PA_ESCBNF" )

Private cFilDe, cFilAte, cMatDe, cMatAte, cCcDe, cCcAte
Private cNomeDe, cNomeAte, cSit, cCat
Private lTotFunc, lTotCc, lTotFil, lTotEmpr, lQuebra
Private cProcess, cFilPrint
Private cTipStat, cTipPed

Private aTotFunc, aTotCc, aTotFil, aTotEmpr
Private aResFil, aResEmp, cCodFor
Private cOldFil, cOldCc, aInfo, cDescCc, cPeriodo
Private cPrtBen, cNumPed, lPedido

Pergunte(cPerg,.F.)
 dDtRef    := mv_par01
 cFilDe    := mv_par02
 cFilAte   := mv_par03
 cMatDe    := mv_par04
 cMatAte   := mv_par05
 cCcDe     := mv_par06
 cCcAte    := mv_par07
 cNomeDe   := mv_par08
 cNomeAte  := mv_par09
 dAdmDe    := mv_par10
 dAdmAte   := mv_par11
 cSit      := U_fSqlIN( mv_par12, 1 )
 cCat      := U_fSqlIN( mv_par13, 1 )
 cPeriodo  := mv_par14
 lTotFunc  := mv_par15 == 1
 lQuebra   := mv_par16 == 1
 lExcel    := mv_par17 == 1
 cCodFor   := mv_par18
 cTipPed   := U_fSqlIN( mv_par19, 1 )
 cTipStat  := Str(mv_par20,1)
 cPrtBen   := Str(mv_par21,1)       // 1=Transporte - 2=Combustivel - 3=Refeicao - 4=Alimentacao
 cNumPed   := mv_par22
 lPedido   := mv_par23 == 2         // 1=Completo - 2=Somente Pedido
 cPerCalc  := MesAno(dDtRef)

lTotCc    := .T.
lTotFil   := .T.
lTotEmpr  := .T.
 
cDCalc := If(Empty(cPeriodo),"Todos",cPeriodo)
Titulo := Alltrim( Titulo ) + " - " + If(cPrtBen=="1", "Vale Transporte", If(cPrtBen=="2", "Vale Combustivel", If(cPrtBen=="3", "Vale Refeicao", If(cPrtBen=="4", "Vale Alimentacao", ""))))
Titulo += " - " + Right(MesAno( dDtRef ),2) + "/" + Left(MesAno( dDtRef ),4) + " - Periodo: " + cDCalc

CTT->(dbSetOrder( 1 ))
SRA->(dbSetOrder( 1 ))
SR6->(dbSetOrder( 1 ))

// Monta o Cabeçalho da Planilha
fMtaCabec()

// Monta Query Principal
MsAguarde( {|| fMtaQuery( dDtRef, nOrdem )}, "Processando...", "Selecionado Registros no Banco de Dados..." )

dbSelectArea( "WZVB" )
Count To nTotReg
If nTotReg = 0
   Aviso("ATENCAO","Nao Existem Dados para Este Relatorio",{"Sair"})
   WZVB->(dbCloseArea())
   Return
EndIf

aTotFunc  := {0,0,0,"",0,0}
aTotCc    := {0,0,0,"",0,0}
aTotFil   := {0,0,0,"",0,0}
aTotEmpr  := {0,0,0,"",0,0}
aResFil   := {}
aResEmp   := {}
cChaveMat := "@@"
cChaveCc  := "@@"
cChaveFil := "@@"
aInfo     := {}
cDescCc   := ""

dbGoTop()
SetRegua( nTotReg )

If nOrdem == 1
   cChaveMat := WZVB->(ZVB_FILIAL + ZVB_MAT)
   cChaveFil := WZVB->ZVB_FILIAL
ElseIf nOrdem == 2
   cChaveMat := WZVB->(ZVB_FILIAL + ZVB_CC + ZVB_MAT)
   cChaveCc  := WZVB->(ZVB_FILIAL + ZVB_CC)
   cChaveFil := WZVB->ZVB_FILIAL
ElseIf nOrdem == 3
   cChaveMat := WZVB->(ZVB_FILIAL + ZVB_NOME)
   cChaveFil := WZVB->ZVB_FILIAL
EndIf
cOldFil  := "@@"
cOldCc   := "@@"
cChavQde := "@@"
Do While !Eof()
   IncRegua()
   
   If nLin > 58
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9
   EndIf

   CTT->(dbSeek( xFilial("CTT",SRA->RA_FILIAL) + WZVB->ZVB_CC ))
   SRA->(dbSeek( WZVB->(ZVB_FILIAL + ZVB_MAT) ))
   SR6->(dbSeek( xFilial("SR6",SRA->RA_FILIAL) + SRA->RA_TNOTRAB ))
   
   cEscala := If(!Empty(SRA->RA_ESCBNF), SRA->RA_ESCBNF, SR6->R6_ESCBNF)
   // Verifica a Escala no Cadastro das Regras de Apontamento
   If lEscalaSpa .And. !Empty( SRA->RA_REGRA )
      If SPA->(dbSeek( xFilial("SPA",SRA->RA_FILIAL) + SRA->RA_REGRA ))
         If !Empty( SPA->PA_ESCBNF )
            cEscala := SPA->PA_ESCBNF
         EndIf
      EndIf
   EndIf

   If lPedido
      U_fRetPedido(WZVB->ZVB_FILIAL,WZVB->ZVB_MAT,cPeriodo,cPerCalc,cNumPed,cPrtBen,@nDiaCal,@nQdeVal,@nVlVale,@nTtVale,@nAdic,@nVlDife,@nVlFunc,@nVlEmpr)
   EndIf

   If lFirst
      @ nLin,001 PSAY WZVB->ZVB_FILIAL
      @ nLin,010 PSAY Left(WZVB->ZVB_CC,9)
      @ nLin,021 PSAY WZVB->ZVB_MAT
      @ nLin,029 PSAY PadR(WZVB->ZVB_NOME,30)
      @ nLin,061 PSAY WZVB->ZVB_CIC
      @ nLin,075 PSAY WZVB->ZVB_TURNO
      @ nLin,083 PSAY WZVB->ZVB_ESCALA
      lFirst := .F.
   EndIf
   @ nLin,089 PSAY WZVB->ZVB_CODIGO + "-" + WZVB->ZVB_PERIOD
   @ nLin,096 PSAY PadR(WZVB->ZVB_DESC,25)
   @ nLin,124 PSAY Str( WZVB->ZVB_DIACAL,2 )
   @ nLin,131 PSAY Str( WZVB->ZVB_QDEVAL,4 )
   @ nLin,139 PSAY Transform(WZVB->ZVB_VLVALE,'@E 9,999,999.99')
   @ nLin,153 PSAY Transform(WZVB->(ZVB_TTVALE+ZVB_ADIC),'@E 9,999,999.99')
   @ nLin,167 PSAY Transform(WZVB->ZVB_VLDIFE,'@E 9,999,999.99')
   @ nLin,181 PSAY Transform(WZVB->ZVB_VLFUNC,'@E 9,999,999.99')
   @ nLin,195 PSAY Transform(WZVB->ZVB_VLEMPR,'@E 9,999,999.99')
   nLin++

   // Alimenta o Array do Excel
   Aadd(aXmlDetail,{ WZVB->ZVB_FILIAL,             ;  // 01-Filial
                     WZVB->ZVB_MAT,                ;  // 03-Matricula
                     WZVB->ZVB_CC,                 ;  // 02-Centro de Custo
                     WZVB->ZVB_NOME,               ;  // 04-Nome Funcionario
                     SRA->RA_CIC,                  ;  // 05-CPF
                     WZVB->ZVB_PERIOD,             ;  // 06-Periodo
                     WZVB->ZVB_CODIGO,             ;  // 07-Codigo Beneficio
                     WZVB->ZVB_DESC,               ;  // 08-Descricao Beneficio
                     WZVB->ZVB_DIACAL,             ;  // 09-Dias Utilizados
                     WZVB->ZVB_QDEVAL,             ;  // 10-Total de Vales
                     WZVB->ZVB_VLVALE,             ;  // 11-Valor Unitario
                     WZVB->(ZVB_TTVALE+ZVB_ADIC),  ;  // 12-Valor Total do Beneficio
                     WZVB->ZVB_VLFUNC,             ;  // 13-Custo do Funcionário
                     WZVB->ZVB_VLEMPR}             )  // 14-Custo da Empresa

   // Atualiza Totalizadores por Meio de Transporte - FILIAL
   If ( nPos := Ascan(aResFil,{|x| x[1]==WZVB->ZVB_CODIGO}) ) == 0
      Aadd(aResFil, { WZVB->ZVB_CODIGO,               ; // 01 - Codigo do Meio de Transporte
                      WZVB->ZVB_DESC,                 ; // 02 - Meio de Transporte
                      WZVB->ZVB_QDEVAL,               ; // 03 - Quantidade Mensal
                      WZVB->ZVB_VLVALE,               ; // 04 - Valor Unitario
                      WZVB->(ZVB_TTVALE+ZVB_ADIC),    ; // 05 - Total do Vale Transporte
                      WZVB->ZVB_VLFUNC,               ; // 06 - Total do Funcionario
                      WZVB->ZVB_VLEMPR}               ) // 07 - Total da Empresa
   Else
      aResFil[nPos,3] += WZVB->ZVB_QDEVAL
      aResFil[nPos,5] += WZVB->(ZVB_TTVALE+ZVB_ADIC)
      aResFil[nPos,6] += WZVB->ZVB_VLFUNC
      aResFil[nPos,7] += WZVB->ZVB_VLEMPR
   EndIf

   // Atualiza Totalizadores por Meio de Transporte - EMPRESA
   If ( nPos := Ascan(aResEmp,{|x| x[1]==WZVB->ZVB_CODIGO}) ) == 0
      Aadd(aResEmp, { WZVB->ZVB_CODIGO,               ; // 01 - Codigo do Meio de Transporte
                      WZVB->ZVB_DESC,                 ; // 02 - Meio de Transporte
                      WZVB->ZVB_QDEVAL,               ; // 03 - Quantidade Mensal
                      WZVB->ZVB_VLVALE,               ; // 04 - Valor Unitario
                      WZVB->(ZVB_TTVALE+ZVB_ADIC),    ; // 05 - Total do Vale Transporte
                      WZVB->ZVB_VLFUNC,               ; // 06 - Total do Funcionario
                      WZVB->ZVB_VLEMPR}               ) // 07 - Total da Empresa
   Else
      aResEmp[nPos,3] += WZVB->ZVB_QDEVAL
      aResEmp[nPos,5] += WZVB->(ZVB_TTVALE+ZVB_ADIC)
      aResEmp[nPos,6] += WZVB->ZVB_VLFUNC
      aResEmp[nPos,7] += WZVB->ZVB_VLEMPR
   EndIf

   // Atualiza Totalizadores do Relatorio
   fAtuTotais( @aTotFunc, @aTotCc, @aTotFil, @aTotEmpr )
   If cChavQde <> WZVB->(ZVB_FILIAL + ZVB_MAT)
      cChavQde := WZVB->(ZVB_FILIAL + ZVB_MAT)
      aTotCc[6]++
      aTotFil[6]++
      aTotEmpr[6]++
   EndIf
   cFilPrint := WZVB->ZVB_FILIAL

   dbSkip()
   
   If nOrdem == 1
      If WZVB->(ZVB_FILIAL + ZVB_MAT) # cChaveMat
         cChaveMat := WZVB->(ZVB_FILIAL + ZVB_MAT)
         fPrintTotais( "FUNC", @nLin )
         lFirst := .T.
      EndIf
      If WZVB->ZVB_FILIAL # cChaveFil
         cChaveFil := WZVB->ZVB_FILIAL
         If Eof()
            fPrintTotais( "FIL", @nLin )
            fPrintTotais( "EMPR", @nLin )
            fPrintResumo( "FIL", Titulo, NomeProg, Tamanho, nTipo, @nLin )
            fPrintResumo( "EMPR", Titulo, NomeProg, Tamanho, nTipo, @nLin )
         Else
            fPrintTotais( "FIL", @nLin )
            fPrintResumo( "FIL", Titulo, NomeProg, Tamanho, nTipo, @nLin )
         EndIf
         lFirst  := .T.
      EndIf
   ElseIf nOrdem == 2
      If WZVB->(ZVB_FILIAL + ZVB_CC + ZVB_MAT) # cChaveMat
         cChaveMat := WZVB->(ZVB_FILIAL + ZVB_CC + ZVB_MAT)
         fPrintTotais( "FUNC", @nLin )
         lFirst := .T.
      EndIf
      If WZVB->(ZVB_FILIAL + ZVB_CC) # cChaveCc
         cChaveCc := WZVB->(ZVB_FILIAL + ZVB_CC)
         fPrintTotais( "CC", @nLin )
         lFirst := .T.
      EndIf
      If WZVB->ZVB_FILIAL # cChaveFil
         cChaveFil := WZVB->ZVB_FILIAL
         If Eof()
            fPrintTotais( "FIL", @nLin )
            fPrintTotais( "EMPR", @nLin )
            fPrintResumo( "FIL", Titulo, NomeProg, Tamanho, nTipo, @nLin )
            fPrintResumo( "EMPR", Titulo, NomeProg, Tamanho, nTipo, @nLin )
         Else
            fPrintTotais( "FIL", @nLin )
            fPrintResumo( "FIL", Titulo, NomeProg, Tamanho, nTipo, @nLin )
         EndIf
         lFirst  := .T.
      EndIf
   ElseIf nOrdem == 3
      If WZVB->(ZVB_FILIAL + ZVB_NOME) # cChaveMat
         cChaveMat := WZVB->(ZVB_FILIAL + ZVB_NOME)
         fPrintTotais( "FUNC", @nLin )
         lFirst := .T.
      EndIf
      If WZVB->ZVB_FILIAL # cChaveFil
         cChaveFil := WZVB->ZVB_FILIAL
         If Eof()
            fPrintTotais( "FIL", @nLin )
            fPrintTotais( "EMPR", @nLin )
            fPrintResumo( "FIL", Titulo, NomeProg, Tamanho, nTipo, @nLin )
            fPrintResumo( "EMPR", Titulo, NomeProg, Tamanho, nTipo, @nLin )
         Else
            fPrintTotais( "FIL", @nLin )
            fPrintResumo( "FIL", Titulo, NomeProg, Tamanho, nTipo, @nLin )
         EndIf
         lFirst := .T.
      EndIf
      
      If lFirst .And. nLin >= 53
         nLin := 80
      EndIf
   EndIf
EndDo 
WZVB->(dbCloseArea())

// Integra Planilha ao Excel
If lExcel
   If Len( aXmlDetail ) > 0   //.And. Aviso("ATENCAO","Deseja Integrar o Relatório ao Excel?",{"Sim","Nao"}) == 1
      Eval( bIntegra )
   EndIf
EndIf

SET DEVICE TO SCREEN

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
EndIf

MS_FLUSH()

Return

/*
##################################################################################
##Programa    # BNGPER51        |Autor  | Adilson Silva      |Data | 19/08/2024 ##
##################################################################################
##Desc.       # Impressão dos Relatórios dos Benefícios                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fPrintTotais( cQual, nLin )

If cQual == "FUNC" .And. lTotFunc
   @ nLin,066 PSAY Left( "-> Total do Funcionario " + Replicate("_",50),50 )
   @ nLin,153 PSAY Transform(aTotFunc[1],'@E 9,999,999.99')
   @ nLin,167 PSAY Transform(aTotFunc[5],'@E 9,999,999.99')
   @ nLin,181 PSAY Transform(aTotFunc[2],'@E 9,999,999.99')
   @ nLin,195 PSAY Transform(aTotFunc[3],'@E 9,999,999.99')
   aTotFunc := {0,0,0,"",0,0}
   nLin++
   @ nLin,014 PSAY Replicate("-",197)
ElseIf cQual == "CC" .And. lTotCc
   @ nLin,066 PSAY Left( "-> Total C de Custo " + aTotCc[4] + Replicate("_",40),40 )
   @ nLin,108 PSAY Str(aTotCc[6],6) + "(F)"
   @ nLin,153 PSAY Transform(aTotCc[1],'@E 9,999,999.99')
   @ nLin,167 PSAY Transform(aTotCc[5],'@E 9,999,999.99')
   @ nLin,181 PSAY Transform(aTotCc[2],'@E 9,999,999.99')
   @ nLin,195 PSAY Transform(aTotCc[3],'@E 9,999,999.99')
   aTotCc    := {0,0,0,"",0,0}
   nLin++
   @ nLin,001 PSAY Replicate("-",210)
   If lQuebra .And. !(WZVB->(Eof()))
      nLin := 80
   EndIf
ElseIf cQual == "FIL" .And. lTotFil
   @ nLin,066 PSAY Left( "-> Total da Filial " + aTotFil[4] + Replicate("_",40),40 )
   @ nLin,108 PSAY Str(aTotFil[6],6) + "(F)"
   @ nLin,153 PSAY Transform(aTotFil[1],'@E 9,999,999.99')
   @ nLin,167 PSAY Transform(aTotFil[5],'@E 9,999,999.99')
   @ nLin,181 PSAY Transform(aTotFil[2],'@E 9,999,999.99')
   @ nLin,195 PSAY Transform(aTotFil[3],'@E 9,999,999.99')
   aTotFil   := {0,0,0,"",0,0}
   nLin++
   @ nLin,001 PSAY Replicate("-",210)
   If lQuebra .And. !(WZVB->(Eof()))
      nLin := 80
   EndIf
ElseIf cQual == "EMPR" .And. lTotEmpr
   @ nLin,066 PSAY Left( "-> Total da Empresa " + aTotEmpr[4] + Replicate("_",40),40 )
   @ nLin,108 PSAY Str(aTotEmpr[6],6) + "(F)"
   @ nLin,153 PSAY Transform(aTotEmpr[1],'@E 9,999,999.99')
   @ nLin,167 PSAY Transform(aTotEmpr[5],'@E 9,999,999.99')
   @ nLin,181 PSAY Transform(aTotEmpr[2],'@E 9,999,999.99')
   @ nLin,195 PSAY Transform(aTotEmpr[3],'@E 9,999,999.99')
   aTotEmpr  := {0,0,0,"",0,0}
   nLin++
   @ nLin,001 PSAY Replicate("-",210)
EndIf

If cQual == "FUNC" .And. !lTotFunc .And. !lTotCc .And. !lTotFil .And. !lTotEmpr
   nLin++
   @ nLin,014 PSAY Replicate("-",116)
EndIf

nLin++

Return

/*
##################################################################################
##Programa    # BNGPER51        |Autor  | Adilson Silva      |Data | 19/08/2024 ##
##################################################################################
##Desc.       # Impressão dos Relatórios dos Benefícios                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fPrintResumo( cTipoRel , Titulo, NomeProg, Tamanho, nTipo, nLin )

Local aPrint  := {}
Local cCabec1 := "          LINHAS UTILIZADAS                   QUANTIDADE   VALOR UNITARIO      VALOR TOTAL   CUSTO FUNCIONARIO    CUSTO EMPRESA"
Local cCabec2 := ""
Local aTotal  := {"","",0,0,0,0,0}
Local nX

If cTipoRel == "FIL"
   aPrint  := Aclone( aResFil )
   aResFil := {}
ElseIf cTipoRel == "EMPR"
   aPrint  := Aclone( aResEmp )
   aResEmp := {}
EndIf

nLin := 80
For nX := 1 To Len( aPrint )
   If nLin > 58
      Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   EndIf

   @ nLin,010 PSAY aPrint[nX,1]
   @ nLin,014 PSAY PadR(aPrint[nX,2],30)
   @ nLin,048 PSAY Str(aPrint[nX,3],6)
   @ nLin,059 PSAY Transform(aPrint[nX,4],'@E 999,999,999.99')
   @ nLin,076 PSAY Transform(aPrint[nX,5],'@E 999,999,999.99')
   @ nLin,096 PSAY Transform(aPrint[nX,6],'@E 999,999,999.99')
   @ nLin,113 PSAY Transform(aPrint[nX,7],'@E 999,999,999.99')
   nLin++
   
   aTotal[3] += aPrint[nX,3]
   aTotal[5] += aPrint[nX,5]
   aTotal[6] += aPrint[nX,6]
   aTotal[7] += aPrint[nX,7]

Next nX
@ nLin,042 PSAY Replicate("-",85)
nLin++
@ nLin,010 PSAY "TOTAIS DA " + If( cTipoRel == "FIL", "FILIAL.: " + cFilPrint, "EMPRESA.:" )
@ nLin,048 PSAY Str(aTotal[3],6)
@ nLin,076 PSAY Transform(aTotal[5],'@E 999,999,999.99')
@ nLin,096 PSAY Transform(aTotal[6],'@E 999,999,999.99')
@ nLin,113 PSAY Transform(aTotal[7],'@E 999,999,999.99')
nLin++
@ nLin,010 PSAY Replicate("-",117)

nLin := 80

Return

/*
##################################################################################
##Programa    # BNGPER51        |Autor  | Adilson Silva      |Data | 19/08/2024 ##
##################################################################################
##Desc.       # Impressão dos Relatórios dos Benefícios                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fAtuTotais( aTotFunc, aTotCc, aTotFil, aTotEmpr )

// Monta Array com as Informacoes da Filial
If WZVB->ZVB_FILIAL # cOldFil
   fInfo( @aInfo, WZVB->ZVB_FILIAL )
   cOldFil := WZVB->ZVB_FILIAL   
   aTotFil[4]  := Alltrim( aInfo[1] ) + Space( 01 )
   aTotEmpr[4] := Alltrim( aInfo[2] ) + Space( 01 )
EndIf
// Busca Descricao do Centro de Custo
If WZVB->ZVB_CC # cOldCc
   cDescCc := fDesc("CTT", WZVB->ZVB_CC, "CTT_DESC01",25)
   cOldCc  := WZVB->ZVB_CC
   aTotCc[4] := Alltrim( cDescCc ) + Space( 01 )
EndIf

// Totais por Funcionario
aTotFunc[1] += WZVB->(ZVB_TTVALE+ZVB_ADIC)
aTotFunc[2] += WZVB->ZVB_VLFUNC
aTotFunc[3] += WZVB->ZVB_VLEMPR
aTotFunc[5] += WZVB->ZVB_VLDIFE

// Totais por Centro de Custo
aTotCc[1]   += WZVB->(ZVB_TTVALE+ZVB_ADIC)
aTotCc[2]   += WZVB->ZVB_VLFUNC
aTotCc[3]   += WZVB->ZVB_VLEMPR
aTotCc[5]   += WZVB->ZVB_VLDIFE

// Totais por Filial
aTotFil[1]  += WZVB->(ZVB_TTVALE+ZVB_ADIC)
aTotFil[2]  += WZVB->ZVB_VLFUNC
aTotFil[3]  += WZVB->ZVB_VLEMPR
aTotFil[5]  += WZVB->ZVB_VLDIFE

// Totais da Empresa
aTotEmpr[1] += WZVB->(ZVB_TTVALE+ZVB_ADIC)
aTotEmpr[2] += WZVB->ZVB_VLFUNC
aTotEmpr[3] += WZVB->ZVB_VLEMPR
aTotEmpr[5] += WZVB->ZVB_VLDIFE

Return

/*
##################################################################################
##Programa    # fRetPedido      |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Verifica Pedidos Já Efetuados                                   ##
##            # Gera Compra das Diferenças Caso Tenha Sido Recalculado          ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
User Function fRetPedido(cCodFil,cCodMat,cPeriodo,cPerCalc,cNumPed,cTipoPed,nDiaCal,nQdeVal,nVlVale,nTtVale,nAdic,nVlDife,nVlFunc,nVlEmpr)

Local aOldAtu   := GETAREA()
Local aOldZvc   := ZVC->(GETAREA())
Local nTmpDiasV := 0
Local nTmpDia   := 0
Local nTmpTotV  := 0

nDiaCal := ZVB->ZVB_DIACAL
nQdeVal := ZVB->ZVB_QDEVAL
nVlVale := 0
nTtVale := ZVB->ZVB_TTVALE
nAdic   := ZVB->ZVB_ADIC
nVlDife := 0
nVlFunc := 0
nVlEmpr := 0   // PARAI AQUI - BY ASR - 19/08/2025

dbSelectArea( "ZVC" )  // ZVC_FILIAL+ZVC_MAT+ZVC_DATARQ+ZVC_PERIOD+ZVC_TIPO+ZVC_CODIGO+ZVC_NUMPED
If dbSeek( cCodFil + cCodMat + cPeriodo + cPerCalc + cTipoPed + ZVB->ZVB_CODIGO )
   Do While !Eof() .And. ZVC->(ZVC_FILIAL + ZVC_MAT + ZVC_DATARQ + ZVC_PERIOD + ZVC_TIPO + ZVC_CODIGO) == cCodFil + cCodMat + cPeriodo + cPerCalc + cTipoPed + ZVB->ZVB_CODIGO
      If ZVC->ZVC_NUMPED <= cNumPed
         nTmpDiasV += ZVC->ZVC_DIACAL
         nTmpDia   += ZVC->ZVC_QDEVAL
         nTmpTotV  += ZVC->ZVC_TTVALE

         If ZVC->ZVC_NUMPED == cNumPed    // Processa Apenas Pedido Específico
            nDiaCal   := ZVC->ZVC_DIACAL
            nQdeVal   := ZVC->ZVC_QDEVAL
            nTtVale   := ZVC->ZVC_TTVALE
            nTmpDiasV := 0
            nTmpDia   := 0
            nTmpTotV  := 0
            Exit
         EndIf
      EndIf

      dbSkip()
   EndDo
EndIf

nDiaCal := Max(nDiaCal-nTmpDiasV,0)
nQdeVal := Max(nQdeVal-nTmpDia,0)
nTtVale := Max(nTtVale-nTmpTotV,0)

RESTAREA( aOldZvc )
RESTAREA( aOldAtu )

Return( (nTtVale > 0) )

/*
##################################################################################
##Programa    # fMtaCabec      #Autor  # Adilson Silva      # Data # 22/08/2023 ##
##################################################################################
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaCabec()

Aadd(aXmlCabec,{ "Filial",            "", "", .T. })    // 01 - Filial
Aadd(aXmlCabec,{ "Matrícula",         "", "", .T. })    // 02 - Matricula
Aadd(aXmlCabec,{ "Centro Custo",      "", "", .T. })    // 03 - Centro de Custo
Aadd(aXmlCabec,{ "Nome",              "", "", .T. })    // 04 - Nome Funcionario
Aadd(aXmlCabec,{ "CPF",               "", "", .T. })    // 05 - CPF
Aadd(aXmlCabec,{ "Período",           "", "", .T. })    // 06 - Periodo
Aadd(aXmlCabec,{ "Código",            "", "", .T. })    // 07 - Codigo Beneficio
Aadd(aXmlCabec,{ "Descrição",         "", "", .T. })    // 08 - Descricao Beneficio
Aadd(aXmlCabec,{ "Dias Utilizados",   "", "", .F. })    // 09 - Dias Utilizados
Aadd(aXmlCabec,{ "Total de Vales",    "", "", .F. })    // 10 - Total de Vales
Aadd(aXmlCabec,{ "Valor Unitário",    "", "", .F. })    // 11 - Valor Unitario
Aadd(aXmlCabec,{ "Total do Benefício","", "", .F. })    // 12 - Valor Total do Beneficio
Aadd(aXmlCabec,{ "Custo Funcionário", "", "", .F. })    // 13 - Custo do Funcionário
Aadd(aXmlCabec,{ "Custo Empresa",     "", "", .F. })    // 14 - Custo da Empresa

Return

/*
##################################################################################
##Programa    # BNGPER51        |Autor  | Adilson Silva      |Data | 19/08/2024 ##
##################################################################################
##Desc.       # Impressão dos Relatórios dos Benefícios                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaQuery( dDtRef, nOrdem )

Local cPerAtu := MesAno( dDtRef )
Local aStru   := ZVB->(dbStruct())

Local cQuery, nX

cQuery := "SELECT ZVB.ZVB_FILIAL," + cEol
cQuery += "       ZVB.ZVB_MAT," + cEol
cQuery += "       ZVB.ZVB_CC," + cEol
cQuery += "       SRA.RA_NOME     AS ZVB_NOME," + cEol
cQuery += "       SRA.RA_SITFOLH  AS ZVB_SITFOL," + cEol
cQuery += "       SRA.RA_CATFUNC  AS ZVB_CATFUN," + cEol
cQuery += "       SRA.RA_CIC      AS ZVB_CIC," + cEol
cQuery += "       ZVB.ZVB_TURNO," + cEol
cQuery += "       ZVB.ZVB_ESCALA," + cEol
cQuery += "       ZVB.ZVB_CODIGO," + cEol
cQuery += "       ZVB.ZVB_DESC," + cEol
cQuery += "       ZVB.ZVB_DATARQ," + cEol
cQuery += "       ZVB.ZVB_DIACAL," + cEol
cQuery += "       ZVB.ZVB_QDEVAL," + cEol
cQuery += "       ZVB.ZVB_VLVALE," + cEol
cQuery += "       ZVB.ZVB_TTVALE," + cEol
cQuery += "       ZVB.ZVB_ADIC," + cEol
cQuery += "       ZVB.ZVB_VLDIFE," + cEol
cQuery += "       ZVB.ZVB_VLFUNC," + cEol
cQuery += "       ZVB.ZVB_VLEMPR," + cEol
cQuery += "       ZVB.ZVB_PERIOD" + cEol
cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_TIPO = ZV7.ZV7_TIPO AND ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
cQuery += " WHERE ZVB.D_E_L_E_T_ <> '*'" + cEol
cQuery += "   AND SRA.D_E_L_E_T_ <> '*'" + cEol
cQuery += "   AND ZV7.D_E_L_E_T_ <> '*'" + cEol
cQuery += "   AND ZVB.ZVB_FILIAL BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
cQuery += "   AND ZVB.ZVB_MAT    BETWEEN '" + cMatDe  + "' AND '" + cMatAte  + "'" + cEol
cQuery += "   AND ZVB.ZVB_CC     BETWEEN '" + cCcDe   + "' AND '" + cCcAte   + "'" + cEol
cQuery += "   AND SRA.RA_NOME    BETWEEN '" + cNomeDe + "' AND '" + cNomeAte + "'" + cEol
cQuery += "   AND SRA.RA_SITFOLH IN (" + cSit + ")" + cEol
cQuery += "   AND SRA.RA_CATFUNC IN (" + cCat + ")" + cEol
cQuery += "   AND ZVB.ZVB_DATARQ = '" + cPerAtu + "'" + cEol
cQuery += "   AND ZVB.ZVB_PEDIDO IN (" + cTipPed + ")" + cEol
cQuery += "   AND ZVB.ZVB_TIPO = '" + cPrtBen + "'" + cEol
If cTipStat == "1"         // Somente Autorizados
   cQuery += "   AND ZVB.ZVB_STATUS = '1'" + cEol
ElseIf cTipStat == "2"     // Somente NAO Autorizados
   cQuery += "   AND ZVB.ZVB_STATUS <> '1'" + cEol
EndIf
If !Empty( cPeriodo )
   cQuery += "   AND ZVB.ZVB_PERIOD = '" + cPeriodo + "'" + cEol
EndIf
If !Empty( dAdmDe ) .And. !Empty( dAdmAte )
   cQuery += " AND SRA.RA_ADMISSA BETWEEN '" + Dtos( dAdmDe ) + "' AND '" + Dtos( dAdmAte ) + "'" + cEol
EndIf
If !Empty( cCodFor )
   cQuery += " AND ZV7.ZV7_FORN = '" + cCodFor + "'" + cEol
EndIf
If nOrdem == 1
   cQuery += " ORDER BY ZVB.ZVB_FILIAL, ZVB.ZVB_MAT, ZVB_PERIOD, ZVB.ZVB_CODIGO" + cEol
ElseIf nOrdem == 2
   cQuery += " ORDER BY ZVB.ZVB_FILIAL, SRA.RA_CC, ZVB.ZVB_MAT, ZVB_PERIOD, ZVB.ZVB_CODIGO" + cEol
ElseIf nOrdem == 3
   cQuery += " ORDER BY ZVB.ZVB_FILIAL, SRA.RA_NOME, ZVB_PERIOD, ZVB.ZVB_CODIGO" + cEol
EndIf

cQuery := ChangeQuery( cQuery )
TCQuery cQuery New Alias "WZVB"
For nX := 1 To Len( aStru )
   If aStru[nX,2] <> "C"
      TcSetField( "WZVB", aStru[nX,1], aStru[nX,2], aStru[nX,3], aStru[nX,4] )
   EndIf
Next nX

Return

/*
##################################################################################
##Programa    # BNGPER51        |Autor  | Adilson Silva      |Data | 19/08/2024 ##
##################################################################################
##Desc.       # Impressão dos Relatórios dos Benefícios                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fAsrPerg()

Local aRegs := {}
Local Fi    := FWSizeFilial()

aAdd(aRegs,{ cPerg,'01','Data Referencia ?          ','','','mv_ch1','D',08,0,0,'G','NaoVazio      ','mv_par01','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'02','Filial De ?                ','','','mv_ch2','C',Fi,0,0,'G','              ','mv_par02','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','SM0   ','' })
aAdd(aRegs,{ cPerg,'03','Filial Ate ?               ','','','mv_ch3','C',Fi,0,0,'G','NaoVazio      ','mv_par03','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','SM0   ','' })
aAdd(aRegs,{ cPerg,'04','Matricula De ?             ','','','mv_ch4','C',06,0,0,'G','              ','mv_par04','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','SRA   ','' })
aAdd(aRegs,{ cPerg,'05','Matricula Ate ?            ','','','mv_ch5','C',06,0,0,'G','NaoVazio      ','mv_par05','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','SRA   ','' })
aAdd(aRegs,{ cPerg,'06','Centro Custo De ?          ','','','mv_ch6','C',09,0,0,'G','              ','mv_par06','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','CTT   ','' })
aAdd(aRegs,{ cPerg,'07','Centro Custo Ate ?         ','','','mv_ch7','C',09,0,0,'G','NaoVazio      ','mv_par07','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','CTT   ','' })
aAdd(aRegs,{ cPerg,'08','Nome De ?                  ','','','mv_ch8','C',30,0,0,'G','              ','mv_par08','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'09','Nome Ate ?                 ','','','mv_ch9','C',30,0,0,'G','NaoVazio      ','mv_par09','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'10','Admissao De ?              ','','','mv_cha','D',08,0,0,'G','              ','mv_par10','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'11','Admissao Ate ?             ','','','mv_chb','D',08,0,0,'G','              ','mv_par11','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'12','Situacoes ?                ','','','mv_chc','C',05,0,0,'G','fSituacao     ','mv_par12','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'13','Categorias ?               ','','','mv_chd','C',12,0,0,'G','fCategoria    ','mv_par13','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'14','Periodo a Imprimir  ?      ','','','mv_che','C',01,0,0,'G','U_fBnfPer(2)  ','mv_par14','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'15','Total do Funcionario ?     ','','','mv_chf','N',01,0,0,'C','              ','mv_par15','Sim            ','','','','','Nao            ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'16','Quebra p/ C Custo ?        ','','','mv_chg','N',01,0,0,'C','              ','mv_par16','Sim            ','','','','','Nao            ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'17','Gerar Planilha Excel ?     ','','','mv_chh','N',01,0,0,'C','              ','mv_par17','Sim            ','','','','','Nao            ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'18','Gerar para Fornecedor ?    ','','','mv_chi','C',03,0,0,'G','              ','mv_par18','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','ZT9001','' })
aAdd(aRegs,{ cPerg,'19','Gerar Tipo do Pedido ?     ','','','mv_chj','C',06,0,0,'G','U_fTPedido(1) ','mv_par19','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'20','Gerar com Status ?         ','','','mv_chk','N',01,0,0,'C','              ','mv_par20','Autorizados    ','','','','','Nao Autorizados','','','','','Todos     ','','','','','            ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'21','Beneficio p/ Impressao ?   ','','','mv_chl','N',01,0,0,'C','              ','mv_par21','Transporte     ','','','','','Combustivel    ','','','','','Refeicao  ','','','','','Alimentacao ','','','','','           ','','','','      ','' })
aAdd(aRegs,{ cPerg,'22','Pedido a Imprimir ?        ','','','mv_chm','C',12,0,0,'G','              ','mv_par22','               ','','','','','               ','','','','','          ','','','','','            ','','','','','           ','','','','ZVCPED','' })
aAdd(aRegs,{ cPerg,'23','Imprimir Relatorio ?       ','','','mv_chn','N',01,0,0,'C','              ','mv_par23','Completo       ','','','','','Pedido         ','','','','','          ','','','','','            ','','','','','           ','','','','      ','' })
U_fAsrDelSx1( cPerg, "24" )

U_fValidPerg(aRegs,cPerg)

Return

//         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//FILIAL   C CUSTO    MAT     NOME                            CPF          TURNO  ESCALA  COD    DESCR VALE                 DIAS   TOTAL           VALOR         TOTAL         TOTAL        VALOR          PARTE
//                                                                                                                          VALE  DE VALES      UNITARIO     DOS VALES    DIFERENCAS      DESCONTO       EMPRESA
//0000000  000000000  000000  123456789012345678901234567890  12345678901   000     00    000-1  1234567890123456789012345   99     9999    9,999,999.99  9,999,999.99  9,999,999.99  9,999,999.99  9,999,999.99
//


//         1         2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//         LINHAS UTILIZADAS                   QUANTIDADE   VALOR UNITARIO      VALOR TOTAL   CUSTO FUNCIONARIO    CUSTO EMPRESA
//         001 123456789012345678901234567890    000000     999,999,999.99   999,999,999.99      999,999,999.99   999,999,999.99


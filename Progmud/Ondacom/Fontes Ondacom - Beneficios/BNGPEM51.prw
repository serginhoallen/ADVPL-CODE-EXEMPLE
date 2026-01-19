#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE   cEol       Chr(13) + Chr(10)
Static    cPdFalGpe  := ""
Static    cPdFalPon  := ""
Static    cPdDevGpe  := ""
Static    cPdAtrPon  := ""
Static    cEveFalta  := ""

/*
##################################################################################
##Programa    # BNGPEM51        |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       # Cálculo dos Benefícios                                          ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEM51()

Local bProcesso := {|oSelf| fProcessa( oSelf )}

Private cCadastro  := "Cálculo dos Benefícios"
Private cPerg      := "BNGPEM51"
Private cStartPath := GetSrvProfString("StartPath","")
Private cDescricao

dbSelectArea( "SRA" )
dbSetOrder(1)

fAsrPerg()
Pergunte(cPerg,.F.)

cDescricao := "Esta rotina irá calular os benefícios do Vale Transporte, Vale Combustível, Vale Alimentação e Vale Refeição"

tNewProcess():New( "SRA" , cCadastro , bProcesso , cDescricao , cPerg,,,,,.T.,.T. )

Return

/*
##################################################################################
##Programa    # fProcessa       |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       # Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA monta ##
##            # a janela com a regua de processamento                           ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcessa( oSelf )

Local cOldFil    := "__cOldFil__"
Local nTotReg    := 0
Local cPeriodo   := ""
Local aTabela    := {}
Local aCalend    := {}
Local cEscala    := ""
Local lZv7Exc    := !Empty(xFilial("ZV7"))
Local nDiasVale  := 0
Local nDiasCalen := 0
Local nPosCalend := 0
Local nPosTabela := 0
Local nValTotal  := 0
Local nDiasDif   := 0
Local nValorDif  := 0
Local nDiasFalta := 0
Local nDiasAtras := 0
Local nDevFalta  := 0
Local nDiasFer   := 0
Local nDiasAfas  := 0
Local cTipoBen   := ""
Local cCodBen    := ""
Local dCalcIni   := Ctod("")
Local dCalcFim   := Ctod("")
Local nValFunc   := 0
Local nValEmpr   := 0
Local nPercVt    := 0
Local nSalario   := 0
Local aRateio    := {}
Local nAcuFunc   := 0
Local nAcuEmpr   := 0
Local nAcuPerc   := 0
Local nTotalVt   := 0
Local nFaltas    := 0
Local nAtrasos   := 0
Local nDevFalt   := 0
Local nAfasAnt   := 0
Local cTipoPed   := ""
Local aRetCalPE  := {}
Local aTabFaltas := {}
Local nTempVal   := 0
Local nValIntegr := 0
Local nValAdic   := 0
Local nX, nY

Private nSubMeses  := ""
Private lFaltas    := ""
Private lFerias    := ""
Private lAfastado  := ""
Private cTipAfast  := ""
Private cPerFalta  := ""
Private lValZero   := ""

Private aEventos   := {}
Private aCodFol    := {}
Private aCalc      := {}
//Private lUseSind   := U_fExistTab( "ZV8" )

// Variaveis para Controle dos Logs de Ocorrencia
Private aLogTitle  := {}
Private aLogDetais := {}

Private dDtRef
Private cFilDe, cFilAte
Private cMatDe, cMatAte
Private cCcDe, cCcAte
Private cPerCalc
Private dAdmDe, dAdmAte
Private lCalcGer, cCalcBnf
Private cTpCalc

Pergunte(cPerg,.F.)
 dDtRef    := mv_par01
 cFilDe    := mv_par02
 cFilAte   := mv_par03
 cMatDe    := mv_par04
 cMatAte   := mv_par05
 cCcDe     := mv_par06
 cCcAte    := mv_par07
 cPerCalc  := mv_par08
 dAdmDe    := mv_par09
 dAdmAte   := mv_par10
 lCalcGer  := mv_par11 == 2
 cCalcBnf  := Alltrim(mv_par12)           // 1=Transporte ; 2=Combustivel ; 3=Refeicao     ; 4=Alimentacao
 cTpCalc   := Str(mv_par13,1)             // 1=Compra     ; 2=Folha       ; 3=Adiantamento ; 4=Gerar CNAB

// Verifica se o Período da Folha Está Fechado
If MesAno(dDtRef) < U_fFolMes()
   Aviso("ATENÇÃO","O período selecionado para cálculo já está encerrado!",{"Sair"})
   Return
EndIf

RCC->(dbSetOrder( 1 ))     // RCC_FILIAL+RCC_CODIGO+RCC_FIL+RCC_CHAVE+RCC_SEQUEN
RCE->(dbSetOrder( 1 ))     // RCE_FILIAL+RCE_CODIGO
RCM->(dbSetOrder( 1 ))     // RCM_FILIAL+RCM_TIPO
SR6->(dbSetOrder( 1 ))     // R6_FILIAL+R6_TURNO
SRF->(dbSetOrder( 1 ))     // RF_FILIAL+RF_MAT+DTOS(RF_DATABAS)+RF_PD
SRH->(dbSetOrder( 1 ))     // RH_FILIAL+RH_MAT+DTOS(RH_DATABAS)+DTOS(RH_DATAINI)
SRD->(dbSetOrder( 1 ))     // RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC+RD_PROCES
ZV3->(dbSetOrder( 1 ))     // ZV3_FILIAL+ZV3_CODIGO
ZV5->(dbSetOrder( 1 ))     // ZV5_FILIAL+ZV5_CODIGO+ZV5_PERIOD+ZV5_DATA
ZV6->(dbSetOrder( 1 ))     // ZV6_FILIAL+ZV6_CODIGO+ZV6_PERIOD+ZV6_CALC+ZV6_DTINI
ZV7->(dbSetOrder( 1 ))     // ZV7_FILIAL+ZV7_TIPO+ZV7_CODIGO
//ZV8->(dbSetOrder( 1 ))     // ZV8_FILIAL+ZV8_SINDIC+ZV8_TPBEN
ZVA->(dbSetOrder( 1 ))     // ZVA_FILIAL+ZVA_MAT+ZVA_TIPO+ZVA_CODIGO
ZVB->(dbSetOrder( 1 ))     // ZVB_FILIAL+ZVB_MAT+ZVB_DATARQ+ZVB_PERIOD+ZVB_TIPO+ZVB_CODIGO
ZVC->(dbSetOrder( 1 ))     // ZVC_FILIAL+ZVC_MAT+ZVC_DATARQ+ZVC_PERIOD+ZVC_TIPO+ZVC_CODIGO+ZVC_NUMPED

Aadd(aLogTitle, "LOG DE OCORRÊNCIAS NO CÁLCULO DOS BENEFÍCIOS" )
Aadd(aLogDetais,{})

nSraRec  := SRA->(Recno())
cPeriodo := MesAno(dDtRef)
cTipoPed := If(cTpCalc=="1","Compra",If(cTpCalc=="2","Folha",If(cTpCalc=="3","Adiantamento","Gerar CNAB")))

// Carrega a Parametrização dos Benefícios (SX6)
U_fDetParametros()

// Monta Query Principal
MsAguarde( {|| fMtaQuery( dDtRef, @nTotReg )}, "Processando...", "Selecionado Registros no Banco de Dados..." )

dbSelectArea( "WSRA" )
dbGoTop()
oSelf:SetRegua1( nTotReg )

Do While !Eof()
   SRA->(dbGoTo( WSRA->RA_RECNO ))
   oSelf:IncRegua1( SRA->(RA_FILIAL + " - " + RA_MAT + " - " + RA_NOME) )
   If oSelf:lEnd 
      Exit
   EndIf

   // Posiciona as Tabelas Relacionadas
   SR6->(dbSeek( xFilial("SR6",SRA->RA_FILIAL) + SRA->RA_TNOTRAB ))
   RCE->(dbSeek( xFilial("RCE",SRA->RA_FILIAL) + SRA->RA_SINDICA ))

   If cOldFil <> SRA->RA_FILIAL
      // Carrega os Identificadores de Calculo
      If !Fp_CodFol(@aCodFol,SRA->RA_FILIAL)
         Exit
      EndIf

      // Carrega Tabela de Eventos do Ponto Eletrônico
      fCarrIdPonto( @aEventos , SRA->RA_FILIAL , .F. )

      // Carrega Tabela de Beneficios
      If lZv7Exc .Or. Len(aTabela) <= 0
         fCargaTab( @aTabela, SRA->RA_FILIAL )
      EndIf
      cOldFil := SRA->RA_FILIAL
   EndIf

   // Carrega o Percentual do Desconto do Vale Transporte
   nPercVt := U_fPercVt()

   // Determina o Salário
   nSalario := If(SRA->RA_CATFUNC $ "HG", Round(SRA->RA_SALARIO * SRA->RA_HRSMES,2), SRA->RA_SALARIO)

   // Reinicializa Variável do Cálculo
   aCalc := {}

   // Carrega Calendário de Cálculo Para o Funcionário
   If U_fMtaCalend(@aCalend, @cEscala, cPeriodo, @dCalcIni, @dCalcFim, @nFaltas, @nDevFalt, @nAfasAnt, @nAtrasos)
      // Carrega o Cálculo Já Realizado
      dbSelectArea( "ZVB" )   // ZVB_FILIAL+ZVB_MAT+ZVB_DATARQ+ZVB_PERIOD+ZVB_TIPO+ZVB_CODIGO
      dbSeek( SRA->(RA_FILIAL + RA_MAT) + cPeriodo + cPerCalc )
      Do While !Eof() .And. ZVB->(ZVB_FILIAL + ZVB_MAT + ZVB_DATARQ + ZVB_PERIOD) == SRA->(RA_FILIAL + RA_MAT) + cPeriodo + cPerCalc
         If ZVB->ZVB_TIPO $ cCalcBnf
            Aadd(aCalc,{ZVB->ZVB_TIPO,       ;  // 01 - Tipo do Benefício
                        ZVB->ZVB_CODIGO,     ;  // 02 - Código
                        ZVB->ZVB_QDEDIA,     ;  // 03 - Quantidade por Dia
                        ZVB->ZVB_DIAINF,     ;  // 04 - Dias Informados
                        ZVB->ZVB_DIASOM,     ;  // 05 - Dias a Somar
                        ZVB->ZVB_DIASUB,     ;  // 06 - Dias a Subtrair
                        0,                   ;  // 07 - Dias Complementares (NaoUsado)
                        Ctod(""),            ;  // 08 - Data Suspensão
                        ZVB->ZVB_CC,         ;  // 09 - Centro de Custo
                        ZVB->(Recno()),      ;  // 10 - Recno do Registro (Quando Já Calculado)
                        0,                   ;  // 11-02 - Quantidade de Vales
                        0,                   ;  // 12-03 - Valor Unitário
                        0,                   ;  // 13-04 - Valot Total
                        0,                   ;  // 14-05 - Dias Diferença
                        0,                   ;  // 15-06 - Valor Diferença
                        0,                   ;  // 16-07 - Desconto do Funcionário
                        0,                   ;  // 17-08 - Custo da Empresa
                        0,                   ;  // 18-09 - Dias de Faltas
                        0,                   ;  // 19-10 - Dias de Devolução de Faltas
                        0,                   ;  // 20-11 - Dias de Férias
                        0,                   ;  // 21-12 - Dias de Afastamentos
                        "",                  ;  // 22-13 - String Com Dias Calculados
                        "",                  ;  // 23-14 - Descrição do Benefício
                        "",                  ;  // 24-15 - Dias de Cálculo no Período
                        0,                   ;  // 25 - Horas de Atrasos
                        0,                   ;  // 26 - Valor Integral do Beneficio
                        0}                   )  // 27 - Valor dos Adicionais
         EndIf

         dbSkip()
      EndDo

      // Carrega os Lançamentos dos Benefícios (Caso Ainda Não Existam Cálculos)
      dbSelectArea( "ZVA" )      // ZVA_FILIAL+ZVA_MAT+ZVA_TIPO+ZVA_CODIGO
      dbSeek( SRA->(RA_FILIAL + RA_MAT) )
      Do While !Eof() .And. ZVA->(ZVA_FILIAL + ZVA_MAT) == SRA->(RA_FILIAL + RA_MAT)
         If !Empty(ZVA->ZVA_DTSUSP) .And. MesAno(ZVA->ZVA_DTSUSP) < cPeriodo
            dbSkip()
            Loop
         EndIf

         // Procura o Calendário do Benefício
         nPosCalend := aScan(aCalend,{|x| x[1] == ZVA->ZVA_TIPO})
         nPosTabela := aScan(aTabela,{|x| x[1] == ZVA->ZVA_TIPO .And. x[2]==ZVA->ZVA_CODIGO})

         If nPosCalend > 0 .And. nPosTabela > 0
            If ZVA->ZVA_TIPO $ cCalcBnf .And. cPerCalc $ aTabela[nPosTabela,09]
               If aScan(aCalc,{|x| x[1]==ZVA->ZVA_TIPO .And. x[2]==ZVA->ZVA_CODIGO}) <= 0
                  Aadd(aCalc,{ZVA->ZVA_TIPO,       ;  // 01 - Tipo do Benefício
                              ZVA->ZVA_CODIGO,     ;  // 02 - Código
                              ZVA->ZVA_QDEDIA,     ;  // 03 - Quantidade por Dia
                              ZVA->ZVA_DIAINF,     ;  // 04 - Dias Informados
                              ZVA->ZVA_DIASOM,     ;  // 05 - Dias a Somar
                              ZVA->ZVA_DIASUB,     ;  // 06 - Dias a Subtrair
                              0,                   ;  // 07 - Dias Complementares (NaoUsado)
                              ZVA->ZVA_DTSUSP,     ;  // 08 - Data Suspensão
                              ZVA->ZVA_CC,         ;  // 09 - Centro de Custo
                              0,                   ;  // 10 - Recno do Registro (Quando Já Calculado)
                              0,                   ;  // 11 - Quantidade de Vales
                              0,                   ;  // 12 - Valor Unitário
                              0,                   ;  // 13 - Valot Total do Benefício
                              0,                   ;  // 14 - Dias Diferença
                              0,                   ;  // 15 - Valor Diferença
                              0,                   ;  // 16 - Desconto do Funcionário
                              0,                   ;  // 17 - Custo da Empresa
                              0,                   ;  // 18 - Dias de Faltas
                              0,                   ;  // 19 - Dias de Devolução de Faltas
                              0,                   ;  // 20 - Dias de Férias
                              0,                   ;  // 21 - Dias de Afastamentos
                              "",                  ;  // 22 - String Com Dias Calculados
                              "",                  ;  // 23 - Descrição do Benefício
                              "",                  ;  // 24 - Dias de Cálculo no Período
                              0,                   ;  // 25 - Horas de Atrasos
                              0,                   ;  // 26 - Valor Integral do Beneficio
                              0}                   )  // 27 - Valor dos Adicionais
               EndIf
            EndIf
         EndIf

         dbSkip()
      EndDo

      For nX := 1 To Len(aCalc)
         // Tipo do Benefício
         cTipoBen := aCalc[nX,1]
         cCodBen  := aCalc[nX,2]
         // Procura o Calendário do Benefício
         nPosCalend := aScan(aCalend,{|x| x[1] == cTipoBen})
         nPosTabela := aScan(aTabela,{|x| x[1] == cTipoBen .And. x[2]==cCodBen})
         If nPosCalend > 0 .And. nPosTabela > 0
            // Dias Para Cálculo
            nDiasCalen := aCalend[nPosCalend,02]
            nDiasCalen += aCalc[nX,05]  // Dias a Somar
            nDiasCalen -= aCalc[nX,06]  // Dias a Subtrair
            // Dias de Faltas e Atrasos
            nDiasAtras := aCalend[nPosCalend,10]
            nDiasFalta := aCalend[nPosCalend,05]
            nDiasCalen -= nDiasFalta
            // Dias Devolução Faltas
            nDevFalta  := aCalend[nPosCalend,06]
            nDiasCalen += nDevFalta
            // Dias de Férias
            nDiasFer := aCalend[nPosCalend,08]
            // Dias Afastado
            nDiasAfas := aCalend[nPosCalend,09]
            // Dias Informados
            nDiasCalen := If(aCalc[nX,4] > 0, aCalc[nX,4], nDiasCalen)
            // Dias Fixos
            If aTabela[nPosTabela,11] > 0
               nDiasCalen := aTabela[nPosTabela,11]
            EndIf
            // Calcula os Dias Totais (Dias do Calendário X Vales Por Dia)
            nDiasVale := nDiasCalen * aCalc[nX,3]
            // Calcula o Benefício (Valor Unitário X Dias Totais)
            nValTotal  := Round(aTabela[nPosTabela,10] * nDiasVale,2)
            nValIntegr := nValTotal
            // Trata as Faltas Pela Tabela em RCC
            nTempVal := 0
            If !Empty(aTabela[nPosTabela,12])
               If Len(aTabFaltas) <= 0
                  fCarrTab(@aTabFaltas,aTabela[nPosTabela,12],dDtRef,)
               EndIf
               For nY := Len(aTabFaltas) To 1 Step -1
                  If ((nDiasFalta+nDiasAfas) * SRA->RA_HRSDIA) >= aTabFaltas[nY,4+1]
                     nTempVal := Round(nValTotal * (aTabFaltas[nY,6+1] / 100),2)
                  ElseIf nDiasAtras >= aTabFaltas[nY,5+1]
                     nTempVal := Round(nValTotal * (aTabFaltas[nY,6+1] / 100),2)
                  EndIf
               Next nY
            EndIf
            nValTotal -= nTempVal

            // Ponto de Entrada Para Recalcular os Beneficios Conforme Regras Especificas do Cliente
            If ExistBlock( "BNM51002" )
               aRetCalPE := ExecBlock("BNM51002",.F.,.F.,{aCalc[nX],aCalend,aTabela})
               If ValType(aRetCalPE) == "A" .And. Len(aRetCalPE) >= 2
                  nDiasVale := aRetCalPE[1]
                  nValTotal := aRetCalPE[2]
               EndIf
            EndIf

            // Ponto de Entrada Para Cálculo dos Valores Adicionais
            nValAdic := 0
            If ExistBlock( "BNM51003" )
               nValAdic := ExecBlock("BNM51003",.F.,.F.,{cTipoBen,cCodBen,aTabela})
            EndIf

            // Calcula o Desconto do Funcionário
            nValFunc := 0
            nValEmpr := 0
            If cTipoBen <> "1"                         // Vale Transporte
               If aTabela[nPosTabela,4] == "1"         // Percentual do Benefício
                  nValFunc := Round(nValTotal * (aTabela[nPosTabela,5] / 100),2)
                  nValFunc := Max(nValFunc,aTabela[nPosTabela,6])             // Verifica o Desconto Mínimo
                  nValFunc := Min(nValFunc,aTabela[nPosTabela,7])             // VErifica o Desconto Máximo
               ElseIf aTabela[nPosTabela,4] == "2"    // Valor Fixo
                  nValFunc := aTabela[nPosTabela,5]
               EndIf
            EndIf
            // Apura o Custo da Empresa
            nValEmpr := nValTotal - nValFunc

            // Alimenta o Array do Cálculo
            aCalc[nX,11] := nDiasVale
            aCalc[nX,12] := aTabela[nPosTabela,10]
            aCalc[nX,13] := nValTotal
            aCalc[nX,14] := nDiasDif
            aCalc[nX,15] := nValorDif
            aCalc[nX,16] := nValFunc
            aCalc[nX,17] := nValEmpr
            aCalc[nX,18] := nDiasFalta
            aCalc[nX,19] := nDevFalta
            aCalc[nX,20] := nDiasFer
            aCalc[nX,21] := nDiasAfas
            aCalc[nX,22] := aCalend[nPosCalend,03]
            aCalc[nX,23] := aTabela[nPosTabela,03]
            aCalc[nX,24] := nDiasCalen
            aCalc[nX,25] := nDiasAtras
            aCalc[nX,26] := nValIntegr
            aCalc[nX,27] := nValAdic
         EndIf
      Next nX
   EndIf

   // Apura o Rateio e Custos do Vale Transporte
   If NG_VTBDESC == "1" .And. !(SRA->RA_CATFUNC $ NG_VTNOCAT)  // Desconto Sobre o Salário Base Exceto Categorias em NG_VTNOCAT
      aRateio := {}
      For nX := 1 To Len(aCalc)
         If aCalc[nX,1] == "1"
            Aadd(aRateio,aClone(aCalc[nX]))
            Aadd(aRateio[Len(aRateio)],nX)
         EndIf
      Next nX
      // Apura o Total do Vale Transporte
      nTotalVt := 0
      nAcuFunc := 0
      nAcuEmpr := 0
      Aeval(aRateio,{|x| nTotalVt += x[13]})     // PAREI AQUI - BY ASR
      // Calculo do Desconto e a Parte Empresa
      nValFunc := Round(nSalario * (nPercVt / 100),2)
      nValFunc := Min(nValFunc,nTotalVt)                      // Limita o Desconto ao Total do Benefício
      nValEmpr := nTotalVt - nValFunc
      // Apura o Rateio
      For nX := 1 To Len( aRateio )
            If nX == Len( aRateio )
               aRateio[nX,16] := nValFunc - nAcuFunc
               aRateio[nX,17] := nValEmpr - nAcuEmpr
            Else
               nPerFunc := aRateio[nX,13] / nTotalVt
               aRateio[nX,16] := Round( nValFunc * nPerFunc,2 )
               aRateio[nX,17] := Round( nValEmpr * nPerFunc,2 )
               nAcuPerc += nPerFunc
               nAcuFunc += aRateio[nX,16]
               nAcuEmpr += aRateio[nX,17]
            EndIf
      Next nX
      // Devolve o Rateio Para o Array do Cálculo
      For nX := 1 To Len( aRateio )
         aCalc[aRateio[nX,Len(aRateio[nX])],16] := aRateio[nX,16]
         aCalc[aRateio[nX,Len(aRateio[nX])],17] := aRateio[nX,17]
      Next nX
   EndIf

   // Grava o Cálculo na Tabela ZVB
   dbSelectArea( "ZVB" )
   For nX := 1 To Len(aCalc)
      If aCalc[nX,10] > 0
         dbGoTo( aCalc[nX,10] )
         RecLock("ZVB",.F.)
      Else
         RecLock("ZVB",.T.)
      EndIf
      ZVB->ZVB_FILIAL := SRA->RA_FILIAL
      ZVB->ZVB_MAT    := SRA->RA_MAT
      ZVB->ZVB_TIPO   := aCalc[nX,01]
      ZVB->ZVB_CODIGO := aCalc[nX,02]
      ZVB->ZVB_DESC   := aCalc[nX,23]
      ZVB->ZVB_PERIOD := cPerCalc
      ZVB->ZVB_DATARQ := cPeriodo
      ZVB->ZVB_QDEDIA := aCalc[nX,03]
      ZVB->ZVB_DIAINF := aCalc[nX,04]
      ZVB->ZVB_DIASOM := aCalc[nX,05]
      ZVB->ZVB_DIASUB := aCalc[nX,06]
      ZVB->ZVB_DIACAL := aCalc[nX,24]
      ZVB->ZVB_QDEVAL := aCalc[nX,11]
      ZVB->ZVB_VLVALE := aCalc[nX,12]
      ZVB->ZVB_TTVALE := aCalc[nX,13]
      ZVB->ZVB_ADIC   := aCalc[nX,27]
      ZVB->ZVB_DIADIF := aCalc[nX,14]
      ZVB->ZVB_VLDIFE := aCalc[nX,15]
      ZVB->ZVB_VLFUNC := aCalc[nX,16]
      ZVB->ZVB_VLEMPR := aCalc[nX,17]
      ZVB->ZVB_SALARI := nSalario
      ZVB->ZVB_CC     := aCalc[nX,09]
      ZVB->ZVB_FALTAS := aCalc[nX,18]
      ZVB->ZVB_DEVFAL := aCalc[nX,19]
      ZVB->ZVB_ATRASO := aCalc[nX,25]
      ZVB->ZVB_FERIAS := aCalc[nX,20]
      ZVB->ZVB_AFAST  := aCalc[nX,21]
      ZVB->ZVB_STATUS := "1"                 // 1=Em Aberto - 2=Processado
      ZVB->ZVB_PEDIDO := cTpCalc             // 1=Compra - 2=Pagto Folha - 3=Pagto Adiantamento - 4=Gerar CNAB
      ZVB->ZVB_VALINT := aCalc[nX,26]
      ZVB->ZVB_DTDE   := dCalcIni
      ZVB->ZVB_DTATE  := dCalcFim
      ZVB->ZVB_DIAS   := aCalc[nX,22]
      ZVB->ZVB_TURNO  := SRA->RA_TNOTRAB
      ZVB->ZVB_ESCALA := cEscala
      MsUnlock()
   Next nX

   dbSelectArea( "WSRA" )
   dbSkip()
EndDo
WSRA->(dbCloseArea())
dbSelectArea( "SRA" )

SRA->(dbGoTo( nSraRec ))

If Len(aLogDetais[1]) > 0
   If Aviso("LOG Ocorrências","Visualizar Log de Ocorrências? ",{"Sim","Não"}) == 1
      fMakeLog( aLogDetais, aLogTitle, "BNGPEM51", .T., Nil, Nil, Nil, Nil, Nil, .F. )
   EndIf
EndIf

Return

/*
##################################################################################
##Programa    # fMtaCalend     #Autor  # Adilson Silva      # Data # 26/08/2021 ##
##################################################################################
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function fMtaCalend(aCalend, cEscala, cPeriodo, dCalcIni, dCalcFim, nFaltas, nDevFalt, nAfasAnt, nAtrasos)

Local aOldAtu  := GETAREA()
Local cFilZv5  := xFilial("ZV5",SRA->RA_FILIAL)
Local cFilZv6  := xFilial("ZV6",SRA->RA_FILIAL)
Local lRet     := .F.
Local nDias    := 0
Local cDias    := ""
Local aAfast   := {}
Local aAfaFer  := {}
Local dPerIni  := Ctod("")
Local dPerFim  := Ctod("")
Local dAfaMin  := Ctod("")
Local dAfaMax  := Ctod("")
Local nPos     := 0
Local nDFer    := 0
Local nDAfa    := 0
Local lDedAfa  := .F.
Local nDiasAf  := 0
Local cTipDia  := ""
Local cDiaSem  := ""
Local lDiaBnf  := .F.
Local nX, nY
Local dX, nZ

Local cTnoTrab   := ""
Local cSeqTurn   := ""
Local aTurnos    := {}
Local aTabCalend := {}
Local aTabPadrao := {}

aCalend := {}
Aadd(aCalend,{"1",0,"",{},0,0,0,0,0,0})  // 1 = Vale Transporte
Aadd(aCalend,{"2",0,"",{},0,0,0,0,0,0})  // 2 = Vale Combustivel
Aadd(aCalend,{"3",0,"",{},0,0,0,0,0,0})  // 3 = Vale Refeição
Aadd(aCalend,{"4",0,"",{},0,0,0,0,0,0})  // 4 = Vale Alimentação


// Determina a Escala do Funcionário
If Empty( cEscala := SRA->RA_ESCBNF )
   cEscala := SR6->R6_ESCBNF
EndIf

dbSelectArea( "ZV6" )   // ZV6_FILIAL+ZV6_CODIGO+ZV6_PERIOD+ZV6_CALC+ZV6_DTINI
If ZV3->(dbSeek( xFilial("ZV3") + cEscala )) .And. dbSeek( cFilZv6 + cEscala + cPeriodo + cPerCalc )
   dCalcIni := ZV6->ZV6_DTINI
   dCalcFim := ZV6->ZV6_DTFIM

   If ZV3->ZV3_T12X36 <> "S"
      dbSelectArea( "ZV5" )   // ZV5_FILIAL+ZV5_CODIGO+ZV5_PERIOD+Dtos(ZV5_DATA)
      dbSeek( cFilZv5 + cEscala + cPeriodo + Dtos(dCalcIni) )
      Do While !Eof() .And. ZV5->(ZV5_FILIAL + ZV5_CODIGO + ZV5_PERIOD + Dtos(ZV5_DATA)) <= cFilZv5 + cEscala + cPeriodo + Dtos(dCalcFim)
         lRet := .T.

         // Carrega Calendário Para o Vale Transporte
         Aadd(aCalend[1,04],{ ZV5->ZV5_DATA,              ;  // 01 - Data
                              ZV5->ZV5_DESC,              ;  // 02 - Dia da Semana
                              ZV5->ZV5_TPDIA,             ;  // 03 - Tipo do Dia
                              ZV5->ZV5_VT=="S",           ;  // 04 - Dia Para Benefício
                              ""}                         )  // 05 - Ausências

         // Carrega Calendário Para o Vale Combustível
         Aadd(aCalend[2,04],{ ZV5->ZV5_DATA,              ;
                              ZV5->ZV5_DESC,              ;
                              ZV5->ZV5_TPDIA,             ;
                              ZV5->ZV5_VC=="S",           ;
                              ""}                         )

         // Carrega Calendário Para o Vale Refeição
         Aadd(aCalend[3,04],{ ZV5->ZV5_DATA,              ;
                              ZV5->ZV5_DESC,              ;
                              ZV5->ZV5_TPDIA,             ;
                              ZV5->ZV5_VR=="S",           ;
                              ""}                         )

         // Carrega Calendário Para o Vale Alimentação
         Aadd(aCalend[4,04],{ ZV5->ZV5_DATA,              ;
                              ZV5->ZV5_DESC,              ;
                              ZV5->ZV5_TPDIA,             ;
                              ZV5->ZV5_VA=="S",           ;
                              ""}                         )

         dbSkip()
      EndDo
   Else
      cTnoTrab := ""
      cSeqTurn := ""
      //-- Chamada a fTrocaTno() para identificar o turno correto a ser passado para retseq.
      fTrocaTno(dCalcIni, dCalcFim, @aTurnos)
      cSeqTurn := SRA->RA_SEQTURN
      cTnoTrab := If(Len(aTurnos)==0,SRA->RA_TNOTRAB,aTurnos[1,1])

      //-- Monta calendario com horarios de trabalho
      If !CriaCalend( dCalcIni,dCalcFim,cTnoTrab,cSeqTurn,aTabPadrao,@aTabCalend,SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,@aTurnos,NIL,NIL,.F.)
         Aadd( aLogDetais[1], "Calendário para a escala " + cEscala + " não cadastrado para o período " + cPerCalc + " da competência " + StrZero(Month(dDtRef),2) + "/" + StrZero(Year(dDtRef),4) + "!" )
      EndIf

      For nX := 1 To Len( aTabCalend )
         If aTabCalend[nX,4] == "1E"
            cDiaSem := Str(Dow(aTabCalend[nX,1]),1)
            cTipDia := fTipDia(aTabCalend[nX])
            lDiaBnf := cTipDia == "1"
            lRet    := .T.

            // Carrega Calendário Para o Vale Transporte
            Aadd(aCalend[1,04],{ aTabCalend[nX,1],       ;  // 01 - Data
                                 cDiaSem,                ;  // 02 - Dia da Semana
                                 cTipDia,                ;  // 03 - Tipo do Dia
                                 lDiaBnf,                ;  // 04 - Dia Para Benefício
                                 ""}                     )  // 05 - Ausências

            // Carrega Calendário Para o Vale Combustível
            Aadd(aCalend[2,04],{ aTabCalend[nX,1],       ;
                                 cDiaSem,                ;
                                 cTipDia,                ;
                                 lDiaBnf,                ;
                                 ""}                     )

            // Carrega Calendário Para o Vale Refeição
            Aadd(aCalend[3,04],{ aTabCalend[nX,1],       ;
                                 cDiaSem,                ;
                                 cTipDia,                ;
                                 lDiaBnf,                ;
                                 ""}                     )

            // Carrega Calendário Para o Vale Alimentação
            Aadd(aCalend[4,04],{ aTabCalend[nX,1],       ;
                                 cDiaSem,                ;
                                 cTipDia,                ;
                                 lDiaBnf,                ;
                                 ""}                     )

         EndIf
      Next nX
   EndIf

   // Controle Para Admissão
   If dCalcIni < SRA->RA_ADMISSA
      aEval(aCalend[1,04], {|x| If(x[1] < SRA->RA_ADMISSA, x[4] := .F., x[4] := x[4]), If(x[1] < SRA->RA_ADMISSA, x[5] := "ADM", x[5] := x[5])})
      aEval(aCalend[2,04], {|x| If(x[1] < SRA->RA_ADMISSA, x[4] := .F., x[4] := x[4]), If(x[1] < SRA->RA_ADMISSA, x[5] := "ADM", x[5] := x[5])})
      aEval(aCalend[3,04], {|x| If(x[1] < SRA->RA_ADMISSA, x[4] := .F., x[4] := x[4]), If(x[1] < SRA->RA_ADMISSA, x[5] := "ADM", x[5] := x[5])})
      aEval(aCalend[4,04], {|x| If(x[1] < SRA->RA_ADMISSA, x[4] := .F., x[4] := x[4]), If(x[1] < SRA->RA_ADMISSA, x[5] := "ADM", x[5] := x[5])})
   EndIf
   
   // Carrega Férias Calculadas ou Programadas no Período
   dPerIni := U_fDtPrimDia(dDtRef)
   dPerFim := U_fDtUltDia(dPerIni)
   fRetFerias( dPerIni, dPerFim, @aAfaFer )

   // Verifica Faltas, Afastamentos e Férias
   If "1" $ cCalcBnf
      // Verifica Faltas Para o Vale Transporte
      If NG_VTFALTA .And. cPerCalc $ NG_VTPFALT
         U_fRetFaltas( @nFaltas, NG_VTMFALT, dDtRef, "1", @nDevFalt, @nAfasAnt, cPeriodo, nAtrasos )
         aCalend[1,05] := nFaltas
         aCalend[1,06] := nDevFalt
         aCalend[1,07] := nAfasAnt
         aCalend[1,10] := nAtrasos
      EndIf

      // Verifica Afastamentos no Período do Cálculo
      dPerIni := U_fDtPrimDia(dDtRef)
      dPerFim := U_fDtUltDia(dPerIni)
      U_fRetAfast(dPerIni,dPerFim,"12",@aAfast,,,,)
      For nX := 1 To Len(aAfast)
         For nY := 1 To Len(aAfast[nX,4])
            If aAfast[nX,4][nY,2] < dPerIni .Or. aAfast[nX,4][nY,1] > dPerFim
               Loop
            EndIf
            dAfaMin := Max(dPerIni,aAfast[nX,4][nY,1])
            dAfaMax := Min(dPerFim,aAfast[nX,4][nY,2])
            For dX := dAfaMin To dAfaMax
               If ( nPos := Ascan(aCalend[1,04], {|x| x[1] == dX}) ) > 0
                  aCalend[1,04][nPos,04] := .F.
                  aCalend[1,04][nPos,05] := "AFA"
               EndIf
            Next dX
         Next nY
      Next nX
      // Verifica Afastamentos de Períodos Anteriores
      If NG_VTMAFAS > 0
         dPerIni := U_fDtPrimDia(U_fSubMes(dDtRef,NG_VTMAFAS))
         dPerFim := U_fDtUltDia(dPerIni)
         U_fRetAfast(dPerIni,dPerFim,"12",@aAfast,,,,)
         For nX := 1 To Len(aAfast)
            For nY := 1 To Len(aAfast[nX,4])
               If aAfast[nX,4][nY,2] < dPerIni .Or. aAfast[nX,4][nY,1] > dPerFim
                  Loop
               EndIf
               dAfaMin := Max(dPerIni,aAfast[nX,4][nY,1])
               dAfaMax := Min(dPerFim,aAfast[nX,4][nY,2])

               If ( nDiasAf := dAfaMax - dAfaMin + 1 ) > 0
                  For nZ := 1 To Len(aCalend[1,04])
                        If aCalend[1,04][nZ,04]
                           aCalend[1,04][nZ,04] := .F.
                           aCalend[1,04][nZ,05] := "AFA"
                           nDiasAf--
                           If nDiasAf <= 0
                              Exit
                           EndIf
                        EndIf
                  Next nZ
               EndIf
            Next nY
         Next nX
      EndIf

      // Verifica Férias
      If NG_VTFERIA
         For nX := 1 To Len(aAfaFer)
             For dX := aAfaFer[nX,3] To aAfaFer[nX,4]
               If ( nPos := Ascan(aCalend[1,04], {|x| x[1] == dX}) ) > 0
                  aCalend[1,04][nPos,04] := .F.
                  aCalend[1,04][nPos,05] := "FER"
               EndIf
             Next dX
         Next nX
      EndIf
   EndIf

   If "2" $ cCalcBnf
      // Verifica Faltas Para o Vale Combustivel
      If NG_VCFALTA .And. cPerCalc $ NG_VCPFALT
         U_fRetFaltas( @nFaltas, NG_VCMFALT, dDtRef, "2", @nDevFalt, @nAfasAnt, cPeriodo, @nAtrasos )
         aCalend[2,05] := nFaltas
         aCalend[2,06] := nDevFalt
         aCalend[2,07] := nAfasAnt
         aCalend[2,10] := nAtrasos
      EndIf

      // Verifica Afastamentos no Período do Cálculo
      dPerIni := U_fDtPrimDia(dDtRef)
      dPerFim := U_fDtUltDia(dPerIni)
      U_fRetAfast(dPerIni,dPerFim,"12",@aAfast,,,,)
      For nX := 1 To Len(aAfast)
         For nY := 1 To Len(aAfast[nX,4])
            If aAfast[nX,4][nY,2] < dPerIni .Or. aAfast[nX,4][nY,1] > dPerFim
               Loop
            EndIf
            dAfaMin := Max(dPerIni,aAfast[nX,4][nY,1])
            dAfaMax := Min(dPerFim,aAfast[nX,4][nY,2])
            For dX := dAfaMin To dAfaMax
               If ( nPos := Ascan(aCalend[2,04], {|x| x[1] == dX}) ) > 0
                  aCalend[2,04][nPos,04] := .F.
                  aCalend[2,04][nPos,05] := "AFA"
               EndIf
            Next dX
         Next nY
      Next nX
      // Verifica Afastamentos de Períodos Anteriores
      If NG_VCMAFAS > 0
         dPerIni := U_fDtPrimDia(U_fSubMes(dDtRef,NG_VCMAFAS))
         dPerFim := U_fDtUltDia(dPerIni)
         U_fRetAfast(dPerIni,dPerFim,"12",@aAfast,,,,)
         For nX := 1 To Len(aAfast)
            For nY := 1 To Len(aAfast[nX,4])
               If aAfast[nX,4][nY,2] < dPerIni .Or. aAfast[nX,4][nY,1] > dPerFim
                  Loop
               EndIf
               dAfaMin := Max(dPerIni,aAfast[nX,4][nY,1])
               dAfaMax := Min(dPerFim,aAfast[nX,4][nY,2])

               If ( nDiasAf := dAfaMax - dAfaMin + 1 ) > 0
                  For nZ := 1 To Len(aCalend[2,04])
                        If aCalend[2,04][nZ,04]
                           aCalend[2,04][nZ,04] := .F.
                           aCalend[2,04][nZ,05] := "AFA"
                           nDiasAf--
                           If nDiasAf <= 0
                              Exit
                           EndIf
                        EndIf
                  Next nZ
               EndIf
            Next nY
         Next nX
      EndIf

      // Verifica Férias
      If NG_VCFERIA
         For nX := 1 To Len(aAfaFer)
            For dX := aAfaFer[nX,3] To aAfaFer[nX,4]
               If ( nPos := Ascan(aCalend[2,04], {|x| x[1] == dX}) ) > 0
                  aCalend[2,04][nPos,04] := .F.
                  aCalend[2,04][nPos,05] := "FER"
               EndIf
            Next dX
         Next nX
      EndIf
   EndIf

   If "3" $ cCalcBnf
      // Verifica Faltas Para o Vale Refeição
      If NG_VRFALTA .And. cPerCalc $ NG_VRPFALT
         U_fRetFaltas( @nFaltas, NG_VRMFALT, dDtRef, "3", @nDevFalt, @nAfasAnt, cPeriodo, @nAtrasos )
         aCalend[3,05] := nFaltas
         aCalend[3,06] := nDevFalt
         aCalend[3,07] := nAfasAnt
         aCalend[3,10] := nAtrasos
      EndIf

      // Verifica Afastamentos no Período do Cálculo
      dPerIni := U_fDtPrimDia(dDtRef)
      dPerFim := U_fDtUltDia(dPerIni)
      U_fRetAfast(dPerIni,dPerFim,"12",@aAfast,,,,)
      For nX := 1 To Len(aAfast)
         For nY := 1 To Len(aAfast[nX,4])
            If aAfast[nX,4][nY,2] < dPerIni .Or. aAfast[nX,4][nY,1] > dPerFim
               Loop
            EndIf
            dAfaMin := Max(dPerIni,aAfast[nX,4][nY,1])
            dAfaMax := Min(dPerFim,aAfast[nX,4][nY,2])
            For dX := dAfaMin To dAfaMax
               If ( nPos := Ascan(aCalend[3,04], {|x| x[1] == dX}) ) > 0
                  aCalend[3,04][nPos,04] := .F.
                  aCalend[3,04][nPos,05] := "AFA"
               EndIf
            Next dX
         Next nY
      Next nX
      // Verifica Afastamentos no Período de Leitura das Faltas
      If NG_VRMAFAS > 0
         dPerIni := U_fDtPrimDia(U_fSubMes(dDtRef,NG_VRMAFAS))
         dPerFim := U_fDtUltDia(dPerIni)
         U_fRetAfast(dPerIni,dPerFim,"12",@aAfast,,,,)
         For nX := 1 To Len(aAfast)
            For nY := 1 To Len(aAfast[nX,4])
               If aAfast[nX,4][nY,2] < dPerIni .Or. aAfast[nX,4][nY,1] > dPerFim
                  Loop
               EndIf
               dAfaMin := Max(dPerIni,aAfast[nX,4][nY,1])
               dAfaMax := Min(dPerFim,aAfast[nX,4][nY,2])

               If ( nDiasAf := dAfaMax - dAfaMin + 1 ) > 0
                  For nZ := 1 To Len(aCalend[3,04])
                     If aCalend[3,04][nZ,04]
                        aCalend[3,04][nZ,04] := .F.
                        aCalend[3,04][nZ,05] := "AFA"
                        nDiasAf--
                        If nDiasAf <= 0
                           Exit
                        EndIf
                     EndIf
                  Next nZ
               EndIf
            Next nY
         Next nX
      EndIf

      // Verifica Férias
      If NG_VRFERIA
         For nX := 1 To Len(aAfaFer)
             For dX := aAfaFer[nX,3] To aAfaFer[nX,4]
                 If ( nPos := Ascan(aCalend[3,04], {|x| x[1] == dX}) ) > 0
                    aCalend[3,04][nPos,04] := .F.
                    aCalend[3,04][nPos,05] := "FER"
                 EndIf
             Next dX
         Next nX
      EndIf
   EndIf

   If "4" $ cCalcBnf
      // Verifica Faltas Para o Vale Alimentação
      If NG_VAFALTA .And. cPerCalc $ NG_VAPFALT
         U_fRetFaltas( @nFaltas, NG_VAMFALT, dDtRef, "4", @nDevFalt, @nAfasAnt, cPeriodo, @nAtrasos )
         aCalend[4,05] := nFaltas
         aCalend[4,06] := nDevFalt
         aCalend[4,07] := nAfasAnt
         aCalend[4,10] := nAtrasos
      EndIf

      // Verifica Afastamentos no Período do Cálculo
      dPerIni := U_fDtPrimDia(dDtRef)
      dPerFim := U_fDtUltDia(dPerIni)
      U_fRetAfast(dPerIni,dPerFim,"12",@aAfast,,,,)
      For nX := 1 To Len(aAfast)
         For nY := 1 To Len(aAfast[nX,4])
            If aAfast[nX,4][nY,2] < dPerIni .Or. aAfast[nX,4][nY,1] > dPerFim
               Loop
            EndIf
            dAfaMin := Max(dPerIni,aAfast[nX,4][nY,1])
            dAfaMax := Min(dPerFim,aAfast[nX,4][nY,2])
            For dX := dAfaMin To dAfaMax
               If ( nPos := Ascan(aCalend[4,04], {|x| x[1] == dX}) ) > 0
                  aCalend[4,04][nPos,04] := .F.
                  aCalend[4,04][nPos,05] := "AFA"
               EndIf
            Next dX
         Next nY
      Next nX
      // Verifica Afastamentos de Períodos Anterioes
      If NG_VAMAFAS > 0
         If NG_VAPEPTO     // Utiliza Período do Ponto Para Afastamentos no VA
            // Determina o Periodo em Aberto do Ponto
            U_fRetPerPonto( dDtRef, @dPerIni, @dPerFim )
            // Verifica o Mes de Pesquisa das Faltas
            dPerIni := U_fSubMes( dPerIni, NG_VAMAFAS )
            dPerFim := U_fSubMes( dPerFim, NG_VAMAFAS )
         Else
            // Verifica Afastamentos
            dPerIni := U_fDtPrimDia(U_fSubMes(dDtRef,NG_VAMAFAS))
            dPerFim := U_fDtUltDia(dPerIni)
         EndIf

         U_fRetAfast(dPerIni,dPerFim,"12",@aAfast,,,,)
         For nX := 1 To Len(aAfast)
            lDedAfa := .F.
            For nY := 1 To Len(aAfast[nX,4])
               dAfaMin := Max(dPerIni,aAfast[nX,4][nY,1])
               dAfaMax := Min(dPerFim,aAfast[nX,4][nY,2])
               For dX := dAfaMin To dAfaMax
                  If ( nPos := Ascan(aCalend[4,04], {|x| x[1] == dX}) ) > 0
                     aCalend[4,04][nPos,04] := .F.
                     aCalend[4,04][nPos,05] := "AFA"
                     lDedAfa := .T.
                  EndIf
               Next dX
               If !lDedAfa
                  nDiasAf := dAfaMax - dAfaMin + 1
                  For nZ := 1 To Len(aCalend[4,04])
                     If aCalend[4,04][nZ,04]
                        aCalend[4,04][nZ,04] := .F.
                        aCalend[4,04][nZ,05] := "AFA"
                        nDiasAf--
                        If nDiasAf <= 0
                           Exit
                        EndIf
                     EndIf
                  Next nZ
               EndIf
            Next nY
         Next nX
      EndIf

      // Verifica Férias
      If NG_VAFERIA
         For nX := 1 To Len(aAfaFer)
             For dX := aAfaFer[nX,3] To aAfaFer[nX,4]
                 If ( nPos := Ascan(aCalend[4,04], {|x| x[1] == dX}) ) > 0
                    aCalend[4,04][nPos,04] := .F.
                    aCalend[4,04][nPos,05] := "FER"
                 EndIf
             Next dX
         Next nX
      EndIf
   EndIf

   // Complementa o Calendário Com os Dias dos Benefícios
   For nX := 1 To Len(aCalend)
      nDias := 0
      cDias := ""
      nDFer := 0
      nDAfa := 0
      For nY := 1 To Len(aCalend[nX,04])
         nDias += If(aCalend[nX,04][nY,04], 1, 0)
         cDias += If(aCalend[nX,04][nY,04], StrZero(Day(aCalend[nX,04][nY,01]),2), "**")
         nDFer += If(aCalend[nX,04][nY,05] == "FER", 1, 0)
         nDAfa += If(aCalend[nX,04][nY,05] == "AFA", 1, 0)
      Next nY
      aCalend[nX,02] := nDias
      aCalend[nX,03] := cDias
      aCalend[nX,08] := nDFer
      aCalend[nX,09] := nDAfa
   Next nX
EndIf

RESTAREA( aOldAtu )

Return( lRet )

/*
##################################################################################
##Programa    # fTipDia        #Autor  # Adilson Silva      # Data # 25/07/2025 ##
##################################################################################
##            # Converte o Tipo do Dia do Ponto Eletrônico Para os Códigos da   ##
##            # Rotina de Benefícios                                            ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################  */
Static Function fTipDia(aTipo)

Local cRet := ""

If     aTipo[06] == "S"      ; cRet := "1"    // 1=Trabalhado
ElseIf aTipo[06] == "N"      ; cRet := "2"    // 2=Nao Trabalhado
ElseIf aTipo[06] == "C"      ; cRet := "2"    // 2=Nao Trabalhado
ElseIf aTipo[06] == "D"      ; cRet := "3"    // 3=Dsr
ElseIf aTipo[06] == "F"      ; cRet := "4"    // 4=Feriado
EndIf

If aTipo[19] .And. !aTipo[31] // Feriado
   cRet := "4"
EndIf

Return( cRet )

/*
##################################################################################
##Programa    # fRetFerias     #Autor  # Adilson Silva      # Data # 05/04/2024 ##
##################################################################################
##            # Retorna as Ferias do Período Conforme o Benefício Calculado     ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################  */
Static Function fRetFerias( dPerIni, dPerFim, aAfast )

Local aOldAtu := GETAREA()
Local lProgra := .T.

DEFAULT aAfast := {}
aAfast := {}

dbSelectArea( "SRH" )
dbSeek( SRA->(RA_FILIAL + RA_MAT) )
Do While !Eof() .And. SRH->(RH_FILIAL + RH_MAT) == SRA->(RA_FILIAL + RA_MAT)
   If ( dPerIni >= SRH->RH_DATAINI .And. dPerIni <= SRH->RH_DATAFIM ) .Or. ;
      ( dPerFim >= SRH->RH_DATAINI .And. dPerFim <= SRH->RH_DATAFIM )
      Aadd(aAfast,{1,SRH->RH_DFERIAS,SRH->RH_DATAINI,SRH->RH_DATAFIM,"F","","","",SRH->RH_DFERIAS})
      lProgra := .F.
   EndIf
   dbSkip()
EndDo
   
If lProgra     
   dbSelectArea( "SRF" )
   dbSeek( SRA->(RA_FILIAL + RA_MAT) )
   Do While !Eof() .And. SRF->(RF_FILIAL + RF_MAT) == SRA->(RA_FILIAL + RA_MAT)
      If SRF->RF_STATUS <> "1"
         dbSkip()
         Loop
      EndIf
      
      // Verifica Ferias Programadas 1o Periodo
      If ( SRF->RF_DATAINI >= dPerIni .And. SRF->RF_DATAINI <= dPerFim ) .Or. ;
         ( SRF->RF_DATAINI + (SRF->RF_DFEPRO1-1) >= dPerIni .And. SRF->RF_DATAINI + (SRF->RF_DFEPRO1-1) <= dPerFim )
         Aadd(aAfast,{1,SRF->RF_DFEPRO1,SRF->RF_DATAINI,( SRF->RF_DATAINI + (SRF->RF_DFEPRO1-1) ),"F","","","",SRF->RF_DFEPRO1})
      EndIf

      // Verifica Ferias Programadas 2o Periodo
      If ( SRF->RF_DATINI2 >= dPerIni .And. SRF->RF_DATINI2 <= dPerFim ) .Or. ;
         ( SRF->RF_DATINI2 + (SRF->RF_DFEPRO2-1) >= dPerIni .And. SRF->RF_DATINI2 + (SRF->RF_DFEPRO2-1) <= dPerFim )
         Aadd(aAfast,{1,SRF->RF_DFEPRO2,SRF->RF_DATINI2,( SRF->RF_DATINI2 + (SRF->RF_DFEPRO2-1) ),"F","","","",SRF->RF_DFEPRO2})
      EndIf

      // Verifica Ferias Programadas 3o Periodo
      If ( SRF->RF_DATINI3 >= dPerIni .And. SRF->RF_DATINI3 <= dPerFim ) .Or. ;
         ( SRF->RF_DATINI3 + (SRF->RF_DFEPRO3-1) >= dPerIni .And. SRF->RF_DATINI3 + (SRF->RF_DFEPRO3-1) <= dPerFim )
         Aadd(aAfast,{1,SRF->RF_DFEPRO3,SRF->RF_DATINI3,( SRF->RF_DATINI3 + (SRF->RF_DFEPRO3-1) ),"F","","","",SRF->RF_DFEPRO3})
      EndIf
      dbSkip()
   EndDo
EndIf

RESTAREA( aOldAtu )

Return()

/*
##################################################################################
##Programa    # fRetFaltas     #Autor  # Adilson Silva      # Data # 05/04/2024 ##
##################################################################################
##            # Retorna as Faltas do Período Conforme o Benefício Calculado     ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fRetFaltas( nFaltas, nSubMeses, dDtRef, cTipoBen, nDevFalt, nAfasAnt, cPeriodo, nAtrasos )

Local aOldAtu   := GETAREA()
Local cPerAnt   := MesAno( dDtRef )
Local cPerDev   := MesAno( dDtRef )
Local cModFalt  := NG_FALTMOD
Local cPdFaltas := NG_PDFALTA    // Verbas Complementares para Desconto das Faltas no Mes
Local cPdFaltMa := NG_PDFALMA    // Verbas Complementares para Desconto das Faltas do Mes Anterior
Local cPdPesq   := ""
Local nDiasFal  := 0
Local nDiasDev  := 0
Local dPonIni   := Ctod( "" )
Local dPonFim   := Ctod( "" )
Local lAbBenef  := .F.
Local cQuery    := ""
Local cVerba    := ""
Local nHoras    := 0
Local nDia, nX

DEFAULT cTipoBen := ""
DEFAULT nDevFalt := 0
DEFAULT nAfasAnt := 0
DEFAULT nAtrasos := 0
DEFAULT cPerCalc := "9"
DEFAULT cPeriodo := MesAno(dDtRef)

// Calculo do Vale Alimentação Utiliza Faltas da Folha
nFaltas  := 0
nDevFalt := 0
nAfasAnt := 0
nAtrasos := 0

// Ponto de Entrada Para Alterar o Módulo de Leitura das Faltas
If ExistBlock( "BNM51001" )
   cModFalt := ExecBlock("BNM51001",.F.,.F.,{cTipoBen,cModFalt})
EndIf

SP6->(dbSetOrder( 1 ))
lAbBenef := SP6->(FieldPos( "P6_ABBENEF" )) > 0

If cModFalt == "GPE"
   // Verbas de Faltas
   cPdFalGpe := aCodFol[054,1] + "*" + aCodFol[0242,1] + "*" + aCodFol[1364,1] + "*" + aCodFol[1365,1] + "*" + cPdFaltas + "*" + cPdFaltMa
   cPdDevGpe := aCodFol[244,1] + "*" + aCodFol[1363,1] + "*" + aCodFol[1366,1] + "*" + aCodFol[1367,1]

   // Verifica o Mes de Pesquisa das Faltas
   For nX := 1 To nSubMeses
       U_fSbMesAno( @cPerAnt )
   Next nX

   // Busca as Faltas
   dbSelectArea( "SRD" )  // RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
   For nX := 1 To Len( cPdFalGpe ) Step 4
       cPdPesq := SubStr(cPdFalGpe,nX,3)
       dbSeek( SRA->(RA_FILIAL+RA_MAT) + cPerAnt + cPdPesq )
       Do While !Eof() .And. SRD->(RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD) == SRA->(RA_FILIAL+RA_MAT) + cPerAnt + cPdPesq
          If SRD->RD_TIPO1 == "D" 
             nDiasFal += SRD->RD_HORAS 
          ElseIf SRD->RD_TIPO1 == "H"
             nDia := (SRD->RD_HORAS/(SRA->RA_HRSMES/30)) - Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30))
             If nDia < 0.5
                nDiasFal += Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30))
             Else
                nDiasFal += (Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30)) + 1)
             EndIf
          EndIf
          dbSkip()
       EndDo
   Next nX
   nFaltas := nDiasFal

   // Busca as Devolucoes da SRD
   U_fSmaMesAno( @cPerDev )
   dbSelectArea( "SRD" )  // RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
   For nX := 1 To Len( cPdDevGpe ) Step 4
       cPdPesq := SubStr(cPdDevGpe,nX,3)
       dbSeek( SRA->(RA_FILIAL+RA_MAT) + cPerAnt + cPdPesq )
       Do While !Eof() .And. SRD->(RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD) == SRA->(RA_FILIAL+RA_MAT) + cPerAnt + cPdPesq
          If SRD->RD_TIPO1 == "D" 
             nDiasDev += SRD->RD_HORAS 
          ElseIf SRD->RD_TIPO1 == "H"
             nDia := (SRD->RD_HORAS/(SRA->RA_HRSMES/30)) - Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30))
             If nDia < 0.5
                nDiasDev += Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30))
             Else
                nDiasDev += (Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30)) + 1)
             EndIf
          EndIf
          dbSkip()
       EndDo
   Next nX

   // Busca as Devolucoes da SRC
   If nDiasDev <= 0
      dbSelectArea( "SRC" )  // RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ
      For nX := 1 To Len( cPdDevGpe ) Step 4
          cPdPesq := SubStr(cPdDevGpe,nX,3)
          dbSeek( SRA->(RA_FILIAL+RA_MAT) + cPdPesq )
          Do While !Eof() .And. SRC->(RC_FILIAL+RC_MAT+RC_PD) == SRA->(RA_FILIAL+RA_MAT) + cPdPesq
             If SRC->RC_TIPO1 == "D" 
                nDiasDev += SRC->RC_HORAS 
             ElseIf SRC->RC_TIPO1 == "H"
                nDia := (SRC->RC_HORAS/(SRA->RA_HRSMES/30)) - Int(SRC->RC_HORAS/(SRA->RA_HRSMES/30))
                If nDia < 0.5
                   nDiasDev += Int(SRC->RC_HORAS/(SRA->RA_HRSMES/30))
                Else
                   nDiasDev += (Int(SRC->RC_HORAS/(SRA->RA_HRSMES/30)) + 1)
                EndIf
             EndIf
             dbSkip()
          EndDo
      Next nX
   EndIf
   // Atribui as Faltas na Variavel de Retorno
   nDevFalt := nDiasDev
ElseIf cModFalt == "PON"
   // Carrega os Eventos de Faltas e Atrasos
   If Empty(cPdFalPon)
      For nX := 1 To Len(aEventos)
         cPdFalPon += If(aEventos[nX,02] $ "009N/010A/", aEventos[nX,01], "")
         cPdAtrPon += If(aEventos[nX,02] $ "011N/021N/022A/012A/008A/007N/020A/014A/", aEventos[nX,01], "")
      Next nX
      cEveFalta := U_fSqlIN(Alltrim(cPdFalPon)+Alltrim(cPdAtrPon),3)
      cPdFalPon := U_fSqlIN(Alltrim(cPdFalPon),3)
      cPdAtrPon := U_fSqlIN(Alltrim(cPdAtrPon),3)
   EndIf

   // Determina o Periodo em Aberto do Ponto
   U_fRetPerPonto( dDtRef, @dPonIni, @dPonFim )

   // Verifica o Mes de Pesquisa das Faltas
   dPonIni := U_fSubMes( dPonIni, nSubMeses )
   dPonFim := U_fSubMes( dPonFim, nSubMeses )
   
   // Monta a Query para Buscar as Faltas
   cQuery := " SELECT SPC.PC_DATA,"
   cQuery += "        SPC.PC_PD,"
   cQuery += "        SPC.PC_PDI,"
   cQuery += "        SPC.PC_QUANTC,"
   cQuery += "        SPC.PC_QUANTI,"
   cQuery += "        SPC.PC_ABONO"
   cQuery += " FROM " + RetSqlName( "SPC" ) + " SPC"
   cQuery += " WHERE SPC.D_E_L_E_T_ <> '*'"
   cQuery += "   AND SPC.PC_FILIAL = '" + SRA->RA_FILIAL + "'"
   cQuery += "   AND SPC.PC_MAT = '" + SRA->RA_MAT + "'"
   cQuery += "   AND ((SPC.PC_PD IN (" + cEveFalta + ") AND SPC.PC_PDI = '') OR SPC.PC_PDI IN (" + cEveFalta + "))"
   cQuery += "   AND SPC.PC_DATA BETWEEN '" + Dtos( dPonIni ) + "' AND '" + Dtos( dPonFim ) + "'"

   cQuery += " UNION"

   cQuery += " SELECT SPH.PH_DATA AS PC_DATA,"
   cQuery += "        SPH.PH_PD AS PC_PD,"
   cQuery += "        SPH.PH_PDI AS PC_PDI,"
   cQuery += "        SPH.PH_QUANTC AS PC_QUANTC,"
   cQuery += "        SPH.PH_QUANTI AS PC_QUANTI,"
   cQuery += "        SPH.PH_ABONO AS PC_ABONO"
   cQuery += " FROM " + RetSqlName( "SPH" ) + " SPH"
   cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
   cQuery += "   AND SPH.PH_FILIAL = '" + SRA->RA_FILIAL + "'"
   cQuery += "   AND SPH.PH_MAT = '" + SRA->RA_MAT + "'"
   cQuery += "   AND ((SPH.PH_PD IN (" + cEveFalta + ") AND SPH.PH_PDI = '') OR SPH.PH_PDI IN (" + cEveFalta + "))"
   cQuery += "   AND SPH.PH_DATA BETWEEN '" + Dtos( dPonIni ) + "' AND '" + Dtos( dPonFim ) + "'"

   TCQuery cQuery New Alias "WTMP"
   TcSetField( "WTMP" , "PC_DATA"   , "D" , 08 , 00 )
   TcSetField( "WTMP" , "PC_QUANTC" , "N" , 08 , 02 )
   TcSetField( "WTMP" , "PC_QUANTI" , "N" , 08 , 02 )
   dbGoTop()
   Do While !Eof()
      cVerba := If(!Empty(WTMP->PC_PDI), WTMP->PC_PDI, WTMP->PC_PD)
      nHoras := If(!Empty(WTMP->PC_PDI), WTMP->PC_QUANTI, WTMP->PC_QUANTC)

      // Verifica se a Falta foi Abonada
      If lAbBenef .And. !Empty( WTMP->PC_ABONO )
         SP6->(dbSeek( xFilial("SP6",SRA->RA_FILIAL) + WTMP->PC_ABONO ))
         If SP6->P6_ABBENEF == "S"
            dbSkip()
            Loop
         EndIF
      EndIf
      // Atualiza Quantidade de Faltas
      If WTMP->PC_DATA <= dPonFim
         If cVerba $ cPdFalPon
            nFaltas += 1
         ElseIf cVerba $ cPdAtrPon
            nAtrasos += fConvHr(nHoras,"D")
         EndIf
      EndIf
      dbSkip()
   EndDo
   WTMP->(dbCloseArea())
EndIf

// Busca as Faltas dos Periodos Anteriores Ja Calculados
If IsInCallStack("BNGPEM51")
   cQuery := " SELECT ZVB_CODIGO,"
   cQuery += "        SUM(ZVB.ZVB_FALTAS) AS ZVB_FALTAS,"
   cQuery += "        SUM(ZVB.ZVB_DEVFAL) AS ZVB_DEVFAL,"
   cQuery += "        SUM(ZVB.ZVB_AFAST) AS ZVB_AFAST"
   cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB"
   cQuery += " WHERE ZVB.D_E_L_E_T_ <> '*'"
   cQuery += "   AND ZVB.ZVB_FILIAL = '" + SRA->RA_FILIAL + "'"
   cQuery += "   AND ZVB.ZVB_MAT = '" + SRA->RA_MAT + "'"
   cQuery += "   AND ZVB.ZVB_DATARQ = '" + cPeriodo + "'"
   cQuery += "   AND ZVB.ZVB_PERIOD < '" + cPerCalc + "'"
   cQuery += "   AND ZVB.ZVB_TIPO = '" + cTipoBen + "'"        // 1=Refeicao - 2=Alimentacao
   cQuery += " GROUP BY ZVB_CODIGO"

   TCQuery cQuery New Alias "WTMP"
   TcSetField( "WTMP" , "ZVB_FALTAS" , "N" , 06 , 00 )
   nFaltas  -= WTMP->ZVB_FALTAS
   nDevFalt -= WTMP->ZVB_DEVFAL
   nAfasAnt := WTMP->ZVB_AFAST
   WTMP->(dbCloseArea())
EndIf

nFaltas  := Max(nFaltas, 0)
nDevFalt := Max(nDevFalt, 0)
nAfasAnt := Max(nAfasAnt, 0)

RESTAREA( aOldAtu )

Return

/*
##################################################################################
##Programa    # fDetPedido      |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Determina o Número do Pedido de Compra                          ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
User Function fDetPedido(cPeriodo,cCodForn)

Local aOldAtu := GETAREA()
Local aOldZvc := ZVC->(GETAREA())
Local nSeq    := 0
Local cRet    := ""

dbSelectArea( "ZVC" )
dbSetOrder( 3 )     // ZVC_NUMPED

cRet := cPeriodo + cCodForn    // Mes e Ano de Referência do Cálculo + Código do Fornecedor

// Procura Pela Parcial do Código do Pedido
dbSeek( cRet )
Do While !Eof() .And. Left(ZVC->ZVC_NUMPED,9) == cRet
   nSeq := If(Val(Right(ZVC->ZVC_NUMPED,3)) > nSeq, Val(Right(ZVC->ZVC_NUMPED,3)), nSeq )
   dbSkip()
EndDo

// Complementa o Código do Pedido
cRet += StrZero((nSeq + 1),3)

RESTAREA( aOldZvc )
RESTAREA( aOldAtu )

Return( cRet )

/*
##################################################################################
##Programa    # fChkPedido      |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Verifica Pedidos Já Efetuados                                   ##
##            # Gera Compra das Diferenças Caso Tenha Sido Recalculado          ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
User Function fChkPedido(cCodFil,cCodMat,cPeriodo,cPerCalc,nDiasVale,nQdeDia,nTotVale,cNumPed,cTipoPed)

Local aOldAtu   := GETAREA()
Local aOldZvc   := ZVC->(GETAREA())
Local nTmpDiasV := 0
Local nTmpDia   := 0
Local nTmpTotV  := 0

nDiasVale := ZVB->ZVB_DIACAL
nQdeDia   := ZVB->ZVB_QDEVAL
nTotVale  := ZVB->(ZVB_TTVALE+ZVB_ADIC)

dbSelectArea( "ZVC" )  // ZVC_FILIAL+ZVC_MAT+ZVC_DATARQ+ZVC_PERIOD+ZVC_TIPO+ZVC_CODIGO+ZVC_NUMPED
If dbSeek( cCodFil + cCodMat + cPeriodo + cPerCalc + cTipoPed + ZVB->ZVB_CODIGO )
   Do While !Eof() .And. ZVC->(ZVC_FILIAL + ZVC_MAT + ZVC_DATARQ + ZVC_PERIOD + ZVC_TIPO + ZVC_CODIGO) == cCodFil + cCodMat + cPeriodo + cPerCalc + cTipoPed + ZVB->ZVB_CODIGO
      If ZVC->ZVC_NUMPED <= cNumPed
         nTmpDiasV += ZVC->ZVC_DIACAL
         nTmpDia   += ZVC->ZVC_QDEVAL
         nTmpTotV  += ZVC->ZVC_TTVALE

         If ZVC->ZVC_NUMPED == cNumPed    // Processa Apenas Pedido Específico (Em Casos de Reprocessamento)
            nDiasVale := ZVC->ZVC_DIACAL
            nQdeDia   := ZVC->ZVC_QDEVAL
            nTotVale  := ZVC->ZVC_TTVALE
            nTmpDiasV := 0
            nTmpDia   := 0
            nTmpTotV  := 0
            Exit
         EndIf
      EndIf

      dbSkip()
   EndDo
EndIf

nDiasVale := Max(nDiasVale-nTmpDiasV,0)
nQdeDia   := Max(nQdeDia-nTmpDia,0)
nTotVale  := Max(nTotVale-nTmpTotV,0)

If nTotVale > 0    // ZVC_FILIAL+ZVC_MAT+ZVC_DATARQ+ZVC_PERIOD+ZVC_TIPO+ZVC_CODIGO+ZVC_NUMPED
   If dbSeek( cCodFil + cCodMat + cPeriodo + cPerCalc + cTipoPed + ZVB->ZVB_CODIGO + cNumPed )
      RecLock("ZVC",.F.)
   Else
      RecLock("ZVC",.T.)
   EndIf
    ZVC->ZVC_FILIAL := cCodFil
    ZVC->ZVC_MAT    := cCodMat
    ZVC->ZVC_TIPO   := ZVB->ZVB_TIPO
    ZVC->ZVC_CODIGO := ZVB->ZVB_CODIGO
    ZVC->ZVC_DESC   := ZVB->ZVB_DESC
    ZVC->ZVC_PERIOD := ZVB->ZVB_PERIOD
    ZVC->ZVC_DATARQ := ZVB->ZVB_DATARQ
    ZVC->ZVC_NUMPED := cNumPed
    ZVC->ZVC_DIACAL := nDiasVale
    ZVC->ZVC_QDEVAL := nQdeDia
    ZVC->ZVC_VLVALE := ZVB->ZVB_VLVALE
    ZVC->ZVC_TTVALE := nTotVale
    ZVC->ZVC_DIADIF := ZVB->ZVB_DIADIF
    ZVC->ZVC_VLDIFE := ZVB->ZVB_VLDIFE
    ZVC->ZVC_DTPED  := Date()
    ZVC->ZVC_HRPED  := Left(Time(),5)
    ZVC->ZVC_USER   := cUserName
   MsUnlock()
EndIf

RESTAREA( aOldZvc )
RESTAREA( aOldAtu )

Return( (nTotVale > 0) )

/*
##################################################################################
##Programa    # fSxbSelPed      |Autor  | Adilson Silva      |Data | 15/05/2024 ##
##################################################################################
##Desc.       # Monta a Consulta Padrão (SXB) Para Apresentar os Números De     ##
##            # Pedidos de Compra de Benefícios Já Realizados no Período        ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fSxbSelPed()

Local aOldAtu   := GETAREA()
Local cMvPar    := &(ReadVar())
Local nTamPar   := Len(cMvPar)
Local cTitulo   := "Pedidos de Compra Realizados"
Local cMvParDef := ""
Local oWnd      := GetWndDefault()
Local cFolMes   := U_fFolMes()
Local cQuery    := ""

If Type("__aNumPed") == "U"
   Public __aNumPed := {}
EndIf
__aNumPed := {}

cQuery := " SELECT DISTINCT ZVC_NUMPED," + cEol
cQuery += "        ZVC_PERIOD," + cEol
cQuery += "        ZVC_DATARQ," + cEol
cQuery += "        ZVC_DTPED" + cEol
cQuery += " FROM " + RetSqlName( "ZVC" ) + cEol
cQuery += " WHERE D_E_L_E_T_ <> '*'" + cEol
cQuery += "   AND ZVC_DATARQ >= '" + cFolMes + "'" + cEol
cQuery += " ORDER BY ZVC_NUMPED" + cEol

TCQuery cQuery New Alias "WZVC"
TcSetField( "WZVC" , "ZVC_DTPED" , "D", 08 , 0 )
dbSelectArea( "WZVC" )
dbGoTop()
Do While !Eof()
   Aadd(__aNumPed,WZVC->(ZVC_NUMPED + " - " + ZVC_PERIOD + " -  " + ZVC_DATARQ + " - " + Dtoc(ZVC_DTPED)))
   dbSkip()
EndDo
WZVC->(dbCloseArea())

aEval(__aNumPed,{|x| cMvParDef += Left(x,12) })
      
MvRet := Alltrim(ReadVar())
f_Opcoes(@cMvPar,cTitulo,__aNumPed,cMvParDef,12,49,.T.,12)   // Chama funcao f_Opcoes
&(MvRet) := PadR(cMvPar,nTamPar)
VAR_IXB  := PadR(cMvPar,nTamPar)

If oWnd != Nil
   GetdRefresh()
EndIf

RESTAREA( aOldAtu )

Return( .T. )

/*
##################################################################################
##Programa    # fCargaTab       |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fCargaTab( aTabela, cCodFil )

Local aOldAtu := GETAREA()
Local nPos    := 0

aTabela := {}
cCodFil := xFilial("ZV7",cCodFil)

dbSelectArea( "ZV7" )   // ZV7_FILIAL+ZV7_TIPO+ZV7_CODIGO
dbSeek( cCodFil )
Do While !Eof() .And. ZV7->ZV7_FILIAL == cCodFil
   
   Aadd(aTabela,{ ZV7->ZV7_TIPO,       ;  // 01 - Tipo do Beneficio
                  ZV7->ZV7_CODIGO,     ;  // 02 - Codigo
                  ZV7->ZV7_DESC,       ;  // 03 - Descricao
                  ZV7->ZV7_TPDESC,     ;  // 04 - Tipo do Desconto
                  ZV7->ZV7_REFDSC,     ;  // 05 - Referência do Desconto
                  ZV7->ZV7_DSCMIN,     ;  // 06 - Desconto Mínimo
                  ZV7->ZV7_DSCMAX,     ;  // 07 - Desconto Máximo
                  ZV7->ZV7_FORN,       ;  // 08 - Código Fornecedor
                  ZV7->ZV7_PERCAL,     ;  // 09 - Periodos para Calculo
                  ZV7->ZV7_VALOR,      ;  // 10 - Valor Unitario do Vale
                  ZV7->ZV7_DIAFIX,     ;  // 11 - Dias Fixos
                  ZV7->ZV7_TFALVA}     )  // 12 - Tabela de Faltas do VA em RCC
   nPos := Len(aTabela)
   
   If aTabela[nPos,07] <= 0
      aTabela[nPos,07] := 9999999.99
   EndIf

   // Valida Existencia da Tabela em RCC
   If !Empty(ZV7->ZV7_TFALVA)
      If !RCC->(dbSeek( xFilial("RCC",SRA->RA_FILIAL) + ZV7->ZV7_TFALVA ))
         aTabela[nPos,12] := ""
      EndIf
   EndIf

   dbSkip()
EndDo

RESTAREA( aOldAtu )
 
Return( Len( aTabela ) > 0 )

/*
##################################################################################
##Programa    # fCarrIdPonto   #Autor  # Adilson Silva      # Data # 12/10/2024 ##
##################################################################################
##            # Carrega os Eventos de Cálculo do Módulo do Ponto Eletrônico     ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fCarrIdPonto( aCodigos , cFil , lStop )

Local aCargaIdCache := {}
Local nPosEmpFil    := 0
Local nOrderSp9     := 0
Local nSvSp9Ord     := 0
Local cFilSp9       := ""
Local nLenaCod      := 0
Local lRet          := .T.

aCodigos := {}

DEFAULT cFil  := xFilial( "SP9" , IF( Type( "SRA->RA_FILIAL" ) == "C" , SRA->RA_FILIAL , NIL ) )
DEFAULT lStop := .T.

Begin Sequence

   cFilSp9  := xFilial( "SP9" , cFil )
   IF ( ( nPosEmpFil := aScan( aCargaIdCache , { |x| ( x[1] == cEmpAnt ) .and. ( x[2] == cFilSp9 ) } ) ) > 0 )
      Break
   EndIF

   nOrderSp9 := RetOrdem( "SP9" , "P9_FILIAL+P9_IDPON+P9_CODIGO" )
   nSvSp9Ord := SP9->( IndexOrd() )
   IF !( nOrderSp9 == nSvSp9Ord )
      SP9->( dbSetOrder( nOrderSp9 ) )
   EndIF
   SP9->( dbSeek( cFilSp9 , .F. ) )
   Do While SP9->( !Eof() .And. ( P9_FILIAL == cFilSp9 ) )
      IF SP9->( !Empty( P9_IDPON ) .or. !Empty( P9_CODFOL ) )
         aAdd( aCodigos , Array( 04 ) )
         nLenaCod := Len( aCodigos )
         aCodigos[nLenaCod,01] := SP9->P9_CODIGO
         aCodigos[nLenaCod,02] := SP9->P9_IDPON
         aCodigos[nLenaCod,03] := SP9->P9_DESCDSR
         aCodigos[nLenaCod,04] := SP9->P9_CODFOL
      EndIF
      SP9->(dbSkip())
   EndDo
   SP9->( dbSetOrder( nSvSp9Ord ) )
   aAdd( aCargaIdCache , { cEmpAnt , cFilSp9 , aClone( aCodigos ) } )
   nPosEmpFil := Len( aCargaIdCache )
   aCodigos   := {}

End Sequence

IF !Empty( nPosEmpFil )
   aCodigos := aClone( aCargaIdCache[ nPosEmpFil , 3 ] )
EndIF

Return( lRet )

/*
##################################################################################
##Programa    # fPercVt        #Autor  # Adilson Silva      # Data # 26/08/2021 ##
##################################################################################
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
//Static Function fPercVt()
//
//Local nRet := 6
//
//// Busca o Percentual do Desconto do Vale Transporte da Verba
//SRV->(dbSetOrder( 2 ))
//If SRV->(dbSeek( xFilial("SRV") + "0051" ))
//   If SRV->RV_PERC > 0 .And. SRV->RV_PERC < 100
//      nRet := SRV->RV_PERC
//   EndIf
//EndIf
//SRV->(dbSetOrder( 1 ))
//
//// Busca o Percentual do Desconto do Vale Transporte do Sindicato
//If RCE->(FieldPos("RCE_PERCVT")) > 0 .And. RCE->RCE_PERCVT > 0
//   nRet := RCE->RCE_PERCVT
//EndIf
//
//Return( nRet )

/*
##################################################################################
##Programa    # fTpBenef       #Autor  # Adilson Silva      # Data # 26/08/2021 ##
##################################################################################
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function fTpBenef()

Local lRet      := .T.
Local cTitulo   := "Tipos dos Benefícios"
Local aLista    := {}
Local cMvParSel := ""  
Local cMvPar

l1Elem := .F.

Aadd(aLista,"1=Vale Transporte")
Aadd(aLista,"2=Vale Combustivel")
Aadd(aLista,"3=Vale Refeição")
Aadd(aLista,"4=Vale Alimentação")
cMvParSel := "1234"

f_Opcoes(@cMvPar,cTitulo,aLista,cMvParSel,12,49,l1Elem,1,999,.T.)
VAR_IXB  := cMvPar
If IsInCallStack("U_BNGPEM55")
   mv_par05 := cMvPar
Else
   mv_par12 := cMvPar
EndIf

Return( lRet ) 

/*
##################################################################################
##Programa    # fBnfPer         |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function fBnfPer( nTipo, l1Elem )

Local aOldAtu  := GETAREA()
Local cTitulo  := ""
Local MvParDef := ""
Local MvPar

Private aElement

DEFAULT l1Elem := .T.

MvPar := &(Alltrim(ReadVar()))       // Carrega Nome da Variavel do Get em Questao
mvRet := Alltrim(ReadVar())          // Iguala Nome da Variavel ao Nome variavel de Retorno

cTitulo  := "Selecione os Periodos"

If nTipo == 1  // Individual
   aElement := Array( 05 )
   aElement[01] := "1o Periodo"
   aElement[02] := "2o Periodo"
   aElement[03] := "3o Periodo"
   aElement[04] := "4o Periodo"
   aElement[05] := "5o Pagtos Extras"
   MvParDef := "12345"
Else
   aElement := Array( 06 )
   aElement[01] := "   Todos os Calculos"
   aElement[02] := "1o Periodo"
   aElement[03] := "2o Periodo"
   aElement[04] := "3o Periodo"
   aElement[05] := "4o Periodo"
   aElement[06] := "5o Pagtos Extras"
   MvParDef := " 12345"
EndIf

If f_Opcoes( @MvPar, cTitulo, aElement, MvParDef, 12, 49, l1Elem )
   &MvRet := mvpar
EndIf 

RESTAREA( aOldAtu )

Return( .T. )

/*
##################################################################################
##Programa    # fBoxPeriod      |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function fBoxPeriod()

Local cRet := ""

cRet += "1=1o Periodo;"
cRet += "2=2o Periodo;"
cRet += "3=3o Periodo;"
cRet += "4=4o Periodo;"
cRet += "5=5o Periodo"

Return( cRet )

/*
##################################################################################
##Programa    # fBoxPeriod      |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function fBoxBenef()

Local cRet := ""

cRet += "1=Vale Transporte;"
cRet += "2=Vale Combustivel;"
cRet += "3=Vale Refeicao;"
cRet += "4=Vale Alimentacao"

Return( cRet )

/*
##################################################################################
##Programa    # fTPedido       |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function fTPedido()

Local aOld     := GETAREA()
Local cTitulo  := ""
Local MvParDef := ""
Local MvPar

Private aElement
Private l1Elem := .F.

MvPar := &(Alltrim(ReadVar()))       // Carrega Nome da Variavel do Get em Questao
mvRet := Alltrim(ReadVar())          // Iguala Nome da Variavel ao Nome variavel de Retorno

cTitulo  := "Selecione os Tipos de Pedido"

If nTipo == 1  // Individual
   aElement := Array( 06 )
   aElement[1] := "1=Gerar Pedido"
   aElement[2] := "2=Pagto Folha"
   aElement[3] := "3=Pagto Adiantamento"
   aElement[4] := "4=Gerar Cnab"
   aElement[5] := "5=Pedido Efetuado"
   aElement[6] := "6=CNAB Gerado"
   MvParDef := "123456"
Else
   aElement := Array( 06 )
   aElement[1] := "1=Gerar Pedido"
   aElement[2] := "2=Pagto Folha"
   aElement[3] := "3=Pagto Adiantamento"
   aElement[4] := "4=Gerar Cnab"
   aElement[5] := "5=Pedido Efetuado"
   aElement[6] := "6=CNAB Gerado"
   MvParDef := "123456"
EndIf

If f_Opcoes( @MvPar, cTitulo, aElement, MvParDef, 12, 49, l1Elem )
   &MvRet := mvpar
EndIf

RESTAREA( aOld )

Return( .T. )

/*
###################################################################################
##Programa    # fRetNumPed      |Autor  | Adilson Silva       |Data | 18/08/2025 ##
###################################################################################
##Desc.       # Monta a Consulta Padrão (SXB) Para Retornar o Número dos Pedidos ##
##            # de Compra dos Benefícios Já Processados                          ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
##            #                                                                  ##
###################################################################################
##Uso         # MP12                                                             ##
###################################################################################
*/

User Function fRetNumPed()

Local aOldAtu   := GETAREA()
Local cMvPar    := &(Alltrim(ReadVar()))
Local cTitulo   := "Pedidos Realizados"
Local cMvParDef := ""
Local oWnd      := GetWndDefault()
Local cQuery    := ""

If Type("__aPedBenef") == "U" .Or. Len(__aPedBenef) <= 0
   Public __aPedBenef := {}
   cQuery := "SELECT DISTINCT ZVC_NUMPED, ZVC_DATARQ, ZVC_DTPED FROM " + RetSqlName( "ZVC" ) + " WHERE D_E_L_E_T_ <> '*' ORDER BY 1, 2, 3"
   TCQuery cQuery New Alias "WZVC"
   TcSetField( "WZVC" , "ZVC_DTPED" , "D" , 08 , 0 )
   dbSelectArea( "WZVC" )
   dbGoTop()
   Do While !Eof()
      Aadd(__aPedBenef,WZVC->ZVC_NUMPED + " - " + U_fFmtMesAno(WZVC->ZVC_DATARQ) + " - " + Dtoc(WZVC->ZVC_DTPED))
      dbSkip()
   EndDo
   WZVC->(dbCloseArea())
EndIf      

aEval(__aPedBenef,{|x| cMvParDef += Left(x,12) })
      
MvRet := Alltrim(ReadVar())
f_Opcoes(@cMvPar,cTitulo,__aPedBenef,cMvParDef,12,49,.T.,12)   // Chama funcao f_Opcoes
&(MvRet) := cMvPar
VAR_IXB := cMvPar

If oWnd != Nil
   GetdRefresh()
EndIf

RESTAREA( aOldAtu )

Return( .T. )

/*
##################################################################################
##Programa    # fDetParametros  |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       # Carrega as Configurações dos Parâmetros do SX6                  ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function fDetParametros()

If Type("NG_ENTRFIL") == "U"
   Public NG_ENTRFIL := Nil
   Public NG_ESCMSEG := Nil
   Public NG_FALTMOD := Nil
   Public NG_PDFALMA := Nil
   Public NG_PDFALTA := Nil
   Public NG_VAAFAST := Nil
   Public NG_VACALAF := Nil
   Public NG_VAFALTA := Nil
   Public NG_VAFERIA := Nil
   Public NG_VAMFALT := Nil
   Public NG_VAMAFAS := Nil
   Public NG_VAPFALT := Nil
   Public NG_VAPEPTO := Nil
   Public NG_VRAFAST := Nil
   Public NG_VRCALAF := Nil
   Public NG_VRFALTA := Nil
   Public NG_VRFERIA := Nil
   Public NG_VRMFALT := Nil
   Public NG_VRMAFAS := Nil
   Public NG_VRPFALT := Nil
   Public NG_VRPEPTO := Nil
   Public NG_VTAFAST := Nil
   Public NG_VTBDESC := Nil
   Public NG_VTBNMES := Nil
   Public NG_VTCALAF := Nil
   Public NG_VTDPROP := Nil
   Public NG_VTFALTA := Nil
   Public NG_VTFERIA := Nil
   Public NG_VTMFALT := Nil
   Public NG_VTMAFAS := Nil
   Public NG_VTNOCAT := Nil
   Public NG_VTPFALT := Nil
   Public NG_VTPEPTO := Nil
   Public NG_LOCENTR := Nil
   Public NG_VCAFAST := Nil
   Public NG_VCCALAF := Nil
   Public NG_VCFALTA := Nil
   Public NG_VCFERIA := Nil
   Public NG_VCMFALT := Nil
   Public NG_VCMAFAS := Nil
   Public NG_VCPFALT := Nil
   Public NG_VCPEPTO := Nil
EndIf

NG_ENTRFIL := GETMV("NG_ENTRFIL",,"N") == "S"
NG_ESCMSEG := GETMV("NG_ESCMSEG",,"N")
NG_FALTMOD := GETMV("NG_FALTMOD",,"GPE")
NG_PDFALMA := GETMV("NG_PDFALMA",,"")
NG_PDFALTA := GETMV("NG_PDFALTA",,"")
NG_VAAFAST := GETMV("NG_VAAFAST",,"")
NG_VACALAF := GETMV("NG_VACALAF",,"0")
NG_VAFALTA := GETMV("NG_VAFALTA",,"S") == "S"
NG_VAFERIA := GETMV("NG_VAFERIA",,"S") == "S"
NG_VAMFALT := GETMV("NG_VAMFALT",,2)
NG_VAMAFAS := GETMV("NG_VAMAFAS",,0)
NG_VAPFALT := GETMV("NG_VAPFALT",,"123")
NG_VAPEPTO := GETMV("NG_VAPEPTO",,"N") == "S"
NG_VRAFAST := GETMV("NG_VRAFAST",,"")
NG_VRCALAF := GETMV("NG_VRCALAF",,"0")
NG_VRFALTA := GETMV("NG_VRFALTA",,"S") == "S"
NG_VRFERIA := GETMV("NG_VRFERIA",,"S") == "S"
NG_VRMFALT := GETMV("NG_VRMFALT",,2)
NG_VRMAFAS := GETMV("NG_VRMAFAS",,0)
NG_VRPFALT := GETMV("NG_VRPFALT",,"123")
NG_VRPEPTO := GETMV("NG_VRPEPTO",,"N") == "S"
NG_VTAFAST := GETMV("NG_VTAFAST",,"")
NG_VTBDESC := GETMV("NG_VTBDESC",,"1")
NG_VTBNMES := GETMV("NG_VTBNMES",,"")
NG_VTCALAF := GETMV("NG_VTCALAF",,"0")
NG_VTDPROP := GETMV("NG_VTDPROP",,"S") == "S"
NG_VTFALTA := GETMV("NG_VTFALTA",,"S") == "S"
NG_VTFERIA := GETMV("NG_VTFERIA",,"S") == "S"
NG_VTMFALT := GETMV("NG_VTMFALT",,2)
NG_VTMAFAS := GETMV("NG_VTMAFAS",,0)
NG_VTNOCAT := GETMV("NG_VTNOCAT",,"")
NG_VTPFALT := GETMV("NG_VTPFALT",,"1")
NG_VTPEPTO := GETMV("NG_VTPEPTO",,"N") == "S"
NG_LOCENTR := GETMV("NG_LOCENTR",,'{"RA_LOCENT","CTT_LOCENT"}')
NG_VCAFAST := GETMV("NG_VCAFAST",,"")
NG_VCCALAF := GETMV("NG_VCCALAF",,"0")
NG_VCFALTA := GETMV("NG_VCFALTA",,"S") == "S"
NG_VCFERIA := GETMV("NG_VCFERIA",,"S") == "S"
NG_VCMFALT := GETMV("NG_VCMFALT",,2)
NG_VCMAFAS := GETMV("NG_VCMAFAS",,0)
NG_VCPFALT := GETMV("NG_VCPFALT",,"123")
NG_VCPEPTO := GETMV("NG_VCPEPTO",,"N") == "S"

Return

/*
##################################################################################
##Programa    # fMtaQuery       |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       # Monta a Query Principal da Rotina                               ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaQuery( dDtRef, nTotReg )

Local cQuery

cQuery := "SELECT SRA.RA_FILIAL," + cEol
cQuery += "       SRA.RA_MAT," + cEol
cQuery += "       SRA.R_E_C_N_O_ AS RA_RECNO" + cEol
cQuery += "       FROM " + RetSqlName( "SRA" ) + " SRA" + cEol
cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'" + cEol
cQuery += "   AND SRA.RA_FILIAL BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
cQuery += "   AND SRA.RA_MAT    BETWEEN '" + cMatDe  + "' AND '" + cMatAte  + "'" + cEol
cQuery += "   AND SRA.RA_CC     BETWEEN '" + cCcDe   + "' AND '" + cCcAte   + "'" + cEol
cQuery += "   AND SRA.RA_SITFOLH <> 'D'" + cEol
cQuery += "   AND SRA.RA_CATFUNC NOT IN ('A','P')" + cEol
If !Empty( dAdmDe ) .And. !Empty( dAdmAte )
   cQuery += " AND SRA.RA_ADMISSA BETWEEN '" + Dtos( dAdmDe ) + "' AND '" + Dtos( dAdmAte ) + "'" + cEol
EndIf
cQuery += " ORDER BY SRA.RA_FILIAL, SRA.RA_MAT" + cEol

cQuery := ChangeQuery( cQuery )
TCQuery cQuery New Alias "WSRA"
TcSetField( "WSRA" , "RA_RECNO" , "N" , 10 , 0 )

Count To nTotReg

Return

/*
##################################################################################
##Programa    # fAsrPerg        |Autor  | Adilson Silva      |Data | 26/08/2022 ##
##################################################################################
##Desc.       # Perguntas da Rotina                                             ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fAsrPerg()

Local aRegs := {}
Local Fi    := FWSizeFilial()

 // Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
 aAdd(aRegs,{ cPerg,'01','Data Referencia ?             ','','','mv_ch1','D',08,0,0,'G','NaoVazio    ','mv_par01',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
 aAdd(aRegs,{ cPerg,'02','Filial De ?                   ','','','mv_ch2','C',Fi,0,0,'G','            ','mv_par02',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
 aAdd(aRegs,{ cPerg,'03','Filial Ate ?                  ','','','mv_ch3','C',Fi,0,0,'G','NaoVazio    ','mv_par03',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
 aAdd(aRegs,{ cPerg,'04','Matricula De ?                ','','','mv_ch4','C',06,0,0,'G','            ','mv_par04',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
 aAdd(aRegs,{ cPerg,'05','Matricula Ate ?               ','','','mv_ch5','C',06,0,0,'G','NaoVazio    ','mv_par05',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
 aAdd(aRegs,{ cPerg,'06','Centro Custo De ?             ','','','mv_ch6','C',09,0,0,'G','            ','mv_par06',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
 aAdd(aRegs,{ cPerg,'07','Centro Custo Ate ?            ','','','mv_ch7','C',09,0,0,'G','NaoVazio    ','mv_par07',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
 aAdd(aRegs,{ cPerg,'08','Periodo a Calcular ?          ','','','mv_ch8','C',01,0,0,'G','U_fBnfPer(1)','mv_par08',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
 aAdd(aRegs,{ cPerg,'09','Admissao De ?                 ','','','mv_ch9','D',08,0,0,'G','            ','mv_par09',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
 aAdd(aRegs,{ cPerg,'10','Admissao Ate ?                ','','','mv_cha','D',08,0,0,'G','            ','mv_par10',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
 aAdd(aRegs,{ cPerg,'11','Recalcula Itens Gerados ?     ','','','mv_chb','N',01,0,0,'C','            ','mv_par11','Nao'              ,'','','','','Sim'              ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
 aAdd(aRegs,{ cPerg,'12','Calcular Beneficios  ?        ','','','mv_chc','C',04,0,0,'G','U_fTpBenef()','mv_par12',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
 aAdd(aRegs,{ cPerg,'13','Processamento Para  ?         ','','','mv_chd','N',01,0,0,'C','            ','mv_par13','Compra'           ,'','','','','Pagto Folha'      ,'','','','','Pagto Adto'          ,'','','','','Gerar CNAB'       ,'','','','',''      ,'','','' ,'      ','' })
 U_fAsrDelSx1( cPerg, "14" )

U_fValidPerg(aRegs,cPerg)

Return   

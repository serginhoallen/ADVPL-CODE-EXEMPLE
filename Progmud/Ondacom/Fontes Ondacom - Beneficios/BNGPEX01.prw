#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*
##################################################################################
##Programa    # BNGPEX01        |Autor  | Adilson Silva      |Data | 04/11/2024 ##
##################################################################################
##Desc.       # Roteiros Para Cálculo dos Benefícios na Folha de Pagamento      ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

/*
##################################################################################
##Programa    # fDescBenef      |Autor  | Adilson Silva      |Data | 04/11/2024 ##
##################################################################################
##Desc.       # Gera os Valores dos Benefícios no Cálculo da Folha de Pagamento ##
##            # Roteiro: FOL-01091-** PROCESSA VT-VR-VA NA FOLHA-U_CALBENEF     ##
##            # Roteiro: RES-01121-** PROCESSA VT-VR-VA NA RESCISAO-U_CALBENEF  ##
##            # Roteiro: ADI-00491-** PROCESSA VT-VR-VA NO ADIANT-U_CALBENEF    ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fDescBenef()

// Carrega a Parametrização dos Benefícios (SX6)
U_fDetParametros()

// Gera os Benefícios na Folha de Pagamento
fCalcBnfFolha()

Return

/*
##################################################################################
##Programa    # fCalcBnfFolha   |Autor  | Adilson Silva      |Data | 04/11/2024 ##
##################################################################################
##Desc.       # Gera os Valores dos Benefícios no Cálculo da Folha de Pagamento ##
##            # Vale Transporte                                                 ##
##            # Vale Refeição                                                   ##
##            # Vale Alimentacao                                                ##
##            # Vale Combustível                                                ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fCalcBnfFolha()

// 1=Vale Transporte;2=Vale Combustivel;3=Vale Refeicao;4=Vale Alimentacao
// Variáveis Para Cálculo do Vale Transporte (1)
Local cVtPdFunc    := aCodFol[051,1]              // Verba p/ Desconto do VT
Local cVtPdEmpr    := aCodFol[210,1]              // Verba p/ Parte Empresa do VT
Local cVtPdFolMes  := M_PDVTPFM                   // Verba p/ Pagamento do VT do Mes - Folha
Local cVtPdAdiMes  := M_PDVTPGA                   // Verba p/ Pagamento do VT do Mes - Adiantamento
Local cVtPdDevol   := M_PDVTDEV                   // Verba p/ Devolucao do VT
Local cVtPdTotal   := M_PDVTTOT                   // Verba p/ Total do VT
Local cVtTipSal    := NG_VTBDESC                  // 1=Salario Base;2=Salario Incorporado
Local lVtPropDias  := NG_VTDPROP                  // Proporcionaliza Desconto Sobre Dias Trabalhados
Local cNoVtCalc    := NG_VTNOCAT                  // Categorias Funcionais que NAO tem Desconto do Vale Transporte
Local lVtFaltas    := NG_VTFALTA                  // Abater Faltas no Calculo do Vale Transporte
Local nPercVt      := 0
Local aVtItens     := {}
Local nVtBaseCalc  := 0
Local nVtValFunc   := 0
Local nVtValEmpr   := 0
Local nVtVlFolMes  := 0 
Local nVtVlAdiMes  := 0 
Local nVtTotBenef  := 0
Local nVtFaltas    := 0
Local nVtFaltBenef := 0
Local nGestSaldo   := 0
Local nVtDiasDevol := 0
Local nVtDiasUtili := 0
Local aVtDiasUtili := {}
Local nVtDiasBene  := 0
Local nVtDiasExce  := 0
Local cVtTipDesc   := ""
Local cVtDias      := ""
Local lVtFaltaCalc := .T.
Local nVtValDevol  := 0

// Variáveis Para Cálculo do Vale Combustível (2)
Local cVcPdFunc    := M_PDVCDES          // Verba p/ Desconto do VC
Local cVcPdEmpr    := M_PDVCEMP          // Verba p/ Parte Empresa do VC
Local cVcPdFolMes  := M_PDVCPFM          // Verba p/ Pagamento do VC na Folha
Local cVcPdAdiMes  := M_PDVCPGA          // Verba p/ Pagamento do VC no Adiantamento
Local cVcPdDevol   := M_PDVCDEV          // Verba p/ Devolucao do VC
Local cVcPdTotal   := M_PDVCTOT          // Verba p/ Total do VC
Local lVcFaltas    := NG_VCFALTA         // Abater Faltas no Calculo do Vale Combustível
Local nVcValFunc   := 0
Local nVcValEmpr   := 0
Local nVcVlFolMes  := 0 
Local nVcVlAdiMes  := 0 
Local nVcTotBenef  := 0
Local nVcFaltas    := 0
Local nVcFaltBenef := 0
Local nVcDiasDevol := 0
Local nVcDiasUtili := 0
Local aVcDiasUtili := {}
Local cVcDias      := ""
Local lVcFaltaCalc := .T.
Local nVcDiasBene  := 0
Local nVcDiasExce  := 0
Local cVcTipDesc   := ""
Local nVcValDevol  := 0

// Variáveis Para Cálculo do Vale Refeição (3)
Local cVrPdFunc    := aCodFol[050,1]     // Verba p/ Desconto do VR
Local cVrPdEmpr    := aCodFol[212,1]     // Verba p/ Parte Empresa do VR
Local cVrPdFolMes  := M_PDVRPFM          // Verba p/ Pagamento do VR na Folha
Local cVrPdAdiMes  := M_PDVRPGA          // Verba p/ Pagamento do VR no Adiantamento
Local cVrPdDevol   := M_PDVRDEV          // Verba p/ Devolucao do VR
Local cVrPdTotal   := M_PDVRTOT          // Verba p/ Total do VR
Local lVrFaltas    := NG_VRFALTA         // Abater Faltas no Calculo do Vale Refeição
Local nVrValFunc   := 0
Local nVrValEmpr   := 0
Local nVrVlFolMes  := 0 
Local nVrVlAdiMes  := 0 
Local nVrTotBenef  := 0
Local nVrFaltas    := 0
Local nVrFaltBenef := 0
Local nVrDiasDevol := 0
Local nVrDiasUtili := 0
Local aVrDiasUtili := {}
Local cVrDias      := ""
Local lVrFaltaCalc := .T.
Local nVrDiasBene  := 0
Local nVrDiasExce  := 0
Local cVrTipDesc   := ""
Local nVrValDevol  := 0

// Variáveis Para Cálculo do Vale Alimentação (4)
Local cVaPdFunc    := M_PDVADES          // Verba p/ Desconto do VA
Local cVaPdEmpr    := M_PDVAEMP          // Verba p/ Parte Empresa do VA
Local cVaPdFolMes  := M_PDVAPFM          // Verba p/ Pagamento do VA na Folha
Local cVaPdAdiMes  := M_PDVAPGA          // Verba p/ Pagamento do VA no Adiantamento
Local cVaPdDevol   := M_PDVADEV          // Verba p/ Devolucao do VA
Local cVaPdTotal   := M_PDVATOT          // Verba p/ Total do VA
Local lVaFaltas    := NG_VAFALTA         // Abater Faltas no Calculo do Vale Alimentação
Local nVaValFunc   := 0
Local nVaValEmpr   := 0
Local nVaVlFolMes  := 0 
Local nVaVlAdiMes  := 0 
Local nVaTotBenef  := 0
Local nVaFaltas    := 0
Local nVaFaltBenef := 0
Local nVaDiasDevol := 0
Local nVaDiasUtili := 0
Local aVaDiasUtili := {}
Local cVaDias      := ""
Local lVaFaltaCalc := .T.
Local nVaDiasBene  := 0
Local nVaDiasExce  := 0
Local cVaTipDesc   := ""
Local nVaValDevol  := 0

// Variáveis Diversas
Local lFolha     := GetRotExec() == "FOL"
Local lAdiant    := GetRotExec() == "ADI"
Local lRescisao  := GetRotExec() == "RES"
Local nFaltAnt   := 0
Local nFaltResc  := 0
Local cFolMSeg   := U_fSmaMesAno( cPeriodo )
Local cTemp      := ""
Local cTemp1     := ""
Local nLen       := 0
Local nX, dX

// Variaveis para Rescisao
Local nDiasMes  := 0

// Variaveis para Rateio
Local nPercRat := 0
Local nValRat  := 0
Local nValSald := 0

// Variáveis Privadas Para Vale Transporte
Private cPdFaltas := NG_PDFALTA              // Verbas Complementares para Desconto das Faltas 

RCE->(dbSetOrder( 1 ))     // RCE_FILIAL+RCE_CODIGO
ZV7->(dbSetOrder( 1 ))     // ZV7_FILIAL+ZV7_TIPO+ZV7_CODIGO
ZVB->(dbSetOrder( 1 ))     // ZVB_FILIAL+ZVB_MAT+ZVB_DATARQ+ZVB_PERIOD+ZVB_TIPO+ZVB_CODIGO

// Posiciona o Sindicato
RCE->(dbSeek( xFilial("RCE",SRA->RA_FILIAL) + SRA->RA_SINDICA ))

// Carrega o Percentual do Desconto do Vale Transporte
nPercVt := U_fPercVt()

// Busca os Valores a Pagar em Folha Referentes a Competencia Seguinte
dbSelectArea( "ZVB" )
dbSeek( SRA->(RA_FILIAL + RA_MAT) + cFolMSeg )
Do While !Eof() .And. ZVB->(ZVB_FILIAL + ZVB_MAT + ZVB_DATARQ) == SRA->(RA_FILIAL + RA_MAT) + cFolMSeg
   If ZVB->ZVB_STATUS == "1"        // Beneficio em Aberto
      If ZVB->ZVB_TIPO == "1"       // 1=Vale Transporte
         // Monta o Valor a Pagar na Folha
         If ZVB->ZVB_PEDIDO == "2" .And. !lRescisao
            nVtVlFolMes += ZVB->ZVB_TTVALE
         EndIf
         // Monta o Valor a Pagar no Adiantamento
         If lAdiant .And. ZVB->ZVB_PEDIDO == "3" .And. !lRescisao
            nVtVlAdiMes += ZVB->ZVB_TTVALE
         EndIf
      ElseIf ZVB->ZVB_TIPO == "2"       // 2=Vale Combustivel
         // Monta o Valor a Pagar na Folha
         If ZVB->ZVB_PEDIDO == "2" .And. !lRescisao
            nVcVlFolMes += ZVB->ZVB_TTVALE
         EndIf
         // Monta o Valor a Pagar no Adiantamento
         If lAdiant .And. ZVB->ZVB_PEDIDO == "3" .And. !lRescisao
            nVcVlAdiMes += ZVB->ZVB_TTVALE
         EndIf
      ElseIf ZVB->ZVB_TIPO == "3"       // 3=Vale Refeicao
         // Monta o Valor a Pagar na Folha
         If ZVB->ZVB_PEDIDO == "2" .And. !lRescisao
            nVrVlFolMes += ZVB->ZVB_TTVALE
         EndIf
         // Monta o Valor a Pagar no Adiantamento
         If lAdiant .And. ZVB->ZVB_PEDIDO == "3" .And. !lRescisao
            nVrVlAdiMes += ZVB->ZVB_TTVALE
         EndIf
      ElseIf ZVB->ZVB_TIPO == "4"       // 4=Vale Alimentacao
         // Monta o Valor a Pagar na Folha
         If ZVB->ZVB_PEDIDO == "2" .And. !lRescisao
            nVaVlFolMes += ZVB->ZVB_TTVALE
         EndIf
         // Monta o Valor a Pagar no Adiantamento
         If lAdiant .And. ZVB->ZVB_PEDIDO == "3" .And. !lRescisao
            nVaVlAdiMes += ZVB->ZVB_TTVALE
         EndIf
      EndIf
   EndIf

   dbSkip()
EndDo

// Processa os Valores do Mes de Competencia do Calculo da Folha
dbSeek( SRA->(RA_FILIAL + RA_MAT) + cPeriodo )
Do While !Eof() .And. ZVB->(ZVB_FILIAL + ZVB_MAT + ZVB_DATARQ) == SRA->(RA_FILIAL + RA_MAT) + cPeriodo
   If ZVB->ZVB_STATUS == "1"        // 1=Em Aberto - 2=Processado
      ZV7->(dbSeek( xFilial("ZV7") + ZVB->ZVB_TIPO + ZVB->ZVB_CODIGO ))

      If ZVB->ZVB_TIPO == "1"  // Vale Transporte
         Aadd(aVtItens,{ZVB->(ZVB_TTVALE+ZVB_VLDIFE), 0, 0, ZVB->(Recno())})
         // Verifica se Houve Gestão de Saldos. Se Sim Deve Recalcular as Verbas do Vale Transporte
         nGestSaldo += ZVB->ZVB_VLORIG
         // Apura a Quantidade de Dias do Beneficio
         If !( Alltrim(ZVB->ZVB_DIAS) $ cVtDias )
            cVtDias := cVtDias + Alltrim(ZVB->ZVB_DIAS)
            cTemp  := ""
            cTemp1 := Alltrim(ZVB->ZVB_DIAS)
            For nX := 1 To Len( cTemp1 ) Step 2 
               cTemp += SubStr(cTemp1,nX,2) + "-"
            Next nX
            For dX := ZVB->ZVB_DTDE To ZVB->ZVB_DTATE
               If StrZero(Day(dX),2) $ cTemp
                  Aadd(aVtDiasUtili,dX)
               EndIf
            Next dX
         EndIf
         // Carrega as Faltas Apuradas no Cálculo
         If lVtFaltaCalc
            nVtFaltBenef += ZVB->ZVB_FALTAS
            lVtFaltaCalc := .F.
         EndIf
         cVrTipDesc := ZV7->ZV7_TPDESC    // 1=Percentual do Benefício - 2=Valor Fixo - 3=Percentual do Salário
      ElseIf ZVB->ZVB_TIPO == "2"  // Vale Combustível
         // Soma os Valores a Serem Pagos na Folha de Pagamento
         If lFolha .Or. lRescisao
            nVcValFunc  := nVcValFunc  + ZVB->ZVB_VLFUNC
            nVcValEmpr  := nVcValEmpr  + ZVB->ZVB_VLEMPR
            nVcTotBenef := nVcTotBenef + nVcValFunc + nVcValEmpr
            // Monta o Valor a Pagar na Folha
            If ZVB->ZVB_PEDIDO == "2"       //.And. !lRescisao
               nVcVlFolMes += ZVB->ZVB_TTVALE
            EndIf
         EndIf
         // Monta o Valor a Pagar no Adiantamento
         If lAdiant .And. ZVB->ZVB_PEDIDO == "3"     //.And. !lRescisao
            nVcVlAdiMes += ZVB->ZVB_TTVALE
         EndIf
         // Apura a Quantidade de Dias do Beneficio
         If !( Alltrim(ZVB->ZVB_DIAS) $ cVcDias )
            cVcDias := cVcDias + Alltrim(ZVB->ZVB_DIAS)
            cTemp  := ""
            cTemp1 := Alltrim(ZVB->ZVB_DIAS)
            For nX := 1 To Len( cTemp1 ) Step 2 
               cTemp += SubStr(cTemp1,nX,2) + "-"
            Next nX
            For dX := ZVB->ZVB_DTDE To ZVB->ZVB_DTATE
               If StrZero(Day(dX),2) $ cTemp
                  Aadd(aVcDiasUtili,dX)
               EndIf
            Next dX
         EndIf
         // Carrega as Faltas Apuradas no Cálculo
         If lVcFaltaCalc
            nVcFaltBenef += ZVB->ZVB_FALTAS
            lVcFaltaCalc := .F.
         EndIf
         cVcTipDesc := ZV7->ZV7_TPDESC    // 1=Percentual do Benefício - 2=Valor Fixo - 3=Percentual do Salário
      ElseIf ZVB->ZVB_TIPO == "3"  // Vale Refeição
         // Soma os Valores a Serem Pagos na Folha de Pagamento
         If lFolha .Or. lRescisao
            nVrValFunc := nVrValFunc + ZVB->ZVB_VLFUNC
            nVrValEmpr := nVrValEmpr + ZVB->ZVB_VLEMPR
            nVrTotBenef := nVrTotBenef + nVrValFunc + nVrValEmpr
            // Monta o Valor a Pagar na Folha
            If ZVB->ZVB_PEDIDO == "2"       //.And. !lRescisao
               nVrVlFolMes += ZVB->ZVB_TTVALE
            EndIf
         EndIf
         // Monta o Valor a Pagar no Adiantamento
         If lAdiant .And. ZVB->ZVB_PEDIDO == "3"     //.And. !lRescisao
            nVrVlAdiMes += ZVB->ZVB_TTVALE
         EndIf
         // Apura a Quantidade de Dias do Beneficio
         If !( Alltrim(ZVB->ZVB_DIAS) $ cVrDias )
            cVrDias := cVrDias + Alltrim(ZVB->ZVB_DIAS)
            cTemp  := ""
            cTemp1 := Alltrim(ZVB->ZVB_DIAS)
            For nX := 1 To Len( cTemp1 ) Step 2 
               cTemp += SubStr(cTemp1,nX,2) + "-"
            Next nX
            For dX := ZVB->ZVB_DTDE To ZVB->ZVB_DTATE
               If StrZero(Day(dX),2) $ cTemp
                  Aadd(aVrDiasUtili,dX)
               EndIf
            Next dX
         EndIf
         // Carrega as Faltas Apuradas no Cálculo
         If lVrFaltaCalc
            nVrFaltBenef += ZVB->ZVB_FALTAS
            lVrFaltaCalc := .F.
         EndIf
         cVrTipDesc := ZV7->ZV7_TPDESC    // 1=Percentual do Benefício - 2=Valor Fixo - 3=Percentual do Salário
      ElseIf ZVB->ZVB_TIPO == "4"  // Vale Alimentação
         // Soma os Valores a Serem Pagos na Folha de Pagamento
         If lFolha .Or. lRescisao
            nVaValFunc  := nVaValFunc  + ZVB->ZVB_VLFUNC
            nVaValEmpr  := nVaValEmpr  + ZVB->ZVB_VLEMPR
            nVaTotBenef := nVaTotBenef + nVaValFunc + nVaValEmpr
            // Monta o Valor a Pagar na Folha
            If ZVB->ZVB_PEDIDO == "2"       //.And. !lRescisao
               nVaVlFolMes += ZVB->ZVB_TTVALE
            EndIf
         EndIf
         // Monta o Valor a Pagar no Adiantamento
         If lAdiant .And. ZVB->ZVB_PEDIDO == "3"     //.And. !lRescisao
            nVaVlAdiMes += ZVB->ZVB_TTVALE
         EndIf
         // Apura a Quantidade de Dias do Beneficio
         If !( Alltrim(ZVB->ZVB_DIAS) $ cVaDias )
            cVaDias := cVaDias + Alltrim(ZVB->ZVB_DIAS)
            cTemp  := ""
            cTemp1 := Alltrim(ZVB->ZVB_DIAS)
            For nX := 1 To Len( cTemp1 ) Step 2 
               cTemp += SubStr(cTemp1,nX,2) + "-"
            Next nX
            For dX := ZVB->ZVB_DTDE To ZVB->ZVB_DTATE
               If StrZero(Day(dX),2) $ cTemp
                  Aadd(aVaDiasUtili,dX)
               EndIf
            Next dX
         EndIf
         // Carrega as Faltas Apuradas no Cálculo
         If lVaFaltaCalc
            nVaFaltBenef += ZVB->ZVB_FALTAS
            lVaFaltaCalc := .F.
         EndIf
         cVaTipDesc := ZV7->ZV7_TPDESC    // 1=Percentual do Benefício - 2=Valor Fixo - 3=Percentual do Salário
      EndIf

   EndIf
   
   dbSkip()
EndDo

// Calcula o Desconto e a Parte Empresa do Vale Transporte
If ( nLen := Len( aVtItens ) ) > 0
   If lFolha .Or. lRescisao
      // Apura do Total do Vale Transporte
      Aeval(aVtItens,{|x| nVtTotBenef += x[1]})
      // Apura a Base para Desconto
      nVtBaseCalc := If(cVtTipSal == "1", SALARIO, SALMES)
      // Considera Salario do Cadastro Quando Salario do Mes Zerado
      If nVtBaseCalc <= 0
         nVtBaseCalc := If(SRA->RA_CATFUNC $ "EG",Round(SRA->RA_SALARIO * SRA->RA_HRSMES,2),SRA->RA_SALARIO)
      EndIf
      // Proporcionaliza o Salario no Mes da Admissao
      If lVtPropDias
         If MesAno(SRA->RA_ADMISSA) == MesAno(dDataDe)
            nDiasMes  := f_UltDia(dDataDe) - Day(SRA->RA_ADMISSA) + 1
            nVtBaseCalc := Round( (nVtBaseCalc / 30) * nDiasMes,2 )
         EndIf
      EndIf

      // Apura o Desconto do Funcionario
      If !( SRA->RA_CATFUNC $ cNoVtCalc )
         nVtValFunc := Round( nVtBaseCalc * (nPercVt/100),2 )
         nVtValFunc := Min(nVtTotBenef,nVtValFunc)
      EndIf
      // Apura a Parte da Empresa
      nVtValEmpr := nVtTotBenef - nVtValFunc
      // Rateio do Vale Transporte para Gravar nas Tabelas do Calculo
      For nX := 1 To nLen
         If nX == nLen
            nValRat := nVtValFunc - nValSald
            aVtItens[nX,2] := nValRat
            aVtItens[nX,3] := aVtItens[nX,1] - nValRat
         Else
            nPercRat := aVtItens[nX,1] / nVtTotBenef
            nValRat  := Round(nVtValFunc * nPercRat,2)
            nValSald := nValSald + nValRat
            aVtItens[nX,2] := nValRat
            aVtItens[nX,3] := aVtItens[nX,1] - nValRat
         EndIf
      Next nX
      // Grava o Rateio
      dbSelectArea( "ZVB" )
      For nX := 1 To nLen
         dbGoTo( aVtItens[nX,4] )
         RecLock("ZVB",.F.)
         ZVB->ZVB_VLFUNC := aVtItens[nX,2]
         ZVB->ZVB_VLEMPR := aVtItens[nX,3]
         ZVB->ZVB_SALARI := nVtBaseCalc
         MsUnlock()
      Next nX
   EndIf
EndIf

// Apura o Total de Dias dos Benefícios
nVtDiasUtili := Len(aVtDiasUtili)
nVcDiasUtili := Len(aVcDiasUtili)
nVrDiasUtili := Len(aVrDiasUtili)
nVaDiasUtili := Len(aVaDiasUtili)

// Calculo do VT para Rescisao
If lRescisao
   // Apura as Faltas do Período
   U_fRetFaltas( @nFaltAnt, 1, dDataDem )
   nFaltResc := nFaltAnt
   nFaltAnt  := 0
   For nX := 1 To Len( aPd )
         If aPd[nX,9] <> "D" .And. aPd[nX,1] $ ( aCodFol[054,1]+"*"+aCodFol[242,1]+"*"+cPdFaltas )
            If aPd[nX,6] == "D" 
               nFaltAnt += aPd[nX,4]
            ElseIf aPd[nX,6] == "H"
               nDia := (aPd[nX,4]/(SRA->RA_HRSMES/30)) - Int(aPd[nX,4]/(SRA->RA_HRSMES/30))
               If nDia < 0.5
                  nFaltAnt += Int(aPd[nX,4]/(SRA->RA_HRSMES/30))
               Else
                  nFaltAnt += (Int(aPd[nX,4]/(SRA->RA_HRSMES/30)) + 1)
               EndIf
            EndIf
         EndIf
   Next nX
   nFaltResc += nFaltAnt

   // Calcula os Dias Excedentes Para Vale Transporte
   fDiasExced( 1,             ;
               @aVtDiasUtili, ;
               @nVtDiasDevol, ;
               @nVtDiasBene,  ;
               @nVtFaltBenef, ;
               @nVtDiasUtili, ;
               @lVtFaltas,    ;
               @nVtFaltas,    ;
               nFaltResc,     ;
               @nVtDiasExce,  ;
               @nVtTotBenef,  ;
               @nVtValFunc,   ;
               @nVtValEmpr,   ;
               @nVtValDevol,  ;
               cNoVtCalc,     ;
               nPercVt,       ;
               @nVtBaseCalc,  ;
               cVtTipDesc     ;
               )

   // Calcula os Dias Excedentes Para Vale Combustível
   fDiasExced( 2,             ;
               @aVcDiasUtili, ;
               @nVcDiasDevol, ;
               @nVcDiasBene,  ;
               @nVcFaltBenef, ;
               @nVcDiasUtili, ;
               @lVcFaltas,    ;
               @nVcFaltas,    ;
               nFaltResc,     ;
               @nVcDiasExce,  ;
               @nVcTotBenef,  ;
               @nVcValFunc,   ;
               @nVcValEmpr,   ;
               @nVcValDevol,  ;
               "",            ;
               0,             ;
               0,             ;
               cVcTipDesc     ;
               )

   // Calcula os Dias Excedentes Para Vale Refeição
   fDiasExced( 3,             ;
               @aVrDiasUtili, ;
               @nVrDiasDevol, ;
               @nVrDiasBene,  ;
               @nVrFaltBenef, ;
               @nVrDiasUtili, ;
               @lVrFaltas,    ;
               @nVrFaltas,    ;
               nFaltResc,     ;
               @nVrDiasExce,  ;
               @nVrTotBenef,  ;
               @nVrValFunc,   ;
               @nVrValEmpr,   ;
               @nVrValDevol,  ;
               "",            ;
               0,             ;
               0,             ;
               cVrTipDesc     ;
               )

   // Calcula os Dias Excedentes Para Vale Alimentação
   fDiasExced( 4,             ;
               @aVaDiasUtili, ;
               @nVaDiasDevol, ;
               @nVaDiasBene,  ;
               @nVaFaltBenef, ;
               @nVaDiasUtili, ;
               @lVaFaltas,    ;
               @nVaFaltas,    ;
               nFaltResc,     ;
               @nVaDiasExce,  ;
               @nVaTotBenef,  ;
               @nVaValFunc,   ;
               @nVaValEmpr,   ;
               @nVaValDevol,  ;
               "",            ;
               0,             ;
               0,             ;
               cVaTipDesc     ;
               )
EndIf

// BEGIN - Grava Valores do Vale Transporte
   // Grava o Provento para Pagamento do VT do Mes - Folha
   If ( lFolha .Or. lRescisao ) .And. !Empty( cVtPdFolMes ) .And. nVtVlFolMes > 0
      fGeraVerba(cVtPdFolMes,nVtVlFolMes,nVtDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Provento para Pagamento do VT do Mes - Adiantamento
   If lAdiant .And. !Empty( cVtPdAdiMes ) .And. nVtVlAdiMes > 0
      fGeraVerba(cVtPdAdiMes,nVtVlAdiMes,nVtDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava Desconto do VT
   If !Empty( cVtPdFunc ) .And. nVtValFunc > 0
      fGeraVerba(cVtPdFunc,nVtValFunc,nVtDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Custo da Empresa do VT
   If !Empty( cVtPdEmpr ) .And. nVtValEmpr > 0
      fGeraVerba(cVtPdEmpr,nVtValEmpr,nVtDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Total do VT
   If !Empty( cVtPdTotal ) .And. nVtTotBenef > 0
      fGeraVerba(cVtPdTotal,nVtTotBenef,nVtDiasBene,,,,,,,,.T.)
   EndIf
   // Grava a Devolucao do VT na Rescisao
   If !Empty( cVtPdDevol ) .And. nVtValDevol > 0
      fGeraVerba(cVtPdDevol,nVtValDevol,nVtDiasExce,,,,,,,,.T.)
   EndIf
// END - Grava Valores do Vale Transporte

// BEGIN - Grava Valores do Vale Combustível
   // Grava o Provento para Pagamento do VC do Mes - Folha
   If ( lFolha .Or. lRescisao ) .And. !Empty( cVcPdFolMes ) .And. nVcVlFolMes > 0
      fGeraVerba(cVcPdFolMes,nVcVlFolMes,nVcDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Provento para Pagamento do VC do Mes - Adiantamento
   If lAdiant .And. !Empty( cVcPdAdiMes ) .And. nVcVlAdiMes > 0
      fGeraVerba(cVcPdAdiMes,nVcVlAdiMes,nVcDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava Desconto do VC
   If !Empty( cVcPdFunc ) .And. nVcValFunc > 0
      fGeraVerba(cVcPdFunc,nVcValFunc,nVcDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Custo da Empresa do VC
   If !Empty( cVcPdEmpr ) .And. nVcValEmpr > 0
      fGeraVerba(cVcPdEmpr,nVcValEmpr,nVcDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Total do VC
   If !Empty( cVcPdTotal ) .And. nVcTotBenef > 0
      fGeraVerba(cVcPdTotal,nVcTotBenef,nVcDiasBene,,,,,,,,.T.)
   EndIf
   // Grava a Devolucao do VC na Rescisao
   If !Empty( cVcPdDevol ) .And. nVcValDevol > 0
      fGeraVerba(cVcPdDevol,nVcValDevol,nVcDiasExce,,,,,,,,.T.)
   EndIf
// END - Grava Valores do Vale Combustível

// BEGIN - Grava Valores do Vale Refeição
   // Grava o Provento para Pagamento do VR do Mes - Folha
   If ( lFolha .Or. lRescisao ) .And. !Empty( cVrPdFolMes ) .And. nVrVlFolMes > 0
      fGeraVerba(cVrPdFolMes,nVrVlFolMes,nVrDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Provento para Pagamento do VR do Mes - Adiantamento
   If lAdiant .And. !Empty( cVrPdAdiMes ) .And. nVrVlAdiMes > 0
      fGeraVerba(cVrPdAdiMes,nVrVlAdiMes,nVrDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava Desconto do VR
   If !Empty( cVrPdFunc ) .And. nVrValFunc > 0
      fGeraVerba(cVrPdFunc,nVrValFunc,nVrDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Custo da Empresa do VR
   If !Empty( cVrPdEmpr ) .And. nVrValEmpr > 0
      fGeraVerba(cVrPdEmpr,nVrValEmpr,nVrDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Total do VR
   If !Empty( cVrPdTotal ) .And. nVrTotBenef > 0
      fGeraVerba(cVrPdTotal,nVrTotBenef,nVrDiasBene,,,,,,,,.T.)
   EndIf
   // Grava a Devolucao do VR na Rescisao
   If !Empty( cVrPdDevol ) .And. nVrValDevol > 0
      fGeraVerba(cVrPdDevol,nVrValDevol,nVrDiasExce,,,,,,,,.T.)
   EndIf
// END - Grava Valores do Vale Refeição

// BEGIN - Grava Valores do Vale Alimentação
   // Grava o Provento para Pagamento do VA do Mes - Folha
   If ( lFolha .Or. lRescisao ) .And. !Empty( cVaPdFolMes ) .And. nVaVlFolMes > 0
      fGeraVerba(cVaPdFolMes,nVaVlFolMes,nVaDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Provento para Pagamento do VA do Mes - Adiantamento
   If lAdiant .And. !Empty( cVaPdAdiMes ) .And. nVaVlAdiMes > 0
      fGeraVerba(cVaPdAdiMes,nVaVlAdiMes,nVaDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava Desconto do VA
   If !Empty( cVaPdFunc ) .And. nVaValFunc > 0
      fGeraVerba(cVaPdFunc,nVaValFunc,nVaDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Custo da Empresa do VA
   If !Empty( cVaPdEmpr ) .And. nVaValEmpr > 0
      fGeraVerba(cVaPdEmpr,nVaValEmpr,nVaDiasUtili,,,,,,,,.T.)
   EndIf
   // Grava o Total do VA
   If !Empty( cVaPdTotal ) .And. nVaTotBenef > 0
      fGeraVerba(cVaPdTotal,nVaTotBenef,nVaDiasBene,,,,,,,,.T.)
   EndIf
   // Grava a Devolucao do VA na Rescisao
   If !Empty( cVaPdDevol ) .And. nVaValDevol > 0
      fGeraVerba(cVaPdDevol,nVaValDevol,nVaDiasExce,,,,,,,,.T.)
   EndIf
// END - Grava Valores do Vale Refeição

ZVB->(dbSetOrder( 1 ))

Return( "" )

/*
##################################################################################
##Programa    # fPercVt         |Autor  | Adilson Silva      |Data | 04/11/2024 ##
##################################################################################
##Desc.       # Retorna o Percentual de Desconto do Vale Transporte             ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fDiasExced(nTipoBen,    ;
                           aDiasUtili,  ;
                           nDiasDevol,  ; 
                           nDiasBene,   ;
                           nFaltBenef,  ;
                           nDiasUtili,  ;
                           lFaltas,     ;
                           nFaltas,     ;
                           nFaltResc,   ;
                           nDiasExce,   ;
                           nTotBenef,   ;
                           nValFunc,    ;
                           nValEmpr,    ;
                           nValDevol,   ;
                           cNoVtCalc,   ;
                           nPercVt,     ;
                           nBaseCalc,   ;
                           cTipDesc      ;
                           )

Local nValIndiv := 0
Local nFator    := 0
Local nValTotal := 0

// Dias para Devolucao do Beneficio
Aeval(aDiasUtili,{|x| nDiasDevol += If(x>dDataDem,1,0)})
// Total de Dias Pagos do Beneficio
nDiasBene := Len( aDiasUtili ) - nFaltBenef
// Total de Dias Utilizados do Beneficio
nDiasUtili := Len( aDiasUtili ) - nDiasDevol
// Busca Falta do Mes Anterior
If lFaltas
   nFaltas += nFaltResc
EndIf
// Dias para Devolucao
nDiasExce := nDiasDevol + nFaltas
nDiasExce := Min(nDiasExce, nDiasBene)

If nDiasExce > 0
   // Apura o Total Vale Refeicao
   nValTotal := nValFunc + nValEmpr
   // Determina o Total do Vale Refeicao Pago
   nTotBenef := nValTotal
   // Apura o Valor Individual do Beneficio
   nValIndiv := Round( nValTotal / nDiasBene,2 )
   // Apura o Percentual de Desconto
   nFator := nValFunc / nValTotal
   // Apura o Valor da Devolucao
   nValDevol := Round( nValIndiv * nDiasExce,2 )
   // Apura o Novo Valor para Folha
   nValTotal := Round( nValIndiv * nDiasUtili,2 )
   // Apura o Desconto do Funcionario
   If nTipoBen == 1  // Vale Transporte
      If !( SRA->RA_CATFUNC $ cNoVtCalc )
         nValFunc := Round( nBaseCalc * (nPercVt/100),2 )
         // Limita o Teto do Desconto ao Proporcional dos Dias Trabalhados Quando Rescisao
         If GetRotExec() == "RES" .And. Day(dDataDem) < 30
            nValFunc := Round((nValFunc / 30) * Day(dDataDem),2)
         EndIf
         nValFunc := Min(nValTotal,nValFunc)
      EndIf
   Else
      If cTipDesc <> "2"
         nValFunc := Round( nValTotal * nFator,2 )
      EndIf
   EndIf
   // Apura a Parte da Empresa
   nValEmpr := nTotBenef - ( nValFunc + nValDevol )
   nValEmpr := Max(nValEmpr, 0)
EndIf

Return

/*
##################################################################################
##Programa    # fPercVt         |Autor  | Adilson Silva      |Data | 04/11/2024 ##
##################################################################################
##Desc.       # Retorna o Percentual de Desconto do Vale Transporte             ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fPercVt()

Local aOldAtu := GETAREA()
Local nRet    := 6

// Busca o Percentual no Cadastro de Verbas
SRV->(dbSetOrder( 2 ))
If SRV->(dbSeek( xFilial("SRV") + "0051" ))
   If SRV->RV_PERC > 0 .And. SRV->RV_PERC < 100
      nRet := SRV->RV_PERC
   EndIf
EndIf
SRV->(dbSetOrder( 1 ))

// Busca o Percentual do Desconto do Vale Transporte do Sindicato
If RCE->(FieldPos("RCE_PERCVT")) > 0 .And. RCE->RCE_PERCVT > 0
   nRet := RCE->RCE_PERCVT
EndIf

RESTAREA( aOldAtu )

Return( nRet )

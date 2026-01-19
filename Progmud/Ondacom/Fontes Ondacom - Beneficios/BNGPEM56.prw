#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*
##################################################################################
##Programa    # BNGPEM56        |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Importacao dos Valores da Gestao de Saldos do Vale Transporte   ##
##            # Processa o Ajuste dos Valores Efetivamente Creditados           ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEM56()   // U_BNGPEM56()

Local bProcesso := {|oSelf| fProcessa( oSelf )}

Private cCadastro  := "Importação da Gestão de Saldos do VT"
Private cPerg      := "BNGPEM56"
Private cStartPath := GetSrvProfString("StartPath","")
Private cDescricao

fAsrPerg()
Pergunte(cPerg,.F.)

cDescricao := "Rotina para processar a importação dos valores da Gestão de Saldos " + Chr(13) + Chr(10)
cDescricao += "para compra do Vale Transporte."

tNewProcess():New( "SRA" , cCadastro , bProcesso , cDescricao , cPerg,,,,,.T.,.F.  )

Return

/*
##################################################################################
##Programa    # BNGPEM56        |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Importacao dos Valores da Gestao de Saldos do Vale Transporte   ##
##            # Processa o Ajuste dos Valores Efetivamente Creditados           ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcessa( oSelf )

Local bIntegra   := {|| MsgMeter( {|oMeter,oText,oDlg,lEnd| U_fMakeXml(aXmlCabec, aXmlDetail, .T., , , oMeter, oText, oDlg, @lEnd) },"Integrando Planilha ao Excel...","Aguarde...",.T.)}
Local cArqLer    := ""
Local cPath      := ""
Local cArquivo   := ""
Local nTamFile   := 0
Local nPasso     := 0
Local cBuffer    := ""
Local nTotal     := 0
Local nContad    := 0
Local nPosOld    := 0
Local nTamRegs   := 240
Local nTamBuffer := 0
Local aSaldos    := {}
Local nLinha     := 0
Local cDatarq    := ""
Local lContinua  := .T.
Local lAchouSra  := .F.
Local lAchouZvb  := .F.
Local cTexto     := ""
Local uData      := ""
Local cStatus    := ""
Local nPos, nX

// Variaveis do Controle de Saldos
Local nValPedido := 0
Local nTotPedido := 0
Local nDedPedido := 0
Local nValGestao := 0
Local nSdoGestao := 0

// Variaveis dos Registros
Local cFil     := ""
Local cMatric  := ""
Local cCpf     := ""
Local cNome    := ""
Local cIdBenef := ""
Local nValCred := 0
Local nValPedi := 0
Local cDescBen := ""
Local cCodFil  := ""
Local cCabMat  := ""
Local cCabCpf  := ""
Local cCabNome := ""
Local cCabIdBn := ""
Local cCabValR := ""
Local cCabDBen := ""
Local cCabFil  := ""

Private nHdl

Private dDtRef   := Ctod("")
Private lEfetivo := .F.
Private cLayOut  := ""
Private aLayOut  := {}
Private cPeriodo := ""

// Variaveis para Uso no Excel
Private aXmlCabec  := {}
Private aXmlDetail := {}

Pergunte(cPerg,.F.)
 dDtRef   := mv_par01
 cPath    := Alltrim( mv_par02 )
 cArquivo := Alltrim( mv_par03 )
 cLayOut  := Str(mv_par04,1)     // 1=Sodexo Pass - 2=Alelo - 3=VB Servicos - 4=Accor Ticket
 lEfetivo := mv_par05 == 2
 cPeriodo := mv_par06

// Valida o Layout Selecionado
If !fVldFornec(cLayOut)
   Aviso("ATENCAO","Layout Selecionado Não Consta no Cadastro de Fornecedores dos Benefícios",{"Sair"})
   Return
EndIf

// Valida o Periodo Selecionado. No Momento Apenas o Periodo 1 Esta Liberado
If cPeriodo <> "1"
   Aviso("ATENCAO","Somente o Período 1 Está Liberado para Compensação!",{"Sair"})
   Return
EndIf

// Busca o Layout Selecionado
aLayOut := fDetLayOut()
If Len(aLayOut) <= 0
   Aviso("ATENCAO","Layout Selecionado Ainda em Desenvolvimento! Contatar o Suporte NGSi!",{"Sair"})
   Return
EndIf

cPath += If(Right(cPath,1) <> "\","\","")
cArqLer := cPath + cArquivo
If !File( cArqLer )
   Aviso( "ATENCAO","Arquivo de Origem Não Encontrado ( " + cArquivo + " )!",{ "Sair" })
   Return
EndIf

cDatarq := MesAno( dDtRef )
If !fVldPeriodo( cDatarq )
   Return
EndIf

nHdl := fOpen(cArqLer,2)
If nHdl == -1
   Aviso( "ATENCAO","Nao foi possível abrir o arquivo de origem!",{ "Sair" })
   Return
EndIf

If lEfetivo
   If Aviso( "ATENCAO","Confirma o processamento para atualização dos saldos do Vale Transporte?",{ "Sim","Não" }) == 2
      Return
   EndIf
EndIf

// Monta o Cabecalho
Aadd(aXmlCabec,{ "Filial"            , "", "", .T. })    // 01 - Filial
Aadd(aXmlCabec,{ "Matrícula"         , "", "", .T. })    // 02 - Matricula
Aadd(aXmlCabec,{ "CPF"               , "", "", .T. })    // 03 - CPF
Aadd(aXmlCabec,{ "Nome"              , "", "", .T. })    // 04 - Nome do Funcionario
Aadd(aXmlCabec,{ "Cod Transporte"    , "", "", .T. })    // 05 - Codigo do Meio de Transporte
Aadd(aXmlCabec,{ "Descr Transporte"  , "", "", .T. })    // 06 - Descricao do Meio de Transporte
Aadd(aXmlCabec,{ "Valor Original"    , "", "", .F. })    // 07 - Valor Original Calculado
Aadd(aXmlCabec,{ "Valor Compensado"  , "", "", .F. })    // 08 - Valor a Deduzir do Calculo
Aadd(aXmlCabec,{ "Saldo Efetivado"   , "", "", .F. })    // 09 - Valor Efetivamente Creditado
Aadd(aXmlCabec,{ "Valor Compensação" , "", "", .F. })    // 10 - Valor da Compensação
Aadd(aXmlCabec,{ "Saldo Compensação" , "", "", .F. })    // 11 - Saldo da Compensação
Aadd(aXmlCabec,{ "Situação"          , "", "", .T. })    // 12 - Status do Registro

SRA->(dbSetOrder( 01 ))    // RA_MAT+RA_FILIAL
ZV7->(dbSetOrder( 01 ))    // ZV7_FILIAL+ZV7_TIPO+ZV7_CODIGO
ZVB->(dbSetOrder( 01 ))    // ZVB_FILIAL+ZVB_MAT+ZVB_DATARQ+ZVB_PERIOD+ZVB_TIPO+ZVB_CODIGO

nTamFile := fSeek( nHdl, 0, 2 )
nPasso   := 1
cBuffer  := ""
nTotal   := U_fLinhasHdl(nHdl,@nTamRegs)  //Int(nTamFile/nTamRegs)

oSelf:SetRegua1( nTotal )

fSeek( nHdl, 0, 0 )
Do While nPasso < nTamFile
   cBuffer := Space( nTamRegs )
   nPosOld := FSeek( nHdl, 0, 1 )            // Armazena a posicao atual no arquivo
   fRead( nHdl, @cBuffer, nTamRegs )
   
   nTamBuffer := At( Chr(13), cBuffer )
   If nTamBuffer == 0
      If nPasso + Len( cBuffer ) < nTamFile
         fSeek( nHdl, nPosOld, 0 )           // Retorno a posicao antiga
         nTamRegs += 100
         Loop
      EndIf
      nTamBuffer := Len( cBuffer )
   EndIf
   nTamBuffer++

   fSeek( nHdl, nPosOld, 0 )              // Retorno a posicao antiga
   cBuffer := Space( nTamBuffer )
   fRead( nHdl, @cBuffer, nTamBuffer )
   cBuffer := SubStr(cBuffer,1,Len(cBuffer)-2)
   nLinha++

   cTexto := Alltrim(Str(nLinha,10)) + " de " + Alltrim(Str(nTotal,10))
   oSelf:IncRegua1( "Carregando Lançamentos (" + cTexto + ")..." )
   If oSelf:lEnd
      lContinua := .F.
      Exit
   EndIf

   cMatric := "" ; cCpf     := "" ; cDescBen := ""
   cNome   := "" ; cIdBenef := "" ; nValCred := 0
   cCodFil := "" ; nContad  := 0
   Do While nContad < 50
      nContad++

      If ( nPos := At(";",cBuffer) ) == 0
         nPos := Len( cBuffer ) + 1
      EndIf

      uData := Alltrim(SubStr(cBuffer,1,nPos-1))
      If nContad == aLayOut[1,2]          // MATRICULA
         cCabMat  := Alltrim(uData)
         cMatric  := StrZero(Val(Right(uData,6)),06)
      ElseIf nContad == aLayOut[2,2]      // CPF
         cCabCpf  := Alltrim(uData)
         cCpf     := StrZero(Val(StrTran(StrTran(uData,".",""),"-","")),11)
      ElseIf nContad == aLayOut[3,2]      // NOME
         cCabNome := Alltrim(uData)
         cNome    := uData
      ElseIf nContad == aLayOut[4,2]      // IDENTIFICADOR DO BENEFICIO (MEIO DE TRANSPORTE)
         cCabIdBn := Alltrim(uData)
         cIdBenef := StrTran(uData,".","")
      ElseIf nContad == aLayOut[5,2]      // VALOR CREDITADO
         cCabValR := Alltrim(uData)
         nValCred := Val(StrTran(StrTran(StrTran(uData,".",""),",","."),"R$",""))
      ElseIf nContad == aLayOut[6,2]      // DESCRICAO DO BENEFICIO
         cCabDBen := Alltrim(uData)
         cDescBen := uData
      ElseIf nContad == aLayOut[7,2]      // VALOR ORIGINAL CALCULADO
         nValPedi := Val(StrTran(StrTran(StrTran(uData,".",""),",","."),"R$",""))
      ElseIf nContad == aLayOut[8,2]      // FILIAL
         cCabFil  := Alltrim(uData)
         cCodFil  := StrZero(Val(Right(uData,6)),fwSizeFilial() )
      EndIf
      cBuffer := SubStr(cBuffer,nPos+1,Len(cBuffer)-nPos)

      If Empty( cBuffer )
        Exit
      EndIf
   EndDo
   If nLinha == 1 .And. ( cCabMat <> aLayOut[1,3] .Or. cCabCpf <> aLayOut[2,3] .Or. cCabNome <> aLayOut[3,3] .Or. cCabIdBn <> aLayOut[4,3] .Or. cCabValR <> aLayOut[5,3] .Or. cCabDBen <> aLayOut[6,3] .Or. cCabFil <> aLayOut[8,3])
      Aviso("ATENCAO","Arquivo " + cArqLer + " com Estutura Invalida! Favor Verificar!",{"Sair"})
      lContinua := .F.
      Exit
   ElseIf nLinha > 1 .And. nValCred > 0
      Aadd(aSaldos,{cMatric, cCpf, cNome, cIdBenef, nValCred, cDescBen, nValPedi, cCodFil})
   EndIf

   nPasso += nTamBuffer
EndDo
fClose(nHdl)

// Grava os Valores da Gestao de Saldos
If lContinua
   oSelf:SetRegua2( Len(aSaldos) )
   For nX := 1 To Len(aSaldos)
      // Verifica a Filial e Matricula do Funcionario
      fDetMatricula( @cFil, @cMatric, cCpf, aSaldos[nX], @cStatus, @lAchouSra )

      // Incrementa Barra de Progressão
      oSelf:IncRegua2( "Atualizando Saldos " + SRA->(RA_FILIAL + " " + RA_MAT + " " + RA_NOME) + "..." )

      If lAchouSra .And. SRA->RA_SITFOLH <> "D"
         nTotPedido := 0
         nDedPedido := 0  

         If ( nValGestao := aSaldos[nX,5] ) > 0
            nSdoGestao := nValGestao
            dbSelectArea( "ZVB" )  // ZVB_FILIAL+ZVB_MAT+ZVB_DATARQ+ZVB_PERIOD+ZVB_TIPO+ZVB_CODIGO
            lAchouZvb := dbSeek( SRA->(RA_FILIAL + RA_MAT) + cDatarq )
            Do While !Eof() .And. ZVB->(ZVB_FILIAL + ZVB_MAT + ZVB_DATARQ) == SRA->(RA_FILIAL + RA_MAT) + cDatarq
               If ZVB->ZVB_TIPO <> "1" .Or. ZVB->ZVB_PERIOD <> cPeriodo
                  dbSkip()
                  Loop
               EndIf

               // Atualiza os Saldos
               nValPedido := If(ZVB->ZVB_VLORIG > 0, ZVB->ZVB_VLORIG, ZVB->ZVB_TTVALE)
               If nSdoGestao >= nValPedido
                  nDedPedido := nValPedido
                  nTotPedido := 0
                  nSdoGestao -= nValPedido
               Else
                  nDedPedido := nSdoGestao
                  nTotPedido := nValPedido - nSdoGestao
                  nSdoGestao := 0
               EndIf
               cStatus := "Registro Sem Compensacao"

               If lEfetivo
                  RecLock("ZVB",.F.)
                  ZVB->ZVB_VLORIG := nValPedido
                  ZVB->ZVB_TTVALE := nTotPedido
                  ZVB->ZVB_VLFUNC := 0
                  ZVB->ZVB_VLEMPR := 0
                  MsUnlock()
               EndIf
               cStatus := "Registro Compensado"

               // Alimenta o Array do Excel
               Aadd(aXmlDetail,{ SRA->RA_FILIAL,         ;  // 01 - Filial
                                 SRA->RA_MAT,            ;  // 02 - Matricula
                                 SRA->RA_CIC,            ;  // 03 - CPF
                                 SRA->RA_NOME,           ;  // 04 - Nome do Funcionario
                                 ZVB->ZVB_CODIGO,        ;  // 05 - Codigo do Meio de Transporte
                                 ZVB->ZVB_DESC,          ;  // 06 - Descricao do Meio de Transporte
                                 nValPedido,             ;  // 07 - Valor Original Calculado
                                 nDedPedido,             ;  // 08 - Valor a Deduzir do Calculo
                                 nTotPedido,             ;  // 09 - Valor Efetivamente Creditado
                                 nValGestao,             ;  // 10 - Valor da Compensação
                                 nSdoGestao,             ;  // 11 - Saldo da Compensação
                                 cStatus}                )  // 12 - Status do Registro

               dbSkip()
            EndDo
         EndIf
      EndIf
      If !lAchouSra .Or. SRA->RA_SITFOLH == "D" .Or. !lAchouZvb
         cStatus := If(SRA->RA_SITFOLH == "D","Funcionario Demitido",cStatus)
         cStatus := If(lAchouSra .And. !lAchouZvb,"Nao Encontrado Meio de Transporte",cStatus)
         Aadd(aXmlDetail,{ cFil,                            ;  // 01 - Filial
                           cMatric,                         ;  // 02 - Matricula
                           cCpf,                            ;  // 03 - CPF
                           aSaldos[nX,03],                  ;  // 04 - Nome do Funcionario
                           aSaldos[nX,04],                  ;  // 05 - Codigo do Meio de Transporte
                           aSaldos[nX,06],                  ;  // 06 - Descricao do Meio de Transporte
                           aSaldos[nX,07],                  ;  // 07 - Valor Original Calculado
                           aSaldos[nX,07]-aSaldos[nX,05],   ;  // 08 - Valor a Deduzir do Calculo
                           aSaldos[nX,05],                  ;  // 09 - Valor Efetivamente Creditado
                           nValGestao,                      ;  // 10 - Valor da Compensação
                           nValGestao,                      ;  // 11 - Saldo da Compensação
                           cStatus}                         )  // 12 - Status do Registro
      EndIf

   Next nX
EndIf

// Gera o Arquivo Excel
If Len(aXmlDetail) > 0 .And. Aviso("ATENCAO","Gerar Log de Ocorrências?",{"Sim","Não"}) == 1
   Eval( bIntegra )
EndIf

Return

/*
##################################################################################
##Programa    # fVldPeriodo     |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Validar se o Layout Selecionado Esta em Uso                     ##
##            # 1=Sodexo Pass - 2=Alelo - 3=VB Servicos - 4=Accor Ticket        ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fVldFornec(cLayOut)

Local aOldAtu  := GETAREA()
Local cCodForn := ""
Local lRet     := .F.

If cLayOut == "1"           // Sodexo Pass
   cCodForn := "001"
ElseIf cLayOut == "2"       // Alelo
   cCodForn := "002"
ElseIf cLayOut == "3"       // VB Servicos
   cCodForn := "003"
ElseIf cLayOut == "4"       // Accor Ticket
   cCodForn := "004"
ElseIf cLayOut == "5"       // Específico Ondacom - Accor Ticket
   cCodForn := "004"
EndIf

If !Empty(cCodForn)
   ZV9->(dbSetOrder( 1 ))   // ZV9_FILIAL+ZV9_CODIGO
   lRet := ZV9->(dbSeek( xFilial("ZV9") + cCodForn ))
EndIf

RESTAREA( aOldAtu )

Return( lRet )

/*
##################################################################################
##Programa    # fVldPeriodo     |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Validar o Periodo de Compensacao dos Saldos do Vale Transporte  ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fVldPeriodo( cDatarq )

Local aOldAtu  := GETAREA()
Local lRet     := .T.
Local cQuery   := ""
Local lCalculo := .F.
Local lSaldos  := .F.

cQuery += " SELECT COUNT(*) AS ZVB_TOTREG,"
cQuery += "        ISNULL(SUM(ZVB.ZVB_VLORIG),0) AS ZVB_VLORIG"
cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB"
cQuery += " WHERE ZVB.D_E_L_E_T_ <> '*'"
cQuery += "   AND ZVB.ZVB_DATARQ = '" + cDatarq + "'"
cQuery += "   AND ZVB.ZVB_PERIOD = '" + cPeriodo + "'"
cQuery += "   AND ZVB.ZVB_TTVALE > 0"

cQuery := ChangeQuery( cQuery )
TCQuery cQuery New Alias "WZVB"
TcSetField( "WZVB" , "ZVB_TOTREG" , "N" , 10 , 0 )
TcSetField( "WZVB" , "ZVB_VLORIG" , "N" , 12 , 2 )
lCalculo := WZVB->ZVB_TOTREG > 0
lSaldos  := WZVB->ZVB_VLORIG > 0
WZVB->(dbCloseArea())

If !lCalculo
   Aviso("ATENCAO","Nao Existem Cálculos Para o Periodo Selecionado! ",{"Sair"})
   lRet := .F.
ElseIf lCalculo .And. lSaldos
   If Aviso("ATENCAO","Os Saldos Já Foram Importados Para o Periodo Selecionado! Continua? ",{"Nao","Sim"}) == 1
      lRet := .F.
   EndIf
EndIf

RESTAREA( aOldAtu )

Return( lRet )

/*
##################################################################################
##Programa    # fDetLayOut      |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Carrega o Layout do Arquivo Conforme o Fornecedor Selecionado   ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fDetLayOut()

Local aRet := Array(8,3)

If     cLayOut == "1"       // Sodexo Pass
ElseIf cLayOut == "2"       // Alelo
   aRet[1,1] := "cMatric"   ; aRet[1,2] := 01  ; aRet[1,3] := "MATRÍCULA"
   aRet[2,1] := "cCpf"      ; aRet[2,2] := 03  ; aRet[2,3] := "CPF"
   aRet[3,1] := "cNome"     ; aRet[3,2] := 02  ; aRet[3,3] := "NOME DO FUNCIONÁRIO"
   aRet[4,1] := "cIdBenef"  ; aRet[4,2] := 07  ; aRet[4,3] := "CÓDIGO BENEFÍCIO"
   aRet[5,1] := "nValCred"  ; aRet[5,2] := 14  ; aRet[5,3] := "SUBTOTAL COM RC"
   aRet[6,1] := "cDescBen"  ; aRet[6,2] := 08  ; aRet[6,3] := "DESCRIÇÃO"
   aRet[7,1] := "nValPedi"  ; aRet[7,2] := 11  ; aRet[7,3] := "SUBTOTAL SEM RC"
   aRet[8,1] := "cCodFil"   ; aRet[8,2] := 00  ; aRet[8,3] := "FILIAL"
ElseIf cLayOut == "3"       // VB Servicos
   aRet[1,1] := "cMatric"   ; aRet[1,2] := 06  ; aRet[1,3] := "MATRÍCULA"
   aRet[2,1] := "cCpf"      ; aRet[2,2] := 08  ; aRet[2,3] := "CPF"
   aRet[3,1] := "cNome"     ; aRet[3,2] := 07  ; aRet[3,3] := "FUNCIONÁRIO"
   aRet[4,1] := "cIdBenef"  ; aRet[4,2] := 10  ; aRet[4,3] := "CÓDIGO"
   aRet[5,1] := "nValCred"  ; aRet[5,2] := 18  ; aRet[5,3] := "TOTAL_POUPADOR"
   aRet[6,1] := "cDescBen"  ; aRet[6,2] := 11  ; aRet[6,3] := "DESCRIÇÃO"
   aRet[7,1] := "nValPedi"  ; aRet[7,2] := 15  ; aRet[7,3] := "TOTAL_ORIGINAL"
   aRet[8,1] := "cCodFil"   ; aRet[8,2] := 00  ; aRet[8,3] := "FILIAL"
ElseIf cLayOut == "4"       // Accor Ticket
   aRet[1,1] := "cMatric"   ; aRet[1,2] := 01  ; aRet[1,3] := "Matrícula"
   aRet[2,1] := "cCpf"      ; aRet[2,2] := 00  ; aRet[2,3] := ""
   aRet[3,1] := "cNome"     ; aRet[3,2] := 02  ; aRet[3,3] := "Nome do Usuário"
   aRet[4,1] := "cIdBenef"  ; aRet[4,2] := 00  ; aRet[4,3] := ""
   aRet[5,1] := "nValCred"  ; aRet[5,2] := 06  ; aRet[5,3] := "CREDITO"
   aRet[6,1] := "cDescBen"  ; aRet[6,2] := 00  ; aRet[6,3] := ""
   aRet[7,1] := "nValPedi"  ; aRet[7,2] := 03  ; aRet[7,3] := "Valor Beneficio"
   aRet[8,1] := "cCodFil"   ; aRet[8,2] := 00  ; aRet[8,3] := "FILIAL"
ElseIf cLayOut == "5"       // Específico Cliente Ondacom
   aRet[1,1] := "cMatric"   ; aRet[1,2] := 02  ; aRet[1,3] := "Matrícula"
   aRet[2,1] := "cCpf"      ; aRet[2,2] := 00  ; aRet[2,3] := ""
   aRet[3,1] := "cNome"     ; aRet[3,2] := 03  ; aRet[3,3] := "Nome do Usuário"
   aRet[4,1] := "cIdBenef"  ; aRet[4,2] := 00  ; aRet[4,3] := ""
   aRet[5,1] := "nValCred"  ; aRet[5,2] := 07  ; aRet[5,3] := "CREDITO"
   aRet[6,1] := "cDescBen"  ; aRet[6,2] := 00  ; aRet[6,3] := ""
   aRet[7,1] := "nValPedi"  ; aRet[7,2] := 04  ; aRet[7,3] := "Valor Beneficio"
   aRet[8,1] := "cCodFil"   ; aRet[8,2] := 01  ; aRet[8,3] := "Filial"
EndIf

Return( aClone(aRet) )

/*
##################################################################################
##Programa    # fDetMatricula   |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Identifica o Funcionario Processado                             ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fDetMatricula( cFil, cMat, cCpf, aSaldos, cStatus, lAchou )

Local aOldAtu := GETAREA()
Local nSraMatOrd := RetOrder("SRA","RA_MAT+RA_FILIAL")
Local nSraCicOrd := RetOrder("SRA","RA_CIC+RA_FILIAL+RA_MAT")
Local cFilZero   := Replicate("0",fwSizeFilial())

// Reinicia as Variaveis
cFil    := aSaldos[8]
cMat    := aSaldos[1]
cCpf    := aSaldos[2]
lAchou  := .F.
cStatus := ""

If Empty(cFil) .Or. cFil == cFilZero .Or. Empty(cMat) .Or. cMat == "000000"
   dbSelectArea( "SRA" )
   If Empty(cCpf) .And. Empty(cMat)
      cStatus := "Registro Sem Matrícula e CPF"
   Else
      If !Empty(cMat) .And. cMat <> "000000"
         dbSetOrder( nSraMatOrd )
         dbSeek( cMat )
         Do While !Eof() .And. SRA->RA_MAT == cMat
            cFil := SRA->RA_FILIAL
            If SRA->RA_SITFOLH <> "D" .And. !( SRA->RA_RESCRAI $ "30/31" )
               Exit
            EndIf
            dbSkip()
         EndDo
      Else
         dbSetOrder( nSraCicOrd )
         dbSeek( cCpf )
         Do While !Eof() .And. SRA->RA_CIC == cCpf
            cFil := SRA->RA_FILIAL
            cMat := SRA->RA_MAT
            If SRA->RA_SITFOLH <> "D" .And. !( SRA->RA_RESCRAI $ "30/31" )
               Exit
            EndIf
            dbSkip()
         EndDo
      EndIf
   EndIf
EndIf

dbSetOrder( 1 )
If !Empty(cFil) .And. !Empty(cMat) .And. SRA->(dbSeek(cFil + cMat))
   lAchou := .T.
Else
   cStatus := "Funcionário Não Encontrado"
EndIf

RESTAREA( aOldAtu )

Return()

/*
##################################################################################
##Programa    # fAsrPerg        |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Inclui as Perguntas da Rotina                                   ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fAsrPerg()

Local aRegs := {}

// Verifica a Criacao do Grupo de Consultas F3
// Parametro 1 --> Nome da Consulta Padrao
// Parametro 2 --> Ordem para Retorno do Conteudo (MV_PAR??)
// Parametro 3 --> Tipo do Retornoµ (1=Arquivos - 2=Pastas)
// Parametro 4 --> Ordem para Retorno do 2o Conteudo (MV_PAR??)
// Parametro 5 --> Indica se Deve Recriar Pergunta da Pesquisa de Arquivos
U_fUPath( "BGPM56" , 02, 1, 03, .F. )

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{ cPerg,'01','Data Referencia ?          ','','','mv_ch1','D',08,0,0,'G','NaoVazio    ','mv_par01',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''             ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'02','Local de Origem ?          ','','','mv_ch2','C',60,0,0,'G','NaoVazio    ','mv_par02',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''             ,'','','' ,'BGPM56','' })
aAdd(aRegs,{ cPerg,'03','Nome do Arquivo ?          ','','','mv_ch3','C',60,0,0,'G','NaoVazio    ','mv_par03',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''             ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'04','LayOut do Arquivo ?        ','','','mv_ch4','N',01,0,0,'C','            ','mv_par04','Sodexo Pass'      ,'','','','','Alelo'            ,'','','','','VB Servicos'         ,'','','','','Accor Ticket'     ,'','','','','Espec Ondacom','','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'05','Tipo Processamento ?       ','','','mv_ch5','N',01,0,0,'C','            ','mv_par05','Simulado'         ,'','','','','Efetivo'          ,'','','','',''                    ,'','','','',''                 ,'','','','',''             ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'06','Periodo a Compensar ?      ','','','mv_ch6','C',01,0,0,'G','U_fBnfPer(1)','mv_par06',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''             ,'','','' ,'      ','' })

U_fValidPerg(aRegs,cPerg)

Return

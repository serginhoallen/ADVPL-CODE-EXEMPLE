//{IX} ================================================================================
//{IX} 000038 = User Function IPSM078x()
//{IX} 000098 = Static Function OkGeraArquivo()
//{IX} 001272 = Static Function IPSM078PERG(cPerg)
//{IX} 001314 = Static Function Edicao_dos_Dados()
//{IX} 001349 = Static Function Sair()
//{IX} 001362 = static Function AjustaSx1(cPerg, aPergs)
//{IX} 001423 = Static function LimpaFlag()
//{IX} ================================================================================
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"
#include "protheus.ch"
#Define  CRLF    (chr(13)+chr(10))
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³IPSM078  ³ Autor ³ Joao Mattos           ³ Data ³29/11/2007³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Irá gerar arquivo texto contendo Demonstrativo de produção ³±±
//±±³          ³ e Movimentação de Produtos.                                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ IPSM078()                                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ Nenhum                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ Nenhum                                                     ³±±
//±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Especifico para Petroquimica                               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³                          ULTIMAS ALTERACOES                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³            ³        ³                                                 ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function IPSM078x()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Declaracao de Variaveis                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Local aArea := GetArea()
   Local aAreaAtu := GetArea()
   Private cPerg     := PADR("IPM078",10)
   Private aPerg     := {}
   Private aSays     := {}
   Private aButtons  := {}
   Private cCadastro := OemToAnsi('Demonstrativo de Produção e Movimentação de Produtos')
   Private nOpca     := 0
   Private cPasta
   Private cArquivo
   Private cArqLog
   Private dDatFecEst := GetMv("MV_ULMES") // data fechamento do estoque
   Private cAgenteReg := Left(Trim(GetMv("IP_ARIIPS" )),10) // codigo do agente regulado informante - 3092678432
   Private cCodSIMP   := Left(Trim(GetMv("IP_CODINST")),07) // codigo SIMP da Petroquimica - CODIGO DE INSTALACAO - 1034306
   Private cCodANPMUN := Left(Trim(GetMv("IP_ANPMUNI")),07) // codigo ANP do municipio da Petroquimica
   Private cCodANPATI := Left(Trim(GetMv("IP_ANPATIV")),05) // codigo ANP da atividade economica da Petroquimica
   Private cGrpnlis   := GetMv("IP_GRPNLIS") // grupos que nao sera listados no relatorio
   Private aDados     := {}
   Private aTemp      := {}
   // Cria grupo de perguntas
   IPSM078PERG(cPerg)
   AADD(aSays,OemToAnsi(' Este programa tem como objetivo gerar um arquivo texto relativo') )
   AADD(aSays,OemToAnsi(' ao Demonstrativo de Produção e Movimentação de Produtos.') )
   AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
   AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
   AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
FormBatch( cCadastro, aSays, aButtons )
   If nOpca == 1
      Processa  ({|| OkGeraArquivo() }, 'Gerando arquivo texto...')
   Endif
   RestArea(aArea)
Return Nil
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³OkGeraArquivo ³ Autor ³ Joao Mattos       ³ Data ³29/11/2007³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Gerar arquivo texto relativo ao Demonstrativo de Produção  ³±±
//±±³          ³ e Movimentação de Produtos.                                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ OkGeraArquivo()                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ IPMS078                                                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³                          ULTIMAS ALTERACOES                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³            ³        ³                                                 ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function OkGeraArquivo()
   Local aArea        := GetArea()
   Local cCount       := ""
   Local cSelect      := ""
   Local cFrom        := ""
   Local cQuery       := ""
   Local cWhere       := ""
   Local cOrder       := ""
   Local dDataDe      := Ctod('')
   Local dDataAte     := Ctod('')
   Local dDtSldI      := Ctod('')
   Local dDtSldF      := Ctod('')
   Local cTexto       := ""
   Local nQtdeTES     := 0
   Local nContador    := 0
   Local nSldFLt      := 0
   Local nSldFKg      := 0
   Local nSldILt      := 0
   Local nSldIKg      := 0
   Local nQtdeLitros  := 0
   Local nQtdeKilos   := 0
   Local cCGC         := "00000000000000"
   Local cSIMP        := "0000000" // Codigo SIMP
   Local cANPMunici   := "0000000" // Codigo ANP do Municipio
   Local cANPAtivid   := "00000" // Codigo da Atividade Economica do Municipio
   Local cCodProduto := ""
   Local cCodInst2    := ""
   Local lCriouAraLog := .f.
   Local lCriaNovoArq := .f.
   Local lInicio      := .T.
   Local cMesAno
   Local nX
   Local nHdl  // Arquivo Texto de Demonstrativo
   Local nHdl2 // Arquivo Texto de Log
   Local nQtLtCodigo  := 0 // Quantidade em Litros por codigo operacao + produto
   Local nQtKgCodigo  := 0 // Quantidade em Kilos por codigo operacao + produto
   Pergunte(cPerg,.f.) // Atualiza Perguntas
   cMesAno := Mv_Par01
   cPasta  := Trim(Mv_Par02)
   If Right(cPasta,1) <> '\'
      cPasta += '\'
   EndIf
   cArquivo := cPasta + "DPMP" + Left(cMesAno,2) + Right(cMesAno,4) + ".txt"
   cArqLog  := "Log_" + Substr(Dtos(dDataBase),3,2) + Substr(Dtos(dDataBase),5,2) + Substr(Dtos(dDataBase),7,2) + "_" + Left(Time(),2) + "_" + Substr(Time(),4,2) + "_" + Right(Time(),2) + ".CSV" // Nome do arquivo texto de Log de movimentos sem codigo de operacao
   lCriaNovoArq := Iif(Mv_Par03==1,.t.,.f.)
   //Montagem das datas
   dDataDe  := Stod( Right(cMesAno,4) + Left(cMesAno,2) + "01" )
   dDataAte := LastDay(dDataDe)
   dDtSldI  := dDataDe - 1    // Data do Saldo Inicial
   dDtSldF  := dDataAte      // Data do Saldo Final
   If lCriaNovoArq == .t.
      cCount  := " SELECT COUNT(*) AS NREGS "
      cSelect := " SELECT F4_TIPO "
      cSelect += " ,F4_CODIGO "
      cSelect += " ,F4_OPEREGU " // CODIGO DA OPERACAO DE PRODUTO REGULADO
      cSelect += " ,F4_OPENREG " // CODIGO DA OPERACAO DE PRODUTO NAO REGULADO
      cFrom   := " FROM " + RetSqlName("SF4") + " SF4 "
      cWhere  := " WHERE SF4.F4_FILIAL = '" + xFilial("SF4") + "' "
      cWhere  += " AND SF4.F4_ESTOQUE = 'S' "
      cWhere  += " AND SF4.D_E_L_E_T_ = ' ' "
      cOrder  := " ORDER BY F4_TIPO, F4_CODIGO  "
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Query para verificar a quantidade de Itens NF Saída  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cQuery := ChangeQuery(cCount+cFrom+cWhere)
      dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRABA", .F., .T.)
      DbGoTop()
      nQtdeTES := TRABA->NREGS
      DbSelectArea("TRABA")
      DbCloseArea()
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Cria arquivo Texto Demonstrativo de Produção e Movimentação de Produtos.       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nQtdeTES > 0
         nHdl := fCreate(cArquivo)
         If FERROR() != 0
            IW_MsgBox("Erro ao criar o arquivo " + cArquivo + ". Código do erro: "+Str(FERROR()),"Atenção","STOP")
            RestArea(aArea)
            Return Nil
         Endif
      EndIf
      SB1->( DbSetOrder(1) ) // Produtos - B1_FILIAL + B1_COD
      SB9->( DbSetOrder(1) ) // Saldos Iniciais - B9_FILIAL + B9_COD + B9_LOCAL
      SA1->( DbSetOrder(1) ) // Clientes - A1_FILIAL + A1_COD + A1_LOJA
      SA2->( DbSetOrder(1) ) // Fornecedores - A2_FILIAL + A2_COD + A2_LOJA
      SF5->( DbSetOrder(1) ) // Tipos de Movimentacao Interna - F5_FILIAL + F5_CODIGO
      ZZE->( DbSetOrder(1) ) // Tipos de Operacoes - ZZE_FILIAL + ZZE_TM + ZZE_CF
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Query para buscar os TES - Tipo de Entrada e Saida   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cQuery := ChangeQuery( cSelect + cFrom + cWhere + cOrder )
      dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TES", .F., .T.)
      DbGoTop()
      ProcRegua(nQtdeTES)
      While !Eof()
         IncProc("Verificando as NF Ent/Saida conforme a TES")
         If TES->F4_TIPO == "E" // Notas Fiscais de Entrada
            cSelect := " SELECT D1_GRUPO, D1_TIPO, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_FORMUL, D1_COD, D1_DTDIGIT, B1_CODSIMP, B1_COD, D1_QUANT, B1_VOLUME, (D1_QUANT * B1_VOLUME) AS QUANTIDADE, B1_DENSIDA, B1_PESO FROM " + RetSqlName("SD1") + " SD1"
            //cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = '" + TES->F4_CODIGO + "' "
            cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D1_COD "
            cSelect += " WHERE SD1.D1_FILIAL = '" + xFilial("SD1") + "' "
            cSelect += " AND SD1.D1_DTDIGIT BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
            cSelect += " AND SD1.D1_TES = '" + TES->F4_CODIGO + "' "
            cSelect += " AND SB1.B1_CODSIMP <> ' ' " // SOMENTE PRODUTOS COM CODIGO SIMP
            //cSelect += " AND SF4.F4_ESTOQUE = 'S' "
            cSelect += " AND (SD1.D1_TIPO = 'D' OR SD1.D1_TIPO = 'N')"
            cSelect += " AND SD1.D_E_L_E_T_ = ' ' "
            cSelect += " ORDER BY  SD1.D1_COD, SB1.B1_CODSIMP"
            MemoWrite("ipsm078x-entrada.sql", cSelect)
            cQuery := ChangeQuery(cSelect)
            dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "ENTRADA", .F., .T.)
            While !Eof()
               if TRIM(ENTRADA->D1_GRUPO) $ cGrpnlis
                  DbSelectArea("ENTRADA")
                  DbSkip()
                  LOOP
               ENDIF
               cCGC       := "00000000000000" // CGC
               cSIMP      := "0000000" // Codigo SIMP
               cANPMunici := "0000000" // Codigo ANP do Municipio
               cANPAtivid := "00000" // Codigo da Atividade Economica do Municipio
               If ENTRADA->D1_TIPO == "DB" .OR. ENTRADA->D1_SERIE <> "LOG" // Tipo Devolução/Beneficiamento OU DIFERENTE DE LOG
                  iF ENTRADA->D1_TIPO == "DB"
                     //Pesquisa Cliente
                     If SA1->(DbSeek(xFilial("SA1") + ENTRADA->D1_FORNECE + ENTRADA->D1_LOJA ))
                        If !Empty(SA1->A1_CGC)
                           cCGC := SA1->A1_CGC
                        EndIf
                        If !Empty(SA1->A1_INSTAL)
                           cSIMP := SA1->A1_INSTAL // codigo SIMP do Cliente
                           If Val(SA1->A1_INSTAL) <= 0
                              cSIMP := Replicate("0",7)
                           EndIf
                        EndIf
                        // codigo do municipio do Cliente
                        If !Empty(SA1->A1_ANPMUNI)
                           cANPMunici := SA1->A1_ANPMUNI // codigo do municipio do Cliente
                        EndIf
                        // codigo da atividade economica do Cliente
                        If !Empty(SA1->A1_ANPATIV)
                           cANPAtivid := SA1->A1_ANPATIV // codigo da atividade economica do Cliente
                        EndIf
                     EndIf
                  Else
                     //Pesquisa Fornecedor
                     If SA2->(DbSeek(xFilial("SA2") + ENTRADA->D1_FORNECE + ENTRADA->D1_LOJA ))
                        If !Empty(SA2->A2_CGC)
                           cCGC  := SA2->A2_CGC
                        EndIf
                        If !Empty(SA2->A2_INSTAL)
                           cSIMP := SA2->A2_INSTAL
                           If Val(SA2->A2_INSTAL) <= 0
                              cSIMP := Replicate("0",7)
                           EndIf
                        EndIf
                        //     If !Empty(SA2->A2_CNAE)
                        //      cANPMunici := SA2->A2_CNAE // codigo do municipio do Fornecedor
                        If !Empty(SA2->A2_ANPMUNI)
                           cANPMunici := SA2->A2_ANPMUNI // codigo do municipio do Fornecedor
                        EndIf
                        //     If !Empty(SA2->A2_SIMP)
                        //      cANPAtivid := SA2->A2_SIMP // codigo da atividade economica do Fornecedor
                        If !Empty(SA2->A2_ANPATIV)
                           cANPAtivid := SA2->A2_ANPATIV // codigo da atividade economica do Fornecedor
                        EndIf
                     EndIf
                  EndIf
                  IF cCGC == "92678432000174" //IPS
                     cANPMunici := "0007408"
                     cANPAtivid := "19225"
                  ENDIF
                  //Quantidade em Litros
                  If ENTRADA->QUANTIDADE < 1
                     nQtdeLitros := 1
                  Else
                     nQtdeLitros := Round(ENTRADA->QUANTIDADE,0)
                  EndIf
                  //Quantidade em Kilos
                  //   nQtdeKilos := ENTRADA->QUANTIDADE * ENTRADA->B1_PESO
                  nQtdeKilos := ( ENTRADA->QUANTIDADE * ENTRADA->B1_DENSIDA ) / 1000
                  If nQtdeKilos < 1
                     nQtdeKilos := 1
                  Else
                     nQtdeKilos := Round(nQtdeKilos,0)
                  EndIf
                  cDocInterno :=  Right(   ( Replicate("0",7) + Right(Alltrim(ENTRADA->D1_DOC),7)  ) ,7)
                  nScan := aScan(aDados,{|x| x[4] == Strzero(Val(ENTRADA->B1_CODSIMP),9) .and. x[9] == cDocInterno .AND. X[12] == cCgc })
                  //.and.
                  If ( nScan==0 )
                     aAdd (  aDados, {;
                     "",; // Contador Sequencial - 1
                     Strzero(Val(If(cSIMP <> "0000000",TES->F4_OPEREGU,TES->F4_OPENREG)),7),; // Codigo da Operacao - 2
                     Strzero(Val(cSIMP),7),; // Codigo da Instalacao - 3
                     Strzero(Val(ENTRADA->B1_CODSIMP),9),; // Codigo SIMP que consta no produto
                     nQtdeLitros,; // Quantidade em Litros
                     nQtdeKilos,; // Quantidade em Kilos
                     Strzero(Val(cANPMunici),7),; // Codigo da ANP do Municipio
                     Strzero(Val(cANPAtivid),5),; // Codigo da ANP da Atividade Economica
                     cDocInterno,; // Numero do Documento (NF Entrada)
                     "04",; // 04 para Notas Fiscais ou 06 para movimentacao interna
                     Substr(ENTRADA->D1_DTDIGIT,7,2) + Substr(ENTRADA->D1_DTDIGIT,5,2) + Left(ENTRADA->D1_DTDIGIT,4),; // Emissao do documento DDMMAAAA
                     cCGC,;
                     ENTRADA->B1_DENSIDA,;
                     ENTRADA->B1_COD,;  // COD PRODUTO
                     'X',;
                     ENTRADA->D1_COD,;
                     .f.;
                     })
                  Else
                     aDados[nScan][5] += nQtdeLitros
                     aDados[nScan][6] += nQtdeKilos
                  EndIf
               ElseIf ENTRADA->D1_SERIE = "LOG" //Notas normais com a serie LOG
                  cSelect := " SELECT * FROM " + RetSqlName("ZF6") + " ZF6 "
                  cSelect += " WHERE ZF6_FILIAL = '" + xFilial("ZF6")  + "' "
                  cSelect += "   AND ZF6_COLETA = '" + ENTRADA->D1_DOC + "' "
                  cSelect += "   AND ZF6_STATUS = 'S' "
                  cSelect += "   AND D_E_L_E_T_ = ' ' "
                  MemoWrite("ipsm078x-cERTIFICADOS.sql", cSelect)
                  cQuery := ChangeQuery(cSelect)
                  dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "CERTIF", .F., .T.)
                  While !Eof()
                     //Pesquisa Fornecedor
                     If SA2->(DbSeek(xFilial("SA2") + CERTIF->ZF6_CODFOR ))
                        If !Empty(SA2->A2_CGC)
                           cCGC  := SA2->A2_CGC
                        EndIf
                        If !Empty(SA2->A2_INSTAL)
                           cSIMP := SA2->A2_INSTAL
                           If Val(SA2->A2_INSTAL) <= 0
                              cSIMP := Replicate("0",7)
                           EndIf
                        EndIf
                        If !Empty(SA2->A2_ANPMUNI)
                           cANPMunici := SA2->A2_ANPMUNI // codigo do municipio do Fornecedor
                        EndIf
                        If !Empty(SA2->A2_ANPATIV)
                           cANPAtivid := SA2->A2_ANPATIV // codigo da atividade economica do Fornecedor
                        EndIf
                     EndIf
                     IF cCGC == "92678432000174" //IPS
                        cANPMunici := "0007408"
                        cANPAtivid := "19225"
                     ENDIF
                     //Quantidade em Litros
                     If CERTIF->ZF6_QTDE < 1
                        nQtdeLitros := 1
                     Else
                        nQtdeLitros := Round(CERTIF->ZF6_QTDE,0)
                     EndIf
                     //Quantidade em Kilos
                     //   nQtdeKilos := ENTRADA->QUANTIDADE * ENTRADA->B1_PESO
                     nQtdeKilos := ( CERTIF->ZF6_QTDE * ENTRADA->B1_DENSIDA ) / 1000
                     If nQtdeKilos < 1
                        nQtdeKilos := 1
                     Else
                        nQtdeKilos := Round(nQtdeKilos,0)
                     EndIf
                     If !Empty( CERTIF->ZF6_CERTIF )
                        cDocInterno :=  Right(   ( Replicate("0",7) + Right(Alltrim(CERTIF->ZF6_CERTIF),7)  ) ,7)
                     ElseIf !Empty( CERTIF->ZF6_NF )
                        cDocInterno :=  Right(   ( Replicate("0",7) + Right(Alltrim(CERTIF->ZF6_NF ),7)  ) ,7)
                     Else
                        cDocInterno :=  Right(   ( Replicate("0",7) + Right(Alltrim(ENTRADA->D1_DOC ),7)  ) ,7)
                     EndIf
                     nScan := aScan(aDados,{|x| x[4] == Strzero(Val(ENTRADA->B1_CODSIMP),9) .and. x[9] == cDocInterno .AND. X[12] == cCgc })
                     //.and.
                     If ( nScan==0 )
                        aAdd (  aDados, {;
                        "",; // Contador Sequencial - 1
                        Strzero(Val(If(cSIMP <> "0000000",TES->F4_OPEREGU,TES->F4_OPENREG)),7),; // Codigo da Operacao - 2
                        Strzero(Val(cSIMP),7),; // Codigo da Instalacao - 3
                        Strzero(Val(ENTRADA->B1_CODSIMP),9),; // Codigo SIMP que consta no produto
                        nQtdeLitros,; // Quantidade em Litros
                        nQtdeKilos,; // Quantidade em Kilos
                        Strzero(Val(cANPMunici),7),; // Codigo da ANP do Municipio
                        Strzero(Val(cANPAtivid),5),; // Codigo da ANP da Atividade Economica
                        cDocInterno,; // Numero do Documento (NF Entrada)
                        "04",; // 04 para Notas Fiscais ou 06 para movimentacao interna
                        Substr(ENTRADA->D1_DTDIGIT,7,2) + Substr(ENTRADA->D1_DTDIGIT,5,2) + Left(ENTRADA->D1_DTDIGIT,4),; // Emissao do documento DDMMAAAA
                        cCGC,;
                        ENTRADA->B1_DENSIDA,;
                        ENTRADA->B1_COD,;  // COD PRODUTO
                        'X',;
                        ENTRADA->D1_COD,;
                        .f.;
                        })
                     Else
                        aDados[nScan][5] += nQtdeLitros
                        aDados[nScan][6] += nQtdeKilos
                     EndIf
                     DbSelectArea("CERTIF")
                     DbSkip()
                  EndDo
                  CERTIF->( DbCloseArea() )
               EndIf
               //Estrutura do Array aDados
               // Conceito do Regulado - Quando Fornecedor ou Cliente tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
               // Conceito do Nao Regulado - Quando Fornecedor ou Cliente nao tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
               // Elemento 1 - Contador sequencial
               //    "     2 - Codigo da operacao ( Regulado - F4_OPEREGU e Nao Regulado - F4_OPENREG )
               //    "     3 - Codigo da Instalacao - Codigo SIMP do Fornecedor ou do Cliente ou da propria Petroquimica
               //    "     4 - Codigo SIMP que consta no produto
               //    "     5 - Quantidade em litros - Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
               //    "     6 - Quantidade em Kilos  - Qtde do lancamento (D1_QUANT, D2_QUANT ou D3_QUANT) * B1_PESO ( Peso Liquido ) Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
               //    "     7 - Codigo da ANP do Municipio - Caracter 7
               //    "     8 - Codigo da ANP da Atividade Economica - Caracter 5
               //    "     9 - Numero da Nota Fiscal para NF de Entrada ou NF de Saida ou Nro docto do Movimento Interno
               //    "    10 - Codigo da Serie da NF - 04 para notas fiscais ou 06 para movimentacoes internas
               //    "    11 - Data de emissao da nota
               //    "    12 - CNPJ
               //    "    13 - MASSA ESPECIFICA
               //    "    14 - Cod Produto IPS   --> p/Controle apenas na rotina
               DbSelectArea("ENTRADA")
               DbSkip()
            EndDo
            DbSelectArea("ENTRADA")
            DbCloseArea()
         ElseIf TES->F4_TIPO == "S" // Notas Fiscais de Saida
            cSelect := " SELECT D2_GRUPO, D2_DOC, D2_CLIENTE, D2_LOJA, D2_TIPO, D2_COD, D2_EMISSAO, B1_CODSIMP, B1_COD, D2_QUANT, B1_VOLUME, (D2_QUANT * B1_VOLUME) AS QUANTIDADE, B1_DENSIDA, B1_COD, B1_PESO FROM " + RetSqlName("SD2") + " SD2"
            //cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = '" + TES->F4_CODIGO + "' "
            cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D2_COD "
            cSelect += " WHERE SD2.D2_FILIAL = '" + xFilial("SD2") + "' "
            cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
            cSelect += " AND SD2.D2_TES = '" + TES->F4_CODIGO + "' "
            cSelect += " AND SB1.B1_CODSIMP <> ' ' " //SOMENTE PRODUTOS COM CODIGO SIMP
            //cSelect += " AND SF4.F4_ESTOQUE = 'S' "
            cSelect += " AND (SD2.D2_TIPO = 'D' OR SD2.D2_TIPO = 'N')"
            cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
            cSelect += " ORDER BY  SD2.D2_COD, SB1.B1_CODSIMP"
            MemoWrite("ipsm078x-saida.sql", cSelect)
            cQuery := ChangeQuery(cSelect)
            dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "SAIDA", .F., .T.)
            While !Eof()
               if TRIM(SAIDA->D2_GRUPO) $ cGrpnlis
                  DbSelectArea("SAIDA")
                  DbSkip()
                  LOOP
               ENDIF
               cCGC       := "00000000000000" // CGC
               cSIMP      := "0000000" // Codigo SIMP
               cANPMunici := "0000000" // Codigo ANP do Municipio
               cANPAtivid := "00000" // Codigo da Atividade Economica do Municipio
               If SAIDA->D2_TIPO == "D" // Tipo Devolução
                  //Pesquisa Fornecedor
                  If SA2->(DbSeek(xFilial("SA2") + SAIDA->D2_CLIENTE + SAIDA->D2_LOJA ))
                     If !Empty(SA2->A2_CGC)
                        cCGC  := SA2->A2_CGC
                     EndIf
                     If !Empty(SA2->A2_INSTAL)
                        cSIMP := SA2->A2_INSTAL
                        If Val(SA2->A2_INSTAL) <= 0
                           cSIMP := Replicate("0",7)
                        EndIf
                     EndIf
                     //     If !Empty(SA2->A2_CNAE)
                     //      cANPMunici := SA2->A2_CNAE // codigo do municipio do Fornecedor
                     If !Empty(SA2->A2_ANPMUNI)
                        cANPMunici := SA2->A2_ANPMUNI // codigo do municipio do Fornecedor
                     EndIf
                     //     If !Empty(SA2->A2_SIMP)
                     //      cANPAtivid := SA2->A2_SIMP // codigo da atividade economica do Fornecedor
                     If !Empty(SA2->A2_ANPATIV)
                        cANPAtivid := SA2->A2_ANPATIV // codigo da atividade economica do Fornecedor
                     EndIf
                  EndIf
               Else // Outros tipos - Normal/Complementos
                  //Pesquisa Cliente
                  If SA1->(DbSeek(xFilial("SA1") + SAIDA->D2_CLIENTE + SAIDA->D2_LOJA ))
                     If !Empty(SA1->A1_CGC)
                        cCGC := SA1->A1_CGC
                     EndIf
                     If !Empty(SA1->A1_INSTAL)
                        cSIMP := SA1->A1_INSTAL // codigo SIMP do Cliente
                        If Val(SA1->A1_INSTAL) <= 0
                           cSIMP := Replicate("0",7)
                        EndIf
                     EndIf
                     //     If !Empty(SA1->A1_CNAE)
                     //      cANPMunici := SA1->A1_CNAE // codigo do municipio do Cliente
                     If !Empty(SA1->A1_ANPMUNI)
                        cANPMunici := SA1->A1_ANPMUNI // codigo do municipio do Cliente
                     EndIf
                     //     If !Empty(SA1->A1_SIMP)
                     //      cANPAtivid := SA1->A1_SIMP // codigo da atividade economica do Cliente
                     If !Empty(SA1->A1_ANPATIV)
                        cANPAtivid := SA1->A1_ANPATIV // codigo da atividade economica do Cliente
                     EndIf
                  EndIf
               EndIf
               //Estrutura do Array aDados
               // Conceito do Regulado - Quando Fornecedor ou Cliente tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
               // Conceito do Nao Regulado - Quando Fornecedor ou Cliente nao tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
               // Elemento 1 - Contador sequencial
               //    "     2 - Codigo da operacao ( Regulado - F4_OPEREGU e Nao Regulado - F4_OPENREG )
               //    "     3 - Codigo da Instalacao - Codigo SIMP do Fornecedor ou do Cliente ou da propria Petroquimica
               //    "     4 - Codigo SIMP que consta no produto
               //    "     5 - Quantidade em litros - Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
               //    "     6 - Quantidade em Kilos  - Qtde do lancamento (D1_QUANT, D2_QUANT ou D3_QUANT) * B1_PESO ( Peso Liquido ) Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
               //    "     7 - Codigo da ANP do Municipio - Caracter 7
               //    "     8 - Codigo da ANP da Atividade Economica - Caracter 5
               //    "     9 - Numero da Nota Fiscal para NF de Entrada ou NF de Saida ou Nro docto do Movimento Interno
               //    "    10 - Codigo da Serie da NF - 04 para notas fiscais ou 06 para movimentacoes internas
               //    "    11 - Data de emissao da nota
               //    "    12 - CNPJ
               //    "    13 - MASSA ESPECIFICA
               //    "    14 - Cod Produto IPS   --> p/Controle apenas na rotina
               //Quantidade em Litros
               If SAIDA->QUANTIDADE < 1
                  nQtdeLitros := 1
               Else
                  nQtdeLitros := Round(SAIDA->QUANTIDADE,0)
               EndIf
               //Quantidade em Kilos
               //   nQtdeKilos := SAIDA->QUANTIDADE * SAIDA->B1_PESO
               nQtdeKilos := ( SAIDA->QUANTIDADE * SAIDA->B1_DENSIDA ) / 1000
               If nQtdeKilos < 1
                  nQtdeKilos := 1
               Else
                  nQtdeKilos := Round(nQtdeKilos,0)
               EndIf
               IF cCGC == "92678432000174"
                  cANPMunici := "0007408"
                  cANPAtivid := "19225"
                  //MAIA
               ENDIF
               cDocInterno :=  Right(   ( Replicate("0",7) + Right(Alltrim(SAIDA->D2_DOC),7)  ) ,7)       //Strzero(Val(SubStr(SAIDA->D2_DOC,3)),7)
               nScan := aScan(aDados,{|x| x[9] == cDocInterno .and. x[4] == Strzero(Val(SAIDA->B1_CODSIMP),9) })
               If ( nScan==0 )
                  aAdd (  aDados, {;
                  "",; // Contador Sequencial 1
                  Strzero(Val(If(cSIMP <> "0000000",TES->F4_OPEREGU,TES->F4_OPENREG)),7),; // Codigo da Operacao 2
                  Strzero(Val(cSIMP),7),; // Codigo da Instalacao 3
                  Strzero(Val(SAIDA->B1_CODSIMP),9),; // Codigo SIMP que consta no produto - 4
                  nQtdeLitros,; // Quantidade em Litros - 5
                  nQtdeKilos,; // Quantidade em Kilos - 6
                  Strzero(Val(cANPMunici),7),; // Codigo da ANP do Municipio - 7
                  Strzero(Val(cANPAtivid),5),; // Codigo da ANP da Atividade Economica - 8
                  cDocInterno,; // Numero do Documento (NF Entrada)
                  "04",; // 04 para Notas Fiscais ou 06 para movimentacao interna - 10
                  Substr(SAIDA->D2_EMISSAO,7,2) + Substr(SAIDA->D2_EMISSAO,5,2) + Left(SAIDA->D2_EMISSAO,4),; // Emissao do documento DDMMAAAA - 11
                  cCGC,; // CNPJ - 12
                  SAIDA->B1_DENSIDA,; // MASSA - 13
                  SAIDA->B1_COD,;   // COD PRODUTO
                  SAIDA->D2_CLIENTE+SAIDA->D2_LOJA+SAIDA->D2_DOC,;
                  SAIDA->D2_COD,;
                  .f.;
                  })
               Else
                  aDados[nScan][5] += nQtdeLitros
                  aDados[nScan][6] += nQtdeKilos
               EndIf
               DbSelectArea("SAIDA")
               DbSkip()
            EndDo
            DbSelectArea("SAIDA")
            DbCloseArea()
         EndIf
         DbSelectArea("TES")
         DbSkip()
      EndDo
      DbSelectArea("TES")
      DbCloseArea()
      lCriouAraLog := .f. // Se ja criou arquivo de log
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verificar as movimentações internas.³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cSelect := " SELECT D3_GRUPO, D3_DOC, D3_TIPO, B1_CODSIMP, B1_COD, B1_VOLUME,(D3_QUANT * B1_VOLUME) AS QUANTIDADE,B1_DENSIDA, B1_PESO,SD3.*  FROM " + RetSqlName("SD3") + " SD3"
      cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D3_COD "
      cSelect += " WHERE SD3.D3_FILIAL = '" + xFilial("SD3") + "' "
      //NAO CONSIDERAR ESTORNO
      cSelect += " AND SD3.D3_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
      cSelect += " AND SB1.B1_CODSIMP <> ' ' " //SOMENTE PRODUTOS COM CODIGO SIMP
      cSelect += " AND SD3.D3_ESTORNO <> 'S' " //ESTORNO NAO EH CONSIDERADO
      cSelect += " AND SD3.D_E_L_E_T_ = ' ' "
      cSelect += " ORDER BY  SD3.D3_COD, SB1.B1_CODSIMP"
      MemoWrite("ipsm078x-movinterno.sql", cSelect)
      cQuery := ChangeQuery(cSelect)
      dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "MOVINTERNO", .F., .T.)
      Count to nReg
      ProcRegua(nReg)
      DbGotop()
      While !Eof()
         IncProc("Movimentos Internos")
         if TRIM(MOVINTERNO->D3_GRUPO) $ cGrpnlis
            DbSelectArea("MOVINTERNO")
            DbSkip()
            LOOP
         ENDIF
         cCGC       := "00000000000000" // CGC
         cSIMP      := "0000000" // Codigo SIMP
         cANPMunici := "0000000" // Codigo ANP do Municipio
         cANPAtivid := "00000" // Codigo da Atividade Economica do Municipio
         cCodOperac := "0000000" // Codigo da Operacao
         If SF5->( DbSeek(xFilial("SF5") + MOVINTERNO->D3_TM )) //Encontrou movimento interno
            If !Empty(SF5->F5_OPEREGU)
               cCodOperac := SF5->F5_OPEREGU // codigo da operacao
            EndiF
         Else
            If ZZE->( DbSeek(xFilial("ZZE") + MOVINTERNO->D3_TM + MOVINTERNO->D3_CF ))
               If !Empty(ZZE->ZZE_CODANP)
                  cCodOperac := ZZE->ZZE_CODANP // codigo da operacao
               EndIf
            EndIf
            //Definir com Pedro
         EndIf
         if MOVINTERNO->D3_CF == "DE7"
            cCodOperac := "1021004"
         EndIf
         If !Empty(SM0->M0_CGC)
            cCGC := SM0->M0_CGC // CGC da filial que estah posicionada
         EndIf
         If !Empty(cCodSIMP)
            cSIMP := cCodSIMP // codigo SIMP da Petroquimica
         EndIf
         If !Empty(cCodANPMUN)
            cANPMunici := cCodANPMUN // codigo do municipio da Petroquimica
         EndIf
         If !Empty(cCodANPATI)
            cANPAtivid := cCodANPATI // codigo da atividade economica da Petroquimica
         EndIf
         //Estrutura do Array aDados
         // Conceito do Regulado - Quando Fornecedor ou Cliente tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
         // Conceito do Nao Regulado - Quando Fornecedor ou Cliente nao tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
         // Elemento 1 - Contador sequencial
         //    "     2 - Codigo da operacao ( Regulado - F4_OPEREGU e Nao Regulado - F4_OPENREG )
         //    "     3 - Codigo da Instalacao - Codigo SIMP do Fornecedor ou do Cliente ou da propria Petroquimica
         //    "     4 - Codigo SIMP que consta no produto
         //    "     5 - Quantidade em litros - Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
         //    "     6 - Quantidade em Kilos  - Qtde do lancamento (D1_QUANT, D2_QUANT ou D3_QUANT) * B1_PESO ( Peso Liquido ) Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
         //    "     7 - Codigo da ANP do Municipio - Caracter 7
         //    "     8 - Codigo da ANP da Atividade Economica - Caracter 5
         //    "     9 - Numero da Nota Fiscal para NF de Entrada ou NF de Saida ou Nro docto do Movimento Interno
         //    "    10 - Codigo da Serie da NF - 04 para notas fiscais ou 06 para movimentacoes internas
         //    "    11 - Data de emissao da nota
         //    "    12 - CNPJ
         //    "    13 - MASSA ESPECIFICA
         //    "    14 - Cod Produto IPS   --> p/Controle apenas na rotina
         //Quantidade em Litros
         If MOVINTERNO->QUANTIDADE < 1
            nQtdeLitros := 1
         Else
            nQtdeLitros := Round(MOVINTERNO->QUANTIDADE,0)
         EndIf
         //Quantidade em Kilos
         // nQtdeKilos := MOVINTERNO->QUANTIDADE * MOVINTERNO->B1_PESO
         nQtdeKilos := ( MOVINTERNO->QUANTIDADE * MOVINTERNO->B1_DENSIDA ) /1000
         If nQtdeKilos < 1
            nQtdeKilos := 1
         Else
            nQtdeKilos := Round(nQtdeKilos,0)
         EndIf
         cDocInterno := SubStr(MOVINTERNO->D3_DOC,3)
         If Val(cDocInterno) == 0
            cDoc := ""
            While Len(cDocInterno) > 0
               If Asc(Left(cDocInterno,1)) >= 48 .and. Asc(Left(cDocInterno,1)) <= 57
                  cDoc += Left(cDocInterno,1)
               EndIf
               cDocInterno := Substr(cDocInterno,2)
            EndDo
            cDocInterno := cDoc
         EndIf
         IF cCGC == "92678432000174"
            cANPMunici := "0007408"
            cANPAtivid := "19225"
            //MAIA
         ENDIF
         cDocInterno := Right(   ( Replicate("0",7) + Right(Alltrim(MOVINTERNO->D3_DOC),7)  ) ,7)             //substr(MOVINTERNO->D3_DOC,3,7)
         if cDocInterno == '0000000'
            cDocInterno := '0000001'
         endif
         _cPeriodo := Substr(MOVINTERNO->D3_EMISSAO,7,2) + Substr(MOVINTERNO->D3_EMISSAO,5,2) + Left(MOVINTERNO->D3_EMISSAO,4)
         nScan := aScan(aDados,{|x| x[9] == cDocInterno .and. x[4] == Strzero(Val(MOVINTERNO->B1_CODSIMP),9)  .AND.  Strzero(Val(cCodOperac),7) ==  x[2] .and. _cPeriodo == x[11] } )
         If ( nScan==0 )
            aAdd (  aDados, {;
            "",; // Contador Sequencial
            Strzero(Val(cCodOperac),7),; // Codigo da Operacao
            Strzero(Val(cSIMP),7),; // Codigo da Instalacao
            Strzero(Val(MOVINTERNO->B1_CODSIMP),9),; // Codigo SIMP que consta no produto - 4
            nQtdeLitros,; // Quantidade em Litros
            nQtdeKilos,; // Quantidade em Kilos
            Strzero(Val(cANPMunici),7),; // Codigo da ANP do Municipio
            Strzero(Val(cANPAtivid),5),; // Codigo da ANP da Atividade Economica
            cDocInterno,;
            "06",; // 04 para Notas Fiscais ou 06 para movimentacao interna
            _cPeriodo ,; //Substr(MOVINTERNO->D3_EMISSAO,7,2) + Substr(MOVINTERNO->D3_EMISSAO,5,2) + Left(MOVINTERNO->D3_EMISSAO,4),; // Emissao do documento DDMMAAAA
            cCGC,; // CGC
            MOVINTERNO->B1_DENSIDA,; // MASSA ESPECIFICA
            MOVINTERNO->B1_COD,;   // COD PRODUTO
            'X',;
            MOVINTERNO->D3_DOC,;
            .f.;
            })
         Else
            aDados[nScan][5] += nQtdeLitros
            aDados[nScan][6] += nQtdeKilos
         EndIf
         `
         DbSelectArea("MOVINTERNO")
         DbSkip()
      EndDo
      DbSelectArea("MOVINTERNO")
      DbCloseArea()
   Else
      // Carregando o arquivo texto anterior gravado na tabela ZAG.
      ProcRegua(0)
      DbSelectArea("ZAG")
      DbSetOrder(1) // Filial + MesAno
      DbSeek(xFilial("ZAG") + cMesAno, .t.)
      While !Eof() .and. ZAG_MESANO == cMesAno
         IncProc()
         aAdd ( aDados, {   "",;
         ZAG->ZAG_CODOPE,;
         ZAG->ZAG_CODINS,;
         ZAG->ZAG_PRODUT,;
         ZAG->ZAG_QTLITR,;
         ZAG->ZAG_QTKILO,;
         ZAG->ZAG_ANPMUN,;
         ZAG->ZAG_ANPATI,;
         ZAG->ZAG_DOCUME,;
         ZAG->ZAG_CODSER,;
         ZAG->ZAG_EMISSA,;
         ZAG->ZAG_CGC,;
         ZAG->ZAG_DENSID,;
         ZAG->ZAG_CODIPS,;
         ZAG->ZAG_CHAVNF,;
         "",;
         .F.;
         } )
         DbSelectArea("ZAG")
         RecLock("ZAG" ,.f. )
         DbDelete()
         MsUnlock()
         DbSkip()
      EndDo
      If Len(aDados) > 0
         nHdl := fCreate(cArquivo)
         If FERROR() != 0
            IW_MsgBox("Erro ao criar o arquivo " + cArquivo + ". Código do erro: "+Str(FERROR()),"Atenção","STOP")
            RestArea(aArea)
            Return Nil
         Endif
      EndIf
   EndIf
   If Len(aDados) > 0
      nSldILt    := 0   // Sld Inicial em Litros do Produto SIMP
      nSldIKg    := 0   // Sld Inicial em Kilos do Produto SIMP
      nSldFLt    := 0   // Sld Final em Litros do Produto SIMP
      nSldFKg    := 0   // Sld Final em Kilos do Produto SIMP
      nTemProd   := 0
      aProdSIMP  := {}
      dbSelectArea("SB1")
      dbSetOrder(1)
      ProcRegua(RecCount())
      DbGotop()
      While !EOF()
         IncProc("Saldo dos Produtos")
         If EMPTY(B1_CODSIMP)
            dbSkip()
            Loop
         EndIf
         // alexmaia
         if TRIM(SB1->B1_GRUPO) $ cGrpnlis
            DbSelectArea("SB1")
            DbSkip()
            LOOP
         ENDIF
         nRecSB1 := RecNo()
         cCodSimp := Strzero(Val(SB1->B1_CODSIMP),9)
         nTemProd := aScan( aProdSIMP,{|x|AllTrim(x[1]) == cCodSimp } ) // Cód. Prod. SIMP
         If nTemProd == 0
            aAdd(aProdSIMP,{cCodSimp, 0, 0, 0, 0}) // Cód. Prod. SIMP
            nTemProd := Len(aProdSIMP)
         EndIf
         dbSelectArea("SB9")
         DbOrderNickName("CODDATA") // B9_FILIAL + B9_COD + B9_DATA
         nSldILt := 0
         nSldIKg := 0
         DbSeek(xFilial("SB9") + SB1->B1_COD + DToS(dDtSldI))  // data do saldo Inicial
         Do While SB1->B1_COD + DToS(dDtSldI) == B9_COD + DToS(B9_DATA) .And. !EOF()
            nSldILt += (SB9->B9_QINI * SB1->B1_VOLUME)
            nSldIKg += ((SB9->B9_QINI * SB1->B1_VOLUME) * SB1->B1_DENSIDA) / 1000
            dbSkip()
         EndDo
         nSldFLt := 0
         nSldFKg := 0
         DbSeek(xFilial("SB9") + SB1->B1_COD + DToS(dDtSldF))  // data do saldo Final
         Do While SB1->B1_COD + DToS(dDtSldF) == B9_COD + DToS(B9_DATA) .And. !EOF()
            nSldFLt += (SB9->B9_QINI * SB1->B1_VOLUME)
            nSldFKg += ((SB9->B9_QINI * SB1->B1_VOLUME) * SB1->B1_DENSIDA) / 1000
            dbSkip()
         EndDo
         aProdSIMP[nTemProd][2] += nSldILt
         aProdSIMP[nTemProd][3] += nSldIKg
         aProdSIMP[nTemProd][4] += nSldFLt
         aProdSIMP[nTemProd][5] += nSldFKg
         dbSelectArea("SB1")
         dbGoTo(nRecSB1)
         dbSkip()
      EndDo
      lInicio      := .T.
      nContador    := 0
      cCodProduto  := ""
      cProdutoOper := ""
      cCodOper     := ""
      nQtdeLitros  := 0 // Qtde Total do Produto em Litros (sem uso)
      nQtdeKilos   := 0 // Qtde Total do Produto em Kilos (sem uso)
      nQtLtCodigo  := 0 // Quantidade em Litros por produto + codigo operacao. (Sub-Total)
      nQtKgCodigo  := 0 // Quantidade em Kilos por produto + codigo operacao. (Sub-Total)
      nQtdLtSai    := 0 // Quantidade Total em Litros por produto + Codigo Operacao/Saida
      nQtdKgSai    := 0 // Quantidade Total em Kilos por produto + Codigo Operacao/Saida
      nQtdLtEnt    := 0 // Quantidade Total em Litros por produto + Codigo Operacao/Entrada
      nQtdKgEnt    := 0 // Quantidade Total em Kilos por produto + Codigo Operacao/Entrada
      // Julio Mattos
      // Classifica por Codigo de Operacao + Codigo de Produto + CGC
      //aSort( aDados ,,,{ |X,Y| X[2]+X[4]+X[12] < y[2]+y[4]+y[12] } )
      // Reiner Trennepohl
      // Classifica por Codigo Produto SIMP
      aSort( aProdSIMP ,,,{ |X,Y| X[1] < y[1] } )
      // Reiner Trennepohl
      // Classifica por Codigo de Produto + Codigo de Operacao + CGC
      aSort( aDados ,,,{ |X,Y| X[4]+X[2]+X[12] < y[4]+y[2]+y[12] } )
      // Totalizar codigos de operacoes e produto
      ProcRegua(0)
      For nX := 1 to Len(aDados)
         IncProc()
         If cCodProduto <> aDados[nX][4]
            If !lInicio
               aAdd (  aDados, {;
               "SUB TOTAL - OPERACAO",; // Contador Sequencial
               Substr(cCodOper,1,4)+"998",; // Codigo da Operacao
               "",; // Codigo da Instalacao
               cCodProduto ,; // Codigo SIMP do produto - codigo anterior
               nQtLtCodigo,; // Quantidade em Litros
               nQtKgCodigo,; // Quantidade em Kilos
               "",; // Codigo da ANP do Municipio
               "",; // Codigo da ANP da Atividade Economica
               "",; // Numero do Documento (NF SAIDA)
               "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
               "",; // Emissao do documento DDMMAAAA
               "ST",;   // IDENTIFICADOR SUB TOTAL
               0,;
               "ZZ",; // Cod Produto IPS
               'X',;
               "",;
               .f.;
               })
               aAdd (  aDados, {;
               "SALDO FINAL",; // Contador Sequencial
               "3020003",; // Codigo da Operacao
               "",; // Codigo da Instalacao
               cCodProduto,; // Codigo SIMP do produto
               nQtdFLt,; // Quantidade Final em Litros
               nQtdFKl,; // Quantidade Final em Kilos
               "",; // Codigo da ANP do Municipio
               "",; // Codigo da ANP da Atividade Economica
               "",; // Numero do Documento (NF SAIDA)
               "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
               "",; // Emissao do documento DDMMAAAA
               "SF",;   // IDENTIFICADOR SALDO FINAL
               0,;
               "ZZ",; // Cod Produto IPS
               'X',;
               "",;
               .f.;
               })
               aAdd (  aDados, {;
               "TOTAL - ENTRADA",; // Contador Sequencial
               "4011998",; // Codigo da Operacao
               "",; // Codigo da Instalacao
               cCodProduto ,; // Codigo SIMP do produto - codigo anterior
               nQtdLtEnt,; // Total de Geral de Entradas em Litros
               nQtdKgEnt,; // Total de Geral de Entradas em Kilos
               "",; // Codigo da ANP do Municipio
               "",; // Codigo da ANP da Atividade Economica
               "",; // Numero do Documento (NF SAIDA)
               "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
               "",; // Emissao do documento DDMMAAAA
               "TE",;  // IDENTIFICADOR TOTAL ENTRADA
               0,;
               "ZZ",; // Cod Produto IPS
               'X',;
               "",;
               .f.;
               })
               aAdd (  aDados, {;
               "TOTAL - SAIDA",; // Contador Sequencial
               "4012998",; // Codigo da Operacao
               "",; // Codigo da Instalacao
               cCodProduto ,; // Codigo SIMP do produto - codigo anterior
               nQtdLtSai,; // Total de Geral de Saidas em Litros
               nQtdKgSai,; // Total de Geral de Saidas em Kilos
               "",; // Codigo da ANP do Municipio
               "",; // Codigo da ANP da Atividade Economica
               "",; // Numero do Documento (NF SAIDA)
               "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
               "",; // Emissao do documento DDMMAAAA
               "TS",;  // IDENTIFICADOR TOTAL SAIDA
               0,;
               "ZZ",; // Cod Produto IPS
               'X',;
               "",;
               .f.;
               })
               lInicio := .T.
            EndIf
            nQtdeLitros := 0 // Qtde Total do Produto em Litros (sem uso)
            nQtdeKilos  := 0 // Qtde Total do Produto em Kilos (sem uso)
            nQtdLtSai   := 0
            nQtdKgSai   := 0
            nQtdLtEnt   := 0
            nQtdKgEnt   := 0
            cCodProduto := aDados[nX][4]
            nPosSIMP := aScan( aProdSIMP, { |x| AllTrim(x[1]) == AllTrim(cCodProduto) } )
            nQtdILt := IIF(nPosSIMP > 0, aProdSIMP[nPosSIMP][2], 0)
            nQtdIKl := IIF(nPosSIMP > 0, aProdSIMP[nPosSIMP][3], 0)
            nQtdFLt := IIF(nPosSIMP > 0, aProdSIMP[nPosSIMP][4], 0)
            nQtdFKl := IIF(nPosSIMP > 0, aProdSIMP[nPosSIMP][5], 0)
            aAdd (  aDados, {;
            "SALDO INICIAL",; // Contador Sequencial
            "0010003",; // Codigo da Operacao
            "",; // Codigo da Instalacao
            cCodProduto,; // Codigo SIMP do produto
            nQtdILt,; // Quantidade Inicial em Litros
            nQtdIKl,; // Quantidade Inicial em Kilos
            "",; // Codigo da ANP do Municipio
            "",; // Codigo da ANP da Atividade Economica
            "",; // Numero do Documento (NF SAIDA)
            "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
            "",; // Emissao do documento DDMMAAAA
            "SI",;   // IDENTIFICADOR SALDO INICIAL
            0,;
            "ZZ",; // Cod Produto IPS
            'X',;
            "",;
            .f.;
            })
         EndIf
         If cProdutoOper <> aDados[nX][4]+SubStr(aDados[nX][2],1,4) .Or. lInicio
            If !lInicio
               aAdd (  aDados, {;
               "SUB TOTAL - OPERACAO",; // Contador Sequencial
               Substr(cCodOper,1,4)+"998",; // Codigo da Operacao
               "",; // Codigo da Instalacao
               cCodProduto ,; // Codigo SIMP do produto - codigo anterior
               nQtLtCodigo,; // Quantidade em Litros
               nQtKgCodigo,; // Quantidade em Kilos
               "",; // Codigo da ANP do Municipio
               "",; // Codigo da ANP da Atividade Economica
               "",; // Numero do Documento (NF SAIDA)
               "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
               "",; // Emissao do documento DDMMAAAA
               "ST",;   // IDENTIFICADOR SUB TOTAL
               0,;
               "ZZ",; // Cod Produto IPS
               'X',;
               "",;
               .f.;
               })
            Else
               lInicio := .F.
            EndIf
            cCodOper     := aDados[nX][2]
            cProdutoOper := aDados[nX][4]+SubStr(aDados[nX][2],1,4)
            nQtLtCodigo  := 0 // Quantidade em Litros por Produto + codigo operacao (Sub-Total)
            nQtKgCodigo  := 0 // Quantidade em Kilos por Produto + codigo operacao (Sub-Total)
         EndIf
         If SubStr(cCodOper,4,1) == "2"
            nQtdLtSai += aDados[nX][5]
            nQtdKgSai += aDados[nX][6]
         Else
            nQtdLtEnt += aDados[nX][5]
            nQtdKgEnt += aDados[nX][6]
         EndIf
         nQtdeLitros += aDados[nX][5]  // Qtde Total do Produto em Litros (sem uso)
         nQtdeKilos  += aDados[nX][6]  // Qtde Total do Produto em Kilos  (sem uso)
         nQtLtCodigo  += aDados[nX][5] // Quantidade em Litros por Produto + codigo operacao (Sub-Total)
         nQtKgCodigo  += aDados[nX][6] // Quantidade em Kilos por Produto + codigo operacao (Sub-Total)
      Next nX
      aAdd (  aDados, {;
      "SUB TOTAL - OPERACAO",; // Contador Sequencial
      Substr(cCodOper,1,4)+"998",; // Codigo da Operacao
      "",; // Codigo da Instalacao
      cCodProduto ,; // Codigo SIMP do produto - codigo anterior
      nQtLtCodigo,; // Quantidade em Litros
      nQtKgCodigo,; // Quantidade em Kilos
      "",; // Codigo da ANP do Municipio
      "",; // Codigo da ANP da Atividade Economica
      "",; // Numero do Documento (NF SAIDA)
      "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
      "",; // Emissao do documento DDMMAAAA
      "ST",;  // IDENTIFICADOR SUB TOTAL
      0,;
      "ZZ",; // Cod Produto IPS
      'X',;
      "",;
      .f.;
      })
      aAdd (  aDados, {;
      "SALDO FINAL",; // Contador Sequencial
      "3020003",; // Codigo da Operacao
      "",; // Codigo da Instalacao
      cCodProduto,; // Codigo SIMP do produto
      nQtdFLt,; // Quantidade Final em Litros
      nQtdFKl,; // Quantidade Final em Kilos
      "",; // Codigo da ANP do Municipio
      "",; // Codigo da ANP da Atividade Economica
      "",; // Numero do Documento (NF SAIDA)
      "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
      "",; // Emissao do documento DDMMAAAA
      "SF",;   // IDENTIFICADOR SALDO FINAL
      0,;
      "ZZ",; // Cod Produto IPS
      'X',;
      "",;
      .f.;
      })
      aAdd (  aDados, {;
      "TOTAL - ENTRADA",; // Contador Sequencial
      "4011998",; // Codigo da Operacao
      "",; // Codigo da Instalacao
      cCodProduto ,; // Codigo SIMP do produto - codigo anterior
      nQtdLtEnt,; // Total de Geral de Entradas em Litros
      nQtdKgEnt,; // Total de Geral de Entradas em Kilos
      "",; // Codigo da ANP do Municipio
      "",; // Codigo da ANP da Atividade Economica
      "",; // Numero do Documento (NF SAIDA)
      "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
      "",; // Emissao do documento DDMMAAAA
      "TE",;  // IDENTIFICADOR TOTAL ENTRADA
      0,;
      "ZZ",; // Cod Produto IPS
      'X',;
      "",;
      .f.;
      })
      aAdd (  aDados, {;
      "TOTAL - SAIDA",; // Contador Sequencial
      "4012998",; // Codigo da Operacao
      "",; // Codigo da Instalacao
      cCodProduto ,; // Codigo SIMP do produto - codigo anterior
      nQtdLtSai,; // Total de Geral de Saidas em Litros
      nQtdKgSai,; // Total de Geral de Saidas em Kilos
      "",; // Codigo da ANP do Municipio
      "",; // Codigo da ANP da Atividade Economica
      "",; // Numero do Documento (NF SAIDA)
      "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
      "",; // Emissao do documento DDMMAAAA
      "TS",; // IDENTIFICADOR TOTAL SAIDA
      0,;
      "ZZ",; // Cod Produto IPS
      'X',;
      "",;
      .f.;
      })
      // Reiner Trennepohl
      // Classifica por Codigo de Produto SIMP
      aSort( aDados ,,,{ |X,Y| X[4] < y[4] } )
      // Reiner Trennepohl
      // Classifica por Codigo Produto SIMP
      aSort( aProdSIMP ,,,{ |X,Y| X[1] < y[1] } )
      // Totalizar codigos de operacoes e produto
      ProcRegua(0)
      For nX := 1 to Len(aProdSIMP)
         IncProc()
         If aProdSIMP[nx,2] > 0 .Or. aProdSIMP[nx,3] > 0
            nPosSIMP := aScan( aDados, { |x| AllTrim(x[4]) == AllTrim(aProdSIMP[nx,1]) } )
            If nPosSIMP == 0
               aAdd (  aDados, {;
               "SALDO INICIAL",; // Contador Sequencial
               "0010003",; // Codigo da Operacao
               "",; // Codigo da Instalacao
               AllTrim(aProdSIMP[nx,1]),; // Codigo SIMP do produto
               aProdSIMP[nx,2],; // Quantidade Inicial em Litros
               aProdSIMP[nx,3],; // Quantidade Inicial em Kilos
               "",; // Codigo da ANP do Municipio
               "",; // Codigo da ANP da Atividade Economica
               "",; // Numero do Documento (NF SAIDA)
               "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
               "",; // Emissao do documento DDMMAAAA
               "SI",;   // IDENTIFICADOR SALDO INICIAL
               0,;
               "ZZ",; // Cod Produto IPS
               'X',;
               "",;
               .f.;
               })
               aAdd (  aDados, {;
               "SALDO FINAL",; // Contador Sequencial
               "3020003",; // Codigo da Operacao
               "",; // Codigo da Instalacao
               AllTrim(aProdSIMP[nx,1]),; // Codigo SIMP do produto
               aProdSIMP[nx,4],; // Quantidade Final em Litros
               aProdSIMP[nx,5],; // Quantidade Final em Kilos
               "",; // Codigo da ANP do Municipio
               "",; // Codigo da ANP da Atividade Economica
               "",; // Numero do Documento (NF SAIDA)
               "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
               "",; // Emissao do documento DDMMAAAA
               "SF",;   // IDENTIFICADOR SALDO FINAL
               0,;
               "ZZ",; // Cod Produto IPS
               'X',;
               "",;
               .f.;
               })
            EndIf
         EndIf
      Next
      // Reiner Trennepohl
      // Classifica por Codigo de Produto + Codigo de Operacao + CGC
      aSort( aDados ,,,{ |X,Y| X[4]+X[2]+X[12] < y[4]+y[2]+y[12] } )
      Edicao_dos_Dados()
   Else
      IW_MsgBox("Não foram encontrados dados para envio.","Atenção","STOP")
      RestArea(aArea)
      Return Nil
   EndIf
   // Julio Mattos
   // Classifica por Codigo de Operacao + CGC
   // aSort( aDados ,,,{ |X,Y| X[2]+X[12] < y[2]+y[12] } )
   // Reiner Trennepohl
   // Classifica por Codigo de Produto + Codigo de Operacao + CGC
   aSort( aDados ,,,{ |X,Y| X[4]+X[2]+X[12] < y[4]+y[2]+y[12] } )
   If Len(aDados) > 0
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Grava arquivo DPMP.                    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      // Grava Tabela 1
      //Campo nº Nome do Campo    Tamanho (1) Posição Inicial (2)- Posição Final (3) Formato(4) (5)
      //1   Contador Seqüencial    10    1      10    N
      //2   Agente Regulado Informante  10    11      20    N
      //3   Mês de Referência (MMAAAA)  6    21      26    N
      //4   Total de Registros    7    27      33    N
      // nContador ++ // Contador sequencial
      cTexto := Strzero(nContador,10)
      cTexto += ";"+Strzero(Val(cAgenteReg),10)
      cTexto += ";"+cMesAno
      cTexto += ";"+Strzero(Len(aDados)+1,7)
      fWrite( nHdl , cTexto+CRLF)
      // Grava Tabela 2
      //Campo nº Nome do Campo           Tamanho (1) Posição Inicial (2) Posição Final (3) Formato(4) (5)
      //1   Contador Seqüencial           10    1     10    N
      //2   Agente Regulado Informante         10    11     20    N
      //3   Mês de Referência (MMAAAA)         6    21     26    N
      //4   Código da Operação           7    27     33    N
      //5   Código da Instalação 1          7    34     40    N
      //6   Código da Instalação 2          7    41     47    N
      //7   Código do Produto Operado         9    48     56    N
      //8   Qtde. do Produto Operado na Unidade de Medida Oficial ANP 15    57     71    N
      //9   Qtde. do Produto Operado em Quilogramas (kg)    15    72     86    N
      //10  Código do Modal Utilizado na Movimentação     1    87     87    N
      //11  Código do Veículo Utilizado no Modal      7    88     94    N
      //12  Identificação do Terceiro Envolvido na Operação    14    95     108    N
      //13  Código do Município (Origem/Destino)      7    109     115    N
      //14  Código de Atividade Econômica do Terceiro     5    116     120    N
      //15  Código do País (Origem/Destino)        4    121     124    N
      //16  Número da Licença de Importação (LI)      10    125     134    N
      //17  Número da Declaração de Importação (DI)      10    135     144    N
      //18  Número da Nota Fiscal da Ope ração Comercial -    7    145     151    N
      //19  Código da Série da Nota Fiscal da Operação Comercial  2    152     153    N
      //20  Data da Operação Comercial (DDMMAAAA)      8    154     161    N
      //21  Código do Serviço Acordado (Dutos)       1    162     162    N
      //22  Código da Característica Físico-Química do Produto   3    163     165    N
      //23  Código do Método Utilizado para Aferição da Característica 3    166     168    N
      //24  Código da Unidade de Medida da Característica    2    169     170    N
      //25  Valor Encontrado da Característica       10    171     180    N
      //26  Código do Produto/Operação Resultante      9    181     189    N
      //27  Massa Específica do Produto         7    190     196    N
      //28  Recipiente de GLP           2    197     198    N
      //29  CHAVE DA NFE DO SEFAZ COM 44 POSIÇÕES[ALESSANDRO 22.09.2010]44    199     243    N
      aAreaAtu := GetArea()
      //³ Atualizar a tabela ZAG - DPMP - Demonstrativo de Produção e Movimentação de Produtos.³
      DbSelectArea("ZAG")
      DbSetOrder(1) // Filial + Mes_ANO
      ProcRegua(0)
      DbSeek(xFilial("ZAG") + cMesAno , .t. )
      While !Eof() .and. ZAG_MESANO == cMesAno
         IncProc()
         //Se já existe dados gravados, serão apagados para atualizacao
         RecLock("ZAG" ,.f. )
         DbDelete()
         MsUnlock()
         DbSkip()
      EndDo
      RestArea(aAreaAtu)
      ProcRegua(Len(aDados))
      For nX := 1 to Len(aDados)
         IncProc("Gerando TXT")
         nContador ++ // Contador sequencial
         //---------------------------------------------
         //1
         cTexto := Strzero(nContador,10) // Contador Seqüencial POS 1
         //2
         cTexto += ";"+Strzero(Val(cAgenteReg),10) // Agente Regulado Informante POS 11
         //3
         cTexto += ";"+cMesAno // Mês de Referência (MMAAAA) POS 21
         //maia
         //4
         cTexto += ";"+Iif(aDados[nx][12] == "SI","3"+AllTrim(SubStr(aDados[nX][2],2)),aDados[nX][2]) // Código da Operação POS 21
         //5
         //   cTexto += aDados[nX][2] // Código da Instalação 1 POS 27 - vem do parâmetro IP_CODINST
         //   cTexto += Iif(aDados[nX][10]=="06",Replicate("0",07),cCodSIMP) // Código da Instalação 1 POS 27 - vem do parâmetro IP_CODINST
         cCodSIMP   := Left(Trim(GetMv("IP_CODINST")),07) // codigo SIMP da Petroquimica - CODIGO DE INSTALACAO - 1034306
         cTexto += ";"+cCodSIMP // Código da Instalação 1 POS 27 - vem do parâmetro IP_CODINST
         //6
         //Este codigo de instalacao nao vai ser gravado na tabela ZAG, pois é um parametro.
         cCodInst2 := Iif(aDados[nX][10]=="06",Replicate("0",07),Iif(aDados[nX][14]== "ZZ",Replicate("0",07),aDados[nX][3]))
         cTexto += ";"+cCodInst2 // Código da Instalação 2 POS 34
         //7
         cTexto += ";"+aDados[nX][4] // Código do Produto Operado
         //8
         cTexto += ";"+Strzero((aDados[nX][5]),15) // Qtde. do Produto Operado na Unidade de Medida Oficial ANP
         //9
         cTexto += ";"+Strzero((aDados[nX][6]),15) // Qtde. do Produto Operado em Quilogramas (kg)
         //10
         cTexto += ";1" // Código do Modal Utilizado na Movimentação
         //1
         cTexto += ";"+Strzero(0,7) // Código do Veículo Utilizado no Modal
         //12
         //   cTexto += Iif(aDados[nX][10]=="06",Replicate("0",14),Strzero(Val(aDados[nX][12]),14)) // 12 - Identificação do Terceiro Envolvido na Operação
         cTexto += ";"+Iif(cCodInst2 <> "0000000",Replicate("0",14), Iif(aDados[nX][14]== "ZZ", Replicate("0",14), Strzero(Val(aDados[nX][12]),14))) // 12 - Identificação do Terceiro Envolvido na Operação
         //13
         cTexto += ";"+Iif(cCodInst2 <> "0000000",Replicate("0",07), Iif(aDados[nX][14]== "ZZ", Replicate("0",07), aDados[nX][07])) // Código do Município (Origem/Destino) -13
         //14
         cTexto += ";"+Iif(cCodInst2 <> "0000000",Replicate("0",05), Iif(aDados[nX][14]== "ZZ", Replicate("0",05), aDados[nX][08])) // Código de Atividade Econômica do Terceiro- 14
         //15
         cTexto += ";"+Strzero(0,04) // Código do País (Origem/Destino)
         //16
         cTexto += ";"+Strzero(0,10) // Número da Licença de Importação (LI)
         //17
         cTexto += ";"+Strzero(0,10) // Número da Declaração de Importação (DI)
         //18
         cTexto += ";"+Iif(aDados[nX][14]== "ZZ", Replicate("0",07), aDados[nX][09]) // Número da Nota Fiscal da Ope ração Comercial
         //19
         cTexto += ";"+Iif(aDados[nX][14]== "ZZ", Replicate("0",02), aDados[nX][10]) // Código da Série da Nota Fiscal da Operação Comercial
         //20
         cTexto += ";"+Iif(aDados[nX][14]== "ZZ", Replicate("0",08), aDados[nX][11]) // Data da Operação Comercial (DDMMAAAA)
         //21
         cTexto += ";"+Strzero(0,1) // Código do Serviço Acordado (Dutos)
         //22
         cTexto += ";"+Strzero(0,3) // Código da Característica Físico-Química do Produto
         //23
         cTexto += ";"+Strzero(0,3) // Código do Método Utilizado para Aferição da Característica
         //24
         cTexto += ";"+Strzero(0,2) // Código da Unidade de Medida da Característica
         //25
         cTexto += ";"+Strzero(0,10) // Valor Encontrado da Característica
         //26
         cTexto += ";"+Strzero(0,9) // Código do Produto/Operação Resultante
         //27
         cTexto += ";"+Iif(aDados[nX][14]== "ZZ", Replicate("0",07), Strzero((aDados[nX][13]*1000),7))// Massa Específica do Produto
         //28
         cTexto += ";"+Strzero(0,2) // Recipiente de GLP
         //29
         cTexto += ";"+Iif(aDados[nX][15]== "X", Replicate("0",44), Posicione("SF2",2,xFilial("SF2")+aDados[nX][15],"F2_CHVNFE")) // Data da Operação Comercial (DDMMAAAA) // Recipiente de GLP
         //---------------------------------------------
         fWrite( nHdl , cTexto+CRLF)
         ZAG->( RecLock("ZAG" ,.t. )) // Atualizar a tabela DPMP com os dados do texto que sera gerado
         ZAG->ZAG_MESANO := cMesAno
         ZAG->ZAG_CODOPE := aDados[nX][2]
         ZAG->ZAG_CODINS := cCodInst2
         ZAG->ZAG_PRODUT := aDados[nX][4]
         ZAG->ZAG_QTLITR := aDados[nX][5]
         ZAG->ZAG_QTKILO := aDados[nX][6]
         ZAG->ZAG_CGC    := Iif(cCodInst2 <> "0000000",Replicate("0",14),Strzero(Val(aDados[nX][12]),14))
         ZAG->ZAG_ANPMUN := Iif(cCodInst2 <> "0000000",Replicate("0",07),aDados[nX][07])
         ZAG->ZAG_ANPATI := Iif(cCodInst2 <> "0000000",Replicate("0",05),aDados[nX][08])
         ZAG->ZAG_DOCUME := aDados[nX][09]
         ZAG->ZAG_CODSER := aDados[nX][10]
         ZAG->ZAG_EMISSA := aDados[nX][11]
         ZAG->ZAG_DENSID := aDados[nX][13]
         ZAG->ZAG_CODIPS := aDados[nX][14]
         ZAG->ZAG_CHAVNF := aDados[nX][15]
         ZAG->( MsUnLock() )
      Next nX
      fClose(nHdl) // fecha arquivo texto
      //fClose(nHdl2) // fecha arquivo texto
   EndIf
   RestArea(aArea) // Restaura Area Anterior
Return Nil
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³IPSM078PERG³Autor ³ Joao Mattos           ³ Data ³29/11/2007³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Cria grupo de perguntas do programa IPSM078                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ IPSM078PERG(ExpC1)                              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ ExpC1 - Codigo do grupo de perguntas                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ NIL                                                        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Especifico para Petroquimica                               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³                          ULTIMAS ALTERACOES                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³            ³        ³                                                 ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function IPSM078PERG(cPerg)
   Local aPergs   := {}
   Local aHelpPor := {}
   Local aHelpEng := {}
   Local aHelpSpa := {}
   // Atualiza arquivo de parametros SX1
   // aPergs := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
   //             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG,39.HELPPORT,40.HELPING,41.HELPESP}
   aHelpPor := {}
   aHelpEng := {}
   aHelpSpa := {}
   aAdd(aHelpPor,"Informe o Mes/Ano")
   aAdd(aHelpPor,"Formato: MMAAAA")
   aHelpEng := aClone(aHelpPor)
   aHelpSpa := aClone(aHelpPor)
   aAdd(aPergs,{ "Mes/Ano? (MMAAAA) " ,"","","mv_ch1","C", 6,0,0,"G","U_VALIMESANO(MV_PAR01)"           ,"mv_par01",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )
   aHelpPor := {}
   aHelpEng := {}
   aHelpSpa := {}
   aAdd(aHelpPor,"Informe a pasta (diretorio) de gravacao ")
   aAdd(aHelpPor,"do arquivo texto.")
   aAdd(aHelpPor,"Por exemplo: C:\TEMP\")
   aHelpEng := aClone(aHelpPor)
   aHelpSpa := aClone(aHelpPor)
   aAdd(aPergs,{ "Diretorio do Arquivo Texto?","","","mv_ch2","C", 30,0,0,"G",""           ,"mv_par02",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )
   aHelpPor := {}
   aHelpEng := {}
   aHelpSpa := {}
   aAdd(aHelpPor,"Gerar Novo = Gerar novo arquivo texto, ")
   aAdd(aHelpPor,"as informações são baseados nas ")
   aAdd(aHelpPor,"tabelas SD1-Itens NF Entrada, " )
   aAdd(aHelpPor,"SD2-Itens NF Saída e  ")
   aAdd(aHelpPor,"SD3-Movimentações Internas.")
   aAdd(aHelpPor,"Edita Anterior = Permite editar e ")
   aAdd(aHelpPor,"salvar arquivo texto já gravado")
   aAdd(aHelpPor,"na tabela ZAG-Dados do DPMP.")
   aHelpEng := aClone(aHelpPor)
   aHelpSpa := aClone(aHelpPor)
   aAdd(aPergs,{ "Gerar Arquivo DPMP (.txt)?","","","mv_ch3","N", 1,0,0,"C",""          ,"mv_par03","Gerar Novo"      ,"","","","","Editar Anterior"      ,"","","","",  "","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa} )
   AjustaSx1(cPerg,aPergs)
Return Nil
//Edicao dos dados do arquivo texto
Static Function Edicao_dos_Dados()
   Local aArea := GetArea()
   Private lContinua := .t.
   Private aHeader   := {}
   Private aCols     := aClone(aDados)
   Private n         := 1
   Private oDlg1
   Private oMult
   DbSelectArea("ZAG") // Tabela usada para DPMP
   PRIVATE INCLUI := .F.
   aAdd ( aHeader, {"Contador"      , "XX_COD1"       ,                     "" ,20, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Cod.Operacao"  , "XX_COD2"   ,                     "" , 9, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Cod.Instalacao", "XX_COD3" ,                     "" , 7, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Produto"       , "XX_COD4"        ,                     "" , 9, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Qt.Litros"     , "ZAG_QTLITR"     , "@E 999,999,999,999"   ,17, 0,""  , "", "N", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Qt.Kilos"      , "ZAG_QTKILO"     , "@E 999,999,999,999"   ,17, 0,""  , "", "N", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Cod.Municipio" , "XX_COD7"  ,                    ""  , 7, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Cod.Atividade" , "XX_COD8"  ,                    ""  , 5, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Documento"     , "XX_COD9"      ,                    ""  , 7, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Cod.Serie"     , "XX_COD10"      ,                    ""  , 2, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Dt.Emissao"    , "XX_COD11"    ,                    ""  , 8, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"CNPJ"          , "XX_COD12"           ,                    ""  ,14, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Densidade"     , "ZAG_DENSID"      , "@E 999,999,999,999"   ,17, 0,""  , "", "N", ""   ,"","",""    }  )
   aAdd ( aHeader, {"Produto IPS"   , "ZAG_C0DIPS"      ,                   ""   ,15, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"x"     , ""      , ""   ,17, 0,""  , "", "C", ""   ,"","",""    }  )
   aAdd ( aHeader, {"xx"   , ""      ,                   ""   ,15, 0,""  , "", "C", ""   ,"","",""    }  )
   While lContinua
      @ 000,000 TO 318,790 DIALOG oDlg1 TITLE "Edicao Arquivo DPMP"
      @ 002,004 TO 154,362
      @ 006,008 TO 152,360 MULTILINE OBJECT oMult MODIFY DELETE
      @ 010,365 BMPBUTTON TYPE 1 ACTION Sair()
      Activate Dialog oDlg1 Centered
   EndDo
   RestArea(aArea)
Return Nil
Static Function Sair()
   Local lOk := .t.
   If lOk
      aDados    := aClone(aCols)
      lContinua := .f.
      CLOSE(oDlg1)
   EndIf
Return Nil
// ================================================================
// susbtitui função nativa AJUSTASX1 descontinuada no Protheus 12
// Leef Tecnologia - Paulo Machado - 12/06/18
// Para: Engenho Sao Bento
// ================================================================
static Function AjustaSx1(cPerg, aPergs)
   Local _sAlias := Alias()
   Local aCposSX1:= {}
   Local nX      := 0
   Local lAltera := .F.
   Local nCondicao
   Local cKey    := ""
   Local nJ      := 0
   cPerg         :=padr(cPerg,10," ")
   aCposSX1:={"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO",;
   "X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID",;
   "X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01",;
   "X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02",;
   "X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03",;
   "X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04",;
   "X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05",;
   "X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP" }
   dbSelectArea("SX1")
   dbSetOrder(1)
   For nX:=1 to Len(aPergs)
      lAltera := .F.
      If MsSeek(cPerg+Right(aPergs[nX][11], 2))
         If (ValType(aPergs[nX][Len(aPergs[nx])]) = "B" .And. Eval(aPergs[nX][Len(aPergs[nx])], aPergs[nX] ))
            aPergs[nX] := ASize(aPergs[nX], Len(aPergs[nX]) - 1)
            lAltera := .T.
         Endif
      Endif
      If ! lAltera .And. Found() .And. X1_TIPO <> aPergs[nX][5]
         lAltera := .T.  // Garanto que o tipo da pergunta esteja correto
      Endif
      If ! Found() .Or. lAltera
         RecLock("SX1",If(lAltera, .F., .T.))
         Replace X1_GRUPO with cPerg
         Replace X1_ORDEM with Right(aPergs[nX][11], 2)
         For nj:=1 to Len(aCposSX1)
            If  Len(aPergs[nX]) >= nJ .And. aPergs[nX][nJ] <> Nil .And.;
               FieldPos(AllTrim(aCposSX1[nJ])) > 0
               Replace &(AllTrim(aCposSX1[nJ])) With aPergs[nx][nj]
            Endif
         Next nj
         MsUnlock()
         cKey := "P."+AllTrim(X1_GRUPO)+AllTrim(X1_ORDEM)+"."
         If ValType(aPergs[nx][Len(aPergs[nx])]) = "A"
            aHelpSpa := aPergs[nx][Len(aPergs[nx])]
         Else
            aHelpSpa := {}
         Endif
         If ValType(aPergs[nx][Len(aPergs[nx])-1]) = "A"
            aHelpEng := aPergs[nx][Len(aPergs[nx])-1]
         Else
            aHelpEng := {}
         Endif
         If ValType(aPergs[nx][Len(aPergs[nx])-2]) = "A"
            aHelpPor := aPergs[nx][Len(aPergs[nx])-2]
         Else
            aHelpPor := {}
         Endif
         //PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
      Endif
   Next
return
Static function LimpaFlag()
   DbSelectArea("SE1")
   DbSetOrder(1)
   DbSeek(xFilial("SE1")+MV_PAR01+MV_PAR03,.T. )
   ProcRegua(RecCount())
   While SE1->(!Eof()) .And. SE1->E1_NUM <= MV_PAR04
      IncProc("Limpando Flag.." )
      Reclock("SE1",.F.)
      SE1->E1_OK := Space(2)
      MsUnlock()
      DbSkip()
   End
Return

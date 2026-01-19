#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE          cSep         ";"
#DEFINE          cEol         Chr(13)+Chr(10)

/*
##################################################################################
##Programa    # BNGPEM71        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Geração do Arquivo Texto Para Compra dos Benefícios Alelo       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEM72()

Local bProcesso := {|oSelf| fProcessa( oSelf )}

Private cCadastro  := "Pedidos - Alelo"
Private cPerg      := "BNGPEM72"
Private cStartPath := GetSrvProfString("StartPath","")
Private cDescricao

fAsrPerg()
Pergunte(cPerg,.F.)

cDescricao := "Esta rotina irá gerar o arquivo texto para compra dos benefícios da Alelo."

tNewProcess():New( "SRA" , cCadastro , bProcesso , cDescricao , cPerg,,,,,.T.,.F. )

Return

/*
##################################################################################
##Programa    # fProcessa       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Funcao auxiliar chamada pela PROCESSA. A funcao PROCESSA  monta ##
##            # a janela com a regua de processamento                           ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcessa( oSelf )

Local cLocArq   := ""
Local cArqTxt   := ""
Local cOrdem    := ""
Local nSequenc  := 0
Local cPeriodo  := ""
Local nTotReg   := 0
Local cChave    := ""
Local cAviso    := ""
Local nValor    := 0
Local nDiasVale := 0
Local nQdeDia   := 0
Local nTotVale  := 0

Private lReproc  := .F.
Private cCodForn := "002"
Private cFornec  := ""
Private cCnpj    := ""
Private cNomeEmp := ""
Private cEntrCtt := "@@"
Private cEntrSra := "@@"
Private cNumPed  := ""

Private dDtRef, dDtEntr
Private cFilDe, cFilAte
Private cMatDe, cMatAte
Private cCcDe, cCcAte
Private cTipoPed, cPerCalc
Private cRepPedid

Private nHdl

Private aRegTp := {0,0,0,0,0}

Pergunte(cPerg,.F.)
 dDtRef    := mv_par01
 cFilDe    := mv_par02
 cFilAte   := mv_par03
 cMatDe    := mv_par04
 cMatAte   := mv_par05
 cCcDe     := mv_par06
 cCcAte    := mv_par07
 cTipoPed  := Str(mv_par08,1)      // 1=Vale Transporte - 2=Vale Combustível - 3=Vale Refeição - 4=Vale Alimentação
 cPerCalc  := mv_par09
 cLocArq   := Alltrim( mv_par10 )
 cRepPedid := mv_par11
 dDtEntr   := mv_par12

cPeriodo := MesAno( dDtRef )

// Janela p/ Confirmacao da opcao Regrava
If !Empty(cRepPedid)
   If Aviso( "ATENCAO", OemToAnsi( "O sistema irá gerar eventuais benefícios já pagos no intervalo selecionado nos parametros!!!" ),{"Sair","Continuar"}) == 1
      Return
   EndIf
EndIf

CTT->(dbSetOrder( 1 ))
ZV7->(dbSetOrder( 1 ))
SRA->(dbSetOrder( 1 ))
SRJ->(dbSetOrder( 1 ))
ZVB->(dbSetOrder( 1 ))
ZV9->(dbSetOrder( 1 ))

// Carrega a Parametrização dos Benefícios (SX6)
U_fDetParametros()

// Valida os Locais de Entrega
If !U_fLocEntrega( @cEntrSra, @cEntrCtt )
   Aviso("ATENCAO","Locais de entrega não configurados! Entre em contato com o suporte!",{"Sair"})
   Return
EndIf

// Busca o Fornecedor
If !(ZV9 ->(dbSeek( xFilial("ZV9") + cCodForn )))
   Aviso("ATENCAO","Fornecedor da Alelo nao cadastrado",{"Sair"})
   Return
EndIf
// Verifica o Código do Contrato
If cTipoPed=="1"
   cFornec := Alltrim(ZV9->ZV9_CODVT)
ElseIf cTipoPed=="2"
   cFornec := Alltrim(ZV9->ZV9_CODVC)
ElseIf cTipoPed=="3"
   cFornec := Alltrim(ZV9->ZV9_CODVR)
ElseIf cTipoPed=="4"
   cFornec := Alltrim(ZV9->ZV9_CODVA)
EndIf
// Controle Para Quando o Contrato é o Mesmo Para Todos os Benefícios (Deve Ser Informado no Campo do VT)
If Empty(cFornec) .And. !Empty(ZV9->ZV9_CODVT)
   cFornec := Alltrim(ZV9->ZV9_CODVT)
EndIf
// Carrega as Configurações do CNPJ Responsável Pelo Contrato
If Empty(cFornec) .Or. Empty(ZV9->ZV9_EMPRES)
   Aviso("ATENCAO","Contrato ou Empresa Responsável não cadastrados para este fornecedor!",{"Sair"})
   Return
EndIf
fMtaEmpresa(ZV9->ZV9_EMPRES, @cCnpj, @cNomeEmp)

// Cria Arquivo Texto
cLocArq := cLocArq + If(Right(cLocArq,1) # "\","\","")
If cTipoPed == "1"      // Vale Transporte
   cArqTxt := cLocArq + "ALELO_VT_" + cPeriodo + "-" + cPerCalc + ".TXT"
ElseIf cTipoPed == "2"   // Vale Combustível
   cArqTxt := cLocArq + "ALELO_VC_" + cPeriodo + "-" + cPerCalc + ".CSV"
ElseIf cTipoPed == "3"   // Vale Refeição
   cArqTxt := cLocArq + "ALELO_VR_" + cPeriodo + "-" + cPerCalc + ".CSV"
ElseIf cTipoPed == "4"   // Vale Alimentação
   cArqTxt := cLocArq + "ALELO_VA_" + cPeriodo + "-" + cPerCalc + ".CSV"
EndIf
If File( cArqTxt )
   If Aviso("ATENCAO","O Arquivo " + cArqTxt + " Já Existe. Deseja Sobrepor?",{"Não","Sim"}) == 1
      Return
   EndIf
EndIf

nHdl := fCreate( cArqTxt )
If nHdl == -1
   MsgAlert("O arquivo de nome "+cArqTxt+" não pode ser criado! Verifique os parâmetros.","Atenção!")
   Return
Endif

// Carrega a Parametrização dos Benefícios (SX6)
U_fDetParametros()

// Cria Arquivo Dbf Temporario
fArqTemp()

// Determina o Número do Pedido
cNumPed := cRepPedid
If Empty(cNumPed)
   cNumPed := U_fDetPedido(cPeriodo,cCodForn)
EndIf

// Processa Registro Tipo "0"
If cTipoPed == "1" // Vale Transporte
   cOrdem := Replicate("0",10)
   fProcTp0( cOrdem )
Else
   cOrdem := Replicate("0",10)
   fProcCsv( "1", cOrdem )
   cOrdem := Replicate("1",10)
   fProcCsv( "2", cOrdem )
   cOrdem := Replicate("2",10)
   fProcCsv( "3", cOrdem )
EndIf

dbSelectArea( "ZVD" )
dbSetOrder( 1 )
dbGoTop()
oSelf:SetRegua1( RecCount() )

Do While !Eof()
   oSelf:IncRegua1( ZVD->(ZVD_CODIGO + " - " + ZVD_ENDERE) )

   // CNPJ Por Filial (Cada Filial Eh Local de Entrega)
   If NG_ENTRFIL .And. !Empty(ZVD->ZVD_FILENT)
      fMtaEmpresa( ZVD->ZVD_FILENT, @cCnpj, @cNomeEmp )
   EndIf

   // Monta a Query Principal 
   MsAguarde( {|| fMtaQuery( dDtRef )}, "Processando...", "Selecionado Registros do Local de Entrega " + ZVD->ZVD_CODIGO )

   dbSelectArea( "WZVB" )
   Count To nTotReg
   If nTotReg = 0
      WZVB->(dbCloseArea())
      dbSelectArea( "ZVD" )
      dbSkip()
      Loop
   EndIf
   
   dbSelectArea( "WZVB" )
   dbGoTop()
   oSelf:SetRegua2( nTotReg )

   // Processa Registro Tipo "1"
   If cTipoPed == "1"
      cOrdem := "001" + ZVD->ZVD_CODIGO + "0000"
      fProcTp1( cOrdem )
   EndIf

   Do While !Eof()
      ZVB->(dbGoTo( WZVB->ZVB_RECNO ))
      SRA->(dbSeek( WZVB->(ZVB_FILIAL + ZVB_MAT) ))
      SRJ->(dbSeek( xFilial("SRJ") + SRA->RA_CODFUNC ))
      CTT->(dbSeek( xFilial("CTT") + SRA->RA_CC ))
      ZV7->(dbSeek( xFilial("ZV7") + WZVB->ZVB_CODIGO ))
      oSelf:IncRegua2( "Processando Local: " + ZVD->ZVD_CODIGO + " ( Funcionario: " + WZVB->(ZVB_FILIAL + " - " + ZVB_MAT + " )") )

      // Verifica os Pedidos Já Realizados
      U_fChkPedido(SRA->RA_FILIAL, SRA->RA_MAT, cPeriodo, cPerCalc, @nDiasVale, @nQdeDia, @nTotVale, cNumPed, cTipoPed)

      If nTotVale > 0
         cChave := WZVB->(ZVB_FILIAL + ZVB_MAT)
         nValor := nTotVale

         If cTipoPed <> "1"
            cOrdem   := Replicate("3",10)
            fProcCsv( "4", cOrdem )
         Else
            cOrdem := "001" + ZVD->ZVD_CODIGO + "1100"
            fProcTp2( cOrdem, nValor, cChave, nQdeDia )
            cOrdem := "001" + ZVD->ZVD_CODIGO + "1110"
            fProcTp3( cOrdem, nValor, cChave, nQdeDia )
            cOrdem := "001" + ZVD->ZVD_CODIGO + "1111"
            fProcTp4( cOrdem, nValor, cChave )
            cOrdem := "001" + ZVD->ZVD_CODIGO + "1112"
            fProcTp5( cOrdem, nValor, cChave )
         EndIf
      EndIf

      dbSelectArea( "WZVB" )
      dbSkip()
   EndDo
   WZVB->(dbCloseArea())

   dbSelectArea( "ZVD" )

   dbSkip()
EndDo

// Processa Registro Tipo "9"
If cTipoPed == "1"
   cOrdem := "9999999999"
   fProcTp9( cOrdem )
EndIf

dbSelectArea( "WTMP" )
dbGoTop()
oSelf:SetRegua1( RecCount() )
nSequenc := 0
Do While !Eof()
   oSelf:IncRegua1( "Gravando Arquivo Texto..." )
   nSequenc++

   If cTipoPed == "1"
      cLin := WTMP->TMP_TXT
      cLin += StrZero(nSequenc,6)
      cLin += cEol
   Else
      cLin := Alltrim(WTMP->TMP_TXT)
      cLin += cEol
   EndIf
   fGravaTxt( cLin )

   dbSkip()
EndDo
WTMP->(dbCloseArea())
fClose( nHdl )

If !Empty(cNumPed)
   cAviso := "Arquivo " + cArqTxt + " gerado com sucesso!" + cEol + cEol
   cAviso += "Número do pedido processado: >> " + cNumPed + " <<"
    Aviso("ATENÇÃO",cAviso,{"Ok"},2)
EndIf

Return

/*
##################################################################################
##Programa    # fProcTp0        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 0                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp0( cOrdem )

Local cLin := ""

cLin := "0"                                        // 001 - 001 -> 001 - Tipo do Registro
cLin += U_fConvData( dDataBase, "DDMMAAAA" )       // 002 - 009 -> 008 - Data do Arquivo
cLin += cCnpj                                      // 010 - 023 -> 014 - CNPJ da Empresa Principal
cLin += Left(cNomeEmp+Space(50),50)                // 024 - 073 -> 050 - Razao Social da Empresa Principal
cLin += Space(157)                                 // 074 - 230 -> 157 - Brancos
cLin += "04"                                       // 231 - 232 -> 002 - Versao do Lay-Out "04"
cLin += "00"                                       // 233 - 234 -> 002 - Release "00"

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fProcTp1        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 1                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp1( cOrdem )

Local cLin := ""

cLin := "1"                                        // 001 a 001 -> 001 - Tipo do Registro
cLin += cCnpj                                      // 002 a 015 -> 014 - Numero Principal do CNPJ
cLin += StrZero(Val(ZVD->ZVD_CODIGO),3)            // 016 a 018 -> 003 - Sequencial do Codigo do Local de Entrega
cLin += PadR(ZVD->ZVD_ENDERE,50)                   // 019 a 068 -> 050 - Endereco
cLin += PadR(ZVD->ZVD_NUMERO,15)                   // 069 a 083 -> 015 - Numero do Endereco
cLin += PadR(ZVD->ZVD_COMPL,20)                    // 084 a 103 -> 020 - Complemento do Endereco
cLin += PadR(ZVD->ZVD_BAIRRO,35)                   // 104 a 138 -> 035 - Bairro
cLin += PadR(ZVD->ZVD_CEP,08)                      // 139 a 146 -> 008 - CEP
cLin += PadR(ZVD->ZVD_CIDADE,30)                   // 147 a 176 -> 030 - Cidade
cLin += PadR(ZVD->ZVD_ESTADO,02)                   // 177 a 178 -> 002 - Estado
cLin += PadR(ZVD->ZVD_RESP1,45)                    // 179 a 223 -> 045 - Nome do 1o Interlocutor de Entrega
cLin += Space(11)                                  // 224 a 234 -> 011 - Brancos
aRegTp[1]++

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fProcTp2        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 2                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp2( cOrdem, nValor, cChave, nQdeDia )

Local cLin  := ""

cLin := "2"                                        // 001 a 001 -> 001 - Tipo do Registro
cLin += cCnpj                                      // 002 a 015 -> 014 - Numero Principal do CNPJ
cLin += StrZero(Val(ZVD->ZVD_CODIGO),3)            // 016 a 018 -> 003 - Sequencial do Codigo do Local de Entrega
cLin += PadR(cChave,15)                            // 019 a 033 -> 015 - Matricula
cLin += Left(Upper(SRA->RA_NOME)+Space(50),50)     // 034 a 083 -> 050 - Nome 
cLin += SRA->RA_CIC                                // 084 a 094 -> 011 - CPF
cLin += Left(SRA->RA_RG+Space(09),09)              // 095 a 103 -> 009 - Numero do Documento ID
cLin += Space(02)                                  // 104 a 105 -> 001 - Digito do RG
cLin += Left(SRA->RA_RGUF+Space(02),02)            // 106 a 107 -> 002 - Estado Emissor do RG 
cLin += U_fConvData( SRA->RA_NASC, "DDMMAAAA" )    // 108 a 115 -> 008 - Data Nascimento
cLin += Space(45)                                  // 116 a 160 -> 045 - Departamento
cLin += Space(45)                                  // 161 a 205 -> 045 - Cargo
cLin += StrZero(nQdeDia,3)                         // 206 a 208 -> 003 - Dias Trabalhados
cLin += Space(09)                                  // 209 a 217 -> 009 - Salario
cLin += Space(17)                                  // 218 a 234 -> 017 - Brancos
aRegTp[2]++

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fProcTp3        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 3                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp3( cOrdem, nValor, cChave, nQdeDia )

Local cLin     := ""
Local cValVale := StrZero(Int(WZVB->ZVB_VLVALE*100),12)
Local cQdeDia  := StrZero(nQdeDia,03)

cLin := "3"                                    // 001 a 001 -> 001 - Tipo do Registro
cLin += cCnpj                                  // 002 a 015 -> 014 - Numero Principal do CNPJ
cLin += PadR(cChave,15)                        // 016 a 030 -> 015 - Codigo do Beneficio?
cLin += StrZero(Val(ZV7->ZV7_ITMFOR),6)        // 031 a 036 -> 006 - 
cLin += Left(WZVB->ZVB_DESC+Space(50),50)      // 037 a 086 -> 050 - Descricao do Beneficio
cLin += cValVale                               // 087 a 098 -> 012 - Valor do Item
cLin += cQdeDia                                // 099 a 101 -> 003 - Quantidade por Dia
cLin += Space(25)                              // 102 a 126 -> 025 - Numero do Cartao
cLin += Space(108)                             // 127 a 234 -> 108 - Brancos
aRegTp[3]++

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fProcTp4        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 4                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp4( cOrdem, nValor, cChave )

Local cLin     := ""
Local cEnderec := Alltrim(SRA->RA_LOGRTP) + " " + Alltrim(SRA->RA_LOGRDSC)

cLin := "4"                                    // 001 a 001 -> 001 - Tipo do Registro
cLin += cCnpj                                  // 002 a 015 -> 014 - Numero Principal do CNPJ
cLin += PadR(cChave,15)                        // 019 a 030 -> 015 - Matricula
cLin += PadR(cEnderec,50)                      // 031 a 080 -> 050 - Endereco
cLin += PadR(SRA->RA_LOGRNUM,15)               // 081 a 095 -> 015 - Numero
cLin += PadR(SRA->RA_COMPLEM,20)               // 096 a 115 -> 020 - Complemento
cLin += PadR(SRA->RA_BAIRRO,35)                // 116 a 150 -> 035 - Bairro
cLin += PadR(SRA->RA_CEP,08)                   // 151 a 158 -> 008 - CEP
cLin += PadR(SRA->RA_MUNICIP,30)               // 159 a 188 -> 030 - Cidade
cLin += PadR(SRA->RA_ESTADO,02)                // 189 a 190 -> 002 - Estado
cLin += "N"                                    // 191 a 191 -> 001 - Sugestao de Rota
cLin += Replicate("0",12)                      // 192 a 203 -> 012 - Valor do Vale Para Redução
cLin += Space(31)                              // 204 a 234 -> 031 - Brancos
aRegTp[4]++

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fProcTp5        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 5                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp5( cOrdem, nValor, cChave )

Local cLin

cLin := "5"                                    // 001 a 001 -> 001 - Tipo do Registro
cLin += cCnpj                                  // 002 a 015 -> 014 - Numero Principal do CNPJ
cLin += PadR(cChave,15)                        // 019 a 030 -> 015 - Matricula
cLin += PadR(SRA->RA_MAE,50)                   // 031 a 080 -> 050 - Nome da Mae
cLin += Space(154)                             // 081 a 234 -> 154 - Brancos

fGravaDbf( cOrdem, cLin )
aRegTp[5]++

Return

/*
##################################################################################
##Programa    # fProcTp9        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 9                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp9( cOrdem )

Local cLin := ""

cLin := "9"                                    // 001 a 001 -> 001 - Tipo do Registro
cLin += StrZero(aRegTp[1],06)                  // 002 a 007 -> 006 - Total de Registros Tipo 1
cLin += StrZero(aRegTp[2],06)                  // 008 a 013 -> 006 - Total de Registros Tipo 2
cLin += StrZero(aRegTp[3],06)                  // 014 a 019 -> 006 - Total de Registros Tipo 3
cLin += StrZero(aRegTp[4],06)                  // 020 a 025 -> 006 - Total de Registros Tipo 4
cLin += StrZero(aRegTp[5],06)                  // 026 a 031 -> 006 - Total de Registros Tipo 5
cLin += Space(203)                             // 032 a 234 -> 203 - Brancos

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fProcCsv        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro do Arquivo CSV                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcCsv( cTipo, cOrdem )

Local cValTot := 0
Local cLocEnt := Right(cCnpj,3)  // Codigo do Local de Entrega. 3 Ultimos Digitos do CNPJ
Local cLin    := ""

If cTipo == "1"      // Linha 1 do Cabecalho
   cLin := cSep                                    // 001 - Brancos
   cLin += "CONTRATO" + cSep                       // 002 - Texto Fixo "CONTRATO"
ElseIf cTipo == "2"   // Linha 2 do Cabecalho
   cLin := "%" + cSep                              // 001 - Marcador % (Percentual)
   cLin += cFornec + cSep                          // 002 - Codigo do Contrato
   cLin += "%" + cSep                              // 003 - Marcador % (Percentual)
ElseIf cTipo == "3"   // Linha 3 do Cabecalho
   cLin := cSep                                    // 001 - Brancos
   cLin += "NOME DO USUÁRIO" + cSep                // 002 - Nome do Usuario
   cLin += "CPF" + cSep                            // 003 - CPF
   cLin += "DATA DE NASCIMENTO" + cSep             // 004 - Data de Nascimento
   cLin += "CÓDIGO DE SEXO" + cSep                 // 005 - Sexo
   cLin += "VALOR" + cSep                          // 006 - Valor do Beneficio
   cLin += "TIPO DE LOCAL ENTREGA" + cSep          // 007 - Tipo do Local de Entrega
   cLin += "LOCAL DE ENTREGA" + cSep               // 008 - Local de Entrega
   cLin += "MATRÍCULA" + cSep                      // 009 - Matricula
   cLin += "NOME DA MÃE" + cSep                    // 010 - Nome da Mãe
   cLin += "EMAIL" + cSep                          // 011 - Email
   cLin += "TELEFONE_CELULAR" + cSep               // 012 - Telefone Celular
ElseIf cTipo == "4"   // Relacao de Funcionarios
   cValTot := Alltrim(Transform(WZVB->ZVB_TTVALE,'@E 9,999,999.99'))
   cLin := "%" + cSep                              // 001 - Marcador % (Percentual)
   cLin += Alltrim(SRA->RA_NOME) + cSep            // 002 - Nome do Usuario
   cLin += SRA->RA_CIC + cSep                      // 003 - CPF
   cLin += Dtoc(SRA->RA_NASC) + cSep               // 004 - Data de Nascimento
   cLin += SRA->RA_SEXO + cSep                     // 005 - Sexo
   cLin += cValTot + cSep                          // 006 - Valor do Beneficio
   cLin += "FI" + cSep                             // 007 - Tipo do Local de Entrega
   cLin += cLocEnt + cSep                          // 008 - Local de Entrega
   cLin += SRA->RA_MAT + cSep                      // 009 - Matricula
   cLin += Alltrim(SRA->RA_MAE) + cSep             // 010 - Nome da Mãe
   cLin += Alltrim(SRA->RA_EMAIL) + cSep           // 011 - Email
   cLin += cSep                                    // 012 - Telefone Celular
   cLin += "%" + cSep                              // 013 - Marcador % (Percentual)
EndIf

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fGravaTxt       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Gera o Arquivo Físico do Pedido                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fGravaTxt( cLin )

If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
   If !MsgAlert("Ocorreu um erro na gravação do arquivo. Continua?","Atenção!")
      Return
   Endif
Endif

Return

/*
##################################################################################
##Programa    # fArqTemp        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Cria o Arquivo Temporário Para Processamento do Pedido          ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fArqTemp()

Local aOld    := GETAREA()
Local aCampos := {}
Local cArqDbf

Aadd(aCampos,{ "TMP_CHAVE"  , "C" , 0015 , 0 })
Aadd(aCampos,{ "TMP_TXT"    , "C" , 0234 , 0 })

cArqDbf := CriaTrab( aCampos, .T. )
dbUseArea( .T.,, cArqDbf, "WTMP", .F. )

//cArqNtx := CriaTrab( Nil, .F. )
//IndRegua( "WTMP", cArqNtx, "TMP_CHAVE", , , "Selecionando registros..." )

RESTAREA( aOld )

Return

/*
##################################################################################
##Programa    # fGravaDbf       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Grava os Registros no Arquivo Temporário                        ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fGravaDbf( cOrdem, cLin )

Local aOld := GETAREA()

dbSelectArea( "WTMP" )
RecLock("WTMP",.T.)
 WTMP->TMP_CHAVE := cOrdem
 WTMP->TMP_TXT   := cLin
MsUnlock()

RESTAREA( aOld )

Return

/*
##################################################################################
##Programa    # fEstCivil       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Converte o Estado Civíl Conforme Layout                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
/*
Static Function fEstCivil( cEstCivil )

Local cRet := "5"   // Outros

If     cEstCivil $ "S"      ; cRet := "1"   // Solteiro
ElseIf cEstCivil $ "CM"     ; cRet := "2"   // Casado
ElseIf cEstCivil $ "V"      ; cRet := "3"   // Viuvo
ElseIf cEstCivil $ "DQ"     ; cRet := "4"   // Separado
EndIf

Return( cRet )
*/

/*
##################################################################################
##Programa    # fEscolar        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Converte o Grau de Escolaridade Conforme Layout                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
/*
Static Function fEscolar( cEscolar )

Local cRet := "1"   // Primeiro Grau

If     cEscolar $ "10/20/25/30/35"  ; cRet := "1"      // Primeiro Grau
ElseIf cEscolar $ "40/45"           ; cRet := "2"      // Segundo Grau
ElseIf cEscolar $ "50/55"           ; cRet := "3"      // Superior
ElseIf cEscolar $ "65/75"           ; cRet := "4"      // Pos
EndIf

Return( cRet )
*/

/*
##################################################################################
##Programa    # fMtaEmpresa     |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Busca os Dados da Empresa Processada                            ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaEmpresa( c_Filial, c_Cnpj, c_NomeEmp )

Local aOldAtu := GETAREA()
Local aOldSm0 := SM0->(GETAREA())

c_Cnpj    := ""
c_NomeEmp := ""
If SM0->(dbSeek( c_Filial ))
   c_Cnpj    := SM0->M0_CGC
   c_NomeEmp := SM0->M0_NOMECOM
EndIf

RESTAREA( aOldSm0 )
RESTAREA( aOldAtu )

Return

/*
##################################################################################
##Programa    # fMtaQuery       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Monta a Query Principal da Rotina                               ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaQuery( dDtRef )

Local lCttFil  := U_fX2Compart( "CTT" )
Local cQuery   := ""

If NG_ENTRFIL
   cQuery := " SELECT ZVB.ZVB_FILIAL," + cEol
   cQuery += "        ZVB.ZVB_MAT," + cEol
   cQuery += "        ZVB.ZVB_CODIGO," + cEol
   cQuery += "        ZVB.ZVB_DIACAL," + cEol
   cQuery += "        ZVB.ZVB_QDEDIA," + cEol
   cQuery += "        ZVB.ZVB_QDEVAL," + cEol
   cQuery += "        ZVB.ZVB_VLVALE," + cEol
   cQuery += "        ZVB.ZVB_TTVALE," + cEol
   cQuery += "        ZVB.ZVB_VLDIFE," + cEol
   cQuery += "        ZVB.ZVB_DESC," + cEol
   cQuery += "        ZV7.ZV7_FORN AS ZVB_FORN," + cEol
   cQuery += "        SRA.RA_CC AS ZVB_CC," + cEol
   cQuery += "        CTT." + cEntrCtt + " AS ZVB_LOCENT," + cEol
   cQuery += "        SRA." + cEntrSra + " AS ZVB_LOCSRA," + cEol
   cQuery += "        ZVB.R_E_C_N_O_ AS ZVB_RECNO" + cEol
   cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_CUSTO = SRA.RA_CC " + If(!lCttFil, " AND CTT.CTT_FILIAL = SRA.RA_FILIAL", "" ) + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
   cQuery += " WHERE  ZVB.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZV7.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZVB.ZVB_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_DATARQ = '" + MesAno(dDtRef) + "'" + cEol
   cQuery += "    AND ZVB.ZVB_STATUS = '1'" + cEol
   cQuery += "    AND ZVB.ZVB_TTVALE > 0" + cEol
   cQuery += "    AND SRA.RA_SITFOLH <> 'D'" + cEol
   cQuery += "    AND SRA.RA_FILIAL = '" + ZVD->ZVD_FILENT + "'" + cEol
   cQuery += "    AND ZV7.ZV7_FORN = '" + cCodForn + "'" + cEol
   cQuery += "    AND ZV7.ZV7_TIPO = '" + cTipoPed + "'" + cEol
   cQuery += "    AND ZVB.ZVB_TIPO = '" + cTipoPed + "'" + cEol        // 1=Vale Refeicao - 2=Vale Alimentacao + cEol
   cQuery += "    AND ZVB.ZVB_PERIOD = '" + cPerCalc + "'" + cEol
   cQuery += "    AND ZVB.ZVB_PEDIDO = '1'" + cEol
Else
   cQuery := " SELECT ZVB.ZVB_FILIAL," + cEol
   cQuery += "        ZVB.ZVB_MAT," + cEol
   cQuery += "        ZVB.ZVB_CODIGO," + cEol
   cQuery += "        ZVB.ZVB_DIACAL," + cEol
   cQuery += "        ZVB.ZVB_QDEDIA," + cEol
   cQuery += "        ZVB.ZVB_QDEVAL," + cEol
   cQuery += "        ZVB.ZVB_VLVALE," + cEol
   cQuery += "        ZVB.ZVB_TTVALE," + cEol
   cQuery += "        ZVB.ZVB_VLDIFE," + cEol
   cQuery += "        ZVB.ZVB_DESC," + cEol
   cQuery += "        ZV7.ZV7_FORN AS ZVB_FORN," + cEol
   cQuery += "        SRA.RA_CC AS ZVB_CC," + cEol
   cQuery += "        CTT." + cEntrCtt + " AS ZVB_LOCENT," + cEol
   cQuery += "        SRA." + cEntrSra + " AS ZVB_LOCSRA," + cEol
   cQuery += "        ZVB.R_E_C_N_O_ AS ZVB_RECNO" + cEol
   cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_CUSTO = SRA.RA_CC " + If(!lCttFil, " AND CTT.CTT_FILIAL = SRA.RA_FILIAL", "" ) + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
   cQuery += " WHERE  ZVB.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZV7.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZVB.ZVB_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_DATARQ = '" + MesAno(dDtRef) + "'" + cEol
   cQuery += "    AND ZVB.ZVB_STATUS = '1'" + cEol
   cQuery += "    AND ZVB.ZVB_TTVALE > 0" + cEol
   cQuery += "    AND SRA.RA_SITFOLH <> 'D'" + cEol
   cQuery += "    AND SRA." + cEntrSra + " = '" + ZVD->ZVD_CODIGO + "'" + cEol
   cQuery += "    AND ZV7.ZV7_FORN = '" + cCodForn + "'" + cEol
   cQuery += "    AND ZV7.ZV7_TIPO = '" + cTipoPed + "'" + cEol
   cQuery += "    AND ZVB.ZVB_TIPO = '" + cTipoPed + "'" + cEol        // 1=Vale Refeicao - 2=Vale Alimentacao + cEol
   cQuery += "    AND ZVB.ZVB_PERIOD = '" + cPerCalc + "'" + cEol
   cQuery += "    AND ZVB.ZVB_PEDIDO = '1'" + cEol

   cQuery += " UNION" + cEol

   cQuery += " SELECT ZVB.ZVB_FILIAL," + cEol
   cQuery += "        ZVB.ZVB_MAT," + cEol
   cQuery += "        ZVB.ZVB_CODIGO," + cEol
   cQuery += "        ZVB.ZVB_DIACAL," + cEol
   cQuery += "        ZVB.ZVB_QDEDIA," + cEol
   cQuery += "        ZVB.ZVB_QDEVAL," + cEol
   cQuery += "        ZVB.ZVB_VLVALE," + cEol
   cQuery += "        ZVB.ZVB_TTVALE," + cEol
   cQuery += "        ZVB.ZVB_VLDIFE," + cEol
   cQuery += "        ZVB.ZVB_DESC," + cEol
   cQuery += "        ZV7.ZV7_FORN AS ZVB_FORN," + cEol
   cQuery += "        SRA.RA_CC AS ZVB_CC," + cEol
   cQuery += "        CTT." + cEntrCtt + " AS ZVB_LOCENT," + cEol
   cQuery += "        SRA." + cEntrSra + " AS ZVB_LOCSRA," + cEol
   cQuery += "        ZVB.R_E_C_N_O_ AS ZVB_RECNO" + cEol
   cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_CUSTO = SRA.RA_CC " + If(!lCttFil, " AND CTT.CTT_FILIAL = SRA.RA_FILIAL", "" ) + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
   cQuery += " WHERE  ZVB.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZV7.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZVB.ZVB_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_DATARQ = '" + MesAno(dDtRef) + "'" + cEol
   cQuery += "    AND ZVB.ZVB_STATUS = '1'" + cEol
   cQuery += "    AND ZVB.ZVB_TTVALE > 0" + cEol
   cQuery += "    AND SRA.RA_SITFOLH <> 'D'" + cEol
   cQuery += "    AND SRA." + cEntrSra + " = '   ' " + cEol
   cQuery += "    AND CTT." + cEntrCtt + " = '" + ZVD->ZVD_CODIGO + "'" + cEol
   cQuery += "    AND ZV7.ZV7_FORN = '" + cCodForn + "'" + cEol
   cQuery += "    AND ZV7.ZV7_TIPO = '" + cTipoPed + "'" + cEol
   cQuery += "    AND ZVB.ZVB_TIPO = '" + cTipoPed + "'" + cEol
   cQuery += "    AND ZVB.ZVB_PERIOD = '" + cPerCalc + "'" + cEol
   cQuery += "   AND ZVB.ZVB_PEDIDO = '1'" + cEol
EndIf
cQuery += " ORDER BY 8, 1, 2, 3" + cEol

cQuery := ChangeQuery( cQuery )
TCQuery cQuery New Alias "WZVB"
TcSetField( "WZVB" , "ZVB_QDEDIA" , "N", 03, 0 )
TcSetField( "WZVB" , "ZVB_DIACAL" , "N", 03, 0 )
TcSetField( "WZVB" , "ZVB_QDEVAL" , "N", 03, 0 )
TcSetField( "WZVB" , "ZVB_VLVALE" , "N", 12, 2 )
TcSetField( "WZVB" , "ZVB_TTVALE" , "N", 12, 2 )
TcSetField( "WZVB" , "ZVB_VLDIFE" , "N", 12, 2 )
TcSetField( "WZVB" , "ZVB_RECNO"  , "N", 12, 0 )

Return

/*
##################################################################################
##Programa    # fAsrPerg        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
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

// Verifica a Criacao do Grupo de Consultas F3
// Parametro 1 --> Nome da Consulta Padrao
// Parametro 2 --> Ordem para Retorno do Conteudo (MV_PAR??)
// Parametro 3 --> Tipo do Retorno (1=Arquivos - 2=Pastas)
// Parametro 4 --> Ordem para Retorno do 2o Conteudo (MV_PAR??)
// Parametro 5 --> Indica se Deve Recriar Pergunta da Pesquisa de Arquivos
U_fUPath( "BGPM72" , 10, 2, 00, .F. )

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{ cPerg,'01','Data Referencia ?            ','','','mv_ch1','D',08,0,0,'G','NaoVazio    ','mv_par01','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'02','Filial De ?                  ','','','mv_ch2','C',Fi,0,0,'G','            ','mv_par02','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
aAdd(aRegs,{ cPerg,'03','Filial Ate ?                 ','','','mv_ch3','C',Fi,0,0,'G','NaoVazio    ','mv_par03','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
aAdd(aRegs,{ cPerg,'04','Matricula De ?               ','','','mv_ch4','C',06,0,0,'G','            ','mv_par04','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
aAdd(aRegs,{ cPerg,'05','Matricula Ate ?              ','','','mv_ch5','C',06,0,0,'G','NaoVazio    ','mv_par05','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
aAdd(aRegs,{ cPerg,'06','Centro Custo De ?            ','','','mv_ch6','C',09,0,0,'G','            ','mv_par06','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
aAdd(aRegs,{ cPerg,'07','Centro Custo Ate ?           ','','','mv_ch7','C',09,0,0,'G','NaoVazio    ','mv_par07','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
aAdd(aRegs,{ cPerg,'08','Beneficio a Gerar ?          ','','','mv_ch8','N',01,0,0,'C','            ','mv_par08','Vale Transporte  ','','','','','Vale Combustivel ','','','','','Vale Refeicao   '    ,'','','','','Vale Alimentacao' ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'09','Periodo a Processar ?        ','','','mv_ch9','C',01,0,0,'G','U_fBnfPer(1)','mv_par09','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'10','Local Geracao do Arquivo ?   ','','','mv_cha','C',40,0,0,'G','NaoVazio    ','mv_par10','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'BGPM72','' })
aAdd(aRegs,{ cPerg,'11','Pedido a Reprocessar ?       ','','','mv_chb','C',12,0,0,'G','            ','mv_par11','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'ZVCPED','' })
aAdd(aRegs,{ cPerg,'12','Data Entrega do Pedido ?     ','','','mv_chc','D',08,0,0,'G','NaoVazio    ','mv_par12','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
U_fValidPerg(aRegs,cPerg)

Return   

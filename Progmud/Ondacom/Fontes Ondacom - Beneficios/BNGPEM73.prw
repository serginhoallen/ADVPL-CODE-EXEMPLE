#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE          cSep         ";"
#DEFINE          cEol         CHR(13)+CHR(10)

/*
##################################################################################
##Programa    # BNGPEM71        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Geração do Arquivo Texto Para Compra dos Benefícios VB Servicos ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEM73()

Local bProcesso := {|oSelf| fProcessa( oSelf )}

Private cCadastro  := "Pedidos VB Servicos"
Private cPerg      := "BNGPEM73"
Private cStartPath := GetSrvProfString("StartPath","")
Private cDescricao

fAsrPerg()
Pergunte(cPerg,.F.)

cDescricao := "Esta rotina irá gerar o arquivo texto para compra dos benefícios da VB Serviços."

tNewProcess():New( "SRA" , cCadastro , bProcesso , cDescricao , cPerg,,,,,.T.,.F. )

Return

/*
##################################################################################
##Programa    # fProcessa       |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Funcao auxiliar chamada pela PROCESSA. A funcao PROCESSA  monta ##
##            # a janela com a regua de processamento                           ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcessa( oSelf )

Local cLocArq     := ""
Local cArqTxt     := ""
Local cOrdem      := ""
Local cOldChav    := ""
Local cSeqCnpj    := ""
Local cOkFil      := ""
Local nPos        := 0

Private cCnpj     := ""
Private cNomeEmp  := ""
Private cContrato := ""
Private lReproc   := .F.
Private nTotReg   := 0
Private cCodForn  := "003"
Private cTipoPed  := ""
Private aEmpr     := {}
Private aFornEst  := {}
Private cEntrCtt  := "@@"
Private cEntrSra  := "@@"
Private dDtEntr   := ""
Private lCarga    := .F.
Private cPeriodo  := ""

Private dDtRef
Private cFilDe, cFilAte
Private cMatDe, cMatAte
Private cCcDe, cCcAte
Private cGerBen, cPerCalc

Private nHdl
Private aRegTp := {0,0,0,0,0,0}

Pergunte(cPerg,.F.)
 dDtRef    := mv_par01
 cFilDe    := mv_par02
 cFilAte   := mv_par03
 cMatDe    := mv_par04
 cMatAte   := mv_par05
 cCcDe     := mv_par06
 cCcAte    := mv_par07
 cGerBen   := Str(mv_par08,1)                // 1=Vale Refeicao - 2=Vale Alimentacao - 3=Vale Transporte
 cPerCalc  := mv_par09
 cLocArq   := Alltrim( mv_par10 )
 lReproc   := mv_par11 == 1
 dDtEntr   := mv_par12
 lCarga    := mv_par13 == 2

cTipoPed := If(mv_par08==1,"VR",If(mv_par08==2,"VA","VT"))
cPeriodo := MesAno( dDtRef )

// Define os Indices das Tabelas Utilizadas
CTT->(dbSetOrder( 1 ))
SRA->(dbSetOrder( 1 ))
SRJ->(dbSetOrder( 1 ))
ZV7->(dbSetOrder( 1 ))
ZV9->(dbSetOrder( 1 ))
ZVB->(dbSetOrder( 1 ))

// Janela p/ Confirmacao da opcao Regrava
If lReproc
   If Aviso( "ATENCAO", OemToAnsi( "O sistema irá gerar eventuais benefícios já pagos no intervalo selecionado nos parametros!!!" ),{"Sair","Continuar"}) == 1
      Return
   EndIf
EndIf

If lCarga
   If Aviso( "ATENCAO", OemToAnsi( "O sistema irá gerar o arquivo de pedido apenas para confecção dos cartões. Será enviado R$ 0.01 (1 Centavo) para cada funcionário e cada benefício!" ),{"Sair","Continuar"}) == 1
      Return
   EndIf
EndIf

// Valida os Locais de Entrega
If !U_fLocEntrega( @cEntrSra, @cEntrCtt, cTipoPed )
   Aviso("ATENCAO","Locais de entrega não configurados! Entre em contato com o suporte!",{"Sair"})
   Return
EndIf

// Busca o Fornecedor
If !(ZV9->(dbSeek( xFilial("ZV9",cFilDe) + cCodForn )))
   Aviso("ATENCAO","Fornecedor da VB Servicos nao cadastrado",{"Sair"})
   Return
EndIf
If Empty( ZV9->ZV9_CODVT )
   Aviso("ATENCAO","Contrato não cadastrado para este fornecedor!",{"Sair"})
   Return
EndIf
cContrato := Alltrim( ZV9->ZV9_CODVT )
fMtaEmpresa( ZV9->ZV9_EMPRES, @cCnpj, @cNomeEmp, @aEmpr )

// Monta o Array com os Fornecedores por Estado
fMtaFornEst()

// Cria Arquivo Texto
cLocArq := cLocArq + If(Right(cLocArq,1) # "\","\","")
cArqTxt := cLocArq + "VB_E" + cEmpAnt + "_" + StrZero(Val(cContrato),8) + "_" + cTipoPed + "_" + cPeriodo + ".TXT"
If File( cArqTxt )
   If Aviso("ATENCAO","O Arquivo " + cArqTxt + " Já Existe. Sobrepor?",{"Não","Sim"}) == 1
      Return
   EndIf
EndIf

nHdl := fCreate( cArqTxt )
If nHdl == -1
   MsgAlert("O arquivo de nome "+cArqTxt+" nao pode ser executado! Verifique os parametros.","Atencao!")
   Return
Endif

// Carrega a Parametrização dos Benefícios (SX6)
U_fDetParametros()

// Cria Arquivo Dbf Temporario
fArqTemp()

// Processa Registro Tipo "0"
cOrdem := "000000000000000"
fProcTp0( cOrdem )

dbSelectArea( "ZVD" )
dbSetOrder( 1 )
dbGoTop()
oSelf:SetRegua1( RecCount() )

Do While !Eof()
   oSelf:IncRegua1( "Local de Entrega.: " + ZVD->(ZVD_CODIGO + " - " + ZVD_ENDERE) )

   If !Empty(ZVD->ZVD_FILIAL) .And. ZVD->ZVD_FILIAL < cFilDe .Or. ZVD->ZVD_FILIAL > cFilAte
      dbSkip()
      Loop
   EndIf

   // Monta a Query Principal 
   MsAguarde( {|| fMtaQuery( dDtRef )}, "Processando...", "Selecionado Registros do Local de Entrega " + ZVD->ZVD_CODIGO )
   
   dbSelectArea( "WZVB" )
   dbGoTop()
   Count To nTotReg
   dbGoTop()
   oSelf:SetRegua2( nTotReg )

   If nTotReg > 0
      // Processa Registro Tipo "2"      // Locais de Entrega
      cOrdem := "2" + ZVD->ZVD_CODIGO + "0010000000"
      fProcTp2( cOrdem, aEmpr )
   EndIf

   cOldChav := "@@"
   Do While !Eof()
      SRA->(dbSeek( WZVB->(ZVB_FILIAL + ZVB_MAT) ))
      SRJ->(dbSeek( xFilial("SRJ",SRA->RA_FILIAL) + SRA->RA_CODFUNC ))
      CTT->(dbSeek( xFilial("CTT",SRA->RA_FILIAL) + SRA->RA_CC ))
      ZV7->(dbSeek( xFilial("ZV7",SRA->RA_FILIAL) + WZVB->ZVB_CODIGO ))      

      oSelf:IncRegua2( "Processando Local: " + ZVD->ZVD_CODIGO + " Funcionario: " + WZVB->(ZVB_FILIAL + " - " + ZVB_MAT) )

      // Processa Registro Tipo "1"
      If !( SRA->RA_FILIAL $ cOkFil )
         If ( nPos := Ascan(aEmpr,{|x| x[1]==SRA->RA_FILIAL}) ) > 0
            cSeqCnpj := SubStr(aEmpr[nPos,3],9,4)
            cOrdem := "10000000001" + cSeqCnpj
            fProcTp1( cOrdem, aEmpr, nPos )
         EndIf
         cOkFil += SRA->RA_FILIAL + "/"
      EndIf

      // Processa Registro Tipo "3"
      If cOldChav <> WZVB->(ZVB_FILIAL + ZVB_MAT)
         cOldChav := WZVB->(ZVB_FILIAL + ZVB_MAT)
         cOrdem   := "3" + ZVD->ZVD_CODIGO + "0011000000"
         fProcTp3( cOrdem, aEmpr, nPos )
      EndIf

      // Processa Registro Tipo "5"
      cOrdem := "5" + ZVD->ZVD_CODIGO + "0011100000"
      fProcTp5( cOrdem, aEmpr, nPos )
      
      If !lCarga
         dbSelectArea( "ZVB" )
         dbGoTo( WZVB->ZVB_RECNO )
         If !Eof() .And. !Bof()
            RecLock("ZVB",.F.)
             ZVB->ZVB_PEDIDO := "5"
            MsUnlock()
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
cOrdem := "999999999999999"
fProcTp9( cOrdem )

// Grava o Arquivo Texto
MsAguarde( {|| fGravaTexto()}, "Aguarde...", "Gravando o Arquivo Texto..." )

fClose( nHdl )

Return

/*
##################################################################################
##Programa    # fGravaTexto     |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Grava o Arquivo Texto do Pedido de Compra                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fGravaTexto()

Local nSequenc := 0
Local cLin     := ""

dbSelectArea( "WTMP" )
dbGoTop()
ProcRegua( RecCount() )
nSequenc := 0
Do While !Eof()
   IncProc( "Gravando Arquivo Texto..." )

   nSequenc++
   
   cLin := WTMP->ASR_TXT
   cLin += StrZero(nSequenc,6)            // 395 - 400 -> 006 - Sequencia do Registro
   cLin += cEol
   
   fGravaTxt( cLin )
   
   dbSkip()
EndDo
WTMP->(dbCloseArea())

Return

/*
##################################################################################
##Programa    # fProcTp0        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 0                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp0( cOrdem )

Local cLin

cLin := "0"                                     // 001 - 001 -> 001 - Tipo do Registro
cLin += "0100"                                  // 002 - 005 -> 004 - Versao do Lay-Out
cLin += U_fConvData( dDataBase, "DDMMAA" )      // 006 - 011 -> 006 - Data do Emissao do Arquivo
cLin += cCnpj                                   // 012 - 025 -> 014 - CNPJ da Empresa Principal
cLin += PadR(cNomeEmp,60)                       // 026 - 085 -> 060 - Razao Social da Empresa Principal
cLin += Space(509)                              // 086 - 594 -> 509 - Brancos

fGravaDbf( cOrdem, cLin )
aRegTp[6]++

Return

/*
##################################################################################
##Programa    # fProcTp1        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 1                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp1( cOrdem, aEmpresa, nPos )

Local cLin

cLin := "1"                                        // 001 a 001 -> 001 - Tipo do Registro
cLin += StrZero(Val(cContrato),9)                  // 002 a 010 -> 009 - Codigo do Cliente na VB
cLin += aEmpresa[nPos,3]                           // 011 a 024 -> 014 - Numero do CNPJ
cLin += PadR(aEmpresa[nPos,2],60)                  // 025 a 084 -> 060 - Razao Social da Empresa
cLin += PadR(aEmpresa[nPos,4],40)                  // 085 a 124 -> 040 - Nome Fantasia
cLin += PadR(aEmpresa[nPos,5],20)                  // 125 a 144 -> 020 - Inscricao Estadual
cLin += PadR(aEmpresa[nPos,6],20)                  // 145 a 164 -> 020 - Inscricao Municipal
cLin += Space(04)                                  // 165 a 168 -> 004 - Codigo Ramo Atividade
cLin += Space(02)                                  // 169 a 170 -> 002 - DDD Telefone
cLin += Space(10)                                  // 171 a 180 -> 010 - Numero do Telefone
cLin += Space(10)                                  // 181 a 190 -> 010 - Ramal do Telefone
cLin += Space(60)                                  // 191 a 250 -> 060 - Nome do Contato
cLin += Space(04)                                  // 251 a 254 -> 004 - Codigo do Depto do Contato
cLin += Space(04)                                  // 255 a 258 -> 004 - Codigo do Cargo do Contato
cLin += Space(01)                                  // 259 a 259 -> 001 - Sexo do Contato
cLin += Space(06)                                  // 260 a 265 -> 006 - Data Aniversario do Contato
cLin += Space(60)                                  // 266 a 325 -> 060 - Email do Contato
cLin += Space(60)                                  // 326 a 385 -> 060 - Segundo Email do Contato
cLin += Space(60)                                  // 386 a 445 -> 060 - Email do Contato no Faturamento
cLin += Space(149)                                 // 446 a 594 -> 149 - Brancos

fGravaDbf( cOrdem, cLin )
aRegTp[1]++
aRegTp[6]++

Return

/*
##################################################################################
##Programa    # fProcTp2        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 2                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp2( cOrdem, aEmpresa )

Local cEnderec :=  Alltrim( ZVD->ZVD_TPEND ) + " " + Alltrim( ZVD->ZVD_ENDERE )
Local cCodCnpj := cCnpj
Local nPos
Local cLin

If !Empty(ZVD->ZVD_FILENT)
   If ( nPos := Ascan(aEmpresa,{|x| x[1]==ZVD->ZVD_FILENT}) ) > 0
      cCodCnpj := aEmpresa[nPos,3]
   EndIf
EndIf 

cLin := "2"                                        // 001 a 001 -> 001 - Tipo do Registro
cLin += cCodCnpj                                   // 002 - 015 -> 014 - CNPJ da Empresa Principal
cLin += StrZero(Val(ZVD->ZVD_CODIGO),4)            // 016 - 019 -> 004 - Identificador do Endereco de Entrega
cLin += ZVD->ZVD_TIPEND                            // 020 - 020 -> 001 - Tipo do Endereco
cLin += ZVD->ZVD_CEP                               // 021 - 028 -> 008 - CEP
cLin += PadR(cEnderec,60)                          // 029 - 088 -> 060 - Endereco
cLin += PadR(ZVD->ZVD_NUMERO,10)                   // 089 - 098 -> 010 - Numero
cLin += PadR(ZVD->ZVD_COMPL,40)                    // 099 - 138 -> 040 - Complemento
cLin += PadR(ZVD->ZVD_RESP1,60)                    // 139 - 198 -> 060 - Responsavel Pelo Recebimento
cLin += Space(396)                                 // 199 a 594 -> 396 - Brancos

fGravaDbf( cOrdem, cLin )
aRegTp[2]++
aRegTp[6]++

Return

/*
##################################################################################
##Programa    # fProcTp3        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 3                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp3( cOrdem, aEmpresa, nPos )

Local cMat     := "00000" + WZVB->(ZVB_FILIAL + ZVB_MAT)
Local cEnderec := ""
Local cNumEnd  := ""
Local cLin

If !Empty(SRA->RA_LOGRTP) .And. !Empty(SRA->RA_LOGRDSC) .And. !Empty(SRA->RA_LOGRNUM)
   cEnderec := Alltrim(SRA->RA_LOGRTP) + " " + Alltrim(SRA->RA_LOGRDSC)
   cNumEnd  := SRA->RA_LOGRNUM
Else
   cEnderec := Alltrim(SRA->RA_ENDEREC)
   cNumEnd  := SRA->RA_NUMENDE
EndIf

cLin := "3"                                           // 001 a 001 -> 001 - Tipo do Registro
cLin += aEmpresa[nPos,3]                              // 002 a 015 -> 014 - CNPJ da Empresa Principal
cLin += StrZero(Val(ZVD->ZVD_CODIGO),4)               // 016 a 019 -> 004 - Identificador do Endereco de Entrega
cLin += cMat                                          // 020 a 034 -> 015 - Matricula
cLin += "001"                                         // 035 a 037 -> 003 - Dias Trabalhados - Fixo 001
cLin += PadR(SRA->RA_NOME,40)                         // 038 a 077 -> 040 - Nome
cLin += PadR(CTT->CTT_DESC01,40)                      // 078 a 117 -> 040 - Departamento
cLin += PadR(SRJ->RJ_DESC,30)                         // 118 a 147 -> 030 - Funcao
cLin += U_fConvData( SRA->RA_NASC, "DDMMAA" )         // 148 a 153 -> 006 - Data Nascimento
cLin += SRA->RA_CEP                                   // 154 a 161 -> 008 - CEP
cLin += fEstCivil( SRA->RA_ESTCIVI )                  // 162 a 162 -> 001 - Estado Civil
cLin += PadR(SRA->RA_CIC,14)                          // 163 a 176 -> 011 - CPF
cLin += PadR(SRA->RA_RG,14)                           // 177 a 190 -> 014 - Numero do Documento - RG
cLin += U_fConvData( SRA->RA_DTRGEXP, "DDMMAAAA" )    // 191 a 198 -> 008 - Data Emissao do RG
cLin += SRA->RA_SEXO                                  // 199 a 199 -> 001 - Sexo
cLin += PadR(SRA->RA_MAE,40)                          // 200 a 239 -> 040 - Nome da Mae
cLin += PadR(SRA->RA_PAI,40)                          // 240 a 279 -> 040 - Nome do Pai
cLin += U_fConvData( SRA->RA_ADMISSA, "DDMMAAAA" )    // 280 a 287 -> 008 - Data Admissao
cLin += PadR(cEnderec,60)                             // 288 a 347 -> 060 - Endereco
cLin += cNumEnd                                       // 348 a 357 -> 010 - Numero do Endereco
cLin += PadR(SRA->RA_COMPLEM,40)                      // 358 a 397 -> 040 - Complemento do Endereco
cLin += PadR(SRA->RA_MUNICIP,60)                      // 398 a 457 -> 060 - Municipio
cLin += SRA->RA_ESTADO                                // 458 a 459 -> 002 - Estado
cLin += Space(02)                                     // 460 a 461 -> 002 - Digito do RG
cLin += Space(01)                                     // 462 a 462 -> 001 - Brancos
cLin += PadR(SRA->RA_RGORG,10)                        // 463 a 472 -> 010 - Orgao Expedidor RG
cLin += SRA->RA_RGUF                                  // 473 a 474 -> 002 - Estado Emissor RG
cLin += Space(15)                                     // 475 a 489 -> 015 - Carteira Nacional de Saude
cLin += Space(105)                                    // 490 a 594 -> 105 - Brancos

fGravaDbf( cOrdem, cLin )
aRegTp[3]++
aRegTp[6]++

Return

/*
##################################################################################
##Programa    # fProcTp5        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 5                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp5( cOrdem, aEmpresa, nPos )

Local cMat      := "00000" + WZVB->(ZVB_FILIAL + ZVB_MAT)
Local cValUnit  := StrZero((WZVB->ZVB_VLVALE*100),14)
Local cForEst   := "000000"
Local cCodItem  := ""
Local cDescItem := ""
Local cRedeRec  := ""
Local nQdeItens := 0
Local nPos2
Local cLin

cCodItem  := ZV7->ZV7_ITMFOR
cDescItem := ZV7->ZV7_DESC
cRedeRec  := If(cTipoPed == "VT",ZV7->ZV7_VBRECA,"")
nQdeItens := WZVB->ZVB_QDEVAL

If ( nPos2 := Ascan(aFornEst,{|x| x[1]==ZVD->ZVD_ESTADO}) ) > 0
   cForEst := aFornEst[nPos2,2]
EndIf

// Controle para Gerar o Arquivo Apenas para Confeccionar Cartoes
If lCarga
   cValUnit  := StrZero((0.01*100),14)   // Gerar 1 Centavo
   nQdeItens := 1
EndIf

cLin := "5"                                        // 001 a 001 -> 001 - Tipo do Registro
cLin += aEmpresa[nPos,3]                           // 002 a 015 -> 014 - CNPJ da Empresa Principal
cLin += cMat                                       // 016 a 030 -> 015 - Matricula
cLin += PadR(cCodItem,15)                          // 031 a 045 -> 015 - Codigo do Item
cLin += PadR(cDescItem,60)                         // 046 a 105 -> 060 - Nome do Item
cLin += StrZero(nQdeItens,14)                      // 106 a 119 -> 014 - Quantidade de Itens
cLin += cValUnit                                   // 120 a 133 -> 014 - Valor Unitario
cLin += "000001"                                   // 134 a 139 -> 006 - Quantidade de Folhas no Talao
cLin += Space(10)                                  // 140 a 149 -> 010 - Codigo do Bilhete Magnetico
cLin += "N"                                        // 150 a 150 -> 001 - Tipo do Fornecimento
cLin += cForEst                                    // 151 a 156 -> 006 - Codigo do Fornecedor
cLin += PadR(cRedeRec,20)                          // 157 a 176 -> 020 - Rede de Recargas
cLin += Space(14)                                  // 177 a 190 -> 014 - Brancos
cLin += "D"                                        // 191 a 191 -> 001 - Tipo do Valor (Branco=Mensal - D=Diario)
cLin += Space(403)                                 // 192 a 594 -> 403 - Brancos

fGravaDbf( cOrdem, cLin )
aRegTp[5]++
aRegTp[6]++

Return

/*
##################################################################################
##Programa    # fProcTp9        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Monta o Registro Tipo 9                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcTp9( cOrdem )

Local cLin

cLin := "9"                                     // 001 a 001 -> 001 - Tipo do Registro
cLin += StrZero(aRegTp[6]+1,6)                  // 002 a 007 -> 006 - Total de Registros do Arquivo
cLin += StrZero(aRegTp[1],6)                    // 008 a 013 -> 006 - Total de Registros Tipo 1
cLin += StrZero(aRegTp[2],6)                    // 014 a 019 -> 006 - Total de Registros Tipo 2
cLin += StrZero(aRegTp[3],6)                    // 020 a 025 -> 006 - Total de Registros Tipo 3
cLin += StrZero(aRegTp[4],6)                    // 026 a 031 -> 006 - Total de Registros Tipo 4
cLin += StrZero(aRegTp[5],6)                    // 032 a 037 -> 006 - Total de Registros Tipo 5
cLin += Space(557)                              // 038 a 594 -> 557 - Brancos

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fGravaTxt       |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Grava o Arquivo Texto                                           ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fGravaTxt( cLin )

If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
   If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
      Return
   Endif
Endif

Return

/*
##################################################################################
##Programa    # fArqTemp        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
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

Aadd(aCampos,{ "ASR_CHAVE"  , "C" , 0015 , 0 })
Aadd(aCampos,{ "ASR_TXT"    , "C" , 0594 , 0 })

cArqDbf := CriaTrab( aCampos, .T. )
dbUseArea( .T.,, cArqDbf, "WTMP", .F. )

cArqNtx := CriaTrab( Nil, .F. )
IndRegua( "WTMP", cArqNtx, "ASR_CHAVE", , , "Selecionando registros..." )

RESTAREA( aOld )

Return

/*
##################################################################################
##Programa    # fGravaDbf       |Autor  | Adilson Silva      |Data | 24/04/2024 ##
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
WTMP->ASR_CHAVE := cOrdem
WTMP->ASR_TXT   := cLin
MsUnlock()

RESTAREA( aOld )
 
Return

/*
##################################################################################
##Programa    # fEstCivil       |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Converte o Estado Civíl Conforme Layout                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fEstCivil( cEstCivil )

Local cRet := " "

If cEstCivil == "S"        ; cRet := "S"
ElseIf cEstCivil $ "CMV"   ; cRet := "C"
ElseIf cEstCivil $ "DQ"    ; cRet := "D"
EndIf

Return( cRet )

/*
##################################################################################
##Programa    # fMtaEmpresa     |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Busca os Dados da Empresa Processada                            ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaEmpresa( c_Filial, c_Cnpj, c_NomeEmp, aEmpr )

Local aOldAtu := GETAREA()
Local aOldSm0 := SM0->(GETAREA())

dbSelectArea( "SM0" )
dbSetOrder( 1 )
dbGoTop()

Do While !Eof()
   If Alltrim(SM0->(M0_CODIGO + M0_CODFIL)) == c_Filial
      c_Cnpj    := SM0->M0_CGC
      c_NomeEmp := SM0->M0_NOMECOM
   EndIf
   If SM0->M0_CODIGO == cEmpAnt
      Aadd(aEmpr,{Alltrim(SM0->M0_CODFIL),      ;   // 01 - Codigo da Filial
                  SM0->M0_NOMECOM,              ;   // 02 - Nome Completo da Empresa
                  SM0->M0_CGC,                  ;   // 03 - CNPJ
                  SM0->M0_NOME,                 ;   // 04 - Nome Reduzido
                  SM0->M0_INSC,                 ;   // 05 - Inscricao Estadual
                  SM0->M0_INSCM}                )   // 06 - Inscricao Municipal
   EndIf
   dbSkip()
EndDo

RESTAREA( aOldSm0 )
RESTAREA( aOldAtu )

Return

/*
##################################################################################
##Programa    # fMtaFornEst     |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Busca os Fornecedores Conforme Estado                           ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaFornEst()

Aadd( aFornEst,{ "SP" , "000001" , "Sao Paulo"      } )
Aadd( aFornEst,{ "RJ" , "000004" , "Rio de Janeiro" } )
Aadd( aFornEst,{ "GO" , "000006" , "Goiania"        } )
Aadd( aFornEst,{ "ES" , "000007" , "Vitoria"        } )
Aadd( aFornEst,{ "PR" , "000008" , "Curitiba"       } )
Aadd( aFornEst,{ "RS" , "000009" , "Porto Alegre"   } )
Aadd( aFornEst,{ "DF" , "000011" , "Brasilia"       } )
Aadd( aFornEst,{ "BA" , "000012" , "Salvador"       } )
Aadd( aFornEst,{ "PE" , "000013" , "Recife"         } )
Aadd( aFornEst,{ "RN" , "000018" , "Natal"          } )
Aadd( aFornEst,{ "MG" , "000019" , "Minas Gerais"   } )
Aadd( aFornEst,{ "CE" , "000020" , "Fortaleza"      } )
Aadd( aFornEst,{ "MS" , "000021" , "Campo Grande"   } )
Aadd( aFornEst,{ "MT" , "000022" , "Cuiaba"         } )
Aadd( aFornEst,{ "SC" , "000023" , "Florianopolis"  } )
Aadd( aFornEst,{ "MA" , "000024" , "Sao Luis"       } )
Aadd( aFornEst,{ "AM" , "000025" , "Manaus"         } )
Aadd( aFornEst,{ "PA" , "000026" , "Belem"          } )
Aadd( aFornEst,{ "TO" , "000027" , "Palmas"         } )
Aadd( aFornEst,{ "PB" , "000028" , "Joao Pessoa"    } )
Aadd( aFornEst,{ "AL" , "000029" , "Maceio"         } )
Aadd( aFornEst,{ "SE" , "000030" , "Aracaju"        } )
Aadd( aFornEst,{ "PI" , "000031" , "Teresina"       } )
Aadd( aFornEst,{ "RO" , "000032" , "Porto Velho"    } )
Aadd( aFornEst,{ "RR" , "000033" , "Boa Vista"      } )
Aadd( aFornEst,{ "AC" , "000034" , "Rio Branco"     } )
Aadd( aFornEst,{ "AP" , "000035" , "Macapa"         } )

Return

/*
##################################################################################
##Programa    # fMtaQuery       |Autor  | Adilson Silva      |Data | 24/04/2024 ##
##################################################################################
##Desc.       # Monta a Query Principal da Rotina                               ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaQuery( dDtRef )

Local lEntrFil := NG_ENTRFIL
Local cQuery   := ""

If lEntrFil
   cQuery := " SELECT ZVB.ZVB_FILIAL," + cEol
   cQuery += "        ZVB.ZVB_MAT," + cEol
   cQuery += "        ZVB.ZVB_CODIGO," + cEol
   cQuery += "        ZVB.ZVB_TIPO," + cEol
   cQuery += "        ZVB.ZVB_DIACAL," + cEol
   cQuery += "        0 AS ZVB_QDEDIA," + cEol
   cQuery += "        0 AS ZVB_QDEVAL," + cEol
   cQuery += "        ZVB.ZVB_VLVALE," + cEol
   cQuery += "        ZVB.ZVB_TTVALE," + cEol
   cQuery += "        0 AS ZVB_VLDIFE," + cEol
   cQuery += "        ZV7.ZV7_DESC AS ZVB_DESC," + cEol
   cQuery += "        ZV7.ZV7_FORN AS ZVB_FORN," + cEol
   cQuery += "        SRA.RA_CC AS ZVB_CC," + cEol
   cQuery += "        CTT." + cEntrCtt + " AS ZVB_LOCENT," + cEol
   cQuery += "        SRA." + cEntrSra + " AS ZVB_LOCSRA," + cEol
   cQuery += "        ZVB.R_E_C_N_O_ AS ZVB_RECNO" + cEol
   cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_CUSTO = SRA.RA_CC" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_TIPO = ZV7.ZV7_TIPO AND ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
   cQuery += " WHERE  ZVB.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZV7.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.RA_FILIAL  BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
   cQuery += "    AND ZVB.ZVB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_DATARQ = '" + cPeriodo + "'" + cEol
   cQuery += "    AND ZVB.ZVB_STATUS = '1'" + cEol
   cQuery += "    AND ZVB.ZVB_TTVALE > 0" + cEol
   cQuery += "    AND SRA.RA_SITFOLH <> 'D'" + cEol
   cQuery += "    AND ZV7.ZV7_FORN = '" + cCodForn + "'" + cEol
   cQuery += "    AND ZVB.ZVB_TIPO = '" + cGerBen + "'"        // 1=Vale Refeicao - 2=Vale Alimentacao + cEol
   cQuery += "    AND ZVB.ZVB_PERIOD = '" + cPerCalc + "'" + cEol
   If lReproc
      cQuery += " AND ZVB.ZVB_PEDIDO IN ('1','5')" + cEol      // 1=Pedido Compra - 2=Pagto Folha - 3=Pagto Adto - 4=Gerar CNAB - 5=Pedido Efetuado - 6=CNAB Gerado
   Else
      cQuery += " AND ZVB.ZVB_PEDIDO = '1'" + cEol
   EndIf
Else
   cQuery := " SELECT ZVB.ZVB_FILIAL," + cEol
   cQuery += "        ZVB.ZVB_MAT," + cEol
   cQuery += "        ZVB.ZVB_CODIGO," + cEol
   cQuery += "        ZVB.ZVB_TIPO," + cEol
   cQuery += "        ZVB.ZVB_DIACAL," + cEol
   cQuery += "        0 AS ZVB_QDEDIA," + cEol
   cQuery += "        0 AS ZVB_QDEVAL," + cEol
   cQuery += "        ZVB.ZVB_VLVALE," + cEol
   cQuery += "        ZVB.ZVB_TTVALE," + cEol
   cQuery += "        0 AS ZVB_VLDIFE," + cEol
   cQuery += "        ZV7.ZV7_DESC AS ZVB_DESC," + cEol
   cQuery += "        ZV7.ZV7_FORN AS ZVB_FORN," + cEol
   cQuery += "        SRA.RA_CC AS ZVB_CC," + cEol
   cQuery += "        CTT." + cEntrCtt + " AS ZVB_LOCENT," + cEol
   cQuery += "        SRA." + cEntrSra + " AS ZVB_LOCSRA," + cEol
   cQuery += "        ZVB.R_E_C_N_O_ AS ZVB_RECNO" + cEol
   cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_CUSTO = SRA.RA_CC" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_TIPO = ZV7.ZV7_TIPO AND ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
   cQuery += " WHERE  ZVB.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZV7.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.RA_FILIAL  BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
   cQuery += "    AND ZVB.ZVB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_DATARQ = '" + cPeriodo + "'" + cEol
   cQuery += "    AND ZVB.ZVB_STATUS = '1'" + cEol
   cQuery += "    AND ZVB.ZVB_TTVALE > 0" + cEol
   cQuery += "    AND SRA.RA_SITFOLH <> 'D'" + cEol
   cQuery += "    AND SRA." + cEntrSra + " = '" + ZVD->ZVD_CODIGO + "'" + cEol
   cQuery += "    AND ZV7.ZV7_FORN = '" + cCodForn + "'" + cEol
   cQuery += "    AND ZVB.ZVB_TIPO = '" + cGerBen + "'" + cEol        // 1=Vale Refeicao - 2=Vale Alimentacao
   cQuery += "    AND ZVB.ZVB_PERIOD = '" + cPerCalc + "'" + cEol
   If lReproc
      cQuery += " AND ZVB.ZVB_PEDIDO IN ('1','5')" + cEol      // 1=Pedido Compra - 2=Pagto Folha - 3=Pagto Adto - 4=Gerar CNAB - 5=Pedido Efetuado - 6=CNAB Gerado
   Else
      cQuery += " AND ZVB.ZVB_PEDIDO = '1'" + cEol
   EndIf

   cQuery += " UNION" + cEol
   
   cQuery += " SELECT ZVB.ZVB_FILIAL," + cEol
   cQuery += "        ZVB.ZVB_MAT," + cEol
   cQuery += "        ZVB.ZVB_CODIGO," + cEol
   cQuery += "        ZVB.ZVB_TIPO," + cEol
   cQuery += "        ZVB.ZVB_DIACAL," + cEol
   cQuery += "        0 AS ZVB_QDEDIA," + cEol
   cQuery += "        0 AS ZVB_QDEVAL," + cEol
   cQuery += "        ZVB.ZVB_VLVALE," + cEol
   cQuery += "        ZVB.ZVB_TTVALE," + cEol
   cQuery += "        0 AS ZVB_VLDIFE," + cEol
   cQuery += "        ZV7.ZV7_DESC AS ZVB_DESC," + cEol
   cQuery += "        ZV7.ZV7_FORN AS ZVB_FORN," + cEol
   cQuery += "        SRA.RA_CC AS ZVB_CC," + cEol
   cQuery += "        CTT." + cEntrCtt + " AS ZVB_LOCENT," + cEol
   cQuery += "        SRA." + cEntrSra + " AS ZVB_LOCSRA," + cEol
   cQuery += "        ZVB.R_E_C_N_O_ AS ZVB_RECNO" + cEol
   cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_CUSTO = SRA.RA_CC" + cEol
   cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_TIPO = ZV7.ZV7_TIPO AND ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
   cQuery += " WHERE  ZVB.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND ZV7.D_E_L_E_T_ <> '*'" + cEol
   cQuery += "    AND SRA.RA_FILIAL  BETWEEN '" + cFilDe  + "' AND '" + cFilAte  + "'" + cEol
   cQuery += "    AND ZVB.ZVB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
   cQuery += "    AND ZVB.ZVB_DATARQ = '" + cPeriodo + "'" + cEol
   cQuery += "    AND ZVB.ZVB_STATUS = '1'" + cEol
   cQuery += "    AND ZVB.ZVB_TTVALE > 0" + cEol
   cQuery += "    AND SRA.RA_SITFOLH <> 'D'" + cEol
   cQuery += "    AND SRA." + cEntrSra + " = '   ' " + cEol
   cQuery += "    AND CTT." + cEntrCtt + " = '" + ZVD->ZVD_CODIGO + "'" + cEol
   cQuery += "    AND ZV7.ZV7_FORN = '" + cCodForn + "'" + cEol
   cQuery += "    AND ZVB.ZVB_TIPO = '" + cGerBen + "'" + cEol        // 1=Vale Refeicao - 2=Vale Alimentacao
   cQuery += "    AND ZVB.ZVB_PERIOD = '" + cPerCalc + "'" + cEol
   If lReproc
      cQuery += " AND ZVB.ZVB_PEDIDO IN ('1','5')" + cEol      // 1=Pedido Compra - 2=Pagto Folha - 3=Pagto Adto - 4=Gerar CNAB - 5=Pedido Efetuado - 6=CNAB Gerado
   Else
      cQuery += " AND ZVB.ZVB_PEDIDO = '1'" + cEol
   EndIf
EndIf
cQuery += " ORDER BY 1, 2, 3" + cEol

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
##Programa    # fAsrPerg        |Autor  | Adilson Silva      |Data | 24/04/2024 ##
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
U_fUPath( "BGPP07" , 08, 2, 00, .T. )

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{ cPerg,'01','Data Referencia ?            ','','','mv_ch1','D',08,0,0,'G','NaoVazio    ','mv_par01','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'02','Filial De ?                  ','','','mv_ch2','C',Fi,0,0,'G','            ','mv_par02','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
aAdd(aRegs,{ cPerg,'03','Filial Ate ?                 ','','','mv_ch3','C',Fi,0,0,'G','NaoVazio    ','mv_par03','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
aAdd(aRegs,{ cPerg,'04','Matricula De ?               ','','','mv_ch4','C',06,0,0,'G','            ','mv_par04','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
aAdd(aRegs,{ cPerg,'05','Matricula Ate ?              ','','','mv_ch5','C',06,0,0,'G','NaoVazio    ','mv_par05','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
aAdd(aRegs,{ cPerg,'06','Centro Custo De ?            ','','','mv_ch6','C',09,0,0,'G','            ','mv_par06','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
aAdd(aRegs,{ cPerg,'07','Centro Custo Ate ?           ','','','mv_ch7','C',09,0,0,'G','NaoVazio    ','mv_par07','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
aAdd(aRegs,{ cPerg,'08','Beneficio a Gerar ?          ','','','mv_ch8','N',01,0,0,'C','            ','mv_par08','Vale Refeicao    ','','','','','Vale Alimentacao ','','','','','Vale Transporte '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'09','Periodo a Processar ?        ','','','mv_ch9','C',01,0,0,'G','U_fBnfPer(1)','mv_par09','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'10','Local Geracao do Arquivo  ?  ','','','mv_cha','C',40,0,0,'G','NaoVazio    ','mv_par10','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'BGPP07','' })
aAdd(aRegs,{ cPerg,'11','Reprocessa Reg Ja Gerados ?  ','','','mv_chb','N',01,0,0,'C','            ','mv_par11','Sim              ','','','','','Nao              ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'12','Data Entrega do Pedido ?     ','','','mv_chc','D',08,0,0,'G','NaoVazio    ','mv_par12','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'13','Carga Apenas p/Gerar Cartao ?','','','mv_chd','N',01,0,0,'C','            ','mv_par13','Nao              ','','','','','Sim              ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })

U_fValidPerg(aRegs,cPerg)

Return   

#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE         cEol     Chr(13)+Chr(10)

/*
##################################################################################
##Programa    # BNGPEM71        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Geração do Arquivo Texto Para Compra dos Benefícios Sodexo      ##
##            # Pass                                                            ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEM71()

Local bProcesso := {|oSelf| fProcessa( oSelf )}

Private cCadastro  := "Pedidos Sodexo Pass"
Private cPerg      := "BNGPEM71"
Private cStartPath := GetSrvProfString("StartPath","")
Private cDescricao

fAsrPerg()
Pergunte(cPerg,.F.)

cDescricao := "Esta rotina irá gerar o arquivo texto para compra dos benefícios da Sodexo Pass."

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

Local cLocArq    := ""
Local cArqTxt    := ""
Local cOrdem     := ""
Local nSequenc   := 0
Local nContad    := 0
Local cChave     := ""
Local cNomeBnf   := ""
Local nDiasVale  := 0
Local nQdeDia    := 0
Local nTotVale   := 0
Local cLin

Private cRepPedid := ""
Private nTotReg   := 0
Private cCodForn  := "001"
Private cFornec   := ""
Private cTipoPed  := ""
Private cEntrCtt  := "@@"
Private cEntrSra  := "@@"
Private cNumPed   := ""
Private cPeriodo  := ""

Private dDtRef, dDtEntr
Private cFilDe, cFilAte
Private cMatDe, cMatAte
Private cCcDe, cCcAte
Private cPerCalc

Private nHdl

Pergunte(cPerg,.F.)
 dDtRef    := mv_par01
 cFilDe    := mv_par02
 cFilAte   := mv_par03
 cMatDe    := mv_par04
 cMatAte   := mv_par05
 cCcDe     := mv_par06
 cCcAte    := mv_par07
 cPerCalc  := mv_par08
 cLocArq   := Alltrim( mv_par09 )
 cRepPedid := mv_par10
 dDtEntr   := mv_par11
 cTipoPed  := Str(mv_par12,1)      // 1=Vale Transporte;2=Vale Combustivel;3=Vale Refeicao;4=Vale Alimentacao
 
cPeriodo := MesAno( dDtRef )
cNomeBnf := If(mv_par12==1,"VT",If(mv_par12==2,"VC",If(mv_par11==3,"VR","VA")))

// Janela p/ Confirmacao da opcao Regrava
If !Empty(cRepPedid)
   If Aviso( "ATENCAO", OemToAnsi( "O sistema irá reprocessar o pedido definido nas perguntas!" ),{"Sair","Continuar"}) == 1
      Return
   EndIf
EndIf

CTT->(dbSetOrder( 1 ))     // CTT_FILIAL+CTT_CUSTO
SRA->(dbSetOrder( 1 ))     // RA_FILIAL+RA_MAT
SRJ->(dbSetOrder( 1 ))     // RJ_FILIAL+RJ_FUNCAO
ZV9->(dbSetOrder( 1 ))     // ZV9_FILIAL+ZV9_CODIGO
ZVB->(dbSetOrder( 1 ))     // ZVB_FILIAL+ZVB_MAT+ZVB_DATARQ+ZVB_PERIOD+ZVB_TIPO+ZVB_CODIGO
ZVC->(dbSetOrder( 1 ))     // ZVC_FILIAL+ZVC_MAT+ZVC_DATARQ+ZVC_PERIOD+ZVC_TIPO+ZVC_CODIGO
ZVD->(dbSetOrder( 1 ))     // ZVD_FILIAL+ZVD_CODIGO

// Carrega a Parametrização dos Benefícios (SX6)
U_fDetParametros()

// Valida os Locais de Entrega
If !U_fLocEntrega( @cEntrSra, @cEntrCtt )
   Aviso("ATENCAO","Locais de entrega não configurados! Entre em contato com o suporte!",{"Sair"})
   Return
EndIf

// Busca o Fornecedor
If !(ZV9->(dbSeek( xFilial("ZV9") + cCodForn )))
   Aviso("ATENCAO","Fornecedor da Sodexo Pass nao cadastrado",{"Sair"})
   Return
EndIf
If Empty( ZV9->ZV9_CODVT )
   Aviso("ATENCAO","Contrato não cadastrado para este fornecedor!",{"Sair"})
   Return
EndIf
cFornec := Alltrim( ZV9->ZV9_CODVT )

// Cria Arquivo Texto
cLocArq := cLocArq + If(Right(cLocArq,1) # "\","\","")
cArqTxt := cLocArq + "SDXV4_" + StrZero(Val(cFornec),8) + "_" + cNomeBnf + "_" + cPeriodo + ".TXT"
If File( cArqTxt )
   If Aviso("ATENCAO","O Arquivo " + cArqTxt + " Já Existe. Deseja Sobrepor?",{"Não","Sim"}) == 1
      Return
   EndIf
EndIf

nHdl := fCreate( cArqTxt )
If nHdl == -1
   MsgAlert("O arquivo de nome "+cArqTxt+" não pode ser criado! Verifique os parâmetros.","Atenção!")
   Return
EndIf

// Cria Arquivo Dbf Temporario
fArqTemp()

// Determina o Número do Pedido
cNumPed := cRepPedid
If Empty(cNumPed)
   cNumPed := U_fDetPedido(cPeriodo,cCodForn)
EndIf

// Processa Registro Tipo "0"
cOrdem := Replicate("0",10)
fProcTp0( cOrdem )

dbSelectArea( "ZVD" )
dbSetOrder( 1 )
dbGoTop()
oSelf:SetRegua1( RecCount() )

Do While !Eof()
   oSelf:IncRegua1( ZVD->(ZVD_CODIGO + " - " + ZVD_ENDERE) )

   // Monta a Query Principal 
   MsAguarde( {|| fMtaQuery( dDtRef )}, "Processando...", "Selecionado Registros do Local de Entrega " + ZVD->ZVD_CODIGO )
   
   dbSelectArea( "WZVB" )
   dbGoTop()
   Count To nTotReg
   dbGoTop()
   oSelf:SetRegua2( nTotReg )

   If nTotReg > 0
      // Processa Registro Tipo "3"      // Locais de Entrega
      cOrdem := "00001" + ZVD->ZVD_CODIGO + "00"
      fProcTp3( cOrdem )
   EndIf

   Do While !Eof()
      nContad := 0
      cLin    := ""
      Do While !Eof() .And. nContad < 5
         ZVB->(dbGoTo( WZVB->ZVB_RECNO ))
         SRA->(dbSeek( WZVB->(ZVB_FILIAL + ZVB_MAT) ))
         SRJ->(dbSeek( xFilial("SRJ") + SRA->RA_CODFUNC ))
         CTT->(dbSeek( xFilial("CTT") + SRA->RA_CC ))
         oSelf:IncRegua2( "Processando Local: " + ZVD->ZVD_CODIGO + " ( Funcionario: " + WZVB->(ZVB_FILIAL + " - " + ZVB_MAT + " )") )

         // Verifica os Pedidos Já Realizados
         U_fChkPedido(SRA->RA_FILIAL, SRA->RA_MAT, cPeriodo, cPerCalc, @nDiasVale, @nQdeDia, @nTotVale, cNumPed, cTipoPed)

         cOrdem := "001" + ZVD->ZVD_CODIGO + "1100"
         If nTotVale > 0
            nContad++
            fProcTp4( cOrdem, nContad, @cLin, .T., nDiasVale, nQdeDia, nTotVale )
         EndIf

         dbSelectArea( "WZVB" )
         cChave := WZVB->(ZVB_FILIAL + ZVB_MAT)
         dbSkip()
         If cChave <> WZVB->(ZVB_FILIAL + ZVB_MAT)
            If nContad > 0
               Do While nContad < 5
                  nContad++
                  fProcTp4( cOrdem, nContad, @cLin, .F., 0, 0, 0 )
               EndDo
            EndIf
         EndIf
      EndDo
   EndDo
   WZVB->(dbCloseArea())

   dbSelectArea( "ZVD" )

   dbSkip()
EndDo

// Processa Registro Tipo "9"
cOrdem := "9999999999"
fProcTp9( cOrdem )

dbSelectArea( "WTMP" )
dbGoTop()
ProcRegua( RecCount() )
nSequenc := 0
Do While !Eof()
   IncProc( "Gravando Arquivo Texto..." )

   nSequenc++

   If Left(WTMP->ASR_TXT,1) == "4"
      cLin := WTMP->ASR_TXT + cEol
   Else
      cLin := Left(WTMP->ASR_TXT,629) + cEol
   EndIf

   fGravaTxt( cLin )

   dbSkip()
EndDo
WTMP->(dbCloseArea())

fClose( nHdl )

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

 Local cLin

cLin := "0"                                                 // 001 - 001 -> 001 - Tipo do Registro
cLin += StrZero(Val(cFornec),8)                             // 002 - 009 -> 008 - Codigo do Cliente
cLin += PadR(SM0->M0_NOMECOM,40)                            // 010 - 049 -> 040 - Razao Social da Empresa Principal
cLin += "000000"                                            // 050 - 055 -> 006 - Numero Pedido Cliente (Opcional)
cLin += StrZero(Month(dDtRef),2)+StrZero(Year(dDtRef),4)    // 056 - 061 -> 006 - Referencia MMAAAA
cLin += "005"                                               // 062 - 064 -> 003 - Administradora
cLin += "001"                                               // 065 - 067 -> 003 - Tipo do Pedido
cLin += Space( 01 )                                         // 068 - 068 -> 001 - Brancos
cLin += GravaData( dDataBase,.F.,5 )                        // 069 - 076 -> 008 - Data Geracao do Arquivo
cLin += GravaData( dDtEntr,.F.,5 )                          // 077 - 084 -> 008 - Data Entrega do Pedido
cLin += GravaData( dDtEntr,.F.,5 )                          // 085 - 092 -> 008 - Data Credito no Cartao
cLin += "000000"                                            // 093 - 098 -> 006 - Sequencial do Arquivo (Opcional)
cLin += "00"                                                // 099 - 100 -> 002 - Versao do Arquivo (Opcional)
cLin += Space(529)                                          // 101 - 629 -> 529 - Brancos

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
Static Function fProcTp3( cOrdem )

Local cLin

cLin := "3"                                           // 001 a 001 -> 001 - Tipo do Registro
cLin += Space( 06 )                                   // 002 a 007 -> 006 - Brancos
cLin += PadR(ZVD->ZVD_CODDEP,18)                      // 008 a 025 -> 018 - Codigo Depto Responsavel
cLin += Space( 12 )                                   // 026 a 037 -> 012 - Brancos
cLin += PadR(ZVD->ZVD_DEPTO1,35)                      // 038 a 072 -> 035 - Descricao Depto Responsavel
cLin += Space( 05 )                                   // 073 a 077 -> 005 - Brancos
cLin += PadR(ZVD->ZVD_RESP1,20)                       // 078 a 097 -> 020 - Nome Responsavel Depto
cLin += Space( 14 )                                   // 098 a 111 -> 014 - Brancos
cLin += ZVD->ZVD_TPEND                                // 112 a 117 -> 006 - Tipo Logradouro
cLin += PadR(ZVD->ZVD_ENDERE,40)                      // 118 a 157 -> 040 - Endereco
cLin += PadR(ZVD->ZVD_NUMERO,8)                       // 158 a 165 -> 008 - Numero
cLin += PadR(ZVD->ZVD_COMPL,20)                       // 166 a 185 -> 020 - Complemento
cLin += PadR(ZVD->ZVD_BAIRRO,15)                      // 186 a 200 -> 015 - Bairro
cLin += Space( 05 )                                   // 201 a 205 -> 005 - Brancos
cLin += PadR(ZVD->ZVD_CIDADE,20)                      // 206 a 225 -> 020 - Cidade
cLin += Space( 10 )                                   // 226 a 235 -> 010 - Brancos
cLin += ZVD->ZVD_ESTADO                               // 236 a 237 -> 002 - Estado
cLin += ZVD->ZVD_CEP                                  // 238 a 245 -> 008 - Cep
cLin += Space( 384 )                                  // 246 a 629 -> 384 - Brancos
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
Static Function fProcTp4( cOrdem, nContad, cLinha, lGera, nDiasVale, nQdeDia, nTotVale )

Local cMat      := ""
Local cDiasVale := ""
Local cQdeDia   := ""
Local cTotVale  := ""
Local cLin      := ""

// Determina os Valores Para Gerar no Arquivo de Compra
cMat      := WZVB->ZVB_FILIAL + WZVB->ZVB_MAT
cDiasVale := StrZero(nDiasVale,3)
cQdeDia   := StrZero(nQdeDia,4)
cTotVale  := StrZero(nTotVale*100,12)

If nContad == 1
   cLin += "4"                                        // 001 a 001 -> 001 - Tipo do Registro
   cLin += Space( 36 )                                // 002 a 037 -> 036 - Brancos
   cLin += cMat                                       // 038 a 047 -> 010 - Matricula
   cLin += PadR(SRA->RA_NOME,40)                      // 048 a 087 -> 040 - Nome
   cLin += Space( 01 )                                // 088 a 088 -> 001 - Brancos
   cLin += GravaData( SRA->RA_NASC,.F.,5 )            // 089 a 096 -> 008 - Data Nascimento
   cLin += SRA->RA_CIC                                // 097 a 107 -> 011 - CPF
   cLin += SRA->RA_SEXO                               // 108 a 108 -> 001 - Sexo
   cLin += WZVB->ZVB_PRODUT                           // 109 a 111 -> 003 - Codigo do Produto
   cLin += WZVB->ZVB_FORMA                            // 112 a 114 -> 003 - Codigo da Forma
   If cTipoPed == "4"      // "VA"    
      cLin += "00001"                                 // 115 a 119 -> 005 - Quantidade de Taloes
      cLin += "01"                                    // 120 a 121 -> 002 - Quantidade Cheques por Talao
      cLin += cTotVale                                // 122 a 133 -> 012 - Valor Facial / Credito
      cLin += Space(14)                               // 134 a 147 -> 014 - Brancos
   ElseIf cTipoPed == "3"  // "VR"    
      cLin += Space(05)                               // 115 a 119 -> 005 - Quantidade de Taloes
      cLin += Space(02)                               // 120 a 121 -> 002 - Quantidade Cheques por Talao
      cLin += cTotVale                                // 122 a 133 -> 012 - Valor Facial / Credito
      cLin += Space(14)                               // 134 a 147 -> 014 - Brancos
   ElseIf cTipoPed == "1"  // "VT" 
      cLin += Space(05)                               // 115 a 119 -> 005 - Quantidade de Taloes
      cLin += Space(02)                               // 120 a 121 -> 002 - Quantidade Cheques por Talao
      cLin += Space(12)                               // 122 a 133 -> 012 - Valor Facial / Credito
      cLin += Space(14)                               // 134 a 147 -> 014 - Brancos
   EndIf
   cLin += Space( 24 )                                // 148 a 171 -> 024 - Nome do Colaborador para o Cartao
   cLin += Space( 70 )                                // 172 a 241 -> 070 - Brancos
   cLin += PadR(SRA->RA_RG,12)                        // 242 a 253 -> 012 - RG + Digito
   cLin += SRA->RA_RGUF                               // 254 a 255 -> 002 - Estado RG
   cLin += GravaData( SRA->RA_DTRGEXP,.F.,5 )         // 256 a 263 -> 008 - Data Emissao do RG
   cLin += SRA->RA_RGEXP                              // 264 a 269 -> 006 - Orgao Emissor do RG
   cLin += Space( 14 )                                // 270 a 283 -> 014 - Brancos
   cLin += Space( 06 )                                // 284 a 289 -> 006 - Tipo Logradouro
   cLin += PadR(SRA->RA_ENDEREC,40)                   // 290 a 329 -> 040 - Endereco
   cLin += "0000000"                                  // 330 a 336 -> 007 - Numero
   cLin += PadR(SRA->RA_COMPLEM,20)                   // 337 a 356 -> 020 - Complemento
   cLin += PadR(SRA->RA_BAIRRO,15)                    // 357 a 371 -> 015 - Bairro
   cLin += Space( 05 )                                // 372 a 376 -> 005 - Brancos
   cLin += PadR(SRA->RA_MUNICIP,20)                   // 377 a 396 -> 020 - Cidade
   cLin += Space( 10 )                                // 397 a 406 -> 010 - Brancos
   cLin += SRA->RA_ESTADO                             // 407 a 408 -> 002 - Estado
   cLin += SRA->RA_CEP                                // 409 a 416 -> 008 - CEP
   cLin += PadR(SRA->RA_MAE,40)                       // 417 a 456 -> 040 - Nome da Mae
   cLin += fEstCivil( SRA->RA_ESTCIVI )               // 457 a 457 -> 001 - Estado Civil
   cLin += PadR(SRA->RA_EMAIL,50)                     // 458 a 507 -> 050 - Email
   cLin += "    "                                     // 508 a 511 -> 004 - DDD
   cLin += "        "                                 // 512 a 519 -> 008 - Numero do Telefone
   cLin += PadR(SRJ->RJ_DESC,40)                      // 520 a 559 -> 040 - Descricao da Funcao
   cLin += Space( 16 )                                // 560 a 575 -> 016 - Codigo do SIC - Apenas Curitiba
   cLin += Space( 128 )                               // 576 a 703 -> 128 - Brancos
   // Itens para Utilizacao no Vale Transporte
   // Linha 1
   If cTipoPed == "1"   // VT    
      cLin += cDiasVale                               // 704 a 706 -> 003 - Quantidade de Dias do VT
      cLin += StrZero(Val(WZVB->ZVB_OPERAD),4)        // 707 a 710 -> 004 - Codigo da Operadora
      cLin += StrZero(Val(WZVB->ZVB_LINHA),5)         // 711 a 715 -> 005 - Codigo da Linha
      cLin += cQdeDia                                 // 716 a 719 -> 004 - Quantidade de Passes por Dia
      cLin += StrZero(Int(WZVB->ZVB_VLVALE*100),11)   // 720 a 730 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 731 a 746 -> 016 - Numero do Cartao
   Else
      cLin += Space( 03 )                             // 704 a 706 -> 003 - Quantidade de Dias do VT
      cLin += Space( 04 )                             // 707 a 710 -> 004 - Codigo da Operadora
      cLin += Space( 05 )                             // 711 a 715 -> 005 - Codigo da Linha
      cLin += Space( 04 )                             // 716 a 719 -> 004 - Quantidade de Passes por Dia
      cLin += Space( 11 )                             // 720 a 730 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 731 a 746 -> 016 - Numero do Cartao
   EndIf
   cLinha += cLin
ElseIf nContad == 2
   // Linha 2
   If lGera
      cLin += StrZero(Val(WZVB->ZVB_OPERAD),4)        // 747 a 750 -> 004 - Codigo da Operadora
      cLin += StrZero(Val(WZVB->ZVB_LINHA),5)         // 751 a 755 -> 005 - Codigo da Linha
      cLin += cQdeDia                                 // 756 a 759 -> 004 - Quantidade de Passes por Dia
      cLin += StrZero(Int(WZVB->ZVB_VLVALE*100),11)   // 760 a 770 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 771 a 786 -> 016 - Numero do Cartao
   Else
      cLin += Space( 04 )                             // 747 a 750 -> 004 - Codigo da Operadora
      cLin += Space( 05 )                             // 751 a 755 -> 005 - Codigo da Linha
      cLin += Space( 04 )                             // 756 a 759 -> 004 - Quantidade de Passes por Dia
      cLin += Space( 11 )                             // 760 a 770 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 771 a 786 -> 016 - Numero do Cartao
   EndIf
   cLinha += cLin
ElseIf nContad == 3
   // Linha 3
   If lGera
      cLin += StrZero(Val(WZVB->ZVB_OPERAD),4)        // 787 a 790 -> 004 - Codigo da Operadora
      cLin += StrZero(Val(WZVB->ZVB_LINHA),5)         // 791 a 795 -> 005 - Codigo da Linha
      cLin += cQdeDia                                 // 796 a 799 -> 004 - Quantidade de Passes por Dia
      cLin += StrZero(Int(WZVB->ZVB_VLVALE*100),11)   // 800 a 810 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 811 a 826 -> 016 - Numero do Cartao
   Else
      cLin += Space( 04 )                             // 787 a 790 -> 004 - Codigo da Operadora
      cLin += Space( 05 )                             // 791 a 795 -> 005 - Codigo da Linha
      cLin += Space( 04 )                             // 796 a 799 -> 004 - Quantidade de Passes por Dia
      cLin += Space( 11 )                             // 800 a 810 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 811 a 826 -> 016 - Numero do Cartao
   EndIf
   cLinha += cLin
ElseIf nContad == 4
   // Linha 4
   If lGera
      cLin += StrZero(Val(WZVB->ZVB_OPERAD),4)        // 827 a 830 -> 004 - Codigo da Operadora
      cLin += StrZero(Val(WZVB->ZVB_LINHA),5)         // 831 a 835 -> 005 - Codigo da Linha
      cLin += cQdeDia                                 // 836 a 839 -> 004 - Quantidade de Passes por Dia
      cLin += StrZero(Int(WZVB->ZVB_VLVALE*100),11)   // 840 a 850 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 851 a 866 -> 016 - Numero do Cartao
   Else
      cLin += Space( 04 )                             // 827 a 830 -> 004 - Codigo da Operadora
      cLin += Space( 05 )                             // 831 a 835 -> 005 - Codigo da Linha
      cLin += Space( 04 )                             // 836 a 839 -> 004 - Quantidade de Passes por Dia
      cLin += Space( 11 )                             // 840 a 850 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 851 a 866 -> 016 - Numero do Cartao
   EndIf
   cLinha += cLin
ElseIf nContad == 5
   // Linha 5
   If lGera
      cLin += StrZero(Val(WZVB->ZVB_OPERAD),4)        // 867 a 870 -> 004 - Codigo da Operadora
      cLin += StrZero(Val(WZVB->ZVB_LINHA),5)         // 871 a 875 -> 005 - Codigo da Linha
      cLin += cQdeDia                                 // 876 a 879 -> 004 - Quantidade de Passes por Dia
      cLin += StrZero(Int(WZVB->ZVB_VLVALE*100),11)   // 880 a 890 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 891 a 906 -> 016 - Numero do Cartao
   Else
      cLin += Space( 04 )                             // 867 a 870 -> 004 - Codigo da Operadora
      cLin += Space( 05 )                             // 871 a 875 -> 005 - Codigo da Linha
      cLin += Space( 04 )                             // 876 a 879 -> 004 - Quantidade de Passes por Dia
      cLin += Space( 11 )                             // 880 a 890 -> 011 - Valor do Bilhete
      cLin += Space( 16 )                             // 891 a 906 -> 016 - Numero do Cartao
   EndIf
   cLin += Space( 94 )                                // 907 a 1000-> 094 - Brancos
   cLinha += cLin

   fGravaDbf( cOrdem, cLinha )
EndIf

Return()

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

Local cLin

cLin := "9"                                         // 001 a 001 -> 001 - Tipo do Registro
cLin += Space( 628 )                                // 002 a 629 -> 628 - Brancos

fGravaDbf( cOrdem, cLin )

Return

/*
##################################################################################
##Programa    # fGravaTxt       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Grava o Arquivo Texto Para Compra dos Benefícios                ##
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
   EndIf
EndIf

Return

/*
##################################################################################
##Programa    # fGravaTxt       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Cria o Arquivo de Processamento Temporário                      ##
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
Aadd(aCampos,{ "ASR_TXT"    , "C" , 1000 , 0 })

cArqDbf := CriaTrab( aCampos, .T. )
dbUseArea( .T.,, cArqDbf, "WTMP", .F. )

//cArqNtx := CriaTrab( Nil, .F. )
//IndRegua( "WTMP", cArqNtx, "ASR_CHAVE", , , "Selecionando registros..." )
 
 RESTAREA( aOld )

Return

/*
##################################################################################
##Programa    # fGravaDbf       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Grava Registros no Arquivo de Processamento Temporário          ##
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
##Programa    # fEstCivil       |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Converte o Estado Civil Conforme Layout                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fEstCivil( cEstCivil )

Local cRet := " "

If     cEstCivil == "S"    ; cRet := "S"
ElseIf cEstCivil $ "CMV"   ; cRet := "C"
ElseIf cEstCivil $ "DQ"    ; cRet := "D"
EndIf

Return( cRet )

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

cQuery := " SELECT ZVB.ZVB_FILIAL," + cEol
cQuery += "        ZVB.ZVB_MAT," + cEol
cQuery += "        ZVB.ZVB_CODIGO," + cEol
cQuery += "        ZVB.ZVB_QDEDIA," + cEol
cQuery += "        ZVB.ZVB_DIACAL," + cEol
cQuery += "        ZVB.ZVB_QDEVAL," + cEol
cQuery += "        ZVB.ZVB_VLVALE," + cEol
cQuery += "        ZVB.ZVB_TTVALE," + cEol
cQuery += "        ZV7.ZV7_PRODUT AS ZVB_PRODUT," + cEol
cQuery += "        ZV7.ZV7_FORMA AS ZVB_FORMA," + cEol
cQuery += "        ZV7.ZV7_OPERAD AS ZVB_OPERAD," + cEol
cQuery += "        ZV7.ZV7_LINHA AS ZVB_LINHA," + cEol
cQuery += "        SRA.RA_CC AS ZVB_CC," + cEol
cQuery += "        CTT." + cEntrCtt + " AS ZVB_LOCENT," + cEol
cQuery += "        SRA." + cEntrSra + " AS ZVB_LOCSRA," + cEol
cQuery += "        ZVB.R_E_C_N_O_ AS ZVB_RECNO" + cEol
cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_CUSTO = SRA.RA_CC " + If(!lCttFil, " AND CTT.CTT_FILIAL = SUBSTRING(SRA.RA_FILIAL,1,4)", "" ) + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
cQuery += " WHERE  ZVB.D_E_L_E_T_ <> '*'" + cEol
cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
cQuery += "    AND ZV7.D_E_L_E_T_ <> '*'" + cEol
cQuery += "    AND ZVB.ZVB_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "'" + cEol
cQuery += "    AND ZVB.ZVB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
cQuery += "    AND ZVB.ZVB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
cQuery += "    AND SRA." + cEntrSra + " = '" + ZVD->ZVD_CODIGO + "'" + cEol
cQuery += "    AND ZV7.ZV7_FORN = '" + cCodForn + "'" + cEol
cQuery += "    AND ZVB.ZVB_PERIOD = '" + cPerCalc + "'" + cEol
cQuery += "    AND ZVB.ZVB_TTVALE > 0" + cEol
cQuery += "    AND ZVB.ZVB_TIPO = '" + cTipoPed + "'" + cEol
cQuery += "    AND ZVB.ZVB_DATARQ = '" + MesAno( dDtRef ) + "'" + cEol
cQuery += "    AND ZVB.ZVB_PEDIDO = '1'" + cEol + cEol

cQuery += " UNION" + cEol + cEol

cQuery += " SELECT ZVB.ZVB_FILIAL," + cEol
cQuery += "        ZVB.ZVB_MAT," + cEol
cQuery += "        ZVB.ZVB_CODIGO," + cEol
cQuery += "        ZVB.ZVB_QDEDIA," + cEol
cQuery += "        ZVB.ZVB_DIACAL," + cEol
cQuery += "        ZVB.ZVB_QDEVAL," + cEol
cQuery += "        ZVB.ZVB_VLVALE," + cEol
cQuery += "        ZVB.ZVB_TTVALE," + cEol
cQuery += "        ZV7.ZV7_PRODUT AS ZVB_PRODUT," + cEol
cQuery += "        ZV7.ZV7_FORMA AS ZVB_FORMA," + cEol
cQuery += "        ZV7.ZV7_OPERAD AS ZVB_OPERAD," + cEol
cQuery += "        ZV7.ZV7_LINHA AS ZVB_LINHA," + cEol
cQuery += "        SRA.RA_CC AS ZVB_CC," + cEol
cQuery += "        CTT." + cEntrCtt + " AS ZVB_LOCENT," + cEol
cQuery += "        SRA." + cEntrSra + " AS ZVB_LOCSRA," + cEol
cQuery += "        ZVB.R_E_C_N_O_ AS ZVB_RECNO" + cEol
cQuery += " FROM " + RetSqlName( "ZVB" ) + " ZVB" + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVB.ZVB_FILIAL AND SRA.RA_MAT = ZVB.ZVB_MAT" + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "CTT" ) + " CTT ON CTT.CTT_CUSTO = SRA.RA_CC " + If(!lCttFil, " AND CTT.CTT_FILIAL = SUBSTRING(SRA.RA_FILIAL,1,4)", "" ) + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "ZV7" ) + " ZV7 ON ZVB.ZVB_CODIGO = ZV7.ZV7_CODIGO" + cEol
cQuery += " WHERE  ZVB.D_E_L_E_T_ <> '*'" + cEol
cQuery += "    AND SRA.D_E_L_E_T_ <> '*'" + cEol
cQuery += "    AND CTT.D_E_L_E_T_ <> '*'" + cEol
cQuery += "    AND ZV7.D_E_L_E_T_ <> '*'" + cEol
cQuery += "    AND ZVB.ZVB_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "'" + cEol
cQuery += "    AND ZVB.ZVB_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
cQuery += "    AND ZVB.ZVB_CC BETWEEN '" + cCcDe + "' AND '" + cCcAte + "'" + cEol
cQuery += "    AND SRA." + cEntrSra + " = '    '" + cEol
cQuery += "    AND CTT." + cEntrCtt + " = '" + ZVD->ZVD_CODIGO + "'" + cEol
cQuery += "    AND ZV7.ZV7_FORN = '" + cCodForn + "'" + cEol
cQuery += "    AND ZVB.ZVB_PERIOD = '" + cPerCalc + "'" + cEol
cQuery += "    AND ZVB.ZVB_TTVALE > 0" + cEol
cQuery += "    AND ZVB.ZVB_TIPO = '" + cTipoPed + "'" + cEol
cQuery += "    AND ZVB.ZVB_DATARQ = '" + MesAno( dDtRef ) + "'" + cEol
cQuery += "    AND ZVB.ZVB_PEDIDO = '1'" + cEol
cQuery += " ORDER BY ZVB.ZVB_FILIAL, ZVB.ZVB_MAT, ZVB.ZVB_CODIGO" + cEol

cQuery := ChangeQuery( cQuery )
TCQuery cQuery New Alias "WZVB"
TcSetField( "WZVB" , "ZVB_QDEDIA" , "N", 04, 0 )
TcSetField( "WZVB" , "ZVB_DIACAL" , "N", 03, 0 )
TcSetField( "WZVB" , "ZVB_QDEVAL" , "N", 03, 0 )
TcSetField( "WZVB" , "ZVB_VLVALE" , "N", 12, 2 )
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
U_fUPath( "BGPM71" , 09, 2, 00, .T. )

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{ cPerg,'01','Data Referencia ?            ','','','mv_ch1','D',08,0,0,'G','NaoVazio    ','mv_par01','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'02','Filial De ?                  ','','','mv_ch2','C',Fi,0,0,'G','            ','mv_par02','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
aAdd(aRegs,{ cPerg,'03','Filial Ate ?                 ','','','mv_ch3','C',Fi,0,0,'G','NaoVazio    ','mv_par03','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SM0   ','' })
aAdd(aRegs,{ cPerg,'04','Matricula De ?               ','','','mv_ch4','C',06,0,0,'G','            ','mv_par04','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
aAdd(aRegs,{ cPerg,'05','Matricula Ate ?              ','','','mv_ch5','C',06,0,0,'G','NaoVazio    ','mv_par05','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'SRA   ','' })
aAdd(aRegs,{ cPerg,'06','Centro Custo De ?            ','','','mv_ch6','C',09,0,0,'G','            ','mv_par06','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
aAdd(aRegs,{ cPerg,'07','Centro Custo Ate ?           ','','','mv_ch7','C',09,0,0,'G','NaoVazio    ','mv_par07','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'CTT   ','' })
aAdd(aRegs,{ cPerg,'08','Periodo a Processar ?        ','','','mv_ch8','C',01,0,0,'G','U_fBnfPer(1)','mv_par08','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'09','Local Geracao do Arquivo ?   ','','','mv_ch9','C',30,0,0,'G','NaoVazio    ','mv_par09','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'BGPM71','' })
aAdd(aRegs,{ cPerg,'10','Pedido a Reprocessar ?       ','','','mv_cha','C',12,0,0,'G','            ','mv_par10','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'ZVCPED','' })
aAdd(aRegs,{ cPerg,'11','Data Entrega do Pedido ?     ','','','mv_chb','D',08,0,0,'G','NaoVazio    ','mv_par11','                 ','','','','','                 ','','','','','                '    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'12','Tipo do Pedido  ?            ','','','mv_chc','N',01,0,0,'C','            ','mv_par12','Vale Transporte  ','','','','','Vale Refeicao    ','','','','','Vale Alimentacao'    ,'','','','','                 ','','','','',''      ,'','','' ,'      ','' })
U_fAsrDelSx1( cPerg, "13" )

U_fValidPerg(aRegs,cPerg)

Return   

#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*
##################################################################################
##Programa    # BNGPEM55        |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Importacao do Arquivo de Dias para Pagamento dos Beneficios     ##
##            # do Vale Transporte, Vale Refeicao e Vale Alimentacao            ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEM55()   // U_BNGPEM55()

Local bProcesso := {|oSelf| fProcessa( oSelf )}

Private cCadastro  := "Importar Dias de Beneficios"
Private cPerg      := "BNGPEM55"
Private cStartPath := GetSrvProfString("StartPath","")
Private cDescricao

fAsrPerg()
Pergunte(cPerg,.F.)

cDescricao := "Rotina para realizar importação dos dias para pagamento dos beneficios " + Chr(13) + Chr(10)
cDescricao += "de Vale Transporte, Vale Refeicao e Vale Alimentacao"

tNewProcess():New( "SRA" , cCadastro , bProcesso , cDescricao , cPerg,,,,,.T.,.T.  )

Return

/*
##################################################################################
##Programa    # fProcessa       |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Função para Processamento da Importação                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fProcessa( oSelf )

Local cArqLer    := ""
Local nTamFile   := 0
Local nPasso     := 0
Local cBuffer    := ""
Local nTotal     := 0
Local nContad    := 0
Local nPosOld    := 0
Local nTamRegs   := 290
Local nTamBuffer := 0
Local nLinha     := 0
Local cTexto     := ""
Local cTextoDem  := ""
Local lServer    := .F.
Local nPos

// Variaveis dos Registros
Local uData      := ""
Local cCodFil    := ""
Local cCodMat    := ""
Local cNomeFun   := ""
Local nDiasMais  := 0
Local nDiasMenos := 0

Private nHdl

Private cPath      := ""
Private cArquivo   := ""
Private dDtRef     := Ctod( "" )
Private lEfetivo   := .F.
Private lGeraDem   := .F.
Private cPerCalc   := ""
Private cDatarq    := ""
Private cNome      := ""
Private cSitFolh   := ""
Private cTipoBnf   := ""

// Variaveis para Controle dos Logs de Ocorrencia
Private aLogTitle  := {}
Private aLogDetail := {}
Private nPosOk     := 1
Private nPosDem    := 2
Private nPosNo     := 3

Aadd(aLogTitle, "*** Log01 - FUNCIONARIOS IMPORTADOS ***" )
Aadd(aLogDetail,{})
Aadd(aLogTitle, "*** Log02 - FUNCIONARIOS NAO IMPORTADOS - DEMITIDOS ***" )
Aadd(aLogDetail,{})
Aadd(aLogTitle, "*** Log03 - REGISTROS NAO IMPORTADOS ***" )
Aadd(aLogDetail,{})

Pergunte(cPerg,.F.)
 cPath    := Alltrim( mv_par01 )
 cArquivo := Alltrim( mv_par02 )
 dDtRef   := mv_par03
 cPerCalc := mv_par04
 cTipoBnf := Alltrim(mv_par05)           // 1=Transporte ; 2=Combustivel ; 3=Refeicao ; 4=Alimentacao
 lEfetivo := mv_par06 == 2
 lGeraDem := mv_par07 == 2                // 1=Nao - 2=Sim
 cDatarq  := MesAno( dDtRef )

If Empty( dDtRef )
   Aviso("ATENCAO","Data de Referência do Cálculo NÃO Informada!",{"Sair"})
   Return
EndIf

cPath += If(Right(cPath,1) <> "\","\","")
cArqLer := cPath + cArquivo
If !File( cArqLer )
   Aviso( "ATENCAO","Arquivo de Origem Não Encontrado ( " + cArquivo + " )!",{ "Sair" })
   Return
EndIf

// Envia o Arquivo Para o Servidor
CpyT2S( cArqLer, "\DATA\", .T. )
cArqLer := "\DATA\" + cArquivo
lServer := .T.
If !File( cArqLer )
   Aviso( "ATENCAO","Não foi possível enviar o arquivo para o servidor ( " + cArquivo + " )! Será processado localmente!",{ "Ok" })
   cArqLer := cPath + cArquivo
   lServer := .F.
EndIf

nHdl := fOpen(cArqLer,2)
If nHdl == -1
   Aviso( "ATENCAO","Nao Foi Possível Abrir o Arquivo de Origem!",{ "Sair" })
   Return
EndIf

SRA->(dbSetOrder( 13 ))    // RA_MAT+RA_FILIAL
ZVA->(dbSetOrder( 01 ))    // ZVA_FILIAL+ZVA_MAT+ZVA_TIPO+ZVA_CODIGO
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
   
   nTamBuffer := At( Chr(13)+Chr(10), cBuffer )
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
   oSelf:IncRegua1( "Lendo Arquivo com Dias Extras de Beneficios (" + cTexto + ")..." )
   If oSelf:lEnd 
      Exit
   EndIf

   nContad    := 0
   cCodFil    := ""
   cCodMat    := ""
   cNomeFun   := ""
   nDiasMenos := 0
   nDiasMais  := 0
   uData := ""
   Do While .T. .Or. nContad < 20
      nContad++

      If ( nPos := At(";",cBuffer) ) == 0
         nPos := Len( cBuffer ) + 1
      EndIf
      uData := SubStr(cBuffer,1,nPos-1)

      If nContad == 1               // Filial
         cCodFil := StrZero(Val(uData),FWSizeFilial())
      ElseIf nContad == 2           // Matricula
         cCodMat := StrZero(Val(uData),6)
      ElseIf nContad == 3           // Nome do Funcionário no Arquivo
            cNomeFun := Alltrim(uData)
      ElseIf nContad == 4           // Dias a Menos Para o Cálculo dos Beneficios
         If ":" $ uData
            uData := StrTran(uData,":","")
            uData := StrTran(uData,"'","")
            uData := StrTran(uData,'"',"")
            nDiasMenos := Abs(Val(uData))
         Else
            nDiasMenos := Abs(Val(uData))
         EndIf
      ElseIf nContad == 5           // Dias a Mais Para o Cálculo dos Beneficios
         If ":" $ uData
            uData := StrTran(uData,":","")
            uData := StrTran(uData,"'","")
            uData := StrTran(uData,'"',"")
            nDiasMais := Abs(Val(uData))
         Else
            nDiasMais := Abs(Val(uData))
         EndIf
      EndIf
      cBuffer := SubStr(cBuffer,nPos+1,Len(cBuffer)-nPos)

      If Empty( cBuffer )
         Exit
      EndIf
   EndDo

   // Pesquisa e Posiciona o Funcionário
   cCodFil := fRetFil( cCodFil, cCodMat )

   If !lGeraDem .And. cSitFolh == "D"
      Aadd( aLogDetail[nPosDem], "Linha.: " + Str(nLinha,10) + " - Funcionario..: " + cCodFil + "-" + cCodMat + "-" + cNome + " - Dias a Mais.: " + Str(nDiasMais,05) + " - Dias a Menos.: " + Str(nDiasMenos,05) )
   Else
      cTextoDem := If(cSitFolh == "D", "( Demissão: " + Dtoc(SRA->RA_DEMISSA) + " )", "" )
      If fGravaLancto( cCodFil, cCodMat, nDiasMais, nDiasMenos )
         Aadd( aLogDetail[nPosOk], "Linha.: " + Str(nLinha,10) + " - Funcionario..: " + cCodFil + "-" + cCodMat + "-" + cNome + " - Dias a Mais.: " + Str(nDiasMais,05) + " - Dias a Menos.: " + Str(nDiasMenos,05) + "  " + cTextoDem )
      Else
         Aadd( aLogDetail[nPosNo], "Linha.: " + Str(nLinha,10) + " - Funcionario..: " + cCodFil + "-" + cCodMat + "-" + cNomeFun + "  " + cTextoDem )
      EndIf
   EndIf

   nPasso += nTamBuffer
EndDo
fClose( nHdl )
If lServer
   fErase(cArqLer)
EndIf

If Aviso("LOG Ocorrências","Visualizar Log de Ocorrências? ",{"Não","Sim"}) == 2
   fMakeLog( aLogDetail, aLogTitle, "BNGPEM55", .T., FunName(), NIL, NIL, NIL, NIL, .F. )
EndIf

Return

/*
##################################################################################
##Programa    # fRetFil         |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Retorna a Filial do Funcionário                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fRetFil( cCodFil, cCodMat )

Local aOldAtu := GETAREA()
Local cRet    := "@@"

dbSelectArea( "SRA" )

If !Empty(cCodFil)
   cRet := cCodFil
   SRA->(dbSetOrder( 1 ))    // RA_FILIAL+RA_MAT
   cNome    := "** NAO ENCONTRADO **"
   cSitFolh := ""
   If dbSeek( cCodFil+cCodMat )
      cRet     := SRA->RA_FILIAL
      cNome    := SRA->RA_NOME
      cSitFolh := SRA->RA_SITFOLH
   EndIf
Else
   SRA->(dbSetOrder( 13 ))    // RA_MAT+RA_FILIAL
   cNome    := "** NAO ENCONTRADO **"
   cSitFolh := ""
   If dbSeek( cCodMat )
      cRet     := SRA->RA_FILIAL
      cNome    := SRA->RA_NOME
      cSitFolh := SRA->RA_SITFOLH
   EndIf
EndIf

RESTAREA( aOldAtu )

Return( cRet )

/*
##################################################################################
##Programa    # fGravaLancto    |Autor  | Adilson Silva      |Data | 21/12/2024 ##
##################################################################################
##Desc.       # Grava os Dias a Mais e/ou a Menos nas Tabelas de Cálculo        ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fGravaLancto( cCodFil, cCodMat, nDiasMais, nDiasMenos )

Local aOldAtu  := GETAREA()
Local lRet     := .F.

If cCodFil <> "@@"
   If ZVB->(dbSeek( cCodFil + cCodMat + cDatarq + cPerCalc ))
      // Grava os Dias a Mais e/ou a Menos na Tabela do Cálculo
      dbSelectArea( "ZVB" )     // ZVB_FILIAL+ZVB_MAT+ZVB_DATARQ+ZVB_PERIOD+ZVB_TIPO+ZVB_CODIGO
      Do While !Eof() .And. ZVB->(ZVB_FILIAL + ZVB_MAT + ZVB_DATARQ + ZVB_PERIOD) == cCodFil + cCodMat + cDatarq + cPerCalc
         If ZVB->ZVB_TIPO $ cTipoBnf
            If lEfetivo
               RecLock("ZVB",.F.)
                  ZVB->ZVB_DIASOM := nDiasMais
                  ZVB->ZVB_DIASUB := nDiasMenos
               MsUnlock()
            EndIf
            lRet := .T.
         EndIf

         dbSkip()
      EndDo
   ElseIf ZVA->(dbSeek( cCodFil + cCodMat ))
      // Grava os Dias a Mais e/ou a Menos na Tabela de Lançamentos
      dbSelectArea( "ZVA" )     // ZVA_FILIAL+ZVA_MAT+ZVA_TIPO+ZVA_CODIGO
      Do While !Eof() .And. ZVA->(ZVA_FILIAL + ZVA_MAT) == cCodFil + cCodMat
         If ZVA->ZVA_TIPO $ cTipoBnf
            If lEfetivo
               RecLock("ZVA",.F.)
                  ZVA->ZVA_DIASOM := nDiasMais
                  ZVA->ZVA_DIASUB := nDiasMenos
               MsUnlock()
            EndIf
            lRet := .T.
         EndIf

         dbSkip()
      EndDo
   EndIf
EndIf

 RESTAREA( aOldAtu )

Return( lRet )

/*
##################################################################################
##Programa    # fAsrPerg        |Autor  | Adilson Silva      |Data | 21/12/2024 ##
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

 // Verifica a Criacao do Grupo de Consultas F3
 // Parametro 1 --> Nome da Consulta Padrao
 // Parametro 2 --> Ordem para Retorno do Conteudo (MV_PAR??)
 // Parametro 3 --> Tipo do Retorno (1=Arquivos - 2=Pastas)
 // Parametro 4 --> Ordem para Retorno do 2o Conteudo (MV_PAR??)
 // Parametro 5 --> Forca o Sistema a Recriar o SXB Relacionado (Uso do Desenvolvedor)
 U_fUPath( "BNGM55" , 01, 1, 02, .F. )

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{ cPerg,'01','Local de Origem  ?         ','','','mv_ch1','C',50,0,0,'G','NaoVazio'    ,'mv_par01',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'BNGM55','' })
aAdd(aRegs,{ cPerg,'02','Nome do Arquivo ?          ','','','mv_ch2','C',50,0,0,'G','NaoVazio'    ,'mv_par02',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'03','Data Referencia Calculo ?  ','','','mv_ch3','D',08,0,0,'G','NaoVazio'    ,'mv_par03',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'04','Periodo do Calculo ?       ','','','mv_ch4','C',01,0,0,'G','U_fBnfPer(1)','mv_par04',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'05','Beneficios a Importar  ?   ','','','mv_ch5','C',04,0,0,'G','U_fTpBenef()','mv_par05',''                 ,'','','','',''                 ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'06','Tipo do Processamento ?    ','','','mv_ch6','N',01,0,0,'C',''            ,'mv_par06','Simulado'         ,'','','','','Efetivo'          ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })
aAdd(aRegs,{ cPerg,'07','Gera p/ Demitidos ?        ','','','mv_ch7','N',01,0,0,'C',''            ,'mv_par07','Nao'              ,'','','','','Sim'              ,'','','','',''                    ,'','','','',''                 ,'','','','',''      ,'','','' ,'      ','' })

U_fValidPerg(aRegs,cPerg)

Return

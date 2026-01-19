#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ML_CNAB ³ Autor ³     Jeferson Rech     ³ Data ³ Jan/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta o arquivo de Retorno Cnab - Banco do Brasil         ³±±
±±³          ³ para correto tratamento do campo especie - De "00" p/ "01" ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ml_cnab()

cPerg   :=  Padr("ML_CNB",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.T.)

#IFDEF WINDOWS
   @ 100, 050 TO 330, 517 DIALOG oDlg1 TITLE "Ajuste Arquivo Retorno - Banco Brasil / Relatorio"
   @ 005, 002 To 087, 230
   @ 018, 010 Say "Este programa tem como objetivo fazer Ajustes no Arquivo Retorno - Banco Brasil    "  SIZE 210, 11
   @ 034, 010 Say "para correto tratamento dos titulos pela Recepcao Bancaria .                       "  SIZE 210, 11
   @ 050, 010 Say "-------------------------------------------------------------------------------    "  SIZE 210, 11
   @ 064, 010 Say "Apos o processamento o programa exibira' o relatorio de Retorno CNAB.              "  SIZE 210, 11
   @ 096, 154 BMPBUTTON TYPE 5 ACTION Pergunte(cPerg)
   @ 096, 191 BMPBUTTON TYPE 1 ACTION Continua()
   ACTIVATE DIALOG oDlg1 CENTERED
#ENDIF

Static Function Continua()

If mv_par03 == "001"   // Banco do Brasil

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Gera arquivo de Trabalho                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aCampos := {}
   AADD(aCampos,{"CODIGO" ,"C",006,0})
   AADD(aCampos,{"CAMPO1" ,"C",173,0})
   AADD(aCampos,{"CAMPO2" ,"C",002,0})
   AADD(aCampos,{"CAMPO3" ,"C",225,0})

   cArqTra := CriaTrab(aCampos)
   DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
   cArqTra1:=Substr(cArqTra,1,7)+"1"

   DbSelectArea(cArqTra)
   Index on CODIGO to &cArqTra1

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Abre o arquivo texto                                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   _xCaminho := ""
   _xVararq1 := _xCaminho+Trim(mv_par01)
   _nArq     := fOpen(_xVararq1,0)
   _nFlag    := .F.

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica a existencia do arquivo                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If !File( _xVararq1 )
      MsgAlert("Arquivo " + _xVararq1 + " Nao Existe","Processamento Cancelado!")
      fClose(_nArq)
      Close(oDlg1)
      Return(nil)
   Endif

   Do While .T.
      _linha  := Space(402)
      Fread(_nArq,@_linha,402)

      If substr(_linha,001,001) <> "0" .And. substr(_linha,001,001) <> "1" .And. substr(_linha,001,001) <> "9"
         fClose(_nArq)
         Exit
      Endif

      _xCODIGO  := substr(_linha,395,006)   // Sequencial
      _xCAMPO1  := substr(_linha,001,173)   // Primeiras 173 Posicoes
      _xCAMPO2  := substr(_linha,174,002)   // Posicoes da Especie
      _xCAMPO3  := substr(_linha,176,225)   // Ultimas Posicoes
      _xCAMPO4  := substr(_linha,109,002)   // Ocorrencia Bancaria

      If _xCAMPO2 == "00"
         // Ajusta o Campo Especie
         _xCAMPO2 := "01"
         // Coloca o Campo (Outras Despesas) para (Despesas de Cobranca) para entrar no Relatorio e Financeiro
         _xCAMPO3 := substr(_linha,176,6)+substr(_linha,195,7)+Replicate("0",13)+substr(_linha,202,199)
      Endif

      _xVALOUT := Val(substr(_linha,280,13))
      // Se for liquidacao em cartorio e Valor outros cred. maior que 0
      If _xCAMPO4 == "15" .And. _xVALOUT > 0
         // Coloca o Campo (Outras Creditos) para (Juros) para Correto tratamento no Retorno Bancario
         _xCAMPO3 := substr(_linha,176,91)+substr(_linha,280,13)+Replicate("0",13)+substr(_linha,293,108)
      Endif

      DbSelectArea(cArqTra)         // Arquivo de Trabalho
      DbSeek(_xCODIGO)
      If Found()
         Reclock(cArqTra,.F.)
      Else
         Reclock(cArqTra,.T.)
      Endif

      Replace CODIGO    With  _xCODIGO        ,;
              CAMPO1    With  _xCAMPO1        ,;
              CAMPO2    With  _xCAMPO2        ,;
              CAMPO3    With  _xCAMPO3
      MsUnLock()

   Enddo

   //
   cArq1:=mv_par01
   nHdl :=fCreate(cArq1)
   _xFIM:=CHR(13)+CHR(10)       // Caracteres para final de linha
   If nHdl==-1
      #IFDEF WINDOWS
         MsgAlert("O arquivo de nome "+cArq1+" nao pode ser executado! Verifique os parametros.","Atencao!")
      #ENDIF
      Return
   Endif

   cLin:=""
   DbSelectArea(cArqTra)
   DbGoTop()
   Do While !Eof()

      cLin:=cLin+CAMPO1+CAMPO2+CAMPO3+_xFIM
   
      If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
         #IFDEF WINDOWS
            If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq1+".   Continua?","Atencao!")
               Exit
            Endif
         #ENDIF
      Endif
      cLin:=""

      DbSelectArea(cArqTra)
      DbSkip()
   Enddo

   //
   fClose(nHdl)

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Deleta o Arquivo de Trabalho                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   DbSelectArea(cArqTra)
   DbCloseArea()
   cDelArq:=cArqTra+".DBF"
   Ferase(cDelArq)
   cDelArq:=cArqTra1+".CDX"
   Ferase(cDelArq)

Endif

// Atualiza Perguntas do SX1 
DbSelectArea("SX1")
DbSetOrder(1)
DbSeek("FIN650")
Do While !Eof() .And. SX1->X1_GRUPO == "FIN650"
   If SX1->X1_ORDEM == "01"
      RecLock("SX1",.F.)
      SX1->X1_CNT01 := Trim(mv_par01)
      MsUnlock()
   Endif   
   If SX1->X1_ORDEM == "02"
      RecLock("SX1",.F.)
      SX1->X1_CNT01 := mv_par02
      MsUnlock()
   Endif   
   If SX1->X1_ORDEM == "03"
      RecLock("SX1",.F.)
      SX1->X1_CNT01 := mv_par03
      MsUnlock()
   Endif   
   If SX1->X1_ORDEM == "04"
      RecLock("SX1",.F.)
      SX1->X1_CNT01 := mv_par04
      MsUnlock()
   Endif   
   If SX1->X1_ORDEM == "05"
      RecLock("SX1",.F.)
      SX1->X1_CNT01 := mv_par05
      MsUnlock()
   Endif   
   If SX1->X1_ORDEM == "06"
      RecLock("SX1",.F.)
      SX1->X1_CNT01 := mv_par06
      MsUnlock()
   Endif   
   DbSelectArea("SX1")
   DbSkip()
Enddo

FINR650()   // Relatorio de Retorno Cnab

Close(oDlg1)
Return(.T.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Arquivo de Entrada ?","","","mv_ch1","C",30,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Arquivo de Config. ?","","","mv_ch2","C",30,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Codigo do Banco    ?","","","mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA6"})
AADD(aRegs,{cPerg,"04","Codigo da Agencia  ?","","","mv_ch4","C",05,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Codigo da Conta    ?","","","mv_ch5","C",10,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Codigo da SubConta ?","","","mv_ch6","C",03,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
         If j<=Len(aRegs[i])
            FieldPut(j,aRegs[i,j])
         Endif
      Next
      MsUnlock()
   Endif
Next
DbSelectArea(cAlias)
Return

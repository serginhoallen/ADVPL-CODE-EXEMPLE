//{IX} ================================================================================
//{IX} 000007 = User Function relpreco
//{IX} 000019 = Static Function OkGeraTxt
//{IX} 000036 = Static Function RunCont
//{IX} ================================================================================
#INCLUDE "rwmake.ch"
User Function relpreco
   Private oGeraTxt
   @ 200,1 TO 380,380 DIALOG oGeraTxt TITLE OemToAnsi("Geracao de Arquivo Texto")
   @ 02,10 TO 080,190
   @ 10,018 Say " Exporta preços sugeridos e PFs 12, 17, 18 e 20 % ANVISA para  "
   @ 18,018 Say " C:\TEMP\PRECOS.CSV.                                           "
   @ 26,018 Say "               Apenas produtos tipo ME                         "
   @ 70,128 BMPBUTTON TYPE 01 ACTION OkGeraTxt()
   @ 70,158 BMPBUTTON TYPE 02 ACTION Close(oGeraTxt)
   Activate Dialog oGeraTxt Centered
Return
//********************************************
Static Function OkGeraTxt
   Private cArqTxt := "C:\TEMP\PRECOS.CSV"
   Private nHdl    := fCreate(cArqTxt)
   Private cEOL    := "CHR(13)+CHR(10)"
   If Empty(cEOL)
      cEOL := CHR(13)+CHR(10)
   Else
      cEOL := Trim(cEOL)
      cEOL := &cEOL
   Endif
   If nHdl == -1
      MsgAlert("O arquivo de nome "+cArqTxt+" nao pode ser executado! Verifique os parametros.","Atencao!")
      Return
   Endif
   Processa({|| RunCont() },"Processando...")
Return
//********************************************
Static Function RunCont
   Local nTamLin, cLin, cCpo
   local filZ07:=xFilial("Z07")
   dbSelectArea("SB1")
   dbSetOrder(1)
   dbgotop()
   ProcRegua(RecCount()) // Numero de registros a processar
   cLin:="CODIGO;DESCRICAO;UM;PRECO A;CODBARRA;PF 12%;PF 17%;PF 18%;PF 20%;A > 12;A > 17;A > 18;A > 20;CONV"+cEOL
   fWrite(nHdl,cLin,Len(cLin))
   While !EOF()
      IncProc()
      IF !EMPTY(sb1->b1_codgtin) .and. sb1->b1_tipo=="ME"
         b1conv :=sb1->b1_ediconv
         dbselectarea("Z07")
         dbsetorder(1)
         dbseek(filZ07+alltrim(sb1->b1_codgtin))
         if !found()
            dbsetorder(2)
            dbseek(filZ07+alltrim(sb1->b1_codgtin))
         endif

         vpml:=U_GERAPRC()
         vp12:=Z07->Z07_PF12/b1conv
         vp17:=Z07->Z07_PF17/b1conv
         vp18:=Z07->Z07_PF18/b1conv
         vp20:=Z07->Z07_PF20/b1conv
         cLin:=alltrim(SB1->B1_COD)+";"+ALLTRIM(SB1->B1_DESC)+";"+SB1->B1_UM+";"+ALLTRIM(transform(vpml,"@E999999999.99"))+";"+;
         alltrim(sb1->b1_codgtin)+";"+ALLTRIM(transform(vp12,"@E999999999.99"))+";"+ALLTRIM(transform(vp17,"@E999999999.99"))+";"+;
         ALLTRIM(transform(vp18,"@E999999999.99"))+";"+ALLTRIM(transform(vp20,"@E999999999.99"))+";"+if(vpml>vp12,"*"," ")+";"+;
         if(vpml>vp17,"*"," ")+";"+;
         if(vpml>vp18,"*"," ")+";"+;
         if(vpml>vp20,"*"," ")+";"+alltrim(str(b1conv,5,0))+cEOL
         If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
            If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
               Exit
            Endif
         Endif
      endif
      dbSelectArea("SB1")
      dbSkip()
   EndDo
   fClose(nHdl)
   Close(oGeraTxt)
   alert("Arquivo Gerado")
Return
//********************************************

#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#DEFINE ENTER chr(13)+chr(10)
User Function FechaOp
   // ---------------------------------------------
   // Leef Tecnologia - Paulo Machado - 08/04/2019
   // Importação de tabela CSV para encerrar OP
   // Chamada do menu principal.
   // ---------------------------------------------
   Private origem :=""
   Private filsc2 :=xFilial("SC2")
   Private filsd4 :=xFilial("SD4")
   Private cPerg  := "FECHAORDPD"
   Private aPerg  :={}
   aAdd( aPerg , { "01",  "Data Encerramento :", "mv_ch1", "D" ,  8 , 0," MV_PAR01", "G", ""       , "", 0 , "" , "" })
   aAdd( aPerg , { "02" , "Arquivo CSV       :", "mv_ch2", "C" ,  99, 0, "MV_PAR02", "G", "ARQCSV" , "", 0 , "" , "" })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         SX1->X1_GRUPO   := cPerg
         SX1->X1_ORDEM   := aPerg[nn,01]
         SX1->X1_PERGUNT := aPerg[nn,02]
         SX1->X1_VARIAVL := aPerg[nn,03]
         SX1->X1_TIPO    := aPerg[nn,04]
         SX1->X1_TAMANHO := aPerg[nn,05]
         SX1->X1_DECIMAL := aPerg[nn,06]
         SX1->X1_VAR01   := aPerg[nn,07]
         SX1->X1_GSC     := aPerg[nn,08]
         SX1->X1_F3      := APERG[nn,09]
         SX1->X1_VALID   := APERG[nn,10]
         SX1->X1_PRESEL  := APERG[nn,11]
         SX1->X1_DEF01   := APERG[nn,12]
         SX1->X1_DEF02   := APERG[nn,13]
         MsUnlock()
      End
   Next
   msginfo("Separador de campos ; (ponto e virgula)"+ENTER+;
   "Coluna 1=Numero OP" +ENTER+;
   "Coluna 2=Produto"   +ENTER+;
   "Coluna 3=Descricao" +ENTER+;
   "Demais colunas serão ignoradas"+ENTER+;
   "Somente Filial Corrente", "Caracteristicas do arquivo de Importação: ")
   If !Pergunte(cPerg,.T.,"Encerramento de OPs Via Arquivo CSV")
      Return
   Endif
   origem:=alltrim(MV_PAR02)
   if empty(origem)
      return .t.
   endif
   //
   // abre o arquivo
   nHandle := FT_FUse(origem)
   if nHandle = -1
      MsgAlert("O arquivo "+origem+" nao pode ser aberto! Verifique os parametros.","Atencao!")
      return .t.
   endif
   //
   // atualiza SC2 e SD4
   processa( {|| u_FechaOpa() }, "Aplicando Leitura do Arquivo", "Processando aguarde...", .f.)
   //                                         
   Alert("Fim do Processamento !")
return .t.
//***************************************************
user function FechaOpa  // percorre arquivo
   local vnop:=""
   local vprd:=""
   Local cLine
   Local aLInha          
   local sErros:=""
   DBSELECTAREA("SC2")
   TAMOPC2:=LEN(SC2->C2_NUM)+LEN(SC2->C2_ITEM)+LEN(SC2->C2_SEQUEN)
   dbselectarea("SD4")
   TAMOPD4:=LEN(SD4->D4_OP)
   nRegistros:=FT_FLastRec()
   procregua(nRegistros)
   mmm:="Aplicando Leitura do Arquivo.."+alltrim(str(nRegistros))
   FT_FGoTop()
   do While !FT_FEOF()
      incproc(mmm)
      cLine := FT_FReadLn()
      if "PRODUTO"$cLine
         FT_FSKIP()
         loop
      endif
      aLinha:=StrToKArr(cLine,";")
      if len(aLinha)<2 .or. valtype(alinha)<>"A"
         serros:=serros+"Arquivo "+origem+" contem linhas inválidas"+ENTER
         FT_FSKIP()
         loop
      endif
      vnop  :=aLinha[1]
      vprd  :=aLinha[2]
      DBSELECTAREA("SC2")
      dbsetorder(6)  // FILIAL+NUM+ITEM+SEQUEN+PRODUTO
      alvo:=filSc2+PADR(vnop,TAMOPC2," ")+vprd
      dbseek(alvo)
      lerro:=.f.
      if found()  
         if empty(sc2->c2_datrf)
            reclock("SC2",.f.)
            sc2->c2_datrf:=mv_par01
            sc2->c2_quje:=sc2->c2_quant
            sc2->c2_obs :=right(alltrim(mv_par02),30)
            msunlock()                               
         else 
            serros:=serros+"["+alvo+"] Ja esta encerrado"+ENTER
            lerro:=.t.
         endif   
      else 
         serros:=serros+"Falha em C2 ["+alvo+"]"+ENTER
         lerro:=.t.
      endif    
      if !lerro
         dbselectarea("SD4")
         dbsetorder(2)  // FILIAL+OP+COD           
         alvo:=filSd4+PADR(vnop,TAMOPD4," ")
         dbseek(alvo)
         if found()
            do while !eof() .and. alvo==sd4->d4_filial+sd4->d4_op
               reclock("SD4",.f.)
               sd4->d4_quant:=0                         
               sd4->d4_obs :=right(alltrim(mv_par02),30)
               msunlock()
               dbskip()
            enddo   
         else 
            serros:=serros+"Nao encontrei empenhos para ["+alvo+"]"+ENTER
         endif   
      endif   
      FT_FSKIP()
   End
   FT_FUSE() 
   if !empty(sErros)
      memowrite("C:\temp\ErroImportacao.txt", sErros)
      alert("Verifique erros em C:\temp\ErroImportacao.txt")
   endif   
return
//***************************************************
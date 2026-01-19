//{IX} ================================================================================
//{IX} 000023 = user function compmanu
//{IX} 000027 = user function FRTPFIL
//{IX} 000043 = USER function DupZA3
//{IX} 000099 = user function CCFMFT
//{IX} 000112 = User Function PlanGest
//{IX} 000140 = User Function PopZA5(pAno, pMes)
//{IX} 000150 = USER function Planilha(pTipo, pAno, pMes)
//{IX} 000250 = Static Function PlanGMan1(Cabec1,Cabec2,Titulo,nLin)
//{IX} 000335 = USER Function GeraZA5(panomes)
//{IX} 000407 = Static Function Coleta(pdafil,patefil,pdocc,patecc,pini,pfim, pdafam,patefam)
//{IX} 000515 = Static Function MNTR935KM(cBem, cData, cHora)
//{IX} 000579 = STATIC Function LMNTR850(pCC, pFam, pIni, pFim, pFil)
//{IX} 001197 = user function za3filok(pFilial)
//{IX} 001206 = USER FUNCTION ZA3AMOK(pAM)
//{IX} 001217 = static function selregs(TipoPlan, pamini, pamfim, pfilial)
//{IX} ================================================================================
#include "rwmake.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE _nVERSAO 3 //Versao do fonte
//*******************************************************************
user function compmanu
   U_planilha(2)
return
//*******************************************************************
user function FRTPFIL
   // Leef Tecnologia - Paulo Machado - 10/10/18
   // Cadastro de Frota para Planilha de Gestão de Manutenção
   // CHamado 34304 - StadBus - Vagner Bloedorn
   // -------------------------------------------------------
   Local cVldAlt  := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
   Local cVldExc  := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
   Local aRotAdic :={}
   Local aButtons :={}
   Private cString:= "ZA3"
   aAdd( aRotAdic, {"Duplica AnoMes", "u_DupZA3", 0 , 3} )
   dbSelectArea("ZA3")
   dbSetOrder(1)
   AxCadastro(cString,"Frota Por Filial para Planilha de Gestão de Manutenção",cVldAlt,cVldExc,aRotAdic)
Return
//*******************************************************************
USER function DupZA3
   // Leef Tecnologia - Paulo Machado - 10/10/18
   // duplica lancamentos de ZA3
   // -----------------------------------------
   local aDados:={}
   Local nCampo
   local filza3:=xFilial("ZA3")
   oldanomes:=za3->za3_anomes
   // pesquisa proximo anomes livre
   nmes:=val(substr(za3->za3_anomes,5,2))+1
   nano:=val(substr(za3->za3_anomes,1,4))
   do while .t.
      nmes:=nmes+1
      if nmes>12
         nmes:=1
         nano:=nano+1
      endif
      newanomes:=padl(nano,4,'0')+padl(nmes,2,'0')
      dbselectarea("ZA3")
      dbsetorder(1) // filial+anomes
      if !dbseek(filza3+newanomes)
         exit
      endif
   enddo
   if MsgNoYes("Copiar configurações de "+oldanomes+" para "+newanomes+" ?","Gerar novos Dados ?")
      // copia o registro atual
      DbSelectArea("ZA3")
      DBSETORDER(1) // filial+anomes
      dbseek(filza3+oldanomes)
      aorigem:={}
      do while !eof() .and. filza3+oldanomes==za3->za3_filial+za3->za3_anomes
         fc:={}
         for f:=1 to fcount()
            if fieldname(f)=="ZA3_ANOMES"
               aadd(fc, newanomes)
            else
               aadd(fc, fieldget(f))
            endif
         next
         aadd(aorigem,fc)
         dbskip()
      enddo
      // insere novo registro
      DbSelectArea("ZA3")
      for f:=1 to len(aorigem)
         RecLock('ZA3',.T.)
         For nField := 1 To len(aorigem[1])
            fieldput(nfield, aorigem[f][nfield])
         Next
         msunlock()
      next
      // avisa
      ALERT("Registro duplicado para AnoMes : "+newanomes)
   endif
return .t.
//*******************************************************************
user function CCFMFT
   // Leef Tecnologia - Paulo Machado - 10/10/18
   // Cadastro Relacionamento de Frota/CC/Familia para Planilha de Gestão de Manutenção
   // CHamado 34304 - StadBus - Vagner Bloedorn
   // -------------------------------------------------------
   Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
   Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
   Private cString := "ZA4"
   dbSelectArea("ZA4")
   dbSetOrder(1)
   AxCadastro(cString,"CC e Familia da Frota para Planilha de Gestão de Manutenção",cVldAlt,cVldExc)
Return
//*******************************************************************
User Function PlanGest
   Local nOpc := GD_INSERT+GD_DELETE+GD_UPDATE
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private nAno    := year(date())
   Private nMes    := month(date())
   Private noBrw1  := 0
   SetPrvt("oDlg1","oSay1","oSay2","oBtn1","oGet1","oGet2","oBtn2","oBtn3","oBrw1")
   oDlg1      := MSDialog():New( 092,232,592,927,"Gestao de Manutencao",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 005,020,{||"Ano"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 005,096,{||"Mes"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBtn1      := TButton():New( 005,172,"Coleta Dados",oDlg1,{||u_PopZA5(nAno, nMes)},048,012,,,,.T.,,"",,,,.F. )
   oGet1      := TGet():New( 005,056,{|u| If(PCount()>0,nAno:=u,nAno)},oDlg1,024,008,'9999',{||nAno>=2010 .and. nAno<=year(date())},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nAno",,)
   oGet2      := TGet():New( 005,136,{|u| If(PCount()>0,nMes:=u,nMes)},oDlg1,020,008,'99',{||nMes>=1 .and. nMes<=12},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nMes",,)
   oBtn2      := TButton():New( 005,236,"Imprime",oDlg1,{||u_Planilha(1, nAno, nMes)},037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 005,292,"Sai",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   DBSELECTAREA("ZA5")
   DBGOTOP()
   oBrw1  := MsSelect():New( "ZA5","","",{{"ZA5_FILORI","","FILIAL",""},{"ZA5_ANOMES","","ANO/MES",""},;
   {"ZA5_KMURB","","Km URB","@E 999,999"},{"ZA5_MNURB","","Man URB","@E 99,999,999.99"},{"ZA5_CBURB","","Comb URB","@E 99,999,999.99"},;
   {"ZA5_KMINT","","Km INT","@E 999,999"},{"ZA5_MNINT","","Man INT","@E 99,999,999.99"},{"ZA5_CBINT","","Comb INT","@E 99,999,999.99"},;
   {"ZA5_KMFRT","","Km FRT","@E 999,999"},{"ZA5_MNFRT","","Man FRT","@E 99,999,999.99"},{"ZA5_CBFRT","","Comb FRT","@E 99,999,999.99"},;
   {"ZA5_KMMIC","","Km MIC","@E 999,999"},{"ZA5_MNMIC","","Man MIC","@E 99,999,999.99"},{"ZA5_CBMIC","","Comb MIC","@E 99,999,999.99"},;
   {"ZA5_KMESC","","Km ESC","@E 999,999"},{"ZA5_MNESC","","Man ESC","@E 99,999,999.99"},{"ZA5_CBESC","","Comb ESC","@E 99,999,999.99"},;
   {"ZA5_FECEST","","Fechamento","@E 99,999,999.99"}},.F.,,{020,008,236,336},,, oDlg1 )
   oDlg1:Activate(,,,.T.)
Return
//*******************************************************************
User Function PopZA5(pAno, pMes)
   // cria/atualiza linha base do relatorio.
   if pano<2010 .or. pano>year(date()) .or. pmes<1 .or. if(pano==year(date()), pmes>month(date()), pmes>12)
      alert("Ano e/ou Mês Invalido !")
      return .t.
   endif
   vanomes:=padl(pano,4,'0')+padl(pmes,2,'0')
   Processa( {|| U_geraZA5(vanomes) }, "Coletando Informações-Inicio "+time(),"Tempo Estimado : (até 25 minutos)",.F.)
return.t.
//*******************************************************************
USER function Planilha(pTipo, pAno, pMes)
   // Leef Tecnologia - Paulo Machado - 10/10/18
   // Gerador de Relatorio de GEstao de Manutencao
   // CHamado 34304 - StadBus - Vagner Bloedorn
   // -------------------------------------------------------
   Local cDesc1       := "Imprime planilha de Gestao de Manutencao. Utiliza os "
   Local cDesc2       := "Cadastros Frota por Filial (FRTPFIL) e CC e Familia  "
   Local cDesc3       := "por Frota (CCFMFT)."
   Local cPict        := ""
   Local titulo       := "Relatorio de Gestao de Manutencao"
   Local nLin         := 80
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd         := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 220
   Private tamanho    := "G"
   Private nomeprog   := "PLANGEST"
   Private nTipo      := 15
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "PLANGEST"
   Private cString    := ""
   //---------------------------------
   Private TipoPlan   := pTipo
   Private cPerg      := "PLANGEST01"
   Private aPerg      := {}
   Private filza5     :=xFilial("ZA5")
   Private filza3     :=xFilial("ZA3")
   Private vanomes    :=space(6)
   Private arplan     :={}    // array com dados da planilha
   Private coltot     :=0     // numero da coluna dos totais
   Private qtdcol     :=0     // numero de colunas de filiais
   //---------------------------------
   if TipoPlan==2
      cPerg:="PLANGEST02"
      //..             Ordem Pergunt      Variavl  Tipo  Tam  Dec   Var01        GSC f3   df1 df2 df3
      aAdd( aPerg , { "01"  ,"Ano Ini.:" , "mv_ch1", "N",4   ,0   ,"MV_PAR01" ,"G",""  ,"","",""})
      aAdd( aPerg , { "02"  ,"Mes Ini :" , "mv_ch2", "N",2   ,0   ,"MV_PAR02" ,"G",""  ,"","",""})
      aAdd( aPerg , { "03"  ,"Ano Fim.:" , "mv_ch3", "N",4   ,0   ,"MV_PAR03" ,"G",""  ,"","",""})
      aAdd( aPerg , { "04"  ,"Mes Fim :" , "mv_ch4", "N",2   ,0   ,"MV_PAR04" ,"G",""  ,"","",""})
      aAdd( aPerg , { "05"  ,"Filial  :" , "mv_ch5", "C",6   ,0   ,"MV_PAR05" ,"G",""  ,"","",""})
      DbSelectArea("SX1")
      DbSetOrder(1)
      For nn := 1 to Len( aPerg )
         If !DbSeek(cPerg + aPerg[nn,1] )
            RecLock("SX1",.t.)
            Replace  X1_GRUPO With cPerg        , X1_ORDEM   With aPerg[nn,01],;
            X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
            X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
            X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
            X1_GSC     With aPerg[nn,08] , X1_F3      with aperg[nn,09],;
            X1_DEF01   WITH APERG[NN,10] , X1_DEF02   WITH APERG[NN,11], X1_DEF03 WITH APERG[NN,12]
            MsUnlock()
         endif
      Next
      pergunte(cPerg,.T.,"Comparativo de Gestão de Manutenção")
   else
      // chamado de Botão em PlanGen
      mv_par01:=pAno
      mv_par02:=pMes
   endif
   if mv_par01<2010 .or. mv_par01>year(date()) .or. mv_par02<1 .or. if(mv_par01==year(date()), mv_par02>month(date()), mv_par02>12)
      alert("Ano e/ou Mês Invalido !")
      return .t.
   endif
   CABEC1:="Analise do mês "+padl(mv_par02,2,'0')+" de "+str(mv_par01,4,0)
   if TipoPlan==2
      if mv_par03<2010 .or. mv_par03>year(date()) .or. mv_par03>mv_par01 .or. mv_par04<1 .or. if(mv_par03==year(date()), mv_par04>month(date()), mv_par04>12)
         alert("Ano e/ou Mês FIM Invalido !")
         return .t.
      endif
      CABEC1:="Analise do período  "+padl(mv_par02,2,'0')+" de "+str(mv_par01,4,0)+" ate "+padl(mv_par04,2,'0')+" de "+str(mv_par03,4,0)+" da Filial : "+mv_par05
   endif
   vanomes:=padl(mv_par01,4,'0')+padl(mv_par02,2,'0')
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   if TipoPlan==1
      selregs(1, vanomes)  // todas filiais em um anomes
   else
      vanomesf:=padl(mv_par03,4,'0')+padl(mv_par04,2,'0')
      selregs(2, vanomes, vanomesf, mv_par05) // uma filial em varios anomes
   endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| PlanGMan1(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//*******************************************************************
Static Function PlanGMan1(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   rtitlin:={"Frota ","KM Rodado ","R$ Manut.","Custo p/Km S/Comb ","R$ Combust.","Custo p/Km C/Comb "}  // raiz da descrição da linha
   ctitlin:={"URB","INT","FRT","MIC","ESC"}                                                              // complemento da descricao da linha
   ct     :=1  // controle do complemento
   rt     :=1  // controle da raiz
   nlin   :=8  // controle de linha do relatorio
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   for lp:=1 to 43 // controle de linha da planilha
      coldd:=25
      if lp==1
         @nlin,000 pSay if(TipoPlan==1,"Filial","")
      elseif lp==2
         @nlin,000 pSay if(TipoPlan==1,"","Ano/Mes")
      elseif lp==8
         @nlin,000 pSay "Total Frota"
      elseif lp==14
         @nlin,000 pSay "Total KM Rodado"
      elseif lp==20
         @nlin,000 pSay "Total Manutencao"
      elseif lp==21
         @nlin,000 pSay "Custo Total C/Pneus"
      elseif lp==22
         @nlin,000 pSay "Custo Manut S/Pneus"
      elseif lp==28
         @nlin,000 pSay "Total Custo p/KM S/Comb"
      elseif lp==34
         @nlin,000 pSay "Total Custo Combustivel"
      elseif lp==40
         @nlin,000 pSay "Total Custo p/KM C/Comb"
      elseif lp==41
         @nlin,000 pSay "Custo Man p/Carro C/Comb"
      elseif lp==42
         @nlin,000 pSay "Custo Man p/Carro S/Comb"
      elseif lp==43
         @nlin,000 pSay "Custo Estoque Fechamento"
      elseif lp==44 .and. TipoPlan==2
         @nlin,000 pSay "Ano/Mes"
      else
         @nlin,00 psay rtitlin[rt]+ctitlin[ct]  // imprime raiz+complemento
         ct:=ct+1
         if ct>5
            ct:=1
            rt:=rt+1
         endif
      endif
      for cp:=1 to coltot  // imprime colunas da linha
         // OBS: cada subarray se torna uma coluna (cp), e cada elemento do subarray se torna uma linha (lp)
         IF lp>=3
            IF (lp>=23 .and. lp<=28) .or. (lp>=35 .and. lp<=40)
               @nlin,coldd psay arplan[cp][lp] picture "@E 9999,999.999"
            else
               if (TipoPlan==2 .and. lp<9 .and. cp==coltot)
                  @nlin,coldd psay ""
               else
                  @nlin,coldd psay arplan[cp][lp] picture "@E 9,999,999.99"
               endif
            endif
         else
            @nlin,coldd psay "|"+PADC(ALLTRIM(arplan[cp][lp]),10)+"|"
         endif
         coldd:=coldd+14
      next
      if lp==2
         coldd:=25
         nlin:=nlin+1
         for cp:=1 to coltot
            @nlin,coldd psay replicate("-",12)
            coldd:=coldd+14
         next
      endif
      if ascan({8,14,20,28,40},lp)>0
         nlin:=nlin+1 // salta linha após totais de grupo
      endif
      nlin:=nlin+1
   next
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//**********************************************************************************
USER Function GeraZA5(panomes)
   local dini, dfim, e, vFecha
   local adados  :={}
   local retcol  :={0,0,0}    
   Local valFech  :={}
   Local vDesp   :=0
   Private filza5:=xFilial("ZA5")
   Private filza3:=xFilial("ZA3")
   dbselectarea("ZA3") // tabela com quantidade de veiculos por frota por filial
   dbsetorder(1)    // anomes+FILIAL
   dbseek(filza3+panomes)
   if !found()
      alert("Não há frota cadastrada para este AnoMes")  //Verifique FRTPFIL"
   endif
   dbselectarea("ZA5")
   dbsetorder(1)  // filial+anomes+filori
   dbseek(filza5+panomes)
   geranovo:=.t.
   if found()
      geranovo:=MsgNoYes("Já Existem dados para o periodo informado.","Gerar novos Dados ?")
   endif
   if geranovo
      dbselectarea("ZA4")  // tabela de relacionamento de tipo de frota com CC e Familia (por filial)
      dbsetorder(1) // filial+tft (filial+ tipo de frota)
      dbgotop()
      ProcRegua(RecCount())
      dini  :=ctod('01/'+substr(panomes,5,2)+'/'+substr(panomes,1,4))
      dfim  :=lastdate(dini)         
      // pega Km, Valor abastecido e desepsa de todos fam e cc no periodo
      do while !eof()
         IncProc()
         // "RETCOL:={nKmTot, nLitTot, nValTot}"
         retcol:=coleta(za4->za4_filial,za4->za4_filial,za4->za4_cc,za4->za4_cc,dini,dfim,za4->za4_fam,za4->za4_fam)
         vDesp :=LMNTR850(za4->za4_cc, za4->za4_fam, dIni, dFim,za4->za4_filial)
         vfecha:=0
         if ascan(valfech,{|el| el[1]==filza5+panomes+za4->za4_filial})==0
            vfecha:=GMFECH(za4->za4_filial, pAnomes)
            aadd(valfech,{filza5+panomes+za4->za4_filial,vFecha})
         endif   
         dbselectarea("ZA5")
         dbsetorder(1)  // filial+anomes+filori
         dbseek(filza5+panomes+za4->za4_filial)
         IF FOUND()
            recLock("ZA5",.F.)
         ELSE
            RECLOCK("ZA5",.T.)
            za5->za5_anomes:=panomes
            za5->za5_filori:=za4->za4_filial
         ENDIF
         IF za4->za4_tft=="URB"
            za5->za5_kmURB:=retcol[1]
            za5->za5_mnURB:=vDesp
            za5->za5_cbURB:=retcol[3]
         ELSEIF za4->za4_tft=="INT"
            za5->za5_kmINT:=retcol[1]
            za5->za5_mnINT:=vDesp
            za5->za5_cbINT:=retcol[3]
         ELSEIF za4->za4_tft=="FRT"
            za5->za5_kmFRT:=retcol[1]
            za5->za5_mnFRT:=vDesp
            za5->za5_cbFRT:=retcol[3]
         ELSEIF za4->za4_tft=="MIC"
            za5->za5_kmMIC:=retcol[1]
            za5->za5_mnMIC:=vDesp
            za5->za5_cbMIC:=retcol[3]
         ELSEIF za4->za4_tft=="ESC"
            za5->za5_kmESC:=retcol[1]
            za5->za5_mnESC:=vDesp
            za5->za5_cbESC:=retcol[3]
         ENDIF
         msunlock()
         dbselectarea("ZA4")
         dbskip()
      enddo
      if len(valfech)>0
         for e:=1 to len(valfech)
            dbselectarea("ZA5")
            dbsetorder(1)  // filial+anomes+filori
            dbseek(valfech[e][1])
            recLock("ZA5",.F.)
            za5->za5_fecest:=valfech[e][2]
            msunlock()
         next
      endif      
   endif
   // ZA5 populado, devolve para o relatorio
return .t.
//**********************************************************************************
Static Function Coleta(pdafil,patefil,pdocc,patecc,pini,pfim, pdafam,patefam)
   // Leef Tecnologia - Paulo Machado - 15/10/18
   // Retorna Km rodado no periodo, litros gastos e valor abastecido
   // baseado na logica do MNTR935
   // --------------------------------------------------------------
   Local nLfKm   :=0
   lOCAL nlfKmTot:=0
   Local nLitTot :=0
   Local nValTot :=0
   Private lRetS := .F.
   Private nControle := 0
   Private cTRBB2 := GetNextAlias()
   Private lST6Tipo := NGCADICBASE('T6_TIPO1','A','ST6',.F.)
   cParFr := NGRETPARSX6('MV_NGOPER')
   If cParFr = Nil .Or. Empty(cParFr)
      lRetS := .T.
   ElseIf cParFr == 'S'
      lRetS := .T.
   Endif
   cAliasQry := "TETQN"
   // REGRA GERAL
   CQUERY:="SELECT TQN.TQN_FILIAL,TQN.TQN_FROTA,TQN.TQN_CODCOM,TQN.TQN_NABAST,TQN.TQN_PLACA,TQN.TQN_POSTO,TQN.TQN_LOJA"
   CQUERY+=" ,TQN.TQN_DTABAS,TQN.TQN_QUANT,TQN.TQN_VALTOT,TQN.TQN_HODOM,TQN.TQN_CCUSTO,TQN.TQN_HRABAS"
   CQUERY+=" ,ST9.T9_TPCONTA,ST9.T9_CODBEM"
   CQUERY+=" ,STP.TP_CODBEM,STP.TP_DTLEITU,STP.TP_ACUMCON,STP.TP_TIPOLAN,STP.TP_HORA"
   CQUERY+=" FROM TQN010 TQN"
   CQUERY+=" INNER JOIN ST9010 ST9 ON (ST9.T9_FILIAL = TQN.TQN_FILIAL AND ST9.T9_CODBEM = TQN.TQN_FROTA AND ST9.T9_TEMCONT = 'S')"
   CQUERY+=" INNER JOIN STP010 STP ON (STP.TP_FILIAL = TQN.TQN_FILIAL AND TQN.TQN_DTABAS = STP.TP_DTLEITU AND TQN.TQN_HRABAS = STP.TP_HORA AND TQN.TQN_FROTA = STP.TP_CODBEM)"
   CQUERY+=" WHERE TQN.D_E_L_E_T_=' ' AND ST9.D_E_L_E_T_=' ' AND STP.D_E_L_E_T_=' '"
   // FILTROS
   CQUERY+=" AND TQN.TQN_FILIAL >= '"+pdafil+"' AND TQN.TQN_FILIAL <= '"+patefil+"'"
   CQUERY+=" AND TQN.TQN_DTABAS >= '"+dtos(pini)+"' AND TQN.TQN_DTABAS <= '"+dtos(pfim)+"'"
   CQUERY+=" AND TQN.TQN_CCUSTO >= '"+pdocc+"' AND TQN.TQN_CCUSTO <= '"+patecc+"'"
   CQUERY+=" AND ST9.T9_CODFAMI >= '"+pdafam+"' AND ST9.T9_CODFAMI <= '"+patefam+"'"
   CQUERY+=" ORDER BY  TQN.TQN_FILIAL, TQN.TQN_FROTA, TQN.TQN_NABAST, ST9.T9_TPCONTA, TQN.TQN_DTABAS, TQN.TQN_HRABAS, TQN.TQN_CODCOM "
   cQuery := ChangeQuery(cQuery)
   dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),CALIASQRY, .F., .T.)
   DbGoTop()
   aDBFB2 := {}
   Aadd(aDBFB2,{"VEIC  "  ,"C", 16,0})
   AAdd(aDBFB2,{"COMBUS"  ,"C", 03,0})
   Aadd(aDBFB2,{"CODBEM"  ,"C", 16,0})
   Aadd(aDBFB2,{"DATABA"  ,"D", 08,0})
   Aadd(aDBFB2,{"HRAABA"  ,"C", 05,0})
   Aadd(aDBFB2,{"DTLEITU" ,"D", 08,0})
   Aadd(aDBFB2,{"HORA"    ,"C", 05,0})
   Aadd(aDBFB2,{"ACUMCON" ,"N", 12,0})
   Aadd(aDBFB2,{"TIPOLAN" ,"C", 01,0})
   oTmpTbl2  := FWTemporaryTable():New( cTRBB2, aDBFB2 )
   oTmpTbl2:AddIndex( "Ind01" , {"VEIC","DATABA","HRAABA"} )
   oTmpTbl2:Create()
   DbSelectArea(cAliasQry)
   DbGoTop()
   While !Eof()
      DbSelectArea("ST9")
      DbSetOrder(16)
      If MsSeek((cAliasQry)->TQN_FROTA)
         If lST6Tipo
            If ST9->T9_TEMCONT <> 'S'
               DbselectArea(cAliasQry)
               DbSkip()
               Loop
            EndIf
         EndIf
         RecLock((cTRBB2),.T.)
         (cTRBB2)->VEIC    := (cAliasQry)->TQN_FROTA
         (cTRBB2)->COMBUS  := (cAliasQry)->TQN_CODCOM
         (cTRBB2)->CODBEM  := (cAliasQry)->T9_CODBEM
         (cTRBB2)->DATABA  := STOD((cAliasQry)->TQN_DTABAS)
         (cTRBB2)->HRAABA  := (cAliasQry)->TQN_HRABAS
         (cTRBB2)->DTLEITU := STOD((cAliasQry)->TP_DTLEITU)
         (cTRBB2)->HORA    := (cAliasQry)->TP_HORA
         (cTRBB2)->ACUMCON := (cAliasQry)->TP_ACUMCON
         (cTRBB2)->TIPOLAN := (cAliasQry)->TP_TIPOLAN
         MsUnLock(cTRBB2)
      EndIf
      DbselectArea(cAliasQry)
      DbSkip()
   EndDO
   DbselectArea(cAliasQry)
   DBGOTOP()
   nlfKmTot:=0
   nLitTot :=0
   nValTot :=0
   AKMS:={}
   DO WHILE !EOF()
      nControle:= 0
      nlfKm    :=MNTR935KM((cAliasQry)->TQN_FROTA, (cAliasQry)->TQN_DTABAS, (cAliasQry)->TQN_HRABAS)
      nlfKmTot :=nlfKmTot +nlfKm
      nLitTot  :=nLitTot+(cAliasQry)->TQN_QUANT
      nValTot  :=nValTot+(cAliasQry)->TQN_VALTOT
      DbselectArea(cAliasQry)
      DBSKIP()
   ENDDO
   // cria o log e provoca o atraso necessario para o funcionamento correto da rotina
   PMS:=""
   FOR PM:=1 TO LEN(AKMS)
      PMS:=PMS+AKMS[PM]+CHR(13)+CHR(10)
   NEXT
   pmarq:="C:\TEMP\AKMS"+alltrim(pdafil)+alltrim(pdocc)+alltrim(pdafam)+".txt"
   MEMOWRITE(pmarq, PMS)
   // --------------------------------------------------------------------------------
   DbSelectArea(cTRBB2)
   DBCLOSEAREA()
   DbselectArea(cAliasQry)
   DBCLOSEAREA()
RETURN {nlfKmTot, nLitTot, nValTot}
//*************************************************************************
Static Function MNTR935KM(cBem, cData, cHora)
   Local nContAnt := 0, nContAtu := 0, nContUlt := 0, nLaço := 0
   Local nContOutro := 0
   Local nKm := 0
   cBem := cBem + Space(Len(ST9->T9_CODBEM) - Len(cBem))
   DbSelectArea(cTRBB2) //Seleciona a TRB, que possui todos os dados de abastecimentos da TQN
   DbSetOrder(1)
   DbSeek(cBem + cData + cHora, .T.) //Busca o registro em questão, passado através dos parâmetros
   While !EoF() .And. (cTRBB2)->CODBEM == cBem .And. (cTRBB2)->DTLEITU == StoD(cData) .And. (cTRBB2)->HORA == cHora
      If ((cTRBB2)->TIPOLAN == 'A' .Or. (cTRBB2)->TIPOLAN == 'I' )
         nContAtu := (cTRBB2)->ACUMCON //Guarda o valor atual do contador acumulado
         nContUlt := (cTRBB2)->ACUMCON //Guarda o valor do último registro que foi analisado
         Exit
      EndIf
      DbSelectArea(cTRBB2)
      DbSkip()
   End
   If !EoF() .And. (cTRBB2)->CODBEM == cBem //Caso não seja fim de arquivo e o bem seja o mesmo que o informado no parâmetro
      If nControle == 0
         nKm := NGCONTPER(cBem, cData, cHora)
         nControle := nControle + 1
         AADD(AKMS,"443="+STR(NKM))
         Return nKm
      Else //Caso contrário, significa que é o primeiro abastecimento e mudasse o foco para a tabela STP,
         //buscando-se pelo último registro passado do Bem, para cálculo do desempenho com base no último valor do contador acumulado.
         If !BoF() //Se não for início de arquivo na TRB
            DbSkip(-1)
         EndIf
      EndIf
      While !BoF()
         If (cTRBB2)->CODBEM == cBem .And. (cTRBB2)->COMBUS == MV_PAR15 //Verifica se o registro em questão utiliza o combustível selecionado
            If ((cTRBB2)->TIPOLAN == 'A' .Or. (cTRBB2)->TIPOLAN == 'I' ) //Verifica se o tipo de lançamento é de abastecimento ou inclusão
               nContAnt := (cTRBB2)->ACUMCON
               nLaço := nLaço + 1
               Exit
            EndIf
         ElseIf (cTRBB2)->CODBEM == cBem .And. (cTRBB2)->COMBUS != MV_PAR15
            If ((cTRBB2)->TIPOLAN == 'A' .Or. (cTRBB2)->TIPOLAN == 'I' )//Verifica se o tipo de lançamento é de abastecimento ou inclusão
               nContOutro := nContOutro + (nContUlt - (cTRBB2)->ACUMCON) //Guarda as diferenças rodadas por outros combustíveis, para descontos
               nContUlt := (cTRBB2)->ACUMCON
            EndIf
            DbSelectArea(cTRBB2) //Volta um registro, caso o atual não esteja condizente com as especificações.
            DbSkip(-1)
         Else
            DbSelectArea(cTRBB2) //Volta um registro, caso o atual não esteja condizente com as especificações.
            DbSkip(-1)
         EndIf
      End
   Else
      AADD(AKMS,"471="+STR(NKM))
      Return nKm //Caso seja fim de arquivo, retorna nKm (com valor igual a 0)
   EndIf
   If nLaço != 0 //Caso ele tenha acessado algum dos laços de repetição acima, calcula-se a quilometragem percorrida, descontando-se a quantidade
      //realizada com outros tipos de combustíveis.
      AADD(AKMS,"476="+STR(NKM))
      nKm := nContAtu - nContAnt - nContOutro
      AADD(AKMS,"478="+STR(NKM))
   Else
      AADD(AKMS,"480="+STR(NKM))
      Return nKm
   EndIf
   AADD(AKMS,"482="+STR(NKM))
Return nKm
//**********************************************************************************
STATIC Function LMNTR850(pCC, pFam, pIni, pFim, pFil)
   // Leef Tecnologia - Paulo Machado - 31/08/18
   // Para Stadtbus - Vagner Bloedorn
   // Baseado no fonte MNTR850.PRW - retorna apenas o CUSTO REALIZADO, sem imprimir.
   // -----------------------------------------------------------------------------------
   //+--------------------------------------------+
   //|Guarda conteudo e declara variaveis padroes |
   //+--------------------------------------------+
   Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
   Local cString    := "STJ"
   Local cRodaTxt := ""
   Local nCntImpr := 0,i
   Local nTotRegs := 0 ,nMult := 1 ,nPosAnt := 4 ,nPosAtu := 4 ,nPosCnt := 0
   Local nQUANTIDIMP, nQUANTCALCU, vVETHORAS := {}, cUNIDADIMP
   Local cEstrut  := ""
   Local aEstrut  := {}
   Local nCont    := 0
   Local lMMoeda  := NGCADICBASE("TL_MOEDA","A","STL",.F.) // Multi-Moeda
   Local nCustoAux:= 0
   Local nMoedarel:= 1
   Local oTmpTbl1 //Obj. Tab. Temp.
   Local oTmpTbl2 //Obj. Tab. Temp.
   Local lDadosImp := .F. //verifica se deve ser impresso o relatório
   Private lmaqui   := .f.
   Private lfTRB := GetNextAlias() //Alias oTmpTbl1
   Private lfTRB2 := GetNextAlias() //Alias oTmpTbl2
   Private filstj:=xFilial("STJ")
   Private filsts:=xFilial("STS")
   Private filst9:=xFilial("ST9")
   Private filstl:=xFilial("STL")
   Private filstf:=xFilial("STF")
   Private filstt:=xFilial("STT")
   Private filst4:=xFilial("ST4")
   filstJ:=IF(EMPTY(FILSTJ),FILSTJ,PFIL)
   filstS:=IF(EMPTY(FILSTS),FILSTS,PFIL)
   filst9:=IF(EMPTY(FILST9),FILST9,PFIL)
   filstL:=IF(EMPTY(FILSTL),FILSTL,PFIL)
   filstF:=IF(EMPTY(FILSTF),FILSTF,PFIL)
   filstT:=IF(EMPTY(FILSTT),FILSTT,PFIL)
   filst4:=IF(EMPTY(FILST4),FILST4,PFIL)
   //----------------------------------------------------------------
   //| Variaveis utilizadas para parametros - mantidas para permitir flexibilidade da coleta de dados  |
   MVPAR01:=pCC     // Do Centro de Custo                           |
   MVPAR02:=pCC     // Ate Centro de Custo                          |
   MVPAR03:=""      // De Centro de Trabalho                        |
   MVPAR04:="zzzzz" // Ate Centro de Trabalho                       |
   MVPAR05:=pFam    // De Familia                                   |
   MVPAR06:=pFam    // Ate Familia                                  |
   MVPAR07:=""      // Do Bem                                       |
   MVPAR08:="zzzzz" // Ate o Bem                                    |
   MVPAR09:=""      // De servico                                   |
   MVPAR10:="zzzzz" // Ate Servico                                  |
   MVPAR11:=""      // De Sequencia                                 |
   MVPAR12:="zzzzz" // Ate Sequencia                                |
   MVPAR13:=pIni    // De data da Manutencao                        |
   MVPAR14:=pFim    // Ate data da Manutencao                       |
   MVPAR15:=1       // Considerar Produto Sim\Nao                   |
   MVPAR16:=1       // Considerar Ferramenta Sim\Nao                |
   MVPAR17:=1       // Considerar Mao de Obra Sim\Nao               |
   MVPAR18:=1       // Considerar Terceiro Sim\Nao                  |
   MVPAR19:=1       // Tipo de Custo medio\standart                 |
   MVPAR20:=2       // Custo Maquina Parada                         |
   MVPAR21:=1       // Aglutina M.D.O                               |
   MVPAR22:=1       // Detalhado ou Resumido (Detalhado\Resumido)   |
   MVPAR23:=3       // Considera OS (liberada/pendente/abert/final.)|
   MVPAR24:=2       // Considera Data (Da O.S\Do Insumo)            |
   MVPAR25:=2       // Imprimir Localizacao ?  Sim/Nao              |
   //----------------------------------------------------------------
   // Caso o update de multi-moeda esteja aplicado e haja a funcao de criacao da pergunta
   If lMMoeda .And. FindFunction("MNTR750MD")
      nMoedarel := MNTR750MD()
   Endif
   cCONDSTJ := 'STJ->TJ_CCUSTO >= MVPAR01 .And. STJ->TJ_CCUSTO <= MVPAR02 .And. '
   cCONDSTJ += 'STJ->TJ_CENTRAB >= MVPAR03 .And. STJ->TJ_CENTRAB <= MVPAR04  .And. '
   cCONDSTJ += 'STJ->TJ_CODBEM >= MVPAR07 .And. STJ->TJ_CODBEM <= MVPAR08'
   cCONDSTJ += ' .And. STJ->TJ_TIPOOS = "B"'
   cCONDSTS := 'STS->TS_CCUSTO >= MVPAR01 .And. STS->TS_CCUSTO <= MVPAR02 .And. '
   cCONDSTS += 'STS->TS_CENTRAB >= MVPAR03 .And. STS->TS_CENTRAB <= MVPAR04  .And. '
   cCONDSTS += 'STS->TS_CODBEM >= MVPAR07 .And. STS->TS_CODBEM <= MVPAR08'
   cCONDSTS += ' .And. STS->TS_TIPOOS = "B"'
   aCampos  := {}
   AAdd(aCAMPOS,{"PLANO"    ,"C",06,0})
   AAdd(aCAMPOS,{"CODBEM"   ,"C",16,0})
   AAdd(aCAMPOS,{"SERVICO"  ,"C",06,0})
   AAdd(aCAMPOS,{"SEQRELA"  ,"C",03,0})
   AAdd(aCAMPOS,{"ORDEM"    ,"C",06,0})
   AAdd(aCAMPOS,{"TIPOREG"  ,"C",01,0})
   AAdd(aCAMPOS,{"NOMTIPO"  ,"C",04,0})
   AAdd(aCAMPOS,{"PRODUTO"  ,"C",TamSX3("TL_CODIGO")[1],0})
   AAdd(aCAMPOS,{"NOMPROD"  ,"C",40,0})
   AAdd(aCAMPOS,{"QUANTPRE" ,"N",09,2})
   AAdd(aCAMPOS,{"UNIDPRE"  ,"C",03,0})
   AAdd(aCAMPOS,{"VALORPRE" ,"N",12,2})
   AAdd(aCAMPOS,{"QUANTREA" ,"N",09,2})
   AAdd(aCAMPOS,{"UNIDREA"  ,"C",03,0})
   AAdd(aCAMPOS,{"VALORREA" ,"N",12,2})
   AAdd(aCAMPOS,{"OBS"      ,"M",10,0})
   AAdd(aCAMPOS,{"ORIGI"    ,"D",08,0})
   //Intancia classe FWTemporaryTable
   oTmpTbl1  := FWTemporaryTable():New( lfTRB, aCAMPOS )
   //Cria indices
   oTmpTbl1:AddIndex( "Ind01" , {"SERVICO","ORDEM","TIPOREG","PRODUTO"}  )
   oTmpTbl1:AddIndex( "Ind02" , {"SERVICO","SEQRELA","CODBEM","ORDEM"} )
   //Cria a tabela temporaria
   oTmpTbl1:Create()
   aCampos  := {}
   AAdd(aCAMPOS,{"PLANO"    ,"C",06,0})
   AAdd(aCAMPOS,{"ORDEM"    ,"C",06,0})
   AAdd(aCAMPOS,{"QUANTPRE" ,"N",09,2})
   AAdd(aCAMPOS,{"VALORPRE" ,"N",12,2})
   AAdd(aCAMPOS,{"QUANTREA" ,"N",09,2})
   AAdd(aCAMPOS,{"VALORREA" ,"N",12,2})
   //Intancia classe FWTemporaryTable
   oTmpTbl2:= FWTemporaryTable():New( lfTRB2, aCAMPOS )
   //Cria indices
   oTmpTbl2:AddIndex( "Ind01" , {"ORDEM","PLANO"}  )
   //Cria a tabela temporaria
   oTmpTbl2:Create()
   //³ Possiciona os arquivos para processamento                                ³
   DbSelectArea("STL")
   DbSetOrder(1)
   DbSelectArea("STT")
   DbSetOrder(1)
   DbSelectArea("STJ")
   DbSetOrder(04)
   DbSeek(FILSTJ+MVPAR09,.t.)
   nReg := LastRec() - Recno()
   DbSelectArea("STS")
   DbSetOrder(05)
   DbSeek(FILSTS+MVPAR09,.t.)
   DbSelectArea(lfTRB)
   DbSetOrder(01)
   DbSelectArea("STJ")
   Do While !Eof() .And. STJ->TJ_FILIAL == FILSTJ .And. ;
      STJ->TJ_SERVICO <= MVPAR10
      If MVPAR23 = 1  //Liberadas
         If (STJ->TJ_SITUACA != "L" .Or. STJ->TJ_TERMINO <> "N")
            DbSkip()
            Loop
         EndIf
      ElseIf MVPAR23 = 2 //Pendentes
         If !(STJ->TJ_SITUACA == "P" .And. STJ->TJ_TERMINO == "N")
            DbSkip()
            Loop
         EndIf
      ElseIf MVPAR23 = 3 //Aberta
         If STJ->TJ_SITUACA == "C"
            DbSkip()
            Loop
         EndIf
      ElseIf MVPAR23 = 4 //Finalizada
         If STJ->TJ_TERMINO <> "S"
            DbSkip()
            Loop
         EndIf
      EndIf
      If &(cCONDSTJ)
         If MVPAR24 == 1
            If STJ->TJ_SITUACA == "L" .And. STJ->TJ_TERMINO == "S"
               If STJ->TJ_DTMRINI < MVPAR13 .Or. STJ->TJ_DTMRINI > MVPAR14
                  Dbskip()
                  Loop
               EndIf
            Else
               If STJ->TJ_DTMPINI < MVPAR13 .Or. STJ->TJ_DTMPINI > MVPAR14
                  Dbskip()
                  Loop
               EndIf
            EndIf
         EndIf
         If !Empty(MVPAR11) .AND. MVPAR12 != "ZZZ"
            If Val(STJ->TJ_SEQRELA) < Val(MVPAR11) .Or. Val(STJ->TJ_SEQRELA) > Val(MVPAR12)
               Dbskip()
               Loop
            EndIf
         EndIf
         DbSelectArea("ST9")
         DbSetOrder(1)
         If DbSeek(FILST9+STJ->TJ_CODBEM)
            If ST9->T9_CODFAMI < MVPAR05 .Or. ST9->T9_CODFAMI > MVPAR06
               DbSelectArea("STJ")
               DbSkip()
               Loop
            EndIf
         EndIf
         DbSelectArea("STL")
         DbSeek( FILSTL+STJ->TJ_ORDEM+STJ->TJ_PLANO)
         Do While !Eof() .And. STL->TL_FILIAL == FILSTL .And. ;
            STL->TL_ORDEM == STJ->TJ_ORDEM .And. STL->TL_PLANO == STJ->TJ_PLANO
            If MVPAR24 = 2
               If STL->TL_DTINICI < MVPAR13 .Or. STL->TL_DTINICI > MVPAR14
                  DbSkip()
                  Loop
               EndIf
            EndIf
            If (STL->TL_TIPOREG == "P" .and. MVPAR15 != 1) .Or.;
               (STL->TL_TIPOREG == "F" .and. MVPAR16 != 1) .Or.;
               (STL->TL_TIPOREG == "M" .and. MVPAR17 != 1) .Or.;
               (STL->TL_TIPOREG == "T" .and. MVPAR18 != 1)
               DbSkip()
               Loop
            EndIf
            //Calcula o custo do Insumo
            MNTA901STL()
            nEXTRA   := If(MVPAR19 == 2, 1+( If(NGCADICBASE('TL_PCTHREX','A','STL',.F.),STL->TL_PCTHREX,VAL(STL->TL_HREXTRA)) /100), 1)
            aVETCUST := NGCUSTSTAN(STL->TL_CODIGO,STL->TL_TIPOREG,nExtra,MVPAR21,cValToChar(nMoedarel))
            nCUSTO   := aVETCUST[1] //Custo standard
            cNOMTIPO := aVETCUST[2] //Nome do tipo de insumo
            cTIPOREG := aVETCUST[3] //Tipo do Insumo
            cNOME    := aVETCUST[4] //Nome do Insumo
            cCODPROD := aVETCUST[5] //Codigo do insumo
            ckey := STJ->TJ_SERVICO + STJ->TJ_ORDEM + cTIPOREG + cCODPROD
            If NGCADICBASE("TJ_MMSYP","A","STJ",.F.)
               cOBS := NGMEMOSYP(STJ->TJ_MMSYP)
            Else
               cOBS := STJ->TJ_OBSERVA
            EndIf
            If !(lfTRB)->(DbSeek(cKey))
               (lfTRB)->(DbAppend())
               (lfTRB)->PLANO    := STJ->TJ_PLANO
               (lfTRB)->CODBEM   := STJ->TJ_CODBEM
               (lfTRB)->SERVICO  := STJ->TJ_SERVICO
               (lfTRB)->SEQRELA  := STJ->TJ_SEQRELA
               (lfTRB)->ORDEM    := STJ->TJ_ORDEM
               (lfTRB)->TIPOREG  := cTIPOREG
               (lfTRB)->NOMTIPO  := cNOMTIPO
               (lfTRB)->PRODUTO  := STL->TL_CODIGO
               (lfTRB)->NOMPROD  := cNOME
               (lfTRB)->OBS      := cOBS
               (lfTRB)->ORIGI    := STJ->TJ_DTORIGI
            EndIf
            If cTIPOREG <> "P"
               vVETHORAS := NGTQUATINS(STL->TL_CODIGO,cTIPOREG,STL->TL_USACALE,STL->TL_QUANTID,STL->TL_TIPOHOR,;
               STL->TL_DTINICI,STL->TL_HOINICI,STL->TL_DTFIM,STL->TL_HOFIM,STL->TL_UNIDADE)
               cUNIDADIMP  := "H"
               nQUANTIDIMP := vVETHORAS[2]
               nQUANTCALCU := vVETHORAS[1]
            Else
               cUNIDADIMP  := STL->TL_UNIDADE
               nQUANTIDIMP := STL->TL_QUANTID
               nQUANTCALCU := STL->TL_QUANTID
            EndIf
            If MVPAR19 == 1
               nCustoAux := If(lMMoeda, xMoeda(STL->TL_CUSTO,Val(STL->TL_MOEDA),nMoedarel,STL->TL_DTINICI,2), STL->TL_CUSTO)
               nCUSTO := nCustoAux * nEXTRA
            Else
               nCUSTO := nCUSTO * nQUANTCALCU
            EndIf
            If Alltrim(STL->TL_SEQRELA) = "0"
               nSOMAQUANT := (lfTRB)->QUANTPRE
               nSOMAQUANT := NGSOMAHNUM(nQUANTIDIMP,nSOMAQUANT)
               (lfTRB)->QUANTPRE := nSOMAQUANT
               (lfTRB)->UNIDPRE  := cUNIDADIMP
               (lfTRB)->VALORPRE += nCUSTO
            Else
               nSOMAQUANT := (lfTRB)->QUANTREA
               nSOMAQUANT := NGSOMAHNUM(nQUANTIDIMP,nSOMAQUANT)
               (lfTRB)->QUANTREA := nSOMAQUANT
               (lfTRB)->UNIDREA  := cUNIDADIMP
               (lfTRB)->VALORREA += nCUSTO
            EndIf
            DbSelectArea("STL")
            DbSkip()
         EndDo
         DbSelectArea("ST9")
         If !Empty(ST9->T9_CUSTOHO)
            If MVPAR20 == 2
               dbSelectArea("STF")
               DbSeek(FILSTF + STJ->TJ_CODBEM + STJ->TJ_SERVICO + STJ->TJ_SEQRELA)
               If STF->TF_PARADA == "S" .or. STJ->TJ_PLANO == "000000"
                  If !Empty(STJ->TJ_DTPPINI)
                     dINI := STJ->TJ_DTPPINI
                     hINI := STJ->TJ_HOPPINI
                  Else
                     dINI := STJ->TJ_DTMPINI
                     hINI := STJ->TJ_HOMPINI
                  EndIf
                  If !Empty(STJ->TJ_DTPPFIM)
                     dFIM := STJ->TJ_DTPPFIM
                     hFIM := STJ->TJ_HOPPFIM
                  Else
                     dFIM := STJ->TJ_DTMPFIM
                     hFIM := STJ->TJ_HOMPFIM
                  EndIf
                  nPRE := NGCALEBEM(dINI, hINI, dFIM, hFIM, STJ->TJ_CODBEM)
                  nPRE := HtoM(nPRE)/60
                  nPRE := If(nPRE < 0.00, 0.00, nPRE)
                  If !Empty(STJ->TJ_DTPRINI)
                     dINI := STJ->TJ_DTPRINI
                     hINI := STJ->TJ_HOPRINI
                  Else
                     dINI := STJ->TJ_DTMRINI
                     hINI := STJ->TJ_HOMRINI
                  EndIf
                  If !Empty(STJ->TJ_DTPRFIM)
                     dFIM := STJ->TJ_DTPRFIM
                     hFIM := STJ->TJ_HOPRFIM
                  Else
                     dFIM := STJ->TJ_DTMRFIM
                     hFIM := STJ->TJ_HOMRFIM
                  EndIf
                  nREA := NGCALEBEM(dINI, hINI, dFIM, hFIM, STJ->TJ_CODBEM)
                  nREA := HtoM(nREA)/60
                  nREA := If(nREA < 0.00, 0.00, nREA)
                  lPARADA := .T.
                  If STJ->(FIELDPOS("TJ_PARADA")) > 0
                     If STJ->TJ_PARADA == "N"
                        lPARADA := .F.
                     EndIf
                  EndIf
                  If lPARADA
                     DbSelectArea(lfTRB2)
                     If !DbSeek(STJ->TJ_ORDEM + STJ->TJ_PLANO)
                        DbAppend()
                        (lfTRB2)->ORDEM  := STJ->TJ_ORDEM
                        (lfTRB2)->PLANO  := STJ->TJ_PLANO
                     EndIf
                     nCustoAux := If(lMMoeda, xMoeda(ST9->T9_CUSTOHO, Val(ST9->T9_MOEDA), nMoedarel, dDatabase,2), ST9->T9_CUSTOHO)
                     (lfTRB2)->QUANTPRE := (lfTRB2)->QUANTPRE + nPRE
                     (lfTRB2)->QUANTREA := (lfTRB2)->QUANTREA + nREA
                     (lfTRB2)->VALORPRE := (lfTRB2)->VALORPRE + (nPRE * nCustoAux)
                     (lfTRB2)->VALORREA := (lfTRB2)->VALORREA + (nREA * nCustoAux)
                  EndIf
               EndIf
            EndIf
         EndIf
      EndIf
      DbSelectArea("STJ")
      Dbskip()
   EndDo
   //----------------------------------------------------------------------------
   //| Processa arquivo de O.S.                                                 |
   //----------------------------------------------------------------------------
   If MVPAR23 <> 2
      DbSelectArea("STS")
      While !Eof() .And. STS->TS_FILIAL == FILSTS .And. ;
         STS->TS_SERVICO <= MVPAR10
         If STS->TS_SITUACA = "L" .AND. STS->TS_TERMINO = "S"
            If &(cCONDSTS)
               If MVPAR24 = 1
                  If STS->TS_DTMRFIM < MVPAR13 .Or. STS->TS_DTMRFIM > MVPAR14
                     DbSkip()
                     Loop
                  EndIf
               EndIf
               If !EMPTY(MVPAR11) .Or. MVPAR12 != "ZZZ"
                  If Val(STS->TS_SEQRELA) < Val(MVPAR11) .Or. Val(STS->TS_SEQRELA) > Val(MVPAR12)
                     DbSkip()
                     Loop
                  EndIf
               EndIf
               DbSelectArea("ST9")
               DbSetOrder(1)
               If DbSeek(FILST9+STS->TS_CODBEM)
                  If ST9->T9_CODFAMI < MVPAR05 .Or. ST9->T9_CODFAMI > MVPAR06
                     DbSelectArea("STS")
                     DbSkip()
                     Loop
                  EndIf
               EndIf
               DbSelectArea("STT")
               DbSeek( FILSTT + STS->TS_ORDEM + STS->TS_PLANO)
               Do While !Eof() .And. STT->TT_FILIAL == FILSTT   .And. ;
                  STT->TT_ORDEM  == STS->TS_ORDEM                       .And. ;
                  STT->TT_PLANO  == STS->TS_PLANO
                  If MVPAR24 = 2
                     If STT->TT_DTINICI < MVPAR13 .Or. STT->TT_DTINICI > MVPAR14
                        Dbskip()
                        Loop
                     EndIf
                  EndIf
                  If (STT->TT_TIPOREG == "P" .and. MVPAR15 != 1) .Or.;
                     (STT->TT_TIPOREG == "F" .and. MVPAR16 != 1) .Or.;
                     (STT->TT_TIPOREG == "M" .and. MVPAR17 != 1) .Or.;
                     (STT->TT_TIPOREG == "T" .and. MVPAR18 != 1)
                     DbSkip()
                     Loop
                  EndIf
                  //Calcula o custo do Insumo
                  MNTA901STT()
                  nEXTRA   := If(MVPAR19 == 2, 1+( If(NGCADICBASE('TT_PCTHREX','A','STT',.F.),STT->TT_PCTHREX,VAL(STT->TT_HREXTRA)) /100), 1)
                  aVETCUST := NGCUSTSTAN(STT->TT_CODIGO,STT->TT_TIPOREG,nExtra,MVPAR21,cValToChar(nMoedarel))
                  nCUSTO   := aVETCUST[1] //Custo standard
                  cNOMTIPO := aVETCUST[2] //Nome do tipo de insumo
                  cTIPOREG := aVETCUST[3] //Tipo do Insumo
                  cNOME    := aVETCUST[4] //Nome do Insumo
                  cCODPROD := aVETCUST[5] //Codigo do insumo
                  If NGCADICBASE("TS_MMSYP","A","STS",.F.)
                     cObs := NGMEMOSYP(STS->TS_MMSYP)
                  Else
                     cObs := STS->TS_OBSERVA
                  EndIf
                  ckey := STS->TS_SERVICO + STS->TS_ORDEM + cTIPOREG + cCODPROD
                  If !(lfTRB)->(DbSeek(cKey))
                     (lfTRB)->(DbAppend())
                     (lfTRB)->PLANO    := STS->TS_PLANO
                     (lfTRB)->CODBEM   := STS->TS_CODBEM
                     (lfTRB)->SERVICO  := STS->TS_SERVICO
                     (lfTRB)->SEQRELA  := STS->TS_SEQRELA
                     (lfTRB)->ORDEM    := STS->TS_ORDEM
                     (lfTRB)->TIPOREG  := cTIPOREG
                     (lfTRB)->NOMTIPO  := cNOMTIPO
                     (lfTRB)->PRODUTO  := STT->TT_CODIGO
                     (lfTRB)->NOMPROD  := cNOME
                     (lfTRB)->OBS      := cObs
                     (lfTRB)->ORIGI    := STS->TS_DTORIGI
                  EndIf
                  If cTIPOREG <> "P"
                     vVETHORAS := NGTQUATINS(STT->TT_CODIGO,cTIPOREG,STT->TT_USACALE,STT->TT_QUANTID,STT->TT_TIPOHOR,;
                     STT->TT_DTINICI,STT->TT_HOINICI,STT->TT_DTFIM,STT->TT_HOFIM,STT->TT_UNIDADE)
                     cUNIDADIMP  := "H"
                     nQUANTIDIMP := vVETHORAS[2]
                     nQUANTCALCU := vVETHORAS[1]
                  Else
                     cUNIDADIMP  := STT->TT_UNIDADE
                     nQUANTIDIMP := STT->TT_QUANTID
                     nQUANTCALCU := STT->TT_QUANTID
                  EndIf
                  If MVPAR19 == 1
                     nCustoAux := If(lMMoeda, xMoeda(STT->TT_CUSTO,Val(STT->TT_MOEDA),nMoedarel,STT->TT_DTINICI,2),STT->TT_CUSTO)
                     nCUSTO := nCustoAux * nEXTRA
                  Else
                     nCUSTO := nCUSTO * nQUANTCALCU
                  EndIf
                  If Alltrim(STT->TT_SEQRELA) = "0"
                     nSOMAQUANT := (lfTRB)->QUANTPRE
                     nSOMAQUANT := NGSOMAHNUM(nQUANTIDIMP,nSOMAQUANT)
                     (lfTRB)->QUANTPRE := nSOMAQUANT
                     (lfTRB)->UNIDPRE  := cUNIDADIMP
                     (lfTRB)->VALORPRE += nCUSTO
                  Else
                     nSOMAQUANT := (lfTRB)->QUANTREA
                     nSOMAQUANT := NGSOMAHNUM(nQUANTIDIMP,nSOMAQUANT)
                     (lfTRB)->QUANTREA := nSOMAQUANT
                     (lfTRB)->UNIDREA  := cUNIDADIMP
                     (lfTRB)->VALORREA += nCUSTO
                  EndIf
                  DbSelectArea("STT")
                  DbSkip()
               EndDo
               DbSelectArea("ST9")
               If !Empty(ST9->T9_CUSTOHO)
                  If MVPAR20 == 2
                     DbSelectArea("STF")
                     DbSeek(FILSTF + STS->TS_CODBEM + STS->TS_SERVICO + STS->TS_SEQRELA)
                     If STF->TF_PARADA == "S" .or. STS->TS_PLANO == "000000"
                        If !Empty(STS->TS_DTPPINI)
                           dINI := STS->TS_DTPPINI
                           hINI := STS->TS_HOPPINI
                        Else
                           dINI := STS->TS_DTMPINI
                           hINI := STS->TS_HOMPINI
                        EndIf
                        If !Empty(STS->TS_DTPPFIM)
                           dFIM := STS->TS_DTPPFIM
                           hFIM := STS->TS_HOPPFIM
                        Else
                           dFIM := STS->TS_DTMPFIM
                           hFIM := STS->TS_HOMPFIM
                        EndIf
                        nPRE := NGCALEBEM(dINI, hINI, dFIM, hFIM, STS->TS_CODBEM)
                        nPRE := HtoM(nPRE)/60
                        nPRE := If(nPRE < 0.00, 0.00, nPRE)
                        If !Empty(STS->TS_DTPRINI)
                           dINI := STS->TS_DTPRINI
                           hINI := STS->TS_HOPRINI
                        Else
                           dINI := STS->TS_DTMRINI
                           hINI := STS->TS_HOMRINI
                        EndIf
                        If !Empty(STS->TS_DTPRFIM)
                           dFIM := STS->TS_DTPRFIM
                           hFIM := STS->TS_HOPRFIM
                        Else
                           dFIM := STS->TS_DTMRFIM
                           hFIM := STS->TS_HOMRFIM
                        EndIf
                        nREA := NGCALEBEM(dINI, hINI, dFIM, hFIM, STS->TS_CODBEM)
                        nREA := HtoM(nREA)/60
                        nREA := If(nREA < 0.00, 0.00, nREA)
                        lPARADA := .T.
                        If STS->(FIELDPOS("TS_PARADA")) > 0
                           If STS->TS_PARADA == "N"
                              lPARADA := .F.
                           EndIf
                        EndIf
                        If lPARADA
                           DbSelectArea(lfTRB2)
                           If !DbSeek(STS->TS_ORDEM + STS->TS_PLANO)
                              DbAppend()
                              (lfTRB2)->ORDEM  := STS->TS_ORDEM
                              (lfTRB2)->PLANO  := STS->TS_PLANO
                           EndIf
                           nCustoAux := If(lMMoeda, xMoeda(ST9->T9_CUSTOHO, Val(ST9->T9_MOEDA), nMoedarel, dDatabase,2), ST9->T9_CUSTOHO)
                           (lfTRB2)->QUANTPRE := (lfTRB2)->QUANTPRE + nPRE
                           (lfTRB2)->QUANTREA := (lfTRB2)->QUANTREA + nREA
                           (lfTRB2)->VALORPRE := (lfTRB2)->VALORPRE + (nPRE * nCustoAux)
                           (lfTRB2)->VALORREA := (lfTRB2)->VALORREA + (nREA * nCustoAux)
                        EndIf
                     EndIf
                  EndIf
               EndIf
            EndIf
         EndIf
         DbSelectArea("STS")
         Dbskip()
      End
   EndIf
   // inicio calculos
   nTOTGPRE := 0.00
   nTOTGREA := 0.00
   DbSelectArea(lfTRB)
   DbSetOrder(2)
   DbGoTop()
   While !Eof()
      lDadosImp := .T.
      cSERVICO := (lfTRB)->SERVICO
      nSERPRE  := 0.00  //TOTAL DO CUSTO DO SERVICO PREVISTO
      nSERREA  := 0.00  //TOTAL DO CUSTO DO SERVICO REALIZADO
      Li := 80
      DbSelectArea("ST4")
      DbSeek(FILST4 + cSERVICO)
      DbSelectArea(lfTRB)
      While !Eof() .And. (lfTRB)->SERVICO == cSERVICO
         nSeq    := (lfTRB)->SEQRELA
         nSEQPRE := 0.00 //TOTAL DO CUSTO DA SEQUENCIA PREVISTO
         nSEQREA := 0.00 //TOTAL DO CUSTO DA SEQUENCIA REALIZADO
         DbSelectArea("STF")
         DbSeek(FILSTF+ (lfTRB)->CODBEM + (lfTRB)->SERVICO + (lfTRB)->SEQRELA)
         DbSelectArea(lfTRB)
         While !Eof() .And. (lfTRB)->SERVICO == cSERVICO .AND. (lfTRB)->SEQRELA == nSeq
            cBEM := (lfTRB)->CODBEM
            nBEMPRE := 0.00 //TOTAL DO CUSTO DO BEM PREVISTO
            nBEMREA := 0.00 //TOTAL DO CUSTO DO BEM PREVISTO
            While !Eof() .And. (lfTRB)->SERVICO == cSERVICO .AND. (lfTRB)->SEQRELA  == nSeq .and. (lfTRB)->CODBEM  == cBEM
               cORD       := (lfTRB)->ORDEM
               cPLA       := (lfTRB)->PLANO
               nORDPRE   := 0.00 //TOTAL DO CUSTO POR O.S PREVISTO
               nORDREA   := 0.00 //TOTAL DO CUSTO POR O.S REALIZADO
               ST9->(DbSeek(FILST9 + (lfTRB)->CODBEM))
               If MVPAR25 == 1
                  //Busca a localizacao do Bem
                  cEstrut := NGLocComp((lfTRB)->CODBEM,"1")
                  aEstrut := {}
                  If Len(cEstrut) > 119
                     aAdd(aEstrut,AllTrim(SubStr(cEstrut,1,119)))
                     cEstrut := AllTrim(SubStr(cEstrut,120))
                     While Len(cEstrut) > 119
                        aAdd(aEstrut,AllTrim(SubStr(cEstrut,1,119)))
                        cEstrut := AllTrim(SubStr(cEstrut,120))
                     End
                     aAdd(aEstrut,AllTrim(cEstrut))
                  EndIf
               Endif
               DbSelectArea(lfTRB)
               While !Eof() .And. (lfTRB)->SERVICO == cSERVICO .And. (lfTRB)->SEQRELA  == nSeq .And.;
                  (lfTRB)->CODBEM  == cBEM .And. (lfTRB)->ORDEM == cORD
                  nDIF := (lfTRB)->VALORREA - (lfTRB)->VALORPRE
                  nPER := (nDIF / (lfTRB)->VALORPRE) * 100
                  nORDPRE += (lfTRB)->VALORPRE
                  nORDREA += (lfTRB)->VALORREA
                  DbSelectArea(lfTRB)
                  DbSkip()
               End
               If MVPAR20 == 2
                  If (lfTRB2)->( DbSeek(cORD + cPLA) )
                     nORDPRE += (lfTRB2)->VALORPRE
                     nORDREA += (lfTRB2)->VALORREA
                  EndIf
               EndIf
               nDIF := nORDREA - nORDPRE
               nPER := (nDIF / nORDPRE) * 100
               nBEMPRE   += nORDPRE
               nBEMREA   += nORDREA
               DbSelectArea(lfTRB)
            End
            nDIF := nBEMREA - nBEMPRE
            nPER := (nDIF / nBEMPRE) * 100
            nSEQPRE += nBEMPRE
            nSEQREA += nBEMREA
            DbSelectArea(lfTRB)
         End
         nDIF := nSEQREA - nSEQPRE
         nPER := (nDIF / nSEQPRE) * 100
         nSERPRE += nSEQPRE
         nSERREA += nSEQREA
         DbSelectArea(lfTRB)
      End
      nDIF := nSEQREA - nSEQPRE
      nPER := (nDIF / nSEQPRE) * 100
      nTOTGPRE += nSERPRE
      nTOTGREA += nSERREA
   End
   If nTOTGPRE > 0 .or. nTOTGREA > 0
      nDIF := nTOTGREA - nTOTGPRE
      nPER := (nDIF / nTOTGPRE) * 100
   EndIf
   If !lDadosImp
      Return 0
   EndIf
   dbselectarea(lfTRB)
   dbclosearea(lfTRB)
   dbselectarea(lfTRB2)
   dbclosearea(lfTRB2)
   //-------------------------------------------------------------
   //|Apaga arquivo de Trabalho                                  |
   //-------------------------------------------------------------
   oTmpTbl1:Delete()//Deleta Tabela Temporaria 1
   oTmpTbl2:Delete()//Deleta Tabela Temporaria 2
   //³ Devolve a condicao original do arquivo principam             ³
   RetIndex("SI3")
   Set Filter To
   //----------------------------------------------
   //|Retorna conteudo de variaveis padroes       |
   //----------------------------------------------
   NGRETURNPRM(aNGBEGINPRM)
Return nTOTGREA
//**********************************************************************************
user function za3filok(pFilial)
   // valid em za3_filori
   local vret:=.t.
   if !FWFILEXIST(pFilial)
      alert("Digite Um Código de Filial Válido.")
      vRet:=.f.
   endif
return vret
//**********************************************************************************
USER FUNCTION ZA3AMOK(pAM)
   // valid em za3_anomes
   local vret:=.t.
   local vano:=val(left(pAM,4))
   local vmes:=val(right(pAM,2))
   if vano<2010 .or. vano>year(date()) .or. vmes<1 .or. if(vano==year(date()), vmes>month(date()), vmes>12)
      alert("Digite um AnoMes Válido entre 201001 e "+left(dtos(date()),6))
      vRet:=.f.
   endif
return vret
//**********************************************************************************
static function selregs(TipoPlan, pamini, pamfim, pfilial)
   // TipoPlan  = 1 todas filiais em um anomes ; 2 = uma filial em varios anomes
   // pamini = if(TipoPlan==1, anomes analisado, inicio do periodo para analise da filial)
   // pamfim = if(TipoPlan==1, nao utilizado   , fim    do periodo para analise da filial)
   // pfilial= if(TipoPlan==1, nao utilizado   , filial que sera analisada)
   if TipoPlan==1  // todas filiais no mes
      // verifica quantas filiais serão listadas
      dbselectarea("ZA3")
      dbsetorder(1) // filial+anomes+filori
      dbseek(filza3+vanomes)
      do while !eof() .and. za3->za3_anomes==vanomes
         artmp:=array(44)
         afill(artmp,0)
         artmp[01]:=za3->za3_filorig
         artmp[02]:=za3->za3_sigla
         artmp[03]:=za3->za3_urb
         artmp[04]:=za3->za3_int
         artmp[05]:=za3->za3_frt
         artmp[06]:=za3->za3_mic
         artmp[07]:=za3->za3_esc
         artmp[08]:=artmp[3]+artmp[4]+artmp[5]+artmp[6]+artmp[7]
         artmp[44]:=za3->za3_anomes
         aadd(arplan,artmp)
         dbskip()
      enddo
   else
      // popula todas colunas com mesma filial, mas anomes diferente obedecendo pamini e pamfim
      dbselectarea("ZA3")
      dbsetorder(2) // filial+filori+anomes
      dbseek(filza3+pfilial)
      do while !eof() .and. za3->za3_filori==pfilial
         if za3->za3_anomes>=pamini .and. za3->za3_anomes<=pamfim  // aqui  .
            artmp:=array(44)
            afill(artmp,0)
            artmp[01]:=za3->za3_filorig
            artmp[02]:=za3->za3_sigla
            artmp[03]:=za3->za3_urb
            artmp[04]:=za3->za3_int
            artmp[05]:=za3->za3_frt
            artmp[06]:=za3->za3_mic
            artmp[07]:=za3->za3_esc
            artmp[08]:=artmp[3]+artmp[4]+artmp[5]+artmp[6]+artmp[7]
            artmp[44]:=za3->za3_anomes
            aadd(arplan,artmp)
         endif
         dbskip()
      enddo
   endif
   // inclui uma ultima coluna para aos totais
   artmp:=array(44)
   afill(artmp,0)
   artmp[01]:="------"
   artmp[02]:="TOTAIS"
   artmp[44]:="------"
   aadd(arplan,artmp)
   coltot:=len(arplan)  // numero da coluna dos totais
   qtdcol:=coltot-1     // numero de colunas de filiais
   //----------------------------------------
   dbselectarea("ZA5")
   dbsetorder(TipoPlan)
   dbseek(filza5+if(TipoPlan==1,vanomes,pfilial))
   do while !eof() .and. IF(TipoPlan==1,za5->za5_anomes==vanomes,za5->za5_filori==pfilial)
      apos:=ascan(arplan,{|x| x[1]==za5->za5_filori .and. x[44]==za5->za5_anomes})
      if apos>0
         arplan[apos][09]:=za5->za5_kmurb
         arplan[apos][10]:=za5->za5_kmint
         arplan[apos][11]:=za5->za5_kmfrt
         arplan[apos][12]:=za5->za5_kmmic
         arplan[apos][13]:=za5->za5_kmesc
         arplan[apos][14]:=arplan[apos][09]+arplan[apos][10]+arplan[apos][11]+arplan[apos][12]+arplan[apos][13]
         arplan[apos][15]:=za5->za5_mnurb
         arplan[apos][16]:=za5->za5_mnint
         arplan[apos][17]:=za5->za5_mnfrt
         arplan[apos][18]:=za5->za5_mnmic
         arplan[apos][19]:=za5->za5_mnesc
         arplan[apos][20]:=arplan[apos][15]+arplan[apos][16]+arplan[apos][17]+arplan[apos][18]+arplan[apos][19]
         arplan[apos][22]:=arplan[apos][20]-arplan[apos][21]
         arplan[apos][23]:=arplan[apos][15]/arplan[apos][09]
         arplan[apos][24]:=arplan[apos][16]/arplan[apos][10]
         arplan[apos][25]:=arplan[apos][17]/arplan[apos][11]
         arplan[apos][26]:=arplan[apos][18]/arplan[apos][12]
         arplan[apos][27]:=arplan[apos][19]/arplan[apos][13]
         arplan[apos][28]:=arplan[apos][20]/arplan[apos][14]
         arplan[apos][29]:=za5->za5_cburb
         arplan[apos][30]:=za5->za5_cbint
         arplan[apos][31]:=za5->za5_cbfrt
         arplan[apos][32]:=za5->za5_cbmic
         arplan[apos][33]:=za5->za5_cbesc
         arplan[apos][34]:=arplan[apos][29]+arplan[apos][30]+arplan[apos][31]+arplan[apos][32]+arplan[apos][33]
         arplan[apos][35]:=(arplan[apos][15]+arplan[apos][29])/arplan[apos][09]
         arplan[apos][36]:=(arplan[apos][16]+arplan[apos][30])/arplan[apos][10]
         arplan[apos][37]:=(arplan[apos][17]+arplan[apos][31])/arplan[apos][11]
         arplan[apos][38]:=(arplan[apos][18]+arplan[apos][32])/arplan[apos][12]
         arplan[apos][39]:=(arplan[apos][19]+arplan[apos][33])/arplan[apos][13]
         arplan[apos][40]:=(arplan[apos][20]+arplan[apos][34])/arplan[apos][14]
         arplan[apos][41]:=(arplan[apos][20]+arplan[apos][34])/arplan[apos][08]
         arplan[apos][42]:=arplan[apos][20]/arplan[apos][08]
         arplan[apos][43]:=za5->za5_fecest
         if TipoPlan==2
            arplan[apos][02]:=arplan[apos][44]
         endif
      endif
      dbselectarea("ZA5")
      dbskip()
   enddo
   // popula coluna de totais
   for ne1:=1 to qtdcol
      arplan[coltot][03]:=arplan[coltot][03]+arplan[ne1][03]
      arplan[coltot][04]:=arplan[coltot][04]+arplan[ne1][04]
      arplan[coltot][05]:=arplan[coltot][05]+arplan[ne1][05]
      arplan[coltot][06]:=arplan[coltot][06]+arplan[ne1][06]
      arplan[coltot][07]:=arplan[coltot][07]+arplan[ne1][07]
      arplan[coltot][08]:=arplan[coltot][08]+arplan[ne1][08]
      arplan[coltot][09]:=arplan[coltot][09]+arplan[ne1][09]
      arplan[coltot][10]:=arplan[coltot][10]+arplan[ne1][10]
      arplan[coltot][11]:=arplan[coltot][11]+arplan[ne1][11]
      arplan[coltot][12]:=arplan[coltot][12]+arplan[ne1][12]
      arplan[coltot][13]:=arplan[coltot][13]+arplan[ne1][13]
      arplan[coltot][14]:=arplan[coltot][14]+arplan[ne1][14]
      arplan[coltot][15]:=arplan[coltot][15]+arplan[ne1][15]
      arplan[coltot][16]:=arplan[coltot][16]+arplan[ne1][16]
      arplan[coltot][17]:=arplan[coltot][17]+arplan[ne1][17]
      arplan[coltot][18]:=arplan[coltot][18]+arplan[ne1][18]
      arplan[coltot][19]:=arplan[coltot][19]+arplan[ne1][19]
      arplan[coltot][20]:=arplan[coltot][20]+arplan[ne1][20]
      arplan[coltot][21]:=arplan[coltot][21]+arplan[ne1][21]
      arplan[coltot][22]:=arplan[coltot][22]+arplan[ne1][22]
      arplan[coltot][29]:=arplan[coltot][29]+arplan[ne1][29]
      arplan[coltot][30]:=arplan[coltot][30]+arplan[ne1][30]
      arplan[coltot][31]:=arplan[coltot][31]+arplan[ne1][31]
      arplan[coltot][32]:=arplan[coltot][32]+arplan[ne1][32]
      arplan[coltot][33]:=arplan[coltot][33]+arplan[ne1][33]
      arplan[coltot][34]:=arplan[coltot][34]+arplan[ne1][34]
      arplan[coltot][43]:=arplan[coltot][43]+arplan[ne1][43]
   next
   arplan[coltot][23]:=arplan[coltot][15]/arplan[coltot][09]
   arplan[coltot][24]:=arplan[coltot][16]/arplan[coltot][10]
   arplan[coltot][25]:=arplan[coltot][17]/arplan[coltot][11]
   arplan[coltot][26]:=arplan[coltot][18]/arplan[coltot][12]
   arplan[coltot][27]:=arplan[coltot][19]/arplan[coltot][13]
   arplan[coltot][28]:=arplan[coltot][20]/arplan[coltot][14]
   arplan[coltot][35]:=(arplan[coltot][15]+arplan[coltot][29])/arplan[coltot][09]
   arplan[coltot][36]:=(arplan[coltot][16]+arplan[coltot][30])/arplan[coltot][10]
   arplan[coltot][37]:=(arplan[coltot][17]+arplan[coltot][31])/arplan[coltot][11]
   arplan[coltot][38]:=(arplan[coltot][18]+arplan[coltot][32])/arplan[coltot][12]
   arplan[coltot][39]:=(arplan[coltot][19]+arplan[coltot][33])/arplan[coltot][13]
   arplan[coltot][40]:=(arplan[coltot][20]+arplan[coltot][34])/arplan[coltot][14]
   arplan[coltot][41]:=(arplan[coltot][20]+arplan[coltot][34])/arplan[coltot][08]
   arplan[coltot][42]:=arplan[coltot][20]/arplan[coltot][08]
return
//**********************************************************************************
STATIC FUNCTION GMFECH(pFilial, pAnomes)
   local cQuery :=""                    
   local fmesant:=""
   local vRet   :=0                                                   
   local dtplan :=stod(panomes+"01")
   dtplan :=dtplan-1
   fmesant:=dtos(dtplan)
   cQuery:= "SELECT SUM(B9_VINI1) AS TOTAL FROM SB9010 WHERE D_E_L_E_T_=' '"
   cQuery+= " AND B9_FILIAL='"+pFilial+"'"
   cQuery+= " AND B9_DATA='"+fmesant+"'"
   cQuery:= ChangeQuery(cQuery)
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery) , "TMPPGM", .T., .F. )
   vRet:=tmppgm->total
   dbclosearea()                   
return vRet   
//**********************************************************************************
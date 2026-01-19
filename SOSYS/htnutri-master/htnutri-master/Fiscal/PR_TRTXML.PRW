//{HT} ================================================================================
//{HT} 000021 = User Function TRTXML
//{HT} 000052 = Static Function lexml()
//{HT} 000378 = User Function GERXML
//{HT} 000459 = User Function CONXML
//{HT} 000497 = User Function SemXML
//{HT} 000592 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000663 = User Function xmlman
//{HT} 000761 = static function integra
//{HT} 000865 = static function carganf
//{HT} 000875 = static function filtranf
//{HT} 000919 = static function cargaxm
//{HT} 000956 = static function dir_xml(pAtualiza)
//{HT} 000969 = user function xtrxml(poXML, pmanual)
//{HT} 001316 = USER Function LETXT(pArq)
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'XMLXFUN.CH'
#INCLUDE 'XMLXFUN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE  ENTER CHR(13)+CHR(10)


User Function TRTXML
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU: TRTXML
   //INICIO: 07/06/11
   //APL001: Identifica nota e fornecedor a partir do XML permitindo amarracao com SF1 e importa XML para ZXM
   //CHM001: Menu Principal
   //DEP001:
   //PAR001: HT_XMLTMP
   //ALT001: 04/10/17 cte 2.0 toma03
   //        04/10/17 cte 3.0 toma3
   //=====================================================//
   Private cDirXml := ""
   Private cNomeArq:= ''
   SetPrvt("oDlgXML","oSay4","oGrp1","oSay1","oSay2","oSay3","oSay4","oMGet1","oBtn1","oBtn2")
   aItems := {'-----'}
   nList := 1
   cDirXML:= GetMv("HT_XMLTMP")
//   ALERT(CdIRXML)
   oDlgXML  := MSDialog():New( 088,232,698,592,"Integração de XML",,,.F.,,,,,,.T.,,,.T. )
   oSay4    := TSay():New( 056,004,{||"XML sendo tratados."},oDlgXML,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
   oGrp1    := TGroup():New( 004,004,052,172,"Instruções",oDlgXML,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1    := TSay():New( 012,008,{||"Esta rotina irá Atualizar Campos da nota Fiscal de Entrada"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,144,008)
   oSay2    := TSay():New( 020,008,{||"de acordo com os Arquivos .Xml enviados pelos Fornecedores."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,152,008)
   oSay3    := TSay():New( 036,008,{||"Os Arquivos .Xml deverão estar na pasta : "+cDirXML},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,152,008)
   oSay3    := TSay():New( 042,008,{||"cfe. informado no parâmetro HT_XMLTMP"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,152,008)
   oMGet1   := TMultiGet():New( 072,004,,oDlgXML,168,220,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
   oLBox1  := TListBox():New(072,004,{|u|if(Pcount()>0,nList:=u,nList)},aItems,168,220,,oDlgXML,,,,.T.)
   oBtn1    := TButton():New( 056,080,"Iniciar",oDlgXML,{||Processa({|lEnd| lexml()},"Atualizando Notas de Entrada ...")},037,012,,,,.T.,,"",,,,.F. )
   oBtn2    := TButton():New( 056,132,"Sair",oDlgXML,{||oDlgXML:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlgXML:Activate(,,,.T.)
Return
Static Function lexml()
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU: LEXML()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local oXML
   Local aXml  := {}
   Local lXml  := .T.
   Local nXml  := 0
   Local cErro  := ""
   Local aNaoNota := {}
   Local serierr:=""
   Local nArqXml := nAtualizados := nEmBranco := NATUVALOR:= 0
   Local nCount := 0
   Private cMemo
   SetPrvt("oDlg2","oMGet1")
   SetPrvt("oDlg1","oSBox1")
   //=======================================================
   cAlias := Alias()
   dbSelectArea("SM0")
   nRegistro := Recno()
   dbgotop()
   aEmp:={}
   do while !eof()
      aadd(aEmp,{sm0->m0_codfil,sm0->m0_cgc, sm0->m0_insc})
      dbskip()
   enddo
   dbGoto(nRegistro)
   dbSelectArea( cAlias )
   //=======================================================
   If !File(cDirXml+"*.*")
      alert("Erro na Abertura da Pasta!"+Chr(13)+Chr(10)+"Caminho Inválido")
      Return()
   EndIf
   If !File(cDirXml+"*.XML*")
      alert("Sem Arquivos Xml na Pasta!")
      Return()
   EndIf
   aArq := Directory(cDirXml+"*.XML")
   n_arqxml:=len(aArq)
   n_renom :=0
   n_xmlint:=0
   For nCount:=1 To Len(aArq)
      cNomeArq := AllTrim(aArq[nCount][01])
      aXml := aArq[nCount]
      oLBox1:Insert(aXml[1], 1)
      If (nXml := FOpen(cDirXml+AllTrim(aXml[1]),16)) < 0
         Aviso( "Atencao", "Nao foi possivel abrir arquivo | "+cNomeArq, {"OK"},,aXml[1])
         Loop
      EndIf
      cXml := FReadStr(nXml,aXml[2])
      FClose(nXml)
      oXML := XmlParser( cXml,"_",@cErro,"" )
      If !Empty(cErro)
         Aviso( "Atencao", "Arquivo corrompido :", {"OK"},,aXml[1])
         Return(.F.)
      EndIf
      If ValType(oXml) <> "O"
         Iw_MsgBox("Arquivo: " + AllTrim(aXml[1]) + ", Não é um arquivo .Xml Válido.","Erro na Leitura Arquivo .Xml","INFO")
         Loop
      EndIf
      //--------------------------------------------
      // extrai os principais campos do XML
      retxml:=u_xtrxml(oXml, .f.)
      if retxml[1]==""
         loop
      elseif retxml[1]=="XX"
         loop
      endif
      vNumNota :=RetXml[01]   //QUANDO CCE não retorna conteudo nos campos 4,6,7,10 e 12.
      vSerie   :=RetXml[02]
      vcnpj    :=RetXml[03]
      vcgcD    :=RetXml[04]   //""
      vChave   :=RetXml[05]
      vvalor   :=RetXml[06]   //0
      oDet   :=RetXml[07]   //""
      vdEmi    :=RetXml[08]
      vFilial  := PadR(RetXml[09],TAMSX3("F1_FILIAL")[1]) // XML retornando com espaços a mais que a filial no dicionário // RetXml[09]
      vNome    :=RetXml[10]   //"
      cIEEmit  :=RetXml[12]   //"
      //===========================================================
      if vvalor>0
         // NFe ou CTe
         vfornece:=""
         DBSELECTAREA("SA2")
         DBSETORDER(3)
         DBSEEK("  "+vcnpj)
         do while !eof() .and. vcnpj==sa2->a2_CGC
            If sa2->a2_msblql<>'1'
               if val(u_pmsonum(sa2->a2_inscr))<>val(cIEEmit)
                  alert('FornCNPJ:'+vcnpj+' Tem IE Diferente !')
                  alert('XML : '+cIEEmit+'  SA2 : '+sa2->a2_inscr)
               else
                  vfornece := sa2->a2_cod
                  exit
               endif
            endif
            dbskip()
         enddo
         vcliente:=""
         DBSELECTAREA("SA1")
         DBSETORDER(3)
         DBSEEK("  "+vcnpj)
         do while !eof() .and. vcnpj==sa1->a1_CGC
            If sa1->a1_msblql<>'1'
               vcliente := sa1->a1_cod
               exit
            endif
            dbskip()
         enddo
         //===========================================================
         // inicia validacoes
         //===========================================================
         vF1Doc:=""
         if !empty(vFornece)
            DbSelectArea("SF1")
            DbSetOrder(2)
            DbSeek( vFilial+vFornece)
            do while !eof() .and. (vfilial+vfornece==sf1->f1_filial+sf1->f1_fornece)
               if (sf1->F1_ESPECIE='NF- E' .OR. sf1->F1_ESPECIE='SPED ' .OR. sf1->F1_ESPECIE='CTE  ')
                  f1doc  :=padl(alltrim(sf1->f1_doc),9,"0")
                  f1serie:=padl(alltrim(sf1->f1_serie),3,"0")
                  if f1doc==vNumNota
                     if vDemi<> dtos(sf1->f1_emissao)
                        ALERT("NOTA "+SF1->F1_DOC+"-"+SF1->F1_SERIE+" COM EMISSAO DIFERENTE DO XML") // GILBERTO 10/07/15
                        ALERT("NOTA "+SF1->F1_DOC+"-"+SF1->F1_SERIE+" COM EMISSAO DIFERENTE DO XML") // GILBERTO 10/07/15
                     elseif vSerie<>f1serie
                        alert("Documento "+VCNPJ+"_"+f1doc+" com série diferente do XML")
                     elseif vValor<>SF1->F1_VALBRUT .and. SF1->F1_VALBRUT<>0
                        ALERT("NOTA "+SF1->F1_DOC+"-"+SF1->F1_SERIE+" COM VALOR DIFERENTE DO XML") // GILBERTO 11/01/12
                        ALERT("VVALOR : "+TRANSFORM(VVALOR,"@e 999,999,999.99")+"  F1_VALBRUT : "+TRANSFORM(SF1->F1_VALBRUT,"@e 999,999,999.99"))
                     else
                        vF1Doc :=sf1->f1_doc
                        vF1Ser :=sf1->f1_serie
                        vCliFor:=vfornece
                        exit
                     endif
                  endif
               endif
               dbskip()
            enddo
         endif
         if empty(vF1Doc) .and. !empty(vcliente)
            DbSelectArea("SF1")
            DbSetOrder(2)
            DbSeek( vFilial+vCliente)
            do while !eof() .and. (vfilial+vcliente==sf1->f1_filial+sf1->f1_fornece)
               if (sf1->F1_ESPECIE='NF- E' .OR. sf1->F1_ESPECIE='SPED ' .OR. sf1->F1_ESPECIE='CTE  ')
                  if padl(alltrim(sf1->f1_doc),9,"0")==vNumNota .and. vSerie==padl(alltrim(sf1->f1_serie),3,"0")
                     if vValor==SF1->F1_VALBRUT .or. sf1->f1_valbrut==0
                     	if sf1->f1_valbrut==0
                     		alert('ATENCAO! A nota '+sf1->f1_doc+' será integrada com valor ZERADO!')
                     	endif
                        vF1Doc :=sf1->f1_doc
                        vF1Ser :=sf1->f1_serie
                        vclifor:=vcliente
                        exit
                     ELSE
                        ALERT("NOTA "+SF1->F1_DOC+"-"+SF1->F1_SERIE+" COM VALOR DIFERENTE DO XML") // GILBERTO 11/01/12
                        ALERT("VVALOR : "+TRANSFORM(VVALOR,"@e 999,999,999.99")+"  F1_VALBRUT : "+TRANSFORM(SF1->F1_VALBRUT,"@e 999,999,999.99"))
                     ENDIF
                  endif
               endif
               dbskip()
            enddo
         endif
         //===========================================================
         // renomeia arquivo que ainda não pode ser integrado (nota não foi escriturada ainda)
         //===========================================================
         if empty(vF1Doc)
            if left(aArq[nCount,1],2)<>"HT"
               cArqDest := cDirXml + "HT" + StrZero(Val(vCnpj),14) + "_" + vSerie + "_" + vNumNota +"_"+vDemi+"_"+vNome+ ".xml"
               vexto  :="xml"
               vestn  :="001"
               if file(cArqDest)
                  do while .t.
                     if !file(cArqDest)
                        exit
                     endif
                     cArqDest :=strtran(carqDEST,vexto,vestn)
                     vexto  :=vestn
                     vestn  :=padl(val(vestn)+1,3,"0")
                  enddo
               endif
               __CopyFile( cDirXml + aArq[nCount,1], cArqDest )
               Ferase(cDirXml + aArq[nCount,1])
               n_renom:=n_renom+1
            ENDIF
         ELSE
            //===========================================================
            // integra o XML
            // HÁ TRECHO SEMELHANTE EM FUNTOF3.PRW\STATIC FUNCTION INTEGRA
            // 06/03/2012 - MACHADO
            //===========================================================
            // grava chave na nota
            if empty(SF1->F1_CHVNFE) .or. SF1->F1_CHVNFE<>vchave
               RecLock("SF1",.F.)
               SF1->F1_CHVNFE := vchave
               SF1->F1_MOTORIS:= "XML em "+dtoc(date())
               MsUnLock()
            endif
            // grava chave no sft (EFD)
            dbselectarea("SFT")
            dbsetorder(1)   // FILIAL+TIPOMOV+SERIE+NFISCAL+CLIEFOR
            dbseek(sf1->f1_filial+"E"+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece)
            IF FOUND()
               do while !eof() .and. ((sf1->f1_filial+"E"+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece)==(sft->ft_filial+"E"+sft->ft_serie+sft->ft_nfiscal+sft->ft_cliefor))
                  RecLock("SFT",.F.)
                  SFT->FT_CHVNFE := vchave
                  MsUnLock()
                  dbskip()
               enddo
            else
               ALERT("chvnfe 258 NÃO AJUSTADA EM SFT, AVISE MACHADO !")
               ALERT(sf1->f1_filial+" "+sf1->f1_serie+" "+sf1->f1_doc+" "+sf1->f1_fornece)
            ENDIF
            // grava chave no SF3 (livro fiscal)
            dbselectarea("SF3")
            dbsetorder(5)   // FILIAL+SERIE+NFISCAL+CLIEFOR
            dbseek(sf1->f1_filial+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece)
            IF FOUND()
               RecLock("SF3",.F.)
               SF3->F3_CHVNFE := vchave
               MsUnLock()
            else
               ALERT("SF3 270 NAO AJUSTADO AVISE MACHADO")
               ALERT(sf1->f1_filial+" "+sf1->f1_serie+" "+sf1->f1_doc+" "+sf1->f1_fornece)
            ENDIF
            // importa o XML para dentro do banco
            dbselectarea("ZXM")
            DBOrderNickname("ZXM01")
            dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
            if found()
               reclock("ZXM",.f.)
            else
               reclock("ZXM",.t.)
            endif
            zxm->zxm_filial:=vFilial
            zxm->zxm_doc   :=vF1doc
            zxm->zxm_serie :=vF1Ser
            zxm->zxm_chvnfe:=vchave
            zxm->zxm_clifor:=vclifor
            zxm->zxm_xml   :=cXml
            zxm->zxm_datare:=sf1->f1_dtdigit
            zxm->zxm_dataem:=stod(vDemi)
            zxm->zxm_docfmt:=vNumNota
            zxm->zxm_serfmt:=vSerie
            msunlock()
            if .not. dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
               alert("Nota não gravada na ZXM, Avise o Machado!")
            endif
            n_xmlint:=n_xmlint+1
            // apaga o arquivo
            Ferase(cDirXml + aArq[nCount,1])
         ENDIF
      else
         // carta de correcao
         dbselectarea("ZXM")
         dbsetorder(2)  // filial+chave
         dbSeek(vFilial+vChave)
         ///*if found()
         //// nota ja escriturada, importa o XML para dentro do banco
         //reclock("ZXM",.t.)
         //zxm->zxm_filial:=vFilial
         //zxm->zxm_doc   :=vNumNota
         //zxm->zxm_serie :=vSerie
         //zxm->zxm_chvnfe:=vchave
         //zxm->zxm_clifor:=""
         //zxm->zxm_xml   :=cXml
         //zxm->zxm_datare:=dDatabase
         //zxm->zxm_dataem:=stod(vdEmi)
         //zxm->zxm_docfmt:=vNumNota
         //zxm->zxm_serfmt:=vSerie
         //msunlock()
         //
         //n_xmlint:=n_xmlint+1
         //// apaga o arquivo
         //Ferase(cDirXml + aArq[nCount,1])
         //else */
         // renomeia arquivo que ainda não pode ser integrado (nota não foi escriturada ainda)
         //===========================================================
         if left(aArq[nCount,1],5)<>"CCEHT"
            cArqDest := cDirXml + "CCEHT" + StrZero(Val(vCnpj),14) + "_" + vSerie + "_" + vNumNota +"_"+vDemi+".xml"
            vexto  :="xml"
            vestn  :="001"
            if file(cArqDest)
               do while .t.
                  if !file(cArqDest)
                     exit
                  endif
                  cArqDest :=strtran(carqDEST,vexto,vestn)
                  vexto  :=vestn
                  vestn  :=padl(val(vestn)+1,3,"0")
               enddo
            endif
            __CopyFile( cDirXml + aArq[nCount,1], cArqDest )
            Ferase(cDirXml + aArq[nCount,1])
            n_renom:=n_renom+1
         ENDIF
         //endif
      endif
   next
   alert("Concluído ")
   //memowrite("c:\serie.txt",serierr)
   cqr :="SELECT F1_DOC FROM SF1010 WHERE D_E_L_E_T_=' ' AND (F1_ESPECIE='NF- E' OR F1_ESPECIE='SPED ' OR F1_ESPECIE='CTE  ') AND F1_CHVNFE='' AND F1_DTDIGIT>='20091101'"
   cQuery:= ChangeQuery(cQr)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.T.)
   COUNT TO n_nfsemx
   dbselectarea("TMP")
   dbclosearea()
   cMemo:="Resumo do processamento :"+chr(13)+chr(10)
   cMemo+=" "+chr(13)+chr(10)
   cMemo+=" -Arquivos XML encontrados............: " +str(n_arqxml,4,0)+chr(13)+chr(10)
   cMemo+=" "+chr(13)+chr(10)
   cMemo+=" -Arquivos não integrados (renomeados): " +str(n_renom ,4,0)+chr(13)+chr(10)
   cMemo+=" "+chr(13)+chr(10)
   cMemo+=" -Arquivos INTEGRADOS.................: " +str(n_xmlint,4,0)+chr(13)+chr(10)
   cMemo+=" "+chr(13)+chr(10)
   cMemo+=" -Notas aguardando XML................: "  +str(n_nfsemx,4,0)+chr(13)+chr(10)
   cMemo+=" "+chr(13)+chr(10)
   oDlg2      := MSDialog():New( 174,280,491,975,"Resumo do Processo",,,.F.,,,,,,.T.,,,.T. )
   oMGet1     := TMultiGet():New( 008,008,{|u| If(PCount()>0,cMemo:=u,cMemo)},oDlg2,324,120,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   oDlg2:Activate(,,,.T.)
Return()
//============================================================================================
User Function GERXML
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU: GERXML
   //INICIO: 07/06/11
   //APL001: Exporta o XML da Nota de ZXM para arquivo.
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001: 12/01/18
   //=====================================================//
   Local   nn
   Local   aPerg:={}
   Private cPerg:= "GERXML    "
   //..             Ordem Pergunt            Variavl  Tipo  Tam  Dec   Var01        GSC
   aAdd( aPerg , { "01"  ,"Emitido    De..?" , "mv_ch1", "D"   ,6   ,0   ,"MV_PAR01" ,"G"})
   aAdd( aPerg , { "02"  ,"           Ate.?" , "mv_ch2", "D"   ,6   ,0   ,"MV_PAR02" ,"G"})
   aAdd( aPerg , { "03"  ,"CNPJ Emitente..?" , "mv_ch3", "C"   ,14  ,0   ,"MV_PAR03" ,"G"})
   aAdd( aPerg , { "04"  ,"Numero     De..?" , "mv_ch4", "C"   ,9   ,0   ,"MV_PAR04" ,"G"})
   aAdd( aPerg , { "05"  ,"           Ate.?" , "mv_ch5", "C"   ,9   ,0   ,"MV_PAR05" ,"G"})
   aAdd( aPerg , { "06"  ,"Serie      De..?" , "mv_ch6", "C"   ,3   ,0   ,"MV_PAR06" ,"G"})
   aAdd( aPerg , { "07"  ,"           Ate.?" , "mv_ch7", "C"   ,3   ,0   ,"MV_PAR07" ,"G"})
   aAdd( aPerg , { "08"  ,"Pasta Destino..?" , "mv_ch8", "C"   ,20  ,0   ,"MV_PAR08" ,"G"})
   aAdd( aPerg , { "09"  ,"Digitado   De..?" , "mv_ch9", "D"   ,6   ,0   ,"MV_PAR09" ,"G"})
   aAdd( aPerg , { "10"  ,"           Ate.?" , "mv_cha", "D"   ,6   ,0   ,"MV_PAR10" ,"G"})
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace  X1_GRUPO   With cPerg   , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08]
         MsUnlock()
      ENDIF
   Next
   pergunte(cPerg,.t.,"Exportação de XML de Fornecedor!")
   mv_par08:=alltrim(mv_par08)
   if right(mv_par08,1)<>"\"
      mv_par08:=mv_par08+"\"
   endif
   if !file(mv_par08+"*.*")
      alert("A pasta de destino não foi localizada !")
      return
   endif
   if !empty(mv_par04)
      mv_par04:=padl(alltrim(mv_par04),9,"0")
   endif
   if !empty(mv_par05)
      mv_par05:=padl(alltrim(mv_par05),9,"0")
   endif
   if !empty(mv_par06)
      mv_par06:=padl(alltrim(mv_par06),3,"0")
   endif
   if !empty(mv_par07)
      mv_par07:=padl(alltrim(mv_par07),3,"0")
   endif   
   if empty(MV_PAR03)
   	vcodcli:=''
   	vcodfor:=''
   else
	   vcodcli:=posicione("SA1",3,MV_PAR03,"A1_COD")
   	vcodfor:=posicione("SA2",3,MV_PAR03,"A2_COD")      
   endif	
   vfilial:=xFilial("ZXM")
   cQuery:="SELECT ZXM_CLIFOR, ZXM_SERFMT, ZXM_DOCFMT, ZXM_FILIAL, ZXM_CHVNFE FROM ZXM010 WHERE D_E_L_E_T_=' '"
   cQuery+=" AND ZXM_DATAEM>='"+DTOS(mv_par01)+"' AND ZXM_DATAEM<='"+DTOS(MV_PAR02)+"'"
   cQuery+=" AND ZXM_DATARE>='"+DTOS(mv_par09)+"' AND ZXM_DATARE<='"+DTOS(MV_PAR10)+"'"
   IF !empty(vCodFor) .or. !empty(vCodCli)
	   cQuery+=" AND ZXM_CLIFOR IN ('"+VCODFOR+"','"+VCODCLI+"')"
	endif   
   cQuery+=" AND ZXM_DOCFMT>='"+MV_PAR04+"' AND ZXM_DOCFMT<='"+MV_PAR05+"'"
   cQuery+=" AND ZXM_SERFMT>='"+MV_PAR06+"' AND ZXM_SERFMT<='"+MV_PAR07+"'"
   cQuery+=" AND ZXM_FILIAL='"+vFilial+"'"
   cQuery+=" ORDER BY ZXM_CLIFOR, ZXM_DOCFMT, ZXM_SERFMT"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   dbgotop()
   NUMEXP:=0
   DO WHILE !EOF()
      DBSELECTAREA("ZXM")
      DBOrderNickname("ZXM02")
      DBSEEK(TW1->ZXM_FILIAL+TW1->ZXM_CHVNFE)
      IF FOUND()                        
	      ArqDest:=upper(MV_PAR08+TW1->ZXM_CLIfor+"_"+TW1->ZXM_SERFMT+"_"+TW1->ZXM_DOCFMT+".xml")
         MEMOWRITE(ArqDest,ZXM->ZXM_XML)
	      NUMEXP+=1          
      ELSE
      	alert('Erro na exportação da chave :' +  TW1->ZXM_CHVNFE)
      ENDIF   
      DBSELECTAREA("TW1")
      DBSKIP()
   ENDDO
   ALERT("Foram exportados "+str(numexp,3,0)+" arquivos.")
   dbselectarea("TW1")
   dbclosearea()
return
//============================================================================================
User Function CONXML
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU: CONXML
   //INICIO: 09/06/11
   //APL001: Exibe o XML do fornecedor chamando do IExplorer
   //CHM001: Menu documento de entrada
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   //IF SF1->F1_FORMUL=="S"
   //   alert("É nossa NF ou Contra-Nota !")
   //   return
   //ENDIF
   alert('O XML será gravado na pasta C:\TEMP\ver_xml.xml')
   dbselectarea("ZXM")
   DBOrderNickname("ZXM01")
   dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
   if found()
      memowrite("c:\temp\ver_xml.xml",zxm->zxm_xml)
      winexec("C:\Arquivos de programas\Internet Explorer\iexplore.exe c:\temp\ver_xml.xml")
      dbselectarea("SF1")
      Return
   endif
   alert("Não Há XML registrado para esta nota !, procurando pela chave :")
   DBSETORDER(2)
   DBSEEK(SF1->F1_FILIAL+SF1->F1_CHVNFE)
   IF FOUND()
      memowrite("c:\temp\ver_xml.xml",ZXM->zxm_xml)
      winexec("C:\Arquivos de programas\Internet Explorer\iexplore.exe c:\temp\ver_xml.xml")
   ELSE
      alert("Não Localizado !")
   ENDIF
   dbselectarea("SF1")
Return
//============================================================================================
User Function SemXML
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU: SEMXML
   //INICIO:
   //APL001: Relatorio de notas de fornecedores sem XML
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Relação de notas (NF- E/SPED ) sem XML "
   Local cDesc2         := ""
   Local cDesc3         := ""
   Local cPict          := ""
   Local titulo        := "Notas Sem XML"
   Local nLin          := 80
   Local Cabec1        := space(10)+"Nota       Ser  Emissao   Digitaçã  For/Cli Nome                            Telefone"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local nn := 0
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "TRTXML"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "NFSEMXML  "
   Private aPerg   := {}
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "TRTXML"
   Private cString   := ""
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      aAdd( aPerg , { "01"  ,"Digitadas de........?" ,"mv_ch1", "D"   ,8  ,0   ,"MV_PAR01" ,"G","" })
      aAdd( aPerg , { "02"  ,"          Ate.......?" ,"mv_ch2", "D"   ,8  ,0   ,"MV_PAR02" ,"G","" })
      aAdd( aPerg , { "03"  ,"Fornecedor..........?" ,"mv_ch3", "C"   ,6  ,0   ,"MV_PAR03" ,"G","SA2" })
      aAdd( aPerg , { "04"  ,"Cliente   ..........?" ,"mv_ch4", "C"   ,6  ,0   ,"MV_PAR04" ,"G","SA1" })
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         Replace  X1_GRUPO   With cPerg   , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08] , X1_F3      With aPerg[nn,09]
         MsUnlock()
      Next
   endif
   IF !pergunte(cPerg,.T.,"Relação de NFs sem XML")
      RETURN .T.
   ENDIF
   cqr:="SELECT F1_DOC, F1_SERIE, F1_EMISSAO, F1_DTDIGIT, F1_FORNECE, F1_CHVNFE"
   cqr+=" FROM SF1010 F1"
   cqr+=" WHERE F1.D_E_L_E_T_=' ' AND (F1_ESPECIE='NF- E' OR F1_ESPECIE='SPED ' OR F1_ESPECIE='CTE  ') AND F1_FILIAL='"+XFILIAL("SF1")+"'"
   cqr+=" AND F1_CHVNFE='' AND F1_DTDIGIT>='"+DTOS(MV_PAR01)+"' AND F1_DTDIGIT<='"+DTOS(MV_PAR02)+"'"
   IF !EMPTY(MV_PAR03)
      cqr+=" AND "
      IF !EMPTY(MV_PAR04)
         cqr+="( "
      endif
      cqr+="F1_FORNECE='"+MV_PAR03+"'"
   ENDIF
   IF !EMPTY(MV_PAR04)
      IF !EMPTY(MV_PAR03)
         cqr+=" OR "
      ELSE
         cqr+=" AND "
      ENDIF
      cqr+="F1_FORNECE='"+MV_PAR04+"'"
      IF !EMPTY(MV_PAR03)
         cqr+=" )"
      ENDIF
   ENDIF
   cqr+=" ORDER BY F1_FORNECE, F1_DOC"
   cQuery := ChangeQuery(cQr)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.T.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU:
   //INICIO:
   //APL001:
   //CHM001: SEMXML()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOrdem
   DBSELECTAREA("TMP")
   DBGOTOP()
   SetRegua(RecCount())
   ctrl:=TMP->F1_FORNECE
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      DBSELECTAREA("SA2")
      DBSETORDER(1)
      DBSEEK(XFILIAL("SA2")+TMP->F1_FORNECE)
      IF FOUND()
         VNOME:=SA2->A2_NOME
         VFONE:=SA2->A2_DDD+" "+LEFT(SA2->A2_TEL,10)
         VCIDA:=SA2->A2_MUN
         VCNPJ:=SA2->A2_CGC
      ELSE
         DBSELECTAREA("SA1")
         DBSETORDER(1)
         DBSEEK(XFILIAL("SA1")+TMP->F1_FORNECE)
         VNOME:=SA1->A1_NOME
         VFONE:=SA1->A1_DDD+" "+LEFT(SA1->A1_TEL,10)
         VCIDA:=SA1->A1_MUN
         VCNPJ:=SA1->A1_CGC
      ENDIF
      DBSELECTAREA("TMP")
      If nLin > 60
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      if ctrl<>TMP->F1_FORNECE
         ctrl:=TMP->F1_FORNECE
         nlin:=nlin+1
         loop
      endif
      @NLIN,005 PSAY TMP->F1_DOC
      @NLIN,016 PSAY TMP->F1_SERIE
      @NLIN,021 PSAY STOD(TMP->F1_EMISSAO)
      @NLIN,031 PSAY STOD(TMP->F1_DTDIGIT)
      @NLIN,041 PSAY TMP->F1_FORNECE
      @NLIN,049 PSAY LEFT(VNOME,30)
      @NLIN,081 PSAY VFONE
      @NLIN,098 PSAY LEFT(VCIDA,20)
      @NLIN,120 PSAY VCNPJ
      nLin := nLin + 1
      dbSkip()
   EndDo
   DBSELECTAREA("TMP")
   DBCLOSEAREA()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
RETURN
//============================================================================================
User Function xmlman
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU: XMLMAN
   //INICIO: 01/03/2012
   //APL001: Importa o XML para nota manualmente, sem validação de sistema (na marra)
   //CHM001: menu principal
   //DEP001: integra, carganf, cargaxm, filtranf, xtrxml
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cespnfsel  := Space(5)
   Private cfornfsel  := Space(6)
   Private ccgcnfsel  := Space(14)
   Private cFILNFsel  := Space(2)
   Private ccgdxmsel  := Space(14)
   Private ccgexmsel  := Space(14)
   Private cpesqnota  := Space(9)
   Private csernfsel  := Space(3)
   Private cserxmsel  := Space(3)
   Private cnumnfsel  := Space(9)
   Private cnumxmsel  := Space(9)
   Private ccfrnfsel  := Space(6)
   Private cNMexmsel  := Space(20)
   Private cNMdxmsel  := Space(20)
   Private cCodForn   := Space(6)
   Private vchave   := ""
   Private nIxm:=1
   Private nInf:=1
   Define Font _oFont8 Name "Courier New" Size 0, -11
   SetPrvt("oDlg1","oGrp1","oGrp2","oGrp3","oGrp4","oLBox1","oLBox2","oBtn1","oBtn2","oBtn3","oBtn4")
   SetPrvt("oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oSay8","oSay9","oSay10","oSay11","oSay12","oSay13","oSay14")
   SetPrvt("oGet1","oGet2","oGet3","oGet4","oGet5","oGet6","oGet7","oGet8","oGet9","oGet10","oGet11","oGet12","oGet13","oGet14")
   LsXm:={}
   aArq:={}
   nIxm:=1
   aArq:={}
   LsNf   :={   "NumNota  |Ser|Dt.Digit|Espec|Valor     |Emitente  |C.N.P.J.    |Fl|Cd.For"}
   aadd(LsNf, "---------|---|--------|-----|----------|----------|--------------|--|------")
   //         "123456789|123|88/88/88|12345|999,999,99|1234567890|12345678901234|11|S00237"
   //          123456789012345678901234567890123456789012345678901234567890123456789012345
   //                   1         2         3         4         5         6         7
   nInf:=3
   cDirXML:=GetMv("HT_XMLTMP")
   If !File(cDirXml+"*.*")
      alert("Erro na Abertura da Pasta!"+Chr(13)+Chr(10)+"Caminho Inválido")
      Return()
   EndIf
   If !File(cDirXml+"*.XML*")
      alert("Sem Arquivos Xml na Pasta!")
      Return()
   EndIf
   dir_xml(.f.)
   oDlg1      := MSDialog():New( 088,232,698,1243,"Importa XML Manualmente - Sem Validação",,,.F.,,,,,,.T.,,,.T. )
   oGrp1      := TGroup():New( 008,012,296,168,"Notas No Protheus"     ,oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrp2      := TGroup():New( 008,332,296,500,"XML Disponiveis"      ,oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrp3      := TGroup():New( 144,172,280,328,"Informações no XML Selecionado" ,oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrp4      := TGroup():New( 008,172,140,328,"Dados da Nota Selecionada"   ,oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1      := TSay():New( 024,024,{||"Numero"}     ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
   oSay2      := TSay():New( 036,024,{||"Fornecedor"} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
   oLBox1     := TListBox():New( 048,016,{|u|if(Pcount()>0,nInF:=u,nInF)},LsNf,148,232,,oGrp1,,CLR_BLACK,CLR_WHITE,.T.,,{||cargaNf()},_oFont8,"",,,,,,, )
   oLBox2     := TListBox():New( 020,336,{|w|if(Pcount()>0,NiXm:=w,nIxM)},LsXm,160,256,,oGrp2,,CLR_BLACK,CLR_WHITE,.T.,,{||cargaXm()},_oFont8,"",,,,,,, )
   oGet1      := TGet():New( 024,060,{|u| If(PCount()>0,cpesqnota:=u,cpesqnota)},oGrp1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cpesqnota",,)
   oGet2      := TGet():New( 036,060,{|u| If(PCount()>0,ccodforn:=u,ccodforn)}  ,oGrp1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA2","ccodforn",,)
   // dados do xml
   oSay3      := TSay():New( 164,180,{||"Numero"}       ,oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay4      := TSay():New( 180,180,{||"Serie"}        ,oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay5      := TSay():New( 196,180,{||"CNPJ Emitente"}    ,oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oSay6      := TSay():New( 212,180,{||"Razao Social"}     ,oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oSay7      := TSay():New( 228,180,{||"CNPJ Destinatario"},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oSay8      := TSay():New( 244,180,{||"Razao Social"}     ,oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oGet3      := TGet():New( 164,232,{|u| If(PCount()>0,cnumxmsel:=u,cnumxmsel)},oGrp3,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cnumxmsel",,)
   oGet4      := TGet():New( 180,232,{|u| If(PCount()>0,cserxmsel:=u,cserxmsel)},oGrp3,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cserxmsel",,)
   oGet5      := TGet():New( 196,232,{|u| If(PCount()>0,ccgexmsel:=u,ccgexmsel)},oGrp3,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","ccgexmsel",,)
   oGet6      := TGet():New( 212,232,{|u| If(PCount()>0,cNMexmsel:=u,cNMexmsel)},oGrp3,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNMexmsel",,)
   oGet7      := TGet():New( 228,232,{|u| If(PCount()>0,ccgdxmsel:=u,ccgdxmsel)},oGrp3,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","ccgdxmsel",,)
   oGet8      := TGet():New( 244,232,{|u| If(PCount()>0,cNMdxmsel:=u,cNMdxmsel)},oGrp3,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNMdxmsel",,)
   // dados da nota
   oSay9      := TSay():New( 036,184,{||"Numero"}      ,oGrp4,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay10     := TSay():New( 052,184,{||"Serie"}       ,oGrp4,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay11     := TSay():New( 068,184,{||"Especie"}      ,oGrp4,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay12     := TSay():New( 084,184,{||"Fornecedor"}    ,oGrp4,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay13     := TSay():New( 100,184,{||"CNPJ"}        ,oGrp4,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay14     := TSay():New( 116,184,{||"Filial da NF"} ,oGrp4,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet9      := TGet():New( 036,232,{|u| If(PCount()>0,cnumnfsel:=u,cnumnfsel)},oGrp4,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cnumnfsel",,)
   oGet10     := TGet():New( 052,232,{|u| If(PCount()>0,csernfsel:=u,csernfsel)},oGrp4,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","csernfsel",,)
   oGet11     := TGet():New( 068,232,{|u| If(PCount()>0,cespnfsel:=u,cespnfsel)},oGrp4,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cespnfsel",,)
   oGet12     := TGet():New( 084,232,{|u| If(PCount()>0,cfornfsel:=u,cfornfsel)},oGrp4,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfornfsel",,)
   oGet13     := TGet():New( 100,232,{|u| If(PCount()>0,ccgcnfsel:=u,ccgcnfsel)},oGrp4,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","ccgcnfsel",,)
   oGet14     := TGet():New( 116,232,{|u| If(PCount()>0,cfilnfsel:=u,cfilnfsel)},oGrp4,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfilnfsel",,)
   oBtn1      := TButton():New( 024,112,"Filtra"   ,oGrp1,{||filtranf()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 280,404,"Seleciona",oGrp2,{||cargaXm() },037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 280,064,"Seleciona",oGrp1,{||carganf() },037,012,,,,.T.,,"",,,,.F. )
   oBtn4      := TButton():New( 284,232,"Integra"  ,oDlg1,{||integra() },037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
Return
//**************************************************************************************************
static function integra
   local cerro:=""
   aXml:=aArq[olbox2:nAt]
   if empty(aXml[1])
      alert( "Selecione um arquivo")
      return
   EndIf
   if empty(cnumnfsel)
      alert( "Selecione uma nota")
      return
   EndIf
   If (nXml := FOpen(cDirXml+AllTrim(aXml[1]),16)) < 0
      Aviso( "Atencao", "Nao foi possivel abrir arquivo", {"OK"},,aXml[1])
      return
   EndIf
   cXml := FReadStr(nXml,aXml[2])
   FClose(nXml)
   oXML := XmlParser( cXml,"_",@cErro,"" )
   If !Empty(cErro)
      Aviso( "Atencao", "Arquivo corrompido :", {"OK"},,aXml[1])
      Return(.F.)
   EndIf
   //--------------------------------------------
   // verifica se Retorno XmlParser foi valido
   If ValType(oXml) <> "O"
      Iw_MsgBox("Arquivo: " + AllTrim(aXml[1]) + ", Não é um arquivo .Xml Válido.","Erro na Leitura Arquivo .Xml","INFO")
      Return
   EndIf
   dbselectarea("SF1")
   dbsetorder(1) // FILIAL+DOC+SERIE+FORNECE
   dbseek(cfilnfsel+cnumnfsel+csernfsel+ccfrnfsel)
   if !found()
      alert("Nota Não localizada !")
      return
   endif
   if empty(SF1->F1_CHVNFE) .or. SF1->F1_CHVNFE<>vchave
      RecLock("SF1",.F.)
      SF1->F1_CHVNFE := vchave
      SF1->F1_MOTORIS:= "XML em "+dtoc(date())
      MsUnLock()
   endif
   ltudook:=.t.
   dbselectarea("SFT")
   dbsetorder(1)   // FILIAL+TIPOMOV+SERIE+NFISCAL+CLIEFOR
   dbseek(sf1->f1_filial+"E"+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece)
   IF FOUND()
      do while !eof() .and. ;
         ((sf1->f1_filial+"E"+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece)==(sft->ft_filial+"E"+sft->ft_serie+sft->ft_nfiscal+sft->ft_cliefor))
         RecLock("SFT",.F.)
         SFT->FT_CHVNFE := vchave
         MsUnLock()
         dbskip()
      enddo
   ELSE
      ALERT("chvnfe 802 NÃO AJUSTADA EM SFT, AVISE MACHADO !")
      ltudook:=.f.
      ALERT(sf1->f1_filial+" "+sf1->f1_serie+" "+sf1->f1_doc+" "+sf1->f1_fornece)
   ENDIF
   dbselectarea("SF3")
   dbsetorder(5)   // FILIAL+SERIE+NFISCAL+CLIEFOR
   dbseek(sf1->f1_filial+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece)
   IF FOUND()
      RecLock("SF3",.F.)
      SF3->F3_CHVNFE := vchave
      MsUnLock()
   else
      ALERT("SF3 815 NAO AJUSTADO AVISE MACHADO")
      ltudook:=.f.
      ALERT(sf1->f1_filial+" "+sf1->f1_serie+" "+sf1->f1_doc+" "+sf1->f1_fornece)
   endif
   if ltudook
      dbselectarea("ZXM")
      DBOrderNickname("ZXM01")
      dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
      if found()
         reclock("ZXM",.f.)
      else
         reclock("ZXM",.t.)
      endif
      zxm->zxm_filial:=sf1->f1_Filial
      zxm->zxm_doc   :=sf1->f1_doc
      zxm->zxm_serie :=sf1->f1_serie
      zxm->zxm_chvnfe:=vchave
      zxm->zxm_clifor:=sf1->f1_fornece
      zxm->zxm_xml   :=cXml
      zxm->zxm_datare:=sf1->f1_dtdigit
      zxm->zxm_dataem:=sf1->f1_emissao
      zxm->zxm_docfmt:=padl(alltrim(sf1->f1_doc),9,"0")
      zxm->zxm_serfmt:=padl(alltrim(sf1->f1_serie),3,"0")
      msunlock()
      IF FILE(cDirXml + lsXM[oLbox2:nAt])
         Ferase(cDirXml + lsXM[oLbox2:nAt])
      endif
      alert("Integrado")
   else
      alert("Mantive o arquivo na pasta")
   ENDIF
   oLbox2:Reset()
   dir_xml(.t.)
   filtranf()
   oLBox1:Refresh()
   oLBox2:Refresh()
return
//**************************************************************************************************
static function carganf
   cnumnfsel:=substr(lsnf[oLbox1:nAt],01,09)
   csernfsel:=substr(lsnf[oLbox1:nAt],11,03)
   cespnfsel:=substr(lsnf[oLbox1:nAt],24,05)
   cfornfsel:=substr(lsnf[oLbox1:nAt],41,10)
   ccgcnfsel:=substr(lsnf[oLbox1:nAt],52,14)
   cfilnfsel:=substr(lsnf[oLbox1:nAt],67,02)
   ccfrnfsel:=substr(lsnf[oLbox1:nAt],70,06)
return
//**************************************************************************************************
static function filtranf
   //=======================================================================================================
   // PARA O CORRETO FUNCIONAMENTO DESTA FUNÇÃO A DATA DE DIGITAÇÃO DEVE SER MONTADA COM 2 DIGITOS NO ANO.
   //=======================================================================================================
   oLbox1:Reset()
   alvo:=alltrim(cpesqnota)
   // PESQUISA COMO NOTA DE ENTRADA COMUM
   cqr:="SELECT F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_DTDIGIT, F1_ESPECIE, F1_VALBRUT, A2_NREDUZ, A2_CGC"
   CQR+=" FROM SF1010 F1, SA2010 A2 WHERE F1.D_E_L_E_T_=' ' AND A2.D_E_L_E_T_=' '"
   CQR+=" AND F1_DOC LIKE '%"+ALVO+"' AND F1_CHVNFE='' AND F1_FORNECE=A2_COD"
   if !empty(cCodForn)
      CQR+=" AND F1_FORNECE='"+cCodForn+"'"
   endif
   CQR+=" ORDER BY F1_DTDIGIT"
   cQuery := ChangeQuery(cQr)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.T.)
   COUNT TO n_nfsemx
   dbselectarea("TMP")
   DBGOTOP()
   if LEN(dtoc(stod(tmp->f1_dtdigit)))==10                       
      // tratamento para 2 e 4 numeros no ano - machado 29/01/18
      ALERT('Ajuste seu formato de data para 2 dígitos no ano !')
   endif   
   DO WHILE !EOF()
      F1DTDIGIT:=dtoc(stod(tmp->f1_dtdigit))
      oLBox1:Insert(tmp->f1_doc+"|"+tmp->f1_serie+"|"+F1DTDIGIT+"|"+TMP->F1_ESPECIE+"|"+;
      transform(tmp->f1_valbrut,"@E 999,999.99")+"|"+left(TMP->A2_NREDUZ,10)+"|"+TMP->A2_CGC+"|"+TMP->F1_FILIAL+"|"+;
      TMP->F1_FORNECE)
      dbskip()
   ENDDO
   dbselectarea("TMP")
   dbclosearea()
   // PESQUISA CONSIDERANDO DEVOLUCAO DE VENDA
   cqr:="SELECT F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_DTDIGIT, F1_ESPECIE, F1_VALBRUT, A1_NREDUZ, A1_CGC"
   CQR+=" FROM SF1010 F1, SA1010 A1 WHERE F1.D_E_L_E_T_=' ' AND A1.D_E_L_E_T_=' '"
   CQR+=" AND F1_DOC LIKE '%"+ALVO+"' AND F1_CHVNFE='' AND F1_FORNECE=A1_COD"
   CQR+=" ORDER BY F1_DTDIGIT"
   cQuery := ChangeQuery(cQr)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.T.)
   COUNT TO n_nfsemx
   dbselectarea("TMP")
   DBGOTOP()
   DO WHILE !EOF()    
      F1DTDIGIT:=dtoc(stod(tmp->f1_dtdigit))
      oLBox1:Insert(tmp->f1_doc+"|"+tmp->f1_serie+"|"+F1DTDIGIT+"|"+TMP->F1_ESPECIE+"|"+;
      transform(tmp->f1_valbrut,"@E 999,999.99")+"|"+left(TMP->A1_NREDUZ,10)+"|"+TMP->A1_CGC+"|"+TMP->F1_FILIAL+"|"+;
      TMP->F1_FORNECE)
      dbskip()
   ENDDO
   dbselectarea("TMP")
   dbclosearea()
return
//**************************************************************************************************
static function cargaxm
   // HÁ TRECHO SEMELHANTE EM TRTXML.PRW
   // 06/03/2012 - MACHADO
   Local cErro:=""
   if oLbox2:nAt<=0
      return
   endif
   aXml := aArq[oLbox2:nAt]
   If (nXml := FOpen(cDirXml+AllTrim(aXml[1]),16)) < 0
      Aviso( "Atencao", "Nao foi possivel abrir arquivo", {"OK"},,aXml[1])
      Return
   EndIf
   cXml := FReadStr(nXml,aXml[2])
   FClose(nXml)
   oXML := XmlParser( cXml,"_",@cErro,"" )
   If !Empty(cErro)
      Aviso( "Atencao", "Arquivo corrompido :", {"OK"},,aXml[1])
      Return(.F.)
   EndIf
   If ValType(oXml) <> "O"
      Iw_MsgBox("Arquivo: " + AllTrim(aXml[1]) + ", Não é um arquivo .Xml Válido.","Erro na Leitura Arquivo .Xml","INFO")
      Return
   EndIf
   //--------------------------------------------
   // extrai dados do XML
   retxml:=u_xtrxml(oXml, .t.)
   cNumXmSel:=RetXml[01]
   cSerXmSel:=RetXml[02]
   cCgeXMSel:=RetXml[03]
   cCgdXmSel:=RetXml[04]
   vChave  :=RetXml[05]
   vdEmi   :=RetXml[08]
   cNMexmsel:=RetXml[10]
   cNMdxmsel:=RetXml[11]
   cIEEmit  :=RetXml[12]
return
//**************************************************************************************************
static function dir_xml(pAtualiza)
   LsXm:={}
   nIxm:=1
   aArq:={}
   aArq:=Directory(cDirXml+"*.XML")
   aArq:=asort(aArq,,,{|a,b|a[1]<b[1]})
   aeval(aArq,{|X| aadd(LsXm,x[1])})
   if patualiza
      oLBox2:Reset()
      oLBox2:= TListBox():New( 020,336,{|w|if(Pcount()>0,NiXm:=w,nIxM)},LsXm,160,256,,oGrp2,,CLR_BLACK,CLR_WHITE,.T.,,{||cargaXm()},_oFont8,"",,,,,,, )
   endif
return
//**************************************************************************************************
user function xtrxml(poXML, pmanual)
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU: XTRXML
   //INICIO: 12/03/2012
   //APL001: Extrai dados princiais de um XML
   //CHM001: TRTXML, XMLMAN, CARGAXM e outras
   //DEP001:
   //PAR001: pxml = objeto xml
   //ALT001:
   // retorna vetor. Se operação mal sucedida retorno[1]:="" caso contrario o conteudo do vetor é :
   // 01 F1_DOC  numero do documento formatado com 9 posições
   // 02 F1_SERIE  série do documento formatado com 3 posições
   // 03 A2_CGC  cnpj do emitente do documento
   // 04     cnpj do destinatario noc aso de CTRe
   // 05 F1_CHVNFE chave do xml
   // 06 F1_VALBRUT valor total do documento
   // 07 oDet   Objeto com detalhes dos itens do XML
   // 08 F1_EMISSAO  data de emissao do XML (yyyymmdd)
   // 09 F1_FILIAL   filial a que pertence o XML se identificavel
   // 10             Nome do emitente
   // 11             Nome do Destinatario/Tomador
   //=====================================================//
   Local cAlias
   Local nRegistro
   local tipos:={}
   static aEmp
   if aEmp==NIL
      aEmp:={}
      cAlias := Alias()
      dbSelectArea("SM0")
      nRegistro := Recno()
      dbgotop()
      aEmp:={}
      do while !eof()
         aadd(aEmp,{sm0->m0_codfil,sm0->m0_cgc, alltrim(sm0->m0_insc)})
         dbskip()
      enddo
      dbGoto(nRegistro)
      if !empty(cAlias)
         dbSelectArea( cAlias )
      endif
   endif
   aObj_Xml := ClassDataArr(poXml)
   //       01 02 03 04 05 06 07 08 09 10 11 12
   aretxml :={"","","","","","","","","","","",""}
   If Ascan(aObj_Xml,{|x| Upper(x[1]) == "_NFEPROC" }) > 0
      aRetXml[01] :=     padl(poXml:_nfeProc:_NFe:_infNFe:_ide:_nNF:TEXT,9,"0")
      aRetXml[02] :=     padl(poXml:_nfeProc:_NFe:_infNFe:_ide:_serie:TEXT,3,"0")
      aRetXml[03] :=     	  poXml:_nfeProc:_NFe:_infNFe:_emit:_CNPJ:TEXT
      aRetXml[12] :=          poXml:_nfeProc:_NFe:_infNFe:_emit:_IE:TEXT  // gilberto 10/11/14
      aRetXml[04] :=          poXml:_nfeProc:_NFe:_infNFe:_dest:_CNPJ:TEXT
      aRetXml[05] :=   substr(poXml:_nfeProc:_NFe:_infNFe:_id:TEXT,4,44)
      aRetXml[06] :=      val(poXml:_nfeProc:_NFe:_infNFe:_total:_ICMSTot:_vNF:TEXT)
      aRetXml[07] :=          poXml:_NFEPROC:_NFE:_INFNFE:_Det
      htdest:= poXml:_nfeProc:_NFe:_infNFe:_dest
      if type("htdest:_IE")<>"U"
         htie  :=poXml:_nfeProc:_NFe:_infNFe:_dest:_IE:TEXT  // gilberto 08/12/16 validar IE do destinatario (nós)
      else
         htie:=""
      endif
      htdata:=poXml:_NFEPROC:_NFE:_INFNFE:_IDE
      if type("htdata:_dEmi")<>"U"
         // tag versao 2.0
         aRetXml[08] :=u_pmsonum(     poXml:_NFEPROC:_NFE:_INFNFE:_ide:_dEmi:TEXT) // 2014-06-20
      elseif type("htdata:_dhEmi")<>"U"
         // tag versao 3.1
         aRetXml[08] :=u_pmsonum(left(poXml:_NFEPROC:_NFE:_INFNFE:_ide:_dhEmi:TEXT,10))  //2014-06-20T00:00:00-03:00
      else
         aRetXml[08]:="1111-11-11"
         alert("Não foi possivel extrair a data do XML; usando "+aRetXml[08])
      endif
      FilialNum :=ascan(aEmp,{|x|x[2]==aRetXml[04]          })
      if FilialNum==0
         Alert("O XML não Nos Pertence !")
         aRetXml[01] :=""
      else
         if val(aEmp[FilialNum][03])<>val(htie) .and. !empty(htie)  // val() em 22/12/16 para admitir IE sem zeros a esquerda (martiele)
            Alert("IE Dest Incompatível com CNPJ !")
            aRetXml[01] :=""
         else
            aRetXml[09] :=aEmp[FilialNum][1]
         endif
      endif
      aRetXml[10] :=alltrim(left(poXml:_NFEPROC:_NFE:_INFNFE:_emit:_xNome:TEXT,10))
      aRetXml[11] :=alltrim(left(poXml:_NFEPROC:_NFE:_INFNFE:_dest:_xNome:TEXT,10))
   ELSEif Ascan(aObj_Xml,{|x| Upper(x[1]) == "_NFE" }) > 0
      aRetXml[01] :=     padl(poXml:_NFe:_infNFe:_ide:_nNF:TEXT,9,"0")
      aRetXml[02] :=     padl(poXml:_NFe:_infNFe:_ide:_serie:TEXT,3,"0")
      aRetXml[03] :=          poXml:_NFe:_infNFe:_emit:_CNPJ:TEXT
      aRetXml[12] :=    poXml:_NFe:_infNFe:_emit:_IE:TEXT  // gilberto 10/11/14
      aRetXml[04] :=          poXml:_NFe:_infNFe:_dest:_CNPJ:TEXT
      aRetXml[05] :=   substr(poXml:_NFe:_infNFe:_id:TEXT,4,44)
      aRetXml[06] :=      val(poXml:_NFe:_infNFe:_total:_ICMSTot:_vNF:TEXT)
      aRetXml[07] :=          poXml:_NFE:_INFNFE:_Det
      htdest:= poXml:_NFe:_infNFe:_dest
      if type("htdest:_IE")<>"U"
         htie  :=poXml:_NFe:_infNFe:_dest:_IE:TEXT  // gilberto 08/12/16 validar IE do destinatario (nós)
      else
         htie:=""
      endif
      htdata:=poXml:_NFE:_INFNFE:_IDE
      if type("htdata:_dEmi")<>"U"
         // tag versao 2.0
         aRetXml[08] :=u_pmsonum(     poXml:_NFE:_INFNFE:_ide:_dEmi:TEXT) // 2014-06-20
      elseif type("htdata:_dhEmi")<>"U"
         // tag versao 3.1
         aRetXml[08] :=u_pmsonum(left(poXml:_NFE:_INFNFE:_ide:_dhEmi:TEXT,10))  //2014-06-20T00:00:00-03:00
      else
         aRetXml[08]:="1111-11-11"
         alert("Não foi possivel extrair a data do XML; usando "+aRetXml[08])
      endif
      FilialNum:=ascan(aEmp,{|x|x[2]==aRetXml[04]})
      if FilialNum==0
         Alert("O XML não Nos Pertence !")
         aRetXml[01] :=""
      else
         if aEmp[FilialNum][03]<>htie .and. !empty(htie)
            Alert("IE Dest Incompatível com CNPJ !")
            aRetXml[01] :=""
         else
            aRetXml[09] :=aEmp[FilialNum][1]
         endif
      endif
      aRetXml[10]   :=alltrim(left(poXml:_NFE:_INFNFE:_emit:_xNome:TEXT,10))
      aRetXml[11]   :=alltrim(left(poXml:_NFE:_INFNFE:_dest:_xNome:TEXT,10))
   ELSEIf Ascan(aObj_Xml,{|x| Upper(x[1]) == "_CTEPROC" }) > 0
      aRetXml[01] 	:=	padl(poXml:_cteProc:_CTe:_infCTe:_ide:_nCT:TEXT,9,"0")
      aRetXml[02] 	:=	padl(poXml:_cteProc:_CTe:_infCTe:_ide:_serie:TEXT,3,"0")
      aRetXml[03] 	:=	poXml:_cteProc:_CTe:_infCTe:_emit:_CNPJ:TEXT
      aRetXml[12] 	:=	poXml:_cteProc:_CTe:_infCTe:_emit:_IE:TEXT // gilberto 10/11/14
      oDdDest		:=	poXml:_cteProc:_CTe:_infCTe:_dest
      ovPrest		:=	poXml:_cteProc:_CTe:_infCTe:_vPrest
      If Type("oddDest:_CNPJ")<>"U"
         aRetXml[04]   :=   poXml:_cteProc:_CTe:_infCTe:_dest:_CNPJ:TEXT
      else
         aRetXml[04]   :=   poXml:_cteProc:_CTe:_infCTe:_dest:_CPF:TEXT
      EndIf
      
      //vcgcR       :=  IIF(AllTrim(TYPE("poXml:_cteProc:_CTe:_infCTe:_rem:_CNPJ:TEXT"))=="C", poXml:_cteProc:_CTe:_infCTe:_rem:_CNPJ:TEXT, '')
      oRem 			:=	poXml:_CTEPROC:_CTE:_INFCTE:_REM
      vcgcR      	:= 	IIF(TYPE("oRem:_CNPJ:TEXT")=="C", oRem:_CNPJ:TEXT, "")
      
      aRetXml[05] 	:= 	substr(poXml:_cteProc:_CTe:_infCTe:_id:TEXT,4,44)
      v1:=if(type("ovPrest:_vTPrest")<>"U",val(poXml:_cteProc:_CTe:_infCTe:_vPrest:_vTPrest:TEXT),0)
      v2:=if(type("ovPrest:_vRec")<>"U" ,val(poXml:_cteProc:_CTe:_infCTe:_vPrest:_vRec:TEXT),0)
      aRetXml[06] :=max(v1,v2)
      aRetXml[08] :=u_pmsonum(left(poXml:_CTEPROC:_CTE:_INFCTE:_ide:_dhEmi:TEXT,10))
      oTemp     :=       poXml:_cteProc:_CTe:_infCTe:_ide
      if pmanual
         aRetXml[09] :="99"
      ELSE
      	vToma3:=""                  
      	If Type("oTemp:_toma3")<>"U"
      	   vToma3:=poXml:_cteProc:_CTe:_infCTe:_ide:_toma3:_toma:TEXT
      	elseif Type("oTemp:_toma03")<>"U"                            
	      	vToma3:=poXml:_cteProc:_CTe:_infCTe:_ide:_toma03:_toma:TEXT
	      endif	
         If !empty(vToma3)
            if vToma3=="0"
               // frete por conta do remetente
               xemp:=ascan(aEmp,{|x|x[2]==vcgcR})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            else
               // frete por conta do destinatario
               xemp:=ascan(aEmp,{|x|x[2]==aRetXml[04]})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            endif
         else
            if poXml:_cteProc:_CTe:_infCTe:_ide:_toma4:_toma:TEXT=="4"
               xemp:=ascan(aEmp,{|x|x[2]==poXml:_cteProc:_CTe:_infCTe:_ide:_toma4:_cnpj:TEXT})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            ELSE
               ALERT("erro na avalização do cte")
               aRetXml[09]:="99"
            endif
         endif
      ENDIF
      aRetXml[10] := alltrim(left( poXml:_CTEPROC:_CTE:_INFCTE:_emit:_xNome:TEXT,10))
   ELSEIf Ascan(aObj_Xml,{|x| Upper(x[1]) == "_PROCCTE" }) > 0 // 05/12/2016
      aRetXml[01] :=padl(poXml:_procCte:_CTe:_infCTe:_ide:_nCT:TEXT,9,"0")
      aRetXml[02] :=padl(poXml:_procCte:_CTe:_infCTe:_ide:_serie:TEXT,3,"0")
      aRetXml[03] :=     poXml:_procCte:_CTe:_infCTe:_emit:_CNPJ:TEXT
      aRetXml[12] :=poXml:_procCte:_CTe:_infCTe:_emit:_IE:TEXT // gilberto 10/11/14
      oDdDest:=poXml:_procCte:_CTe:_infCTe:_dest
      ovPrest:=poXml:_procCte:_CTe:_infCTe:_vPrest
      If Type("oddDest:_CNPJ")<>"U"
         aRetXml[04]   :=   poXml:_procCte:_CTe:_infCTe:_dest:_CNPJ:TEXT
      else
         aRetXml[04]   :=   poXml:_procCte:_CTe:_infCTe:_dest:_CPF:TEXT
      EndIf
      vcgcR      :=               poXml:_procCte:_CTe:_infCTe:_rem:_CNPJ:TEXT
      aRetXml[05] :=        substr(poXml:_procCte:_CTe:_infCTe:_id:TEXT,4,44)
      v1:=if(type("ovPrest:_vTPrest")<>"U",val(poXml:_procCte:_CTe:_infCTe:_vPrest:_vTPrest:TEXT),0)
      v2:=if(type("ovPrest:_vRec")<>"U" ,val(poXml:_procCte:_CTe:_infCTe:_vPrest:_vRec:TEXT),0)
      aRetXml[06] :=max(v1,v2)
      aRetXml[08] :=u_pmsonum(left(poXml:_PROCCTE:_CTE:_INFCTE:_ide:_dhEmi:TEXT,10))
      oTemp     :=       poXml:_procCte:_CTe:_infCTe:_ide
      if pmanual
         aRetXml[09] :="99"
      ELSE                    
      	vToma3:=""                  
      	If Type("oTemp:_toma3")<>"U"
      	   vToma3:=poXml:_cteProc:_CTe:_infCTe:_ide:_toma3:_toma:TEXT
      	elseif Type("oTemp:_toma03")<>"U"                            
	      	vToma3:=poXml:_cteProc:_CTe:_infCTe:_ide:_toma03:_toma:TEXT
	      endif	
         If !empty(vToma3)
            if vToma3=="0"
               // frete por conta do remetente
               xemp:=ascan(aEmp,{|x|x[2]==vcgcR})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            else
               // frete por conta do destinatario
               xemp:=ascan(aEmp,{|x|x[2]==aRetXml[04]})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            endif
         else
            if poXml:_procCte:_CTe:_infCTe:_ide:_toma4:_toma:TEXT=="4"
               xemp:=ascan(aEmp,{|x|x[2]==poXml:_procCte:_CTe:_infCTe:_ide:_toma4:_cnpj:TEXT})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            ELSE
               ALERT("erro na avalização do cte")
               aRetXml[09]:="99"
            endif
         endif
      ENDIF
      aRetXml[10] := alltrim(left( poXml:_PROCCTE:_CTE:_INFCTE:_emit:_xNome:TEXT,10))
   ELSEIf Ascan(aObj_Xml,{|x| Upper(x[1]) == "_CTE" }) > 0
      aRetXml[01] :=padl(poXml:_CTe:_infCTe:_ide:_nCT:TEXT,9,"0")
      aRetXml[02] :=padl(poXml:_CTe:_infCTe:_ide:_serie:TEXT,3,"0")
      aRetXml[03] :=     poXml:_CTe:_infCTe:_emit:_CNPJ:TEXT
      aRetXml[12] :=poXml:_CTe:_infCTe:_emit:_IE:TEXT // gilberto 10/11/14
      oDdDest:=poXml:_CTe:_infCTe:_dest
      ovPrest:=poXml:_CTe:_infCTe:_vPrest
      If Type("oddDest:_CNPJ")<>"U"
         aRetXml[04]:=   poXml:_CTe:_infCTe:_dest:_CNPJ:TEXT
      else
         aRetXml[04]:=   poXml:_CTe:_infCTe:_dest:_CPF:TEXT
      EndIf
      vcgcR      :=               poXml:_CTe:_infCTe:_rem:_CNPJ:TEXT
      aRetXml[05] :=        substr(poXml:_CTe:_infCTe:_id:TEXT,4,44)
      v1:=if(type("ovPrest:_vTPrest")<>"U",val(poXml:_cteProc:_CTe:_infCTe:_vPrest:_vTPrest:TEXT),0)
      v2:=if(type("ovPrest:_vRec")<>"U" ,val(poXml:_cteProc:_CTe:_infCTe:_vPrest:_vRec:TEXT),0)
      aRetXml[06] :=max(v1,v2)
      aRetXml[08] :=u_pmsonum(left(poXml:_CTE:_INFCTE:_ide:_dhEmi:TEXT,10))
      oTemp     :=             poXml:_CTe:_infCTe:_ide
      if pmanual
         aRetXml[09] :="99"
      ELSE                    
      	vToma3:=""                  
      	If Type("oTemp:_toma3")<>"U"
      	   vToma3:=poXml:_cteProc:_CTe:_infCTe:_ide:_toma3:_toma:TEXT
      	elseif Type("oTemp:_toma03")<>"U"                            
	      	vToma3:=poXml:_cteProc:_CTe:_infCTe:_ide:_toma03:_toma:TEXT
	      endif	
         If !empty(vToma3)
            if vToma3=="0"
               // frete por conta do remetente
               xemp:=ascan(aEmp,{|x|x[2]==vcgcR})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            else
               // frete por conta do destinatario
               xemp:=ascan(aEmp,{|x|x[2]==aRetXml[04]})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            endif
         else
            if poXml:_CTe:_infCTe:_ide:_toma4:_toma:TEXT=="4"
               xemp:=ascan(aEmp,{|x|x[2]==poXml:_cteProc:_CTe:_infCTe:_ide:_toma4:_cnpj:TEXT})
               if xemp==0
                  aRetXml[01]:="XX"
                  alert("Arquivo não é nosso."+ENTER+cNomeArq)
               else
                  aRetXml[09] :=aEmp[xemp][1]
               endif
            ELSE
               ALERT("erro na avalização do cte")
               aRetXml[09]:="99"
            endif
         endif
      ENDIF
      aRetXml[10] := alltrim(left( poXml:_CTE:_INFCTE:_emit:_xNome:TEXT,10))
   ELSE
      // será que são cartas de correção ?
      If     type("poXml:_PROCEVENTONFE:_EVENTO:_ENVEVENTO:_EVENTO:_INFEVENTO:_CHNFE")<>"U"
         oBase:=poXml:_procEventoNfe:_evento:_envEvento:_evento:_infEvento
      elseif type("poXml:_EVENTO:_INFEVENTO:_CHNFE")<>"U"
         oBase:=poXml:_evento:_infEvento
      elseif type("poXml:_PROCCARTANFE:_ENVEVENTO:_EVENTO:_INFEVENTO:_CHNFE")<>"U"
         oBase:=poXml:_procCartaNFe:_envEvento:_evento:_infEvento
      elseif type("poXml:_PROCEVENTOCTE:_EVENTOCTE:_INFEVENTO:_CHCTE")<>"U"
         oBase:=poXml:_procEventoCTe:_eventoCTe:_infEvento
      elseIF type("poXml:_PROCEVENTONFE:_EVENTO:_INFEVENTO:_CHNFE")<>"U"
         oBase:=poXml:_procEventoNfe:_evento:_infEvento
      else
         alert("Nao deu !")
         aObj_Xml := {}
         return aRetXml
      endif
      filcqr:="SELECT ZXM_FILIAL, ZXM_DOC, ZXM_SERIE, ZXM_CLIFOR, ZXM_DOCFMT, ZXM_SERFMT FROM ZXM010 WHERE ZXM_CHVNFE='"+oBase:_chNFe:TEXT+"' AND D_E_L_E_T_=' '"
      filcQuery := ChangeQuery(filcQr)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,filcQuery),"TMPFIL",.T.,.T.)
      dbgotop()
      rFilial:=if(eof(),"",TMPFIL->ZXM_FILIAL)
      dbclosearea()
      aRetXml[01] :=  substr(oBase:_chNFe:TEXT,26,9)
      aRetXml[02] :=  substr(oBase:_chNFe:TEXT,23,3)
      aRetXml[03] :=  substr(oBase:_chNFe:TEXT,07,14)
      aRetXml[04] :=  ""
      aRetXml[05] :=  oBase:_chNFe:TEXT
      aRetXml[06] :=  0
      aRetXml[07] :=  ""
      aRetXml[08] := u_pmsonum(left(oBase:_dhEvento:TEXT,10))  //2014-06-20T00:00:00-03:00
      // buscar filial
      aRetXml[09] := rFilial
      aRetXml[10] := ""
      aRetXml[11] := ""
      aRetXml[12] := ""
   ENDIF
   aRetXml[10]:=upper(aRetXml[10])
   aRetXml[10]:=strtran(aRetXml[10],"Ç","C")
   aRetXml[10]:=strtran(aRetXml[10],"&","E")
   aRetXml[10]:=strtran(aRetXml[10]," ","_")
   aRetXml[10]:=strtran(aRetXml[10],".","_")
   aRetXml[10]:=strtran(aRetXml[10],"/","_")
   aRetXml[10]:=strtran(aRetXml[10],"-","_")
return aRetXml
//============================================================================================
USER Function LETXT(pArq)
   //=====================================================//
   //NOMEAR: TRTXML.PRW
   //NOMEFU: LETXT
   //INICIO: 10/04/15
   //APL001: Le um arquivo TXT gravado em C:\TXT e acrescenta o texto na fórmula.
   //CHM001: Fórmulas
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local texto
   IF EMPTY(PARQ)
      ALERT('Informe a localizacao e nome do arquivo.')
      RETURN ''
   ENDIF
   if !file(parq)
      ALERT('O arquivo '+parq+' não foi localizado.')
      RETURN ''
   ENDIF        
   texto:=MEMOREAD(parq)
   texto:=strtran(texto,chr(9),".")
RETURN texto
//============================================================================================

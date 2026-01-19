//{IX} ================================================================================
//{IX} 000034 = User function AxSZG // cadastro de CC x Email
//{IX} 000055 = User Function AxSZH // cadastro de regras
//{IX} 000072 = User Function NovoSZH
//{IX} 000102 = User Function RelPontS(aParamSch)   // chamada pelo schedule
//{IX} 000208 = User Function RelIrreg  // Relatorio de irregularidades do Ponto Eletronico.
//{IX} 000316 = Static Function MudaVal  // altera valores dos filtros (so para o usuario)
//{IX} 000326 = Static Function GeraIRP(lJob, pListaCC, pSindica,pExcel)
//{IX} 000912 = Static function DtToSd(pdt)   // converte um string datetime em system time windows.
//{IX} 000941 = Static function SdToDt(psd)  // converte um system time windows em um string datetime
//{IX} 000970 = Static function SdToTp(psd)  // converte um system time windows em um string de tempo
//{IX} 001008 = Static function QryToTrb(pQuery, pAdCpo, pIdx)  // query para ArqTrab
//{IX} 001070 = user function (p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)   // envia email
//{IX} 001247 = static function printfil(aFiltros, xli, pListaCC, pSindica)  // imprime filtros utilizados no relatorio
//{IX} 001269 = Static Function cabrel       // cabecario do relatorio
//{IX} 001282 = static function xl(plin,ptam) // calcula espacamento entre linhas cfe fonte
//{IX} 001285 = static function xc(pcol,ptam) // calcula epsacamento entre colunas cfe fonte
//{IX} 001288 = Static Function rodrel       // rodape do relatorio
//{IX} 001292 = static function cabcols(xli)
//{IX} 001303 = static function TemImpar(pMat, pIni, pFim)  // verifica marcacao impar no periodo
//{IX} 001321 = static function trunc(pn,pd)  // trunca numeros
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "HEADERGD.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#include 'topconn.ch'
#Include 'FWMVCDef.ch'
#INCLUDE "TBICONN.CH"
//*************************************************
User function AxSZG // cadastro de CC x Email
   Private cAlias  :="SZG"
   Private cTitle  :="CC e eMails para Tratamento no Rel de Irreg. do Ponto Eletronico"
   Private cDel    :=NIL   // "U_DelOk()" // Função a ser executada ao deletar o registro. Pode-se utilizar ExecBlock.
   Private cOk     :=NIL   // "U_COK()"   // Função a ser executada ao clicar no botão OK para gravar o registro(inclusão e alteração). Pode-se utilizar ExecBlock.
   Private aRotAdic:=NIL   // {{ "Adicional","U_Adic", 0 , 6 }}
   Private bPre    :=NIL   // {||MsgAlert('Chamada antes da função')}
   Private bOK     :=NIL   // {||MsgAlert('Chamada ao clicar em OK'), .T.}
   Private bTTS    :=NIL   // {||MsgAlert('Chamada durante transacao')}
   Private bNoTTS  :=NIL   // {||MsgAlert('Chamada após transacao')}
   Private aAuto   :=NIL
   Private nOpcAuto:=NIL
   Private aButtons:=NIL   // {{ "PRODUTO", {|| MsgAlert("Teste")}, "Teste", "Botão Teste" }}
   Private aACS    :=NIL
   Private cTela   :=NIL
   Private lMenuDef:=NIL   // .t.
   dbselectarea("SZG")
   dbgotop()
   AxCadastro(cAlias, cTitle, cDel, cOk, aRotAdic, bPre, bOK, bTTS, bNoTTS, aAuto, nOpcAuto, aButtons, aACS, cTela, lMenuDef)
return
//*************************************************
User Function AxSZH // cadastro de regras
   Local aCores     := {}
   Private aRotina  := {}
   Private cCadastro:= "Regras PADRAO do relatorio de Irreg. do Ponto Eletronico"
   Private cDelFunc := ".F."
   Private cString  := "SZH"
   AADD(aRotina, { "Visualizar" , "AxVisual"  , 0, 2 })
   AADD(aRotina, { "Novo Grupo" , "U_NovoSZH" , 0, 3 })
   AADD(aRotina, { "Alterar"    , "AxAltera"  , 0, 4 })
   //
   aAdd(aCores,{"ZH_VALOR>0" , "BR_VERDE"    })
   aAdd(aCores,{"ZH_VALOR<=0", "BR_VERMELHO" })
   //
   dbSelectArea("SZH")
   dbSetOrder(1)
   mBrowse( 6,1,22,75,cString,,,,,,aCores,,,,,,,,,)
Return
User Function NovoSZH
   local filsx5  :=xfilial("SX5")
   local filszh  :=xfilial("SZH")
   local zhcodigo:=0
   if MsgNoYes("Criar Novo Grupo de Regras ?", "INCLUIR")
      dbselectarea("SZH")
      dbsetorder(1)  // filial+codigo+sindica+regra
      dbgobottom()
      zhcodigo:=padl(val(szh->zh_codigo)+1,4,"0")
      dbselectarea("SX5")
      dbsetorder(1)  // filial+tabela+chave
      dbseek(filsx5+'IP')
      do while !eof() .and. sx5->x5_tabela=='IP'
         dbselectarea("SZH")
         dbsetorder(1)  // filial+codigo+regra
         reclock("SZH",.t.)
         szh->zh_filial:=filszh
         szh->zh_codigo:=zhcodigo
         szh->zh_regra :=left(sx5->x5_chave,3)
         szh->zh_dscrg :=alltrim(sx5->x5_descri)
         msunlock()
         dbselectarea("SX5")
         dbskip()
      enddo
      alert("Novo Grupo de Regras Criado.")
      dbselectarea("SZH")
      dbSeek(filszh+zhcodigo)
   endif
return
//*************************************************
User Function RelPontS(aParamSch)   // chamada pelo schedule
   Local cListaCC:=""
   Local cSindica:=""
   Local lJob    := Type( 'dDataBase' ) == 'U'
   Local p4rm    := ""
   Local p5ds    := ""
   Local p5cc    := ""
   Local p5bc    := ""
   Local p6ti    := "Irreg. do Ponto de "
   Local p7cp    := ""
   Local p8at    := ""
   Local filszg  := ""
   Local lfirrpti  // DA Data mais antiga
   Local lfirrptf  // ATE Data mais recente
   Private fator   := 1/24/60/60  // fator de tempo = 1 segundo
   Private cmvpar01:= Space(6)
   Private cmvpar02:= Space(6)
   Private cmvpar03:= Space(9)
   Private cmvpar04:= Space(9)
   Private dmvpar05:= CtoD(" ")
   Private dmvpar06:= CtoD(" ")
   Private cPathInServer:="\ANEXOS"
   Private cArquivo     :=""
   Private cArqAnx      :=""
   if !lJob
      return
   endif
   If !Existdir(cPathInServer)
      NRET:= MakeDir(cPathInServer)
      If nRet <> 0
         Conout("[RELPONTS]"+DTOC(DATE())+" "+TIME()+" Não foi possível criar o diretório. Erro: " + cValToChar( FError() ) )
      Endif
   Endif
   //
   conout("[RELPONTS]"+DTOC(DATE())+" "+TIME()+" INICIO "+aParamSch[01]+aParamSch[02])
   PREPARE environment EMPRESA ( aParamSch[01]  ) FILIAL ( aParamSch[02] ) MODULO "COM" TABLES 'SP8,SRA'
   //
   filszg  :=xFilial("SZG")
   cArquivo:="IRRPTO"+aParamSch[02]+".PDF"
   cArqAnx :="\ANEXOS\"+cArquivo
   p8at    := cArqAnx
   // verifica parametros
   dbSelectArea("SX6")
   dbSetOrder(1)
   If !(dbSeek(filszg+"LF_IRRPTI"))
      RecLock("SX6",.T.)
      sx6->X6_FIL    :=filszg
      sx6->X6_VAR    :="LF_IRRPTI"
      sx6->X6_TIPO   :="N"
      sx6->X6_DESCRIC:="De quantos dias anteriores sera considerado o"
      sx6->X6_DESC1  :="relatorio de irregularidades do ponto"
      sx6->X6_CONTEUD:='8'
      MsUnlock()
      RecLock("SX6",.T.)
      sx6->X6_FIL    :=filszg
      sx6->X6_VAR    :="LF_IRRPTF"
      sx6->X6_TIPO   :="N"
      sx6->X6_DESCRIC:="Ate quantos dias anteriores sera considerado o"
      sx6->X6_DESC1  :="relatorio de irregularidades do ponto"
      sx6->X6_CONTEUD:='1'
      MsUnlock()
   EndIf
   //
   p4rm     := ALLTRIM(GetMv("MV_RELACNT"))
   lfirrpti := GETMV("LF_IRRPTI")    // DA Data mais antiga
   lfirrptf := GETMV("LF_IRRPTF")    // ATE Data mais recente
   cMVPAR01 := '      '             // "Matricula De..?"
   cMVPAR02 := 'ZZZZZZ'             // "Matricula Ate.?"
   cMVPAR03 := '         '          // "C.Custo De....?"
   cMVPAR04 := 'ZZZZZZZZZ'          // "C.Custo Ate...?"
   dMVPAR05 := date()-lfirrpti      // "Data De.......?"
   dMVPAR06 := date()-lfirrptf      // "Data Ate......?"
   p6ti     :=p6ti+dtoc(dmvpar05)+" Ate "+dtoc(dmvpar06)
   dbselectarea("SZG")
   dbsetorder(1)  // filial+sindica+cc
   dbseek(filszg)
   do while !eof() .and. filszg==szg->zg_filial
      if szg->zg_habilit=='S' .and. !empty(szg->zg_cc) .and. !empty(szg->zg_email)
         if file(cArqAnx)
            ferase(cArqAnx)  // sempre sera gerado um novo
         endif
         cListaCC:=if(alltrim(szg->zg_cc)=="*","*","('"+alltrim(strtran(szg->zg_cc,';',"','"))+"')")
         cSindica:=szg->zg_sindi
         GeraIRP(.T., cListaCC, cSindica)
         if file(cArqAnx)
            // envia o email
            p5ds:=strtokarr(alltrim(szg->zg_email),";")
            p7cp:="<html><font face='Courier New'><font size='2'><br>"
            p7cp+="Anexo........... : "+p6ti+"<br>"
            p7cp+="Filial.......... : "+filszg+"<br>"
            p7cp+="Centros de Custo : "+alltrim(szg->zg_cc)+"<br>"
            p7cp+="Sindicato....... : "+szg->zg_sindi+"<br><br>"
            p7cp+="Parametros.......: LF_IRRPTI, LF_IRRPTF, MV_RELSERV, MV_RELACNT, MV_RELPSW"+"<br>"
            p7cp+="Tabelas..........: SZG, SP8 e SRA"+"<br><br>"
            p7cp+=" #eMail gerado automaticamente pela rotina U_RELPONTS()#<br>"
            p7cp+="</font></html>"
            U_EnvMail(p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)
         else
            conout("[RELPONTS] "+dtoc(date())+" "+time()+" Sem Ocorrencias para filial "+szg->zg_filial+" CC "+cListaCC)
         endif
      endif
      dbselectarea("SZG")
      dbskip()
   enddo
Return
//*************************************************
User Function RelIrreg  // Relatorio de irregularidades do Ponto Eletronico.
   Local aFds      := {}
   Local tmpAlias  := ""
   local irrcfg    := "irrpto.cfg"
   local zhcodigo  := ""
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private noBrw1  := 0
   Private fator   := 1/24/60/60  // fator de tempo = 1 segundo
   Private cmvpar01:= Space(6)
   Private cmvpar02:= Space(6)
   Private cmvpar03:= Space(9)
   Private cmvpar04:= Space(9)
   Private dmvpar05:= CtoD(" ")
   Private dmvpar06:= CtoD(" ")
   Private cMark   := GetMark()
   Private filszh  := xFilial("SZH")
   Private aIrpBrw1:= {}
   Private cPathInServer:="c:\TEMP"
   Private cArquivo     :=""
   Private cArqAnx      :=""
   SetPrvt("oDlg1","oGrp1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oGet1","oGet2","oGet3","oGet4")
   SetPrvt("oGet6","oGrp2","oBrw1","oBtn1","oBtn2")
   //
   cArquivo     :="IRRPTO_"+filszh+".PDF"
   cArqAnx      :="C:\TEMP\"+cArquivo
   // area pode ter ficado aberta desde a ultima utilização, testa e fecha para recriar.
   if SELECT("XIRP")>0
      dbselectarea("XIRP")
      dbclosearea()
   endif
   If !Existdir(cPathInServer)
      MakeDir(cPathInServer)
   Endif
   irrcfg:=cPathInServer+"\"+irrcfg
   if file(irrcfg)
      cirropc := memoread(irrcfg)
      airropc := STRTOKARR(cirropc,";")
      cmvpar01:= airropc[1]
      cmvpar02:= airropc[2]
      cmvpar03:= airropc[3]
      cmvpar04:= airropc[4]
      dmvpar05:= CtoD(airropc[5])
      dmvpar06:= CtoD(airropc[6])
   endif
   //
   AADD(aFds, {"OK"     ,"C",02,0})
   Aadd(aFds, {"CODIGO" ,"C",03,0})
   Aadd(aFds, {"DESCRI" ,"C",50,0})
   Aadd(aFds, {"VALOR"  ,"N",07,3})
   tmpAlias := CriaTrab( aFds, .T. )
   Use (tmpAlias) Alias XIRP New Exclusive
   dbselectarea("SZH")
   dbsetorder(1)
   dbseek(filszh)
   zhcodigo:=szh->zh_codigo // se houver mais de um grupo, carrega apenas o primeiro
   do while !eof() .and. szh->zh_filial==filszh .and. zhcodigo==szh->zh_codigo
      dbselectarea("XIRP")
      reclock("XIRP",.t.)
      if szh->zh_valor>0
         XIRP->ok:=cMark
      endif
      XIRP->codigo:=szh->zh_regra
      XIRP->descri:=szh->zh_dscrg
      XIRP->valor :=szh->zh_valor
      msunlock()
      dbselectarea("SZH")
      dbskip()
   enddo
   dbselectarea("XIRP")
   dbgotop()
   Aadd(aIrpBrw1, {"OK"     ,"","X"        ,"@!"        })    //1
   Aadd(aIrpBrw1, {"CODIGO" ,"","Regra"    ,"@!"        })    //2
   Aadd(aIrpBrw1, {"DESCRI" ,"","Descricao","@!"        })    //3
   Aadd(aIrpBrw1, {"VALOR"  ,"","Valor"    ,"@E 999.999"})    //4
   //
   oDlg1      := MSDialog():New( 092,232,634,918,"Relatorio de Irregularidades do Ponto-v280621",,,.F.,,,,,,.T.,,,.T. )
   oGrp1      := TGroup():New( 008,004,072,332,"Parametros",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1      := TSay():New( 020,016,{||"Matricula de :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
   oSay2      := TSay():New( 032,016,{||"Matricula Ate :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
   oSay3      := TSay():New( 044,016,{||"Centro de Custo De :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   oSay4      := TSay():New( 056,016,{||"Centro de Custo Ate :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
   oSay5      := TSay():New( 020,188,{||"Data De :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
   oSay6      := TSay():New( 032,188,{||"Data Ate :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
   oSay7      := TSay():New( 048,252,{||"Minuto/60 = Decimal"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   oSay8      := TSay():New( 056,252,{||"Decimal*60 = Minuto"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
   oGet1      := TGet():New( 020,080,{|u| If(PCount()>0,cmvpar01:=u,cmvpar01)},oGrp1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SRA","cmvpar01",,)
   oGet2      := TGet():New( 032,080,{|u| If(PCount()>0,cmvpar02:=u,cmvpar02)},oGrp1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SRA","cmvpar02",,)
   oGet3      := TGet():New( 044,080,{|u| If(PCount()>0,cmvpar03:=u,cmvpar03)},oGrp1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"CTT","cmvpar03",,)
   oGet4      := TGet():New( 056,080,{|u| If(PCount()>0,cmvpar04:=u,cmvpar04)},oGrp1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"CTT","cmvpar04",,)
   oGet5      := TGet():New( 020,252,{|u| If(PCount()>0,dmvpar05:=u,dmvpar05)},oGrp1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dmvpar05",,)
   oGet6      := TGet():New( 032,252,{|u| If(PCount()>0,dmvpar06:=u,dmvpar06)},oGrp1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dmvpar06",,)
   oGrp2      := TGroup():New( 076,004,236,332,"Irregularidades (HORAS EM DECIMAL)",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   DbSelectArea("XIRP")
   oBrw1      := MsSelect():New( "XIRP","OK","",aIrpBrw1,.F.,@cMark,{084,008,232,328},,, oGrp2 )
   oBtn1      := TButton():New( 248,020,"Relatorio" ,oDlg1,{||GeraIRP(.f.,,,.f.)},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 248,104,"Excel"     ,oDlg1,{||GeraIRP(.f.,,,.t.)},037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 248,192,"FECHA"     ,oDlg1,{||oDlg1:End()}       ,037,012,,,,.T.,,"",,,,.F. )
   oBtn4      := TButton():New( 248,292,"Muda Valor",oDlg1,{||MudaVal()}         ,037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
   //
   irropc:= cmvpar01+";"+cmvpar02+";"+cmvpar03+";"+cmvpar04+";"+dtoc(dmvpar05)+";"+dtoc(dmvpar06)
   memowrite(irrcfg, irropc)
   if File(tmpAlias+GetDBExtension())
      FErase(tmpAlias+GetDBExtension())
   endif
return
//*********************************************************
Static Function MudaVal  // altera valores dos filtros (so para o usuario)
   local cNewVlr:=space(10)
   cNewVlr:=FWInputBox(alltrim(XIRP->DESCRI)+":", cNewVlr)
   cNewVlr:=strtran(cNewVlr,",",".")
   RecLock("XIRP",.F.)
   XIRP->VALOR:= val(cNewVlr)
   MSUNLOCK()
   oBrw1:oBrowse:Refresh()
Return()
//*********************************************************
Static Function GeraIRP(lJob, pListaCC, pSindica,pExcel)
   // considera que a busca seja por DATAAPO de forma que sempre o primeiro registro seja a primeira batida (entrada) na data.
   local UmDia            :=1
   Local UmaHo            :=UmDia/24
   Local nHMaxDia         :=10*UmaHo // maximo trabalhado por dia 10 HORAS
   lOCAL cquery
   Local wsheet           := "IRRPTO"
   Local wsheetp          := "PARAMS"
   Local ctable           := "Irregularidades do Ponto"
   Local nUI              := 0
   Local nDDs             := 0
   local tothex           := 0
   local acumitv          := 0
   local aFiltros         := {}
   local aFeriados        := {}
   local lferiad          := .f.
   local lsabdom          := .f.
   local avisou01         := .f.
   local p4codaut         := ""
   Local aIdFun           := ""
   Local chavehex         := ""
   Local aIrregs          := {}
   local maxHExt,maxHTrb,maxDTrb,minIntvE,minIntvI,maxIntvI,maxNumIv,minInSSx,maxInSSX,minInSDm,maxInSDm
   Local ante, esta, qent, qsai
   Local dp8dt            :=ctod("")
   Private filsp8         :=xFilial("SP8")
   Private filsra         :=xFilial("SRA")
   Private filsp3         :=xFilial("SP3")
   Private filsp4         :=xFilial("SP4")
   Private filspc         :=xFilial("SPC")
   Private lAdjustToLegacy:= .F.
   Private lDisableSetup  := .T.
   Private cFileLogo      := "\SYSTEM\LOGO-PEDCOM.PNG"
   Private nPagina        := 1
   Private cArqTrb        := ""
   Private filszh         := xFilial("SZH")
   Private xli            := 0
   Default pExcel         :=.f.
   //------------------------------
   maxHExt:=maxHTrb:=maxDTrb:=minIntvE:=minIntvI:=maxIntvI:=maxNumIv:=minInSSx:=maxInSSX:=minInSDm:=maxInSDm:=0
   cursorwait()
   IRPTORD:=2
   //------------------------------
   // carrega feriados no periodo relatado
   //------------------------------
   dbselectarea("SP3")
   dbseek(filsp3+dtos(dMVPAR05))
   do while !eof() .and. sp3->p3_data<=dMVPAR06
      aadd(aFeriados, dtos(sp3->p3_data))
      dbskip()
   enddo
   //------------------------------
   // carrega os tipos de hora extra da filial
   //------------------------------
   cQuery:=" SELECT DISTINCT P4_CODAUT FROM "+retsqlname("SP4")+" WHERE P4_FILIAL='"+filsp4+"' AND D_E_L_E_T_=' '"
   TCQUERY cQuery NEW ALIAS 'XSP4'
   dbSelectArea("XSP4")
   dbgotop()
   do while !eof()
      if empty(p4codaut)
         p4codaut:="'"+xsp4->P4_CODAUT+"'"
      else
         p4codaut:=p4codaut+",'"+xsp4->P4_CODAUT+"'"
      endif
      dbskip()
   enddo
   dbclosearea()
   if !empty(p4codaut)
      p4codaut:="("+p4codaut+")"
   endif
   //------------------------------
   // regras
   //------------------------------
   if lJob
      // CARREGA REGRAS PADRÃO
      dbselectarea("SZH")
      dbsetorder(2)  // filial+sindica+regra
      dbseek(filszh+pSindica+"001")
      do while !eof() .and. szh->zh_filial==filszh .and. szh->zh_sindica==pSindica
         if szh->zh_valor>0
            if     szh->zh_regra=='001'; maxHExt :=szh->zh_valor
            elseif szh->zh_regra=='002'; maxHTrb :=szh->zh_valor*UmaHo
            elseif szh->zh_regra=='003'; maxDTrb :=szh->zh_valor*UmDia
            elseif szh->zh_regra=='004'; minIntvE:=szh->zh_valor*UmaHo
            elseif szh->zh_regra=='005'; minIntvI:=szh->zh_valor*UmaHo
            elseif szh->zh_regra=='006'; maxIntvI:=szh->zh_valor*UmaHo
            elseif szh->zh_regra=='007'; maxNumIv:=szh->zh_valor
            elseif szh->zh_regra=='008'; minInSSx:=XIRP->valor*UmaHo
            elseif szh->zh_regra=='009'; maxInSSx:=XIRP->valor*UmaHo
            elseif szh->zh_regra=='010'; minInSDm:=XIRP->valor*UmaHo
            elseif szh->zh_regra=='011'; maxInSDm:=XIRP->valor*UmaHo
            endif
            aadd(aFiltros, {szh->zh_dscrg, szh->zh_valor})
         endif
         dbskip()
      enddo
      dbselectarea("SZH")
   else
      // CARREGA REGRAS DO USUARIO
      dbselectarea("XIRP")
      dbgotop()
      do while !eof()
         if !empty(XIRP->ok) .and. XIRP->valor>0
            if     XIRP->codigo=='001'; maxHExt :=XIRP->valor
            elseif XIRP->codigo=='002'; maxHTrb :=XIRP->valor*UmaHo
            elseif XIRP->codigo=='003'; maxDTrb :=XIRP->valor*UmDia
            elseif XIRP->codigo=='004'; minIntvE:=XIRP->valor*UmaHo
            elseif XIRP->codigo=='005'; minIntvI:=XIRP->valor*UmaHo
            elseif XIRP->codigo=='006'; maxIntvI:=XIRP->valor*UmaHo
            elseif XIRP->codigo=='007'; maxNumIv:=XIRP->valor
            elseif XIRP->codigo=='008'; minInSSx:=XIRP->valor*UmaHo
            elseif XIRP->codigo=='009'; maxInSSx:=XIRP->valor*UmaHo
            elseif XIRP->codigo=='010'; minInSDm:=XIRP->valor*UmaHo
            elseif XIRP->codigo=='011'; maxInSDm:=XIRP->valor*UmaHo
            endif
            aadd(aFiltros, {xirp->descri, xirp->valor})
         endif
         dbskip()
      enddo
      dbselectarea("XIRP")
   endif
   dbgotop()
   maxHExt :=trunc(maxHExt ,4)
   maxHTrb :=trunc(maxHTrb ,4)
   maxDTrb :=trunc(maxDTrb ,4)
   minIntvE:=trunc(minIntvE,4)
   minIntvI:=trunc(minIntvI,4)
   maxIntvI:=trunc(maxIntvI,4)
   maxNumIv:=trunc(maxNumIv,4)
   minInSSx:=trunc(minInSSx,4)
   maxInSSx:=trunc(maxInSSx,4)
   minInSDm:=trunc(minInSDm,4)
   maxInSDm:=trunc(maxInSDm,4)
   //
   //r001 maxHExt HR EXTRA MAIOR QUE
   //r002 maxHTrb HR TRAB CORRIDA MAIOR QUE
   //r003 maxDTrb DIAS TRAB CORRIDO MAIOR QUE
   //r004 minIntvE HR INTERV ENTRE JORNADAS MENOR QUE
   //r005 minIntvI HR INTERV INTRA JORNADA SEG-DOM MENOR QUE
   //r006 maxIntvI HR INTERV INTRA JORNADA SEG-DOM MAIOR QUE
   //r007 maxNumIv NUM DE INTERV INTRA JORNADA SEG-DOM MAIOR QUE
   //r008 minInSSx HR INTERV INTRA JORNADA SEG-SEX MENOR QUE
   //r009 maxInSSx HR INTERV INTRA JORNADA SEG-SEX MAIOR QUE
   //r010 minInSDm HR INTERV INTRA JORNADA SAB-DOM MENOR QUE
   //r011 maxInSDm HR INTERV INTRA JORNADA SAB-DOM MAIOR QUE
   //
   cquery:="SELECT P8_FILIAL,P8_MAT,P8_DATA, P8_DATAAPO,P8_HORA, P8_SYSDAT, ' ' AS P8_TM, 0 AS P8_SEQDIA, P8_ORDEM, P8_CC"+CRLF
   cquery+=" FROM "+RetSQLName("SP8")+" P8 "+CRLF
   cquery+=" INNER JOIN "+RetSqlName("SRA")+" RA ON (P8_FILIAL=RA_FILIAL AND P8_MAT=RA_MAT AND RA.D_E_L_E_T_=' ' AND RA_SITFOLH<>'D'"
   if lJob
      if !empty(pSindica)
         //cquery+=" INNER JOIN "+RetSqlName("SRA")+" RA ON (P8_FILIAL=RA_FILIAL AND P8_MAT=RA_MAT AND RA_SINDICA='"+pSindica+"' AND RA.D_E_L_E_T_=' ' AND RA_DEMISSA='')"+CRLF
         cquery+=" AND RA_SINDICA='"+pSindica+"'"
      endif
   endif
   cquery+=")"+CRLF
   cquery+=" WHERE  P8_FILIAL='"+FILSP8+"'"+CRLF
   cquery+=" AND P8_MAT>='"     +cMVPAR01+"'"+CRLF
   cquery+=" AND P8_MAT<='"     +cMVPAR02+"'"+CRLF
   cquery+=" AND P8_DATAAPO>='" +DTOS(dMVPAR05)+"'"+CRLF
   cquery+=" AND P8_DATAAPO<='" +DTOS(dMVPAR06)+"'"+CRLF
   if lJob
      if pListaCC<>"*"
         cquery += "AND P8_CC IN "+pListaCC+CRLF
      endif
   else
      cquery+=" AND P8_CC>='"+cmvPar03+"'"+CRLF
      cquery+=" AND P8_CC<='"+cmvPar04+"'"+CRLF
   endif
   cquery+=" AND P8_TPMCREP<>'D'"+CRLF
   cquery+=" AND P8.D_E_L_E_T_=' '  "+CRLF
   cquery+=" ORDER BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_DATA, P8_HORA"+CRLF
   up8:=qrytotrb(cquery)  // cria arquivo de trabalho com dados da query
   DBSELECTAREA(UP8)
   dbgotop()
   if eof()
      if !lJob
         alert("Sem dados Para exibir.")
      endif
      dbclosearea()
      ferase(cArqTrb+".dtc")
      ferase(cArqTrb+".cdx")
      return
   endif
   //---------------------
   // calcula sysdat
   //---------------------
   xmt:=(up8)->p8_mat
   xmv:="E"
   do while !eof()
      xOrdem:= (up8)->p8_ORDEM
      shora :=PADL(ALLTRIM(STR((up8)->p8_hora,5,2)),5,"0")
      datp8 :=dtoc(STOD((up8)->p8_data))+" "+substr(shora,1,2)+":"+substr(shora,4,2)+":00"
      sqdia :=dtoc(STOD((up8)->p8_dataapo))+" 12:00:00"
      reclock(UP8,.f.)
      (up8)->p8_sysdat:= DTTOSD(datp8)
      (up8)->p8_seqdia:= int(DTTOSD(sqdia))
      (up8)->p8_TM    := xmv
      msunlock()
      xmv:=if(xmv=="E","S","E") //
      dbskip()
      //contador
      If (up8)->p8_ORDEM <> xOrdem
      EndIf
      if xmt<>(up8)->p8_mat //ordem  // E
         xmt:=(up8)->p8_mat // E IMPAR dar um alerta de erro
         xmv:="E"
      endif
   enddo
   oFont10  := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
   oFont10n := TFont():New('Courier New',10,10,,.T.,,,,.T.,.F.)
   oFont11  := TFont():New("Courier New",11,11,,.F.,,,,.T.,.F.)
   oFont12  := TFont():New("Courier New",12,12,,.F.,,,,.T.,.F.)
   oFont12n := TFont():New('Courier New',12,12,,.T.,,,,.T.,.F.)
   // --------------------------
   // temporaria para saida do relatorio
   // --------------------------
   oTempTable := FWTemporaryTable():New( "IRPTO")
   aFields :={}
   IRPTOSEQ:="000000"
   aadd(aFields,{"MATRI","C",06,0})
   aadd(aFields,{"NOMEF","C",30,0})
   aadd(aFields,{"CFUNC","C",05,0})
   aadd(aFields,{"FUNCA","C",20,0})
   aadd(aFields,{"CCUST","C",09,0})
   aadd(aFields,{"DCUST","C",40,0})
   aadd(aFields,{"IRREG","C",40,0})
   aadd(aFields,{"PERIO","C",40,0})
   aadd(aFields,{"QUANT","C",12,0})
   aadd(aFields,{"SEQUE","C",06,0})
   oTemptable:SetFields( aFields )
   oTempTable:AddIndex("01", {"MATRI","SEQUE"} )
   oTempTable:AddIndex("02", {"CCUST","NOMEF","SEQUE"} )
   oTempTable:Create()
   // --------------------------
   // posiciona e inicia analise
   // --------------------------
   xmat := ""
   esta := 0
   ante := 0
   DBSELECTAREA(UP8)
   dbgotop()
   qent:=0
   qsai:=0
   dp8dt:=ctod("")
   do While !EOF()
      aIrregs:={}
      //
      lferiad:=(ascan(aFeriados,(up8)->p8_dataapo)>0)
      lsabdom:=(dow(stod((up8)->p8_dataapo))==1 .or. dow(stod((up8)->p8_dataapo))==7)
      if chavehex<>(up8)->p8_mat+(up8)->p8_dataapo
         chavehex:=(up8)->p8_mat+(up8)->p8_dataapo
         tothex:= 0
         cQuery:=" SELECT SUM(PC_QUANTC) AS HEX FROM "+retsqlname("SPC")+" WHERE PC_DATA='"+(up8)->p8_dataapo+"' AND PC_MAT='"+(up8)->p8_mat+"'"
         cQuery+=" AND PC_PD IN "+p4codaut+" AND PC_FILIAL='"+filspc+"' AND D_E_L_E_T_=' '"
         TCQUERY cQuery NEW ALIAS 'XSPC'
         dbselectarea('XSPC')
         dbgotop()
         if !eof()
            totHex:=XSPC->HEX
         endif
         dbclosearea()
         dbselectarea(up8)
      endif
      //
      if xmat<>(up8)->p8_mat  //primeira leitura...não trata.
         dbselectarea("SRA")
         dbsetorder(1) // filial+mat
         dbseek(filsra+(up8)->p8_mat)
         aIdFun:={sra->ra_mat,; // 1
         sra->ra_nome,;  // 2
         sra->ra_codfunc,; // 3
         POSICIONE("SRJ", 1, xFilial("SRJ")+sra->ra_codfunc,"RJ_DESC"),;  // 4
         sra->ra_cc,;  // 5
         POSICIONE("CTT", 1, xFilial("CTT")+sra->ra_cc     ,"CTT_DESC01")} // 6
         DBSELECTAREA(UP8)
         pDia  :=(up8)->p8_sysdat
         dia7  :=(up8)->p8_seqdia
         esta  :=(up8)->p8_sysdat
         xmat  :=(up8)->p8_mat
         turno :=0
         dttur :=(up8)->p8_dataapo
         qent  :=1  // supoe que seja uma entrada
         dp8dt :=ctod("")
      else
         //
         if dp8dt<>stod((up8)->p8_dataapo)
            dp8dt :=stod((up8)->p8_dataapo)
            if TemImpar((up8)->p8_mat, dp8dt, dp8dt)
               aadd(aIrregs,{"--->Marcacao IMPAR",dtoc(stod((up8)->p8_dataapo)),""})
            endif
            dbselectarea(up8)
         endif
         //
         esta:=(up8)->p8_sysdat
         tempo:=esta-ante
         if (UP8)->P8_TM=="E
            if qent>0
               acumitv:=acumitv+tempo
            endif
            qent:=qent+1
            nUI:=0
            if minInSSx+maxInSSX+minInSDm+maxInSDm>0
               // prioriza se tem tratamento separado por dia de semana
               if lferiad .or. lsabdom
                  if (minInSDm>0) .and. tempo<minInSDm .and. minInSDm-tempo>0.0001
                     aadd(aIrregs,{"Menos de "+sdtotp(minInSDm)+" de Intervalo (SabDomFer)","",""})
                     nUI:=1
                  elseif (maxInSDm>0 .and. minIntvE>0) .and. tempo>maxInSDm .and. tempo<minIntvE  .and. tempo-maxInSDm>0.0001 .and. minIntvE-tempo>0.0001
                     aadd(aIrregs,{"Interv. Irregular >"+sdtotp(maxInSDm)+" e <"+sdtotp(minIntvE)+" (SabDomFer)","",""})
                     nUI:=1
                  endif
               else
                  if (minInSSx>0) .and. tempo<minInSSx .and. minInSSx-tempo>0.0001
                     aadd(aIrregs,{"Menos de "+sdtotp(minInSSx)+" de Intervalo (Seg-Sex)","",""})
                     nUI:=1
                  elseif (maxInSSx>0 .and. minIntvE>0) .and. tempo>maxInSSx .and. tempo<minIntvE .and.  tempo-maxInSSx>0.0001 .and. minIntvE-tempo>0.0001
                     aadd(aIrregs,{"Interv. Irregular >"+sdtotp(maxInSSx)+" e <"+sdtotp(minIntvE)+" (Seg-Sex)","",""})
                     nUI:=1
                  endif
               endif
            else
               // tratamento generico para todos dias da semana e feriados
               if (minIntvI>0) .and. tempo<minIntvI .and. minIntvI-tempo>0.0001
                  aadd(aIrregs,{"Menos de "+sdtotp(minIntvI)+" de Intervalo","",""})
                  nUI:=1
               elseif (maxIntvI>0 .and. minIntvE>0) .and. tempo>maxIntvI .and. tempo<minIntvE .and. tempo-maxIntvI>0.0001 .and. minIntvE-tempo>0.0001
                  aadd(aIrregs,{"Intervalo Irregular >"+sdtotp(maxIntvI)+" e <"+sdtotp(minIntvE),"",""})
                  nUI:=1
               endif
            endif
            if nUI==1
               nUI:=len(aIrregs)
               aIrregs[nUI,2]:="("+sdtodt(ante)+" -> "+sdtodt(esta)+")"
               aIrregs[nUI,3]:=SdToTp(tempo)
               nUI:=0
               avisou01:=.t.
            endif
         else
            qsai:=qsai+1
            if (maxHTrb>0) .and. tempo>maxHTrb .and. tempo-maxHTrb>0.0001 .and. maxHTrb>0
               // HR TRAB CORRIDA MAIOR QUE
               aadd(aIrregs,{"Mais de "+sdtotp(maxHTrb)+" Horas Sem Intervalo",;
               "("+sdtodt(ante)+" -> "+sdtodt(esta)+")",;
               SdToTp(tempo)})
            endif
            turno:=turno+tempo
            if (nHMaxDia>0) .and. turno>nHMaxDia .and. turno-nHMaxDia>0.0001
               //MAIS DE 10 H POR DIA
               aadd(aIrregs,{"Mais de 10 H Trabalhadas",;
               dtoc(stod((up8)->p8_dataapo)),sdtotp(turno)})
            endif
         endif
         if totHex>0
            if (maxHExt>0) .and. tothex>maxHExt .and. tothex-maxHExt>0.0001
               aadd(aIrregs,{"Hora Extra Maior que "+str(maxHExt,2,0),;
               dtoc(stod((up8)->p8_dataapo)),;
               str(tothex,6,2)})
            endif
            tothex:=0
         endif
         // avalia dias corridos
         dbselectarea(up8)
         p8dataapo:=(up8)->p8_dataapo
         p8systdat:=(up8)->p8_sysdat
         dbskip()           // tem que avançar pra ver se muda o dia
         IF (up8)->p8_seqdia<>dia7
            //acumitv:=acumitv*24
            // trocou o dia, encerra contagem de intervalos e avalia.
            if (maxNumIv>0) .and. (((qent+qsai)/2)-1)>maxNumIv
               aadd(aIrregs,{"Num de Interv Maior que "+str(maxNumIv,3,0),;
               dtoc(stod(p8dataapo)),;
               str((((qent+qsai)/2)-1),3,0)+" Intv."})
            endif
            if !avisou01
               if maxInSSX+maxInSDm>0
                  // prioriza se tem tratamento separado por dia de semana
                  if lferiad .or. lsabdom
                     if (maxInSDm>0 .and. minIntvE>0) .and. acumitv>maxInSDm .and. acumitv<minIntvE .and. acumitv-maxInSDm>0.0001 .and. minIntvE-acumitv>0.0001
                        aadd(aIrregs,{"Interv Acumulado Maior que "+sdtotp(maxInSDm),;
                        dtoc(stod(p8dataapo)),;
                        SdToTp(acumitv)})
                     endif
                  else
                     if (maxInSSx>0 .and. minIntvE>0) .and. acumitv>maxInSSx .and. acumitv<minIntvE .and. acumitv-maxInSSx>0.0001 .and. minIntvE-acumitv>0.0001
                        aadd(aIrregs,{"Interv Acumulado Maior que "+sdtotp(maxInSSx),;
                        dtoc(stod(p8dataapo)),;
                        SdToTp(acumitv)})
                     endif
                  endif
               else
                  // tratamento generico para todos dias da semana e feriados
                  if (maxIntvI>0 .and. minIntvE>0) .and. acumitv>maxIntvI .and. acumitv<minIntvE .and. acumitv-maxIntvI>0.0001 .and. minIntvE-acumitv>0.0001
                     aadd(aIrregs,{"Interv Acumulado Maior que "+sdtotp(maxIntvI),;
                     dtoc(stod(p8dataapo)),;
                     SdToTp(acumitv)})
                  endif
               endif
            endif
            qent    :=0
            qsai    :=0
            acumitv :=0
            avisou01:=.f.
            //
            if (up8)->p8_seqdia>dia7+1
               if (maxDTrb>0) .and. (dia7-int(pdia)+1)>=maxDTrb
                  dbskip(-1)
                  aadd(aIrregs,{str(maxDTrb,3,0)+" dias ou mais sem folga.",;
                  "de "+sdtodt(pdia)+" ate "+sdtodt((up8)->p8_sysdat),;
                  str(int((up8)->p8_sysdat)-int(pdia)+1,2,0)+" dias"})
                  dbskip()
               endif
               // houve folga recomeça controle
               pdia:=(up8)->p8_sysdat
               dia7:=(up8)->p8_seqdia
            else
               dia7:=(up8)->p8_seqdia
            endif
         endif
         dbskip(-1)
      endif
      if len(aIrregs)>0
         //aadd(aDadosRel,{aIdFun, aIrregs})
         dbselectarea("IRPTO")
         for nDDs:=1 to len(aIrregs)
            reclock("IRPTO",.t.)
            IRPTO->MATRI:=aIdFun[01]
            IRPTO->NOMEF:=aIdFun[02]
            IRPTO->CFUNC:=aIdFun[03]
            IRPTO->FUNCA:=aIdFun[04]
            IRPTO->CCUST:=aIdFun[05]
            IRPTO->DCUST:=aIdFun[06]
            IRPTO->IRREG:=aIrregs[nDDs][01]
            IRPTO->PERIO:=aIrregs[nDDs][02]
            IRPTO->QUANT:=aIrregs[nDDs][03]
            IRPTO->SEQUE:=IRPTOSEQ
            msunlock()
            IRPTOSEQ:=SOMA1(IRPTOSEQ)
         next
      endif
      ante:=esta
      dbselectarea(up8)
      dbskip()
      if dttur<>(up8)->p8_dataapo
         dttur:=(up8)->p8_dataapo
         turno:=0
      endif
   enddo
   cursorarrow()
   dbselectarea(up8)
   dbclosearea()
   ferase(cArqTrb+".dtc")
   ferase(cArqTrb+".cdx")
   //----------------------------------------
   // SAIDA DO RELATORIO
   //----------------------------------------
   dbselectarea("IRPTO")
   dbsetorder(IRPTORD)
   dbgotop()
   if pExcel .and. !lJob
      cursorwait()
      //------------------------------
      cArqXml:=strtran(cArqAnx,"PDF","XML")
      oExcel:=FWMsExcelEx():New()
      oExcel:AddworkSheet(wsheet)
      oExcel:AddTable(wsheet,ctable)
      oExcel:AddColumn(wsheet,ctable,"Matr"         ,1,1)  // 1
      oExcel:AddColumn(wsheet,ctable,"Nome"         ,1,1)  // 2
      oExcel:AddColumn(wsheet,ctable,"CodFun"       ,1,1)  // 3
      oExcel:AddColumn(wsheet,ctable,"Função"       ,1,1)  // 4
      oExcel:AddColumn(wsheet,ctable,"Cod.CC"       ,1,1)  // 5
      oExcel:AddColumn(wsheet,ctable,"CentroCusto"  ,1,1)  // 6
      oExcel:AddColumn(wsheet,ctable,"Iregularidade",1,1)  // 7
      oExcel:AddColumn(wsheet,ctable,"Detalhe"      ,1,1)  // 8
      oExcel:AddColumn(wsheet,ctable,"Valor"        ,1,1)  // 9
      //------------------------
      oExcel:SetCelBold(.T.)
      oExcel:SetCelFont('Arial')
      oExcel:SetCelUnderLine(.T.)
      oExcel:SetCelSizeFont(10)
      //------------------------------------
      // inclui os dados na primeira aba
      //------------------------------------
      acolunas:={"","","","","","","","",""}
      DO WHILE !EOF()
         acolunas:={"","","","","","","","",""}
         acolunas[01]:=IRPTO->MATRI
         acolunas[02]:=IRPTO->NOMEF
         acolunas[03]:=IRPTO->CFUNC
         acolunas[04]:=IRPTO->FUNCA
         acolunas[05]:=IRPTO->CCUST
         acolunas[06]:=IRPTO->DCUST
         acolunas[07]:=IRPTO->IRREG
         acolunas[08]:=IRPTO->PERIO
         acolunas[09]:=IRPTO->QUANT
         oExcel:AddRow(wsheet,ctable,acolunas)
         DBSKIP()
      enddo
      //------------------------------------
      // inclui os parametros na segunda aba
      //------------------------------------
      oExcel:AddworkSheet(wsheetp)
      oExcel:AddTable(wsheetp,ctable)
      oExcel:AddColumn(wsheetp,ctable,padl("Filtros Utilizados neste Relatorio",100),1,1)  // 1
      //------------------------
      acolunas:={""}
      aColunas[01]:="Matricula De...... : "+cmvpar01      +" Ate : "+cmvpar02
      oExcel:AddRow(wsheetp,ctable,acolunas)
      aColunas[01]:="Data De........... : "+dtoc(dmvpar05)+" Ate : "+dtoc(dmvpar06)
      oExcel:AddRow(wsheetp,ctable,acolunas)
      if empty(pListaCC)
         aColunas[01]:="Centro de Custo De : "+cmvpar03      +" Ate : "+cmvpar04
      else
         aColunas[01]:="(AUTO) Centro de Custo : "+pListaCC
      endif
      oExcel:AddRow(wsheetp,ctable,acolunas)
      if !empty(pSindica)
         aColunas[01]:="(AUTO) Sindicato...... : "+pSindica
         oExcel:AddRow(wsheetp,ctable,acolunas)
      endif
      for nDDs:=1 to len(aFiltros)
         aColunas[01]:=aFiltros[nDDs,1]+" = "+str(aFiltros[nDDs,2],7,4)
         oExcel:AddRow(wsheetp,ctable,acolunas)
      next
      //------------------------------
      // apresentacao
      oExcel:Activate()
      oExcel:GetXMLFile(cArqXml)
      cursorarrow()
      oExcel := MsExcel():New()
      oExcel:WorkBooks:Open(cArqXml)
      oExcel:SetVisible(.T.)
      //oExcel:Destroy()
   else
      oPrint:= FWMSPrinter():New(cArquivo,IMP_PDF  ,lAdjustToLegacy  , cPathInServer , lDisableSetup)
      oPrint:SetResolution(72)
      oPrint:SetPortrait()
      oPrint:SetPaperSize(9)               // A4
      oPrint:SetMargin(1,1,1,1)            // nEsquerda, nSuperior, nDireita, nInferior
      oPrint:cPathPDF := cPathInServer+"\" // caminho onde será gravado o PDF
      oPrint:StartPage()
      xli   :=cabrel()
      xli   :=printfil(aFiltros, xli, pListaCC, pSindica)  // imprime os filtros e retorna proxima linha
      xli   :=cabcols(xli)
      ante1:=""
      ante2:=""
      do while !eof()
         if ante1<>IRPTO->CCUST
            ante1:=IRPTO->CCUST
            xli:=xli+1
            oPrint:Say(xl(xli,10), xc(002,10), "CENTRO DE CUSTO : "+IRPTO->CCUST,oFont10)
            xli:=xli+1
         endif
         if ante2<>IRPTO->CCUST+IRPTO->NOMEF
            ante2:=IRPTO->CCUST+IRPTO->NOMEF
            xli:=xli+1
            oPrint:Say(xl(xli,10), xc(005,10), IRPTO->MATRI+" "+IRPTO->NOMEF+" "+IRPTO->FUNCA,oFont10)
            xli:=xli+1
            //if TemImpar(IRPTO->MATRI, dMVPAR05, dMVPAR06)
            //   oPrint:Say(xl(xli,10), xc(008,10), "-->>Marcação IMPAR no Periodo - Irregularidades abaixo podem estar incorretas - Revise o Ponto",oFont10)
            //   xli:=xli+1
            //endif
         endif
         oPrint:Say(xl(xli,10), xc(008,10), IRPTO->IRREG,oFont10)
         oPrint:Say(xl(xli,10), xc(030,10), IRPTO->PERIO,oFont10)
         oPrint:Say(xl(xli,10), xc(050,10), IRPTO->QUANT,oFont10)
         xli := xli + 1
         if xli>=60
            rodrel()
            oPrint:StartPage()
            NPAGINA:=NPAGINA+1
            xli:=cabrel()
            xli:=cabcols(xli)
         ENDIF
         DbSelectArea("IRPTO")
         dbskip()
      enddo
      rodrel()
      DbSelectArea("IRPTO")
      dbclosearea()
      oTempTable:Delete()
      if lJob
         oPrint:Print()
      Else
         oPrint:Preview()
      endif
      FreeObj(oPrint)
      oPrint := Nil
   endif
return
//*********************************************************
Static function DtToSd(pdt)   // converte um string datetime em system time windows.
   // ------------------------------------------------
   // Paulo Machado - 13/12/18
   // parametro : pdt ("dd/mm/yyyy hh:mm:ss")
   // retorno   : float
   // ------------------------------------------------
   local dini :=ctod("30/12/1899")
   local ddata:=ctod("30/12/1899")
   local ndias:=0
   local hor  :=0
   local min  :=0
   local seg  :=0
   //dd/mm/yyyy hh:mm:ss
   //dd/mm/yy hh:mm:ss
   //1234567890123456789
   if len(pdt)==19   // ano com 4 digitos
      ddata:=ctod(substr(pdt,01,10))
      hor  :=val( substr(pdt,12,02))*(fator*3600)
      min  :=val( substr(pdt,15,02))*(fator*  60)
      seg  :=val( substr(pdt,18,02))*(fator)
   else
      ddata:=ctod(substr(pdt,01,08))
      hor  :=val( substr(pdt,10,02))*(fator*3600)
      min  :=val( substr(pdt,13,02))*(fator*  60)
      seg  :=val( substr(pdt,16,02))*(fator)
   endif
   ndias:=ddata-dini
return round(ndias+hor+min+seg,4)
//*********************************************************
Static function SdToDt(psd)  // converte um system time windows em um string datetime
   // ------------------------------------------------
   // Paulo Machado - 13/12/18
   // parametro : psd (float)
   // retorno   : "dd/mm/yyyy hh:mm"
   // ------------------------------------------------
   local dini :=ctod("30/12/1899")
   local ddata:=dini+int(psd)
   local seg  :=(psd-int(psd))/fator
   local hor  :=0
   local min  :=0
   if seg>3600
      hor:=int(seg/3600)
      seg:=seg-(hor*3600)
   endif
   if seg>60
      min:=int(seg/60)
      seg:=INT(seg-(min*60))
   endif
   // ARREDONDA SEGUNDOS PARA MINUTOS.
   if seg>=30
      min:=min+1
   endif
   if min>59
      hor:=hor+1
      min:=0
   endif
return dtoc(ddata)+" "+padl(hor,2,"0")+":"+padl(min,2,"0")
//*********************************************************************
Static function SdToTp(psd)  // converte um system time windows em um string de tempo
   // ------------------------------------------------
   // Paulo Machado - 21/12/18
   // parametro : psd (float)
   // retorno   : "999d 99h 99m 99s"
   // ------------------------------------------------
   local dias :=int(psd)
   local seg  :=(psd-dias)/fator
   local hor  :=0
   local min  :=0
   local cret :=""
   if seg>3600
      hor:=int(seg/3600)
      seg:=seg-(hor*3600)
   endif
   if seg>60
      min:=int(seg/60)
      seg:=INT(seg-(min*60))
   endif
   // ARREDONDA SEGUNDOS PARA MINUTOS.
   if seg>=30
      min:=min+1
   endif
   if min>59
      hor:=hor+1
      min:=0
   endif
   if dias>0
      cret:=cret+str(dias,4,0)+"d "
   endif
   if hor>0
      cret:=cret+str(hor,2,0)+"h "
   endif
   if min>0
      cret:=cret+str(min,2,0)+"m "
   endif
return cret
//*********************************************************************
Static function QryToTrb(pQuery, pAdCpo, pIdx)  // query para ArqTrab
   // -------------------------------------------------
   // Paulo Machado - 15/12/18
   // Recebe um string query e retorno o alias de uma tabela temporaria carregada com dados da query
   // Parametros:
   //     pQuery = Query a ser executada
   //     pAdCpo = Array (tipo struct) com campos a serem adiconados <opcional>
   //     pIdx   = Chave de indice "cpo1+cpo2+cpon" <opcional>
   // -------------------------------------------------
   Local cQuery:=pQuery
   Local aStru :={}
   Local f:=1
   Local cName, cType, nTam, nDec
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"Q_R_Y",.T.,.T.)
   for f:=1 to fcount()
      cName:=field(f)
      cType:=valtype(fieldget(f))
      if     cType=="C"
         nTam:=len(fieldget(f))
         nDec:=0
      elseif cType=="D"
         nTam:=8
         nDec:=0
      elseif cType=="L"
         nTam:=1
         nDec:=0
      elseif cType=="N"
         nTam:=16
         nDec:=6
      endif
      aadd(aStru,{cName, cType , nTam, nDec})
   next
   if pAdCpo<>nil
      for f:=1 to len(pAdCpo)
         aadd(aStru, padCpo[f])
      next
   endif
   cArqTrb := CriaTrab(aStru, .T.)
   DBUseArea(.T., "DBFCDX", cArqTrb, "T_R_B", .F.)
   dbselectarea("Q_R_Y")
   dbgotop()
   do while !eof()
      dbselectarea("T_R_B")
      reclock("T_R_B",.t.)
      for f:=1 to fcount()
         T_R_B->(fieldput(f,Q_R_Y->(fieldget(f))))
      next
      msunlock()
      dbselectarea("Q_R_Y")
      dbskip()
   enddo
   dbselectarea("Q_R_Y")
   dbclosearea()
   if pIdx<>NIL
      cArqInd := CriaTrab(Nil, .F.)
      IndRegua(cTemp, cArqInd, pIdx)
   endif
   dbselectarea("T_R_B")
   DBGOTOP()
return "T_R_B"
// **********************************************
user function EnvMail(p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)   // envia email
   // Parametros: remetente, destinatario, copia, copiaoculta, assunto, corpo, anexo
   // Leef - Paulo Machado
   Local lRet   := .f.
   local p3sv   := ALLTRIM(GetMv("MV_RELSERV"))
   local p1ct   := ALLTRIM(GetMv("MV_RELACNT"))
   local p2ps   := ALLTRIM(GetMv("MV_RELPSW"))
   local lstfrom:= ""
   local lstdest:= ""
   local lstccop:= ""
   local lstccoc:= ""
   local cAnexo := ""
   local lst_i  := 0
   Local lJob   := Type( 'dDataBase' ) == 'U'
   Local MyId   := "[U_ENVMAIL] "+dtoc(date())+" "+time()+"="
   local nprt   :=0
   local csrv   :=""
   Default p5cc := ""
   Default p5bc := ""
   Default p8at := ""
   //---------------------------------------------
   //remetente/FROM
   if valtype(p4rm)=="A"
      if len(p4rm)>0
         lstfrom:=p4rm[1]
         for lst_i:=2 to len(p4rm)
            lstfrom:=lstfrom+";"+p4rm[lst_i]
         next
      endif
   else
      lstfrom:=p4rm
   endif
   //destinatario/TO
   if valtype(p5ds)=="A"
      if len(p5ds)>0
         lstdest:=p5ds[1]
         for lst_i:=2 to len(p5ds)
            lstdest:=lstdest+";"+p5ds[lst_i]
         next
      endif
   else
      lstdest:=p5ds
   endif
   //copia/CC
   if valtype(p5cc)=="A"
      if len(p5cc)>0
         lstccop:=p5cc[1]
         for lst_i:=2 to len(p5cc)
            lstccop:=lstccop+";"+p5cc[lst_i]
         next
      endif
   else
      lstccop:=p5cc
   endif
   //copia oculta/CCo
   if valtype(p5bc)=="A"
      if len(p5bc)>0
         lstccoc:=p5bc[1]
         for lst_i:=2 to len(p5bc)
            lstccoc:=lstccoc+";"+p5bc[lst_i]
         next
      endif
   else
      lstccoc:=p5bc
   endif
   //anexo
   if valtype(p8at)=="A"
      if len(p8at)>0
         cAnexo:=alltrim(p8at[1])
      endif
   else
      cAnexo:=alltrim(p8at)
   endif
   //---------------------------------------------
   if !empty(cAnexo)
      if "\"$cAnexo
         cAnexo:=right(cAnexo, len(cAnexo)-rat("\",cAnexo))
      endif
      cAnexo:="\ANEXOS\"+cAnexo
   endif
   csrv:=left(p3sv,at(":", p3sv)-1)
   nprt:=val(right(p3sv,rat(":", p3sv)+1))
   // --------------------------------------------
   //p3sv:=strtran(p3sv,":587","")  // não pode ter porta no nome do server.
   p3sv:=csrv
   // --------------------------------------------
   oServer:=tMailManager():New()
   oServer:SetUseTLS( .T. )
   oServer:SetUseSSL( .F. )
   xRet    := oServer:Init( "", p3sv, p1ct, p2ps,0,nprt )
   if xRet != 0
      cMsg := "v.100321-Falha na inicializacao do servidor SMTP : " + oServer:GetErrorString( xRet )
      IF lJob
         conout(MyId+cMsg)
      else
         alert(cMsg)
      endif
      return
   endif
   xRet := oServer:SetSMTPTimeout( 60 )
   if xRet != 0
      cMsg := "v.100321-Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
      IF lJob
         conout(MyId+cMsg)
      else
         alert(cMsg)
      endif
   endif
   xRet := oServer:SMTPConnect()
   if xRet <> 0
      cMsg := "v.100321-Falha ao conectar no Servidor SMTP: " + oServer:GetErrorString( xRet )+chr(13)+chr(10)
      IF lJob
         conout(MyId+cMsg)
      else
         alert(cMsg)
      endif
      return
   endif
   xRet := oServer:SmtpAuth( p1ct, p2ps )
   if xRet <> 0
      cMsg := "v.100321-Falha ao autenticar no servidor SMTP : " + oServer:GetErrorString( xRet )
      IF lJob
         conout(MyId+cMsg)
      else
         alert(cMsg)
      endif
      oServer:SMTPDisconnect()
      return
   endif
   //
   oMessage := TMailMessage():New()
   oMessage:Clear()
   oMessage:cDate    := cValToChar( Date() )
   oMessage:cFrom    := lstfrom
   oMessage:cTo      := lstdest
   oMessage:cCC      := lstccop
   oMessage:cBCC     := lstccoc
   oMessage:cSubject := p6ti
   oMessage:cBody    := p7cp
   if !empty(cAnexo)
      xRet := oMessage:AttachFile( cAnexo )
      if xRet < 0
         cMsg := "v.100321-Falha ao anexar arquivo :" + cAnexo
         IF lJob
            conout(MyId+cMsg)
         else
            alert(cMsg)
         endif
         oServer:SMTPDisconnect()
         return
      endif
   endif
   xRet :=oMessage:Send( oServer )
   if xRet <> 0
      cMsg := "v.100321-Falha ao enviar a mensagem : " + oServer:GetErrorString( xRet )
      IF lJob
         conout(MyId+cMsg)
      else
         alert(cMsg)
      endif
   else
      if !lJob
         msginfo(lstdest, "Email Enviado !")
      endif
      lRet:= .T.
   endif
   if !empty(cAnexo)
      if file(cAnexo)
         ferase(cAnexo)
      endif
   endif
   xRet := oServer:SMTPDisconnect()
   if xRet <> 0
      cMsg := "v.100321-Falha ao disconectar do servidor SMTP: " + oServer:GetErrorString( xRet )
      IF lJob
         conout(MyId+cMsg)
      else
         alert(cMsg)
      endif
   endif
Return lRet
//****************************************************
static function printfil(aFiltros, xli, pListaCC, pSindica)  // imprime filtros utilizados no relatorio
   local i:=0
   oPrint:Say(xl(xli,10), xc(005,10), "Filtros Utilizados neste Relatorio",oFont10); xli:=xli+1
   oPrint:Say(xl(xli,10), xc(005,10), "Matricula De...... : "+cmvpar01      +" Ate : "+cmvpar02,oFont10); xli:=xli+1
   oPrint:Say(xl(xli,10), xc(005,10), "Data De........... : "+dtoc(dmvpar05)+" Ate : "+dtoc(dmvpar06),oFont10); xli:=xli+1
   if empty(pListaCC)
      oPrint:Say(xl(xli,10), xc(005,10), "Centro de Custo De : "+cmvpar03      +" Ate : "+cmvpar04,oFont10); xli:=xli+1
   else
      oPrint:Say(xl(xli,10), xc(005,10), "(AUTO) Centro de Custo : "+pListaCC ,oFont10); xli:=xli+1
   endif
   if !empty(pSindica)
      oPrint:Say(xl(xli,10), xc(005,10), "(AUTO) Sindicato...... : "+pSindica ,oFont10); xli:=xli+1
   endif
   for i:=1 to len(aFiltros)
      xli:=xli+1
      oPrint:Say(xl(xli,10), xc(005,10), aFiltros[i,1]+" = "+str(aFiltros[i,2],7,4),oFont10)
   next
   xli:=xli+1
   oPrint:Line(xl(xli,10), 010 , xl(xli,10) , 580 )
   xli:=xli+1
return xli
//****************************************************
Static Function cabrel       // cabecario do relatorio
   oFontT:= TFont():New( "Verdana", 12, 12, , .T., , , , .T., .F. )
   oPrint:box( 020,  010, 0072, 580)
   oPrint:SayBitMap(022,010,"\System\logostad.BMP",140,048)
   oPrint:Say(035,180,AllTrim(Upper(SM0->M0_CODIGO+SM0->M0_CODFIL+" - "+SM0->M0_NOMECOM)),oFontT)
   oPrint:Say(035,460,'Data...: '+dtoc(date()),oFontT)
   oPrint:Say(047,180,OemToAnsi('IRREGULARIDADES NO PONTO ELETRONICO'),oFontT)
   oPrint:Say(047,460,'Página.: '+Transform(nPagina,'@R 99'),oFontT)
   xli:=8
   oPrint:Line(xl(xli,10), 010 , xl(xli,10) , 580 )
   xli:=xli+1
Return xli // proxima linha
//*********************************************************
static function xl(plin,ptam) // calcula espacamento entre linhas cfe fonte
return  plin*ptam
//*********************************************************
static function xc(pcol,ptam) // calcula epsacamento entre colunas cfe fonte
return  pcol*ptam
//*********************************************************
Static Function rodrel       // rodape do relatorio
   oPrint:Line(630 , 010 , 630 , 580 )
return
//*********************************************************
static function cabcols(xli)
   oPrint:Say(xl(xli,10), xc(005,10), padc("Matric",len(IRPTO->MATRI))+" "+padc("Funcionario",len(IRPTO->NOMEF))+" "+padc("Funcao",len(IRPTO->FUNCA)),oFont10)
   xli:=xli+1
   oPrint:Say(xl(xli,10), xc(008,10), "Irregularidade",oFont10)
   oPrint:Say(xl(xli,10), xc(030,10), "Detalhamento"  ,oFont10)
   oPrint:Say(xl(xli,10), xc(050,10), "Tempo"         ,oFont10)
   xli:=xli+1
   oPrint:Line(xl(xli,10), 010 , xl(xli,10) , 580 )
   xli:=xli+1
return xli
//*********************************************************
static function TemImpar(pMat, pIni, pFim)  // verifica marcacao impar no periodo
   local cquery:="SELECT COUNT(*) AS NM FROM "+RETSQLNAME("SP8")
   local lRet  :=.F.
   cquery+=" WHERE P8_DATAAPO >= '"+dtos(pIni)+"'"
   cquery+=" AND P8_DATAAPO <=  '"+dtos(pfim)+"'"
   cquery+=" AND P8_MOTIVRG <> 'EXCLUSAO MANUAL'"
   cquery+=" AND D_E_L_E_T_ = ' '"
   cquery+=" AND P8_FILIAL='"+filsp8+"'"
   cquery+=" AND P8_MAT='"+pMat+"'"
   TCQUERY cQuery NEW ALIAS 'QRY_I'
   dbSelectArea("QRY_I")
   dbgotop()
   if !eof()
      lRet:=(QRY_I->NM%2<>0)
   endif
   dbclosearea()
return lRet
//*********************************************************
static function trunc(pn,pd)  // trunca numeros
   local nn:=0
   local sn:=str(pn,14,8)
   local po:=at('.', sn)
   sn:=left(sn,po+pd)
   nn:=val(sn)
return nn
//*********************************************************
user function lfpilha
   local np:=0
   local cp:=""
   for np:=0 to 30
      cp:=cp+procname(np)+str(procline(np))+chr(13)+chr(10)
   next 
   alert(cp)
return

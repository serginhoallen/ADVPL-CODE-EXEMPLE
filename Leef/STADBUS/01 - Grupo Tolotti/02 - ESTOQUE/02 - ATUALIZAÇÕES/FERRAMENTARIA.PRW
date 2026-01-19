//{IX} ================================================================================
//{IX} 000080 = User Function Ferram
//{IX} 000171 = static function retpst(oBrw1Temp)   // seleciona e retorna presets
//{IX} 000261 = Static Function SelOp  // seleciona Operacao para devolver
//{IX} 000266 = static function t_vld(pon)  // valida o tempo de digitação do cracha para forçar scanner
//{IX} 000294 = Static Function MHoBrw1()   // cria aheader
//{IX} 000326 = static function gravaz03(oBrw1Temp)
//{IX} 000453 = user function z03lok(oBrw1Temp, lGrava)  // valida linha do movimento de ferramentas
//{IX} 000523 = static Function SumItLoc(_cZ3CODIGO,_cZ3ORIGEM) // Rotina que soma as quantidades de origem(saindo) do mesmo codigo para não ficar saldo negativo.
//{IX} 000543 = static function buscacch    //  Popula descricao do cracha
//{IX} 000556 = Static Function ShowOp   // Apresenta status da operação e desabilida radio
//{IX} 000565 = User Function MENUZ01  //cCadastro := "Usuários/Locais"
//{IX} 000571 = User Function MENUZ05()  //cCadastro := "Familia"
//{IX} 000578 = User Function MENUZ06()  //cCadastro := "Grupo"
//{IX} 000585 = User Function MENUZ07()  //cCadastro := "Subgrupo"
//{IX} 000592 = user function criaz04  // verifica existencia/cria locais em Z04.
//{IX} 000660 = static function z03prx   // retorna numero da proxima operação.
//{IX} 000675 = static function limpaz03   // resseta tela para começar de novo.
//{IX} 000706 = user function SelLoc(lOrigem)  // seleciona locais de origem e destino
//{IX} 000793 = static function RetCB7(lOrigem)  // retorno da seleção  dblclik
//{IX} 000806 = user function LocFer(lF12)   //  localização da ferramenta
//{IX} 000844 = static function LocFer1   // atualiza browse de localizacao de ferramentas
//{IX} 000885 = static function locfer2   // inicia nova consulta de localizacao
//{IX} 000900 = static function CarrPst(pCod)  // recursao para carregar presets
//{IX} 000924 = STATIC FUNCTION PRESETS(oBrw1Temp)  // carrega presets no acols
//{IX} 000979 = User Function MENUZ09  //cCadastro := "Cadastro de Preset"
//{IX} 000986 = Static Function MenuDef()  // menu presets
//{IX} 000994 = User Function Ex1Mnt( cAlias , nReg , nOpc )  // operação presets
//{IX} 001166 = User Function Mod3Lok()     // valida linha Presets (DESATIVADA)
//{IX} 001177 = User Function Mod3Tok()  // tudoOk Presets
//{IX} 001199 = Static Function Mod3Ex1Grv( nOpc  ,; //01 -> Opcao de Acordo com aRotina
//{IX} 001295 = user function IncPst
//{IX} 001318 = user function sldloc(lF11)   //  saldos no local
//{IX} 001349 = static function sldloc1   // atualiza browse de localizacao de feramentas
//{IX} 001387 = static function sldloc2   // inicia nova consulta de localizacao
//{IX} 001400 = User Function VIEWMOV  // Visualiza / Imprime Retiradas da Ferramentaria
//{IX} 001406 = user function rmovfer(pnumop)   // imprime retirada da ferramentaria.
//{IX} 001458 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{IX} 001497 = Static function DtToSd
//{IX} 001515 = user function refzfrr  // reafaz saldos em Z04
//{IX} 001590 = static function impgraf
//{IX} 001701 = Static Function CabCot
//{IX} 001715 = static function xl(plin,ptam)
//{IX} 001732 = static function xc(pcol)
//{IX} 001735 = Static Function RodCot
//{IX} 001741 = User Function ferrsb1()  // EXIBE B1 FILTRADO SOMENTE COM FERRAMENTAS.
//{IX} 001769 = User Function FSB1ALT()
//{IX} 001778 = User Function FSB1VIS()
//{IX} 001786 = User Function RELMOVIE
//{IX} 001863 = Static Function RunRMov(Cabec1,Cabec2,Titulo,nLin)
//{IX} 001935 = User Function RELSALDO
//{IX} 002016 = Static Function RunRSld(Cabec1,Cabec2,Titulo,nLin)
//{IX} 002087 = User Function VldB1Z01(cLocFerr) // Valida se existe Endereco na Localização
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
//--------------------------------------------------------
// Leef Tecnologia - Machado - 17/06/2020
// Rotina de Controle de Ferramentaria
// Tabelas
//   Z01-Usuarios e locais da ferramentaria  (equiv. MNR)
//   Z02-<---desabilitada
//   Z03-Movimentos  (equiv. SD3)
//   Z04-Saldos por Local  (equiv. SB2)
//   Z05-Familia
//   Z06-Grupo
//   Z07-Sub Grupo
//   Z08-Preset itens
//   Z09-Preset cabecario
// SX5
//   ZF-Motivos de baixa
//--------------------------------------------------------
User Function Ferram
   Local nOpc      := GD_INSERT+GD_DELETE+GD_UPDATE
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private cCracha := Space(8)
   Private iCracha := Space(6)
   Private cNomCh  := Space(30)
   Private cNomRec := Space(30)
   Private cRecurso:= Space(6)
   Private noBrw1  := 0
   Private nTMov   :=0
   Private filSb1  :=xFilial("SB1")
   Private filZ01  :=xFilial("Z01")
   Private filZ03  :=xFilial("Z03")
   Private filZ04  :=xFilial("Z04")
   Private filZ08  :=xFilial("Z08")
   Private filZ09  :=xFilial("Z09")
   Private filSX5  :=xFilial("SX5")
   Private lOrigem :=.f.
   Private c1      := Space(4)
   Private c2      := Space(1)
   Private c3      := Space(1)
   Private c4      := Space(1)
   Private c5      := Space(1)
   Private c6      := Space(1)
   Private c7      := Space(1)
   Private c8      := Space(4)
   Private cDestino:= Space(8)
   Private tini    :=0
   Private tfim    :=0
   Private aCMot   :={}
   Private aDMot   :={}
   Private XPreset :=""   // armazena o preset utilizado na operação de saida   05/10/19
   Private XOpDev  :=""   // armazena a operacao devolvida na entrada           06/10/19
   //
   //
   //
   //PRIVATE TESTE:=(retcodusr()=="000272")      // machado = ATIVA MODO TESTE
   teste:=.t.
   if teste
      alert("EM MODO DE TESTE " + retcodusr()+" sera usado o cracha 000001")
   endif
   //
   //
   //
   dbselectarea("SX5")
   dbsetorder(1) // filial+tabela+chave
   dbseek(filSX5+"ZF")
   do while !eof() .and. sx5->x5_tabela=="ZF"
      aadd(aCMot,alltrim(sx5->x5_chave ))
      aadd(aDMot,alltrim(sx5->x5_descri))
      dbskip()
   enddo
   //
   SetKey(VK_F12, {|| u_locFer(.t.)})
   SetKey(VK_F11, {|| u_sldloc(.t.)})
   //
   SetPrvt("oFont1","oDlg2","o2Say1","o2Say2","o2Say3","o2Say4","oBrw1","oGet1","oGet2","oRMenu1","o2Btn1","o2Btn2, o2Btn4")
   SetPrvt("ocGet1","ocGet2","ocGet3","ocGet4","ocGet5","ocGet6","ocGet7","ocGet8","ocGet20", "o2SaySetor")
   oFont1     := TFont():New( "MS Sans Serif",0,-32,,.T.,0,,700,.F.,.F.,,,,,, )
   oDlg2      := MSDialog():New( 088,232,677,1579,"Movimento Ferramentaria - 220620 0827",,,.F.,,,,,,.T.,,,.T. )
   o2Say1     := TSay():New( 012,020,{||"Crachá"} ,oDlg2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o2Say4     := TSay():New( 016,492,{||"."},oDlg2,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,128,028)
   o2SaySetor := TSay():New( 027,020,{||"Setor "} ,oDlg2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,090,008)
   ocGet1:= TGet():New( 012,040,{|u| If(PCount()>0,c1:=u,c1)},oDlg2,020,008,'9999',{||t_vld(.t.)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c1",,)
   //ocGet2:= TGet():New( 012,052,{|u| If(PCount()>0,c2:=u,c2)},oDlg2,008,008,'9',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c2",,)
   //ocGet3:= TGet():New( 012,064,{|u| If(PCount()>0,c3:=u,c3)},oDlg2,008,008,'9',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c3",,)
   //ocGet4:= TGet():New( 012,076,{|u| If(PCount()>0,c4:=u,c4)},oDlg2,008,008,'9',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c4",,)
   //ocGet5:= TGet():New( 012,088,{|u| If(PCount()>0,c5:=u,c5)},oDlg2,008,008,'9',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c5",,)
   //ocGet6:= TGet():New( 012,100,{|u| If(PCount()>0,c6:=u,c6)},oDlg2,008,008,'9',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c6",,)
   //ocGet7:= TGet():New( 012,112,{|u| If(PCount()>0,c7:=u,c7)},oDlg2,008,008,'9',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c7",,)
   //ocGet8:= TGet():New( 012,124,{|u| If(PCount()>0,c8:=u,c8)},oDlg2,008,008,'9',{||t_vld(.f.)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c8",,)
   ocGet8:= TGet():New( 012,064,{|u| If(PCount()>0,c8:=u,c8)},oDlg2,020,008,'9999',{||t_vld(.f.)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","c8",,)
   oGet2 := TGet():New( 012,140,{|u| If(PCount()>0,cNomCh:=u,cNomCh)},oDlg2,116,008,'@!',  ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cNomCh"  ,,)
   GoRMenu1   := TGroup():New( 008,288,060,380,"Movimento",oDlg2,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oRMenu1    := TRadMenu():New( 020,294,{"SAIDA","ENTRADA"},{|u| If(PCount()>0,nTMov:=u,nTMov)},oDlg2,,{|u|ShowOp()},CLR_BLACK,CLR_WHITE,"",,,072,26,,.F.,.F.,.T. )
   MHoBrw1()
   ocGet20:= TGet():New( 042,294,{|u| If(PCount()>0,cDestino:=u,cDestino)},oDlg2,050,008,'@!',{||ExistCpo("Z01", cDestino) .or. empty(cDestino)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"Z01C","cDestino", , , , , ,  ,"Destino :",2)
   oBrw1:= MsNewGetDados():New(068,004,284,668,nOpc,'u_z03LOK(@oBrw1)','AllwaysTrue()','',{"Z03_CODIGO","Z03_ORIGEM","Z03_QUANT","Z03_DESTIN","Z03_CODMOT","Z03_OS"},0 ,99  ,'AllwaysTrue()','','AllwaysTrue()',oDlg2,aHoBrw1,aCoBrw1)
   //      nTop,nLeft,nBottom,nRight,nStyle,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,nMax,cFieldOk,cSuperDel,cDelOk,oWnd ,aPartHeader,aParCols, uChange,cTela,aColsSize)
   o2Btn1     := TButton():New( 012,420,"Grava"  ,oDlg2,{||GravaZ03(@oBrw1)},037,012,,,,.T.,,"",,,,.F. )
   o2Btn2     := TButton():New( 030,420,"Limpa"  ,oDlg2,{||LimpaZ03()},037,012,,,,.T.,,"",,,,.F. )
   o2Btn3     := TButton():New( 048,420,"Fecha"  ,oDlg2,{||oDlg2:End() },037,012,,,,.T.,,"",,,,.F. )
   o2Btn5     := TButton():New( 048,490,"IMPRIME",oDlg2,{||impgraf()},037,012,,,,.T.,,"",,,,.F. )
   o2Btn4     := TButton():New( 048,050,"Saida Preset",oDlg2,{||presets(@oBrw1)},037,012,,,,.T.,,"",,,,.F. )
   o2Btn6     := TButton():New( 048,120,"Devol Preset",oDlg2,{||retpst(@oBrw1)},037,012,,,,.T.,,"",,,,.F. )
   oDlg2:Activate(,,,.T.)
   SetKey(VK_F12, {||})
   SetKey(VK_F11, {||})
Return
//******************************************************
static function retpst(oBrw1Temp)   // seleciona e retorna presets
   local cquery     := ""
   local aRetPst    := getarea()
   local xCols      := oBrw1Temp:aCols
   Private aPst     := {}
   Private z03numop := ""
   Private aCopBrw1 := {}
   Private aHopBrw1 := {}
   Private nopBrw1  := 0
   //------------------
   // monta aheader
   aCpoBro := {{ "Z03_PRESET" ,, "Preset"         ,"@!"},;
   { "Z03_NUMOP"  ,, "Operacao"       ,"@!"},;
   { "Z03_DTMOV"  ,, "Data"           ,"@!"},;
   { "Z03_CRACHA"  ,, "Cracha"         ,"@!"},;
   { "Z01_DESCRI"  ,, "Nome"           ,"@!"}}
   SetPrvt("opDlg1","opBrw1","opBtn1","opBtn2")
   IF nTMov<>2
      return
   endif
   IF CONPAD1(,,,"Z09P",,,,,,,,,)
      cQuery:="SELECT Z03_PRESET, Z03_NUMOP,  Z03_DTMOV, Z03_CRACHA, Z01_DESCRI"
      cQuery+=" FROM Z03010 Z3"
      cQuery+=" INNER JOIN Z01010 Z1 ON (Z03_CRACHA=Z01_COD AND Z1.D_E_L_E_T_=' ')"
      cQuery+=" WHERE Z03_PRESET='"+Z09->Z09_CODIGO+"' AND Z03_SALDO>0 AND Z3.D_E_L_E_T_=' '"
      cQuery+=" GROUP BY Z03_PRESET, Z03_NUMOP, Z03_DTMOV, Z03_CRACHA, Z01_DESCRI"
      cQuery+=" ORDER BY Z03_PRESET, Z03_DTMOV, Z01_DESCRI"
      TCQUERY cQuery NEW ALIAS "QPST"
      aFDS:={}
      Aadd( aFds , {"Z03_PRESET","C",020,000} )
      Aadd( aFds , {"Z03_NUMOP" ,"C",009,000} )
      Aadd( aFds , {"Z03_DTMOV" ,"D",008,000} )
      Aadd( aFds , {"Z03_CRACHA","C",008,000} )
      Aadd( aFds , {"Z01_DESCRI","C",030,000} )
      cTmp14 := CriaTrab( aFds, .T. )
      Use (cTmp14) Alias RPST New Exclusive
      dbselectarea("QPST")
      dbgotop()
      do while !eof()
         dbselectarea("RPST")
         reclock("RPST",.t.)
         rpst->z03_preset:=qpst->z03_preset
         rpst->z03_numop :=qpst->z03_numop
         rpst->z03_dtmov :=stod(qpst->z03_dtmov)
         rpst->z03_cracha:=qpst->z03_cracha
         rpst->z01_descri:=qpst->z01_descri
         dbselectarea("QPST")
         dbskip()
      enddo
      dbselectarea("QPST")
      dbclosearea()
   else
      return
   endif
   dbselectarea("RPST")
   dbgotop()
   opDlg1  := MSDialog():New( 092,232,507,927,"Retorno de Preset/Operacao",,,.F.,,,,,,.T.,,,.T. )
   opBrw1  := MsSelect():New("RPST",,,aCpoBro,,,{008,004,176,336},,,,,)
   opBtn1  := TButton():New( 184,092,"Retorna",opDlg1,{||selop()}     ,037,012,,,,.T.,,"",,,,.F. )
   opBtn2  := TButton():New( 184,180,"Cancela",opDlg1,{||opDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   opDlg1:Activate(,,,.T.)
   dbselectarea("RPST")
   dbclosearea()
   FErase( cTmp14+GetDbExtension() )
   FErase( cTmp14+'.CDX' )
   restarea(aRetPst)
   IF empty(z03numop)
      return
   endif
   XOpDev:=z03NumOp
   dbselectarea("Z03")
   dbsetorder(5)  // filial+numop
   dbseek(filz03+z03numop)
   do while !eof() .and. z03numop==z03->z03_numop
      if Z03->Z03_SALDO>0
         aadd(aPst, {Z03->Z03_PRESET,Z03->Z03_CODIGO, Z03->Z03_DESCRI,Z03->Z03_DESTIN, Z03->Z03_SALDO ,Z03->Z03_ORIGEM,"","",Z03->Z03_OS,.f.})
      endif
      dbselectarea("Z03")
      dbskip()
   enddo
   if empty(xCols[1][2])
      // tá vazio
      XCOLS:=apst
   else
      AADD(xCols, apst[pr])
   endif
   oBrw1Temp:aCols:=xCols
   oBrw1Temp:oBrowse:Refresh()
Return
//******************************************************
Static Function SelOp  // seleciona Operacao para devolver
   z03numop:=RPST->Z03_NUMOP
   opDlg1:End()
return .t.
//******************************************************
static function t_vld(pon)  // valida o tempo de digitação do cracha para forçar scanner
   Local fator:=0.000011574074074
   Local nTempo
   XPreset:=""
   XOpDev :=""
   if pon
      tini:=dttosd()
   else
      tfim  :=dttosd()
      ntempo:=((tfim-tini)/fator)
      if ntempo>0.9 .AND. !TESTE
         alert("Utilize o Scanner")
         limpaz03()
      else
         ccracha:=c1+c8 // +c2+c3+c4+c5+c6+c7+c8
         IF TESTE
            CCRACHA:="000001  "
         Endif
         BuscaCch()
         if empty(cNomCh)
            alert("Cracha invalido !")
            limpaz03()
         endif
         cDestino:=cCracha
      endif
   endif
return .t.
//******************************************************
Static Function MHoBrw1()   // cria aheader
   Local i
   Local nI
   aCampos:={"Z03_PRESET","Z03_CODIGO","Z03_DESCRI","Z03_ORIGEM","Z03_QUANT","Z03_DESTIN","Z03_CODMOT","Z03_MOTIVO","Z03_OS"}
   DbSelectArea("SX3")
   DbSetOrder(2)   // campo
   FOR i:=1 to len(aCampos)
      DbSeek(aCampos[i])
      noBrw1++
      Aadd(aHoBrw1,{;
      SX3->X3_TITULO ,;
      SX3->X3_CAMPO,;
      SX3->X3_PICTURE ,;
      SX3->X3_TAMANHO ,;
      SX3->X3_DECIMAL ,;
      SX3->X3_VALID  ,;
      SX3->X3_USADO,;
      SX3->X3_TIPO ,;
      SX3->X3_F3,;
      SX3->X3_CBOX})
   next
   Aadd(aCoBrw1,Array(noBrw1+1))
   For nI := 1 To noBrw1
      aCoBrw1[1][nI] := CriaVar(aHoBrw1[nI][2])
   Next
   ///*  #CAMPÇOCABECALHO# Area para alimentar a acols com dados do cabecalho, no caso o destino */
   // posdes:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESTIN"})
   // aCoBrw1[1][posdes]:=cDestino
   ///*  #CAMPÇOCABECALHO# FIM */
   aCoBrw1[1][noBrw1+1] := .F.
Return
//******************************************************
static function gravaz03(oBrw1Temp)
   local poscod:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODIGO"})
   local posdsc:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESCRI"})
   local posqtd:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_QUANT"})
   local posori:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
   local posdes:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESTIN"})
   local poscmt:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODMOT"})
   local posmot:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_MOTIVO"})
   local pos_os:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_OS"})
   local posdel:=len(oBrw1:aCols[1])
   local lDelet:=.f.
   Local i
   local z03codope:=retcodusr()
   local grvok:=.f.
   if ntmov==0
      msgalert("Selecione SAIDA ou ENTRADA","AVISO")
      return .t.
   endif
   if empty(cNomCh)
      msgalert("Informe o Cracha !","AVISO")
      return .t.
   endif
   if !u_z03lok(@oBrw1Temp, .t.)
      return .t.
   endif
   dbselectarea("Z01")   // locais
   dbsetorder(1)         // filial+codigo
   dbselectarea("Z04")  // saldos por local
   dbsetorder(1)        // filial+codigo+local
   z03numop:=z03prx()
   for i:=1 to len(oBrw1:aCols)
      z03codigo:=oBrw1:aCols[i][poscod]
      z03descri:=oBrw1:aCols[i][posdsc]
      z03origem:=oBrw1:aCols[i][posori]
      z03quant :=oBrw1:aCols[i][posqtd]
      z03destin:=iif(alltrim(oBrw1:aCols[i][posdes])='',cDestino,oBrw1:aCols[i][posdes])
      z03codmot:=oBrw1:aCols[i][poscmt]
      z03dscmot:=oBrw1:aCols[i][posmot]
      z03os    :=oBrw1:aCols[i][pos_os]
      ldelet:=oBrw1:aCols[i][posdel]
      if !ldelet
         if z03quant>0
            // registra o movimento
            dbselectarea("Z03")
            dbsetorder(5)  // filial+numop+codigo
            reclock("Z03",.t.)
            Z03->Z03_FILIAL:=FILZ03
            z03->z03_numop :=padl(z03numop,9,"0")
            z03->z03_dtmov :=date()
            z03->z03_hrmov :=time()
            z03->z03_codigo:=z03codigo
            z03->z03_descri:=z03descri
            z03->z03_origem:=z03origem
            z03->z03_quant :=z03quant
            z03->z03_saldo :=if(ntmov==2,0,z03quant)  // saldo so quando saida.
            z03->z03_destin:=z03destin
            z03->z03_codope:=z03codope
            z03->z03_cracha:=iCracha
            z03->z03_codmot:=z03codmot
            z03->z03_motivo:=z03dscmot
            z03->z03_preset:=XPreset
            z03->z03_os    :=z03os
            msunlock()
            grvok:=.t.
            // registra saida
            if !(alltrim(z03origem)$"BAIXA/INVEN")  // nao valida estoque
               dbselectarea("Z04")
               dbseek(filz04+z03codigo+z03origem)
               if found()
                  reclock("Z04",.f.)
                  z04->z04_saldo:=z04->z04_saldo-z03quant
                  msunlock()
                  if z04->z04_saldo<0
                     msgalert("Revise a movimentação do produto  : "+filz04+z03codigo+z03origem,"ATENÇÃO - SALDO NEGATIVO")
                  endif
               else
                  msgalert("Endereco Nao Localizado : "+filz04+z03codigo+z03origem,"Falha no ajuste de saldo")
               endif
            endif
            // registra entrada
            if !(alltrim(z03destin)$"BAIXA/INVEN")  // nao valida estoque
               dbselectarea("Z01")   // locais
               dbsetorder(1)         // filial+codigo
               dbseek(filz01+z03destin)
               dbselectarea("Z04")
               dbsetorder(1)
               dbseek(filz04+z03codigo+z03destin)
               if found()
                  reclock("Z04",.f.)
                  z04->z04_saldo:=z04->z04_saldo+z03quant
                  msunlock()
               else
                  reclock("Z04",.t.)
                  Z04->Z04_FILIAL :=FILZ04
                  z04->z04_codigo :=z03codigo
                  z04->z04_local  :=z03destin
                  z04->z04_descri :=z01->z01_descri
                  z04->z04_tipo   :=z01->z01_tipo
                  z04->z04_saldo  :=z03quant
                  msunlock()
               endif
               if !empty(XopDev) .and. ntmov==2
                  dbselectarea("Z03")
                  dbsetorder(5)  // filial+numop+codigo
                  dbseek(filz03+xopdev+z03codigo)
                  if found()
                     reclock("Z03",.f.)
                     z03->z03_saldo:=z03->z03_saldo-z03quant
                     msunlock()
                     if z03->z03_saldo<0
                        msgalert("Avise Depto Informática","Saldo Negativo no Retorno")
                     endif
                  endif
               endif
            endif
         endif
      endif
   next
   if grvok
      if MsgNoYes( "Deseja Imprimir ?", "Dados Gravados" )
         u_rmovfer(padl(z03numop,9,"0"))
      endif
   endif
   limpaz03()  // limpa tela para nova movimentação.
   ocGet1:SetFocus()
return
//******************************************************
user function z03lok(oBrw1Temp, lGrava)  // valida linha do movimento de ferramentas
   local posori:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
   local posdes:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESTIN"})
   local posqtd:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_QUANT"})
   local poscod:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODIGO"})
   local poscmb:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODMOT"})
   local posdel:=len(oBrw1Temp:acols[1])
   local z03origem:=oBrw1Temp:acols[oBrw1Temp:nAt][posori]
   local z03destin:=iif(alltrim(oBrw1Temp:acols[oBrw1Temp:nAt][posdes])='',cDestino,oBrw1Temp:acols[oBrw1Temp:nAt][posdes])
   local z03quant :=oBrw1Temp:acols[oBrw1Temp:nAt][posqtd]
   local z03codigo:=oBrw1Temp:acols[oBrw1Temp:nAt][poscod]
   local z03codmot:=oBrw1Temp:acols[oBrw1Temp:nAt][poscmb]
   local lDelet:=oBrw1Temp:acols[oBrw1Temp:nAt][posdel]
   local tiporg:=posicione("Z01",1,filZ01+z03origem,"Z01_TIPO")
   local tipdes:=posicione("Z01",1,filZ01+z03destin,"Z01_TIPO")
   Local z03QtTot := 0   // variavel para somar todas as quantidade de um codigo+local (Assis 11/09/19 - chamado 43432)
   if lDelet
      return .t.
   endif
   //
   if z03origem==z03destin
      alert("Destino não pode ser igual a origem")
      return .f.
   endif
   if empty(z03Origem) .or. empty(z03destin) .or. z03quant<=0 .or. empty(z03codigo)
      alert("Todos os campos são obrigatorios")
      return .f.
   endif
   if (alltrim(z03origem)=="BAIXA" .and. alltrim(z03Destin)=="INVEN") .or. ;
      (alltrim(z03destin)=="BAIXA" .and. alltrim(z03origem)=="INVEN")
      alert("BAIXA e INVEN não podem interagir diretamente.")
      return .f.
   endif
   if !(alltrim(z03origem)$"BAIXA/INVEN")
      z03QtTot:=SumItLoc(z03codigo,z03origem)  // Rotina que consiste todas quantidades de um codigo.
      // Alert("TEM QTD "+str(z03QtTot,3)+",  Cod:" + z03codigo + " Orig: "+ z03origem + "  -  Na Z04 tem "+str(posicione("Z04",1,filz04+z03codigo+z03origem,"Z04_SALDO")))
      // ****
      // if z03quant>posicione("Z04",1,filz04+z03codigo+z03origem,"Z04_SALDO")  // como estava antes do Assis (11/09/19) 43432 - 11:17
      if z03QtTot>posicione("Z04",1,filz04+z03codigo+z03origem,"Z04_SALDO")
         alert("Quantidade Maior que o Disponivel na Origem"+chr(13)+chr(10) + "Do Codigo: " + z03codigo + " na Loc: "+ z03origem +" -> " +str(z03QtTot,3)+chr(13)+chr(10)+ ;
         "Saldo na Localização : "+str(posicione("Z04",1,filz04+z03codigo+z03origem,"Z04_SALDO")))
         Return .f.
      endif
   endif
   if (alltrim(z03origem)$"BAIXA/INVEN")
      if tipdes<>"2"  // FERRAMENTARIA
         alert("BAIXA e INVEN só podem ter como destino a Ferramentaria")
         return .f.
      endif
   endif
   if z03destin=="BAIXA"
      if empty(z03codmot)
         alert("BAIXA exige motivo")
         return .f.
      endif
   endif
   IF     tiporg=='2' .and. alltrim(z03destin)$"BAIXA/INVEN"  // do endereco para baixa ou ajuste
   elseif tiporg=='2' .and. tipdes$"2/3/4/5"                  // do endereco para endereco, usuario,recurso ou outros
   elseif tiporg$'3/4/5' .and. alltrim(z03destin)=="BAIXA"    // do usuario,recurso ou outros para baixa
   elseif tiporg$'3/4/5' .and. tipdes=='2'                    // do usuario,recurso ou outros para endereco
   else
      alert("Origem e Destino Incompativeis")
      return .f.
   endif
   /// Função paraconsistir se ficará negativo
   //  if !(SLDNOK())
   //     Return(.F.)
   //  endif
return .t.
//******************************************************
static Function SumItLoc(_cZ3CODIGO,_cZ3ORIGEM) // Rotina que soma as quantidades de origem(saindo) do mesmo codigo para não ficar saldo negativo.
   Local h:=Len(oBrw1:aCols)
   Local _ZaCols:=oBrw1:aCols
   Local _QtAcols :=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_QUANT"})
   Local _CodAcols:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODIGO"})
   Local _LocOri  :=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
   local _posdel   :=len(oBrw1:aCols[1])
   Local _lDelet := .F.
   Local _SOMAQTD :=0
   Local _xn:=1
   For _xn:=1 to h
      _lDelet  :=_ZaCols[_xn][_posdel]
      if !(_lDelet)
         if ((_ZaCols[_xn][_CodAcols] = _cZ3CODIGO) .AND. (_ZaCols[_xn][_LocOri] = _cZ3ORIGEM))
            _SOMAQTD+=_ZaCols[_xn][_QtAcols]
         endif
      endif
   Next
Return(_SOMAQTD)
//******************************************************
static function buscacch    //  Popula descricao do cracha
   dbselectarea("Z01")
   dbsetorder(1)
   iCracha:=cCracha
   cNomCh :=space(15)
   dbseek(filZ01+iCracha)
   if found()
      cNomCh:= z01->z01_descri
      o2SaySetor:SetText("Setor   " +  Z01->Z01_SETOR)
      o2SaySetor:CtrlRefresh()
   endif
return .t.
//******************************************************
Static Function ShowOp   // Apresenta status da operação e desabilida radio
   IF     nTMov==1  // saida
      o2Say4:SetText("S A I D A")
   ELSEIF nTMov==2   // ENTRADA
      o2Say4:SetText("E N T R A D A")
   endif
   oRMenu1:Disable()
Return
//*************************************************************
User Function MENUZ01  //cCadastro := "Usuários/Locais"
   Private cAlias  :="Z01"
   Private cTitle  :="Usuários/Locais"
   AxCadastro(cAlias, cTitle,,,,,,,,,,,,)
Return
//*************************************************************
User Function MENUZ05()  //cCadastro := "Familia"
   Private cCadastro := "Familia"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z05",cCadastro,,,,,,,,,,,,)
Return
//*************************************************************
User Function MENUZ06()  //cCadastro := "Grupo"
   Private cCadastro := "Grupo"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z06",cCadastro,,,,,,,,,,,,)
Return
//*************************************************************
User Function MENUZ07()  //cCadastro := "Subgrupo"
   Private cCadastro := "Subgrupo"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z07",cCadastro,,,,,,,,,,,,)
Return
//*************************************************************
user function criaz04  // verifica existencia/cria locais em Z04.
   // chamada no valid do campo Z03_CODIGO
   local i
   local campo
   local z04area:=getarea()
   Local lendok:=.f.
   local posdes:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESTIN"})
   local posori:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
   if ntmov==0
      msgalert("Selecione SAIDA ou ENTRADA","AVISO")
      return .t.
   endif
   if empty(cNomCh)
      msgalert("Informe o Cracha !","AVISO")
      return .t.
   endif
   if ntmov==1
      if ( Empty(oBrw1:acols[oBrw1:nAt][posdes]) )
         oBrw1:acols[oBrw1:nAt][posdes] := cDestino
         oBrw1:Refresh()
      endif
   elseif ntmov==2
      if ( Empty(oBrw1:acols[oBrw1:nAt][posori]) )
         oBrw1:acols[oBrw1:nAt][posori] := cDestino
         oBrw1:Refresh()
      endif
   endif
   z03codigo:=m->z03_codigo
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(filsb1+z03codigo)
   if !found()
      msgalert(z03codigo,"Codigo nao Localizado")
      RETURN .F.
   endif
   // CRIA ENDERECOS DE FERRAMENTARIA
   dbselectarea("Z01")   // locais
   dbsetorder(1)         // filial+codigo
   dbselectarea("Z04")  // saldos por local
   dbsetorder(1)        // filial+codigo+local
   for i:=1 to 4
      campo:=&("sb1->b1_frloc0"+str(i,1,0))
      IF !EMPTY(CAMPO)
         dbselectarea("Z01")
         dbseek(filz01+campo)
         dbselectarea("Z04")
         dbseek(filz04+sb1->b1_cod+campo)
         if found()
            lendok:=.t.
         else
            reclock("Z04",.t.)
            z04->z04_filial :=filz04
            z04->z04_codigo :=sb1->b1_cod
            z04->z04_local  :=campo
            z04->z04_descri :=z01->z01_descri
            z04->z04_tipo   :=z01->z01_tipo
            msunlock()
            lendok:=.t.
         endif
      ENDIF
   next
   // =============================
   restarea(z04area)
   if !lendok
      msgalert("Cadastre endereços no cadastro de produto !"+chr(13)+chr(10)+sb1->b1_cod,"Nenhum Endereço Encontrado")
   endif
return .t.
//*************************************************************
static function z03prx   // retorna numero da proxima operação.
   local cquery:="SELECT MAX(Z03_NUMOP) AS Z03NUMOP FROM "+retsqlname("Z03")
   LOCAL n:=0
   local prxarea:=getarea()
   CQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'Z03TMP', .t., .t. )
   DBGOTOP()
   IF !EOF()
      n:=val(z03tmp->z03numop)
   endif
   dbselectarea("Z03TMP")
   dbclosearea()
   restarea(prxarea)
return n+1
//*************************************************************
static function limpaz03   // resseta tela para começar de novo.
   Local nI
   XPreset :=""
   xopdev  :=""
   nTMov   :=0
   cCracha :=space(8)
   cDestino:=space(8)
   c1      :=space(4) // " "
   c2      :=" "
   c3      :=" "
   c4      :=" "
   c5      :=" "
   c6      :=" "
   c7      :=" "
   c8      :=space(4) // " "
   cNomCh  :=space(15)
   o2Say4:SetText("")
   oRMenu1:Enable()
   noBrw1:=len(aCoBrw1[1])-1
   aCoBrw1:={}
   Aadd(aCoBrw1,Array(noBrw1+1))
   For nI := 2 To noBrw1
      aCoBrw1[1][nI] := CriaVar(aHoBrw1[nI][2])
   Next
   aCoBrw1[1][noBrw1+1] := .F.
   ocGet20:CtrlRefresh()
   oBrw1:SetArray(aCoBrw1, .t.)
   oBrw1:oBrowse:Refresh()
   ocGet1:SetFocus()
return .t.
//**************************************************************
user function SelLoc(lOrigem)  // seleciona locais de origem e destino
   // CHAMADA No valid dos campo Z03_ORIGEM e Z03_DESTIN
   local srvarea:=getarea()
   local poscod:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODIGO"})
   local posORG:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
   local z03codigo:=acols[oBrw1:nAt][poscod]
   LOCAL Z03ORIGEM:=acols[oBrw1:nAt][posORG]
   Private nOrdem
   Private aBrowse:={}
   if ntmov==0
      msgalert("Selecione SAIDA ou ENTRADA","AVISO")
      return .t.
   endif
   if empty(cNomCh)
      msgalert("Informe o Cracha !","AVISO")
      return .t.
   endif
   SetPrvt("o2Dlg2","o2Say1","oBrw1","o2Btn1","o2Btn2")
   If Select("XZ04") <> 0
      DbSelectArea("XZ04")
      DbCloseArea()
   EndIf
   if lOrigem
      b7qry:="SELECT Z04_LOCAL AS ZLOCAL, Z04_DESCRI AS ZDESCRI, Z04_SALDO AS ZSALDO"
      b7qry+=" FROM "+retsqlname("Z04")+" Z4 "
      b7qry+=" WHERE Z4.D_E_L_E_T_=' '"
      IF     nTMov==1  // saida
         // origem na saida deve ser algum endereco da ferramentaria COM SALDO
         b7qry+=" AND (((Z04_CODIGO='"+Z03CODIGO+"' AND Z04_SALDO>0) AND Z04_TIPO='2'))"
      ELSEIF nTMov==2   // ENTRADA
         // origem na entrada deve ser algum endereco DIFERENTE da Ferramentaria ou MANUT Com saldo, ou LOCAL=INVEN
         b7qry+=" AND (((Z04_CODIGO='"+Z03CODIGO+"' AND Z04_SALDO>0) AND Z04_TIPO<>'2') OR Z04_LOCAL='INVEN')"
      endif
      b7qry+=" ORDER BY Z04_DESCRI"
   else
      b7qry:="SELECT Z01_COD AS ZLOCAL, Z01_DESCRI AS ZDESCRI, Z04_SALDO AS ZSALDO"
      b7qry+=" FROM "+retsqlname("Z01")+" Z1 "
      IF     nTMov==1  // saida
         b7qry+=" LEFT JOIN "+retsqlname("Z04")+" Z4 ON (Z01_FILIAL=Z04_FILIAL AND Z01_COD=Z04_LOCAL  AND Z04_CODIGO='"+Z03CODIGO+"' AND Z4.D_E_L_E_T_=' ') "  //  Z04_CODIGO='"+Z03CODIGO+"' AND // Assis 050819 - incluido para não listar itens com saldo # do produto.
      else
         b7qry+=" LEFT JOIN "+retsqlname("Z04")+" Z4 ON (Z01_FILIAL=Z04_FILIAL AND Z01_COD=Z04_LOCAL AND Z04_CODIGO='"+Z03CODIGO+"' AND Z4.D_E_L_E_T_=' ')"
      endif
      b7qry+=" WHERE Z1.D_E_L_E_T_=' '"
      IF     nTMov==1  // saida
         // destino na saida deve ser qualquer local diferente da origem e diferente de usuários, ou o cracha ou INVEN,BAIXA ou MANUT.
         b7qry+=" AND (Z01_TIPO IN ('4','5') OR Z01_COD='"+iCracha+"' OR Z01_COD IN ('INVEN','BAIXA','MANUT')"
         b7qry+=" OR (Z01_TIPO='2' AND Z01_COD<>'"+ Z03ORIGEM + "' ) )"
      ELSEIF nTMov==2   // ENTRADA
         // destino na entrada deve ser algum endereco da Ferramentaria cfe LISTA DE ENDERECOS NA FERRAMENTARIA OBTIDOS DE SB1
         b7qry+=" AND (Z04_CODIGO='"+Z03CODIGO+"' AND Z04_LOCAL IN ('"+SB1->B1_FRLOC01+"','"+SB1->B1_FRLOC02+"','"+SB1->B1_FRLOC03+"','"+SB1->B1_FRLOC04+"'))"
      endif
      b7qry+=" ORDER BY Z01_DESCRI"
   endif
   b7qry:= ChangeQuery(b7qry)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,b7qry),"XZ04",.T.,.T.)
   dbgotop()
   aBrowse:={}
   do while !eof()
      aadd(aBrowse, {XZ04->ZLOCAL, XZ04->ZDESCRI, TRANSFORM(XZ04->ZSALDO,"@E 999,999")})
      dbskip()
   enddo
   IF !lOrigem .or. (lOrigem .and. nTMov==2)  // INVEN e BAIXA so podem ser origem em opoerações de ENTRADA
      aadd(aBrowse, {"INVEN", "Inventario/Ajuste", TRANSFORM(0,"@E 999,999")})
      aadd(aBrowse, {"BAIXA", "Baixa"            , TRANSFORM(0,"@E 999,999")})
   ENDIF
   DBSELECTAREA("XZ04")
   DBCLOSEAREA()
   //---------------------------
   if len(aBrowse)==0
      aadd(aBrowse, {"", "", TRANSFORM(0,"@E 999,999")})
   endif
   //---------------------------
   o2Dlg2  := MSDialog():New( 092,232,600,1000,"Seleção Local - "+Z03CODIGO,,,.F.,,,,,,.T.,,,.T. )
   oCb7Brw:= TCBrowse():New(004,004,373, 220  , , {"Local","Descricao","Saldo"}, {50,50,50}, o2Dlg2,  ,,,, {||} ,, ,, , ,,.F. ,  ,.T.  , , .F.,  , , )
   oCb7Brw:SetArray(aBrowse)
   //if !empty(ultdest) .and. !lOrigem .and. nTMov==1  // so no destino da saida
   //    puldest:=ascan(aBrowse, {||.......})
   //    oCb7brw:nat:=puldest
   // endif
   oCb7Brw:bLine := {||{ aBrowse[oCb7Brw:nAt,01], aBrowse[oCb7Brw:nAt,02], aBrowse[oCb7Brw:nAt,03]}}
   oCb7Brw:bLDblClick := {|| RetCB7(lOrigem) }
   o2Btn1  := TButton():New( 232,096,"OK",o2Dlg2,{||RetCB7(lOrigem)},037,012,,,,.T.,,"",,,,.F. )
   o2Btn2  := TButton():New( 232,184,"CANCELA",o2Dlg2,{||o2Dlg2:End()},037,012,,,,.T.,,"",,,,.F. )
   o2Dlg2:Activate(,,,.T.)
   restarea(srvarea)
return .t.
//*********************************************************
static function RetCB7(lOrigem)  // retorno da seleção  dblclik
   local posori:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
   local posdes:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESTIN"})
   if lOrigem
      aCols[oBrw1:nAt][posori]:=aBrowse[oCb7Brw:nAt,01]
   else
      aCols[oBrw1:nAt][posdes]:=aBrowse[oCb7Brw:nAt,01]
      cDestino := aBrowse[oCb7Brw:nAt,01]
      ocGet20:CtrlRefresh()
   endif
   o2Dlg2:End()
return .t.
//*********************************************************
user function LocFer(lF12)   //  localização da ferramenta
   Private filSb1:=xFilial("SB1")
   Private filZ04:=xFilial("Z04")
   Private c3Codigo   := Space(15)
   Private c3Descri   := Space(51)
   Private c3EstMin, o3Say4
   Private a3Browse   :={}
   Default lf12:=.f.
   religar:=lf12
   if lf12
      SetKey(VK_F12, NIL)
      f12poscod:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODIGO"})
      c3Codigo:=oBrw1:aCols[oBrw1:nAt][f12poscod]
      if empty(c3Codigo)
         c3Codigo:=space(15)
         lf12:=.f.
      endif
   endif
   aadd(a3Browse, {"", "", TRANSFORM(0,"@E 999,999")})
   SetPrvt("o3Dlg1","o3Say1","o3Say2","o3Say3","o3Get1","o3Get2","o3Brw1","o3Btn1","o3Btn2")
   o3Dlg1     := MSDialog():New( 092,232,625,846,"Consulta Saldo / Localização",,,.F.,,,,,,.T.,,,.T. )
   o3Say1     := TSay():New( 004,008,{||"Produto"},o3Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o3Say2     := TSay():New( 004,072,{||"Descrição"},o3Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o3Say3     := TSay():New( 032,200,{||"Qtd.Total: "},o3Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,050,008)
   o3Get1     := TGet():New( 016,008,{|u| If(PCount()>0,c3Codigo:=u,c3Codigo)},o3Dlg1,050,008,'@!',{||LocFer1()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1FER","c3Codigo",,)
   o3Get2     := TGet():New( 016,072,{|u| If(PCount()>0,c3Descri:=u,c3Descri)},o3Dlg1,224,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c3Descri",,)
   o3Say4     := TSay():New( 045,200,{||"Est.Mínimo:"},o3Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,050,008)
   o3Brw1     := TCBrowse():New(056,008,373, 220,, {"Local","Descricao","Saldo"}, {50,50,50}, o3Dlg1,,,,, {||} ,, ,, , ,,.F. ,  ,.T.  , , .F.,  , , )
   o3Brw1:SetArray(a3Browse)
   o3Brw1:bLine := {||{ a3Browse[o3Brw1:nAt,01], a3Browse[o3Brw1:nAt,02], a3Browse[o3Brw1:nAt,03]}}
   o3Btn1     := TButton():New( 032,072,"LIMPA" ,o3Dlg1,{||LocFer2()},037,012,,,,.T.,,"",,,,.F. )
   o3Btn2     := TButton():New( 032,136,"Fecha",o3Dlg1,{||o3Dlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   o3Dlg1:Activate(,,,.T.)
   if religar
      SetKey(VK_F12, {|| u_locFer(.t.)})
   endif
return
//*********************************************************
static function LocFer1   // atualiza browse de localizacao de ferramentas
   local cquery
   local qtdtot:=0
   if empty(c3Codigo)
      return .t.
   endif
   c3Descri:=posicione("SB1",1,filsb1+c3Codigo,"B1_DESC")
   if empty(c3Descri)
      alert("Codigo Invalido !")
      return .f.
   endif
   cquery:="SELECT Z04_LOCAL AS ZLOCAL, Z04_DESCRI AS ZDESCRI, Z04_SALDO AS ZSALDO"
   cquery+=" FROM "+retsqlname("Z04")+" Z4 "
   cquery+=" WHERE Z4.D_E_L_E_T_=' '"
   cquery+=" AND (Z04_CODIGO='"+c3Codigo+"' AND Z04_SALDO<>0)"
   cquery+=" ORDER BY Z04_DESCRI"
   cquery:= ChangeQuery(cquery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cquery),"LZ04",.T.,.T.)
   dbgotop()
   a3Browse:={}
   do while !eof()
      aadd(a3Browse, {LZ04->ZLOCAL, LZ04->ZDESCRI, TRANSFORM(LZ04->ZSALDO,"@E 999,999")})
      qtdtot:=qtdtot+LZ04->ZSALDO
      dbskip()
   enddo
   IF LEN(A3BROWSE)==0
      aadd(a3Browse, {"", "", TRANSFORM(0,"@E 999,999")})
   ENDIF
   DBSELECTAREA("LZ04")
   DBCLOSEAREA()
   o3Say3:SetText("Qtd.Total: "+transform(qtdtot,"@E 999,999"))
   o3Say3:CtrlRefresh()
   //BUSCA ESTOQUE MINIMO
   c3EstMin:=posicione("SB1",1,filsb1+c3Codigo,"B1_FRESTMI")
   o3Say4:SetText("Est.Mínimo:"+transform(c3EstMin,"@E 999,999"))
   o3Say4:CtrlRefresh()
   o3Brw1:ResetLen()
   o3Brw1:aArray:=a3Browse
   o3brw1:Refresh()
return .t.
//*********************************************************
static function locfer2   // inicia nova consulta de localizacao
   c3Codigo=space(15)
   c3Descri:=space(51)
   a3Browse:={}
   aadd(a3Browse, {"", "", TRANSFORM(0,"@E 999,999")})
   o3Brw1:ResetLen()
   o3Brw1:aArray:=a3Browse
   o3brw1:Refresh()
   o3Say3:SetText("Qtd.Total: ")
   o3Say3:CtrlRefresh()
   o3Say4:SetText("Est.Mínimo:")
   o3Say4:CtrlRefresh()
   o3Get1:Setfocus()
return .t.
//**********************************************************
static function CarrPst(pCod)  // recursao para carregar presets
   local ALVO:=filz08+padr(pcod,15)
   local tavaem:=0
   DBSELECTAREA("Z08")
   DBSETORDER(1)
   IF DBSEEK(ALVO)
      DO WHILE !EOF() .AND. ALVO == Z08->Z08_FILIAL+Z08->Z08_CODIGO
         if z08->z08_ehpst
            tavaem:=z08->(RECNO())
            CarrPst(z08->z08_codfer)
            dbselectarea("Z08")
            dbgoto(tavaem)
         else
            Z03ORIGEM:=posicione("SB1",1,filsb1+Z08->Z08_CODFER,"B1_FRLOC01")  // machado 16/08/19
            //                  1               2                3           4            5            6     7  8  9  10
            aadd(aPst, {Z08->Z08_CODIGO,Z08->Z08_CODFER, Z08->Z08_DESCFE,Z03ORIGEM, Z08->Z08_QUANT ,cDestino,"","","",.f.})
         endif
         dbskip()
      enddo
   else
      alert("Preset/Ferramenta nao localizado : "+alvo)
   endif
Return
//**********************************************************
STATIC FUNCTION PRESETS(oBrw1Temp)  // carrega presets no acols
   Local nPosCod  := 0
   Local nPosPST  := 0
   local pr       :=0
   Local _z03Area
   Local _nAcols := len(oBrw1Temp:aCols)
   local xCols    :=oBrw1Temp:aCols
   local posori   :=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
   LOCAL z03origem:=""
   Private aPst:={}  // array para recursão
   IF nTMov==1
      IF CONPAD1(,,,"Z09P",,,,,,,,,)
         aPst:={}
         _z03Area:=GETAREA()
         XPreset:=Z09->Z09_CODIGO
         carrpst(Z09->Z09_CODIGO)
         RESTAREA(_z03Area)
         xCols   :=oBrw1Temp:aCols
         _nAcols := len(xCols)
         if _nAcols>1
            if empty(xCols[_nAcols][1]) .and. empty(xCols[_nAcols][2])
               aSize(xCols,(_nAcols-1))
            endif
         endif
         _nAcols := len(xCols)
         for pr:=1 to len(apst)
            nPosCod := aScan(xCols,{|x| x[2]== apst[pr][2]} )
            nPosPST := aScan(xCols,{|x| x[1]== apst[pr][1]} )
            if nposcod>0 .and. nPosPST>0
               alert("Item já Incluido :"+Z08->Z08_CODFER)
            else
               //     1   2   3     4   5
               //"Z03_CODIGO","Z03_DESCRI","Z03_ORIGEM","Z03_QUANT","Z03_DESTIN"
               Z03ORIGEM:=""
               IF  nTMov==1  // saida sugere o primerio endereco na ferramentaria
                  Z03ORIGEM:=posicione("SB1",1,filsb1+APST[PR][2],"B1_FRLOC01")
               endif
               APST[PR][posori]:=Z03ORIGEM
               if empty(xCols[1][2])
                  // tá vazio
                  XCOLS:=apst
                  exit
               else
                  AADD(xCols, apst[pr])
               endif
            endif
         next
         oBrw1Temp:aCols:=xCols
         oBrw1Temp:oBrowse:Refresh()
      ENDIF
   else
      alert("Este Botão destina-se a SAIDA de Preset.")
   endif
RETURN .T.
//*********************************************************
User Function MENUZ09  //cCadastro := "Cadastro de Preset"
   Private cCadastro := "Cadastro de Presets e Ferramentas"
   Private aRotina  := MenuDef()
   dbselectarea("Z09")
   mBrowse( 6 , 1 , 22 , 75 , "Z09" )
Return( NIL )
//*********************************************************
Static Function MenuDef()  // menu presets
   LOCAL aMenu:={{ "Pesquisar" , "AxPesqui"           , 0 , 1 },;
   { "Visualizar", "u_Ex1Mnt('Z09',Z09->(Recno()),2)" , 0 , 2 },;
   { "Incluir"   , "u_Ex1Mnt('Z09',Z09->(Recno()),3)" , 0 , 3 },;
   { "Alterar"   , "u_Ex1Mnt('Z09',Z09->(Recno()),4)" , 0 , 4 },;
   { "Excluir"   , "u_Ex1Mnt('Z09',Z09->(Recno()),5)" , 0 , 5 } }
Return aMenu
//*********************************************************
User Function Ex1Mnt( cAlias , nReg , nOpc )  // operação presets
   Local aZ09Cols  := {}
   Local aSvZ09Cols := {}
   Local aZ09Header := {}
   Local aZ09Fields := {}
   Local aZ09VirtEn := {}
   Local aZ09VisuEn := {}
   Local aZ09NotFields := {}
   Local aZ09Altera := {}
   Local aZ09NaoAlt := {}
   Local aZ09Recnos := {}
   Local aZ09Keys  := {}
   Local aZ08Keys
   Local aZ08VirtGd
   Local aZ08VisuGd
   Local aZ08NotFields := { "Z08_CODIGO" }
   Local aZ08Recnos
   Local aSvZ08Cols
   Local bGetZ09
   Local bGetZ08
   Local cZ09Fil  := ""
   Local cZ09Codigo := ""
   Local cZ08KeySeek
   Local lMod3Ret  := .F.
   Local lLocks  := .F.
   Local lExecLock  := ( ( nOpc <> 2 ) /*/Visualizacao/*/ .and. ( nOpc <> 3 ) /*/Inclusao/*/ )
   Local nLoop   := 0
   Local nOpcGD  := nOPC
   Local nZ09Usado  := 0
   Local nZ08Usado  := 0
   Local nZ08Order  := RetOrder( "Z08" , "Z08_FILIAL+Z08_CODIGO+Z08_CODFER" )
   Private aCols  := {}
   Private aHeader  := {}
   Private aGets
   Private aTela
   Private n   := 1
   BEGIN SEQUENCE
      aRotSetOpc( cAlias , @nReg , nOpc )
      bGetZ09   := { |lLock,lExclu| IF( lExecLock , ( lLock := .T. , lExclu := .T. ) , aZ09Keys := NIL ),;
      aZ09Cols := Z09->(;
      GdBuildCols( @aZ09Header  ,; //01 -> Array com os Campos do Cabecalho da GetDados
      @nZ09Usado  ,; //02 -> Numero de Campos em Uso
      @aZ09VirtEn  ,; //03 -> [@]Array com os Campos Virtuais
      @aZ09VisuEn  ,; //04 -> [@]Array com os Campos Visuais
      "Z09"   ,; //05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
      aZ09NotFields ,; //06 -> Opcional, Campos que nao Deverao constar no aHeader
      @aZ09Recnos  ,; //07 -> [@]Array unidimensional contendo os Recnos
      "Z09"      ,; //08 -> Alias do Arquivo Pai
      NIL    ,; //09 -> Chave para o Posicionamento no Alias Filho
      NIL    ,; //10 -> Bloco para condicao de Loop While
      NIL    ,; //11 -> Bloco para Skip no Loop While
      NIL    ,; //12 -> Se Havera o Elemento de Delecao no aCols
      NIL    ,; //13 -> Se Sera considerado o Inicializador Padrao
      NIL    ,; //14 -> Opcional, Carregar Todos os Campos
      NIL    ,; //15 -> Opcional, Nao Carregar os Campos Virtuais
      NIL    ,; //16 -> Opcional, Utilizacao de Query para Selecao de Dados
      NIL    ,; //17 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
      NIL    ,; //18 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
      NIL    ,; //19 -> Carregar Coluna Fantasma
      NIL    ,; //20 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
      NIL    ,; //21 -> Verifica se Deve Checar se o campo eh usado
      NIL    ,; //22 -> Verifica se Deve Checar o nivel do usuario
      NIL    ,; //23 -> Verifica se Deve Carregar o Elemento Vazio no aCols
      @aZ09Keys  ,; //24 -> [@]Array que contera as chaves conforme recnos
      @lLock   ,; //25 -> [@]Se devera efetuar o Lock dos Registros
      @lExclu    ; //26 -> [@]Se devera obter a Exclusividade nas chaves dos registros
      );
      ),;
      IF( lExecLock , ( lLock .and. lExclu ) , .T. );
      }
      IF !( lLocks := WhileNoLock( "Z09" , NIL , NIL , 1 , 1 , .T. , 1 , 5 , bGetZ09 ) )
         Break
      EndIF
      MkArrEdFlds( nOpc , aZ09Header , aZ09VisuEn , aZ09VirtEn , @aZ09NaoAlt , @aZ09Altera , @aZ09Fields )
      For nLoop := 1 To nZ09Usado
         SetMemVar( aZ09Header[ nLoop , __AHEADER_FIELD__ ] , aZ09Cols[ 01 , nLoop ] , .T. )
      Next nLoop
      cZ09Fil  := Z09->Z09_FILIAL
      cZ09Codigo := Z09->Z09_CODIGO
      cZ08KeySeek := cZ09Fil+cZ09Codigo
      Z08->( dbSetOrder( nZ08Order ) )
      Z08->( dbSeek( cZ08KeySeek , .F. ) )
      bGetZ08 := { |lLock,lExclu| IF( lExecLock , ( lLock := .T. , lExclu := .T. ) , aZ08Keys := NIL ),;
      aCols := Z08->(;
      GdBuildCols( @aHeader  ,; //01 -> Array com os Campos do Cabecalho da GetDados
      @nZ08Usado  ,; //02 -> Numero de Campos em Uso
      @aZ08VirtGd  ,; //03 -> [@]Array com os Campos Virtuais
      @aZ08VisuGd  ,; //04 -> [@]Array com os Campos Visuais
      "Z08"   ,; //05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
      aZ08NotFields ,; //06 -> Opcional, Campos que nao Deverao constar no aHeader
      @aZ08Recnos  ,; //07 -> [@]Array unidimensional contendo os Recnos
      "Z09"      ,; //08 -> Alias do Arquivo Pai
      cZ08KeySeek  ,; //09 -> Chave para o Posicionamento no Alias Filho
      NIL    ,; //10 -> Bloco para condicao de Loop While
      NIL    ,; //11 -> Bloco para Skip no Loop While
      NIL    ,; //12 -> Se Havera o Elemento de Delecao no aCols
      NIL    ,; //13 -> Se Sera considerado o Inicializador Padrao
      NIL    ,; //14 -> Opcional, Carregar Todos os Campos
      NIL    ,; //15 -> Opcional, Nao Carregar os Campos Virtuais
      NIL    ,; //16 -> Opcional, Utilizacao de Query para Selecao de Dados
      .F.    ,; //17 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
      .F.    ,; //18 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
      NIL    ,; //19 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
      NIL    ,; //20 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
      NIL    ,; //21 -> Verifica se Deve Checar se o campo eh usado
      NIL    ,; //22 -> Verifica se Deve Checar o nivel do usuario
      NIL    ,; //23 -> Verifica se Deve Carregar o Elemento Vazio no aCols
      @aZ08Keys  ,; //24 -> [@]Array que contera as chaves conforme recnos
      @lLock   ,; //25 -> [@]Se devera efetuar o Lock dos Registros
      @lExclu   ,; //26 -> [@]Se devera obter a Exclusividade nas chaves dos registros
      1    ,; //27 -> Numero maximo de Locks a ser efetuado
      Altera    ; //28 -> Utiliza Numeracao na GhostCol
      );
      ),;
      IF( lExecLock , ( lLock .and. lExclu ) , .T. );
      }
      IF !( lLocks := WhileNoLock( "Z08" , NIL , NIL , 1 , 1 , .T. , 1 , 5 , bGetZ08 ) )
         Break
      EndIF
      IF ( nOpc == 3  ) //Inclusao
         GdDefault( NIL , "Z09" , aZ09Header , @aZ09Cols , NIL , .F. )
      else
         aZ09Altera:={"Z09_DESCR", "Z09_FERR"}
      EndIF
      aSvZ09Cols := aClone( aZ09Cols )
      aSvZ08Cols := aClone( aCols )
      //************************************************************
      lMod3Ret := Modelo3(;
      cCadastro      ,; //cTitulo
      "Z09"         ,; //cAlias1
      "Z08"       ,; //cAlias2
      @aZ09Fields      ,; //aMyEncho/
      "u_Mod3Lok()" ,; //cLinOk
      "u_Mod3Tok()" ,; //cTudoOk
      nOpc       ,; //nOpcE
      nOpcGD       ,; //nOpcG,
      NIL        ,; //cFieldOk,
      .T.        ,; //lVirtual
      999        ,; //nLinhas
      aZ09Altera      ,; //aAltEnchoice
      NIL        ,; //nFreeze,
      {{"", {|| u_IncPst()},"Inclui Ferrramenta"}},; //aButtons
      NIL        ,; //aCordW
      NIL         ; //nSizeHeader
      )
      //************************************************************
      IF ( lMod3Ret )
         IF ( nOpc != 2 )
            MsAguarde(;
            { ||;
            Mod3Ex1Grv(;
            @nOpc  ,; //01 -> Opcao de Acordo com aRotina
            @nReg  ,; //02 -> Numero do Registro do Arquivo Pai ( Z08 )
            @aZ09Header ,; //03 -> Campos do Arquivo Pai ( Z09 )
            @aZ09VirtEn ,; //04 -> Campos Virtuais do Arquivo Pai ( Z09 )
            @aZ09Cols ,; //05 -> Conteudo Atual dos Campos do Arquivo Pai ( Z09 )
            @aSvZ09Cols ,; //06 -> Conteudo Anterior dos Campos do Arquivo Pai ( Z09 )
            @aHeader ,; //07 -> Campos do Arquivo Filho ( Z08 )
            @aCols  ,; //08 -> Itens Atual do Arquivo Filho ( Z08 )
            @aSvZ08Cols ,; //09 -> Itens Anterior do Arquivo Filho ( Z08 )
            @aZ08VirtGd ,; //10 -> Campos Virtuais do Arquivo Filho ( Z08 )
            @aZ08Recnos  ; //11 -> Recnos do Arquivo Filho ( Z08 )
            );
            };
            )
         EndIF
      EndIF
   END SEQUENCE
   FreeLocks( "Z08" , aZ08Recnos , .T. , aZ08Keys )
   FreeLocks( "Z09" , aZ09Recnos , .T. , aZ09Keys )
Return( NIL )
//*********************************************************
User Function Mod3Lok()     // valida linha Presets (DESATIVADA)
   Local lLinOk    := .T.
   //Local aCposKey
   //Return .t.
   //Begin Sequence
   //   IF !( GdDeleted() )
   //      //
   //   EndIF
   //End Sequence
Return( lLinOk )
//*********************************************************
User Function Mod3Tok()  // tudoOk Presets
   Local lTudoOk  := .T.
   //Local nLoop
   //Local nLoops
   //Local nDeleted
   //IF ( Type( "n" ) <> "N" )
   //   Private n := 0
   //EndIF
   //Begin Sequence
   //   nDeleted := GdFieldPos( "GDDELETED" )
   //   nLoops := Len( aCols )
   //   For nLoop := 1 To nLoops
   //      n := nLoop
   //      IF !( aCols[ n , nDeleted ] )     não tem validacao especifica até 08/10/19
   //         IF !( lTudoOk := Mod3Lok() )
   //            Break
   //         EndIF
   //      EndIF
   //   Next nLoop
   //End Sequence
Return( lTudoOk  )
//*********************************************************
Static Function Mod3Ex1Grv( nOpc  ,; //01 -> Opcao de Acordo com aRotina
   nReg  ,; //02 -> Numero do Registro do Arquivo Pai ( Z09 )
   aZ09Header ,; //03 -> Campos do Arquivo Pai ( Z09 )
   aZ09VirtEn ,; //04 -> Campos Virtuais do Arquivo Pai ( Z09 )
   aZ09Cols ,; //05 -> Conteudo Atual dos Campos do Arquivo Pai ( Z09 )
   aSvZ09Cols ,; //06 -> Conteudo Anterior dos Campos do Arquivo Pai ( Z09 )
   aZ08Header ,; //07 -> Campos do Arquivo Filho ( Z08 )
   aZ08Cols ,; //08 -> Itens Atual do Arquivo Filho ( Z08 )
   aSvZ08Cols ,; //09 -> Itens Anterior do Arquivo Filho ( Z08 )
   aZ08VirtGd ,; //10 -> Campos Virtuais do Arquivo Filho ( Z08 )
   aZ08Recnos  ; //11 -> Recnos do Arquivo Filho ( Z08 )
   )
   Local aMestre := GdPutIStrMestre( 01 )
   Local aItens := {}
   Local cOpcao := IF( ( nOpc == 5 ) , "DELETE" , IF( ( ( nOpc == 3 ) .or. ( nOpc == 4 ) ) , "PUT" , NIL ) )
   Local cZ09Codigo := GetMemVar( "Z09_CODIGO" )
   Local lAllModif := .F.
   Local lZ09Modif := .F.
   Local lZ08Modif := .F.
   Local lZ08Delet := .F.
   Local aZ08ColDel
   Local aZ08RecDel
   Local nLoop
   Local nLoops
   Local nItens
   IF ( cOpcao == "DELETE" )
      GdSuperDel( aZ08Header , @aZ08Cols , NIL , .T. )
      lZ09Modif := .T.
   EndIF
   IF ( lZ08Modif := !ArrayCompare( aZ08Cols , aSvZ08Cols ) )
      IF ( cOpcao <> "DELETE" )
         GdSuperDel( aZ08Header , @aZ08Cols , NIL , .T. , GdGetBlock( "Z08" , aZ08Header , .F. ) )
      EndIF
      lZ08Delet := GdSplitDel( aZ08Header , @aZ08Cols , @aZ08Recnos , @aZ08ColDel , @aZ08RecDel )
   EndIF
   IF ( lZ08Modif )
      IF ( lZ08Delet )
         aAdd( aItens , GdPutIStrItens() )
         nItens := Len( aItens )
         aItens[ nItens , 01 ] := "Z08"
         aItens[ nItens , 02 ] := NIL
         aItens[ nItens , 03 ] := aClone( aZ08Header )
         aItens[ nItens , 04 ] := aClone( aZ08ColDel )
         aItens[ nItens , 05 ] := aClone( aZ08VirtGd )
         aItens[ nItens , 06 ] := aClone( aZ08RecDel )
         aItens[ nItens , 07 ] := {}
         aItens[ nItens , 08 ] := NIL
         aItens[ nItens , 09 ] := NIL
         aItens[ nItens , 10 ] := ""
      EndIF
      aAdd( aItens , GdPutIStrItens() )
      nItens := Len( aItens )
      aItens[ nItens , 01 ] := "Z08"
      aItens[ nItens , 02 ] := {{ "FILIAL" , xFilial("Z08")  },{ "CODIGO"  , cZ09Codigo }}
      aItens[ nItens , 03 ] := aClone( aZ08Header )
      aItens[ nItens , 04 ] := aClone( aZ08Cols   )
      aItens[ nItens , 05 ] := aClone( aZ08VirtGd )
      aItens[ nItens , 06 ] := aClone( aZ08Recnos )
      aItens[ nItens , 07 ] := {}
      aItens[ nItens , 08 ] := NIL
      aItens[ nItens , 09 ] := NIL
      aItens[ nItens , 10 ] := ""
   EndIF
   IF !( lZ09Modif )
      nLoops := Len( aZ09Header )
      ttres:=valtype(aZ09Cols[ 01 , 01])=="A"
      For nLoop := 1 To nLoops
         if ttres
            aZ09Cols[ 01 , 01, nLoop ] := GetMemVar( aZ09Header[ nLoop , 02 ] )
         else
            aZ09Cols[ 01 , nLoop ] := GetMemVar( aZ09Header[ nLoop , 02 ] )
         endif
      Next nLoop
      lZ09Modif := !( ArrayCompare( aZ09Cols , aSvZ09Cols ) )
   EndIF
   lAllModif := ( ( lZ08Modif ) .or. ( lZ09Modif ) )
   IF ( lAllModif )
      aMestre[ 01 , 01 ] := "Z09"
      aMestre[ 01 , 02 ] := nReg
      aMestre[ 01 , 03 ] := lZ09Modif
      aMestre[ 01 , 04 ] := aClone( aZ09Header )
      aMestre[ 01 , 05 ] := aClone( aZ09VirtEn )
      aMestre[ 01 , 06 ] := {}
      aMestre[ 01 , 07 ] := aClone( aItens )
      aMestre[ 01 , 08 ] := ""
      GdPutInfoData( aMestre , cOpcao , .F. , .F. )
      IF ( cOpcao <> "DELETE" )
         Z08->( FkCommit() )
         Z09->( FkCommit() )
      Else
         Z09->( FkCommit() )
         Z08->( FkCommit() )
      EndIF
   EndIF
Return( NIL )
//*********************************************************
user function IncPst
   local xobj
   local p
   dbselectarea("Z09")
   if ConPad1(,,,"Z09F")
      xObj:=CallMod2Obj()
      p:=xObj:oBrowse:nAt
      IF LEN(ACOLS)==1
         if empty(acols[p][1])
            acols[p]:={z09->z09_codigo, z09->z09_descr , 1, .T.,"","",.F.}
         else
            aadd(aCols,{z09->z09_codigo, z09->z09_descr , 1, .T.,"","",.F.})
         endif
      ELSE
         if empty(acols[p][1])
            acols[p]:={z09->z09_codigo, z09->z09_descr , 1, .T.,"","",.F.}
         else
            aadd(aCols,{z09->z09_codigo, z09->z09_descr , 1, .T.,"","",.F.})
         endif
      ENDIF
   endif
return .t.
//*********************************************************
user function sldloc(lF11)   //  saldos no local
   Private filSb1:=xFilial("SB1")
   Private filZ01:=xFilial("Z01")
   Private filZ04:=xFilial("Z04")
   Private c4CodLoc   := Space(08)
   Private c4Descri   := Space(15)
   Private a4browse   :={}
   Default lf11:=.f.
   if lf11
      SetKey(VK_F11, NIL)
      c4CodLoc:=ccracha
   endif
   aadd(a4browse, {"", "", TRANSFORM(0,"@E 999,999")})
   SetPrvt("o4Dlg1","o4Say1","o4Say2","o4Say3","o4Get1","o4Get2","o4Brw1","o4Btn1","o4Btn2")
   o4Dlg1     := MSDialog():New( 092,232,625,846,"Saldos No Local",,,.F.,,,,,,.T.,,,.T. )
   o4Say1     := TSay():New( 004,008,{||"Local"  },o4Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o4Say2     := TSay():New( 004,072,{||"Descrição"},o4Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o4Say3     := TSay():New( 032,200,{||"Qtd.Total:"},o4Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,050,008)
   o4Get1     := TGet():New( 016,008,{|u| If(PCount()>0,c4CodLoc:=u,c4CodLoc)},o4Dlg1,050,008,'@!',{||sldloc1()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"Z01","c4CodLoc",,)
   o4Get2     := TGet():New( 016,072,{|u| If(PCount()>0,c4Descri:=u,c4Descri)},o4Dlg1,224,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c4Descri",,)
   o4Brw1     := TCBrowse():New(056,008,373, 220,, {"Codigo","Descricao","Saldo"}, {50,50,50}, o4Dlg1,,,,, {||} ,, ,, , ,,.F. ,  ,.T.  , , .F.,  , , )
   o4Brw1:SetArray(a4browse)
   o4Brw1:bLine := {||{ a4browse[o4Brw1:nAt,01], a4browse[o4Brw1:nAt,02], a4browse[o4Brw1:nAt,03]}}
   o4Btn1     := TButton():New( 032,072,"LIMPA" ,o4Dlg1,{||sldloc2()},037,012,,,,.T.,,"",,,,.F. )
   o4Btn2     := TButton():New( 032,136,"Fecha",o4Dlg1,{||o4Dlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   o4Dlg1:Activate(,,,.T.)
   if lF11
      SetKey(VK_F11, {|| u_sldloc(.t.)})
   endif
return
//*********************************************************
static function sldloc1   // atualiza browse de localizacao de feramentas
   local cquery
   local qtdtot:=0
   if empty(c4CodLoc)
      return .t.
   endif
   c4Descri:=posicione("Z01",1,filz01+c4CodLoc,"Z01_DESCRI")
   if empty(c4Descri)
      alert("Local Invalido !")
      return .f.
   endif
   cquery:="SELECT Z04_CODIGO AS ZLOCAL, B1_DESC AS ZDESCRI, Z04_SALDO AS ZSALDO"
   cquery+=" FROM "+retsqlname("Z04")+" Z4 "
   cquery+=" INNER JOIN "+retsqlname("SB1")+" B1 ON (B1_FILIAL='"+FILSB1+"' AND Z04_CODIGO=B1_COD AND B1.D_E_L_E_T_=' ' )"
   cquery+=" WHERE Z4.D_E_L_E_T_=' '"
   cquery+=" AND (Z04_LOCAL='"+c4CodLoc+"' AND Z04_SALDO<>0)"
   cquery+=" ORDER BY Z04_DESCRI"
   cquery:= ChangeQuery(cquery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cquery),"LZ04",.T.,.T.)
   dbgotop()
   a4browse:={}
   do while !eof()
      aadd(a4browse, {LZ04->ZLOCAL, LZ04->ZDESCRI, TRANSFORM(LZ04->ZSALDO,"@E 999,999")})
      qtdtot:=qtdtot+LZ04->ZSALDO
      dbskip()
   enddo
   IF LEN(A4BROWSE)==0
      aadd(a4browse, {"", "", TRANSFORM(0,"@E 999,999")})
   ENDIF
   DBSELECTAREA("LZ04")
   DBCLOSEAREA()
   o4Say3:SetText("Qtd.Total: "+transform(qtdtot,"@E 999,999"))
   o4Say3:CtrlRefresh()
   o4Brw1:ResetLen()
   o4Brw1:aArray:=a4browse
   o4brw1:Refresh()
return .t.
//*********************************************************
static function sldloc2   // inicia nova consulta de localizacao
   c4CodLoc=space(08)
   c4Descri:=space(15)
   a4browse:={}
   aadd(a4browse, {"", "", TRANSFORM(0,"@E 999,999")})
   o4Brw1:ResetLen()
   o4Brw1:aArray:=a4browse
   o4brw1:Refresh()
   o4Say3:SetText("Qtd.Total: ")
   o4Say3:CtrlRefresh()
   o4Get1:Setfocus()
return .t.
//**********************************************************
User Function VIEWMOV  // Visualiza / Imprime Retiradas da Ferramentaria
   Private cCadastro := "Visualiza / Imprime Retiradas da Ferramentaria"
   Private aRotina  := {{ "Pesquisar" , "AxPesqui" , 0 , 1 ,0  , .F. }, { "Imprimir"  , "u_RMovFer()" , 0 , 2 ,0  , NIL }}
   mBrowse( 6 , 1 , 22 , 75 , "Z03" )
Return( NIL )
//*********************************************************
user function rmovfer(pnumop)   // imprime retirada da ferramentaria.
   Local cDesc1       := "Movimento da Ferramentaria por OPERACAO"
   Local cDesc2       := ""
   Local cDesc3       := "Movimento Ferramentaria"
   Local titulo       := "Movimento Ferramentaria"
   Local nLin         := 80
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local aOrd         := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 132
   Private tamanho    := "M"
   Private nomeprog   := "RMOVFER"
   Private nTipo      := 18
   Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "RMOVFER"
   Private cString    := ""
   Private qNumOp     := ""
   Private filSb1:=xFilial("SB1")
   Private filZ01:=xFilial("Z01")
   Private filZ03:=xFilial("Z03")
   Default pnumop     :=""
   dbselectarea("Z03")
   if empty(pNumOp)
      // se vier do menu, pega a posicção atual do ponteiro
      qNumOp:=z03->z03_numop
   else
      qNumOp:=pNumOp
   endif
   dbSetOrder(5)  // filial+numop
   dbseek(filZ03+qNumOp)
   titulo :=titulo+" - Operação "+z03->z03_numop
   Cabec1 := "Data : "+dtoc(z03->z03_dtmov)+ "    Hora : "+z03->z03_hrmov+"   Responsável : "+ z03->z03_cracha+"-"+posicione("Z01",1,filz01+z03->z03_cracha,"Z01_DESCRI")
   Cabec2 := "Codigo            Descricao                                           Quant               Origem         Destino"
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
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
//*********************************************************
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   local corigem
   local cdestin
   dbSelectArea("Z03")
   dbSetOrder(5)  // filial+numop
   dbseek(filZ03+qNumOp)
   While !EOF() .and. z03->z03_numop==qNumOp
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      corigem:=LEFT(posicione("Z01",1,filz01+z03->z03_origem,"Z01_DESCRI"),13)
      cdestin:=LEFT(posicione("Z01",1,filz01+z03->z03_destin,"Z01_DESCRI"),13)
      @nlin,000 psay z03->z03_codigo
      @nlin,018 psay left(z03->z03_descri,48)
      @nlin,070 psay z03->z03_quant picture "@E 999,999"
      @nlin,090 psay if(empty(corigem),z03->z03_origem,corigem)
      @nlin,105 psay if(empty(cdestin),z03->z03_destin,cdestin)
      //          1         2         3         4         5         6         7         8         9         0         1         2         3
      //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
      //Codigo            Descricao                                           Quant               Origem         Destino
      //123456789012345   123456789012345678901234567890123456789012345678    999.999             1234567890123  1234567890123
      nLin := nLin + 1
      dbSkip()
   EndDo
   @nlin,000 psay replicate("-",130)
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
return
//**********************************************************
Static function DtToSd
   // ----------------------------------------------------
   // Paulo Machado - 13/12/18
   // converte um string datetime em system time windows.
   // retorno   : float
   // ----------------------------------------------------
   local dtfmt:= Set(_SET_DATEFORMAT, 'mm/dd/yyyy')
   local dini := ctod("30/12/1899")
   LOCAL PDT  := dtoc(DATE())+" "+TIME()    // FORMATO DD/MM/YYYY HH:MM:SS
   local ddata:=  ctod(substr(pdt,1,10))
   local ndias:= ddata-dini
   Local fator:= 0.000011574074074
   local hor  := val(substr(pdt,12,2))*(fator*3600)
   local min  := val(substr(pdt,15,2))*(fator*  60)
   local seg  := val(substr(pdt,18,2))*(fator)
   Set(_SET_DATEFORMAT, dtfmt)
return round(ndias+hor+min+seg,5)
//**********************************************************
user function refzfrr  // reafaz saldos em Z04
   Local i
   // uso em modo exclusivo
   // não tem chamada em lugar algum (uso técnico)
   // zap a z04 via SDU previamente.
   //---------------------------------------¦
   filz04:=xFilial("Z04")
   filz03:=xFilial("Z03")
   filz01:=xFilial("Z01")
   filzB1:=xFilial("SB1")
   dbselectarea("Z04")
   dbsetorder(1)  // filial+codigo+local
   dbselectarea("Z03")
   dbsetorder(4)  // filial+codigo+data+hora
   dbgotop()
   do while !eof()
      dbselectarea("Z04")
      dbseek(filZ04+z03->z03_codigo+z03->z03_destin)
      if !found()
         // CRIA ENDERECOS DE FERRAMENTARIA
         dbselectarea("SB1")
         dbsetorder(1)  // filial+codigo
         dbseek(filb1+z03->z03_codigo)
         dbselectarea("Z01")   // locais
         dbsetorder(1)         // filial+codigo
         dbselectarea("Z04")  // saldos por local
         dbsetorder(1)        // filial+codigo+local
         for i:=1 to 4
            campo:=&("sb1->b1_frloc0"+str(i,1,0))
            IF !EMPTY(CAMPO)
               dbselectarea("Z01")
               dbseek(filz01+campo)
               dbselectarea("Z04")
               dbseek(filz04+sb1->b1_cod+campo)
               if !found()
                  reclock("Z04",.t.)
                  Z04->Z04_FILIAL :=FILZ04
                  z04->z04_codigo :=sb1->b1_cod
                  z04->z04_local  :=campo
                  z04->z04_descri :=z01->z01_descri
                  z04->z04_tipo   :=z01->z01_tipo
                  msunlock()
               endif
            ENDIF
         next
         dbselectarea("Z04")
         dbseek(filZ04+z03->z03_codigo+z03->z03_destin)
      endif
      z03codigo:=z03->z03_codigo
      z03origem:=z03->z03_origem
      z03quant :=z03->z03_quant
      z03destin:=z03->z03_destin
      // registra saida
      if !(alltrim(z03origem)$"BAIXA/INVEN")  // nao valida estoque
         dbselectarea("Z04")
         dbseek(filz04+z03codigo+z03origem)
         reclock("Z04",.f.)
         z04->z04_saldo:=z04->z04_saldo-z03quant
         msunlock()
      endif
      // registra entrada
      if !(alltrim(z03destin)$"BAIXA/INVEN")  // nao valida estoque
         dbselectarea("Z04")
         dbsetorder(1)
         dbseek(filz04+z03codigo+z03destin)
         reclock("Z04",.f.)
         z04->z04_saldo:=z04->z04_saldo+z03quant
         msunlock()
      endif
      dbselectarea("Z03")
      dbskip()
   enddo
   alert("Refaz Concluido")
return
//*********************************************************
static function impgraf
   Local I
   local pospst  :=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z09_CODIGO"})//20 A PARTIR DE 10/08/19 (ERA 15)
   local poscod  :=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODIGO"})//15
   local posdsc  :=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESCRI"})//50
   local posqtd  :=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_QUANT"}) //10,2
   local posori  :=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})//8
   local posdel  :=LEN(obrw1:acols[1])
   Private lAdjustToLegacy:= .T.
   Private lDisableSetup  := .T.
   Private lRaw           := .F.
   Private lViewPDF       := .T.
   Private cFilePrint     := ""
   Private cLocal         := "C:\TEMP\"
   Private cFileLogo      := "\SYSTEM\LOGO-PEDCOM.PNG"
   Private cArquivo       := "FERRGRAF.pdf"
   Private nPagina        := 1
   //
   oPrint  := FWMSPrinter():New(cArquivo, IMP_PDF,   lAdjustToLegacy, cLocal, lDisableSetup,,,,,,lRaw, lViewPDF )
   oFont08  := TFontEx():New(oPrint,"Courier New",08,08,.F.,.T.,.F.)
   oFont09  := TFontEx():New(oPrint,"Courier New",09,09,.F.,.T.,.F.)
   oFont10  := TFontEx():New(oPrint,"Courier New",10,10,.F.,.T.,.F.)
   oFont11  := TFontEx():New(oPrint,"Courier New",11,11,.F.,.T.,.F.)
   oFont12  := TFontEx():New(oPrint,"Courier New",12,12,.F.,.T.,.F.)
   oFont07  := TFont():New('Courier New',07,07,,.F.,,,,.T.,.F.)
   oFont08  := TFont():New('Courier New',08,08,,.F.,,,,.T.,.F.)
   oFont09  := TFont():New('Tahoma',09,09,,.F.,,,,.T.,.F.)
   oFont09n := TFont():New('Tahoma',09,09,,.T.,,,,.T.,.F.)
   oFont10  := TFont():New('Tahoma',10,10,,.F.,,,,.T.,.F.)
   oFont10n := TFont():New('Courier New',10,10,,.T.,,,,.T.,.F.)
   oFont11  := TFont():New('Tahoma',11,11,,.F.,,,,.T.,.F.)
   oFont12  := TFont():New('Tahoma',12,12,,.F.,,,,.T.,.F.)
   oFont12n := TFont():New('Tahoma',12,12,,.T.,,,,.T.,.F.)
   oFont13  := TFont():New('Tahoma',13,13,,.F.,,,,.T.,.F.)
   oFont13n := TFont():New('Tahoma',13,13,,.T.,,,,.T.,.F.)
   oFont14  := TFont():New('Tahoma',14,14,,.F.,,,,.T.,.F.)
   oFont14n := TFont():New('Tahoma',14,14,,.T.,,,,.T.,.F.)
   oFont15  := TFont():New('Courier New',15,15,,.F.,,,,.T.,.F.)
   oFont15n := TFont():New('Tahoma',15,15,,.T.,,,,.T.,.F.)
   oFont18  := TFont():New('Arial',18,18,,.F.,,,,.T.,.F.)
   oFont18n := TFont():New('Arial',18,18,,.T.,,,,.T.,.F.)
   oFont16  := TFont():New('Arial',16,16,,.F.,,,,.T.,.F.)
   oFont16n := TFont():New('Arial',16,16,,.T.,,,,.T.,.F.)
   oFont20  := TFont():New('Arial',20,20,,.F.,,,,.T.,.F.)
   oFont20n := TFont():New('Arial',20,20,,.T.,,,,.T.,.F.)
   oFont22  := TFont():New('Arial',22,22,,.F.,,,,.T.,.F.)
   oFont24n := TFont():New('Arial',24,24,,.T.,,,,.T.,.F.)
   oPrint:SetResolution(72)
   oPrint:SetLandscape()
   oPrint:SetPaperSize(9)     // A4
   oPrint:SetMargin(1,1,1,1)  // nEsquerda, nSuperior, nDireita, nInferior
   oPrint:cPathPDF := cLocal  // caminho onde será gravado o PDF
   oPrint:StartPage()
   xli:=06
   cabcot()
   FOR I:=1 TO len(obrw1:acols)
      oPrint:Say(xl(xli,14), xc(001), obrw1:acols[i][pospst]   ,oFont14n)
      oPrint:Say(xl(xli,14), xc(018), obrw1:acols[i][poscod]   ,oFont14n)
      oPrint:Say(xl(xli,14), xc(044), obrw1:acols[i][posdsc]  ,oFont14n)
      IF EMPTY(obrw1:acols[i][posdel])
         oPrint:Say(xl(xli,14), xc(096), transform(obrw1:acols[i][posqtd],"@E 999,999") ,oFont14n)
         oPrint:Say(xl(xli,14), xc(108), obrw1:acols[i][posrea]   ,oFont14n)
         oPrint:Say(xl(xli,14), xc(121), obrw1:acols[i][posesp]   ,oFont14n)
         oPrint:Say(xl(xli,14), xc(133), obrw1:acols[i][posori]   ,oFont14n)
      ELSE
         oPrint:Say(xl(xli,14), xc(096), "JA RETIRADO/NAO ENTREGUE" ,oFont14n)
      ENDIF
      xli:=xli+1
      //--------------------
      dbselectarea("Z04")
      DBSETORDER(1)  // FILIAL+CODIGO+LOCAL
      dbseek(filz04+obrw1:acols[i][poscod])
      tsld:=0
      do while !eof() .and. z04->z04_codigo==obrw1:acols[i][poscod]
         if z04->z04_saldo>0
            oPrint:Say(xl(xli,14), xc(084), z04->z04_local +"   "  ,oFont14n)
            oPrint:Say(xl(xli,14), xc(096), transform(z04->z04_saldo,"@E 999,999") ,oFont14n)
            tsld:=tsld+z04->z04_saldo
            xli:=xli+1
            if xli>=35
               rodcot()
               oPrint:StartPage()
               NPAGINA:=NPAGINA+1
               XLI:=06
               CABCOT()
            ENDIF
         endif
         dbselectarea("Z04")
         dbskip()
      enddo
      if tsld==0
         oPrint:Say(xl(xli,14), xc(084), "S E M   S A L D O"  ,oFont14n)
         xli:=xli+1
      endif
      //
      oPrint:Line(xl(xli-1,14)+5 , 010 , xl(xli-1,14)+5 , 2290 )
      //
      if xli>=35  .and. I<len(obrw1:acols)
         rodcot()
         oPrint:StartPage()
         NPAGINA:=NPAGINA+1
         XLI:=06
         CABCOT()
      ENDIF
   next
   rodcot()
   oPrint:Preview()
   FreeObj(oPrint)
   oPrint := Nil
return
//*********************************************************
Static Function CabCot
   // box      top  esq  bot  dir
   oPrint:box( 070,  015, 340, 2290)
   // dados COPE
   oPrint:SayBitmap(073,070,cFileLogo,400,240)
   oPrint:Say(160,0540,AllTrim(Upper(SM0->M0_NOMECOM)),oFont18n)
   oPrint:Say(270,0540,OemToAnsi('SELECAO DE FERRAMENTAS PARA MOVIMENTACAO NA FERRAMENTARIA'),oFont18n)
   oPrint:Say(310,1800,'Página.: '+Transform(nPagina,'@R 99'),oFont14)
   //
   oPrint:Say(390,xc(001),"Preset/Ferram     Cod.Componente               Descricao                                                Quantid                                   Origem",oFont14n)
   oPrint:Line(410 , 010 , 410 , 2290 )
   // ======================
Return NIL
//*********************************************************
static function xl(plin,ptam)
   salto:=25
   if     ptam== 8
      salto:=22
   elseif ptam== 9
      salto:=26
   elseif ptam==10
      salto:=30
   elseif ptam==11
      salto:=34
   elseif ptam==12
      salto:=36
   elseif ptam==14
      salto:=80
   endif
return  plin*salto
//*********************************************************
static function xc(pcol)
return  pcol*15.6
//*********************************************************
Static Function RodCot
   //oPrint:Box(  xl(36,14) ,  010 , xl(36,14) , 2290 ) // Box do rodape'
   //oPrint:Say(xl(096,09),020,"Observacoes :",oFont09)
   oPrint:Line(xl(36,14) , 010 , xl(36,14) , 2290 )
return
//*********************************************************
User Function ferrsb1()  // EXIBE B1 FILTRADO SOMENTE COM FERRAMENTAS.
   LOCAL cFiltro   := nil //  << filtro para o browser " B1_GRUPO='0035' "
   Local nUsado := 0
   Private aRotina :=  {{"Pesquisar"  ,"axPesqui", 0 , 1},;  //"Pesquisar"
   { "Visualizar" ,"u_FSB1VIS", 0 , 2},;  //"Visualizar"
   { "Alterar"    ,"u_FSB1ALT", 0 , 4}}   //"Alterar"
   //{ "Incluir"    ,"u_Inclui", 0 , 3},;  //"Incluir" inclusao e alteração deve ser feita pelo cadastro de produtos
   //{ "Excluir"    ,"u_Deleta", 0 , 5}}  //"Excluir"
   Private aFixe := {}
   Private campos_lista := 'B1_COD|B1_DESC|B1_TIPO|B1_FRESTMI|B1_FRLOC01|B1_FRLOC02|B1_FRLOC03|B1_FRLOC04|B1_FRCODFM|B1_FRCODGR|B1_FRCODSB|B1_FRCODGR|B1_FRCODSB|B1_FRNOMFM|B1_FRNOMGR|B1_FRNOMSB'
   dbSelectArea("SX3")
   SX3->(dbSetOrder(1))
   SX3->(dbSeek("SB1"))
   While SX3->(!Eof()).And.(alltrim(SX3->x3_arquivo)=="SB1")
      If !(Alltrim(SX3->x3_campo)$campos_lista)
         SX3->(dbSkip())
         Loop
      Endif
      nUsado:=nUsado+1
      Aadd(aFixe,{ TRIM(SX3->x3_titulo), SX3->x3_campo, SX3->x3_picture,;
      SX3->x3_tamanho, SX3->x3_decimal,"AllwaysTrue()",;
      SX3->x3_usado, SX3->x3_tipo, SX3->x3_arquivo, SX3->x3_context } )
      SX3->(dbSkip())
   End
   dbSelectArea("SB1")
   mBrowse(6,1,22,75,"SB1",aFixe,,,,,,,,,,,,,cFiltro)
Return(.T.)
//*************************************************
User Function FSB1ALT()
   Private nOpca := 0
   Private aCpos := {"B1_FRESTMI","B1_FRLOC01","B1_FRLOC02","B1_FRLOC03","B1_FRLOC04","B1_FRCODFM","B1_FRCODGR","B1_FRCODSB"}  // CAMPOS que permite edição
   Private aAcho := {"B1_COD","B1_DESC","B1_TIPO","B1_FRESTMI","B1_FRLOC01","B1_FRLOC02","B1_FRLOC03","B1_FRLOC04","B1_FRCODFM","B1_FRNOMFM","B1_FRCODGR","B1_FRNOMGR","B1_FRCODSB","B1_FRNOMSB","NOUSER"}
   Private cCadastro := "Alteração da Ferramentaria"
   dbSelectArea("SB1")
   nOpca := AxAltera("SB1" ,SB1->(Recno()), 3,aAcho,aCpos,,,"AllwaysTrue()",,,,,,,.T.,,,,,)
Return nOpca
//*************************************************
User Function FSB1VIS()
   Local nOpca := 0
   Private cCadastro := "Visualização da Ferramentaria"
   Private aAcho := {"B1_COD","B1_DESC","B1_TIPO","B1_FRESTMI","B1_FRLOC01","B1_FRLOC02","B1_FRLOC03","B1_FRLOC04","B1_FRCODFM","B1_FRNOMFM","B1_FRCODGR","B1_FRNOMGR","B1_FRCODSB","B1_FRNOMSB","NOUSER"}
   dbSelectArea("SB1")
   nOpca := AxVisual("SB1",SB1->(Recno()),2,aAcho,,,"AllwaysTrue()",       ,,,,,,,,,)
Return nOpca
//*************************************************
User Function RELMOVIE
   Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2        := "de acordo com os parametros informados pelo usuario."
   Local cDesc3        := "Movimento Frerramentaria"
   Local titulo        := "Movimento Frerramentaria"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local aOrd    := {}
   Local nn
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt       := ""
   Private limite      := 220
   Private tamanho     := "G"
   Private nomeprog    := "RELMOVIE"
   Private nTipo       := 15
   Private aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey    := 0
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "RELMOVIE"
   Private cString  := ""
   Private cPerg    := "RELMOVIMEN"
   Private aPerg    :={}
   //CADASTRO DE PRGUNTAS
   aAdd( aPerg , { "01",  "Codigo de     :", "mv_ch1", "C" ,  15, 0, "MV_PAR01" , "G", "", "", 0 ,"", "","",""})
   aAdd( aPerg , { "02" , "Codigo ate    :", "mv_ch2", "C" ,  15, 0, "MV_PAR02" , "G", "", "", 0 ,"", "","",""})
   aAdd( aPerg , { "03" , "Data de       :", "mv_ch3", "D" ,  08, 0, "MV_PAR03" , "G", "", "", 0 ,"", "","",""})
   aAdd( aPerg , { "04" , "Data ate      :", "mv_ch4", "D" ,  08, 0, "MV_PAR04" , "G", "", "", 0 ,"", "","",""})
   aAdd( aPerg , { "05" , "Usuario Cracha:", "mv_ch5", "C" ,  08, 0, "MV_PAR05" , "G", "Z013", "", 0 ,"", "","",""})
   aAdd( aPerg , { "06" , "Origem        :", "mv_ch6", "C" ,  08, 0, "MV_PAR06" , "G", "Z012", "", 0 ,"", "","",""})
   aAdd( aPerg , { "07" , "Destino       :", "mv_ch7", "C" ,  08, 0, "MV_PAR07" , "G", "Z012", "", 0 ,"", "","",""})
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
         SX1->X1_DEF03   := APERG[nn,14]
         SX1->X1_DEF04   := APERG[nn,15]
         MsUnlock()
      EndIf
   Next
   If !Pergunte(cPerg,.T.,"Movimento de Ferramentaria")
      Return
   Endif
   //---------0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
   //---------01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   Cabec1 := "Data        Hora   Cracha  Nome                            Codigo           Descricao                                           Quantid  E/S  Origem    Destino   Mot.Baixa"
   //         1234567890  12345  123456  123456789012345678901234567890  123456789012345  12345678901234567890123456789012345678901234567890  999,999   1   12345678  12345678  12345678901234567890
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunRMov(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//*************************************************
Static Function RunRMov(Cabec1,Cabec2,Titulo,nLin)
   Local cSQL
   LOCAL FILZ03:=retsqlname("Z03")
   LOCAL FILZ01:=retsqlname("Z01")
   LOCAL E_S:=""
   cSQL:= " SELECT Z03_NUMOP, Z03_DTMOV, Z03_HRMOV, Z03_CODIGO, Z03_DESCRI, Z03_ORIGEM, Z03_QUANT, Z03_DESTIN, Z03_CRACHA, Z03_CODMOT, Z03_MOTIVO,"
   cSQL+= " Z1O.Z01_DESCRI AS OORIGEM, Z1O.Z01_TIPO AS OTIPO,"
   cSQL+= " Z1D.Z01_DESCRI AS DORIGEM, Z1D.Z01_TIPO AS DTIPO,"
   cSQL+= " Z1C.Z01_DESCRI AS CDESCRI"
   cSQL+= " FROM " + FILZ03+" Z3 "
   cSQL+= " LEFT JOIN "+FILZ01+" Z1O ON (Z03_ORIGEM=Z1O.Z01_COD AND Z1O.D_E_L_E_T_=' ')"
   cSQL+= " LEFT JOIN "+FILZ01+" Z1D ON (Z03_DESTIN=Z1D.Z01_COD AND Z1D.D_E_L_E_T_=' ')"
   cSQL+= " LEFT JOIN "+FILZ01+" Z1C ON (Z03_CRACHA=Z1C.Z01_COD AND Z1C.D_E_L_E_T_=' ')"
   cSQL+= " WHERE Z03_FILIAL   = '"+XFILIAL("Z03")+"' AND Z3.D_E_L_E_T_=' '"
   If !EMPTY(MV_PAR01) .OR. !EMPTY(MV_PAR02)
      cSQL+= " AND Z03_CODIGO >= '" + MV_PAR01 + "' AND Z03_CODIGO <= '" + MV_PAR02 + "'"
   EndIf
   If !EMPTY(DTOS(MV_PAR03)) .OR. !EMPTY(DTOS(MV_PAR04))
      cSQL+= " AND Z03_DTMOV  >= '" + DTOS(MV_PAR03) + "' AND Z03_DTMOV  <= '" + DTOS(MV_PAR04) + "'"
   EndIf
   If !EMPTY(MV_PAR05)
      cSQL+= " AND Z03_CRACHA  = '" + MV_PAR05 + "'"
   EndIf
   If !EMPTY(MV_PAR06)
      cSQL+= " AND Z03_ORIGEM  = '" + ALLTRIM(MV_PAR06) + "'"
   EndIf
   If !EMPTY(MV_PAR07)
      cSQL+= " AND Z03_DESTIN  = '" + ALLTRIM(MV_PAR07) + "'"
   EndIf
   cSQL:= ChangeQuery(cSQL)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),"RZ03",.T.,.T.)
   DbSelectArea("RZ03")
   dbgotop()
   do while !eof()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      E_S:='S'
      IF (RZ03->Z03_ORIGEM=='INVEN' .OR. RZ03->DTIPO=='2' )
         // ENTRADA POR INVENTARIO OU RETORNO PARA ENDEREÇO
         E_S:='E'
      ENDIF
      @ nLin,000 pSAY stod(RZ03->Z03_DTMOV)
      @ nLin,012 pSAY RZ03->Z03_HRMOV
      @ nLin,019 pSAY RZ03->Z03_CRACHA
      @ nLin,027 pSAY SubStr(RZ03->CDESCRI,1,20)
      @ nLin,059 pSAY RZ03->Z03_CODIGO
      @ nLin,076 pSAY RZ03->Z03_DESCRI
      @ nLin,128 pSAY Z03_QUANT PICTURE "@E 999,999"
      @ nLin,138 pSAY E_S
      @ nLin,142 pSAY RZ03->Z03_ORIGEM
      @ nLin,152 pSAY RZ03->Z03_DESTIN
      @ nLin,162 pSAY RZ03->Z03_MOTIVO
      
      nLin := nLin + 1
      DbSelectArea("RZ03")
      dbSkip()
   EndDo
   DbSelectArea("RZ03")
   DbCloseArea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//*************************************************
User Function RELSALDO
   Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2        := "de acordo com os parametros informados pelo usuario."
   Local cDesc3        := "Relatório de Saldos de Produtos"
   Local titulo        := "Saldo de Ferramentas"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local aOrd    := {}
   Local nn
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt       := ""
   Private limite      := 132
   Private tamanho     := "M"
   Private nomeprog    := "RELSALDO" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo       := 18
   Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 2, "", 1}
   //   Private aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey    := 0
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "RELSALDO" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString  := "SB1"
   Private cPerg    := "RELATOSALD"
   Private aPerg    :={}
   //CADASTRO DE PRGUNTAS
   aAdd( aPerg , { "01",  "Produto de    :", "mv_ch1", "C" ,  15, 0, "MV_PAR01", "G", "SB1FER", "", 0 ,"", "",""})
   aAdd( aPerg , { "02" , "Produto até   :", "mv_ch2", "C" ,  15, 0, "MV_PAR02", "G", "SB1FER", "", 0 ,"", "",""})
   aAdd( aPerg , { "03" , "Lugar de      :", "mv_ch3", "C" ,  08, 0, "MV_PAR03", "G", "Z01C"   , "", 0 ,"", "",""})
   aAdd( aPerg , { "04" , "Lugar até     :", "mv_ch4", "C" ,  08, 0, "MV_PAR04", "G", "Z01C"   , "", 0 ,"", "",""})
   aAdd( aPerg , { "05" , "Tipo          :", "mv_ch5", "N" ,  01, 0, "MV_PAR05", "C", "", "", 1, "Analitico", "Sintético",""})
   aAdd( aPerg , { "06" , "Listar Zerados:", "mv_ch6", "N" ,  01, 0, "MV_PAR06", "C", "", "", 1, "Nao", "Sim",""})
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
      EndIf
   Next
   If !Pergunte(cPerg,.T.,"Saldo de Ferramentas")
      Return
   Endif
   //ANALITICO
   If MV_PAR05 == 1
      //                   10        20        30        40        50        60        70        8         9         0         1         2         3
      //         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
      Cabec1 := "Código           Descrição                                            Local            Descrição                               Saldo"
      //         123456789012345  123456789012345678901234567890123456789012345678901  123456789012345  12345678901234567890123456789012345   999,999
   Else
      //                   10   20     30   40     50   60        70        80
      //         012345678901234567890123456789012345678901234567890123456789012345678901234567890
      Cabec1 := "Código           Descrição                                            Saldo"
   EndIf
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   RptStatus({|| RunRSld(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//*********************************************************
Static Function RunRSld(Cabec1,Cabec2,Titulo,nLin)
   Local cSQL
   //ANALITICO
   If MV_PAR05 == 1
      cSQL:=" SELECT Z04_LOCAL, Z04_CODIGO,  Z01_DESCRI,  B1_DESC, Z04_SALDO   "
   Else
      cSQL:=" SELECT  Z04_CODIGO, B1_DESC, SUM( Z04_SALDO) AS SOMA "
   EndIf
   cSQL+=" FROM " + retsqlname("Z04") +" Z4"
   cSQL+=" INNER JOIN " + retsqlname("SB1") + " B1 ON ( Z04_CODIGO  = B1_COD AND B1.D_E_L_E_T_=' ' AND B1_FILIAL='"+xFilial("SB1")+"' ) "
   cSQL+=" LEFT JOIN Z01010 Z1 ON (Z04_LOCAL=Z01_COD AND Z1.D_E_L_E_T_=' ')"
   cSQL+=" WHERE Z04_FILIAL    = '"+xFilial("Z04")+"' "
   cSQL+=" AND   Z04_CODIGO >= '" + MV_PAR01 + "'"
   cSQL+=" AND   Z04_CODIGO <= '" + MV_PAR02 + "'"
   cSQL+=" AND   Z04_LOCAL  >= '" + MV_PAR03 + "'"
   cSQL+=" AND   Z04_LOCAL  <= '" + MV_PAR04 + "'"
   cSQL+=" AND   Z4.D_E_L_E_T_=' '"
   if mv_par06==1
      cSQL+="  AND   Z04_SALDO>0"
   endif
   If MV_PAR05 == 2
      cSQL+= " GROUP BY Z04_CODIGO, B1_DESC "
      cSQL+= " ORDER BY Z04_CODIGO, B1_DESC "
   else
      cSQL+= " ORDER BY Z04_CODIGO,Z04_LOCAL, B1_DESC "
   EndIf
   cSQL:= ChangeQuery(cSQL)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),"RZ04",.T.,.T.)
   DbSelectArea("RZ04")
   dbgotop()
   _IniCod:="ZZZZZ"
   DO WHILE !EOF()
      IF nLin> 55
         Cabec(Titulo,cabec1,cabec2,nomeprog,tamanho)
         nLin:= 8
      ENDIF
      //IMPRIME OS VALORES
      If MV_PAR05 == 1
         if RZ04->Z04_CODIGO<>_IniCod
            _IniCod:=RZ04->Z04_CODIGO
            @ nLin,000 pSAY RZ04->Z04_CODIGO
            @ nLin,017 pSAY left(RZ04->B1_DESC,50)
            @ nLin,070 pSAY RZ04->Z04_LOCAL
            @ nLin,087 pSAY LEFT(RZ04->Z01_DESCRI,35)
            @ nLin,125 pSAY RZ04->Z04_SALDO Picture "@E 999,999"
         else
            @ nLin,000 pSAY " "
            @ nLin,070 pSAY RZ04->Z04_LOCAL
            @ nLin,087 pSAY LEFT(RZ04->Z01_DESCRI,35)
            @ nLin,125 pSAY RZ04->Z04_SALDO Picture "@E 999,999"
         endif
      Else
         @ nLin,000 pSAY RZ04->Z04_CODIGO
         @ nLin,017 pSAY left(RZ04->B1_DESC,50)
         @ nLin,070 pSAY RZ04->SOMA         Picture "@E 999,999"
      EndIf
      nLin:=nlin+1
      DbSelectArea("RZ04")
      DBSkip()
   ENDDO
   DbSelectArea("RZ04")
   DbCloseArea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//*************************************************
User Function VldB1Z01(cLocFerr) // Valida se existe Endereco na Localização
   // CHAMADA NO X3_VLDUSER B1_FRLOC??
   Local _cVldB1Z:=getarea()
   Local filZ01:=xFilial("Z01")
   Local lRetorno := .T.
   Local _cFiltro := "Z01_TIPO='2'"
   if !empty(cLocFerr)
      dbselectarea("Z01")   // locais
      //Z01->(dbClearFilter())
      //Z01->(dbSetFilter({||&_cFiltro},_cFiltro))
      dbsetorder(1)         // filial+codigo
      dbseek(filz01+cLocFerr)
      if eof()
         Alert("Endereco ou Localizacao nao encontrada !"+chr(13)+chr(10)+"Informe o codigo correto ou deixe em branco")
         lRetorno:=.F.
      endif
   endif
   Z01->(dbClearFilter())
   restarea(_cVldB1Z)
Return(lRetorno)
//*************************************************
// AS ROTINAS ABAIXO SÃO DE OUTRA VERSÃO
//*************************************************
///*
//static function buscarec   // popula descricao do grupo de recurso
//cNomRec:=z01->z01_descri
//return .t.
////******************************************************
//Static Function GChange()
//local posdes:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESTIN"})
//local posori:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
//if nTmov==1
//if ( Empty(oBrw1:acols[oBrw1:nAt][posdes]) )
//oBrw1:acols[oBrw1:nAt][posdes] := cDestino
//oBrw1:Refresh()
//endif
//elseif ntmov==2
//if ( Empty(oBrw1:acols[oBrw1:nAt][posori]) )
//oBrw1:acols[oBrw1:nAt][posori] := cDestino
//oBrw1:Refresh()
//endif
//endif
//return(.T.)
////*******************************************************
//Static Function MotBaixa(pcodmot)   // obtem motivo da baixa
//local aItens:={}
//local i
//Private pmbret:=0
//for i:=1 to len(aCMOT)
//aadd(aitens, acmot[i]+"-"+alltrim(admot[i]))
//NEXT
//SetPrvt("o4Dlg1","o4LBox1","o4Btn1")
//o4Dlg1 := MSDialog():New( 092,232,514,546,"Motivo da Baixa",,,.F.,,,,,,.T.,,,.T. )
//o4LBox1:= TListBox():New( 004,004,,aItens,144,176,,o4Dlg1,,CLR_BLACK,CLR_WHITE,.T.,,{||mbret()},,"",,,,,,, )
//o4Btn1 := TButton():New( 188,060,"OK",o4Dlg1,{||mbret()},037,012,,,,.T.,,"",,,,.F. )
//if !empty(pcodmot)
//o4LBox1:nAt:=ascan(acmot, pcodmot)
//endif
//o4Dlg1:Activate(,,,.T.)
//Return pmbret
//*********************************************************
//Static Function SLDNOK
//Local lRetorno := .F.
//local poscod:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_CODIGO"})
//local posqtd:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_QUANT"})
//local posori:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_ORIGEM"})
//local posdes:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="Z03_DESTIN"})
//local posdel:=len(oBrw1:aCols[1])
//Local i
////   Variavel que determina a direção Entrada ou saida.
//// nTMov
//// IF     nTMov==1  // saida
////    o2Say4:SetText("S A I D A")
//// ELSEIF nTMov==2   // ENTRADA
////    o2Say4:SetText("E N T R A D A")
//// endif
////
//for i:=1 to len(oBrw1:aCols)
//z03codigo:=oBrw1:aCols[i][poscod]
//z03origem:=oBrw1:aCols[i][posori]
//z03quant :=oBrw1:aCols[i][posqtd]
//z03destin:=iif(alltrim(oBrw1:aCols[i][posdes])='',cDestino,oBrw1:aCols[i][posdes])
//ldelet:=oBrw1:aCols[i][posdel]
//if !ldelet
//if z03quant>0
//// registra o movimento
//dbselectarea("Z03")
//reclock("Z03",.t.)
//Z03->Z03_FILIAL:=FILZ03
//z03->z03_numop :=padl(z03numop,9,"0")
//z03->z03_dtmov :=date()
//z03->z03_hrmov :=time()
//z03->z03_codigo:=z03codigo
//z03->z03_descri:=z03descri
//z03->z03_origem:=z03origem
//z03->z03_quant :=z03quant
//z03->z03_destin:=z03destin
//z03->z03_codope:=z03codope
//z03->z03_cracha:=iCracha
//z03->z03_codmot:=""
//z03->z03_motivo:=z03dscmot
//msunlock()
//grvok:=.t.
//// z03numop:=z03numop+1  PASSAREMOS A TRABALHAR COM LOTE PARA PODER CONTROLAR IMPRESSAO. 16/06/19
//// registra saida
//if !(alltrim(z03origem)$"BAIXA/INVEN")  // nao valida estoque
//dbselectarea("Z04")
//dbseek(filz04+z03codigo+z03origem)
//if found()
//reclock("Z04",.f.)
//z04->z04_saldo:=z04->z04_saldo-z03quant
//msunlock()
//if z04->z04_saldo<0
//msgalert("Revise a movimentação do produto  : "+filz04+z03codigo+z03origem,"ATENÇÃO - SALDO NEGATIVO")
//endif
//else
//msgalert("Endereco Nao Localizado : "+filz04+z03codigo+z03origem,"Falha no ajuste de saldo")
//endif
//endif
//// registra entrada
//if !(alltrim(z03destin)$"BAIXA/INVEN")  // nao valida estoque
//dbselectarea("Z01")   // locais
//dbsetorder(1)         // filial+codigo
//dbseek(filz01+z03destin)
//dbselectarea("Z04")
//dbsetorder(1)
//dbseek(filz04+z03codigo+z03destin)
//if found()
//reclock("Z04",.f.)
//z04->z04_saldo:=z04->z04_saldo+z03quant
//msunlock()
//else
//reclock("Z04",.t.)
//Z04->Z04_FILIAL :=FILZ04
//z04->z04_codigo :=z03codigo
//z04->z04_local  :=z03destin
//z04->z04_descri :=z01->z01_descri
//z04->z04_tipo   :=z01->z01_tipo
//z04->z04_saldo  :=z03quant
//msunlock()
//endif
//endif
//endif
//endif
//next
//Return(lretorno)
////******************************************************
//static function MBRet
//pmbret:=o4Lbox1:nAt
//o4Dlg1:End()
//Return
//*********************************************************

//{IX} ================================================================================
//{IX} 000020 = Static function MenuDef()
//{IX} 000035 = User Function mRETIQVIA()
//{IX} 000041 = User Function RPRIQVIA()
//{IX} 000070 = User Function nRETIQVIA()
//{IX} 000074 = Static Function ModelDef()
//{IX} 000103 = Static Function ViewDef()
//{IX} 000134 = User Function FUNCCA()
//{IX} 000212 = User Function SUA()
//{IX} 000227 = User Function ATUSUA()
//{IX} ================================================================================
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'
//*******************************************
User Function FUNCCA   // MD3 para acompanhamento da integração FUNCIONAL CA
   local  CQRYUA:=""
   local aFields:={}
   private cUAVEND:='000235' // OL SANOFI CA
   //
   cqryua:="SELECT DISTINCT UA_FILIAL, UA_NUM, UA_CLIENTE, UA_LOJA, UA_EMISSAO, UA_MVEND, UA_BIOCONF, UA_STATINT, UA_PRTINT, UA_LABINT, UA_MODINT, UA_MSGINT, UA_TIMEINT, UA_PEDINT"
   cqryua+=" , A1_NOME"
   cqryua+=" , C5_NUM, C5_NOTA, C5_SERIE"
   cqryua+=" , UB_NUMPV"
   cqryua+=" FROM "+RETSQLNAME("SUA")+" UA"
   cqryua+=" INNER JOIN "+RETSQLNAME("SA1")+" A1 (NOLOCK) ON (A1_FILIAL='"+xfilial("SA1")+"' AND UA_CLIENTE=A1_COD AND UA_LOJA=A1_LOJA AND A1.D_E_L_E_T_<>'*')"
   cqryua+=" INNER JOIN "+RETSQLNAME("SUB")+" UB (NOLOCK) ON (UA_FILIAL=UB_FILIAL AND UA_NUM=UB_NUM AND UB.D_E_L_E_T_=' ')"
   cqryua+=" LEFT  JOIN "+RETSQLNAME("SC5")+" C5 (NOLOCK) ON (UB_NUMPV=C5_NUM AND UA_FILIAL=C5_FILIAL AND C5.D_E_L_E_T_=' ')"
   cqryua+=" WHERE UA_FILIAL='0101' AND UA_VEND='"+cUAVEND+"' AND UA.D_E_L_E_T_<>'*' AND UA_EMISSAO>='"+DTOS(DATE()-365)+"'"
   TCQUERY CQRYUA NEW ALIAS "QSUA"
   //
   oTempSUA := FWTemporaryTable():New( "TSUA")
   aadd(aFields,{"UA_FILIAL"  ,"C",04,0})
   aadd(aFields,{"UA_NUM"     ,"C",06,0})
   aadd(aFields,{"UA_CLIENTE" ,"C",06,0})
   aadd(aFields,{"UA_LOJA"    ,"C",02,0})
   aadd(aFields,{"UA_NOME"    ,"C",30,0})
   aadd(aFields,{"UA_EMISSAO" ,"D",10,0})
   aadd(aFields,{"UA_MVEND"   ,"C",15,0})
   aadd(aFields,{"UA_BIOCONF" ,"C",14,0})
   aadd(aFields,{"UA_STATINT" ,"C",03,0})
   aadd(aFields,{"UA_PRTINT"  ,"C",03,0})
   aadd(aFields,{"UA_LABINT"  ,"C",03,0})
   aadd(aFields,{"UA_MODINT"  ,"C",03,0})
   aadd(aFields,{"UA_MSGINT"  ,"C",30,0})
   aadd(aFields,{"UA_TIMEINT" ,"C",14,0})
   aadd(aFields,{"UA_PEDINT"  ,"C",10,0})
   aadd(aFields,{"UB_NUMPV"   ,"C",06,0})
   aadd(aFields,{"C5_NUM"     ,"C",06,0}) 
   aadd(aFields,{"C5_NOTA"    ,"C",09,0})
   aadd(aFields,{"C5_SERIE"   ,"C",03,0})
   //
   oTempSUA:SetFields( aFields )
   oTempSUA:AddIndex("01", {"UA_NUM"} )
   oTempSUA:AddIndex("02", {"UA_CLIENTE","UA_LOJA", "UA_NUM"} )
   oTempSUA:AddIndex("03", {"UA_EMISSAO", "UA_NUM"} )
   oTempSUA:Create()
   //
   DBSELECTAREA( "QSUA" ) 
   dbgotop()
   DO WHILE !EOF()
      DBSELECTAREA( "TSUA" ) 
      reclock("TSUA", .t.)
      tsua->ua_filial :=qsua->ua_filial
      tsua->ua_num    :=qsua->ua_num
      tsua->ua_cliente:=qsua->ua_cliente
      tsua->ua_loja   :=qsua->ua_loja
      tsua->ua_nome   :=qsua->a1_nome
      tsua->ua_emissao:=stod(qsua->ua_emissao)
      tsua->ua_mvend  :=qsua->ua_mvend
      tsua->ua_bioconf:=qsua->ua_bioconf
      tsua->ua_prtint :=qsua->ua_prtint
      tsua->ua_labint :=qsua->ua_labint
      tsua->ua_modint :=qsua->ua_modint
      tsua->ua_statint:=qsua->ua_statint
      tsua->ua_msgint :=qsua->ua_msgint
      tsua->ua_timeint:=qsua->ua_timeint
      tsua->ua_pedint :=qsua->ua_pedint
      TSUA->UB_NUMPV  :=QSUA->UB_NUMPV
      TSUA->C5_NUM    :=QSUA->C5_NUM
      TSUA->C5_NOTA   :=QSUA->C5_NOTA
      TSUA->C5_SERIE  :=QSUA->C5_SERIE
      msunlock()
      DBSELECTAREA( "QSUA" ) 
      DBSKIP()
   ENDDO
   DBSELECTAREA( "QSUA" )
   dbclosearea()
   DBSELECTAREA( "TSUA" ) 
   dbgotop()
   oBrowse := FWmBrowse():New()
   oBrowse:SetAlias( 'TSUA' )
   oBrowse:SetDescription("Integracao Funcional CA - v.23112023_1507")
   //------------------
   //oBrowse:AddLegend("UA_STATINT='006'"       ,"BR_VERDE"   , "NFe Emitida/Env","1")
   //oBrowse:AddLegend("UA_STATINT>'900'"       ,"BR_CANCEL"  , "Cancelado","1")
   //oBrowse:AddLegend("UA_STATINT='005'"       ,"BR_AZUL"    , "Com PV sem NFe","1")
   //oBrowse:AddLegend("UA_STATINT='004'"       ,"BR_AMARELO" , "Liberado","1")
   //oBrowse:AddLegend("UA_STATINT$'001/003'"   ,"BR_LARANJA" , "Resp Aguarda Lib","1")
   //oBrowse:AddLegend("EMPTY(UA_STATINT)"      ,"BR_VERMELHO", "Nao Tratado","1")
   //------------------
   oBrowse:AddLegend("UA_STATINT='001'"       ,"BR_LARANJA"   , "001 Aguarda Lib"  ,"1")
   oBrowse:AddLegend("UA_STATINT='003'"       ,"BR_LARANJA"   , "003 Aguarda Lib"  ,"1")
   oBrowse:AddLegend("UA_STATINT='004'"       ,"BR_AMARELO"   , "004 Liberado","1")
   oBrowse:AddLegend("UA_STATINT='005'"       ,"BR_AZUL"      , "005 Com PV/Nf Não Enviado","1")
   oBrowse:AddLegend("UA_STATINT='006'"       ,"BR_PINK"      , "006 Nota Pendente","1")
   oBrowse:AddLegend("UA_STATINT='007'"       ,"BR_VERDE"     , "007 Nota Confirmada","1")
   oBrowse:AddLegend("UA_STATINT='901'"       ,"BR_VIOLETA"   , "901 Canc Pendente","1")
   oBrowse:AddLegend("UA_STATINT='902'"       ,"BR_AZUL_CLARO", "902 Canc Confirmado","1")
   oBrowse:AddLegend("UA_STATINT='999'"       ,"BR_CANCEL"    , "999 Rejeitado"    ,"1")
   oBrowse:AddLegend("EMPTY(UA_STATINT)"      ,"BR_BRANCO"    , "Nao Tratado","1")
   //------------------
   oBrowse:AddColumn({"Status"   ,{||TSUA->UA_STATINT }     ,'C',"@!",1,03,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Cotacao"  ,{||TSUA->UA_NUM }         ,'C',"@!",1,06,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"ID Portal",{||TSUA->UA_PEDINT }      ,'C',"@!",1,15,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"PV"       ,{||TSUA->C5_NUM }         ,'C',"@!",1,06,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"NFe"      ,{||TSUA->C5_NOTA }        ,'C',"@!",1,09,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Mensagem" ,{||TSUA->UA_MSGINT }      ,'C',"@!",1,20,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Serie"    ,{||TSUA->C5_SERIE }       ,'C',"@!",1,03,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Cliente"  ,{||TSUA->UA_CLIENTE }     ,'C',"@!",1,06,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Loja"     ,{||TSUA->UA_LOJA }        ,'C',"@!",1,02,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Nome"     ,{||TSUA->UA_NOME }        ,'C',"@!",1,30,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Emissao"  ,{||TSUA->UA_EMISSAO}      ,'D',"@!",1,10,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Vendedor" ,{||TSUA->UA_MVEND }       ,'C',"@!",1,15,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Liberacao",{||TSUA->UA_BIOCONF }     ,'C',"@!",1,14,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Portal"   ,{||TSUA->UA_PRTINT }      ,'C',"@!",1,03,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Laborat"  ,{||TSUA->UA_LABINT }      ,'C',"@!",1,03,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Modalid"  ,{||TSUA->UA_MODINT }      ,'C',"@!",1,03,0,.F.,,,,,,,.T.})
   oBrowse:AddColumn({"Ult.Atu." ,{||TSUA->UA_TIMEINT }     ,'C',"@!",1,14,0,.F.,,,,,,,.T.})
   //
   oBrowse:AddColumn({"PV"       ,{||TSUA->UB_NUMPV }       ,'C',"@!",1,06,0,.F.,,,,,,,.T.})
   //
   oBrowse:Activate()   
   dbselectarea("TSUA")
   DBCLOSEAREA()
   oTempSUA:Delete() 
RETURN   
//*******************************************
Static Function MenuDef()
   Local aRotina := {}
   aAdd( aRotina, { 'Visualizar'        , 'U_VWFUNCCA()'  , 0, 2, 0, NIL } )
   aAdd( aRotina, { 'Enviar Pedido'     , 'u_F_FCA001()'  , 0, 2, 0, NIL } )
   aAdd( aRotina, { 'Atualizar Status'  , 'u_F_FCA002()'  , 0, 2, 0, NIL } )
   aAdd( aRotina, { 'Informar NFe'      , 'u_F_FCA004()' , 0, 2, 0, NIL } )
   aAdd( aRotina, { 'Substituir NFe'    , 'u_FCA004AM()'  , 0, 2, 0, NIL } )
   aAdd( aRotina, { 'Cancelar Pedido'   , 'u_F_FCA003()'  , 0, 2, 0, NIL } )
   aAdd( aRotina, { 'Cancelar ITEM Pedido' , 'u_FCA003I()'  , 0, 2, 0, NIL } )
   aAdd( aRotina, { 'Ressarcimento'     , 'u_F_FCA005()'  , 0, 2, 0, NIL } )
   aAdd( aRotina, { 'Resset TOKEN'      , 'u_F_FCA009()'  , 0, 2, 0, NIL } )
Return aRotina
//*******************************************
user function FCA003I
   local cUBPRODUTO:= SPACE(15)
   local cMensagem := "Informe o Produto que deseja cancelar na "+TSUA->UA_NUM
   local aArea     := getarea()
   cUBPRODUTO:=FWInputBox(cMensagem, cUBPRODUTO)
   if !empty(cUBPRODUTO)
      dbselectarea("SUB")
      DBORDERNICKNAME("PRODUTO")
      dbseek(xFilial("SUB")+tsua->ua_num+cUBPRODUTO)
      if found()
         if U_FCA003A(TSUA->UA_NUM, cUBPRODUTO)==0
            dbselectarea("SUB")
            DBORDERNICKNAME("PRODUTO")
            dbseek(xFilial("SUB")+tsua->ua_num+cUBPRODUTO)
            reclock("SUB", .f.)
            sub->UB_STATINT:='901'
            sub->UB_MSGINT :="Cancelamento enviado"
            msunlock()
         endif
      else
         alert("Produto Nao encontrado na proposta")   
      endif
   endif         
   restarea(aArea) 
RETURN
//*******************************************
user function f_fca009  // resset token
   local aArea:=getarea()
   DbSelectArea("ZZ4")
   dbsetorder(1)  // filial+portal+validade
   if dbseek(xFilial("ZZ4")+"FUNCIONAL")
      reclock("ZZ4", .f.)
      dbdelete()
      msunlock()
      alert("Tente transmitir novamente.")
   endif
   restarea(aArea)
return
//*******************************************
user function f_fca001  // envia pedido
   U_FCA001(TSUA->UA_NUM) 
   dbselectarea("TSUA")
   reclock("TSUA", .f.)
   tsua->ua_statint:=sua->ua_statint
   tsua->ua_msgint :=sua->ua_msgint
   msunlock()
return .t.  
//*******************************************   
user function f_fca002  // atualiza status
  u_FCA002(TSUA->UA_NUM)
   dbselectarea("TSUA")
   reclock("TSUA", .f.)
   tsua->ua_statint:=sua->ua_statint
   tsua->ua_msgint :=sua->ua_msgint
   msunlock()
return .t.  
//******************************************* 
user function f_fca003  // cancela pedido
   U_FCA003A(TSUA->UA_NUM)
   dbselectarea("TSUA")
   reclock("TSUA", .f.)
   tsua->ua_statint:=sua->ua_statint
   tsua->ua_msgint :=sua->ua_msgint
   msunlock()
return .t.  
//*******************************************   
user function f_fca004  // envia nota
   local cUANUM:=""
   cUANUM:=U_FCA004M()
   if !empty(cUANUM)
      DBSELECTAREA( "TSUA" )    
      DBSETORDER( 1 )
      DBSEEK( cUANUM )
      if found()
         reclock("TSUA", .f.)
         tsua->ua_statint:=sua->ua_statint
         tsua->ua_msgint :=sua->ua_msgint
         msunlock()
      endif
   endif      
return .t.  
//*******************************************   
user function f_fca005  // canela pedido
   U_FCA005(TSUA->UA_NUM)
return .t.  
//*******************************************   
USER FUNCTION VWFUNCCA
   LOCAL nn
   local nOpcE:=2 
   local nOpcG:=2
   LOCAL aUBCampos:={'UB_ITEM', 'UB_PRODUTO','B1_DESC','UB_QUANT','UB_VRUNIT','UB_VLRITEM','UB_MPLUCRO', 'UB_BIOCONF','UB_PEDINT','UB_STATINT','UB_MSGINT','UB_TIMEINT', 'UB_PRTINT','UB_LABINT','UB_MODINT', 'UB_RESINT'}
   LOCAL cqryub := ""
   PRIVATE aHeader:={}
   //------------------------------
   aRotina := {{ "Pesquisa","AxPesqui", 0 , 1}, { "Visual","AxVisual", 0 , 2}}   
   cqryub:="SELECT UB_ITEM, UB_PRODUTO, B1_DESC, UB_QUANT, UB_VRUNIT, UB_VLRITEM, UB_MPLUCRO, UB_BIOCONF, UB_PEDINT, UB_STATINT, UB_MSGINT, UB_TIMEINT,  UB_PRTINT, UB_LABINT, UB_MODINT, UB_RESINT"
   cqryub+=" FROM "+retsqlname("SUB")+" UB"
   cqryub+=" INNER JOIN "+retsqlname("SB1")+" B1 ON (UB_FILIAL=B1_FILIAL AND UB_PRODUTO=B1_COD AND B1.D_E_L_E_T_<>'*')"
   cqryub+=" WHERE UB_FILIAL='"+TSUA->UA_FILIAL+"' AND UB_NUM='"+TSUA->UA_NUM+"' AND UB.D_E_L_E_T_<>'*'"
   cqryub+=" ORDER BY UB_ITEM"
   tcquery cqryub new alias "XSUB"
   dbgotop()
   //------------------------------
   nUsado  := 0
   dbSelectArea("SX3")
   DbSetOrder(2)
   for nn:=1 to len(aUBCampos)
      dbseek(aUBCampos[nn])
      Aadd(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
      x3_tamanho, x3_decimal,"AllwaysTrue()",;
      x3_usado, x3_tipo, x3_arquivo, x3_context } )
   next
   //------------------------------
   nUsado:=len(aUBCampos)
   aCols:={}
   dbSelectArea("XSUB")
   dbgotop()
   While !eof()
      AADD(aCols,Array(nUsado+1))
      nlenacols:=Len(aCols)
      For nn:=1 to nUsado
         aCols[nLenaCols,nn]:=FieldGet(FieldPos(aHeader[nn,2]))
      Next
      aCols[nLenaCols,nUsado+1]:=.F.
      dbSkip()
   End
   //------------------------------
   cTitulo:="Integracao FUNCIONAL CA"
   cLinOk:="AllwaysTrue()"
   cTudOk:="AllwaysTrue()"
   cFieldOk:="AllwaysTrue()"
   dbselectarea("SUA")
   dbsetorder(1)
   dbseek(tsua->ua_filial+tsua->ua_num)
   regtomemory("SUA", .f., .f., .f.)
   /*
   Modelo3[1] -> C (    7) [CTITULO]    Titulo do(a) "Dialog"/Janela
   Modelo3[2] -> C (    7) [CALIAS1]   Alias Usado na Enchoice
   Modelo3[3] -> C (    7) [CALIAS2]   Alias Usado na Alias da GetDados
   Modelo3[4] -> C (    8) [AMYENCHO]   Array com campos a serem usados na Enchoice
   Modelo3[5] -> C (    6) [CLINOK]   String com a Funcao a ser usada para valida a Linha da GetDados
   Modelo3[6] -> C (    7) [CTUDOOK]   String com a Funcao para Validar o Tudo Ok da GetDados
   Modelo3[7] -> C (    5) [NOPCE]   Tipo de Operação a ser executada na Enchoice (Visualizar ou Alterar ...)
   Modelo3[8] -> C (    5) [NOPCG]   Tipo de Opção a ser executada na GetDados (visualizar, Incluir, Alterar ... )
   Modelo3[9] -> C (    8) [CFIELDOK]   Função para validacao de todos os campos da GetDados
   Modelo3[10] -> C (    8) [LVIRTUAL]   Se os campos Virtuais deverão aparecer na Enchoice
   Modelo3[11] -> C (    7) [NLINHAS]   Numero Maximo de linhas que serão suportadas pela GetDados
   Modelo3[12] -> C (   12) [AALTENCHOICE]  Array contendo os campos Alteraveis na Enchoice
   Modelo3[13] -> C (    7) [NFREEZE]   Posição para o Congelamento (Freeze) de Colunas na GetDados
   Modelo3[14] -> C (    8) [ABUTTONS]   Botões a serem disponibizados na EnchoiceBar
   Modelo3[15] -> C (    6) [ACORDW]   Coordenadas do(a) "Dialog"/janela
   Modelo3[16] -> C (   11) [NSIZEHEADER]  Valor para Alinhamento dos Objetos
         1         2      3     4 5       6      7     8     9       10  11  12  13  14  15  16   
   */
   Modelo3(cTitulo  ,"SUA"  ,"XSUB" ,            ,cLinOk,cTudOk ,nOpcE,nOpcG,cFieldOk,.f.     ,,            ,       ,,, 300)
   //-----------------------------
   dbselectarea("XSUB")
   DBCLOSEAREA()
Return
//*******************************************

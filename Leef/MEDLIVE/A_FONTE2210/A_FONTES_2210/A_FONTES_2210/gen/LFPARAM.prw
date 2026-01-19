#include "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"

//***************************************************
user function LFPARAM
   local aFields    := {}
   local oBrowse
   local aPesquisa  := {}
   local aFiltros   := {}
   local ne         := 0
   Private oTempTable
   Private aBrowse  := {}
   Private ctmptbl  := ""
   //--------------------
   if RETCODUSR()<>"000427"  // pm
      alert("rotina em desenvolvimento-acesso exclusivo machado")
      return
   endif	
   //--------------------
   oTempTable := FWTemporaryTable():New( "TSX6")
   aadd(aFields,{"ZTFILPAR" ,"C",004,0})
   aadd(aFields,{"ZTVAR"    ,"C",010,0})
   aadd(aFields,{"X6TIPO"   ,"C",001,0})
   aadd(aFields,{"X6DESC"   ,"C",150,0})
   aadd(aFields,{"X6CONTEUD","C",250,0})
   aadd(aFields,{"ZTPRW"    ,"C",250,0})
   aadd(aFields,{"ZTFUN"    ,"C",250,0})
   aadd(aFields,{"ZTPRO"    ,"C",250,0})
   aadd(aFields,{"ZTOBS"    ,"C",250,0})
   aadd(aFields,{"ZTPORFIL" ,"C",001,0})
   aadd(aFields,{"X6RECNO"  ,"N",009,0})
   oTemptable:SetFields( aFields )
   oTempTable:AddIndex("ZTVAR", {"ZTVAR","ZTFILPAR"})
   oTempTable:Create()
   ctmptbl:=oTempTable:GetRealName()
   crgtsx6()
   //--------------------
   aRotina:=Menudef()
   aPesquisa:={}
   aadd(aPesquisa, {"Parametro",{{"","C",10,0,"Parametro","@!","ZTVAR"}}})
   //--------------------
   aAdd(aBrowse, {"Filial"    , "ZTFILPAR" , "C", 004, 0, "@!"})
   aAdd(aBrowse, {"Parametro" , "ZTVAR"    , "C", 010, 0, "@!"})
   aAdd(aBrowse, {"Tipo"      , "X6TIPO"   , "C", 001, 0, "@!"})
   aAdd(aBrowse, {"Descricao" , "X6DESC"   , "C", 150, 0, "@!"})
   aAdd(aBrowse, {"Conteudo"  , "X6CONTEUD", "C", 250, 0, "@!"})
   aAdd(aBrowse, {"PRWs"      , "ZTPRW"    , "C", 250, 0, "@!"})
   aAdd(aBrowse, {"Funcoes"   , "ZTFUN"    , "C", 250, 0, "@!"})
   aAdd(aBrowse, {"Processos" , "ZTPRO"    , "C", 250, 0, "@!"})
   aAdd(aBrowse, {"Observacao", "ZTOBS"    , "C", 250, 0, "@!"})
   aAdd(aBrowse, {"Por Filial", "ZTPORFIL" , "C", 001, 0, "@!"})
   aAdd(aBrowse, {"RecnoX6"   , "X6RECNO"  , "N", 009, 0, "999999999"})
   //--------------------
   for ne:=1 to len(aBrowse)
      aadd(aFiltros, {aBrowse[ne][2], aBrowse[ne][1],aBrowse[ne][3],aBrowse[ne][4],aBrowse[ne][5],aBrowse[ne][6]})
   next
   //--------------------
   oBrowse := FWMBrowse():New()
   oBrowse:SetAlias("TSX6")
   oBrowse:SetTemporary(.T.)
   oBrowse:SetFields(aBrowse)
   oBrowse:SetFieldFilter(aFiltros)
   oBrowse:SetDescription("Parametros do Sistema")
   oBrowse:SetSeek(.t., aPesquisa)
   oBrowse:Activate()
   //--------------------
   DbSelectArea("TSX6")
   dbclosearea()
   oTempTable:Delete() 
return
//***************************************************
static function MenuDef
   local aRotina:={}
   ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.LFPARAM" OPERATION 1 ACCESS 0
   ADD OPTION aRotina TITLE "Incluir" ACTION "VIEWDEF.LFPARAM" OPERATION 3 ACCESS 0
   //ADD OPTION aRotina TITLE "Alterar" ACTION "VIEWDEF.LFPARAM" OPERATION 4 ACCESS 0
   ADD OPTION aRotina TITLE "Alterar" ACTION "u_AltParam()" OPERATION 4 ACCESS 0
   ADD OPTION aRotina TITLE "Excluir" ACTION "VIEWDEF.LFPARAM" OPERATION 5 ACCESS 0
Return aRotina
//***************************************************
static function ModelDef
   local oModel
   Local oStTmp:=FwFormModelStruct():New()
   local aTemp :={}
   local nE    :=0 
   for ne:=1 to len(aBrowse)
      aadd(aTemp, aBrowse[ne][2])
   next
   oStTmp:AddTable("TSX6",aTemp,"SX6Temp" )
   for ne:=1 to len(aBrowse)
      oStTmp:AddField(;
	   aBrowse[ne][1],;     //[01] C Titulo do campo
	   aBrowse[ne][1],;     //[02] C Tooltip do campo
	   aBrowse[ne][2],;     //[03] C Id do campo
	   aBrowse[ne][3],;     //[04] C Tipo do campo
	   aBrowse[ne][4],;     //[05] N Tamanho do campo
	   aBrowse[ne][5],;     //[06] N Decimal do campo
      Nil,;                //[07] B code block de validacao
	   Nil,;                //[08] B code block de WHEN
	   {},;                 //[09] A lista de valores permitidos do campo
	   .F.,;                //[10] L se campo eh obrigatorio
	   Nil,;                //[11] B code block de inicializacao do campo (***)
	   .t.,;                //[12] L se eh um campo chave
	   .T.,;                //[13] L se pode receber valor
	   .f.)                 //[14] L se eh vitual
       // (***) exemplo de inicilizador de campo
       // FwBuildFeature(STRUC_FEATURE_INIPAD, "if(INCLUI,'  ',"+cAlias+"->CAMPO)")
   next    
   oModel:=MPFormModel():New("LFPARAMM",/*bPre*/,/*bPos*/,/*bCommit*/,/*bCancel*/)
   oModel:AddFields("FORMTMP", /*cOwner*/,oStTmp)
   oModel:SetPrimaryKey({"ZTFILPAR","ZTVAR"})
   oModel:SetDescription("Manutenção de Parametros1")
   oModel:GetModel("FORMTMP"):SetDescription("Manutenção de Parametros2")
return oModel
//***************************************************
static function ViewDef
   local oModel:=FWLoadModel("LFPARAM")
   Local oStTmp:=FWFormViewStruct():New()
   Local oView:=Nil
   Local nE   :=0
   for ne:=1 to len(aBrowse)
       oStTmp:AddField(;               
       aBrowse[ne][2],;                //[01] C Nome do campo
       padl(ne,2,'0'),;                //[02] C Ordem
       aBrowse[ne][1],;                //[03] C Titulo do campo
       aBrowse[ne][1],;                //[04] C Descricao do campo
       Nil,;                           //[05] A Array com Help
       aBrowse[ne][3],;                //[06] C Tipo do campo
       aBrowse[ne][6],;                //[07] C Picture
       Nil,;                           //[08] B Bloco de Pictre Var
       Nil,;                           //[09] C Consulta F3
       .F.,;                           //[10] L Se eh alteravel
       Nil,;                           //[11] C Pasta do campo
       Nil,;                           //[12] C Agrupamento do campo
       Nil,;                           //[13] A Lista de valores permitidos do campo (combo)
       Nil,;                           //[14] N tamanho maximo da maior opcao do combo
       Nil,;                           //[15] C Inicializador de browse
       Nil,;                           //[16] L Se eh virtual
       Nil,;                           //[17] C Picture variavel
       Nil)                            //[18] L Indica pulo de linha apos campo
   next   
   oView:=FWFormView():New()
   oView:SetModel(oModel)
   oView:AddField("VIEW_TMP", oStTmp, "FORMTMP")
   oView:CreateHorizontalBox("TELA", 100)
   oView:EnableTitleView("VIEW_TMP", "Parametros")
   oView:SetCloseOnOk({||.T.})
   oView:SetOwnerView("VIEW_TMP","TELA")
return oView   
//***************************************************
static function crgtsx6
   local cqry:=""
   local crlf:=chr(13)+chr(10)
   DbSelectArea("TSX6")
   zap
   dbgotop()
   cqry:="INSERT INTO "+ctmptbl+" (ZTFILPAR, ZTVAR, X6TIPO, X6DESC, X6CONTEUD, X6RECNO, ZTPRW, ZTFUN, ZTPRO, ZTOBS, ZTPORFIL) "+crlf
   cqry+=" (SELECT ZT_FILPAR, ZT_VAR "+crlf
   cqry+=" , X6_TIPO, X6_DESCRIC+X6_DESC1+X6_DESC2 AS X6DESCR, X6_CONTEUD, X6.R_E_C_N_O_ "+crlf
   cqry+=" , ZT_PRW, ZT_FUN, ZT_PRO, ZT_OBS, ZT_PORFIL "+crlf
   cqry+=" FROM SZT010 ZT "+crlf
   cqry+=" LEFT JOIN SX6010 X6 ON (ZT_FILPAR=X6_FIL AND ZT_VAR=X6_VAR AND X6.D_E_L_E_T_<>'*') "+crlf
   cqry+=" WHERE ZT.D_E_L_E_T_<>'*') "+crlf
   TCSqlExec(cqry)
   DbSelectArea("TSX6")
   dbgotop()
return
//***************************************************
User Function AltParam
   Private cX6Conteud := tsx6->X6CONTEUD
   Private cX6Desc    := tsx6->X6DESC
   Private cX6Tipo    := tsx6->X6TIPO
   Private cZTFilPar  := tsx6->ZTFILPAR
   Private cZTFun     := tsx6->ZTFUN
   Private cZTObs     := tsx6->ZTOBS
   Private cZTPro     := tsx6->ZTPRO
   Private cZTPrw     := tsx6->ZTPRW
   Private cZTVar     := tsx6->ZTVAR
   Private lZTPorFil  := (tsx6->ZTPORFIL=="S" .or. !empty(tsx6->ZTFILPAR))
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oSay8","oSay10","oGet1","oGet2")
   SetPrvt("oGet4","oGet5","oGet6","oGet7","oGet8","oGet9","oCBox1","oBtnSAlva","oBtnCancela","oGrp1","oBrwLog")
   oDlg1      := MSDialog():New( 210,462,657,1224,"Manutencao de Parametros",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 004,008,{||"Filial"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 004,208,{||"Parametro"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 016,008,{||"Descricao"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay4      := TSay():New( 028,008,{||"Conteudo"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay5      := TSay():New( 040,008,{||"Fontes"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay6      := TSay():New( 052,008,{||"Funcoes"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay7      := TSay():New( 064,008,{||"Processos"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay8      := TSay():New( 076,008,{||"Observacoes"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay10     := TSay():New( 004,312,{||"Tipo"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 004,044,{|u| If(PCount()>0,cZTFilPar:=u,cZTFilPar)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cZTFilPar",,)
   oCBox1     := TCheckBox():New( 004,128,"Exclusivo Por Filial",{|u| If(PCount()>0,lZTPorFil:=u,lZTPorFil)},oDlg1,060,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oGet2      := TGet():New( 004,244,{|u| If(PCount()>0,cZTVar:=u,cZTVar)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cZTVar",,)
   oGet3      := TGet():New( 004,344,{|u| If(PCount()>0,cX6Tipo:=u,cX6Tipo)},oDlg1,024,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cX6Tipo",,)
   oGet4      := TGet():New( 016,044,{|u| If(PCount()>0,cX6Desc:=u,cX6Desc)},oDlg1,324,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cX6Desc",,)
   oGet5      := TGet():New( 028,044,{|u| If(PCount()>0,cX6Conteud:=u,cX6Conteud)},oDlg1,324,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cX6Conteud",,)
   oGet6      := TGet():New( 040,044,{|u| If(PCount()>0,cZTPrw:=u,cZTPrw)},oDlg1,324,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cZTPrw",,)
   oGet7      := TGet():New( 052,044,{|u| If(PCount()>0,cZTFun:=u,cZTFun)},oDlg1,324,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cZTFun",,)
   oGet8      := TGet():New( 064,044,{|u| If(PCount()>0,cZTPro:=u,cZTPro)},oDlg1,324,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cZTPro",,)
   oGet9      := TGet():New( 076,044,{|u| If(PCount()>0,cZTObs:=u,cZTObs)},oDlg1,324,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cZTObs",,)
   oBtnSAlva  := TButton():New( 100,120,"Salvar",oDlg1,,037,012,,,,.T.,,"",,,,.F. )
   oBtnCancel := TButton():New( 100,216,"Cancelar",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oGrp1      := TGroup():New( 120,008,212,368,"Ultimas Alterações",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   DbSelectArea("SZU")
   DbSetOrder(1)
   dbsetfilter({||TSX6->ZTFILPAR=SZU->ZU_FILPAR .AND. TSX6->ZTVAR=SZU->ZU_VAR},"TSX6->ZTFILPAR=SZU->ZU_FILPAR .AND. TSX6->ZTVAR=SZU->ZU_VAR")
   dbgotop()
   oBrwLog    := MsSelect():New( "SZU",,,,.F.,,{128,012,208,364},,, oGrp1 ) 
   oDlg1:Activate(,,,.T.)
   DbSelectArea("SZU")
   dbclearfilter()
   dbgotop()
   DbSelectArea("TSX6")
Return
//***************************************************

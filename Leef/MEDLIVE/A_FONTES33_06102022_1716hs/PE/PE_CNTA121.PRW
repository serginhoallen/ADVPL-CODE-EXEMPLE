#Include 'Protheus.ch'
#Include 'Totvs.ch'
#Include 'Topconn.ch'
#INCLUDE 'FWBROWSE.CH'
// relação dos PE substituidos em https://tdn.totvs.com/pages/releaseview.action?pageId=274840426
user function cnta121
   //Quando o modelo de dados possui vários componentes (por exemplo, vários FWFORMGRIDs), 
   //a 3th posição do vetor trará o ID deste componente
   Local aParam     := PARAMIXB
   Local oObj       := ''
   Local cIdPonto   := ''
   Local cIdModel   := ''
   Local cOper
   Local xRet       :=.t.
   If aParam <> NIL
      oObj       := aParam[1]
      cIdPonto   := aParam[2]
      cIdModel   := aParam[3]
      cOper      := oObj:GetOperation()    //Armazena o tipo de operação que está sendo efetuada.    
      if cIdPonto == 'MODELVLDACTIVE' .And. FwIsInCallStack("CN121MedEnc")
	      xRet:=.T.
      ElseIf cIdPonto == 'MODELCOMMITNTTS'
         CN120PDM()
         grvEmpNum()
      ElseIf cIdPonto == 'MENUDEF'
         xRet := {}
      ELSEIf cIdPonto == 'MODELPRE'
         xRet:=.t.
      elseIf cIdPonto == 'MODELPOS'
         xRet:=.t.      
      elseIf cIdPonto == 'FORMPRE'         
         xRet:=.t.
      ElseIf cIdPonto == 'FORMPOS'
         xRet:=.t.
      ElseIf cIdPonto == 'FORMLINEPRE'
         xRet:=.t.
      ElseIf cIdPonto == 'FORMLINEPOS'
         xRet:=.t.      
      ElseIf cIdPonto == 'MODELCANCEL'
         xRet:=.t.
      ElseIf cIdPonto == 'BUTTONBAR'
         xRet :={}
         aAdd(xRet, {"#Consorciados", "", {||U_FB203FAT('CNC',CN9->CN9_NUMERO,4) }, "#Consorciados"})  // LEEF - MACHADO - CH 59575 - 18/03/2022 AJUSTADO PARA USAR A TABELA CNC NO LUGAR DA ZA2.
         aAdd(xRet, {"#SimFrete", "", {||U_FB912FAT( "CND", "S" ) }, "#SimFrete"})
         aAdd(xRet, {"#Margem Lucro ", "", {||U_FB905FAT( "CND", "2" ) }, "#Margem Lucro "})
      EndIf
   EndIf
Return xRet
//*********************************************
static function CN120PDM
    // Validação após a geração do pedido e do título
	Local aArea:= GetArea()
   local areaCND:=CND->(GetArea())
   local areaCNE:=CNE->(GetArea())
   local areaCNC:=CNC->(GetArea())
   local areaCNB:=CNB->(GetArea())
   //
   U_FB902GCT()
	U_FB206FAT( SC5->C5_NUM )
   //
   RestArea(AreaCND)
   RestArea(AreaCNE)
   RestArea(AreaCNC)
   RestArea(AreaCNB)
	RestArea(aArea)
Return
//*********************************************
static function grvEmpNum
   LOCAL cn120area:=getarea()
   local cndempnum:=""
   cndempnum:=u_pmsonum(cnd->cnd_empenh)
   dbselectarea("CND")
   reclock("CND",.f.)
   cnd->cnd_empnum:=cndempnum
   IF EMPTY(CND->CND_CLIENT) .AND. CND->CND_NUMMED == CXN->CXN_NUMMED
      CND->CND_CLIENT:=CXN->CXN_CLIENT
      CND->CND_LOJACL:=CXN->CXN_LJCLI
   ENDIF
   msunlock()
   restarea(cn120area)
return .t.
//***************************************************

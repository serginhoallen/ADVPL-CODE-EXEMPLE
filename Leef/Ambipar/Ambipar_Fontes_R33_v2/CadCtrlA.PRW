
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TopConn.CH"
#Include 'FWMVCDEF.CH'

#DEFINE CAMPOSCAB 'ZY_LAYOUT|ZY_DESCLAY|ZY_USUARIO|ZY_USRDESC|'

//Fun็ใo para copiar para todos os usuแrios selecionados 
//2021.07.20. Anderson Fernandes - Logithink #68836 - 20210401600331

User Function CadCtrlA()
Private oBrowse:=NIL

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( "Filial x Usuแrio x Centro de Custo" )
oBrowse:SetAlias( 'SZY' )
oBrowse:SetLocate()
oBrowse:Activate()

Return NIL

Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE 'Visualizar' 		ACTION 'VIEWDEF.CADCTRLA' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    		ACTION 'VIEWDEF.CADCTRLA' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    		ACTION 'VIEWDEF.CADCTRLA' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    		ACTION 'VIEWDEF.CADCTRLA' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Copiar layout'  ACTION 'VIEWDEF.CADCTRLA' OPERATION 9 ACCESS 0
ADD OPTION aRotina TITLE 'Copiar usuario'	ACTION 'U_CopiaUsuario'   OPERATION 9 ACCESS 0
ADD OPTION aRotina TITLE 'Copiar Todos'	  ACTION 'U_CopiaTodos'   OPERATION 9 ACCESS 0
Return aRotina

Static Function Modeldef()
Local oModel     := NIL
Local oStructGri := NIL

oStructCab := FWFormStruct( 1, 'SZY',  { | cCampo |  AllTrim( cCampo ) + '|' $ CAMPOSCAB })
oStructGri := FWFormStruct( 1, 'SZY',  { | cCampo |  !AllTrim( cCampo ) + '|' $ CAMPOSCAB })

oModel := MPFormModel():New( 'SZYFORM',,)
oModel:AddFields( 'SZYMASTER', NIL, oStructCab,, )
oModel:AddGrid( 'SZYDETAIL', 'SZYMASTER' /*cOwner*/, oStructGri, /*bLinePre*/, , )
oModel:SetDescription( "Filial x Usuแrio x Centro de Custo" )

oModel:GetModel( 'SZYMASTER' ):SetDescription( 'Filial x Usuแrio' )
oModel:GetModel( 'SZYDETAIL' ):SetDescription( "Centros de Custo" )
oModel:GetModel( 'SZYDETAIL' ):SetUniqueLine( { 'ZY_FILUSR', 'ZY_CCUSTO' } )

// Indice tabela SZY
// ZY_FILIAL+ZY_USUARIO+ZY_FILUSR+ZY_LAYOUT+ZY_CCUSTO
oModel:SetRelation( 'SZYDETAIL', {	{ 'ZY_FILIAL',  'xFilial("SZY")' } ,;
                                    { 'ZY_USUARIO', 'ZY_USUARIO'     },;
                                    { 'ZY_LAYOUT',  'ZY_LAYOUT'      } } , SZY->( IndexKey( 1 ) ) ) 

oModel:SetPrimaryKey( { "ZY_FILUSR","ZY_USUARIO" } )

Return oModel

Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( 'CADCTRLA' )
Local oStructCab := FWFormStruct( 2, 'SZY', { | cCampo | AllTrim( cCampo ) + '|' $ CAMPOSCAB })
Local oStructGri := FWFormStruct( 2, 'SZY', { | cCampo | !AllTrim( cCampo ) + '|' $ CAMPOSCAB })

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'FLE001_CAB' , oStructCab, 'SZYMASTER'  )
oView:AddGrid(  'FLE001_ITEM', oStructGri, 'SZYDETAIL'  )
oView:CreateHorizontalBox( 'MASTER', 30 )
oView:CreateHorizontalBox( 'DETAIL', 70 )
oView:SetOwnerView( 'FLE001_CAB' , 'MASTER' )
oView:SetOwnerView( 'FLE001_ITEM', 'DETAIL' )
oView:EnableTitleView('FLE001_CAB')
oView:EnableTitleView('FLE001_ITEM')
oView:SetDescription( "Filial x Usuแrio x Centro de Custo" )

Return oView



/*
// Valida se Registro esta sendo cadastrado em duplicidade
User Function VldUsrxCC(_cModo)

Local aArea		  := GetArea()
//Local nPosCCusto := Ascan(aHeader,{|x| Alltrim(x[2]) == "ZY_CCUSTO"})
//Local cFilUsr    := If(inclui,M->ZY_FILUSR,SZY->ZY_FILUSR)
Local cUser      := If(inclui,M->ZY_USUARIO,SZY->ZY_USUARIO)
Local cCC        := ""

If _cModo = "1"
	
	cCC	:= M->ZY_CCUSTO	
	
	nQtdReg := SzySelect(cFilUsr,cUser,cCC,_cModo)
	
	if nQtdReg <> 0
		Alert("Registro jแ Cadastrado")
		Return(.F.)
	Else
		For x:= 1 to Len(aCols)
			if cFilUsr+cUser+aCols[x,Ascan(aHeader,{|x| Alltrim(x[2]) == "ZY_CCUSTO"})] == cFilUsr+cUser+cCC .and. n<>x
				Alert("Registro jแ Cadastrado")
				Return(.F.)
			endif
		Next x
	EndIf
	
	RestArea(aArea)
	
Else

	nQtdReg := SzySelect(cFilUsr,cUser,cCC,_cModo)
	
	if nQtdReg <> 0
		Alert("Usuแrio jแ Cadastrado na Filial")
		Return(.F.)
   EndIf
	
EndIf

Return(.t.)
*/

// calcula o cadastro proximo numero da sequencia do layout para a filial/usuแrio
User Function MaxCdLay()
Local cNumSeq := StrZero(1, TamSX3("ZY_LAYOUT")[1])
Local cSql := " select max(SZY.ZY_LAYOUT) ZY_LAYOUT " + ;
              "   from " + RetSqlName("SZY") + " SZY " + ; 
              "  where SZY.ZY_FILIAL  = '" + xFilial("SZY") + "' " + ;
              "    and SZY.ZY_USUARIO = '" + M->ZY_USUARIO + "' " + ;
              "    and SZY.ZY_FILUSR  = '" + M->ZY_FILUSR + "' " + ;
              "    and SZY.D_E_L_E_T_ = ' ' "

	TCQuery cSql New Alias "LAYSEQ"
	If !LAYSEQ->(Eof())
		cNumSeq := Soma1(LAYSEQ->ZY_LAYOUT)
	EndIf
	LAYSEQ->(DbCloseArea())

Return cNumSeq



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CTTSZY   บAutor  ณMicrosiga           บ Data ณ  09/18/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta especifica para identifica็ao do centro de custo  บฑฑ
ฑฑบ          ณ de acordo com a filial informada                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static __cRetOpc

User Function CTTSZY()
 Local lRet    := .F.
 Local nUsado  := 0,  nOpcA    := 0, nSX3Campo := 0
 Local aColCTT := {}, aHeadCTT := {}
 Local oDlgCons, oGetCons
 Local cCodFil := FWFldGet("ZY_FILUSR") //GdFieldGet("ZY_FILUSR")
 Local cFiltro := " CTT_FILIAL = '" + cCodFil + "' "
 Local aCposIni    := {"CTT_CUSTO", "CTT_DESC01", "CTT_RES" }

	HS_BDados("CTT", @aHeadCTT, @aColCTT, @nUsado, 1, .F., cFiltro,,,"/",,,,,,.T.,,,,,, aCposIni)

 Define MsDialog oDlgCons Title OemToAnsi("Consulta Centro de Custo Filial " + cCodFil) From 000, 000 To 500, 600 Of oMainWnd PIXEL  

  oPPesq	:=	tPanel():New(000, 000,, oDlgCons,,,,,, 045, 600)
  oPPesq:Align := CONTROL_ALIGN_TOP

  oGetCons := MsNewGetDados():New(045, 000, 252, 302, 0,,,,,, 99999,,,, oDlgCons, aHeadCTT, aColCTT)
  //oGetCons:oBrowse:align := CONTROL_ALIGN_BOTTOM

  U_GDPesqu( , , oGetCons, oPPesq, 002)

 Activate MsDialog oDlgCons Centered ON INIT EnchoiceBar (oDlgCons, {	|| nOpcA := 1, oDlgCons:End()},	{|| nOpcA := 0, oDlgCons:End()} )

 If nOpcA == 1
  __cRetOpc := oGetCons:aCols[oGetCons:nAt, 1]
  lRet := .T.
 EndIf

Return(lRet)

User Function RETCTT()
Return __cRetOpc

User Function GDPesqu(aHPesq, aCPesq, oGDPesq, oDlgUse, nPosUse, lAlinhaH, nIndIni, lFiltra, cFiltro)
 Local aArea   := getArea()
 Local nCpoF   := 1, aIPesq := {}
 Local nPosIni := 11, oDlgP, oCpoP, nCpoS := "XX", oChvP, cChvP := ""
 Local cPict   := "@!", cAliasOld := Alias()
  
 Default lAlinhaH := .F.                                             
     
 Default nIndIni  := 1
 
 Default lFiltra  := .F.
 Default cFiltro  := ""
  
 oDlgP   := IIF(oDlgUse <> Nil, oDlgUse, oDlgP)
 nPosIni := IIF(nPosUse <> Nil, nPosUse, nPosIni)
 
 DbSelectArea("SX3")          
 DbSetOrder(2) // X3_CAMPO
 
 For nCpoF := 1 To Len(oGDPesq:aHeader)
	If !(oGDPesq:aHeader[nCpoF][8] $ "NM") .And. oGDPesq:aHeader[nCpoF][3] # "@BMP"
		If nCpoS == "XX"
			nCpoS := StrZero(nCpoF, 2)
		EndIf

		If DbSeek(oGDPesq:aHeader[nCpoF][2])
			aAdd(aIPesq, StrZero(nCpoF, 2) + "=" + SX3->X3_DESCRIC)
		Else                                                    
			aAdd(aIPesq, StrZero(nCpoF, 2) + "=" + oGDPesq:aHeader[nCpoF][1])
		EndIf 
	Endif
 Next                
 
 DbSetOrder(1)
 DbSelectArea(cAliasOld)
  
 FS_PreP(@cChvP, @cPict, oGDPesq, Val(nCpoS))
    
 If oDlgUse == Nil
  DEFINE MSDIALOG oDlgP TITLE OemToAnsi("Pesquisar") From 5, 14 To 11, 76 Of oMainWnd //"Pesquisar"
 EndIf 
 
 @ nPosIni, 004 MsComboBox oCpoP Var nCpoS Color CLR_BLACK Size 100, 010 Items aIPesq On Change(FS_PreP(@cChvP, @cPict, oGDPesq, Val(nCpoS), oChvP)) Of oDlgP Pixel
 oCpoP:nAt := nIndIni
 
 If lAlinhaH

  @ nPosIni, 105 MSGet oChvP Var cChvP Picture cPict Size 100, 010 Of oDlgP Pixel Color CLR_BLACK
  
  oBtn1 := tButton():New(nPosIni, 205, "Pesquisar", oDlgP, {|| IIF(FS_EfeP(cChvP, Val(nCpoS), oGDPesq, cPict, lFiltra, cFiltro), oDlgP:End(), .F.)}, 030, 012,,,, .T.)    //
  If oDlgUse == Nil
   oBtn2 := tButton():New(nPosIni, 236, "Cancelar", oDlgP, {|| oDlgP:End()}, 030, 012,,,, .T.)    //"Cancelar"
  EndIf

 Else

  @ nPosIni + 013, 004 MSGet oChvP Var cChvP Picture cPict Size 200, 010 Of oDlgP Pixel Color CLR_BLACK
  
  oBtn1 := tButton():New(nPosIni, 109, "Pesquisar", oDlgP, {|| IIF(FS_EfeP(cChvP, Val(nCpoS), oGDPesq, cPict, lFiltra), oDlgP:End(), .F.)}, 030, 012,,,, .T.)    //"Pesquisar"
  If oDlgUse == Nil
   oBtn2 := tButton():New(nPosIni, 139, "Cancelar", oDlgP, {|| oDlgP:End()}, 030, 012,,,, .T.)    //"Cancelar"
  EndIf
  
 EndIf 

 If oDlgUse == Nil 
  ACTIVATE MSDIALOG oDlgP CENTERED
 EndIf           
 
 RestArea(aArea)  
Return(Nil)

Static Function FS_PreP(cChvP, cPict, oGDPesq, nCSel, oChvP)
 Default nCSel := 1
 
 If nCSel == 0
  nCSel := 1
 EndIf

 cPict := oGDPesq:aHeader[nCSel][3]
 If Empty(AllTRIM(cPicT))
  cPict := "@!"
 EndIf 
                         
 If oGDPesq:aHeader[nCSel][8] == "C"
  cChvP := Space(oGDPesq:aHeader[nCSel][4])
 ElseIf oGDPesq:aHeader[nCSel][8] == "N" 
  cChvP := 0
 ElseIf oGDPesq:aHeader[nCSel][8] == "D"
  cChvP := dDataBase
 Else
  cChvP := Space(Len(oGDPesq:aHeader[nCSel][4])) 
 EndIf
                             
 If oChvP # Nil
  oChvP:Refresh()
 EndIf
Return(.T.)                                   


Static Function FS_EfeP(cChvP, nCSel, oGDPesq, cPict, lFiltra, cCond)
 Local aArea   := getArea()
 Local nPosV := 0, lRet := .T. 
 Local aCPesq := aClone(oGDPesq:aCols)
 Local cSql   := "", nI := 0, cCpos := ""
 Local AAux   := {}, nContAux := 0 
 Local aCVirtual := {}, aArqCond := {}

 Private cFiltro    := cCond
 Private __aFnBfPsq := {cChvP, oGDPesq}
  
 Default lFiltra := .F.
 Default cFiltro := ""
               
 If Type("__cFnBfPsq") <> "U"
  &(__cFnBfPsq)
 EndIf
                 
 If !lFiltra 
 If ValType(cChvP) # "D"
  cChvP := AllTrim(cChvP)
 EndIf                                                                                    
                                                         
 If ValType(cChvP) == "D"
  aSort(aCPesq ,,, {| X, Y | DTOS(X[nCSel]) < DTOS(Y[nCSel])})
  nPosV  := aScan(aCPesq , {| aVet | DTOS(aVet[nCSel]) == DTOS(cChvP) })    
 Else
  aSort(aCPesq,,, {| X, Y | X[nCSel] < Y[nCSel]})
  nPosV  := aScan(aCPesq, {| aVet | SubStr(aVet[nCSel], 1, Len(cChvP)) == cChvP})  
 EndIf 
 Else
  cAlias := Substr(oGDPesq:aHeader[1,2],1,at("_",oGDPesq:aHeader[1,2])-1)

  cSql  := " Select "
  cFrom := " From "+RetSqlName(Substr(oGDPesq:aHeader[1,2],1,at("_",oGDPesq:aHeader[1,2])-1))+" "+Substr(oGDPesq:aHeader[1,2],1,at("_",oGDPesq:aHeader[1,2])-1)
  
  For nI := 1 to Len(oGDPesq:aHeader)
   DbSelectArea("SX3")
   DbSetOrder(2)
   If DbSeek(oGDPesq:aHeader[nI, 2])
   
    If SX3->X3_TIPO # "M" .And. SX3->X3_CONTEXT == "V" .And. !Empty(SX3->X3_RELACAO) .And. FS_IsJoin(SX3->X3_RELACAO)
     aAdd(aCVirtual, {SX3->X3_CAMPO, STRTRAN(STRTRAN(UPPER(SX3->X3_RELACAO), " ", ""), "'", '"'), SX3->X3_ORDEM})
    Else
     cCpos += IIF(nI == 1,"",", " ) + oGDPesq:aHeader[nI, 2]        
    EndIf
   
   EndIf
  Next nI                                                                   

	 HS_ArqCond(cAlias, @aArqCond, aCVirtual, .T.)
    
 	For nI := 1 To Len(aArqCond)
 		If !Empty(aArqCond[nI, 1]) .And. !Empty(aArqCond[nI, 3])
  		cFrom += " " + aArqCond[nI, 1] + " ON " + aArqCond[nI, 3] + " "
 		EndIf
   
 		If !Empty(aArqCond[nI, 2])
 			cCpos += ", " + aArqCond[nI, 2] + " " + aArqCond[nI, 4]
 		EndIf
 	Next
 	  
  cSql += cCpos
  cSql += cFrom 
  
  cSql += " Where "+cAlias+"."+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "+cAlias+".D_E_L_E_T_ <> '*' "
                                   
  cCpo := IIF(aScan(aArqCond, {|aVet| oGDPesq:aHeader[nCSel, 2] == aVet[4] }) > 0, aArqCond[aScan(aArqCond, {|aVet|    oGDPesq:aHeader[nCSel, 2] == aVet[4] }),2],cAlias+"."+oGDPesq:aHeader[nCSel, 2]) 
	 If ValType(cChvP) == "D"          
   cSql += " AND "+cCpo+" >= '"+cChvP+"' "
  Else
   cSql += " AND "+cCpo+" Like '%"+RTrim(cChvP)+"%' "   
  EndIf          
  
  If !(Empty(cFiltro))
   cSql += " AND "+cFiltro
  EndIf
  
  cSql += " Order By "+oGDPesq:aHeader[nCSel, 2]+" asc "
  
  TCQuery cSql New Alias "TMPPESQ"
 
  DbSelectArea("TMPPESQ")      
  DbGoTop()
  aCPesq := {}
  
  While TMPPESQ->(!Eof())
   aAux := {}
   For nI := 1 to Len(oGDPesq:aHeader)
    aAdd(aAux,&("TMPPESQ->"+oGDPesq:aHeader[nI, 2])) 
   Next nI
   aAdd(aAux,.F.)
   aAdd(aCPesq, aAux)    
   nPosV := 1
   DbSkip()
  EndDo    
  DbSelectArea("TMPPESQ")      
  DbCloseArea()
  
 EndIf   

 If nPosV > 0
  oGDPesq:SetArray(aCPesq)  
  oGDPesq:oBrowse:nAt := nPosV
  oGDPesq:oBrowse:Refresh()
  oGDPesq:oBrowse:SetFocus()
  If Type("__cFunPesq") <> "U"
    &(__cFunPesq)
  EndIf
 Else 
  HS_MsgInf("Registro no encontrado", "Atenมo", "Pesquisar")  //######
  lRet := .F.
 EndIf                                               
 
 RestArea(aArea)                                              
Return(lRet)

User Function UserName(cUserID)
 Local lRet := .T.
 Default cUserID := M->ZY_USUARIO
 
 PswOrder(1)
 If (lRet := PswSeek(cUserID))
  M->ZY_USRDESC := PswRet(1)[1][4]
 EndIf

Return lRet

User Function VldCCust()
 Local lRet       := .T.
 Local aArea      := GetArea()
 Local aAreaCTT   := CTT->(GetArea())
 Local cCodFil    := FWFldGet("ZY_FILUSR") //GdFieldGet("ZY_FILUSR")
 Local cCCust     := M->ZY_CCUSTO

 If (lRet := !Empty(cCodFil))
  DbSelectArea("CTT")
  DbSetOrder(1) // CTT_FILIAL+CTT_CUSTO
  If !(lRet := CTT->(DBSeek(cCodFil+cCCust)))
  	   //ShowHelpDlg("VLDCCUST",{"O centro de custo digitado nใo pertence a filial " + cCodFil + "."}, 1, {"Por favor, selecione <F3> um centro de custo vแlido para a filial."}, 1)
	  If MsgYesNo("O centro de custo digitado nใo pertence a filial Informada, mant้m o Centro de Custo? ")
	  		lRet := .T.
	  EndIf
  EndIf
 Else
   ShowHelpDlg("VLDCCUST",{"Nใo ้ possivel validar o centro de custo sem a identifica็ใo da filial."}, 1, {"Por favor, antes de selecionar o centro de custo selecione uma filial."}, 1)
 EndIf 

 If !Empty(aAreaCTT)
  CTT->(RestArea(aAreaCTT))
 EndIf
 If !Empty(aArea)
  RestArea(aAreaCTT)
 EndIf
Return lRet


User Function CopiaUsuario()  
Local cCodUser := Space(5)
Local nOpc := 2

DEFINE MSDIALOG oDlgP TITLE OemToAnsi("Copiar Usuario") From 5, 14 To 13, 69 Of oMainWnd
 
	@ 007, 005 SAY "Copiar direitos de: " + SZY->ZY_USUARIO+" - "+SZY->ZY_USRDESC OF oDlgp COLORS 0, 16777215 PIXEL 
	@ 020, 005 SAY "Para o usuario:" OF oDlgp COLORS 0, 16777215 PIXEL 

	@ 018, 085 MSGet oChvP Var cCoduser Picture "@!" F3 "USR" VALID Empty(cCodUser) .or. UsrExist(cCoduser) Size 30, 010 Of oDlgP Pixel Color CLR_BLACK
  
  	oBtn1 := tButton():New(40, 185, "Copiar"		, oDlgP, {|| nOpc := 1, oDlgP:End()}, 030, 012,,,, .T.)    	//Copiar
   oBtn2 := tButton():New(40, 150, "Cancelar"	, oDlgP, {|| oDlgP:End()}, 030, 012,,,, .T.)    				//"Cancelar"

  ACTIVATE MSDIALOG oDlgP CENTERED

  if nOpc == 1 .and. !Empty(cCodUser)
		Processa( {|| CopyUsr(cCoduser) }, "Aguarde...", "Copiando registros...",.F.)
  endif

Return .t.



Static Function CopyUsr(cUserPara)
Local nCount := 0                                                                        
Local cChave              


BeginSql Alias "TRB"
	SELECT ZY_FILIAL, ZY_LAYOUT, ZY_DESCLAY, ZY_FILUSR, ZY_CCUSTO, ZY_CDESCRI
	FROM %table:SZY% SZY
	WHERE SZY.ZY_FILIAL = %Exp:SZY->ZY_FILIAL% AND
			SZY.%NotDel% AND
			SZY.ZY_USUARIO = %Exp:SZY->ZY_USUARIO% AND
			NOT EXISTS (SELECT 1 FROM %table:SZY% SZY2 
							WHERE SZY2.ZY_FILIAL = %Exp:SZY->ZY_FILIAL% AND
			 				SZY2.%NotDel% AND
			 				SZY2.ZY_USUARIO = %Exp:cUserPara% AND
			 				SZY2.ZY_CCUSTO = SZY.ZY_CCUSTO)
	
EndSql	

TRB->(DbGoTop())
Count To nCount
TRB->(DbGoTop())
	
ProcRegua(nCount)
	
While TRB->(!Eof())
	IncProc('Copiando Dados...')
	cChave := TRB->ZY_FILIAL+TRB->ZY_LAYOUT+Alltrim(cUserPara)+TRB->ZY_FILUSR+TRB->ZY_CCUSTO
   if SZY->(!dbSeek(cChave))
   	RecLock("SZY",.T.)
   	SZY->ZY_FILIAL := TRB->ZY_FILIAL
   	SZY->ZY_LAYOUT	:= TRB->ZY_LAYOUT
   	SZY->ZY_DESCLAY:= TRB->ZY_DESCLAY
   	SZY->ZY_USUARIO:= cUserPara
   	SZY->ZY_USRDESC:= UName(cUserPara)
   	SZY->ZY_FILUSR	:= TRB->ZY_FILUSR
   	SZY->ZY_CCUSTO	:= TRB->ZY_CCUSTO     
   	SZY->ZY_CDESCRI:= TRB->ZY_CDESCRI     
   endif  
   SZY->(MsUnlock())
   
   TRB->(dbSkip())
 enddo
           
 TRB->(dbCloseArea())
 
 Return .T.

//Fun็ใo para copiar para todos os usuแrios selecionados 
//2021.07.20. Anderson Fernandes - Logithink #68836 - 20210401600331
User Function CopiaTodos()
Local aaCampos  := {}
Local nTamBtn  	:= 40
Local oBtnConf
Local oBtnCanc
Local oGrpAcoes
Local oGrpDados
Local aLayout   := {}
Local lContinua := .F.
Local _ix

Local nJanLarg	  := 0490
Local nJanAltu	  := 0300
Local nLinha		  := 008
Local nColuna		  := 003
Local cLay        := ""
Local cDesc       := ""

Private aSizeAdv	  := MsAdvSize( .T. , .F. )
Private aCabecalho  := {} 

cSql := " select distinct SZY.ZY_LAYOUT , SZY.ZY_DESCLAY  " 
cSql += " from " + RetSqlName("SZY") + " SZY " 
cSql += " where SZY.ZY_FILIAL  = '" + xFilial("SZY") + "' " 
cSql += " and SZY.D_E_L_E_T_ = ' ' "
cSql += " Order by SZY.ZY_LAYOUT "

IF SELECT("cSql") > 0
    cSql->(DbCloseArea())
ENDIF 

TcQuery cSql New Alias "cSql"
DbSelectArea("cSql")
cSql->(DbGoTop())

If cSql->(!EoF()) 
  While !cSql->(EOF())
        aadd(aLayout,{'LBNO',cSql->ZY_LAYOUT,cSql->ZY_DESCLAY,.F.}) 
        cSql->(DbSkip())             
  EndDo 
  lContinua := .T.  
EndIf      

If lContinua 
  //Monta o aHeader
  CriaCabec()

  //campos que poderใo ser alterados
  aaCampos  	:= {"CHECKBOL"}

  //Monta a tela
  DEFINE MSDIALOG oDlgPvt TITLE "Copia Layout Todos" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL Style DS_MODALFRAME  
  //oDlgPvt:lEscClose := .F. // desabilita a tecla ESCape pra fechar a janela.
  @ 005, 003 SAY   oSayCont PROMPT "Filial "+cFilAnt  OF oDlgPvt PIXEL
  @ 012, 003 SAY   oSayCont PROMPT "Escolha um layout: "  OF oDlgPvt PIXEL

  //Dados
  @ 020, 003 GROUP oGrpDados TO (nJanAltu/2)-28, (nJanLarg/2)-3 PROMPT "Layouts "    OF oDlgPvt COLOR 0, 16777215 PIXEL
      oMsGetIte := MsNewGetDados():New(;
          026,;                                        //nTop
          006,;                                        //nLeft
          (nJanAltu/2) - 31,;                          //nBottom
          (nJanLarg/2) - 6,;                           //nRight
          GD_UPDATE,;         									 //nStyle
          ,;                          				 //cLinhaOk
          ,;                                           //cTudoOk
          "",;                                         //cIniCpos
          aaCampos,;                             				 //aAlter
          ,;                                           //nFreeze
          999,;                                        //nMax
          ,;                                           //cFieldOK
          ,;                                           //cSuperDel
          ,;                                           //cDelOk
          oDlgPvt,;                                    //oWnd
          aCabecalho,;                                 //aHeader
          aLayout)  
  
  oMsGetIte:oBrowse:bLDblClick := {|| checkfield(@oMsGetIte)}

  //A็๕es
  @ (nJanAltu/2)-25, 003 GROUP oGrpAcoes TO (nJanAltu/2)-3, (nJanLarg/2)-3 PROMPT "A็๕es: "    OF oDlgPvt COLOR 0, 16777215 PIXEL
  @ (nJanAltu/2)-19, (nJanLarg/2)-((nTamBtn*1)+06) BUTTON oBtnConf PROMPT "Confirmar" SIZE nTamBtn, 013 OF oDlgPvt ACTION (oDlgPvt:End(),lContinua := .T. )    PIXEL
  @ (nJanAltu/2)-19, (nJanLarg/2)-((nTamBtn*2)+09) BUTTON oBtnCanc PROMPT "Cancelar"  SIZE nTamBtn, 013 OF oDlgPvt ACTION(oDlgPvt:End(),lContinua := .F.)    PIXEL

  //Ativando a janela
  ACTIVATE MSDIALOG oDlgPvt CENTERED

  If lContinua
    For _ix:= 1 to len(oMsGetIte:acols)
      If oMsGetIte:acols[_ix][1] == "LBOK"
        cLay  := AllTrim(oMsGetIte:acols[_ix][2])
        cDesc := AllTrim(oMsGetIte:acols[_ix][3])
      EndIf 
    Next 

    If !Empty(cLay)  
      fUsuarios(cLay,cDesc)
    Else
      Alert("Layout nใo localizado.")  
    EndIf  

  EndIf
EndIf
Return
//////
Static Function fUsuarios(cLay,cDesc)
Local aaCampos2       := {}
Local nTamBtn  	      := 40
Local oBtnConf
Local oBtnCanc
Local oGrpAcoes
Local oGrpDados
Local lContinua       := .F.

Local nJanLarg	      := 0490
Local nJanAltu	      := 0300
Local _ix
Local aUsCK           := {}
Local cPesq           := space(20)
Local cPict           := "@!"

Private aUsuarios     := ListUser()
Private aCabecalho2   := {} 

If !Empty(aUsuarios)
  //Monta o aHeader
  CriaCabec2()

  //campos que poderใo ser alterados
  aaCampos  	:= {"CHECKBOL"}

  //Monta a tela
  DEFINE MSDIALOG oDlgPvt TITLE "Copia Layout Todos" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL Style DS_MODALFRAME  
  //oDlgPvt:lEscClose := .F. // desabilita a tecla ESCape pra fechar a janela.
  @ 005, 003 SAY   oSayCont PROMPT "Layout "+cLay +" - "+cDesc  OF oDlgPvt PIXEL
  @ 012, 003 SAY   oSayCont PROMPT "Escolha os usuแrios "  OF oDlgPvt PIXEL
  //pesquisa
  @ 010, 140 MSGet oPesq Var cPesq Picture cPict Size 100, 010 VALID PESUSER(cPesq) Of oDlgPvt Pixel Color CLR_BLACK
  //
  //Dados
  @ 020, 003 GROUP oGrpDados TO (nJanAltu/2)-28, (nJanLarg/2)-3 PROMPT "Usuarios "    OF oDlgPvt COLOR 0, 16777215 PIXEL
      oMsGetIte := MsNewGetDados():New(;
          026,;                                        //nTop
          006,;                                        //nLeft
          (nJanAltu/2) - 31,;                          //nBottom
          (nJanLarg/2) - 6,;                           //nRight
          GD_UPDATE,;         									 //nStyle
          ,;                          				 //cLinhaOk
          ,;                                           //cTudoOk
          "",;                                         //cIniCpos
          aaCampos,;                             				 //aAlter
          ,;                                           //nFreeze
          999,;                                        //nMax
          ,;                                           //cFieldOK
          ,;                                           //cSuperDel
          ,;                                           //cDelOk
          oDlgPvt,;                                    //oWnd
          aCabecalho2,;                                 //aHeader
          aUsuarios)  
  
  oMsGetIte:oBrowse:bLDblClick := {|| checkfiel2(@oMsGetIte)}

  //A็๕es
  @ (nJanAltu/2)-25, 003 GROUP oGrpAcoes TO (nJanAltu/2)-3, (nJanLarg/2)-3 PROMPT "A็๕es: "    OF oDlgPvt COLOR 0, 16777215 PIXEL
  @ (nJanAltu/2)-19, (nJanLarg/2)-((nTamBtn*1)+06) BUTTON oBtnConf PROMPT "Confirmar" SIZE nTamBtn, 013 OF oDlgPvt ACTION (oDlgPvt:End(),lContinua := .T. )    PIXEL
  @ (nJanAltu/2)-19, (nJanLarg/2)-((nTamBtn*2)+09) BUTTON oBtnCanc PROMPT "Cancelar"  SIZE nTamBtn, 013 OF oDlgPvt ACTION(oDlgPvt:End(),lContinua := .F.)    PIXEL

  //Ativando a janela
  ACTIVATE MSDIALOG oDlgPvt CENTERED

  If lContinua
    For _ix:= 1 to len(oMsGetIte:acols)
      If oMsGetIte:acols[_ix][1] == "LBOK"
        aadd(aUsCK,{oMsGetIte:acols[_ix][2],oMsGetIte:acols[_ix][3]}) 
      EndIf 
    Next 
    IF !Empty(aUsCK)
      fCopiaL(aUsCK,cLay,cDesc)
    Else
      Alert("Usuแrio nใo selecionado.")
    EndIf
  EndIf  
EndIf

Return
/////
Static Function fCopiaL(aUsCK,cLay,cDesc)
  If MsgYesNo("Confirma c๓pia do layout para os usuแrios selecionados? ")
    Processa({|lEnd| CopiaL(aUsCK,cLay,cDesc)},'Copiando Layout...')
  EndIf  
Return
//////
Static Function CopiaL(aUsCK,cLay,cDesc)
Local _La

DbSelectArea("SZY")

cSql := " select distinct SZY.ZY_FILIAL , SZY.ZY_LAYOUT , SZY.ZY_DESCLAY , SZY.ZY_CCUSTO , SZY.ZY_CDESCRI   " 
cSql += " from " + RetSqlName("SZY") + " SZY " 
cSql += " where SZY.ZY_FILIAL  = '" + xFilial("SZY") + "' " 
cSql += " and SZY.D_E_L_E_T_ = ' ' "
cSql += " and SZY.ZY_LAYOUT = '"+cLay+"' "

IF SELECT("cSql") > 0
    cSql->(DbCloseArea())
ENDIF 

TcQuery cSql New Alias "cSql"
DbSelectArea("cSql")
cSql->(DbGoTop())

ProcRegua(len(aUsCK))

for _La :=1  to len(aUsCK)
  IncProc(_La)
  
  cUsuario  := aUsCK[_La][1]
  cNome     := aUsCK[_La][2]
  While !cSql->(EOF())
    cChave := cSql->ZY_FILIAL+cSql->ZY_LAYOUT+cUsuario+cFilAnt+cSql->ZY_CCUSTO
      if SZY->(!dbSeek(cChave))
        RecLock("SZY",.T.)
          SZY->ZY_FILIAL  := cSql->ZY_FILIAL
          SZY->ZY_LAYOUT	:= cSql->ZY_LAYOUT
          SZY->ZY_DESCLAY := cSql->ZY_DESCLAY
          SZY->ZY_USUARIO := cUsuario
          SZY->ZY_USRDESC := cNome
          SZY->ZY_FILUSR	:= cFilAnt
          SZY->ZY_CCUSTO	:= cSql->ZY_CCUSTO     
          SZY->ZY_CDESCRI := cSql->ZY_CDESCRI     
        SZY->(MsUnlock())  
      endif  
    cSql->(DbSkip())             
  EndDo 
cSql->(DbGoTop())
Next

  
Return
/////
Static Function ListUser()
local aUsrAux   as array
local nLoop     as numeric
local nOrder    as numeric
Local aUsers    := {}

nOrder    := PswOrder(1)
aKeyUser  := {"USR_NOME","USR_MSBLQL"}
aUsrAux   := FWSFAllUsers(,aKeyUser) 

ProcRegua(len(aUsrAux))

for nLoop := 1 to len(aUsrAux)
  IncProc(nLoop)
  If AUSRAUX[nLoop][4] == "2"
    aadd(aUsers,{'LBNO',AUSRAUX[nLoop][2],AUSRAUX[nLoop][3],.F.}) 
  EndIf  
next

PswOrder(nOrder)
Return  aUsers

//////
Static Function CriaCabec()
    aadd(aCabecalho,{""		  ,"CHECKBOL"     ,'@BMP', 2,0,,	             ,"C",     ,"V",,,"seleciona",'V','S'})		  

    aAdd(aCabecalho, {;
     				"Layout",;
     				"LAY",;
     				"",;
     				TamSX3("ZY_LAYOUT")[1],;
     				0,;
     				".T.",;
     				".T.",;
     				"C",;
     				"",;
     				""})

    aAdd(aCabecalho, {;
     				"Descricao",;
     				"DESCR",;
     				"",;
     				TamSX3("ZY_DESCLAY")[1],;
     				0,;
     				".T.",;
     				".T.",;
     				"C",;
     				"",;
     				""})             
Return
//////
Static Function CriaCabec2()
    aadd(aCabecalho,{""		  ,"CHECKBOL"     ,'@BMP', 2,0,,	             ,"C",     ,"V",,,"seleciona",'V','S'})		  

    aAdd(aCabecalho, {;
     				"Id",;
     				"ID",;
     				"",;
     				6,;
     				0,;
     				".T.",;
     				".T.",;
     				"C",;
     				"",;
     				""})

    aAdd(aCabecalho, {;
     				"Nome",;
     				"NOME",;
     				"",;
     				50,;
     				0,;
     				".T.",;
     				".T.",;
     				"C",;
     				"",;
     				""})             
Return
//////////
Static Function UName(cUserID)
Local cRet := "Nao Identificado"
 
 PswOrder(1)
 If (PswSeek(cUserID))
  cRet := PswRet(1)[1][4]
 EndIf

Return cRet

/*******************/
Static Function checkfield(oMsGetIte)
Local nx
Local cJaTic := "N"

    nLin    := oMsGetIte:nAt
    nCol    := aScan( oMsGetIte:aHeader, {|x| Alltrim(x[2]) == "CHECKBOL"  } )
    oCheck  := oMsGetIte:aCols[nLin,nCol]

    If oCheck == "LBNO"
        For NX:= 1 to len(oMsGetIte:aCols)
          If oMsGetIte:aCols[NX,nCol]  ==  "LBOK"
                cJaTic := "S"
          EndIf            
        Next   
        If cJaTic == "N" 
            oMsGetIte:aCols[nLin,nCol] := "LBOK"
        Else
            Alert("Nใo ้ possํvel escolher mais de uma op็ใo.")  
            oMsGetIte:aCols[nLin,nCol] := "LBNO"   
        EndIf      
    Else
        oMsGetIte:aCols[nLin,nCol] := "LBNO"    
    EndIf 

Return 

/***********************/
Static Function checkfiel2(oMsGetIte)
Local nx
Local cJaTic := "N"

    nLin    := oMsGetIte:nAt
    nCol    := aScan( oMsGetIte:aHeader, {|x| Alltrim(x[2]) == "CHECKBOL"  } )
    oCheck  := oMsGetIte:aCols[nLin,nCol]

    If oCheck == "LBNO"
      oMsGetIte:aCols[nLin,nCol] := "LBOK"
    Else
      oMsGetIte:aCols[nLin,nCol] := "LBNO"    
    EndIf 

Return 

Static Function PESUSER(cPesq)
cPesquisa	:= cPesq
cPesquisa	:= Upper(AllTrim(cPesquisa))
nTamPesq	:= Len(cPesquisa)

nPos := aScan( oMsGetIte:acols,{ |X| SubStr(Upper(AllTrim(X[03])),01,nTamPesq) == cPesquisa } )

If nPos > 0
	oMsGetIte:GoTo(nPos) 
  oMsGetIte:Refresh()
Endif
Return

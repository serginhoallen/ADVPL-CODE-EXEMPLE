#Include 'TOTVS.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
/*/{Protheus.doc} LeefDic
Classe criada para dar opção de seleção de de tabelas e campos no dicionário / para ser usdo no Tools4Leefer
@type class
@version 1.0
@author Daniel Assis
@since 04/2/2024
/*/
Class LeefDic
	data oDlg
	data oTreeView
	data nCount
	data xJson
	data aSX2DATA   as  array
	data aSX2FLDS   as  array
	data aSX3DATA   as  array
	data aSX3FLDS   as  array
	data aSX3STRU   as  array
	data cFldsObr	as 	String
	data aTabErp	as  array

	data aTABDATA   as  array
	data aTABFLDS   as  array
	data aTABSTRC   as  array

	data aListCmp 	as  array
	data aListTab 	as  array

	data cTabMrk	as  String
	data cFldIni	as  String
	data aX3TABFLD  as  array
	data aX3NOMFLD  as  array
	data aTFLDMRK   as  array
	data aX3TABSEL	as  array
	data cFiltro	as  array
	data aX3STRFLD  as  array
	data aRtSql2Ar  as  array
	data aSelection as  array
	data aBinds     as  array
	data aReturn 	as  array
	data aRetStruc	as  array
	data nXx        as  Numeric

	Method New() CONSTRUCTOR
	Method X2TOARR()
	Method X3TBSTRC()
	Method X3TBDATA()
	Method X3FLDMRK()
	Method CKTBMRK()
	Method LfSql2aR()
	Method TrocaTF()
	Method LFBRW()
	Method LFFLDBRW()
	Method LFHeadOrd()
	Method MrkAllInv()
	Method ClrAll()
	MEthod UptSel()
	Method Troca()
endclass

method New() class LeefDic
	::nCount    := 0
	::xJson     := ''
	::cTabMrk	:= ''
	::cFldIni	:= ''
	::cFiltro	:= ''
	::aTABSTRC	:= ARRAY(0)
	::aSX2DATA  := array(0)
	::aSX2FLDS  := array(0)
	::aTabErp	:= array(0,3)
	::aX3STRFLD := array(0,4)
	::aSX3DATA  := array(0)
	::aSX3FLDS  := array(0)
	::aSX3STRU  := array(0)

	::aRtSql2Ar := array(0)

	::aTABDATA  := array(0)
	::aTABFLDS  := array(0)

	::aListCmp	:= array(0)
	::aListTab	:= array(0)

	::aX3TABFLD	:= array(0)     // Campos da Tabela
	::aX3NOMFLD	:= array(0)		//
	::aTFLDMRK	:= array(0,2)
	::aX3TABSEL	:= array(0)

	::aSelection:= array(0)
	::aBinds 		:= array(0)
	::aReturn 		:= array(0)
	::aRetStruc		:= array(0)
	::nXx           := 0
	::cFldsObr		:= "RECNO|"
return self

Method LfSql2aR(_aCampos,_cQuery,aSetFields) class LeefDic
	Local aReturn       := {}
	Local aRetStruc     := {}
	//Local lTemRecno 	:= ((Ascan(_aCampos,{|X| upper(alltrim(X[1])) = "RECNO"})) > 0)
	::aBinds 		    := {}
	::aReturn 		    := {}
	::aRetStruc		    := {}
	::nXx               := 0
	Default aSetFields 	:= {}
	Default _aCampos    := {}
	Default _cQuery     := ''
	_cQuery     :=UPPER(_cQuery)
	For ::nXx:= 1 to len(_aCampos)
		cNomCmpTb:=''
		cTipo:=Valtype(cNomCmpTb:=_aCampos[::nXx])
		if cTipo == "C"
			if !empty(GetSx3Cache(cNomCmpTb,"X3_TITULO"))
				aadd(aSetFields,{cNomCmpTb,GetSx3Cache(cNomCmpTb,'X3_TIPO'),GetSx3Cache(cNomCmpTb,'X3_TAMANHO'),GetSx3Cache(cNomCmpTb,'X3_DECIMAL')})
			else
				if cNomCmpTb ==  "RECNO"
					aadd(aSetFields,{"RECNO","N",10,0})
				else
					aadd(aSetFields,{cNomCmpTb,'C',10,0})
				endif
			endif
		elseIF cTipo == 'A'
			if cNomCmpTb[1] ==  "RECNO"
				aadd(aSetFields,{"RECNO","N",10,0})
			else
				aadd(aSetFields,{cNomCmpTb[1],cNomCmpTb[2],cNomCmpTb[3],cNomCmpTb[4]})
			endif
		endif
	NExt
//	if lTemRecno
//		if (nPOs:=At("FROM", _cQuery)) > 0
//			nTamQry := len(_cQuery)
//			nPEsq:=nPOs
//			nPDir:= nTamQry - nPEsq
//			cEsq := left(_cQuery,nPEsq)
//			cDir := right(_cQuery,cDir)
//			_cQuery:= cEsq + " R_E_C_N_O_ RECNO "+ cDir
//		endif
//	endif
	if !(empty(_aCampos)) .and. !(Empty(_cQuery))
		nRet := TCSqlToArr(_cQuery,@aReturn,::aBinds,aSetFields,@aRetStruc)
		If nRet < 0
			MSgStop(tcsqlerror(),"Falha ao executar a Query SQlToArr")
		Endif
		::aRetStruc :=aRetStruc
		::aReturn   :=aReturn
		::aRtSql2Ar := {::aReturn,aSetFields,::aRetStruc}
	endif
Return(::aRtSql2Ar)

Method X2TOARR() class LeefDic
	Local cQuery    := "SELECT '.T.' AS MARKA,X2_CHAVE,X2_NOME FROM "+RetSqlName('SX2')+" WHERE  D_E_L_E_T_<>'*' ORDER BY 1"
	Local aRetARR   := {}
	Local aCampos   := {{"MARKA","L",1,0},{"X2_CHAVE","C",3,0},{"X2_NOME","C",30,0}}
	aRetARR:= ::LfSql2aR(aCampos,cQuery)
	::aSX2DATA  :=aRetARR[1]
	::aSX2FLDS  :=aRetARR[2]
RETURN Self

/*/{Protheus.doc} LeefDic::X3TBSTRC
MEtodo para retornar array da Estrutura de Uma tabelas para uso em ComboBox/ListBox com copluna 1 para marcar campor "MARKA"
@type method
@version 1.0
@author Daniel Assis
@since 6/22/2024
@param ::cTabMrk, variant, Alias da Tabela para retorno dos dados na SX3 
@return variant, Array com 2 posicoes.<br><p> 1a posicao os dados da estrutura da Tabela recebida como parametro.<br></p>2a Posicao estrutura dos dados retornados na primeira posicao
/*/
Method X3TBSTRC() class LeefDic
	Local aTabX3 := SX3->(DBSTRUCT())
	local aCampos := array(0,4)
	Default _aAlias := ::cTabMrk
	// Manuteção da estruturas da Lista de campos da SX3
	// Adicionando posicao 1 da array para marcar.
	ASize(aTabX3, (len(aTabX3)+1))
	AIns(aTabX3,1)
	aTabX3[1]:={"MARKA","L",1,0}
	::aSX3STRU:=aTabX3
	aCampos := aTabX3
	cQuery    := "SELECT '0' AS MARKA, "
	cQuery    += " * "
	cQuery    +=" FROM "+RetSqlName('SX3')+" WHERE  "
	cQuery    +=" X3_ARQUIVO = '"+::cTabMrk+"' AND "
	cQuery    +=" D_E_L_E_T_<>'*' ORDER BY 1"
	aRetARR:= ::LfSql2aR(aCampos,cQuery)
	::aSX3DATA  := aRetARR[1]
	::aSX3FLDS  := aRetARR[2]
RETURN Self

Method X3FLDMRK() class LeefDic
	Local aTabX3 	:= SX3->(DBSTRUCT())
	local aCampos 	:= array(0,4)
	Local aRetARR	:= {}
	Local cCMPCONT := "X3_CAMPO|X3_TITULO"
	Local aLstCmp := {}
	// Manuteção da estruturas da Lista de campos da SX3
	// Adicionando posicao 1 da array para marcar.
	if !(::cTabMrk == NIL )
		if len(::aSX2DATA) == 0
			::X2TOARR()
		endif
		if (nPos := ascan(::aSX2DATA,{|X| X[2] == ::cTabMrk})) > 0
			aEval(aTabX3,{|X| iif(upper(alltrim(X[1]))$cCMPCONT ,aadd(aCampos,X),NIL)})
			ASize(aCampos, (len(aCampos)+1))
			AIns(aCampos,1)
			aCampos[1]:={"MARKA","L",1,0}
			cQuery    := "SELECT '1' AS MARKA, "
			cQuery    += "X3_CAMPO,X3_TITULO"
			cQuery    +=" FROM "+RetSqlName('SX3')+" WHERE  "
			cQuery    +=" X3_ARQUIVO = '"+::cTabMrk+"' AND "
			cQuery    +=" X3_CONTEXT <> 'V' AND "
			cQuery    +=" D_E_L_E_T_<>'*' ORDER BY X3_ORDEM"
			aRetARR:= ::LfSql2aR(aCampos,cQuery)
			::cTabMrk 	:= ::cTabMrk
			::cFldIni:= iif((left(::cTabMrk,1) == 'S'),right(::cTabMrk,2),::cTabMrk)
			::cFldsObr:="RECNO|"+::cFldIni+"_FILIAL"+"|"
			aLstCmp:= aRetARR[1]
			AADD(aLstCmp,{.T.,"RECNO","Recno do Registro"})
			::aX3TABFLD := aLstCmp
			::aX3NOMFLD := aRetARR[2]
			::aX3STRFLD	:= aRetARR[3]
		endif
	endif
RETURN Self

Method CKTBMRK(lDel) Class LeefDic
	Local aTFLDMRK  := ::aTFLDMRK
	Local cTabMrk  := ::cTabMrk
	Local aX3TABSEL := ::aX3TABSEL
	Local lNovo:=((nPos := ascan(aTFLDMRK,{|X| X[1] == cTabMrk })) == 0)
	Default lDel := .F.
	if lNovo .and. !(lDel) .and.  len(aX3TABSEL) >0
		aadd(aTFLDMRK,{cTabMrk,aX3TABSEL})
	else
		if lDel .and. nPos > 0 
			aDEL(aTFLDMRK,nPos)
			aSize(aTFLDMRK,(len(aTFLDMRK)-1))
			::aX3TABSEL := {}
		else
			if len(aX3TABSEL) >0
				aTFLDMRK[nPos,2]:=aX3TABSEL
			endif
		endif
	endif
	::aTFLDMRK:=aTFLDMRK
return Self


Method X3TBDATA() class LeefDic
	Local aTabHd        := array(0,5)
	Local nYY           := 0
	Local lTemTab       := .F.
	Local lTemCmp       := .F.
	Local aCampos       := array(0,4)
	Local cQuery    := "SELECT '0' AS MARKA, "
	Local aRetARR := {}
	Local nTTCmp := 0
	local lFiltro := !(Empty(::cFiltro))
	_aCampos    :=::aX3TABSEL
	lTemTab := (::cTabMrk != Nil)
	lTemCmp := (_aCampos != Nil)
	cQuery    := "SELECT "
	if lTemTab
		// ########################################################
		// Criando query para Consulta da Tabela passada no parâmetro
		if lTemCmp
			nTTCmp:= len(_aCampos)
			cQuery	:=  PutRecno(cQuery,::cTabMrk)
			aadd(aCampos,"RECNO")
			For nYY:= 1 to nTTCmp
				cCampo:= upper(alltrim(_aCampos[nYY]))
				if (nPos := Ascan(::aX3TABFLD, {|X|  cCampo == alltrim(upper(X[2]))})) > 0
					IF !("RECNO"$cCampo)
						cQuery    += alltrim(_aCampos[nYY]) + iif((nYY < (nTTCmp-1) ),', ','')
						aadd(aCampos,::aX3TABFLD[nPos,2])
					endif
				endif
			NExt
		else
			cQuery    += " * "
			aCampos := &(::cTabMrk)->(DBSTRUCT())
			ASize(aCampos, (len(aTabHd)+1))
			AIns(aCampos,1)
			aCampos[1]:={"MARKA","L",1,0}
			if (nPos := Ascan(aCampos, {|X| alltrim(upper(X[2]))=="RECNO"})) ==  0
				aadd(aCampos,{"RECNO","N",10,0})
			endif
			cQuery  += ", RECNO "
		endif
		cQuery  +=" FROM "+RetSqlName(::cTabMrk)+" "+::cTabMrk+" "
		cQuery  +=" WHERE  "
		if lFiltro
			cQuery    +=" "+ ::cFiltro  + " AND "
		endif
		cQuery    +=::cTabMrk+".D_E_L_E_T_<>'*' "
		aRetARR:= ::LfSql2aR(aCampos,cQuery)
		::aTABDATA  := aRetARR[1]
		::aTABFLDS  := aRetARR[2]
		::aTABSTRC  := aRetARR[3]
	endif
return

Static Function PutRecno(cQuery,cAlias)
	cQuery+=  " "+cAlias+".R_E_C_N_O_ RECNO, "
return(cQuery)



// method ShowDlg(xJson) class LeefDic
// 	local oSelf := self
// 	Local oSay := Nil
// 	::xJson := xJson
// 	DEFINE DIALOG ::oDlg TITLE "View Json" FROM 0,0 TO 500,450 PIXEL
// 	DEFINE DBTREE ::oTreeView FROM 5,03 TO 250,220 OF ::oDlg PIXEL CARGO
// 	FwMsgRun(NIL, {|oSay| ::TreeViewUpdate(oSay)  }, "Waiting...", "Calculing data and Input DbTree.")
// 	ACTIVATE MSDIALOG oSelf:oDlg CENTERED
// return Self



Method LFBRW(oDlg,oBrowse,oMenu,aCabeca,aLista,aSelection,lOnlyBrw,aEstruc)   class LeefDic
	local  nZY := 0
	Local nXx := 0
	Private cVar 			:= ''
	Private lRunDblClick 	:= .T.
	Private lValTam		:= .T.  // Flag para emitir aviso quando passar de 1000 registros
	Private lTemMenu      := .F.
	Private lTemDlg       := .F.
	Private aCoors        := {}
	Private nItIni 		  := 1
	Private aBkpCab := {}
	Default aCabeca     := {'Check','Tabela','Descrição'}
	Default oDlg        := Nil
	Default oBrowse     := Nil
	Default oMenu       := Nil
	Default aSelection  := ::aSelection
	Default lOnlyBrw	:= .F.
	DEfault aEstruc		:=array(0,4)
	lTemDlg     := !(oDlg == Nil)
	lTemBrw     := !(oBrowse == Nil)
	lTemMenu    := !(oMenu == Nil)
	aBkpCab := aCabeca
	if !(lOnlyBrw)
		nItIni := 2
	endif
	if !(lTemDlg)
		aCoors    := FWGetDialogSize(oMainWnd)
		Define MsDialog oDlg Title 'Leef Dic.Class ' From aCoors[1], aCoors[2] to aCoors[3], aCoors[4] Pixel
	endif
	if !(lTemBrw)
		aCoDlg    := FWGetDialogSize(oDlg)
		// @ 0,0 LISTBOX oBrowse VAR cVar Fields HEADER '' SIZE (aCoDlg[4] * .95) , (aCoDlg[3] * .95)  OF oDlg PIXEL ON DBLCLICK(::Troca(oBrowse:nAt,@aLista,lValTam,@oBrowse,@aSelection), ::aSelection := aSelection , oBrowse:Refresh()) NOSCROLL
		oBrowse:= TCBrowse():New(0,0, ((aCoDlg[3] * .95)),((aCoDlg[4] * .95)),,,,oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
	endif
	If Len(aLista) > 0
		if !(lOnlyBrw)
			if len(aCabeca) < len(aLista[1])
				ASize(aCabeca, (len(aCabeca)+1))
				AIns(aCabeca,1)
				aCabeca[1]:="MARKA"
			endif
		else
			For nXx:= 1 to len(aCabeca)
				cNomCmpTb:=upper(alltrim(aCabeca[nXx]))
				if !empty(GetSx3Cache(cNomCmpTb,"X3_TITULO"))
					aCabeca[nXx]:=GetSx3Cache(cNomCmpTb,"X3_TITULO")
				endif
			Next
		endif
		oBrowse:aHeaders:= aCabeca
		nYZ:=len(aLista[1])
		aCmpLst:={}
		cTXTLst:= "{ || { "
		if !(lOnlyBrw)
			cTXTLst+="IIF(aLista[oBrowse:nAt, 1], oOk, oNo), "
		endif
		for nZY := nItIni to nYZ
			cTXTLst += iif((nZy == nItIni),"",",")
			
			if Valtype(aLista[1,nZY]) == 'N' .and. !("RECNO"$aCabeca[nZy])   
				cTamCmp := alltrim(cValtochar(TamSX3(aEstruc[nZy,1])[1]))
				cTXTLst +=" TRANSFORM( aLista[oBrowse:nAt, "+alltrim(cValtochar(nZY))+"] ,'@E 999,999.99') "
			else
				cTXTLst +=" aLista[oBrowse:nAt, "+alltrim(cValtochar(nZY))+" ] "
			endif
		Next
		cTXTLst += " } }"
		oBrowse:SetArray(aLista)
		oBrowse:bLine := &(cTXTLst)
		oBrowse:bLDblClick := {|| ::Troca(oBrowse:nAt,@aLista,lValTam,@oBrowse,@aSelection), ::aSelection := aSelection , oBrowse:Refresh() }
		if lOnlyBrw
			oBrowse:bHeaderClick := {|oObj,nCol| ::LFHeadOrd(@oBrowse, @aLista, nCol) }
		else
			oBrowse:bHeaderClick := {|oObj,nCol| IIF(lRunDblClick .AND. nCol==1, ::MrkAllInv(@aLista,@oBrowse,@aSelection),::LFHeadOrd(@oBrowse, @aLista, nCol)), ::aSelection := aSelection, lRunDblClick := !lRunDblClick, oBrowse:Refresh()}
		endif
		oBrowse:lHScroll   	:= .F. // NoScroll

		if lTEmMenu
			oBrowse:bRClicked 		:= { |o,x,y|BrwMnu(@oDlg,@oBrowse,@oMenu) }
			oBrowse:SetPopup(BrwMnu(@oDlg,@oBrowse,@oMenu))
		endif
		if !(lTemDlg)
			Activate MsDialog oDlg Center
		endif
	endif
return


Method LFFLDBRW(aLista) class LeefDic
	local  	nZY := 0
	Local  	aCabeca     := {'Check','Campo','Descrição'}
	Private cVar 			:= ''
	Private lRunDblClick 	:= .T.
	Private lValTam		:= .T.  // Flag para emitir aviso quando passar de 1000 registros
	Private lTemMenu      := .F.
	Private lTemDlg       := .F.
	Private aCoors        := {}
	Private oDlgFld        := Nil
	Private oTMultiget1	:= Nil
	Private oBrowse     := Nil
	Private oFWLayer 	:= Nil
	Private oBttFLd1 	:= Nil
	Private oBttFld2 	:= Nil
	PRivate aSelection  := {}
	Private cResponse	:= space(100)
	if len(	::aX3TABSEL ) >0
		aSelection := ::aX3TABSEL
	endif
	aCoors    := FWGetDialogSize(oMainWnd)
	aCoors[1] := (aCoors[1] * 0.60)
	aCoors[2] := (aCoors[2] * 0.60)
	aCoors[3] := (aCoors[3] * 0.60)
	aCoors[4] := (aCoors[4] * 0.60)
	Define MsDialog oDlgFld Title 'Seleção de Campos da Tabela '+ ::cTabMrk From aCoors[1], aCoors[2] to aCoors[3], aCoors[4] Pixel
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlgFld,.T. )
	oFWLayer:addCollumn( "ColEsq", 85, .T. )
	oFWLayer:addCollumn( "ColDir", 15, .T. )
// Cria Painel na Coluna da Direita
	oColDir		:= oFWLayer:getColPanel( "ColDir" )
// Cria Painel na Coluna da Esquerda
	oColEsq		:= oFWLayer:getColPanel( "ColEsq" )

	oBttFLd1 := tButton():New(  02,02,'OK',oColDir,{||oDlgFld:End()},35,11,,,,.T.)
	oTMultiget1 := TMultiGet():New( 16,002,{|u| If(PCount()>0,cResponse:=u,cResponse)},oColDir,40,80,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )

	@ 0,0 LISTBOX oBrowse VAR cVar Fields HEADER '' SIZE 360 ,150 OF oColEsq PIXEL ON DBLCLICK(::TrocaTF(oBrowse:nAt,@aLista,@oBrowse,@aSelection), oBrowse:Refresh()) NOSCROLL
	If Len(aLista) > 0
		if len(aCabeca) < len(aLista[1])
			ASize(aCabeca, (len(aCabeca)+1))
			AIns(aCabeca,1)
			aCabeca[1]:="MARKA"
		endif
		oBrowse:aHeaders:= aCabeca
		nYZ:=len(aLista[1])
		aCmpLst:={}
		cTXTLst:= "{ || { IIF(aLista[oBrowse:nAt, 1], oOk, oNo)"
		for nZY := 2 to nYZ
			cTXTLst += ", aLista[oBrowse:nAt, "+alltrim(cValtochar(nZY))+" ] "
		Next
		cTXTLst += " } }"
		oBrowse:SetArray(aLista)
		oBrowse:bLine := &(cTXTLst)
		oBrowse:bHeaderClick := {|oObj,nCol| IIF(lRunDblClick .AND. nCol == 1,::MrkAllInv(@aLista,@oBrowse,@aSelection) ,::LFHeadOrd(@oBrowse, @aLista, nCol) ) , lRunDblClick := !lRunDblClick, oBrowse:Refresh()}
		Activate MsDialog oDlgFld Center
		::cFiltro := alltrim(cResponse)
		::CKTBMRK()
	endif
return


static Function BrwMnu(oDlg,oBrowse,oMenu)
	Local oTMenuIte1 := TMenuItem():New(oDlg,"TMenuItem 01",,,,{|| Alert("TMenuItem 01") },,,,,,,,,.T.)
	Local oTMenuIte2 := TMenuItem():New(oDlg,"TMenuItem 02",,,,{|| Alert("TMenuItem 02") },,,,,,,,,.T.)
	Local oTMenuIte3 := TMenuItem():New(oDlg,"TMenuItem 03",,,,{|| Alert("TMenuItem 03") },,,,,,,,,.T.)
	oMenu := TMenu():New(0,0,0,0,.T.)
	oMenu:Add(oTMenuIte1)
	oMenu:Add(oTMenuIte2)
	oMenu:Add(oTMenuIte3)
return(oMenu)

// ### FUNÇÕES GENERICAS DA CLASSE 
Method LFHeadOrd(oList, aArray, nColClick) Class LeefDic
	Static nColAnt
	Static lInvOd1:=.F.
	Static lInvOd2:=.F.
	Local nColHead:=len(oList:aHeaders)
	if nColAnt == nil
		nColAnt := 0
	endif
	if (nColClick == 0) .or. (nColClick == 1)
		return
	endif
	if nColHead>2 .and. nColHead<4
		if (nColAnt == nColClick)
			if nColClick == 2
				lInvOd1 := !(lInvOd1)
				lInv:=lInvOd1
			elseif nColClick == 3
				lInvOd2 := !(lInvOd2)
				lInv:=lInvOd2
			endif
		else
			lInv:=.F.
			if nColClick == 2
				lInvOd1 := .F.
			elseif nColClick == 3
				lInvOd2 := .F.
			endif
		endif
		if !(lInv)
			Asort(aArray,,, { |x,y| x[nColClick] < y[nColClick] }) //Ordena o array
		else
			Asort(aArray,,, { |x,y| x[nColClick] > y[nColClick] }) //Ordena o array
		endif
		oList:Refresh()
		nColAnt := nColClick
	endif
Return



Method Troca(nIt, aArray,lValTam,oBrowse,aSelection) Class LeefDic
	Local lTemFld	:= .F.
	Local nPos 		:= 0
	Local cField 	:= alltrim(upper(aArray[nIt, 2]))
	default lValTam  := .T.
	aArray[nIt, 1]:= !aArray[nIt, 1]
	lTemFld:= (( nPos := ascan( aSelection,{|X| X == cField })) > 0)
	if !(aArray[nIt, 1])
		if lTemFld
			aDEL(aSelection,nPos)
			aSize(aSelection,(len(aSelection)-1))
		endif
	else
		if !(lTemFld) .and. !(Empty(cField))
			aadd(aSelection,cField)
		endif
	endif
	oBrowse:Refresh()
	oBrowse:GoPosition(nIt)
Return(aArray)


/*/{Protheus.doc} TrocaTF
Executa a a Marca(check) ou descmarca de campos da Tabela
@type function
@version 1.0
@author Daniel Assis
@since 6/22/2024
@param nIt, numeric, Posicao da Linha 
@param aArray, array, Array da Lista de Campos (3 posico~es, 1-Logica(marca/desmarca) 2-Campo 3-Descricap do campo 
@param oBrowse, object, Objeto Grid  passado por referencia 
@param aSelection, array, Array dos campos selecionados
@return variant, retorna Array da lista passada por referência, marcado/desmarcado item
/*/
Method TrocaTF(nIt, aArray,oBrowse,aSelection) class LeefDic
	Local cField := alltrim(upper(aArray[nIt, 2]))
	Default lTot := .F.
	if cField $ ::cFldsObr
		aArray[nIt, 1] := .T.
	else
		aArray[nIt, 1]:= !aArray[nIt, 1]
	endif
	::UptSel(@aArray,@aSelection)
	oBrowse:Refresh()
	oBrowse:GoPosition(nIt)
Return Self


Method MrkAllInv(aArray,oBrowse,aSelection) class LeefDic
	Default aSelection := {}
	aEval(aArray,{|X| if((upper(alltrim(X[2])))$::cFldsObr,X[1]:=.T.,X[1]:=!X[1])})
	::UptSel(@aArray,@aSelection)
	oBrowse:Refresh()
Return(aArray)

Method ClrAll(aArray,oBrowse,aSelection) class LeefDic
	aEval(aArray,{|X| if((upper(alltrim(X[2])))$::cFldsObr,X[1]:=.T.,X[1]:=.F.)})
	::UptSel(@aArray,@aSelection)
	oBrowse:Refresh()
Return(aArray)

Method UptSel(aArray,aSelection) class LeefDic
	aSelection:={}
	aEval(aArray, {|X| iif(X[1],aadd(aSelection,alltrim(upper(X[2]))),Nil)})
	::aX3TABSEL := aSelection
REturn Self



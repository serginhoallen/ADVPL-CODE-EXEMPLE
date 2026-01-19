#include "totvs.ch"
#include "Protheus.ch"




Class eCoreQrGCT
	Data cBsTabela
	Data cBsCampo
	Data cBsFiltro
	DATA cBsRecOn

	Data aCstTabela
	Data aCstCampo
	Data aCstFiltro

	Data aHeader
	Data aCampos
	Data lRecnoOn
	Data cQuery

	Data cMsgErro
	Data cSepTC
	Data lTudoOk
	Data cDBNOLOCK
	Data lDbMSSQL

	Method New() CONSTRUCTOR
	Method Reset()
	Method TabBase()
	Method CmpBase()
	Method FltBase()
	Method AtvBase()
	Method GeraSQL()
End Class

Method New() Class eCoreQrGCT
	::reset()
Return Self

Method Reset() Class eCoreQrGCT
	::cBsTabela := ''
	::cBsCampo  := ''
	::cBsFiltro := ''
	::cBsRecOn  := ''
	::cMsgErro  := ''
	::aCstTabela:= {}
	::aCstCampo := {}
	::aCstFiltro:= {}
	::aHeader   := {}
	::aCampos   := {}
	::cQuery    := " SELECT "
	::lRecnoOn	:= .T.
	::lTudoOk   := .T.
	::cSepTC    :=  " , "
	::lDbMSSQL := (TcGetDB() <> "ORACLE" .and. TcGetDB() <> "POSTGRES")
	::cDBNOLOCK  := iif(::lDbMSSQL," WITH (NOLOCK) ","")
Return Self

Method TabBase() Class eCoreQrGCT
	::cBsTabela :=  " FROM "
	::cBsTabela += RetSqlName("CN9") +" CN9 "
	::cBsTabela += ::cSepTC +  RetSqlName("CN1") +" CN1"+::cDBNOLOCK
	::cBsTabela += ::cSepTC +  RetSqlName("CNC") +" CNC"+::cDBNOLOCK
	::cBsTabela += ::cSepTC +  RetSqlName("CNB") +" CNB"+::cDBNOLOCK
Return Self

Method CmpBase(cCmpsSql) Class eCoreQrGCT
	Default cCmpsSql := ''
	if Empty(cCmpSql)
		::cBsCampo := "CN9.CN9_FILIAL"
		::cBsCampo +=::cSepTC + "CN9.CN9_NUMERO"
		::cBsCampo +=::cSepTC + "CN9.CN9_REVISA"
		::cBsCampo +=::cSepTC + "CN9.CN9_ACNID"
		::cBsCampo +=::cSepTC + "CN9.CN9_LIMITE"
		::cBsCampo +=::cSepTC + "CN9.CN9_TPCTO"
		::cBsCampo +=::cSepTC + "CN1.CN1_MEDTP"
		::cBsCampo +=::cSepTC + "CN1.CN1_DESCRI"
		::cBsCampo +=::cSepTC + "CNC_LOJACL"
		::cBsCampo +=::cSepTC + "CNB.CNB_ITEM"
		::cBsCampo +=::cSepTC + "CNB.CNB_PRODUT"
		::cBsCampo +=::cSepTC + "CNB_LIMITE"
		::cBsCampo +=::cSepTC + "CN9_DTINIT"
		::cBsCampo +=::cSepTC + "CN9_DTFIM"
	else
		::cBsCampo:= cCmpsSql
	endif
Return Self

Method FltBase(cWhereFlt) Class eCoreQrGCT
	default cWhereFlt := ''
	if Empty(cWhereFlt)
		::cBsFiltro := "	WHERE"
		::cBsFiltro	+= "	CN9.CN9_SITUAC             = '05'"
		::cBsFiltro	+= "	AND CN1.CN1_FILIAL		   = '" + xFilial("CN1") + "'"
		::cBsFiltro	+= "	AND CN1.CN1_CODIGO         = CN9.CN9_TPCTO "
		::cBsFiltro	+= "	AND CNC.CNC_FILIAL         = '" + xFilial("CNC") + "'"
		::cBsFiltro	+= "	AND CNC.CNC_NUMERO         = CN9.CN9_NUMERO"
		::cBsFiltro	+= "	AND CNC.CNC_REVISA         = CN9.CN9_REVISA"
		::cBsFiltro	+= "	AND CNB.CNB_FILIAL         = '" + xFilial("CNB") + "'"
		::cBsFiltro	+= "	AND CNB.CNB_CONTRA         = CN9.CN9_NUMERO"
		::cBsFiltro	+= "	AND CNB.CNB_REVISA         = CN9.CN9_REVISA"
	else
		::cBsFiltro := cWhereFlt
	endif
Return Self

Method AtvBase(cTabAtv) Class eCoreQrGCT
	Default cTabAtv := ''
	if Empty(cTabAtv)
		::cBsRecOn		:= "	AND CNC.D_E_L_E_T_        <> '*'"
		::cBsRecOn		+= "	AND CN9.D_E_L_E_T_        <> '*'"
		::cBsRecOn		+= "	AND CNB.D_E_L_E_T_        <> '*'"
		::cBsRecOn		+= "	AND CN1.D_E_L_E_T_        <> '*'"
	else
		::cBsRecOn	 := cTabAtv
	endif

Return Self

Method GeraSQL() Class eCoreQrGCT
	Local lTabExt := (Len(::aCstTabela) > 0)
	Local cTabExt := ''
	Local lCmpExt := (Len(::aCstCampo ) > 0)
	Local cCmpExt := ''
	Local lFltExt := (Len(::aCstFiltro) > 0)
	Local cFltExt := ''
	Local lTabCmp :=(lTabExt .and. lCmpExt )
	Local lSegue := .T.
	::cQuery    := " SELECT "
	::cMsgErro  := ''
	::CmpBase()
	::TabBase()
	::FltBase()
	::AtvBase()
	if lTabCmp
		::vldTb2Cp()
	endif
	if !(Empty(::cMsgErro))
		MSGALERT( ::cMsgErro, "Error" )
		lSegue := .F.
	endif
	if lSegue
		::cQuery    += ::cBsCampo
		::cQuery    += ::cBsTabela
		::cQuery    += ::cBsFiltro
		if ::lRecnoOn
			::cQuery    += ::cBsRecOn
		endif
	endif
endif
Return Self

Method vldTb2Cp() Class eCoreQrGCT
	Local aCmpVld := ::aCstCampo
	Local aTabVld := ::aCstTabela
	local nLoop:= 1
	local lConOK:= .T.
	local lTCmMiss:= .F.
	Local bBlock := {|| }
	bBlock := {| x | cAliCmp :=left(x,3), iif(( ASCAN(aTabVld, {|Y| Y[1] == cAliCmp} ) == 0 ),lTCmMiss:= .T., lConOK:= .T.), iif(lTCmMiss,::cMsgErro += X[1] + ',',lConOK:= .T.)}
	AEval( aCmpVld, bBlock )
	if lTCmMiss
		lConOK:= .F.
		::cMsgErro := 'Problemas Validação da Adição de Campos X Tabelas'+ CRLF + ;
			'Tabela de Campo não encontrada na Arrqy deTabelas(alias)'+ CRLF + ;
			::cMsgErro
	endif
	if lConOK
		cTxtTmp := ''
		bBlock := {| x | cTxtTmp +=  ::cSepTC + alltrim(x[1]) }
		AEval( aCmpVld, bBlock )
		::cBsCampo += cTxtTmp
		cTxtTmp := ''
		bBlock := {| x | cTxtTmp +=  ::cSepTC +  RetSqlName(alltrim(x[1])) +" " + alltrim(x[1]) + ::cDBNOLOCK }
		AEval( aTabVld, bBlock )
		::cBsTabela += cTxtTmp
	endif
Return Self

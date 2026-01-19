#Include "Protheus.ch"

User Function VEDL121()

Local oReport
Local oSection
Local nX := 0
Local cPicture := "@E 999,999,999.99"

Private cPergt   := "VEDX121L"

C2SX1()
Pergunte(cPergt, .F.)
/*If !Pergunte(cPergt)
        Return
else
	_PedDe	:= mv_par01
	_PedAte	:= mv_par02
EndIf*/

oReport := TReport():New('VEDX121L',"Relatorio de Separacao",cPergt, {|oReport| C2IMPRES(oReport)},"Relatorio de Separacao")
//oReport:SetLandsCape()
oSection:= TRSection():New(oReport)

//oReport:SetLineHeight(100)
oReport:HideParamPage()

//oReport:nfontbody:=8

TRCELL():New(oSection, "Z06_PEDIDO"	,,"Pedido",,10)
TRCELL():New(oSection, "C6_ITEM"	,,"IT",,TamSx3("C6_ITEM")[1])
TRCELL():New(oSection, "Z06_CAIXA"	,,"CX",,TamSx3("Z06_CAIXA")[1])
TRCELL():New(oSection, "Z06_PRODUT"	,,,,TamSx3("Z06_PRODUT")[1])
TRCELL():New(oSection, "Z06_DESC"	,,,,TamSx3("Z06_DESC")[1])
TRCELL():New(oSection, "Z06_QTLIB"	,,"Qtde Lib.",,TamSx3("Z06_QTLIB")[1]) 
TRCELL():New(oSection, "Z06_QTPED"	,,"Qtde Pedido.",,TamSx3("Z06_QTPED")[1])
TRCELL():New(oSection, "EAN"		,,"Cod.Usado",,10)
TRCELL():New(oSection, "Z06_USERNM"	,,"Usuario",,TamSx3("Z06_USERNM")[1])
TRCELL():New(oSection, "Z06_DITEM"	,,"Data",,15)
TRCELL():New(oSection, "Z06_DITEMF"	,,"Hora",,15)

oReport:PrintDialog()

Return

Static Function C2IMPRES(oReport)

Local cAliasQRY := GetNextAlias()

MakeSqlExpr(oReport:uParam)

oReport:Section(1):BeginQuery()

_cWhere := "%"
_cWhere += "Z06.D_E_L_E_T_ = '' AND Z06_FILIAL = '"+xFilial('Z06')+"' "
_cWhere += "AND CONVERT(VARCHAR(15),CONVERT(DATETIME, Z06_DITEM, 112), 112) BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
_cWhere += "AND Z06_PEDIDO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
if !empty(mv_par05)
	_cWhere += "AND Z06_USERNM = '"+mv_par05+"' "
endif
_cWhere += "%"  

BeginSql Alias cAliasQRY

	SELECT Z06_PEDIDO, C6_ITEM, Z06_CAIXA, Z06_PRODUT, Z06_DESC, Z06_QTLIB,Z06_QTPED, 
	(CASE WHEN Z06_EAN = 'O' THEN 'EAN13' ELSE 'EAN14' END) EAN, Z06_USERNM,
	CONVERT(VARCHAR(15),CONVERT(DATETIME, Z06_DITEM, 103), 103) Z06_DITEM,
  //	CONVERT(VARCHAR(15),CONVERT(DATETIME, Z06_DITEMF, 103), 103) Z06_DITEMF	    
    SUBSTRING(Z06_DTITF,12,9) AS Z06_DITEMF
	FROM %Table:Z06% Z06
	INNER JOIN %Table:SC6% C6 ON C6.%NotDel% 
	AND C6_FILIAL = %xFilial:SC6%
	AND C6_NUM = Z06_PEDIDO 
	AND C6_PRODUTO = Z06_PRODUT
	WHERE %Exp:_cWhere%

	ORDER BY Z06_PEDIDO, C6_ITEM, Z06_PRODUT
	
EndSql
//oReport:Section(1):bOnPrintLine := {|| oReport:ThinLine()}
oReport:Section(1):EndQuery()
oReport:Section(1):Print()

Return

Static Function C2SX1()

PutSx1(cPergt,"01","Dt.Separacao De"   	,"","","MV_CH1","D",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"02","Dt.Separacao Ate"	,"","","MV_CH2","D",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"03","Pedido De"		   	,"","","MV_CH3","C",06,0,0,"G","","SC5"	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"04","Pedido Ate"			,"","","MV_CH4","C",06,0,0,"G","","SC5"	,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"05","Usuario"		   	,"","","MV_CH5","C",30,0,0,"G","",""	,"","","MV_PAR05","","","","","","","","","","","","","","","","",{""},{""},{""})

Return

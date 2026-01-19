#Include "Protheus.ch"

User Function VEDX122R( _pedido )

Local oReport
Local oSection
Local nX := 0
Local cPicture := "@E 999,999,999.99"

Private cPergt   := "VEDX122R"

if _pedido == NIL
	C2SX1()

	If !Pergunte(cPergt)
        Return
	else
		_PedDe	:= mv_par01
		_PedAte	:= mv_par02
	EndIf
	
else

	IF EMPTY(_pedido)
		MsgStop("Um pedido de venda precisa ser informado!")
		Return .f.
	EndIf

	_PedDe	:= _pedido
	_PedAte	:= _pedido
endif

oReport := TReport():New('VEDX122R',"Expedição - Diferença de Estoque",, {|oReport| C2IMPRES(oReport, _pedDe, _pedAte)},"Expedição - Diferença de Estoque")
//oReport:SetLandsCape()
oSection:= TRSection():New(oReport)

//oReport:SetLineHeight(100)
oReport:HideParamPage()

//oReport:nfontbody:=8

//TRCELL():New(oSection, "C6_ITEM"	,,"Nr.Aviso",,TamSx3("DB1_NRAVRC")[1])
TRCELL():New(oSection, "C6_ITEM"	,,"IT",,TamSx3("C6_ITEM")[1])
TRCELL():New(oSection, "C6_NUM"		,,"Pedido",,10)
TRCELL():New(oSection, "C6_PRODUTO"	,,,,TamSx3("C6_PRODUTO")[1]+10)
TRCELL():New(oSection, "B1_DESC"	,,,,TamSx3("B1_DESC")[1])
TRCELL():New(oSection, "C6_UM"		,,"UM",,TamSx3("C6_UM")[1])
TRCELL():New(oSection, "C6_QTDVEN"	,,"Qtde",,TamSx3("C6_QTDVEN")[1])
TRCELL():New(oSection, "B2_QATU"	,,"Saldo",,TamSx3("B2_QATU")[1])
TRCELL():New(oSection, "XX_DISP"	,,"Disponivel",,TamSx3("B2_QATU")[1])
TRCELL():New(oSection, "B2_QPEDVEN"	,,"Tot.Pedido",,TamSx3("B2_QPEDVEN")[1])
TRCELL():New(oSection, "B1_LOCFIS"	,,"Localizacao",,TamSx3("B1_LOCFIS")[1])

oReport:PrintDialog()

Return

Static Function C2IMPRES(oReport, _pedDe, _pedAte)

Local cAliasQRY := GetNextAlias()
Local _cLocal	:= '01'

MakeSqlExpr(oReport:uParam)

oReport:Section(1):BeginQuery()

BeginSql Alias cAliasQRY
	
	Select C6_ITEM, C6_NUM, C6_PRODUTO, B1_DESC, C6_UM, C6_QTDVEN, B2_QATU, ( B2_QATU - B2_RESERVA ) XX_DISP, B2_QPEDVEN, B1_LOCFIS
	
	From %Table:SC6% SC6, %Table:SB2% SB2, %Table:SB1% SB1, %Table:SC2% SC2
	
	Where
	SC6.%NotDel% And C6_FILIAL = %xFilial:SC6%
	AND SB2.%NotDel% And B2_FILIAL = %xFilial:SB2%
	AND SB1.%NotDel% And B1_FILIAL = %xFilial:SB1% 
    AND SC2.%NotDel% And C2_FILIAL = %xFilial:SC2%
	AND B2_LOCAL = %Exp:_cLocal%
	AND C6_PRODUTO = B2_COD
	AND C6_PRODUTO = B1_COD  
	AND B1_COD = C2_PRODUTO
	AND ( B2_QATU -(B2_RESERVA+B2_QPEDVEN))  < '0'
	//AND ( B2_QATU - B2_RESERVA ) < C6_QTDVEN
    AND C6_NOTA = ''
   	AND C2_DATRF <> ' '
	AND B1_TIPO <> 'ME'
	AND C2_SIT <> 'U' 
    AND C6_NUM BETWEEN (%Exp:_pedDe%) AND (%Exp:_pedAte%)  
    
	GROUP BY C6_ITEM, C6_NUM, C6_PRODUTO, B1_DESC, C6_UM, C6_QTDVEN, B2_QATU, B2_QPEDVEN, B1_LOCFIS,B2_RESERVA
	Order By C6_NUM, B1_LOCFIS, C6_PRODUTO

EndSql
oReport:Section(1):bOnPrintLine := {|| oReport:ThinLine()}
oReport:Section(1):EndQuery()
oReport:Section(1):Print()

Return

Static Function C2SX1()

PutSx1(cPergt,"01","Pedido De"		   	,"","","MV_CH1","C",06,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"02","Pedido Ate"			,"","","MV_CH2","C",06,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})

Return

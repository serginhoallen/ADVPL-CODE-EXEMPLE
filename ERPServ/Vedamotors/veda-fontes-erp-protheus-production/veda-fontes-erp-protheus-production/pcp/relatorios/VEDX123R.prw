#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX123R  บAutor  ณMicrosiga           บ Data ณ  05/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VEDX123R( _pedido )
*********************************
Local oReport
Local oSection
Local nX := 0
Local cPicture 	:= "@E 999,999,999.99"
Local _pedIN	:=""

Private cPergt   := "VEDX123R"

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

If mv_par03==1

	dbSelectArea("SC5")
	//dbSetOrder(2)
	cFiltro:="C5_NUM>= '"+mv_par01+"' .and. C5_NUM<= '"+mv_par02+"' .and. !Empty(C5_LIBEROK).And.Empty(C5_NOTA).And. Empty(C5_BLQ)   "
	Set Filter To &cFiltro
	
	Private cMarca   	:= 	GetMark()
    aCampos:={}
    
	AADD(aCampos,{ "C5_OK"		 	,, ""		, ""})
	AADD(aCampos,{ "C5_NUM" 		,, "Pedido"	, ""})
	AADD(aCampos,{ "C5_CLIENTE" 	,, "Cliente", ""})
	AADD(aCampos,{ "C5_LOJACLI"		,, "Loja"	, ""})
	AADD(aCampos,{ "C5_EMISSAO"		,, "Emissao", ""})
		
	oMainWnd:ReadClientCoords()
	oDlg := MSDialog():New(oMainWnd:nTop+125,oMainWnd:nLeft+5,oMainWnd:nBottom-60,oMainWnd:nRight-10,"Sele็ใo de Pedidos para Impressใo",,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.
	
	oPnlCli := TPanel():New(1,1,,oDlg,,.T.,.F.,,,1,40,,)
	oPnlCli:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlBot := TPanel():New(1,1,,oDlg,,.T.,.F.,,,1,30,,)
	oPnlBot:Align := CONTROL_ALIGN_BOTTOM
	
  	oBrow := MsSelect():New("SC5","C5_OK","",aCampos,.F.,@cMarca,{60,5,5,400},,,oPnlCli)
    oBrow:oBrowse:Align      := CONTROL_ALIGN_ALLCLIENT
	
	TButton():New(05,005,"Sair"		,oPnlBot,{|| lContinua:=.f., oDlg:End()},30,17,,,,.T.)
	TButton():New(05,040,"Confirma" ,oPnlBot,{|| lContinua:=.t., oDlg:End()},50,17,,,,.T.)
	
	Activate MSDialog oDlg Centered

	If !lContinua
	   	Return
	Else
		SC5->(DBGotop())  /// Neste momento a tabela SZL estแ filtrada apenas com  o pedido que estแ sendo separado na tela
		While SC5->(!Eof())
			If SC5->C5_OK==cMarca /// Marcado para dele็ใo
				_pedIN+="','"+SC5->C5_NUM
			Endif
			SC5->(DBSKip())
		End
	Endif
    SC5->(DBClearFilter())
Endif

oReport := TReport():New('VEDX121R',"Expedi็ใo - Diferen็a de Estoque",, {|oReport| C2IMPRES(oReport, _pedDe, _pedAte,_pedIN)},"Expedi็ใo - Diferen็a de Estoque")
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121R  บAutor  ณMicrosiga           บ Data ณ  05/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function C2IMPRES(oReport, _pedDe, _pedAte,_pedIN)
*********************************************************
Local cAliasQRY := GetNextAlias()
Local _cLocal	:= '01'

MakeSqlExpr(oReport:uParam)

oReport:Section(1):BeginQuery()

If mv_par03==1
	BeginSql Alias cAliasQRY
		
		Select DISTINCT C6_ITEM, C6_NUM, C6_PRODUTO, B1_DESC, C6_UM, C6_QTDVEN, B2_QATU, ( B2_QATU - B2_RESERVA ) XX_DISP, B2_QPEDVEN, B1_LOCFIS
		
		From %Table:SC6% SC6   
		
    	INNER JOIN %Table:SC5% SC5 ON C5_FILIAL = %xFilial:SC5% AND C5_NUM=C6_NUM  AND 	C5_OK=(%Exp:cMarca%)  AND SC5.%NotDel%  
		INNER JOIN %Table:SB2% SB2 ON B2_FILIAL = %xFilial:SB2% AND C6_PRODUTO = B2_COD AND B2_LOCAL = %Exp:_cLocal%  AND SB2.%NotDel%  
		INNER JOIN %Table:SB1% SB1 ON B1_FILIAL = %xFilial:SB1% AND B1_COD = C6_PRODUTO AND SB1.%NotDel% 
		Where
		C6_FILIAL = %xFilial:SC6%
		AND ( B2_QATU -(B2_RESERVA+B2_QPEDVEN))  < '0'
	    AND C6_NOTA = ''                                  '
	    AND C6_NUM IN (%Exp:_pedIN%)
		AND C6_NOTA = ''
    	AND B1_TIPO <>'ME'
	  	AND ((EXISTS (SELECT C2_PRODUTO FROM  %Table:SC2% SC2 WHERE C2_FILIAL= %xFilial:SC2% AND C2_PRODUTO=C6_PRODUTO AND SC2.D_E_L_E_T_= ' ' AND C2_DATRF=' ' AND C2_SIT<>'U')) 
			OR (	NOT EXISTS (SELECT C2_PRODUTO FROM   %Table:SC2% SC2 WHERE C2_FILIAL= %xFilial:SC2% AND C2_PRODUTO=C6_PRODUTO AND SC2.D_E_L_E_T_= ' ' AND C2_DATRF=' ' )) )
	    Order By C6_NUM, B1_LOCFIS, C6_PRODUTO 
		
	EndSql        
Else

	BeginSql Alias cAliasQRY
		
		Select C6_ITEM, C6_NUM, C6_PRODUTO, B1_DESC, C6_UM, C6_QTDVEN, B2_QATU, ( B2_QATU - B2_RESERVA ) XX_DISP, B2_QPEDVEN, B1_LOCFIS
		
		From %Table:SC6% SC6   
		
    	INNER JOIN %Table:SC5% SC5 ON C5_FILIAL = %xFilial:SC5% AND C5_NUM=C6_NUM  AND 	C5_OK=(%Exp:cMarca%)  AND SC5.%NotDel%  
		INNER JOIN %Table:SB2% SB2 ON B2_FILIAL = %xFilial:SB2% AND C6_PRODUTO = B2_COD AND B2_LOCAL = %Exp:_cLocal%  AND SB2.%NotDel%  
		INNER JOIN %Table:SB1% SB1 ON B1_FILIAL = %xFilial:SB1% AND B1_COD = C6_PRODUTO AND SB1.%NotDel% 
		LEFT JOIN %Table:SC2% SC2 ON C2_FILIAL=%xFilial:SC2% AND C2_PRODUTO=C6_PRODUTO AND  SC2.%NotDel% 

		Where
		C6_FILIAL = %xFilial:SC6%
		AND ( B2_QATU -(B2_RESERVA+B2_QPEDVEN))  < '0'
	    AND C6_NOTA = ''
	    AND C6_NUM BETWEEN (%Exp:_pedDe%) AND (%Exp:_pedAte%)    
		AND C6_NOTA = ''
     	AND C2_DATRF = ' '
    	AND B1_TIPO <>'ME'
     	AND C2_SIT <>'U'
     	
     	GROUP BY C6_ITEM, C6_NUM, C6_PRODUTO, B1_DESC, C6_UM, C6_QTDVEN, B2_QATU, B2_QPEDVEN, B1_LOCFIS, B2_RESERVA
		
	    Order By C6_NUM, B1_LOCFIS, C6_PRODUTO 
		
	EndSql        

Endif
oReport:Section(1):bOnPrintLine := {|| oReport:ThinLine()}
oReport:Section(1):EndQuery()
oReport:Section(1):Print()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121R  บAutor  ณMicrosiga           บ Data ณ  05/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function C2SX1()
***********************
PutSx1(cPergt,"01","Pedido De"		   	,"","","MV_CH1","C",06,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"02","Pedido Ate"			,"","","MV_CH2","C",06,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"03","Seleciona Pedidos"  ,"","","MV_CH3","N",01,0,1,"C","",""    ,"","","MV_PAR03","Sim","","","","Nao","","","","","","","","","","","",{""},{""},{""})

Return

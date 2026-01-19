#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#Include "protheus.ch"
#Include "FWPrintSetup.ch"

#DEFINE IMP_SPOOL 2
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330     บAutor  ณWillian Wamser    บ Data ณ  27/03/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de impressใo de DANFe na expedicao	                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED330()
********************
	
	Local cPerg			:= "VED330"
	Local aHeader   	:= {}
	Local aCols 		:= {}
	
	Private oDlg
	Private oMark
	Private oQtdPed
	Private oPed
	Private oProd
	Private nBLqCred	:= 1
	Private cIndex 		:= CriaTrab(NIl,.f.)
	Private aCores		:= {}
	Private aAlts		:= {}
	Private aSaldos170	:= {}


	dbSelectArea("Z13")
	
	fAjusSX1(cPerg)

	If Pergunte(cPerg,.T.)
		
		oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Manuten็ใo de Metas"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.
		
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlTop := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
		oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlInf := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,20,20,,)
		
		oPnlInf:Align := CONTROL_ALIGN_BOTTOM
		
		aHeader := fHeader()
		MsgRun("Aguarde, selecionando metas...",, {|| aCols:=VED330Stru(1/*,mv_par01*/)})
		
		oMark :=MsNewGetDados():New(20,1,1,1,GD_UPDATE,,"AllwaysTrue","AllwaysTrue",{'Z13_QTD','Z13_VALOR'},,999999,,,,oPnlTop,aHeader,aCols)
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
				
		oBotAtual := TButton():New(001,5,"&Atualizar"	,oPnlInf,{||MsgRun("Aguarde, atualizando registros da grade...",,{||VED330Stru(2/*,mv_par01*/)} )} ,55,15,,,,.T.)
		oBotAnali := TButton():New(001,65,"&Atualiza Parametros"	,oPnlInf,{|| MsgRun("Aguarde, selecionando metas...",,{||VED330Stru(3/*,mv_par01*/)} )}	,55,15,,,,.T.)
		oBotInclui  := TButton():New(001,125,"&Incluir Meta Anual"	,oPnlInf,{|| MsgRun("Aguarde, chamando fun็ใo..",,{||fIncluiMet()})},55,15,,,,.T.)
		oBotSAlt  := TButton():New(001,185,"&Salvar Altera็๕es"	,oPnlInf,{|| MsgRun("Aguarde, Salvando a altera็ใo dos dados..",,{||fAlteraMet()})}	,55,15,,,,.T.)
		//oBotPesq  := TButton():New(001,185,"&Pesquisar Pedido"	,oPnlInf,{|| MsgRun("Aguarde, pesquisando metas...",,{||VD330Pesq()} )}	,55,15,,,,.T.)

		Activate msDialog oDlg Centered On Init fRefresh()
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330    บAutor  ณWillian Wamser    บ Data ณ  01/04/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para altera a quantidade e valor da meta.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                	                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAlteraMet()

	fAlteraZ13()
	VED330Stru(2/*,mv_par01*/)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330    บAutor  ณWillian Wamser    บ Data ณ  01/04/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Inluir meta anual do fonte VED329               บฑฑ
ฑฑบ          ณe atualizar a grade                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                	                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fIncluiMet()

	U_VED329()
	VED330Stru(2/*,mv_par01*/)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330    บAutor  ณWillian Wamser    บ Data ณ  01/04/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefresh da Dialog                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fRefresh()
**************************
	
	Local bOk			:= {|| .T. }
	Local bCancel   	:= {|| oDlg:End() }
	Local aButtons		:= {}

	//aAdd(aButtons,{ "LEGENDA", {||  U_VD315LEG() }  , "Legenda","Legenda" })

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMark:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330     บAutor  ณWillian Wamser    บ Data ณ  01/04/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os pedidos aptos a serem impressos.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED330Stru(nOpca/*,cAno*/)
*********************************
	
	Local aItens 	:= {}
	Local cQryZ13 :=""

	dbSelectArea("Z13")

	If nOpca<>1   /// Refresh da tela
		If nOpca==3
			Pergunte("VED330",.T.)
		
		Else
			Pergunte("VED330",.F.)
		EndIf
		oMark:aCols:={}
	Endif

	cQryZ13 += " SELECT "
	cQryZ13 += " 		Z13_ANO, "
	cQryZ13 += " 		Z13_NMES, "
	cQryZ13 += "	 	Z13_CGRUPO, "
	cQryZ13 += "	 	Z13_DGRUPO, "
	cQryZ13 += " 		Z13_DMERCA, "
	cQryZ13 += " 		Z13_UF, "
	cQryZ13 += " 		Z13_NSUPER, "
	cQryZ13 += " 		Z13_QTD, "
	cQryZ13 += " 		Z13_VALOR, "
	cQryZ13 += " 		R_E_C_N_O_ ID "
	cQryZ13 += " FROM "
	cQryZ13 += " 		"+RetSqlName("Z13")+" "
	cQryZ13 += " WHERE "
	cQryZ13 += " 		D_E_L_E_T_<>'*' "
	cQryZ13 += " 		AND "

	cQryZ13 += " 		Z13_ANO = '"+mv_par01+"' "
	cQryZ13 += " 		AND "
	
	If(mv_par02=" ".AND. mv_par03="ZZ")
		cQryZ13 += " 		Z13_CMES BETWEEN '"+alltrim(mv_par02)+"'  AND '"+alltrim(mv_par03)+"' "
	Else
		cQryZ13 += " 		cast (Z13_CMES as int) BETWEEN cast('"+alltrim(mv_par02)+"' as int) AND cast('"+alltrim(mv_par03)+"' as int) "
	EndIf

	cQryZ13 += " 		AND "
	cQryZ13 += " 		Z13_CGRUPO BETWEEN '"+mv_par04+"' AND '"+mv_par05+"' "
	cQryZ13 += " 		AND "
	cQryZ13 += " 		Z13_UF BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	cQryZ13 += " 		AND "
	cQryZ13 += " 		Z13_CSUPER BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
	cQryZ13 += " 		AND "
	cQryZ13 += " 		Z13_CMERCA BETWEEN '"+mv_par10+"' AND '"+mv_par11+"' "

	cQryZ13 += " 		AND "
	cQryZ13 += " 		Z13_FILIAL = '"+xFilial("Z13")+"' "
	cQryZ13 += " ORDER BY "
	cQryZ13 += "		cast(Z13_ANO as int),cast(Z13_CMES as int),Z13_CGRUPO,Z13_UF "

	If Select("QRYZ13") <> 0
		QRYZ13->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQryZ13),"QRYZ13",.T.,.F.)

	While QRYZ13->(!Eof())

		aadd(aItens,{;
		QRYZ13->Z13_ANO,;
		QRYZ13->Z13_NMES,;
		QRYZ13->Z13_CGRUPO,;
		QRYZ13->Z13_DGRUPO,;
		QRYZ13->Z13_DMERCA,;
		QRYZ13->Z13_UF,;
		QRYZ13->Z13_NSUPER,;
		QRYZ13->Z13_QTD,;
		QRYZ13->Z13_VALOR,;
		QRYZ13->ID,;
		.f.,;
		.f.})
		
		
		QRYZ13->(Dbskip())
	End

	If nOpca<>1
		oMark:aCols:=aItens
		oMark:oBrowse:Refresh()
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330     บAutor  ณWillian Wamser    บ Data ณ  01/04/20  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader()
*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

	SX3->(dbSeek("Z13_ANO"))
	Aadd(aHdr,{"Ano", SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("Z13_NMES"))
	Aadd(aHdr,{"M๊s" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("Z13_CGRUPO"))
	Aadd(aHdr,{"Grupo" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	SX3->(dbSeek("Z13_DGRUPO"))
	Aadd(aHdr,{"Desc. Grupo" , SX3->X3_CAMPO , SX3->X3_PICTURE ,  SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("Z13_DMERCA"))
	Aadd(aHdr,{"Mercado" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("Z13_UF"))
	Aadd(aHdr,{"UF" , SX3->X3_CAMPO , SX3->X3_PICTURE , 3 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("Z13_NSUPER"))
	Aadd(aHdr,{"Supervisor" , SX3->X3_CAMPO , SX3->X3_PICTURE , 30 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("Z13_QTD"))
	Aadd(aHdr,{"Qtde." , SX3->X3_CAMPO , SX3->X3_PICTURE ,  SX3->X3_TAMANHO , SX3->X3_DECIMAL,"U_VD330ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("Z13_VALOR"))
	Aadd(aHdr,{"Valor" , SX3->X3_CAMPO , SX3->X3_PICTURE ,  SX3->X3_TAMANHO , SX3->X3_DECIMAL,"U_VD330ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	Aadd(aHdr,{Trim("ID") , "ID" ,"", 6 , 0,".F.","","C","","V","","","","V"})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330     บAutor  ณWillian Wamser    บ Data ณ  31/03/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para salvar alteracao da quantidade e valor         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAlteraZ13()
	Local aColsReg := oMark:aCols
	Local nLinha := 1
	
	DbSelectArea('Z13')
	
	while(nLinha<= len(aColsReg))
	
		if(aColsReg[nLinha][11])
			Z13->(DbGoTo(aColsReg[nLinha][10]))

			RecLock('Z13', .F.)
					Z13->Z13_QTD := aColsReg[nLinha][8]
					Z13->Z13_VALOR := aColsReg[nLinha][9]
					Z13->Z13_DTALTE:=Date()
					Z13->Z13_HRALTE:=TIME()
					Z13->Z13_NUSUAL:=UsrRetName(RetCodUsr())
			Z13->(MsUnlock())

		EndIf
		nLinha:=nLinha+1
	EndDo

	Aviso("Altera็ใo","Altera็๕es realizadas com sucesso!",{"Ok"})
Return
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330     บAutor  ณWillian Wamser    บ Data ณ  06/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para marcar registro como alterado na valida็ใo do  บฑฑ
ฑฑบ          ณ aHeader.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD330ALT()
	
	oMark:aCols[oMark:nAt][11]:=.T.

Return .T.

Static Function fAjusSX1(cPerg)
********************************
	Local aArea := GetArea()                                                                         

	U_XPutSx1(cPerg,"01","Ano de Cแlculo","","","mv_ch1","C",04,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o ano que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"02","M๊s Inicial de Cแlculo","","","mv_ch2","C",02,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o m๊s inicial que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"03","M๊s Final de Cแlculo","","","mv_ch3","C",02,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o m๊s final que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"04","Grupo de Produto Inicial","","","mv_ch4","C",06,0,1,"G","","SZV","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o grupo inicial que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"05","Grupo de Produto Final","","","mv_ch5","C",06,0,1,"G","","SZV","","","mv_par05","","","","","","","","","","","","","","","","",{"Informe o grupo final que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"06","UF Inicial","","","mv_ch6","C",02,0,1,"G","","SZV","","","mv_par06","","","","","","","","","","","","","","","","",{"Informe a UF inicial que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"07","UF Final","","","mv_ch7","C",02,0,1,"G","","SZV","","","mv_par07","","","","","","","","","","","","","","","","",{"Informe a UF final que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"08","Supervisor Inicial","","","mv_ch8","C",02,0,1,"G","","SUPERV","","","mv_par08","","","","","","","","","","","","","","","","",{"Informe a UF inicial que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"09","Supervisor Final","","","mv_ch9","C",02,0,1,"G","","SUPERV","","","mv_par09","","","","","","","","","","","","","","","","",{"Informe a UF final que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"10","Mercado Inicial","","","mv_ch10","C",10,0,1,"G","","","","","mv_par10","","","","","","","","","","","","","","","","",{"Informe a UF inicial que deseja calcular"},{""},{""})
	U_XPutSx1(cPerg,"11","Mercado Final","","","mv_ch11","C",10,0,1,"G","","","","","mv_par11","","","","","","","","","","","","","","","","",{"Informe a UF final que deseja calcular"},{""},{""})

	RestArea(aArea)

Return
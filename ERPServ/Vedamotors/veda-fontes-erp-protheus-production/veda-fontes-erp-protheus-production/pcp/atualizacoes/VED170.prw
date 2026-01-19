#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Separa็ใo de pedidos de vendas.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

Status dos pedidos (C9_VDLIBES)
=================================
A=Em Analise Nacional
X=Em Analise Importado

R=Em Analise e reservado Nacional (Debita do saldo em estoque na fun็ใo MTA440L apesar de nใo estar com estoque liberado)
T=Em Analise e reservado Importado (Debita do saldo em estoque na fun็ใo MTA440L apesar de nใo estar com estoque liberado)

S=Liberado pela expedi็ใo (Separado)
N=Nใo separado

V=Status desabilitado pelo uso do campo C9_VDEXPST que identifica que o pedido foi impresso pela expedi็ใo
B=Status desabilitado pelo uso do campo C9_VDEXPST que identifica que o pedido foi impresso pela expedi็ใo

*/

User Function VED170
	********************
	Local oPnl
	Local cPerg			:= "VED170"
	Local aHeader   	:= {}
	Local aCols 		:= {}
	Local aCpo			:= {}
	Private oDlg
	Private oMark
	Private cIndex 		:= CriaTrab(NIl,.f.)
	Private oQtdPed
	Private oPesos
	Private oPed
	Private oProd
	Private nBLqCred	:= 1
	Private aCores		:= {}
	Private aAlts		:= {}
	Private aSaldos170	:= {}
	Private l170stru	:=.F.
	Private aHeaderPri
	Private lConsAClass:=SuperGetMV("VD_LCONACL,",.F.,.T.)   /// Soma saldo a classificar na composi็ใo do saldo

	fAjusSX1(cPerg)

	If Pergunte(cPerg,.T.)

		oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Libera็ใo de Pedidos PCP"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.

		///oPanel:=       tPanel():New(01,01,"Teste",oDlg,oTFont,.T.,,CLR_YELLOW,CLR_BLUE,100,100)
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlTop := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
		oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlSup := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,20,20,,)
		oPnlSup:Align := CONTROL_ALIGN_TOP

		oPnlBot := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,100,100,,)
		oPnlBot:Align := CONTROL_ALIGN_BOTTOM

		oPnl := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,1,1,,)
		oPnl:Align := CONTROL_ALIGN_ALLCLIENT

		oBotAnali := TButton():New(001,005,"&Enviar Analise"	,oPnlSup,{|| fEnvAnalise()}	,50,15,,,,.T.,,,,{||mv_par01<>3})
		oBotAtual := TButton():New(001,060,"&Atualiza Tela"		,oPnlSup,{|| MsgRun("Aguarde, selecionando pedidos...",,{||VED170Stru(2)} )}	,50,15,,,,.T.)
		oBotParam := TButton():New(001,115,"&Atual.Parametros"	,oPnlSup,{|| MsgRun("Aguarde, selecionando pedidos...",,{||VED170Stru(3)} )}	,50,15,,,,.T.)
		oBotPesqu := TButton():New(001,170,"&Pesquisa Pedido"	,oPnlSup,{|| MsgRun("Aguarde, pesquisando pedido...",,{||VD170Pesq()} )}	,50,15,,,,.T.)
		oBotReava := TButton():New(001,225,"&Reavalia Estoque"	,oPnlSup,{|| MsgRun("Aguarde, reavaliando estoques...",,{||VD170Reav()} )}	,50,15,,,,.T.,,,,{||mv_par01<>5}) /// Bloqueio temporแrio do botใo
		oBotReser := TButton():New(001,280,"&Reserva Itens"		,oPnlSup,{|| fEnvReserva()}	,50,15,,,,.T.,,,,{||mv_par01<>3})
		oBotReser := TButton():New(001,335,"&Cancela Reserva"	,oPnlSup,{|| fCanReser()}	,50,15,,,,.T.,,,,{||mv_par01<>3})
		oBotAnali := TButton():New(001,390,"&Baixa Pendencia"	,oPnlSup,{|| fBxPend()}	,50,15,,,,.T.,,,,{||mv_par01<>3})

		aHeaderPri := fHeader(0)
		MsgRun("Aguarde, selecionando pedidos...",, {|| aCols:=VED170Stru(1)})

		oMark :=MsNewGetDados():New(20,1,1,1,GD_UPDATE,"U_V170LnOK()","U_V170LnOK()",,,,,,,,oPnl,aHeaderPri,aCols)
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oMark:oBrowse:blDblClick := {|| If(oMark:oBrowse:nColPos <>1,  MsgRun("Aguarde, listando Produtos...",,{||  fListProd() }), fMark() ) }

		oPnlInf := TPanel():New(nil,nil,,oPnlBot,,.T.,.F.,,,20,20,,)
		oPnlInf:Align := CONTROL_ALIGN_BOTTOM

		//	@ 002,002 To 018,080 Label OemToAnsi("Qtde. Pedidos marcados:") Of oPnlMid Pixel
		//	@ 002,090 To 018,180 Label OemToAnsi("Peso Total:") Of oPnlMid Pixel
		//	oQtdPed := oSend(TSay(),"New",009,008,{|| OemToAnsi("0") },oPnlMid,,oFontNegr,,,,.T.,,,232,10)
		//	oPesos := oSend(TSay(),"New",009,098,{|| OemToAnsi("0,00") },oPnlMid,,oFontNegr,,,,.T.,,,232,10)

		oBotLib   := TButton():New(001,005,"&Libera Pedido"		,oPnlInf,{|| MsgRun("Aguarde, liberando pedidos...",,{|| fLibera(,1)}) }		,50,15,,,,.T.)
		oBotGOP   := TButton():New(001,060,"&Gerar OP"			,oPnlInf,{||  MsgRun("Aguarde, selecionando itens...",,{|| fGeraOP()}) }  		,50,15,,,,.T.)////,,,,{||.F.})
		oBotCons  := TButton():New(001,115,"&Consulta Estoque"		,oPnlInf,{|| MT010F4()}		,50,15,,,,.T.)
		oBotSLD   := TButton():New(001,170,"&Atualiza Saldo"		,oPnlInf,{|| fAtuSaldo()}		,50,15,,,,.T.)
		oBotLibP  := TButton():New(001,225,"&Libera Parcial"		,oPnlInf,{|| MsgRun("Aguarde, liberando pedidos...",,{|| fVDLibera2()}) }		,50,15,,,,.T.)

		oBotAnali := TButton():New(001,360,"&Cancela Libera็ใo."	,oPnlInf,{|| fEstornaLib()}	,50,15,,,,.T.)


		oPnlRLeft := TPanel():New(360,360,,oPnlBot,,.T.,.F.,,,360,360,,)
		oPnlRLeft:Align := CONTROL_ALIGN_LEFT

		oPnlRod := TPanel():New(nil,nil,,oPnlBot,,.T.,.F.,,,1,1,,)
		oPnlRod:Align := CONTROL_ALIGN_ALLCLIENT

		aHeader := fHeader(1)
		aCols   := {}
		aadd(aCols   ,{" "," ",0,ctod("")," ",.f.})

		oPed := MsNewGetDados():New(1, 1, 1, 1,,,,,Nil,,,,,,oPnlRod,aHeader,aCols)
		oPed:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		aHeader := fHeader(2)
		aCols   := {}
		aadd(aCols   ,{" "," "," ",0,0,0,0," ",0,0,0,0,0,"",.f.})
		AAdd(aCpo , "C9_NEWLIB")
		AAdd(aCpo , "C9_MTEXRES")

		oProd := MsNewGetDados():New(1, 1, 1, 1,GD_UPDATE,,,,aCpo,,,,,,oPnlRLeft,aHeader,aCols)
		oProd:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oProd:oBrowse:aColumns[1]:bClrBack := {|| fGetLin(2) }
		oProd:oBrowse:aColumns[1]:bClrFore := {|| fGetLin(1) }
		oProd:oBrowse:blDblClick := {|| If((oProd:oBrowse:nColPos =6) .or.(oProd:oBrowse:nColPos =15), oProd:EDITCELL() ,MsgRun("Aguarde, listando Pedidos...",,{||fListPed()} )) }

		Activate msDialog oDlg Centered On Init fRefresh()
	End

//garante que o arquivo vai ser fechado.
	If Select("TMP") <> 0
		TMP->(dbCloseArea())
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/16/16   บฑฑ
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

	aAdd(aButtons,{ "LEGENDA", {||  U_VD170LEG() }  , "Legenda","Legenda" })

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMark:Refresh()
//oProd:Refresh()
//oPed:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os pedidos aptos a serem impressos.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED170Stru(nOpca)
	*********************************
	Local aItens 	:= {}
	Local cLegenda  :=""
	Local lRespMes	:=SuperGetMV("VD_VERMESD",.F.,.T.)  /// Define se na libera็ใo de estoque considera apenas pedidos com entrega para o m๊s corrente
	Local nDiasLib	:=SuperGetMV("VD_LIBDIAS",.F.,2)    /// Define quantos dias antes da entrega o pedido terแ seu estoque avaliado
	Local cMercBlq	:=SuperGetMV("VD_MERCBLQ",.F.,"/3101300004/")
	Local aTotal	:={}
	Local i
	l170stru	:=.F.

	If nOpca<>1   /// Refresh da tela
		oMark:aCols:={}
		If nOpca==3
			Pergunte("VED170",.T.)
		Endif
	Endif

	aadd(aTotal,"LBNO")
	aadd(aTotal,"BR_MARRON_OCEAN")
	aadd(aTotal,"TOTAL")

	For i:=4 to len(aHeaderPri)  /// Prepara Array com Totais
		If i>=9.and.i<=17
			aadd(aTotal,0)
		Else
			aadd(aTotal,"")
		Endif
	Next

	aadd(aTotal,.F.)

	cQuery := " SELECT DISTINCT C9_FILIAL , C9_PEDIDO, C9_CLIENTE, C9_LOJA, C6_ENTREG, A1_EST, C5_TRANSP, A1_NOME, A1_CTAREC, C5_ENTMETA , "
	cQuery += " 	   (SELECT MAX(C9_DATALIB) "
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK) "
	cQuery += " 	   WHERE XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*'  ) C9_DATALIB,"
	cQuery += " 		(CASE WHEN C9_VDLIBES IN ('X','A','R','T') THEN  'A'  ELSE 'N' END) TR_VDLIBES, "
/*
cQuery += "	(SELECT COUNT(*) AS BLOQEST"
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK),"+ retSqlName("SB2") + " SB2 (NOLOCK)"
cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
cQuery += " 	   AND XC9.C9_BLEST <> '  '   "
cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
cQuery += " 	   AND SB2.B2_FILIAL=XC9.C9_FILIAL   "
cQuery += " 	   AND SB2.B2_COD=XC9.C9_PRODUTO   "
cQuery += " 	   AND SB2.B2_LOCAL=XC9.C9_LOCAL   "
////cQuery += " 	   AND XC9.C9_QTDLIB> B2_QATU-B2_RESERVA - B2_QEMPSA - B2_QEMPN -ISNULL((SELECT SUM(C9_QTDLIB) RESERVAPCP FROM "+RetSqlName("SC9")+" C92 (NOLOCK) WHERE C92.C9_FILIAL=XC9.C9_FILIAL AND C92.C9_PRODUTO=XC9.C9_PRODUTO AND C92.C9_NFISCAL=' ' AND C92.C9_BLEST<>' ' AND C92.C9_VDLIBES IN ('R','T') AND C92.C9_PEDIDO<>XC9.C9_PEDIDO  AND C92.D_E_L_E_T_<>'*'),0)  "
cQuery += " 	   AND XC9.C9_QTDLIB> B2_QATU-B2_RESERVA - B2_QEMPSA -ISNULL((SELECT SUM(C9_QTDLIB) RESERVAPCP FROM "+RetSqlName("SC9")+" C92 (NOLOCK) WHERE C92.C9_FILIAL=XC9.C9_FILIAL AND C92.C9_PRODUTO=XC9.C9_PRODUTO AND C92.C9_NFISCAL=' ' AND C92.C9_BLEST<>' ' AND C92.C9_VDLIBES IN ('R','T') AND C92.C9_PEDIDO<>XC9.C9_PEDIDO  AND C92.D_E_L_E_T_<>'*'),0)  "

cQuery+=" 				-( SELECT ISNULL(SUM((CASE WHEN C2_QUJE>C6_QTDVEN THEN C6_QTDVEN ELSE C2_QUJE END)),0) C2_QUJE "
cQuery+=" 					FROM "+RetSqlTab("SC6")"
cQuery+=" 					INNER JOIN "+RetSqlTab("SC2")+" ON 	C2_FILIAL='"+xFilial("SC2")+"' AND C2_PRODUTO=XC9.C9_PRODUTO AND C2_QUJE>0  AND C2_NUM=C6_NUMOP AND C2_ITEM=C6_ITEMOP AND SC2.D_E_L_E_T_<>'*' "
cQuery+=" 					LEFT JOIN  "+RetSqlName("SC9")+" SC92 ON 	SC92.C9_FILIAL='"+xFilial("SC9")+"' AND SC92.C9_PEDIDO=C6_NUM AND SC92.C9_ITEM=C6_ITEM   AND SC92.D_E_L_E_T_<>'*' "
cQuery+=" 						WHERE "
cQuery+=" 							C6_FILIAL='"+xFilial("SC6")+"' AND C6_PRODUTO=XC9.C9_PRODUTO AND C6_NOTA=' ' AND C6_NUMOP<>' ' AND SC6.D_E_L_E_T_<>'*'  AND "
cQuery+=" 							C6_BLQ<>'R' AND C6_QTDENT<C6_QTDVEN AND ISNULL(C9_NFISCAL,' ')=' ' AND ISNULL(C9_BLEST,'X') <>' '  AND C6_NUM<>XC9.C9_PEDIDO )"

cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*'  "
cQuery += " 	   AND SB2.D_E_L_E_T_ <> '*') "
cQuery += "  AS TR_SEMSALDO,  					  "
*/
	cQuery += "  (SELECT COUNT(*) AS BLOQEST"
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9  (NOLOCK) "
	cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
	cQuery += " 	   AND XC9.C9_BLEST <> '  '   "
	cQuery += " 	   AND XC9.C9_VDEXPST <> 'F'   "
	cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
	cQuery += "  AS TR_BLOQU ,  					  "
	cQuery += "  (SELECT SUM(XC9.C9_QTDLIB) AS BLOQEST"
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9  (NOLOCK) "
	cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
	cQuery += " 	   AND XC9.C9_BLEST = '  '   "
	cQuery += " 	   AND XC9.C9_VDEXPST <> 'F'   "
	cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
	cQuery += "  AS TR_QTDLIB ,  					  "
	cQuery += " 	   (SELECT COUNT(*) AS BLOQESTIMP"
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK),"+ retSqlName("SB2") + " SB2 (NOLOCK)"
	cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
	cQuery += " 	   AND XC9.C9_BLEST <> '  '   "
	cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
	cQuery += " 	   AND XC9.C9_VDEXPST <> 'F'   "
	cQuery += " 	   AND XC9.C9_VDLIBES IN ('Z','X','T')   "
/*
cQuery += " 	   AND ( SUBSTRING(C9_GRUPO,1,1) IN ('C','D') OR "
cQuery += " 	   			EXISTS(SELECT C2_PRODUTO FROM "+RetSqlTab('SC2')+" WHERE "+RetSqlFil("SC2")+" AND C2_PRODUTO='XC9.C9_PRODUTO' "
cQuery += " 	   			 		AND  C2_SIT='U' AND C2_DATRF=' ' AND "+RetSqlDel("SC2")+" )) "
*/
	cQuery += " 	   AND SB2.B2_FILIAL=XC9.C9_FILIAL   "
	cQuery += " 	   AND SB2.B2_COD=XC9.C9_PRODUTO   "
	cQuery += " 	   AND SB2.B2_LOCAL=XC9.C9_LOCAL   "
	cQuery += " 	   AND XC9.C9_QTDLIB> B2_QATU-B2_RESERVA - B2_QEMPSA -ISNULL((SELECT SUM(C9_QTDLIB) RESERVAPCP FROM "+RetSqlName("SC9")+" C92 (NOLOCK) WHERE C92.C9_FILIAL=XC9.C9_FILIAL AND C92.C9_PRODUTO=XC9.C9_PRODUTO AND C92.C9_NFISCAL=' ' AND C92.C9_BLEST<>' ' AND C92.C9_VDLIBES IN ('R','T') AND C92.C9_PEDIDO<>XC9.C9_PEDIDO  AND C92.D_E_L_E_T_<>'*'),0)  "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*'  "
	cQuery += " 	   AND SB2.D_E_L_E_T_ <> '*') "
	cQuery += " AS TR_BLOQU_I, "
	cQuery += " 	   (SELECT SUM(C9_QTDLIB) "
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK) "
	cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_NFISCAL = ' ' "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
	cQuery += " AS TR_PECAS, "
	cQuery += " 	   (SELECT COUNT(*) "
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK) "
	cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_NFISCAL = ' ' "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
	cQuery += " AS TR_ITENS, "
	cQuery += " 	   (SELECT COUNT(*) AS BLOQEST"
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK) "
	cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
	cQuery += " 	   AND XC9.C9_BLEST = '  '   "
	cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
	cQuery += " AS TR_LIBERADO   					  "

	If mv_par01==5
		cQuery += " 	   ,(SELECT COUNT(*) AS IMPRESSO"
		cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK) "
		cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
		cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
		cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
		cQuery += " 	   AND XC9.C9_BLEST = '  '   "
		cQuery += " 	   AND XC9.C9_VDEXPST = 'I'   "
		cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
		cQuery += " AS TR_IMPRESSO "
		cQuery += " 	   ,(SELECT COUNT(*) AS SEPARADO "
		cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK) "
		cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
		cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
		cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
		cQuery += " 	   AND XC9.C9_BLEST = '  '   "
		cQuery += " 	   AND XC9.C9_VDLIBES = 'S'   "
		cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
		cQuery += " AS TR_SEPARADO "
	Endif

	cQuery += " 	   ,(SELECT COUNT(*) AS SEPARADO "
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK) "
	cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_NFISCAL <> '  '   "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
	cQuery += " AS TR_FATURADO, "

	cQuery += " 	   (SELECT COUNT(*) AS RESERVADO "
	cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK),"+ retSqlName("SB2") + " SB2 (NOLOCK) "
	cQuery += " 	   WHERE  XC9.C9_FILIAL = C9.C9_FILIAL "
	cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
	cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
	cQuery += " 	   AND XC9.C9_BLEST <> '  '   "
	cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
	cQuery += " 	   AND XC9.C9_VDLIBES IN ('R','T')    "
	cQuery += " 	   AND SB2.B2_FILIAL=XC9.C9_FILIAL   "
	cQuery += " 	   AND SB2.B2_COD=XC9.C9_PRODUTO   "
	cQuery += " 	   AND SB2.B2_LOCAL=XC9.C9_LOCAL   "
	cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*'  "
	cQuery += " 	   AND SB2.D_E_L_E_T_ <> '*') "
	cQuery += " AS TR_RESERVADO  					  "


	cQuery += " FROM "+retSqlName("SC5")+" C5 (NOLOCK),"+ retSqlName("SC9")+" C9 (NOLOCK),"+RetSqlName('SB1')+" B1 (NOLOCK),"+retSqlName("SA1")+" A1 (NOLOCK),"+retSqlName("SC6")+" C6 (NOLOCK),"+retSqlName("SX5")+" SX5 (NOLOCK) "
	cQuery += " WHERE   "
	cQuery += " 	C5_FILIAL = C9.C9_FILIAL"
	cQuery += " AND C5_NUM BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"

	cQuery += " AND	C5_ENTLIB =  ' ' "

	cQuery += " AND C9_FILIAL = '" + xFilial("SC9") + "' "
	cQuery += " AND C9_PEDIDO = C5_NUM       "

	cQuery += " AND C9_VDLIBES <>' '    "  /// Lista apenas pedidos que tenham passado pelo novo processo

	If mv_par01<>5
		cQuery += " AND C9_NFISCAL = '"+ criaVar('C9_NFISCAL' , .F.)+"'"
		cQuery += " AND C9_BLEST <> '" + criaVar('C9_BLEST' , .F.) + "' "
		cQuery += " AND C9_SERIENF = '"+ criaVar('C9_SERIENF' , .F.)+"'"
		cQuery += " AND C9_BLCRED = '" + criaVar('C9_BLCRED' , .F.) + "' "
		cQuery += " AND C9_VDEXPST= ' ' "
	Endif

	cQuery += " AND B1_FILIAL = '" + xFilial('SB1') + "' "
	cQuery += " AND B1_COD = C9_PRODUTO		"

	cQuery += " AND C6_FILIAL = C9.C9_FILIAL"
	cQuery += " AND C6_NUM = C9_PEDIDO     "
	cQuery += " AND C6_ITEM = C9_ITEM      "
	cQuery += " AND C6_ENTREG BETWEEN '"+DTOS(mv_par04)+"' AND '"+DTOS(mv_par05)+"'"

	cQuery += " AND A1_FILIAL = '" + xFilial('SA1') + "' "
	cQuery += " AND A1_COD = C5_CLIENTE		"
	cQuery += " AND A1_LOJA = C5_LOJACLI	"


	If mv_par01==1  // Lista todos os pedidos exceto Pedidos em Anแlise
		cQuery += " AND C9_VDLIBES NOT IN ('A','X','T','R')    "  /// A Nacionais em Anแlise , X=Importados em Anแlise, T=Importados Reservados , R=Nacionais Reservados
	ElseIf mv_par01==2 /// Nใo lista pedidos de produtos importados
		cQuery += " AND C9_VDLIBES NOT IN ('Z','A','X','T')  "  /// A=Nacionais em Anแlise , X=Importados em Anแlise  , Z=Importados (Os pedidos apenas com apenas com itens importados bloqueados nใo devem ser considerados)
	ElseIf mv_par01==3 /// Apenas pedidos em Anแlise
		cQuery += " AND C9_VDLIBES IN ('A','X','T','R')    "  /// A=Nacionais em Anแlise , X=Importados em Anแlise
	Endif

	cQuery+="  	AND "+RetSqlFil("SX5")+" AND X5_TABELA='ZY' AND X5_DESCSPA=A1_CTAREC AND X5_CHAVE BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' AND "+RetSqlDel("SX5")

	cQuery += " AND C5.D_E_L_E_T_ <> '*'    "
	cQuery += " AND C6.D_E_L_E_T_ <> '*'    "
	cQuery += " AND C9.D_E_L_E_T_ <> '*'    "
	cQuery += " AND A1.D_E_L_E_T_ <> '*'    "
	cQuery += " AND B1.D_E_L_E_T_ <> '*'    "

///cQuery += "	GROUP BY C9_FILIAL , C9_PEDIDO, C9_CLIENTE, C9_LOJA, C6_ENTREG, A1_EST, C9_DATALIB, C5_TRANSP, A1_NREDUZ,C9_VDLIBES  "
	cQuery += "	ORDER BY C6_ENTREG , C9_PEDIDO"

	If Select("TMP2") <> 0
		TMP2->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

	TCSetField("TMP2","C6_ENTREG","D",08,0)
	TCSetField("TMP2","C9_DATALIB","D",08,0)
	TCSetField("TMP2","C5_ENTMETA","D",08,0)

// atualiza os dados da area temporaria, arquivo com dados
// a serem trabalhados na atualiza็ใo.
	SA4->(dbSetOrder(1))

	While TMP2->(!Eof())

		cQuery := " "
		cQuery += "	SELECT COUNT(*) AS TR_SEMSALDO "
		cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 (NOLOCK),"+ retSqlName("SB2") + " SB2 (NOLOCK)"
		cQuery += " 	   WHERE  XC9.C9_FILIAL = '"+xFilial("SC9")+"' "
		cQuery += " 	   AND XC9.C9_PEDIDO = '"+TMP2->C9_PEDIDO+"' "
		cQuery += " 	   AND XC9.C9_NFISCAL = '  '   "
		cQuery += " 	   AND XC9.C9_BLEST <> '  '   "
		cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
		cQuery += " 	   AND SB2.B2_FILIAL=XC9.C9_FILIAL   "
		cQuery += " 	   AND SB2.B2_COD=XC9.C9_PRODUTO   "
		cQuery += " 	   AND SB2.B2_LOCAL=XC9.C9_LOCAL   "
		cQuery += " 	   AND XC9.C9_QTDLIB> B2_QATU-B2_RESERVA - B2_QEMPSA -ISNULL((SELECT SUM(C9_QTDLIB) RESERVAPCP FROM "+RetSqlName("SC9")+" C92 (NOLOCK) WHERE C92.C9_FILIAL=XC9.C9_FILIAL AND C92.C9_PRODUTO=XC9.C9_PRODUTO AND C92.C9_NFISCAL=' ' AND C92.C9_BLEST<>' ' AND C92.C9_VDLIBES IN ('R','T') AND C92.C9_PEDIDO<>XC9.C9_PEDIDO  AND C92.D_E_L_E_T_<>'*'),0)  "
		cQuery+=" 				-( SELECT ISNULL(SUM((CASE WHEN C2_QUJE>C6_QTDVEN THEN C6_QTDVEN ELSE C2_QUJE END)),0) C2_QUJE "
		cQuery+=" 					FROM "+RetSqlTab("SC6")"
		cQuery+=" 					INNER JOIN "+RetSqlTab("SC2")+" ON 	C2_FILIAL='"+xFilial("SC2")+"' AND C2_PRODUTO=XC9.C9_PRODUTO AND C2_QUJE>0  AND C2_NUM=C6_NUMOP AND C2_ITEM=C6_ITEMOP AND SC2.D_E_L_E_T_<>'*' "
		cQuery+=" 					LEFT JOIN  "+RetSqlName("SC9")+" SC92 ON 	SC92.C9_FILIAL='"+xFilial("SC9")+"' AND SC92.C9_PEDIDO=C6_NUM AND SC92.C9_ITEM=C6_ITEM   AND SC92.D_E_L_E_T_<>'*' "
		cQuery+=" 						WHERE "
		cQuery+=" 							C6_FILIAL='"+xFilial("SC6")+"' AND C6_PRODUTO=XC9.C9_PRODUTO AND C6_NOTA=' ' AND C6_NUMOP<>' ' AND SC6.D_E_L_E_T_<>'*'  AND "
		cQuery+=" 							C6_BLQ<>'R' AND C6_QTDENT<C6_QTDVEN AND ISNULL(C9_NFISCAL,' ')=' ' AND ISNULL(C9_BLEST,'X') <>' '  AND C6_NUM<>XC9.C9_PEDIDO )"
		cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*'  "
		cQuery += " 	   AND SB2.D_E_L_E_T_ <> '*'"

		If Select("TMP3") <> 0
			TMP3->(dbCloseArea())
		End

		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP3",.T.,.F.)


		l170stru:=.T.

		SA4->(dbSeek(xFilial("SA4") + TMP2->C5_TRANSP))
		cLegenda:=""
		nOutrosD:=0
		If mv_par01==5
			If TMP2->TR_FATURADO>0
				If TMP2->TR_BLOQU=0 .and. TMP2->TR_LIBERADO==0     /// Existem itens faturados e nใo existem itens pendentes de separa็ใo ou pendentes no PCP
					cLegenda:="BR_VERMELHO"
					nOutrosD:=1
				Else
					cLegenda:="BR_VERDE_ESCURO"
					nOutrosD:=1
				Endif
			ElseIf TMP2->TR_IMPRESSO>0
				cLegenda:="BR_MARROM"
				nOutrosD:=1
			ElseIf TMP2->TR_SEPARADO>0
				cLegenda:="BR_CINZA"
				nOutrosD:=1
			Endif
		Endif

		If Empty(cLegenda)
			If TMP2->TR_LIBERADO<>0 .and.TMP2->TR_BLOQU==0
				cLegenda:="BR_VERDE"
				nOutrosD:=1
			ElseIf TMP2->TR_RESERVADO<>0 /// Reservado mas nใo liberado
				cLegenda:="BR_BRANCO"
			ElseIf TMP2->TR_LIBERADO<>0 .and.TMP2->TR_BLOQU<>0
				cLegenda:="BR_CANCEL"
			ElseIf TMP2->TR_LIBERADO<>0
				cLegenda:="BR_LARANJA"
			ElseIf TMP2->TR_VDLIBES=='A'  /// Em analise muda legendas para AZUL
				cLegenda:="BR_AZUL"
			ElseIf TMP2->TR_BLOQU<>0 .and. ( TMP2->C6_ENTREG>DDATABASE + nDiasLib ).and. ( !lRespMes .or. (Month(TMP2->C6_ENTREG)==Month(DDATABASE).and. Year(TMP2->C6_ENTREG)== Year(DDATABASE))) .and. !(ALLTRIM(TMP2->A1_CTAREC) $ cMercBlq )
				cLegenda:="BR_VIOLETA"
			ElseIf TMP2->TR_BLOQU_I==TMP2->TR_BLOQU
				cLegenda:="BR_AMARELO"
			Elseif TMP2->TR_BLOQU<>0
				If 	TMP3->TR_SEMSALDO==0
					cLegenda:="BR_PINK"
				Else
					cLegenda:="BR_PRETO"
				Endif
			Endif
		Endif
		aadd(aItens,{"LBNO",cLegenda,TMP2->C9_PEDIDO,If(TMP2->TR_FATURADO>0,"R",If(TMP2->TR_LIBERADO<>0 .and.TMP2->TR_BLOQU<>0,"P","")),TMP2->A1_NOME,TMP2->A1_EST,;
			TMP2->C9_DATALIB,;
			TMP2->C6_ENTREG,;
			TMP3->TR_SEMSALDO,TMP2->TR_BLOQU_I,(TMP2->TR_BLOQU),(TMP2->TR_PECAS-TMP2->TR_QTDLIB),TMP2->TR_BLOQU,TMP2->TR_LIBERADO,nOutrosD,TMP2->TR_ITENS, TMP2->TR_PECAS,TMP2->C9_CLIENTE,TMP2->C9_LOJA,SA4->A4_NOME,.f.	})

//	TMP2->C5_ENTMETA, ;

///	For i:=10 to 18
		For i:=9 to 17
			aTotal[i]+=aItens[len(aItens)][i]
		Next c

		TMP2->(Dbskip())
	End

	aadd(aItens,aTotal)

	If nOpca<>1
		oMark:aCols:=aItens
		oMark:oBrowse:Refresh()
		U_V170LnOK()   //// Zera grids secundแrias
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz a marcacao dos pedidos e soma os totalizadores.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMark()
	***********************
	Local nPosFLAG:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosNOPCP:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "TR_NOPCP"})


	If 	oMark:Nat<>len(oMark:aCols)  /// Linha totalizadora fica sem a็ใo
		If oMark:aCols[oMark:nAt][nPosNOPCP]==0
			If oMark:aCols[oMark:nAt][nPosFLAG] == "LBNO"
				oMark:aCols[oMark:nAt][nPosFLAG]:= "LBOK"           // MARCADO
			Else
				oMark:aCols[oMark:nAt][nPosFLAG]:= "LBNO"
			EndIf

			oMark:oBrowse:Refresh()
			oDlg:Refresh()
		Endif
	Endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader(nOpc)
	*****************************
	Local aHdr := {}

	If nOpc == 0

		Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})
		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","V","","","","V"})

		U_SX3RETRG(aHdr, "C5_NUM", 4)

		Aadd(aHdr,{Trim("St.") , "TR_SITUACA" , "@!" , 1 , 0,".F.","","C","","V","","","","V"})

		U_SX3RETRG(aHdr, "A1_NOME", 4)

		U_SX3RETRG(aHdr, "A1_EST", 4)

		U_SX3RETRG(aHdr, "C9_DATALIB", 4)

		U_SX3RETRG(aHdr, "C6_ENTREG", 4)

		Aadd(aHdr,{Trim("Itens Sem Saldo") , "TR_BLEST" , "@E 9,999,999" , 8 , 0,".F.","","N","","V","","","","V"})
		Aadd(aHdr,{Trim("Itens Sem.Sld.Imp.") , "TR_BLIMP" , "@E 9,999,999" , 8 , 0,".F.","","N","","V","","","","V"})

		Aadd(aHdr,{Trim("Sld.Itens do Pedido") , "TR_SITENS" , "@E 99,999,999" , 8 , 0,".F.","","N","","V","","","","V"})
		Aadd(aHdr,{Trim("Sld.Pe็as Pedido") , "TR_SPECAS" , "@E 99,999,999" , 8 , 0,".F.","","N","","V","","","","V"})

		Aadd(aHdr,{Trim("Itens Bloqueados") , "TR_BLOQUEI" , "@E 9999999" , 10 , 0,".F.","","N","","V","","","","V"})

		Aadd(aHdr,{Trim("Itens Liberados") , "TR_LIBERA" , "@E 99,999,999" , 8 , 0,".F.","","N","","V","","","","V"})

		Aadd(aHdr,{Trim("Outros Deptos") , "TR_NOPCP" , "@E 99,999,999" , 8 , 0,".F.","","N","","V","","","","V"})

		Aadd(aHdr,{Trim("Itens do Pedido") , "TR_ITENS" , "@E 99,999,999" , 8 , 0,".F.","","N","","V","","","","V"})
		Aadd(aHdr,{Trim("Pe็as Pedido") , "TR_PECAS" , "@E 99,999,999" , 8 , 0,".F.","","N","","V","","","","V"})

		U_SX3RETRG(aHdr, "C5_CLIENTE", 4)

		U_SX3RETRG(aHdr, "C5_LOJACLI", 4)

		U_SX3RETRG(aHdr, "A3_NOME", 4)

	ElseIf nOpc == 1

		U_SX3RETRG(aHdr, "C6_NUM", 4)

		U_SX3RETRG(aHdr, "A1_NOME", 4)

		U_SX3RETRG(aHdr, "C9_QTDLIB", 4)

		U_SX3RETRG(aHdr, "C6_ENTREG", 4)

		Aadd(aHdr,{Trim("Status Ped.") , "TR_STATUS" , "" , 1 , 0,"","","","","","" ,"","","",""})

	ElseIf nOpc == 2

		U_SX3RETRG(aHdr, "C6_NUM", 4)

		U_SX3RETRG(aHdr, "C6_ITEM", 4)

		U_SX3RETRG(aHdr, "C6_PRODUTO", 4)

		U_SX3RETRG(aHdr, "C9_QTDLIB", 4)

		U_SX3RETRG(aHdr, "B2_QATU", 4)

		U_SX3RETRG(aHdr, "C9_QTDLIB", 4,"Nova Libera็ใo","C9_NEWLIB")

		U_SX3RETRG(aHdr, "B2_RESERVA", 4,"Reserva.Fat./Emp.SA")

		U_SX3RETRG(aHdr, "C9_VDLIBES", 4)

		U_SX3RETRG(aHdr, "C6_NUMOP", 4)

		U_SX3RETRG(aHdr, "Z06_QTLIB", 4,"Sep.Nใo.Liberado")

		U_SX3RETRG(aHdr, "Z06_QTLIB", 4,"Reservado PCP","TR_RESERVA")

		U_SX3RETRG(aHdr, "Z06_QTLIB", 4,"OP Especifica","TR_ESPECIF")

		U_SX3RETRG(aHdr, "B2_QATU", 4,"Saldo","TR_SALDO")

		U_SX3RETRG(aHdr, "C9_LOCAL", 4,"Local","TR_LOCAL")

		U_SX3RETRG(aHdr, "C9_MTEXRES", 4)
	End

Return aHdr


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra as cores das getDados.                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGetLin(nOpc)
	*****************************
	Local xRet
	Local nPosStat	:=gdFieldPos("STATUS" , oMark:aHeader)
	Local nPosBLQ	:=gdFieldPos("TR_BLOQUEI" , oMark:aHeader)

	If oProd:Nat > 0 .and. oMark:Nat > 0 .and.l170stru

		If oMark:aCols[oMark:oBrowse:nAt][nPosBLQ]==0  /// Pedido jแ liberado
			If nOpc == 2  /// Fundo
				xRet := CLR_GREEN
			Else
				xRet := CLR_WHITE
			Endif
		Else
			If nOpc == 2  /// Fundo
				If  (oPROD:aCols[oProd:Nat][gdFieldPos("C9_NEWLIB" , oProd:aHeader)] <> oPROD:aCols[oProd:Nat][gdFieldPos("C9_QTDLIB" , oProd:aHeader)])
					xRet := CLR_BLUE
				ElseIf  (oPROD:aCols[oProd:Nat][gdFieldPos("B2_QATU" , oProd:aHeader)]+If(oPROD:aCols[oProd:Nat][gdFieldPos("C9_VDLIBES" , oProd:aHeader)]$"RT",oPROD:aCols[oProd:Nat][gdFieldPos("C9_QTDLIB" , oProd:aHeader)],0) < oPROD:aCols[oProd:Nat][gdFieldPos("C9_QTDLIB" , oProd:aHeader)])
					If oPROD:aCols[oProd:Nat][gdFieldPos("C9_VDLIBES" , oProd:aHeader)]$"/Z/X/T/"
						xRet := CLR_YELLOW
					Else
						xRet := CLR_RED
					Endif
				ElseIf  (Empty(oPROD:aCols[oProd:Nat][gdFieldPos("C6_ITEM" , oProd:aHeader)]))
					xRet := CLR_WHITE
				ElseIf (oPROD:aCols[oProd:Nat][gdFieldPos("B2_QATU" , oProd:aHeader)]+If(oPROD:aCols[oProd:Nat][gdFieldPos("C9_VDLIBES" , oProd:aHeader)]$"RT",oPROD:aCols[oProd:Nat][gdFieldPos("C9_QTDLIB" , oProd:aHeader)],0) >= oPROD:aCols[oProd:Nat][gdFieldPos("C9_QTDLIB" , oProd:aHeader)])
					xRet := CLR_GREEN
				End
			ElseiF nOpc == 1
				If  (oPROD:aCols[oProd:Nat][gdFieldPos("C9_NEWLIB" , oProd:aHeader)] <> oPROD:aCols[oProd:Nat][gdFieldPos("C9_QTDLIB" , oProd:aHeader)])
					xRet := CLR_WHITE
				ElseIf  (oPROD:aCols[oProd:Nat][gdFieldPos("B2_QATU" , oProd:aHeader)] < oPROD:aCols[oProd:Nat][gdFieldPos("C9_QTDLIB" , oProd:aHeader)])
					If oPROD:aCols[oProd:Nat][gdFieldPos("C9_VDLIBES" , oProd:aHeader)]$"/Z/X/T/"
						xRet := CLR_BLACK
					Else
						xRet := CLR_WHITE
					Endif
				ElseIf  (Empty(oPROD:aCols[oProd:Nat][gdFieldPos("C6_ITEM" , oProd:aHeader)]))
					xRet := CLR_WHITE
				ElseIf (oPROD:aCols[oProd:Nat][gdFieldPos("B2_QATU" , oProd:aHeader)] >= oPROD:aCols[oProd:Nat][gdFieldPos("C9_QTDLIB" , oProd:aHeader)])
					xRet := CLR_WHITE
				End
			End
		End
	Else
		xRet := CLR_WHITE
	End

Return xRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista os itens do pedido selecionado                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fListPed()
	**************************

	Local cPedido 	:= oProd:aCols[oProd:Nat][gdFieldPos("C6_NUM" , oProd:aHeader)]
	Local cProduto 	:= oProd:aCols[oProd:Nat][gdFieldPos("C6_PRODUTO" , oProd:aHeader)]
	Local cQuery	:=""

	cQuery += " SELECT C9_PEDIDO, C9_CLIENTE, C9_LOJA , C9_QTDLIB, C9_VDLIBES, A1_NOME, C6_ENTREG, C9_VDEXPST, "
	cQuery += " 	(SELECT COUNT(*) FROM "+RetSqlName("SC9")+" C92 WHERE "
	cQuery += " 			"+RetSqlFil("SC9")
	cQuery += " 			AND C92.C9_PEDIDO=SC9.C9_PEDIDO "
	cQuery += " 			AND C92.C9_BLEST=' ' "
	cQuery += " 			AND C92.C9_NFISCAL=' ' "
	cQuery += " 			AND C92.D_E_L_E_T_<>'*') AS TR_ITENS  "
	cQuery += " FROM "+RetSqlTab("SC9")+", "+RetSqlTab("SA1")+", "+RetSqlTab("SC6")
	cQuery += " WHERE "+RetSqlFil("SC9")
	cQuery += " 	AND C9_PRODUTO='"+cProduto+"'"
	cQuery += " 			AND ( C9_BLEST=' ' OR (C9_BLEST<>' ' AND C9_VDLIBES IN ('R','T')))"
	cQuery += " 			AND C9_NFISCAL=' ' "
	cQuery += " 			AND C9_PEDIDO<>'"+cPedido+"' "
	cQuery += " 			AND "+RetSqlFil("SA1")
	cQuery += " 			AND A1_COD=C9_CLIENTE "
	cQuery += " 			AND A1_LOJA=C9_LOJA "
	cQuery += " 			AND "+RetSqlFil("SC6")
	cQuery += " 			AND C9_PEDIDO=C6_NUM "
	cQuery += " 			AND C9_ITEM=C6_ITEM "
	cQuery += " 			AND "+RetSqlDel("SC9")
	cQuery += " 			AND "+RetSqlDel("SA1")
	cQuery += " 			AND "+RetSqlDel("SC6")
	cQuery += "	ORDER BY C6_ENTREG, C9_PEDIDO "

	If Select("TMP3") <> 0
		TMP3->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP3",.T.,.F.)

	TCSetField("TMP3","C6_ENTREG","D",08,0)

	oPed:aCols := {}
	While TMP3->(!Eof())
		AAdd(oPed:aCols , {TMP3->C9_PEDIDO , TMP3->A1_NOME , TMP3->C9_QTDLIB , TMP3->C6_ENTREG , If(TMP3->C9_VDLIBES=="S","Separado",If(TMP3->C9_VDEXPST=='I',"Em Proc.Separacao",If(TMP3->C9_VDLIBES$'/R/T',"Reservado","Nใo Separado"))), .F.})
		TMP3->(DBSkip())
	End

	oPed:Refresh()
	oDlg:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista os itens do pedido selecionado                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fListProd()
	***************************
	Local cPedido 	:= oMark:aCols[oMark:Nat][gdFieldPos("C5_NUM" , oMark:aHeader)]
	Local nPosNOPCP:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "TR_NOPCP"})
	Local nPosSALDO:= aScan(oProd:aHeader,{|x| AllTrim(x[2]) == "TR_SALDO"})
	Local nPeso		:= 0
	Local nSaldo	:= 0
	Local nPos		:= 0
	Local nLib		:= 0
	Local nSepNRes	:=0
	Local nReser	:=0
	Local nEspec    :=0
	Local cNumOP	:=""

	If oMark:aCols[oMark:Nat][nPosNOPCP]==0 .and. ;
			oMark:Nat<>len(oMark:aCols)  /// Linha totalizadora fica sem a็ใo

		SC5->(dbSetOrder(1))
		Z08->(dbSetOrder(3))
		If SC5->(dbSeek(xFilial("SC5") + cPedido))
			oProd:aCols := {}
			SC6->(dbSetOrder(1))
			If SC6->(dbSeek(SC5->C5_FILIAL + SC5->C5_NUM))
				nPos 	:= 0
				nLib	:= 0
				While SC6->(!Eof()) .And. SC6->(C6_FILIAL + C6_NUM) == SC5->(C5_FILIAL + C5_NUM)
					SB1->(DBSETORDER(1))
					If SB1->(DBSEEK(XFILIAL("SB1") + SC6->C6_PRODUTO))
						SC9->(DbSetOrder(1)) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_PRODUTO
						If SC9->(dbSeek(SC6->(C6_FILIAL + C6_NUM + C6_ITEM )))
							While SC6->(C6_FILIAL + C6_NUM + C6_ITEM )==SC9->(C9_FILIAL + C9_PEDIDO + C9_ITEM )
								If Empty(SC9->C9_NFISCAL).and.SC9->C9_BLEST<>' '
									nPeso := SB1->B1_PESO * SC9->C9_QTDLIB
									SB2->(DBSETORDER(1))
									If SB2->(DBSEEK(XFILIAL("SB2") + SC6->(C6_PRODUTO + C6_LOCAL)))
										///									nSaldo := SALDOSB2()
										nSaldo := 	SB2->(B2_QATU-B2_RESERVA+ (If(lConsAClass,0,(B2_QACLASS*-1)))- B2_QEMPSA)
										//// Saldo separado e nใo reservado (Pedidos com separa็ใo iniciada e alterados (nใo existem registros na SC9)  + Saldo reservado pela op็ใo reserva
										nSepNRes:= 	U_AvlSldSep(SC9->C9_PEDIDO ,  SC9->C9_PRODUTO)
										nReser  :=	U_AvlSldRes("" , SC9->C9_PRODUTO)
										///									nReser  :=U_AvlSldRes(SC9->C9_PEDIDO , SC9->C9_PRODUTO)
										///nEspec:= 0 /// 13/03/18 /// U_fAvSLOP(SC9->C9_PEDIDO ,  SC9->C9_PRODUTO)	/// VedXFun --> Quantidade em estoque produzida especificamente para um outro pedido de vendas
										/// nEspec:= U_fAvSLOP(SC9->C9_PEDIDO ,  SC9->C9_PRODUTO) /// Desativado em 05/09/2018 conforme reuniao com Nina/Ademir /// Retornamos em 17/08/18	/// VedXFun --> Quantidade em estoque produzida especificamente para um outro pedido de vendas

										nSaldo-=(nSepNRes+nReser+nEspec)
                                    /*
									nAcum := fGetAcum(SC9->C9_PEDIDO , SC9->C9_ITEM , SC9->C9_PRODUTO)
									If nAcum > 0
										nSaldo -= nAcum
									End
									*/
									Else
										nSaldo := 0
									End

									nPos := aScan(aAlts , {|x| x[1]+x[2]+x[3] == SC9->(C9_PEDIDO + C9_ITEM + C9_PRODUTO)})
									If nPos > 0
										nLib := aAlts[nPos][gdFieldPos("C9_NEWLIB" , oProd:aHeader)]
									Else
										nLib := SC9->C9_QTDLIB
									End

									If !Empty(SC6->C6_OP)
										If Z08->(DBSeek(xFilial("Z08")+cFilAnt+SC6->(C6_NUM+C6_ITEM)))
											cNumOP:="Z08-"+Z08->Z08_OP
										Else
											cNumOP:=SC6->C6_NUMOP
										Endif
									Else
										cNumOP:=SC6->C6_NUMOP
									Endif

									AAdd(oProd:aCols , {SC9->C9_PEDIDO , SC9->C9_ITEM , SC9->C9_PRODUTO , SC9->C9_QTDLIB , nSaldo , If(SC9->C9_BLEST<>' '.and.Empty(SC9->C9_NFISCAL),SC9->C9_QTDLIB,0) ,SB2->B2_RESERVA+SB2->B2_QEMPSA,SC9->C9_VDLIBES ,cNumOP, ;
										nSepNRes,nReser,nEspec,If(nSaldo<0,nSaldo,(nSaldo+If(SC9->C9_VDLIBES$"RT",nReser,0)-SC9->C9_QTDLIB)),SC9->C9_LOCAL,SC9->C9_MTEXRES, .F.})
									///								AAdd(oProd:aCols , {SC9->C9_PEDIDO , SC9->C9_ITEM , SC9->C9_PRODUTO , SC9->C9_QTDLIB , nSaldo , If(SC9->C9_BLEST<>' '.and.Empty(SC9->C9_NFISCAL),SC9->C9_QTDLIB-SC6->C6_QTDENT,0) ,SB2->B2_RESERVA,SC9->C9_VDLIBES , .F.})
								End
								SC9->(dbSkip())
							End
						End
					End
					SC6->(dbSkip())
				End
			End
		End
		If len(oProd:aCols)>0
			aSort(oProd:aCols,,,{|x,y| (x[nPosSALDO]) < (y[nPosSALDO])})
		Endif
		///	aSort(oProd:aCols,,,{|x,y| (x[5]-x[4]) < (y[5]-y[4])})

		oProd:oBrowse:Refresh()
		oProd:Refresh()
		oDlg:Refresh()

	Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Nova Liberacao do estoque.                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSaldoB2()
	**************************
	Local cProduto 	:= oProd:aCols[oProd:Nat][3]

	If !Empty(cProduto)
		SB1->(dbSetOrder(1)) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_PRODUTO
		If SB1->(dbSeek(xFilial("SB1") + cProduto))
			MaViewSB2(SB1->B1_COD)
		End
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a nova liberacao.                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fNovaLib(cNumPed , cItem , cProduto , nQtdNew,cMotExcRes)
	**************************************************************
	Local aLib 		:= {.T.,.F.,.F.,.T.}
	Local cFilPed 	:= xFilial("SC9")

	SC6->(dbSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	SC9->(dbSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	If SC6->(dbSeek(cFilPed + cNumPed + cItem ))
		SC9->(dbSeek(cFilPed + cNumPed + cItem ))
		While (cFilPed + cNumPed + cItem )==SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM)
			If Empty(SC9->C9_NFISCAL)
				nVlrCred := 0
				SC9->(A460Estorna(/*lMata410*/,/*lAtuEmp*/,@nVlrCred))

				///// MaLibDoFat(nRegSC6,nQtdaLib,lCredito,lEstoque,lAvCred,lAvEst,lLibPar,lTrfLocal,aEmpenho,bBlock,aEmpPronto,lTrocaLot,lGeraDCF,nVlrCred,nQtdalib2)
			End

			If(AllTrim(cMotExcRes)<>'')
				RecLock("SC9", .F.)
				SC9->C9_MTEXRES := AllTrim(cMotExcRes)
				SC9->(MsUnlock())
			EndIf

			SC9->(DBSkip())
		End
		MaLibDoFat(SC6->(RecNo()),@nQtdNew,aLib[1],aLib[2],aLib[3],aLib[4],.F.,.F.,/*aEmpenho*/,/*bBlock*/,/*aEmpPronto*/,/*lTrocaLot*/,/*lOkExpedicao*/,@nVlrCred,/*nQtdalib2*/)
		SC6->(MaLiberOk({SC9->C9_PEDIDO},.F.))
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chamada da liberacao de estoque automatica padrao, tem que บฑฑ
ฑฑบ          ณ estar dentro da static function mata455 para quando        บฑฑ
ฑฑบ          ณ chamar a funcao Ma450Processa a mata455 estar na pilha de  บฑฑ
ฑฑบ          ณ chamadas.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function mata455(cPedido,cProgOri,cDatade,cDataAte)
	**********************************************************
	Local cAlias		:= "SC9"
	Local lEnd			:= .F.

	Default cDatade	:=mv_par04
	Default cDataAte:=mv_par05

	Private mv_par01 	:= cPedido
	Private mv_par02 	:= cPedido
	Private mv_par06 	:= cDataAte /// Data de Entrega Ate
	Private mv_par05 	:= cDatade /// Data de Entrega de
	Private mv_par03 	:= '      '
	Private mv_par04 	:= 'ZZZZZZ'
	Private mv_par07 	:= 1
	Private cCadastro	:= ""
	Private CPR3OGORI 	:=""

	Default cProgOri	:="VED170"

//Ma450Proces(cAlias,lAvCred,lAvEst,lEnd,lEmpresa,lAvWMS)

//Conout("ANTES DA CHAMADA DA FUNวรO MATA455 - VED170 - PV "+ cPedido +" - " +TIME())

	Ma450Processa(cAlias , .F. , .T. , @lEnd , Nil , MV_PAR07 == 2 )

//Conout("APOS CHAMADA DA FUNวรO MATA455 - VED170 - PV " + cPedido +" - " +TIME())

	Pergunte(cPr3ogOri,.F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao da alteracao da nova quantidade.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function f170Alt()
	***********************
	Local nPos		:= oProd:Nat
	Local nQtd 		:= &(ReadVar())
	Local nSaldo    := oProd:aCols[nPos][gdFieldPos("B2_QATU" , oProd:aHeader)]
	Local nResPCP   := oProd:aCols[nPos][gdFieldPos("TR_RESERVA" , oProd:aHeader)]
	Local lRet		:= .F.

	If nQtd>0
		If nQtd>(nSaldo+nResPCP)  /// Reserva do PCP realizada por esta rotina nใo deduz para efeito de libera็ใo do estoque
			lRet		:= .F.
			Alert("Saldo insuficiente para esta altera็ใo.")
		Else
			lRet		:= .T.
		Endif
	ElseIf nQtd==0
		lRet		:= .T.
	Else
		lRet		:= .F.
	Endif
//oProd:aCols[nPos][gdFieldPos("C9_NEWLIB" , oProd:aHeader)] := nQtd
//AAdd(aAlts , oProd:aCols[nPos])
//Else
//	Aviso("Aten็ใo!" , "Quantidade nใo permitida!" , {"Fechar"})
//	lRet := .f.
//End

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Pesquisa o pedido de venda.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED170S(oObj)
	***************************
	Local cPesquisa := CriaVar("C5_NUM" , .F.)
	Local cCodCli   := CriaVar("A1_COD" , .F.) + CriaVar("A1_LOJA" , .F.)
	Local cRazao    := CriaVar("A1_NOME" , .F.)
	Local aOpc 		:= {"1-Numero do Pedido" }
	Local cCombo    := space(1)

	oMainWnd:ReadClientCoords()

	oJanPesq:= msDialog():New(0,0,057,365,"Pesquisa",,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
	oPesquisa := TGet():New(10,90,bSetGet(cPesquisa),oJanPesq,90,08,,,,,,,,.T.,,,{||.T.})

	oBotao := TButton():New(10,150,"&Ok",oJanPesq,{|| oJanPesq:End()},30,10,,,,.T.)

	Activate msDialog oJanPesq Centered
	cTmp := substr(cCombo , 1 , 1)

	If cPesquisa != " "
		IndRegua("TMP",cIndex,"C5_NUMERO",,,"Selecionando Registros...")
		Tmp->(dbSeek(AllTrim(cPesquisa),.F.))
		oObj:oBrowse:refresh()
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validando toda as linhas.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTudoOk(aPedidos)
	*********************************
	Local i
	Local nPos		:= 0
	Local nLib 		:= 0
	Local nSaldo	:= 0
	Local lOk		:= .T.

	For i := 1 to len(aPedidos)
		If SC5->(DBSeek(XFilial("SC5") + aPedidos[i][1] ))
			IF SC9->(DBSeek(XFilial("SC9") + SC5->C5_NUM ))
				While SC9->(!EOF()) .And. SC9->(C9_FILIAL + C9_PEDIDO) == SC5->(C5_FILIAL + C5_NUM)
					If SC6->(DBSeek(SC9->(C9_FILIAL + C9_PEDIDO + C9_ITEM) ))
						nPos 	:= aScan(aAlts , {|x| x[1]+x[2]+x[3] == SC9->(C9_PEDIDO + C9_ITEM + C9_PRODUTO)})
						nSaldo  := 0
						If nPos > 0
							nLib := aAlts[nPos][gdFieldPos("C9_NEWLIB" , oProd:aHeader)]
						Else
							nLib := SC9->C9_QTDLIB
						End
						SB1->(DBSETORDER(1))
						If SB1->(DBSEEK(XFILIAL("SB1") + SC6->C6_PRODUTO))
							SB2->(DBSETORDER(1))
							If SB2->(DBSEEK(XFILIAL("SB2") + SC6->(C6_PRODUTO + C6_LOCAL)))
								nSaldo := SALDOSB2()
							End
						End
						If nLib > IIf(nSaldo < 0 , 0 , nSaldo)
							lOk := .F.
							Exit
						End
					End
					SC9->(DBSKIP())
				End
			End
		End
	Next i

	If !lOk
		Aviso('Aten็ใo!' , 'Existem produtos simulados sem saldo e que nใo foram ajustados, favor ajustar os saldos dos produtos!' , {'Fechar'})
	End

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o saldo acumulado da simula็ใo.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGetAcum(cPedido , cItem , cProduto)
	****************************************************
	Local i		:= 0
	Local nAcum := 0

	For i := 1 to len(aSaldos170)
		If aSaldos170[i][1] + aSaldos170[i][2] >= cPedido + cItem
			exit
		End
		If aSaldos170[i][3] == cProduto
			nAcum += aSaldos170[i][4]
		End
	Next i

Return nAcum


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/11/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjusta perguntas da tela de libera็ใo do PCP                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusSX1(cPerg)
	********************************
	Local aArea := GetArea()

	PutSx1(cPerg,"01","Tipos de Pedidos		","","","mv_ch1","N",01,0,1,"C","",""	,"","","mv_par01","Nacionais+Importados","","","","Nacionais","","","Em Analise","","","Todos Pendentes PCP","","","Todos","","",{"Define se lista pedidos com"},{"produtos importados"},{"Sem Filtro=Mostra TODOS os pedidos"})
	PutSx1(cPerg,"02","Pedido de"			,"","","mv_ch2","C",6,0,1,"G","","SC5"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o Pedido Inicial"},{""},{""})
	PutSx1(cPerg,"03","Pedido Ate"			,"","","mv_ch3","C",6,0,1,"G","","SC5"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o Pedido Final"},{""},{""})
	PutSx1(cPerg,"04","Dt.Entrega de"		,"","","mv_ch4","D",08,0,1,"G","",""	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe a Dt.Entrega Incial"},{""},{""})
	PutSx1(cPerg,"05","Dt.Entrega Ate"		,"","","mv_ch5","D",08,0,1,"G","",""	,"","","mv_par05","","","","","","","","","","","","","","","","",{"Informe a Dt.Entrega Final"},{""},{""})
	PutSx1(cPerg,"06","Mercado de Venda De","","","mv_ch6","C",06,0,1,"G","","ZY","","","mv_par06","","","","","","","","","","","","","","","","",{"Informe o Mercado Inicial "},{""},{""})
	PutSx1(cPerg,"07","Mercado de Venda Ate","","","mv_ch7","C",06,0,1,"G","","ZY","","","mv_par07","","","","","","","","","","","","","","","","",{"Informe o Mercado Final"},{""},{""})

	RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/15/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณZera as linhas das grids auxiliares quando muda a linha da  บฑฑ
ฑฑบ          ณgrid principal                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function V170LnOK()
	************************
	Local lRet:=.T.

	oPed:aCols := {}
	oPed:Refresh()

	oProd:aCols := {}
	oProd:Refresh()

	oDlg:Refresh()

Return lRet

/*fLibera
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/15/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLibera o pedido de vendas de estoque (Chama rotina automแtica)ฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLibera(nPos,nOpcao)
	***********************************
	Local i
	Local j :=1
	Local nPosCli	:=gdFieldPos("C5_CLIENTE" , oProd:aHeader)
	Local nPosLCli	:=gdFieldPos("C5_LOJACLI" , oProd:aHeader)
	Local nPosPed	:=gdFieldPos("C6_NUM" , oProd:aHeader)
	Local nPosItem	:=gdFieldPos("C6_ITEM" , oProd:aHeader)
	Local nPosQtd	:=gdFieldPos("C9_QTDLIB" , oProd:aHeader)
	Local nPosQtdNew:=gdFieldPos("C9_NEWLIB" , oProd:aHeader)
	Local nPosProd	:=gdFieldPos("C6_PRODUTO" , oProd:aHeader)
	Local nPosStat	:=gdFieldPos("STATUS" , oMark:aHeader)
	Local nPosBLQ	:=gdFieldPos("TR_BLOQUEI" , oMark:aHeader)
	Local nPosBLQ1	:=gdFieldPos("TR_BLEST" , oMark:aHeader)
	Local nPosBLQ2	:=gdFieldPos("TR_BLIMP" , oMark:aHeader)
	Local nPosLibera:=gdFieldPos("TR_LIBERA" , oMark:aHeader)
	Local nPosOP	:=gdFieldPos("C6_NUMOP" , oProd:aHeader)
	Local nPosItens:=gdFieldPos("TR_ITENS" , oMark:aHeader)
	Local nPosMTEXRE:=gdFieldPos("C9_MTEXRES" , oProd:aHeader)
	Local nPosTES   :=gdFieldPos("C6_CF" , oProd:aHeader)
	Local aItensPend
	Local lValReserva:= SuperGetMV("VD_VRES170",.F.,.T.)
	Local nContinua:=.T.
	Local lParcial:=.F.
	Local lRetTrans:=.F.
	Local lValMOTEXC:=.F.
	Local IsSAC     := .F.
	Local nY        := 0

	Private l103Auto   := .F.

	lValMOTEXC:=SuperGetMV("VD170VMTEX",.F.,.F.)

	Default nPos	:=oMark:oBrowse:nAt
	Default nOpcao	:=1

	If oMark:aCols[nPos][nPosBLQ]<>0

		SC5->(DBSetOrder(1))
		SC2->(DBSetOrder(1))
		SC5->(DBSeek(xFilial("SC5")+oProd:aCols[1][nPosPed]))
		SA1->(DBSetOrder(1))
		SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))

		If(lValMOTEXC)

			While(j<=len(oProd:aCols))

				SC9->(dbSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
				SC9->(dbSeek(xFilial("SC9")+oProd:aCols[1][nPosPed]+oProd:aCols[j][nPosItem]))
				If((oProd:aCols[j][nPosMTEXRE]=='' .or. Empty(oProd:aCols[j][nPosMTEXRE])) .and. (oProd:aCols[j][nPosQtdNew]<> SC9->C9_QTDLIB ))
					Aviso("Planejamento de Pedidos","O campo 'Nova libera็ใo' do produto '"+AllTrim(oProd:aCols[j][nPosProd])+"' foi alterado. Preencha o campo 'Mt. Exc. Res' com o motivo da exclusใo do resํduo.",{"Ok"})
					RETURN
				EndIf
				j+=1
			EndDo

		EndIf

		If SA1->A1_EST=="EX" .and. !Empty(SA1->A1_IDIOMA)
			For i:=1 to len(oProd:aCols)
				If !Empty(oProd:aCols[i][nPosOP])
					SC2->(DBSeek(xFilial("SC2")+oProd:aCols[i][nPosOP]))
					If SC2->C2_QUJE<oProd:aCols[i][nPosQtdNew]
						If !(Aviso("Item com OP Especifica","O produto "+oProd:aCols[i][nPosProd]+" possui OP especifica para este pedido que ainda nใo foi totalmente apontada, deseja continuar com a libera็ใo?",{"SIM","NรO"}))==1
							Return
						Endif
					Endif
				Endif
			Next i
		Endif

//	Conout("ANTES DO BEGIN TRANSACTION A CHAMADA DA FUNวรO MATA455 - VED170 - PV "+ oProd:aCols[1][nPosPed] +" - " +TIME())

		Begin Transaction

			If nOpcao==2
				SC5->(DBSetOrder(1))
				If SC5->(DBSeek(xFilial("SC5")+oProd:aCols[1][nPosPed]))
					Reclock("SC5",.F.)
					SC5->C5_TIPLIB:="1"
					SC5->(MSUnlock())
				Endif
			Endif

//	Conout("PONTO 1 "+Time())

			For i:=1 to len(oProd:aCols)
				If oProd:aCols[i][nPosQtd]<>oProd:aCols[i][nPosQtdNew]
					fNovaLib(oProd:aCols[i][nPosPed] , oProd:aCols[i][nPosItem] , oProd:aCols[i][nPosProd] , oProd:aCols[i][nPosQtdNew],oProd:aCols[i][nPosMTEXRE])
					///	fNovaLib(cNumPed , cItem , cProduto , nQtdNew)
					If nOpcao<>2   /// Libera parcial
						lParcial:=.T.
					Endif
				Endif
			Next i

			Pergunte("VED170",.F.)

			//// Chamar libera็ใo automแtica de todo pedido

//	Conout("PONTO 2 "+Time())

			mata455(oProd:aCols[1][nPosPed])  /// Fun็ใo Statica para chamada da fun็ใo padrใo

			If lValReserva.and.!fVerReserva(oProd:aCols[1][nPosPed])
				DisarmTransaction()
				Aviso("Problemas na Libera็ใo","Nใo foi possํvel liberar os itens do pedido. Verifique os saldos disponํveis e repita a opera็ใo!",{"Voltar"})
				//Return
				lRetTrans:=.T.
	/*Else
		u_LibDcSaas() //Chama integra็ใo do WMS Saas*/
	Endif

//	Conout("PONTO 3 "+Time())
	
	If nOpcao==1 .and. fCheckLib(oProd:aCols[1][nPosPed])
		oMark:aCols[oMark:oBrowse:nAt][nPosStat]:="BR_VERDE"
		oMark:aCols[oMark:oBrowse:nAt][nPosBLQ]:=0
		oMark:aCols[oMark:oBrowse:nAt][nPosBLQ1]:=0
		oMark:aCols[oMark:oBrowse:nAt][nPosBLQ2]:=0
		oMark:aCols[oMark:oBrowse:nAt][nPosBLQ2]:=0
		oMark:aCols[oMark:oBrowse:nAt][nPosLibera]:=oMark:aCols[oMark:oBrowse:nAt][nPosItens]
		oMark:oBrowse:Refresh()
	ElseIf nOpcao==2.and. fVerLib(oProd:aCols[1][nPosPed])
		oMark:aCols[oMark:oBrowse:nAt][nPosStat]:="BR_LARANJA"
		//		oMark:aCols[oMark:oBrowse:nAt][nPosBLQ]:=0
		//		oMark:aCols[oMark:oBrowse:nAt][nPosBLQ1]:=0
		//		oMark:aCols[oMark:oBrowse:nAt][nPosBLQ2]:=0
		//		oMark:aCols[oMark:oBrowse:nAt][nPosBLQ2]:=0
		//		oMark:aCols[oMark:oBrowse:nAt][nPosLibera]:=oMark:aCols[oMark:oBrowse:nAt][nPosItens]
		oMark:oBrowse:Refresh()
	Else
		DisarmTransaction()
		Aviso("Problemas na Libera็ใo","Nใo foi possํvel liberar os itens do pedido. Verifique os saldos disponํveis e repita a opera็ใo!",{"Voltar"})
		//Return
		lRetTrans:=.T.
	Endif

///	Conout("PONTO 4 "+Time())
	
	If nOpcao==2 .and. lRetTrans=.F.
		SC5->(DBSetOrder(1))
		If SC5->(DBSeek(xFilial("SC5")+oProd:aCols[1][nPosPed]))
			Reclock("SC5",.F.)
			SC5->C5_TIPLIB:="2"
			SC5->(MSUnlock())
		Endif
	Endif

///	Conout("PONTO 5 "+Time())
	If(lRetTrans=.F.)
		U_VDVerSC9(oProd:aCols[1][nPosPed],.T.)
	EndIf

	End Transaction

///	Conout("APOS END TRANSACTION A CHAMADA DA FUNวรO MATA455 - VED170 - PV "+ oProd:aCols[1][nPosPed] +" - " +TIME())
	
	MsUnlockAll()

	If(lRetTrans)
	 	Return
	EndIF

	If lParcial
		 fGeraEmail(oProd:aCols[1][nPosPed])

		For nY := 1 to Len(oProd:aCols)
			If oProd:aCols[nY][Len(oProd:aCols[nY])]

				If Alltrim(oProd:aCols[nY][Len(nPosTES)]) == '6949' .Or. Alltrim(oProd:aCols[nY][Len(nPosTES)] == '5949')
					If lSAC := .T.
					 	fGeraEmail(oProd:aCols[nY][nPosPed], lSAC)
					ENdif 
				ENdif 

			ENdif 
		NExt  nY

	

	Endif

  
	
	If oMark:aCols[oMark:oBrowse:nAt][nPosStat]=="BR_VERDE"
		aItensPend:=U_fVerPend(oProd:aCols[1][nPosPed])
		If len(aItensPend)>0
			U_VEDX121E(SC5->C5_NUM, aItensPend,.T.)
		Endif
	Endif
	
Else
	Alert("Pedido jแ liberado")
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se ainda constam items bloqueados para o pedido    บฑฑ
ฑฑบ          ณap๓s chamada da rotina automแtica                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fCheckLib(cPedido,lVerLib)
	******************************************
	Local lRet:=.F.
	Local cQuery

	cQuery := " SELECT C9_PEDIDO, C9_ITEM "
	cQuery += " FROM "+RetSqlTab("SC9")
	cQuery += " WHERE "+RetSqlFil("SC9")
	cQuery += " 			AND C9_PEDIDO='"+cPedido+"' "
	cQuery += " 			AND C9_NFISCAL=' ' "
	cQuery += " 			AND C9_BLEST<>' ' "
	cQuery += " 			AND C9_VDLIBES NOT IN ('X','Z','T') "
	cQuery += " 			AND "+RetSqlDel("SC9")

	If Select("TMP4") <> 0
		TMP4->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP4",.T.,.F.)

	lRet:=TMP4->(Eof())

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAltera status dos pedidos marcados para analise posterior   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEnvAnalise()
	*****************************

	If Aviso("Confirma็ใo","Alterar status dos pedidos marcados para EM ANALISE?",{"Sim","Nao"})==1
		MsgRun("Aguarde, alterando status dos pedidos selecionados...",,{||  fConfAnali() })
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณMicrosiga           บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function  fConfAnali()
	*****************************
	Local nPosPed :=gdFieldPos("C5_NUM" , oMark:aHeader)
	Local nPosMark:=gdFieldPos("OK" , oMark:aHeader)
	Local nPosStatus:=gdFieldPos("STATUS" , oMark:aHeader)
	Local i
	Local cPedido

	For i:=1 to len(oMark:aCols)
		If oMark:aCols[i][nPosMark]=="LBOK"
			cPedido:=oMark:aCols[i][nPosPed]
			SC9->(DBSetOrder(1))
			SC9->(DBSeek(xFilial("SC9")+cPedido))
			While SC9->(!Eof()) .and. SC9->C9_PEDIDO==cPedido .and. xFilial("SC9")==SC9->C9_FILIAL
				If Empty(SC9->C9_NFISCAL)
					Reclock("SC9",.F.)
					SC9->C9_VDLIBES:=If(SC9->C9_VDLIBES$"/Z/X/","X","A")
					SC9->(MSUnlock())
				Endif
				SC9->(DBSkip())
			End
			oMark:aCols[i][nPosMark]:="LBNO"
			oMark:aCols[i][nPosStatus]:="BR_AZUL"
		Endif
	Next i

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processa o cancelamento da libera็ใo do pedido             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEstornaLib()
	*****************************
	Local nPosPed :=gdFieldPos("C6_NUM" , oPed:aHeader)
	Local nPosSTS :=gdFieldPos("TR_STATUS" , oPed:aHeader)
	Local cPedido:=oPed:aCols[oPed:oBrowse:nAt][nPosPed]

	If !Empty(cPedido)
		If Subs(oPed:aCols[oPed:oBrowse:nAt][nPosSTS],1,1)=="S"  /// "Separado"
			Alert("Pedidos com processo de separa็ใo iniciado nใo podem ser cancelados")
		ElseIf 	Aviso("Confirma็ใo","Deseja o cancelamento da libera็ใo do pedido "+cPedido+"?",{"Sim","Nao"})==1
			MsgRun("Aguarde, cancelando libera็๕es do pedido "+cPedido+"...",,{||fCancelLib(cPedido)} )
			MsgRun("Aguarde, listando Produtos...",,{||  fListProd() })
			MsgRun("Aguarde, listando Pedidos...",,{||fListPed()} )
		Endif
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/26/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCancela libera็ใo de pedidos                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCancelLib(cNumPed)
	***********************************

	SC6->(dbSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	If SC6->(dbSeek(xFilial("SC6")+ cNumPed  ))

		While SC6->(!Eof()) .And. SC6->(C6_Filial+C6_Num)==xFilial("SC6")+cNumPed

			SC9->(dbSetOrder(1)) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN
			SC9->(dbSeek(xFilial("SC9")+SC6->(C6_Num+C6_Item)))

			While SC9->(!Eof()) .And. SC9->(C9_Filial+C9_Pedido+C9_Item) == SC6->(C6_Filial+C6_Num+C6_Item)
				If Empty(SC9->C9_NFiscal)
					MaAvalSC9("SC9",6)
					If AllTrim(SC9->C9_BLEST) == "03"
						RecLock("SC9",.F.)
						SC9->C9_BLEST := "02"
						MsUnLock("SC9")
					EndIf
				End
				SC9->(dbSkip())
			End
			SC6->(DBSkip())
		End
		MSUnlockAll()
	End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/15/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLibera o pedido de vendas de estoque (Chama rotina automแtica)ฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLibParc()
	**************************
	Local i
	Local nPosPed	:=gdFieldPos("C6_NUM" , oProd:aHeader)
	Local nPosItem	:=gdFieldPos("C6_ITEM" , oProd:aHeader)
	Local nPosQtd	:=gdFieldPos("C9_QTDLIB" , oProd:aHeader)
	Local nPosQtdNew:=gdFieldPos("C9_NEWLIB" , oProd:aHeader)
	Local nPosProd	:=gdFieldPos("C6_PRODUTO" , oProd:aHeader)
	Local nPosStat	:=gdFieldPos("STATUS" , oMark:aHeader)
	Local nPosBLQ	:=gdFieldPos("TR_BLOQUEI" , oMark:aHeader)
	Local nPosSld	:=gdFieldPos("B2_QATU" , oProd:aHeader)
	Local nPosMTEXRE:=gdFieldPos("C9_MTEXRES" , oProd:aHeader)

	If oMark:aCols[oMark:oBrowse:nAt][nPosBLQ]<>0

		Begin Transaction

			For i:=1 to len(oProd:aCols)
				If oProd:aCols[i][nPosQtd]<>oProd:aCols[i][nPosQtdNew]
					fNovaLib(oProd:aCols[i][nPosPed] , oProd:aCols[i][nPosItem] , oProd:aCols[i][nPosProd] , oProd:aCols[i][nPosQtdNew],oProd:aCols[i][nPosMTEXRE])
				Endif
			Next i

			Pergunte("VED170",.F.)

			mata455(oProd:aCols[1][nPosPed])  /// Fun็ใo Statica para chamada da fun็ใo padrใo

			If fCheckLib(oProd:aCols[1][nPosPed])
				oMark:aCols[oMark:oBrowse:nAt][nPosStat]:="BR_VERDE"
				oMark:aCols[oMark:oBrowse:nAt][nPosBLQ]:=0
				oMark:aCols[oMark:oBrowse:nAt][nPosBLQ1]:=0
				oMark:aCols[oMark:oBrowse:nAt][nPosBLQ2]:=0
				oMark:aCols[oMark:oBrowse:nAt][nPosBLQ2]:=0
				oMark:aCols[oMark:oBrowse:nAt][nPosLibera]:=oMark:aCols[oMark:oBrowse:nAt][nPosItens]
				oMark:oBrowse:Refresh()
			Else
				DisarmTransaction()
				Aviso("Problemas na Libera็ใo","Nใo foi possํvel liberar os itens do pedido. Verifique os saldos disponํveis e repita a opera็ใo!",{"Voltar"})
			Endif

			oMark:aCols[oMark:oBrowse:nAt][nPosStat]:="BR_LARANJA"
			oMark:oBrowse:Refresh()

		End Transaction

		MSUnlockAll()

	/*  Retirado conforme defini็ใo "Apenas pedidos com saldo em estoque seguem viagem"
	
	//// Chamada libera็ใo manual de todo pedido
	
	For i:=1 to len(oProd:aCols)
	SC9->(DBSetorder(1))
	SC9->(DBseek(xFilial("SC9")+oProd:aCols[i][nPosPed]+oProd:aCols[i][nPosItem]))
	While SC9->(!EOF()) .And. SC9->C9_FILIAL = SC6->C6_FILIAL .And. SC9->C9_PEDIDO == oProd:aCols[i][nPosPed] .And. SC9->C9_ITEM == oProd:aCols[i][nPosItem]
	If Empty(SC9->C9_BLCRED) .and. SC9->C9_VDLIBES<>'S'  .And. Empty(SC9->C9_NFISCAL)
	If oProd:aCols[i][nPosSld]>=oProd:aCols[i][nPosQtdNew].and.!Empty(SC9->C9_BLEST)
	a450Grava(1,.F.,.T.,Nil,{})
	Endif
	If SC9->C9_VDLIBES<>"X".and.SC9->C9_VDLIBES<>"A"  /// Pedido ainda nใo estava em Anแlise
	Reclock("SC9",.F.)
	SC9->C9_VDLIBES:=If(SC9->C9_VDLIBES=="Z","X","A")
	SC9->(MSUnlock())
	Endif
	Endif
	SC9->(DBSkip())
	End
	
	Next i
	*/

	Else
		Alert("Pedido jแ liberado")
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/17/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD170LEG
	*********************
	Local aSituacoes := {}

	aAdd(aSituacoes,{"BR_VERDE"   	,OemToAnsi("Pedido Liberado para Expedicao")})
	aAdd(aSituacoes,{"BR_PRETO"		,OemToAnsi("Pedido com Itens pendentes")})
	aAdd(aSituacoes,{"BR_AMARELO"	,OemToAnsi("Pedido com Itens pendentes (Importados)")})
	aAdd(aSituacoes,{"BR_LARANJA"	,OemToAnsi("Pedido Liberado Parcial pelo PCP")})
	aAdd(aSituacoes,{"BR_AZUL"		,OemToAnsi("Pedido em Anแlise do PCP")})
	aAdd(aSituacoes,{"BR_PINK"		,OemToAnsi("Pedido Com Saldo e nใo liberado")})
	aAdd(aSituacoes,{"BR_MARROM"	,OemToAnsi("Pedido Impresso na Expedi็ใo")})
	aAdd(aSituacoes,{"BR_CINZA"		,OemToAnsi("Pedido Com Itens Separados na Expedi็ใo")})
	aAdd(aSituacoes,{"BR_VERMELHO"	,OemToAnsi("Pedido Faturado")})
	aAdd(aSituacoes,{"BR_VERDE_ESCURO"	,OemToAnsi("Pedido Faturado com RESIDUOS pendentes")})
	aAdd(aSituacoes,{"BR_VIOLETA"	,OemToAnsi("Pedido com Dt.Entrega Futura")})
	aAdd(aSituacoes,{"BR_BRANCO"	,OemToAnsi("Pedido com Reserva")})
	aAdd(aSituacoes,{"BR_CANCEL"	,OemToAnsi("Liberado Parcial")})
	aAdd(aSituacoes,{"BR_MARRON_OCEAN"	,OemToAnsi("Totalizador")})

	BrwLegenda("Analise de Pedidos Pedidos","Legenda",aSituacoes)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณMicrosiga           บ Data ณ  08/18/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta ao produto                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MT010F4()
	*************************
	Local nPosProd	:=gdFieldPos("C6_PRODUTO" , oProd:aHeader)
	Local cProduto

	If Len(oProd:aCols)>0
		cProduto	:=oProd:aCols[oProd:oBrowse:nAt][nPosProd]
		If !Empty(cProduto)

			SB1->(DBSetOrder(1))
			SB1->(DBSeek(xFilial("SB1")+cProduto))

			MaViewSB2(SB1->B1_COD)

		Endif
	Endif
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/22/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa pedidos de venda na grid                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD170Pesq()
	**************************
	Local cPesquisa := CriaVar("C5_NUM" , .F.)
	Local nPosPed :=gdFieldPos("C5_NUM" , oMark:aHeader)
	Local aOpc 		:= {"1-Numero do Pedido" }
	Local cCombo    := space(1)
	Local nPos		:=0
	oMainWnd:ReadClientCoords()

	oJanPesq:= msDialog():New(0,0,057,365,"Pesquisa",,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
	oPesquisa := TGet():New(10,90,bSetGet(cPesquisa),oJanPesq,90,08,,,,,,,,.T.,,,{||.T.})

	oBotao := TButton():New(10,150,"&Ok",oJanPesq,{|| oJanPesq:End()},30,10,,,,.T.)

	Activate msDialog oJanPesq Centered
	cTmp := substr(cCombo , 1 , 1)

	If cPesquisa != " "
		nPos := aScan(oMark:aCols , {|x| x[nPosPed] == cPesquisa })
		If nPos<>0
			oMark:oBrowse:nAt:=nPos
			oMark:oBrowse:refresh()
		Else
			Alert("Pedido nใo encontrado!")
		Endif
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/26/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณReavalia estoques dos pedidos em tela                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD170Reav()
	***************************
	Local nPosPed 	:=gdFieldPos("C5_NUM" , oMark:aHeader)
	Local nPosSaldoG:=gdFieldPos("TR_BLEST" , oMark:aHeader)  /// Itens sem saldo Geral
	Local nPosSaldoI:=gdFieldPos("TR_BLIMP" , oMark:aHeader)  /// Itens sem saldo Importados

	Local nPosStat	:=gdFieldPos("STATUS" , oMark:aHeader)
	Local nPosBLQ	:=gdFieldPos("TR_BLOQUEI" , oMark:aHeader)
	Local nPosBLQ1	:=gdFieldPos("TR_BLEST" , oMark:aHeader)
	Local nPosBLQ2	:=gdFieldPos("TR_BLIMP" , oMark:aHeader)
	Local nPosLibera:=gdFieldPos("TR_LIBERA" , oMark:aHeader)
	Local nPosItens:=gdFieldPos("TR_ITENS" , oMark:aHeader)

	Local c

	If Pergunte("VED170",.T.)

		MsgRun("Aguarde, selecionando pedidos...",,{||VED170Stru(2)} )  /// Atualiza tela jแ com novas regras estabelecidas

		MsgRun("Aguarde, reclassificando itens importados...",,{||VED170ClaI()} )

		MsgRun("Aguarde, selecionando pedidos...",,{||VED170Stru(2)} )  /// Atualiza tela jแ com novas regras estabelecidas

		For c:=1 to len(oMark:aCols)
			If  oMark:aCols[c][nPosSaldoG]==0 .or. oMark:aCols[c][nPosSaldoG]==oMark:aCols[c][nPosSaldoI]

				mata455(oMark:aCols[c][nPosPed])  /// Fun็ใo Statica para chamada da fun็ใo padrใo

				If fCheckLib(oMark:aCols[c][nPosPed])
					oMark:aCols[oMark:oBrowse:nAt][nPosStat]:="BR_VERDE"
					oMark:aCols[oMark:oBrowse:nAt][nPosBLQ]:=0
					oMark:aCols[oMark:oBrowse:nAt][nPosBLQ1]:=0
					oMark:aCols[oMark:oBrowse:nAt][nPosBLQ2]:=0
					oMark:aCols[oMark:oBrowse:nAt][nPosBLQ2]:=0
					oMark:aCols[oMark:oBrowse:nAt][nPosLibera]:=oMark:aCols[oMark:oBrowse:nAt][nPosItens]
					oMark:oBrowse:Refresh()
				Endif

			Endif
		Next c

		MsgRun("Aguarde, selecionando pedidos...",,{||VED170Stru(2)} )  /// Atualiza tela listando apenas pedidos pendentes

		oMark:oBrowse:Refresh()

	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/30/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณReclassifica os itens como importados e nacionais conforme  บฑฑ
ฑฑบ          ณregras definidas pelo PCP                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function VED170ClaI()
	****************************
	Local nPosPed 	:=gdFieldPos("C5_NUM" , oMark:aHeader)
	Local cPedido
	Local c
	Local lImport
	SC9->(DBSetOrder(1))
	For c:=1 to len(oMark:aCols)
		cPedido:=oMark:aCols[c][nPosPed]
		If SC9->(DBSeek(xFilial("SC9")+cPedido))
			While SC9->(!Eof()) .and. SC9->C9_PEDIDO==cPedido .and. xFilial("SC9")==SC9->C9_FILIAL
				If Empty(SC9->C9_NFISCAL)
					lImport:=U_fVDProdI(SC9->C9_PRODUTO)
					If lImport.and. SC9->C9_VDLIBES$"/A/N/"
						Reclock("SC9",.F.)
						SC9->C9_VDLIBES:=If(SC9->C9_VDLIBES=="A","X","Z")
						SC9->(MSUnlock())
					ElseIf !lImport.and. SC9->C9_VDLIBES$"/X/Z/"
						Reclock("SC9",.F.)
						SC9->C9_VDLIBES:=If(SC9->C9_VDLIBES=="X","A","N")
						SC9->(MSUnlock())
					Endif
				Endif
				SC9->(DBSkip())
			End
		Endif
	Next c

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  09/13/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao de OP por vendas                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGeraOP()
	*************************
	Local i
	Local nPosPed	:=gdFieldPos("C6_NUM" , oProd:aHeader)
	Local nPosItem	:=gdFieldPos("C6_ITEM" , oProd:aHeader)
	Local nPosProd	:=gdFieldPos("C6_PRODUTO" , oProd:aHeader)
	Local nPosOP	:=gdFieldPos("C6_NUMOP" , oProd:aHeader)
	Local nPos		:=oProd:oBrowse:nAt

	VED170OP(oProd:aCols[nPos][nPosPed],oProd:aCols[nPos][nPosItem])
	fListProd()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  09/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera็ใo de OP por Vendas                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function VED170OP(cPed,cItem)
	************************************
	Local i 		  	:= 0
	Local nRecno      	:= 0
	Local n				:= 0
	Local lPri			:=.T.
	Local lContinua		:=.F.
	Local cFiltro
	Local cNumOPAux
	Private aSav651   	:= Array(26)
	Private cCondicao 	:= ' C6_FILIAL == "' + XFILIAL("SC6") + '"  '
	Private aCnum     	:= Array(2)
	Private _aPe       	:= {}
	Private lConsTerc	:= .F.
	Private lconsNpt    := .F.
	Private lMata712	:= .F.
	Private aOpc1	    := {}
	Private aOpc7	    := {}
	Private aDataOpc1   := {}
	Private aDataOpc7   := {}
	Private	lProj711 	:= .F.
	Private aIndSC2  	:= {}
	Private bFilBrw  	:= {|| NIL}
	Private nSaldo 		:= 0
	Private l650Auto   	:= .F.
	Private lMult650 	:= GetNewPar("MV_MULT650",.F.)
	Private LZRHEADER	:= .F.
	Private INCLUI		:= .T.
	Private aVD171OPS	:={}
	Private lVD171Z08	:=.F.
	Private aLotesusado :={}
	Private AALTSALDO   :={}
	DBSelectArea("SC6")
	Private cMark			:= GetMark()
	Private lPCPA107	:=.F.   /// Chamada pelo MRP Multifiliais (PCPA107)
	Private aOPOPC		:= {}
	Private AOPC7LOCAL	:= {}
	Private l651Auto 	:= .T.  //Incluido para tratar erro 12.1.25
	Private aPedAut     := {}   //Incluido para tratar erro 12.1.25
	Private oMarkBrw
	Private aSAV650:=Array(20) //Incluido para tratar erro 12.1.25

	SC5->(DBSETORDER(1))
	If SC5->(DBSEEK(XFILIAL('SC5') + cPed))

		cNumOPAux := GetNumSC2()

		Pergunte("MTA651",.F.)

		aSav651 := Array(26)
		aSav651[01] := 1 									//Mostra pedido com OP - Sim
		aSav651[02] := 1 									//Produto sem estrutura gera - Nenhum
		aSav651[03] := SC5->C5_CLIENTE 						//Do cliente
		aSav651[04] := SC5->C5_CLIENTE 						//Ate o cliente
		aSav651[05] := criaVar("B1_COD" , .F.) 				//Do Produto
		aSav651[06] := "ZZZZZZZZZZZZ"          				//Ate o produto
		aSav651[07] := stod('20090101')  					//Da data de entrega
		aSav651[08] := stod('20491231')  					//Ate a entrega
		aSav651[09] := criaVar("F4_CODIGO" , .F.) 			//Da Tes
		aSav651[10] := "ZZZ"   								//Ate A tes
		aSav651[11] := 1									//Considerar armazem padrao - Sim
		aSav651[12] := 2 									//Liberar Bloqueio de credito - Nao
		aSav651[13] := cNumOPAux								//Numero Inicial OP
		aSav651[14] := SC5->C5_NUM                          //Do Pedido
		aSav651[15] := SC5->C5_NUM                          //Ate o pedido
		aSav651[16] := "  "									//Do armazem
		aSav651[17] := "ZZ"                                 //Ate o armazem
		aSav651[18] := 1									//Avalia Pedido de Venda - Individualmente
		aSav651[19] := 1									//Quantidade da gera็ใo Ops e Scs - LE padrao
		aSav651[20] := 1                                    //Mostra apenas PV liberado de credito - Sim
		aSav651[21] := 1									//Cons. Saldos de Armazens
		aSav651[22] := 2									//Exibe PV. c/ Fat. Parcial
		aSav651[23] := 1									//Avaliar os PVs Priorizando
		aSav651[24] := 1									//Considera Est. Seguran็a
		aSav651[25] := 2									//Considera Qtd. Liberada do Pedido
		aSav651[26] := 2									//Considera Est. Seguran็a do pI

		SC6->(DBSETORDER(1))

		If SC6->(DBSEEK(XFILIAL("SC6") + cPed  ))
			nRecno:=	SC6->(Recno())

		/*
		While SC6->C6_NUM==cPed .and. SC6->(!Eof())
		If Empty(SC6->C6_NUMOP)
		If lPri
		lPri:=.F.
		Endif
		Reclock("SC6" , .F.)
		SC6->C6_OK := cMark
		SC6->(msUnlock())
		Endif
		SC6->(DBSkip())
		End
		
		If lPri
		Alert("Nใo existem itens pendentes para gera็ใo de OP do pedido selecionado! Verifique...")
		Else
		*/
			aCampos:={}

			AADD(aCampos,{ "C6_OK"		 	,, ""		, ""})
			AADD(aCampos,{ "C6_NUM" 		,, "Pedido"	, ""})
			AADD(aCampos,{ "C6_ITEM" 		,, "Item"	, ""})
			AADD(aCampos,{ "C6_PRODUTO" 	,, "Produto", ""})
			AADD(aCampos,{ "C6_QTDVEN"		,, "Quantidade"	, ""})

			oMainWnd:ReadClientCoords()
			oDlgOP := MSDialog():New(oMainWnd:nTop+125,oMainWnd:nLeft+5,oMainWnd:nBottom-60,oMainWnd:nRight-10,"Sele็ใo de Pedidos para Geracao da OP",,,.F.,,,,,oMainWnd,.T.,,,.F.)
			oDlgOP:lMaximized := .T.
			oDlgOP:lEscClose  := .F.

			oPnlCliOP := TPanel():New(1,1,,oDlgOP,,.T.,.F.,,,1,40,,)
			oPnlCliOP:Align := CONTROL_ALIGN_ALLCLIENT

			oPnlBotOP := TPanel():New(1,1,,oDlgOP,,.T.,.F.,,,1,30,,)
			oPnlBotOP:Align := CONTROL_ALIGN_BOTTOM

			cCondicao+="  .and. C6_NUM='"+cPed+"' .and. C6_NUMOP=' ' .and. C6_OP<>'05' .and. C6_QTDENT<C6_QTDVEN .and. C6_BLQ=' '  "

			dbSelectArea("SC6")
			dbSetOrder(1)
			dbSetFilter({||&cCondicao},cCondicao)

			oBrowOP := MsSelect():New("SC6","C6_OK","",aCampos,.T.,@cMark,{60,5,5,400},,,oPnlCliOP)
			oBrowOP:oBrowse:Align      := CONTROL_ALIGN_ALLCLIENT

			TButton():New(05,005,"Sair"		,oPnlBotOP,{|| lContinua:=.f., oDlgOP:End()},30,17,,,,.T.)
			TButton():New(05,040,"Confirma" ,oPnlBotOP,{|| lContinua:=.t., oDlgOP:End()},50,17,,,,.T.)

			Activate MSDialog oDlgOP Centered On Init oBrowOP:oBrowse:Refresh()

			If lContinua
				///			A650GeraOP(@lEnd,cAlias,cCampo,nOpcE,cMarca,lInverte)

				fAjustSX12("MT650OPP")

				Pergunte("MT650OPP",.T.)

				Pergunte("MTA651",.F.)

				A650PedAut(cCondicao) //Incluido para evitar erros da rotina MATA650C na 12.1.25

				MsgRun("Aguarde, gerando OPs...",,{||A650GERAOP(.F. , "SC6" , nRecno , 2 , ThisMark() , ThisInv())}) //gerando as ops por venda de pedidos marcados.

				MsgRun("Aguarde, atualizado almoxarifado das OPs..",,{||AtuLocalOp(cPed)})

				SC6->(dbClearFilter())

				If Len(aVD171OPS)>0
					U_VED114B()
				ElseIf !lVD171Z08
					Alert("Nใo foram geradas OPs para os pedidos selecionados. Verifique os saldos em estoque e entradas previstas para os produtos!")
				Endif

				If lVD171Z08
					Alert("Foram geradas necessidades de produ็ใo na filial 03 para os pedidos selecionados. Verifique a programa็ใo de produ็ใo da filial para os pedidos selecionados!")
				Endif

			Endif

			Pergunte("VED170",.F.)
		EndIf
	Endif

	SC6->(dbClearFilter())

Return

/*/{Protheus.doc} AtuLocalOp
	(Fun็ใo para alterar o armazem das OPs do pedido repassado no parโmetro para o armaz้m do parโmetro VDMT681ALM)
	@type  Static Function
	@author Willian Wamser
	@since 16/01/2025
	@version 1.0.0
	@param cPedido, String, c๓digo do pedido
/*/
Static Function AtuLocalOp(cPedido)

	Local cQuery:=""
	Local cUpdate:=""
	Local lAtivo:=SUPERGETMV("VDMT681ATI",.F.,.F.)
	Local cArmParame:=""
	Local nStatusDel:=0

	If(lAtivo)

		cQuery+=" SELECT "
		cQuery+=" 	C2_NUM+C2_ITEM+C2_SEQUEN OP, "
		cQuery+=" 	C2_PRODUTO, "
		cQuery+=" 	SB1.B1_TIPO, "
		cQuery+=" 	SB1.B1_LOCPAD, "
		cQuery+=" 	C2_LOCAL, "
		cQuery+=" 	SC2.R_E_C_N_O_ RECNO "
		cQuery+=" FROM "
		cQuery+=" 	"+RetSqlName("SC2")+" SC2 "
		cQuery+=" 		INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = SC2.C2_PRODUTO  AND SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB1.D_E_L_E_T_<>'*'"
		cQuery+=" WHERE "
		cQuery+=" 	SC2.D_E_L_E_T_<>'*' "
		cQuery+=" 	AND "
		cQuery+=" 	SC2.C2_PEDIDO='"+cPedido+"' "
		cQuery+=" 	AND "
		cQuery+=" 	SC2.C2_FILIAL='"+xFilial("SC2")+"' "

		If Select("QSC2LOCAL") <> 0
			QSC2LOCAL->(dbCloseArea())
		EndIf

		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSC2LOCAL",.T.,.F.)

		While QSC2LOCAL->(!Eof())

			If(QSC2LOCAL->C2_LOCAL<>cArmParame .and. QSC2LOCAL->B1_TIPO=="PA")

				cArmParame:=AllTrim(SuperGetMV("VDMT681ALM",.F.,QSC2LOCAL->B1_LOCPAD))

				cUpdate+=" UPDATE "
				cUpdate+=" 	"+RetSqlName("SC2")+" "
				cUpdate+=" SET "
				cUpdate+=" 	C2_LOCAL='"+cArmParame+"' "
				cUpdate+=" WHERE "
				cUpdate+=" 	R_E_C_N_O_='"+cValToChar(QSC2LOCAL->RECNO)+"' "

				nStatusDel := TCSqlExec(cUpdate)

				if (nStatusDel < 0)
					//conout("TCSQLError() " + TCSQLError())
					FWLogMsg("INFO", /*cTransactionId*/, "VED170", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
				endif

			EndIf
			cUpdate:=""
			QSC2LOCAL->(DBSkip())
		EndDo

	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  09/15/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza o saldo em tela do produto selecionado na grid     บฑฑ
ฑฑบ          ณEste saldo ้ informativo para o usuแrio pois no momento da  บฑฑ
ฑฑบ          ณlibera็ใo do estoque via rotina automแtica o saldo ้ novamen-ฑฑ
ฑฑบ          ณte avaliado pela rotina automแtica mata455                  -ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fAtuSaldo()
	***************************
	Local nPosPed	:=gdFieldPos("C6_NUM" , oProd:aHeader)
	Local nPosItem	:=gdFieldPos("C6_ITEM" , oProd:aHeader)
	Local nPosProd	:=gdFieldPos("C6_PRODUTO" , oProd:aHeader)
	Local nPosSaldo	:=gdFieldPos("B2_QATU" , oProd:aHeader)
	Local nPos		:=oProd:oBrowse:nAt
	Local nSaldo

	SB2->(DBSetOrder(1))
	SC6->(DBSetOrder(1))

	If SC6->(DBSeek(xFilial("SC6")+oProd:aCols[nPos][nPosPed]+oProd:aCols[nPos][nPosItem]))
		If SB2->(DBSeek(xFilial("SB2")+SC6->(C6_PRODUTO+C6_LOCAL)))
			nSaldo:=SB2->(B2_QATU-B2_RESERVA+(If(lConsAClass,0,(B2_QACLASS*-1)))-B2_QEMPSA)
		Else
			nSaldo:=0
		Endif
		oProd:aCols[nPos][nPosSaldo]:=nSaldo
		oProd:oBrowse:Refresh()
	Endif


Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT650OPPV บAutor  ณFabricio Cargnin    บ Data ณ  09/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjuste parametros adicionais da rotina                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjustSX12(cPerg)
	********************************

	PutSx1(cPerg,"01","Dt.Producao PA"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Dt.de Producao para OPs de PA"},{""},{""})
	PutSx1(cPerg,"02","Dt.Producao PI"		,"","","mv_ch2","D",08,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Dt.de Producao para OPs de PI"},{""},{""})
	PutSx1(cPerg,"03","Gera OPs Intermediarias?"		,"","","mv_ch3","N",01,0,1,"C","",""	,"","","mv_par03","Sim","","","","Nao","","","","","","","","","","","",{"Define se gera OPs intermediarias"},{""},{""})
	U_XPutSx1(cPerg,"04","Considera Estoque?"		,"","","mv_ch4","N",01,0,1,"C","",""	,"","","mv_par04","Sim","","","","Nao","","","","","","","","","","","",{"Define se considera o saldo em estoque"},{""},{""})

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAltera status dos pedidos marcados para analise posterior   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEnvReserva()
	*****************************

	If Aviso("Confirma็ใo","Alterar status dos pedidos marcados para RESERVADO? (ATENวรO: Todos os itens com saldo em estoque passam a comprometer o saldo disponํvel).",{"Sim","Nao"})==1
		MsgRun("Aguarde, alterando status dos pedidos selecionados...",,{||  fConfReserva() })
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณMicrosiga           บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function  fConfReserva()
	*******************************
	Local nPosPed :=gdFieldPos("C5_NUM" , oMark:aHeader)
	Local nPosMark:=gdFieldPos("OK" , oMark:aHeader)
	Local nPosStatus:=gdFieldPos("STATUS" , oMark:aHeader)
	Local i
	Local cPedido

	For i:=1 to len(oMark:aCols)
		If oMark:aCols[i][nPosMark]=="LBOK"
			cPedido:=oMark:aCols[i][nPosPed]
			SC9->(DBSetOrder(1))
			SC9->(DBSeek(xFilial("SC9")+cPedido))
			While SC9->(!Eof()) .and. SC9->C9_PEDIDO==cPedido .and. xFilial("SC9")==SC9->C9_FILIAL
				If Empty(SC9->C9_NFISCAL)
					If  fGetSaldo(SC9->C9_PRODUTO, SC9->C9_LOCAL)>0
						Reclock("SC9",.F.)
						SC9->C9_VDLIBES:=If(SC9->C9_VDLIBES$"/Z/X/","T","R")
						SC9->(MSUnlock())
					Else
						Reclock("SC9",.F.)
						SC9->C9_VDLIBES:=If(SC9->C9_VDLIBES$"/Z/T","X","A")
						SC9->(MSUnlock())
					Endif
				Endif
				SC9->(DBSkip())
			End
			oMark:aCols[i][nPosMark]:="LBNO"
			oMark:aCols[i][nPosStatus]:="BR_BRANCO"
		Endif
	Next i

	U_V170LnOK()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  02/06/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o saldo disponivel em estoque para o produto e localฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fGetSaldo(cProduto, cLocal)
	*******************************************
	Local nSaldo:=0
	Local nSepNRes, nReser


	SB2->(DBSETORDER(1))
	If SB2->(DBSEEK(XFILIAL("SB2") + cProduto + cLocal))
		nSaldo := SB2->(B2_QATU-B2_RESERVA+(If(lConsAClass,0,(B2_QACLASS*-1)))-B2_QEMPSA)
		//// Saldo separado e nใo reservado (Pedidos com separa็ใo iniciada e alterados (nใo existem registros na SC9)  + Saldo reservado pela op็ใo reserva
		nSepNRes:= U_AvlSldSep(SC9->C9_PEDIDO , SC9->C9_PRODUTO)
		//// Saldo reservado pelo PCP
		nReser  :=U_AvlSldRes("" , SC9->C9_PRODUTO)
		nSaldo-=(nSepNRes+nReser)
	Endif

Return nSaldo



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  02/06/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCancela reserva de itens                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function  fCanReser()
	****************************
	Local nPosPed :=gdFieldPos("C5_NUM" , oMark:aHeader)
	Local nPosMark:=gdFieldPos("OK" , oMark:aHeader)
	Local nPosStatus:=gdFieldPos("STATUS" , oMark:aHeader)
	Local i
	Local cPedido

	For i:=1 to len(oMark:aCols)
		If oMark:aCols[i][nPosMark]=="LBOK"
			cPedido:=oMark:aCols[i][nPosPed]
			SC9->(DBSetOrder(1))
			SC9->(DBSeek(xFilial("SC9")+cPedido))
			While SC9->(!Eof()) .and. SC9->C9_PEDIDO==cPedido .and. xFilial("SC9")==SC9->C9_FILIAL
				If Empty(SC9->C9_NFISCAL).and.SC9->C9_VDLIBES$"RT"
					Reclock("SC9",.F.)
					SC9->C9_VDLIBES:=If(SC9->C9_VDLIBES=="T","X","A")
					SC9->(MSUnlock())
				Endif
				SC9->(DBSkip())
			End
			oMark:aCols[i][nPosMark]:="LBNO"
			oMark:aCols[i][nPosStatus]:="BR_AZUL"
		Endif
	Next i

	U_V170LnOK()

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  07/04/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada JOB libera็ใo de pedidos via Menu                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED170A()
	***********************
	Local lNoJob:=.T.

	U_VD170PRO(lNoJob)

Return

User Function VD170JOB()
	***********************
	Local lNoJob:=.F.

	RPCSETENV("01","01")

/*
Conout("*********************************************************************************")
Conout("Iniciando agendamento de libera็ใo de pedidos de venda VED170 (VD170JOB) "+Time())
Conout("*********************************************************************************")
*/

	FWLogMsg("INFO", /*cTransactionId*/, "VED170", /*cCategory*/, /*cStep*/, /*cMsgId*/, "*********************************************************************************", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	FWLogMsg("INFO", /*cTransactionId*/, "VED170", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Iniciando agendamento de libera็ใo de pedidos de venda VED170 (VD170JOB) "+Time(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	FWLogMsg("INFO", /*cTransactionId*/, "VED170", /*cCategory*/, /*cStep*/, /*cMsgId*/, "*********************************************************************************", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

	U_VD170PRO(lNoJob)

	FWLogMsg("INFO", /*cTransactionId*/, "VED170", /*cCategory*/, /*cStep*/, /*cMsgId*/, "*********************************************************************************", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	FWLogMsg("INFO", /*cTransactionId*/, "VED170", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Finalizado agendamento de libera็ใo de pedidos de venda VED170 (VD170JOB) "+Time(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	FWLogMsg("INFO", /*cTransactionId*/, "VED170", /*cCategory*/, /*cStep*/, /*cMsgId*/, "*********************************************************************************", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)


/*
Conout("*********************************************************************************")
Conout("Finalizado agendamento de libera็ใo de pedidos de venda VED170 (VD170JOB) "+Time())
Conout("*********************************************************************************")
*/

	RpcClearEnv()

Return


User Function VD170PRO(lNoJob)
	*******************************
	Local aPedProc	:={}
	Local cQuery
	Local cPerg		:="VD170JOB"
	Local lRespMes	:=SuperGetMV("VD_VERMESD",.F.,.T.)  /// Define se na libera็ใo de estoque considera apenas pedidos com entrega para o m๊s corrente
	Local nDiasLib	:=SuperGetMV("VD_LIBDIAS",.F.,2)    /// Define quantos dias antes da entrega o pedido terแ seu estoque avaliado

	Default lNoJob:=.F.

	fAjusSX12(cPerg)

	If !lNoJob
		Pergunte(cPerg,.F.)
		MV_PAR01:="      "
		MV_PAR02:="ZZZZZZ"
		MV_PAR03:=CTOD("01/01/2017")
		MV_PAR04:=DDATABASE+nDiasLib
		If lRespMes
			MV_PAR04:=Min(MV_PAR04,LastDay(DDATABASE))
		Endif
	Else
		If !Pergunte(cPerg,.T.)
			Return
		Endif
	Endif


///Conout("Chamada Query")

	cQuery:=" SELECT DISTINCT C9_PEDIDO, C5_ENTREG, A1_NOME FROM "+RetSqlTab("SC9")+","+RetSqlTab("SC5")+","+RetSqlTab("SA1")
	cQuery+=" WHERE "
	cQuery+="   "+RetSqlFil("SC9")+" AND "
	cQuery+="   C9_NFISCAL=' ' AND "
	cQuery+="   C9_BLEST<>' ' AND "
	cQuery+="   C9_BLCRED=' ' AND "
	cQuery+="   "+RetSqlFil("SC5")+" AND "
	cQuery+="   C5_NUM=C9_PEDIDO AND "
	cQuery+="   C5_NUM BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND
	cQuery+="   C5_ENTREG BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' AND
	cQuery+="   "+RetSqlFil("SA1")+" AND "
	cQuery+="   A1_COD=C5_CLIENTE AND "
	cQuery+="   A1_LOJA=C5_LOJACLI AND "
	cQuery+="   A1_CTAREC<>'3101300004' AND " /// Desconsidera pedidos de clientes Industria
	cQuery+="   C9_VDLIBES NOT IN ('X','A') AND " /// Pedidos em anแlise do PCP nใo entram na regra
	cQuery+="   (NOT EXISTS (SELECT TOP 1 C9_PEDIDO FROM "+RetSqlName("SC9")+" C92 WHERE C92.C9_FILIAL=SC9.C9_FILIAL AND C92.C9_PEDIDO=SC9.C9_PEDIDO AND C92.C9_BLEST=' ' AND C92.D_E_L_E_T_<>'*' ) ) AND "   /// Pedidos com libera็ใo parcial nใo entram na regra
	cQuery+="   (NOT EXISTS (SELECT TOP 1 C9_PEDIDO FROM "+RetSqlName("SC9")+" C92 WHERE C92.C9_FILIAL=SC9.C9_FILIAL AND C92.C9_PEDIDO=SC9.C9_PEDIDO AND C92.C9_NFISCAL<>' ' AND C92.D_E_L_E_T_<>'*' ) ) AND "   /// Apenas pedidos que nใo tiveram nenhum faturamento
	cQuery+="   "+RetSqlDel("SC9")+" AND "
	cQuery+="   "+RetSqlDel("SA1")+" AND "
	cQuery+="   "+RetSqlDel("SC5")
	cQuery+=" ORDER BY C5_ENTREG, C9_PEDIDO "

	If Select("QSC9") <> 0
		QSC9->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSC9",.T.,.F.)

	TCSetField("QSC9","C5_ENTREG","D",08,0)

///Conout(" Query "+cQuery)


	While QSC9->(!Eof())

//	Conout(" Pedido "+QSC9->C9_PEDIDO)

		MsgRun("Analisando Pedido "+QSC9->C9_PEDIDO+"...",,{||	mata455(QSC9->C9_PEDIDO,cPerg,mv_par03,mv_par04)} )
		lLiberado:=fVerLib(QSC9->C9_PEDIDO)
		//	mata455(QSC9->C9_PEDIDO,cPerg)
		//	lLiberado:=fCheckLib(QSC9->C9_PEDIDO)
		aadd(aPedProc,{QSC9->C9_PEDIDO,QSC9->A1_NOME,QSC9->C5_ENTREG,lLiberado})
		QSC9->(DBSkip())
	End

	If len(aPedProc)>0
		fSendMail(aPedProc)
	Endif


Return


Static Function fAjusSX12(cPerg)
	********************************
	Local aArea := GetArea()

	PutSx1(cPerg,"01","Pedido de"			,"","","mv_ch1","C",6,0,1,"G","","SC5"	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o Pedido Inicial"},{""},{""})
	PutSx1(cPerg,"02","Pedido Ate"			,"","","mv_ch2","C",6,0,1,"G","","SC5"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o Pedido Final"},{""},{""})
	PutSx1(cPerg,"03","Dt.Entrega de"		,"","","mv_ch3","D",08,0,1,"G","",""	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe a Dt.Entrega Incial"},{""},{""})
	PutSx1(cPerg,"04","Dt.Entrega Ate"		,"","","mv_ch4","D",08,0,1,"G","",""	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe a Dt.Entrega Final"},{""},{""})

	RestArea(aArea)

Return


Static function fSendMail(aPedProc)
	***********************************
	Local i
	Local cEmailCml:=SuperGetMV("VD_MAILCML",.F.,"fabriciocargnin@engeplus.com.br")


	cProcess := "VD_170JOB"
	cStatus  := "VD_170JOB"
	oProcess := TWFProcess():New(cProcess,OemToAnsi("Pedidos Processados"))
	oProcess:NewTask(cStatus,"\WORKFLOW\AvisoPedidosLib.htm")
///oProcess:NewTask(cStatus,"\WORKFLOW\avisopedpend.htm")
	oProcess:cSubject := "Pedidos Liberados para Expedi็ใo / PCP"
	oProcess:bReturn  := ""
	oHTML := oProcess:oHTML

	For i:=1 to len(aPedProc)
	/*
	AAdd((oHtml:ValByName("IT.ITEM")) ,aPedProc[i][1])
	*/
		AAdd((oHtml:ValByName("it.pedido"))	,aPedProc[i][1])
		AAdd((oHtml:ValByName("it.cliente")) ,aPedProc[i][2])
		AAdd((oHtml:ValByName("it.entrega")),DTOC(aPedProc[i][3]))
		AAdd((oHtml:ValByName("it.status"))	,If(aPedProc[i][4],"Encaminhado p/ Expedi็ใo","Encaminhado p/ Analise do PCP"))

	Next i

	oProcess:cTo := Alltrim(cEmailCml)

	If !empty(oProcess:cTo)
		oProcess:Start()
		U_VDGRAVLG("LIBERAPVPAR",cEmailCml,"Pedidos Liberados para Expedi็ใo / PCP ","","I")
	Endif


Return

Static Function fVerLib(cPedido)
	********************************
	Local lRet:=.F.
	Local cQuery

	cQuery := " SELECT TOP 1 C9_PEDIDO, C9_ITEM "
	cQuery += " FROM "+RetSqlTab("SC9")
	cQuery += " WHERE "+RetSqlFil("SC9")
	cQuery += " 			AND C9_PEDIDO='"+cPedido+"' "
	cQuery += " 			AND C9_NFISCAL=' ' "
	cQuery += " 			AND C9_BLEST=' ' "
	cQuery += " 			AND "+RetSqlDel("SC9")

	If Select("TMP4") <> 0
		TMP4->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP4",.T.,.F.)

	lRet:=TMP4->(!Eof())

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  07/06/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chamada especํfica para tratar situa็ใo de importados no   บฑฑ
ฑฑบ          ณ PE MTA440L                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVDLibera2()
	****************************

	fLibera(,2)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณMicrosiga           บ Data ณ  08/09/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fVerReserva(cPedido)
	************************************
	Local lRet:=.F.
	Local cQuery
	Local cProduto:=""

	cQuery := " SELECT B2_COD, B2_RESERVA, B2_LOCAL, B2_QATU, C9 FROM (  "
	cQuery += " 	SELECT B2_COD, B2_RESERVA, B2_LOCAL, B2_QATU, "
	cQuery += " 		(SELECT ROUND(SUM(C9_QTDLIB),2) FROM "+RetSqlName("SC9")+"  (NOLOCK) ,"+RetSqlName("SC6")+"  (NOLOCK) ,"+RetSqlName("SF4")+" (NOLOCK)  WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PRODUTO=B2_COD  AND SC9010.D_E_L_E_T_<>'*' AND C9_BLEST=' ' AND C9_LOCAL=B2_LOCAL AND "
	cQuery += " 		C6_FILIAL='01' AND C6_NUM=C9_PEDIDO AND C6_ITEM=C9_ITEM AND SC6010.D_E_L_E_T_<>'*' AND "
	cQuery += " 		F4_FILIAL=' ' AND F4_CODIGO=C6_TES AND SF4010.D_E_L_E_T_<>'*' AND F4_ESTOQUE='S' AND C6_BLQ=' ' "
	cQuery += "			) C9 "
	cQuery += " 	FROM "+RetSqlName("SB2")+"  (NOLOCK), "+RetSqlName("SC9")+"  (NOLOCK) WHERE "
	cQuery += "    		B2_FILIAL='"+xFilial("SB2")+"' AND SB2010.D_E_L_E_T_<>'*' AND   "
	cQuery += "    		C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO='"+cPedido+"' AND C9_BLEST=' ' AND B2_COD=C9_PRODUTO AND B2_LOCAL=C9_LOCAL   ) TAB "
	cQuery += " WHERE B2_RESERVA<>C9 "

	If Select("TSB2") <> 0
		TSB2->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB2",.T.,.F.)

	If TSB2->(!Eof())
		lRet:=.T.
		While TSB2->(!Eof())
			cProduto+=TSB2->B2_COD
			TSB2->(DBSkip())
		End
		U_fMsgBlq3("PROBLEMAS NA RESERVA","Localizados produtos com problemas nos saldos "," de RESERVA do sistema. Reprocesse o Refaz Acumulados ","Itens: "+cProduto)
	Else
		lRet:=.T.
	Endif

Return lRet






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  03/01/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณItens liberados parcialmente                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fGeraEmail(cNum, lSAC)
	********************************
	Local _mailAviso:=""
	Local _tot
	Local aSaveSC5:=SC5->(GetArea())
	Local aSaveSC6:=SC6->(GetArea())
	Local aSaveSB1:=SB1->(GetArea())
	Local aSaveSA4:=SA4->(GetArea())
	Local lEInd		:=.F.
	Local lOffRoad	:=.F.
	Local lExporta  :=.F.
	Local cEmailExpo:=""
	Local cEmailIndu:=""
	Local cEmailOffR:=""
	Local aCcCliExpo:={}
	Local aSX5Z2:={}

	DEFAULT lSAC := .F.


	If(AllTrim(SuperGetMV("VD170EEXPO",.F.,"/C/D/"))<>"")
		cEmailExpo:=AllTrim(SuperGetMV("VD170EEXPO",.F.,"/C/D/"))
	Else
		cEmailExpo:="exportacao@vedamotors.com.br"
	EndIf

	If(AllTrim(SuperGetMV("VD170EINDU",.F.,"/C/D/"))<>"")
		cEmailIndu:=AllTrim(SuperGetMV("VD170EINDU",.F.,"/C/D/"))
	Else
		cEmailIndu:="industria@vedamotors.com.br"
	EndIf

	If(AllTrim(SuperGetMV("VD170EOFFR",.F.,"/C/D/"))<>"")
		cEmailOffR:=AllTrim(SuperGetMV("VD170EOFFR",.F.,"/C/D/"))
	Else
		cEmailOffR:="offroad@vedamotors.com.br"
	EndIf

	If(AllTrim(SuperGetMV("VD170CCEXP",.F.,"/C/D/"))<>"")
		aCcCliExpo:=strtokarr(AllTrim(SuperGetMV("VD170CCEXP",.F.,"/C/D/")),",")
	EndIf

	SC5->(dbSetorder(1))
	SC5->(dbSeek(xFilial('SC5')+cNum))
	SA1->(dbSetorder(1))
	SA1->(dbSeek(xFilial('SA1')+SC5->C5_CLIENTE+SC5->C5_LOJACLI))
	SE4->(DbSetOrder(1))
	SE4->(DbSeek(xFilial("SE4")+SC5->C5_CONDPAG))


	cProcess := "105002"
	cStatus  := "105002"
	oProcess := TWFProcess():New(cProcess,OemToAnsi("Pedido com Itens Liberados Parcialmente pelo PCP"))
	oProcess:NewTask(cStatus,"\WORKFLOW\apendPCP.htm")

	oProcess:cSubject := "Pedido LIBERADO PARCIAL PCP "+cNum

	oProcess:bReturn  := ""
	oHTML := oProcess:oHTML
//Topo do Pedido
	oHtml:ValByName("TOPNOTA",cNum)

	oHtml:ValByName("CLIENTE",SA1->A1_COD+"/"+SA1->A1_LOJA+" - " +SA1->A1_NOME)
	oHtml:ValByName("END",SA1->A1_END)
	oHtml:ValByName("CIDADE",SA1->A1_MUN+" / " + SA1->A1_EST)
	oHtml:ValByName("CNPJ",SA1->A1_CGC)
	oHtml:ValByName("EMISSAO",SC5->C5_EMISSAO)
	oHtml:ValByName("CONDICAO",SE4->E4_DESCRI)
	DbSelectArea("SA4");DbSetOrder(1)
	if DbSeek(xFilial("SA4")+SC5->C5_TRANSP,.T.)
		oHtml:ValByName("TRANSPORTADORA",SA4->A4_NOME)
	else
		oHtml:ValByName("TRANSPORTADORA","")
	endif

	cQuery:=" SELECT C6_PRODUTO, B1_DESC, C6_ITEM, C6_QTDVEN, C6_PRCVEN, C6_PEDCLI, C6_ENTREG , C6_QTDEMP, B1_GRVENDA, C6_UM,C6_CLI FROM "+RetSqlTab("SC6")+","+RetSqlTab("SB1")
	cQuery+=" WHERE "+RetSqlCond("SC6")+" AND "+RetSqlCond("SB1")
	cQuery+="  	AND C6_NUM='"+cNum+"' AND  C6_QTDEMP<C6_QTDVEN AND C6_BLQ<>'R' AND C6_QTDENT<C6_QTDVEN "
	cQuery+="  	AND B1_COD=C6_PRODUTO ORDER BY C6_ITEM "

	If Select("TSC6") <> 0
		TSC6->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSC6",.T.,.F.)

	TCSetField("TSC6","C6_ENTREG","D",08,0)

//Preenchendo itens
	_tot := 0

	While TSC6->(!Eof())

		AAdd((oHtml:ValByName("IT.ITEM")) ,TSC6->C6_ITEM)
		AAdd((oHtml:ValByName("IT.CODIGO" )),TSC6->C6_PRODUTO)
		AAdd((oHtml:ValByName("IT.DESCRICAO" )) ,alltrim(TSC6->B1_DESC))
		AAdd((oHtml:ValByName("IT.UM" )) ,TSC6->C6_UM)
		AAdd((oHtml:ValByName("IT.QTDE" )) ,TRANSFORM(TSC6->C6_QTDVEN,"@E 999,999.99"))
		AAdd((oHtml:ValByName("IT.QTDEPEND" )) ,TRANSFORM(TSC6->(C6_QTDVEN-C6_QTDEMP),"@E 999,999.99"))
		AAdd((oHtml:ValByName("IT.VLRUNIT" )) ,TRANSFORM(TSC6->C6_PRCVEN,"@E 999,999.99"))
		AAdd((oHtml:ValByName("IT.TOTAL" )) ,TRANSFORM(TSC6->(C6_QTDVEN-C6_QTDEMP) * SC6->C6_PRCVEN,"@E 999,999.99"))
		AAdd((oHtml:ValByName("IT.PEDCLI" )),TSC6->C6_PEDCLI)
		AAdd((oHtml:ValByName("IT.ENTREGA" )),dtoc(SC6->C6_ENTREG))

		_tot += TSC6->((C6_QTDVEN-C6_QTDEMP) * C6_PRCVEN)

		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+TSC6->C6_CLI)

		If TSC6->B1_GRVENDA=="99-IND"
			lEInd	:=.T.
			//ElseIf SZV->(DBSeek(xFilial("SZV")+TSC6->B1_GRVENDA))
			//	If SZV->ZV_OFFROAD=="S"
		ElseIf(aScan(aCcCliExpo, {|x| AllTrim(Upper(x)) == AllTrim(SA1->A1_CONTA)})>0)//ElseIf(SA1->A1_EST=="EX")
			lExporta:=.T.
		ElseIf SB5->(DBSeek(xFilial("SB5")+TSC6->C6_PRODUTO))
			If SB5->B5_SEGPROD=="00001" //OFF-ROAD E GRANDE PORTE
				lOffRoad:=.T.
			Endif
		Endif

		TSC6->(DBSkip())

	EndDo

//// Envio de e-mail para supervisores

	If lEInd  //// Caso pedido tipo Industria envia e-mail para supervisor das Industrias
		_mailAviso+=cEmailIndu//"industria@vedamotors.com.br"
	Else

		If(lExporta)
			_mailAviso+=cEmailExpo//"exportacao@vedamotors.com.br"
			//_mailAviso+="cpd03@vedamotors.com.br"
		ElseIf lOffRoad
			_mailAviso+=cEmailOffR//"offroad@vedamotors.com.br"
			//_mailAviso+="cpd03@vedamotors.com.br"
		Endif

		aSX5Z2:=U_SX5RETRG("Z2",SA1->A1_EST,"es",xFilial("SX5"))
		//SX5->(DBSetOrder(1))
		//SX5->(DBSeek(xFilial("SX5")+"Z2"+SA1->A1_EST))
		//If !Empty(SX5->X5_DESCSPA)
		If(Len(aSX5Z2)>0 .and. (!Empty(aSX5Z2[4]) .and. AllTrim(aSX5Z2[4])<>''))
			//_mailAviso+=If(!Empty(_mailAviso),";","")+SX5->X5_DESCSPA
			_mailAviso+=If(!Empty(_mailAviso),";","")+AllTrim(aSX5Z2[4])
		Endif

	Endif

	If lSAC 
		_mailAviso := 'sac@vedamotors.com.br'
	Endif 

	oHtml:ValByName("TOTMERCADORIA",TRANSFORM(_tot,"@E 99,999,999.99"))

	oProcess:cTo := _mailAviso
	oProcess:Start()

	U_VDGRAVLG("LIBERAPVPAR",_mailAviso,"Pedido LIBERADO PARCIAL PCP "+cNum,"","I")

	RestArea(aSaveSC5)
	RestArea(aSaveSC6)
	RestArea(aSaveSB1)
	RestArea(aSaveSA4)

Return


Static Function fBxPend()
	*************************

	If Aviso("Confirma็ใo","Baixa pendencia (Alerta) dos pedidos marcados?",{"Sim","Nao"})==1
		MsgRun("Aguarde, alterando status dos pedidos selecionados...",,{||  fBxAlerta() })
	Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  03/01/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBaixa Pendencia de pedido do PCP                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fBxAlerta()
	***************************
	Local nPosPed :=gdFieldPos("C5_NUM" , oMark:aHeader)
	Local nPosMark:=gdFieldPos("OK" , oMark:aHeader)
	Local nPosStatus:=gdFieldPos("STATUS" , oMark:aHeader)
	Local i
	Local cPedido

	For i:=1 to len(oMark:aCols)
		If oMark:aCols[i][nPosMark]=="LBOK"
			cPedido:=oMark:aCols[i][nPosPed]
			SC5->(DBSetOrder(1))
			SC5->(DBSeek(xFilial("SC5")+cPedido))
			Reclock("SC5",.f.)
			SC5->C5_ZNIVURG:="A"
			SC5->(MSUnlock())
		Endif
	Next i

Return





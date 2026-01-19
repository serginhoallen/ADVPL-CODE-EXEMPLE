#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED171     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de sele็ใo de pedidos para Expedi็ใo                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ved171
********************
Local cPerg			:= "VED171"
Local aHeader   	:= {}
Local aCols 		:= {}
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

DbSelectArea("DCI")

DCI->(Dbsetorder(1))

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	
	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Impressใo de Pedidos para Separa็ใo"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.
	
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlTop := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
	oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlInf := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,20,20,,)
	oPnlInf:Align := CONTROL_ALIGN_BOTTOM
	
	aHeader := fHeader()
	MsgRun("Aguarde, selecionando pedidos...",, {|| aCols:=ved171Stru(1)})
	
	oMark :=MsNewGetDados():New(20,1,1,1,GD_UPDATE,,,,,,,,,,oPnlTop,aHeader,aCols)
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMark:oBrowse:blDblClick := {||  fMark()  }
	
	oBotLib   := TButton():New(001,005,"&Imprime Romaneio"		,oPnlInf,{|| fImprime()}		,55,15,,,,.T.)
	oBotAnali := TButton():New(001,065,"&Atualiza Tela"	,oPnlInf,{|| MsgRun("Aguarde, selecionando pedidos...",,{||VED171Stru(2)} )}	,55,15,,,,.T.)
	oBotAnali := TButton():New(001,125,"&Atualiza Parametros"	,oPnlInf,{|| MsgRun("Aguarde, selecionando pedidos...",,{||VED171Stru(3)} )}	,55,15,,,,.T.)
	oBotPesq  := TButton():New(001,185,"&Pesquisar Pedido"	,oPnlInf,{|| MsgRun("Aguarde, pesquisando pedidos...",,{||VD171Pesq()} )}	,55,15,,,,.T.)
	
	Activate msDialog oDlg Centered On Init fRefresh()
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณved171    บAutor  ณFabricio Cargnin    บ Data ณ  08/16/16   บฑฑ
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

aAdd(aButtons,{ "LEGENDA", {||  U_VD171LEG() }  , "Legenda","Legenda" })
aAdd(aButtons,{ "LIBERA", {||  U_VD171LIB(.T.) }  , "Libera Alteracao","Libera Alteracao" })

EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
oMark:Refresh()
oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณved171     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os pedidos aptos a serem impressos.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ved171Stru(nOpca)
*********************************
Local aItens 	:= {}
Local cLegenda  :=""
If nOpca<>1   /// Refresh da tela
	If nOpca==3
		Pergunte("VED171",.T.)
	Endif
	oMark:aCols:={}
Endif

cQuery := " SELECT DISTINCT C9_FILIAL , C9_PEDIDO, C9_CLIENTE, C9_LOJA, C6_ENTREG,  C5_VDDTIMP, C5_VDVIASE, "
cQuery += "  "
///cQuery += " 		(CASE WHEN C9_VDLIBES IN ('I','V','B') THEN  'I' ELSE 'N' END) C9_VDLIBES, "
cQuery += " 	   (SELECT COUNT(C9_PEDIDO) "
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 "
cQuery += " 	   WHERE XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
cQuery += " 	   AND XC9.C9_NFISCAL = ' ' "
cQuery += " 	   AND XC9.C9_VDEXPST = 'I' "
cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
cQuery += " AS TR_IMPRESSO, "
cQuery += " 	   (SELECT COUNT(C9_PEDIDO) "
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 "
cQuery += " 	   WHERE XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
cQuery += " 	   AND XC9.C9_NFISCAL = ' ' "
cQuery += " 	   AND XC9.C9_BLEST = ' ' "
cQuery += " 	   AND XC9.C9_VDEXPST = ' ' "
cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
cQuery += " AS TR_NIMPRESSO, "
cQuery += " 	   (SELECT SUM(C9_QTDLIB) "
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 "
cQuery += " 	   WHERE XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
cQuery += " 	   AND XC9.C9_NFISCAL = ' ' "
cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
cQuery += " AS TR_PECAS, "
cQuery += " 	   (SELECT COUNT(*) "
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 "
cQuery += " 	   WHERE XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_PEDIDO = C9.C9_PEDIDO "
cQuery += " 	   AND XC9.C9_NFISCAL = ' ' "
cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
cQuery += " AS TR_ITENS, "
cQuery += " 	   (SELECT MIN(XC9.C9_DATENT+XC9.C9_PEDIDO) "
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9 "
cQuery += " 	   WHERE XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_CLIENTE = C9.C9_CLIENTE "
cQuery += " 	   AND XC9.C9_LOJA = C9.C9_LOJA "
cQuery += " 	   AND XC9.C9_NFISCAL = '"+ criaVar('C9_NFISCAL' , .F.)+"'"
cQuery += " 	   AND XC9.C9_BLEST = '" + criaVar('C9_BLEST' , .F.) + "' "
cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
cQuery += " AS TR_MINENTREG, "
cQuery += " 	   (SELECT COUNT(*) AS BLOQEST"
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9  "
cQuery += " 	   WHERE XC9.C9_PEDIDO = C9.C9_PEDIDO "
cQuery += " 	   AND XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_BLEST <> '  '   "
cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
cQuery += " AS TR_BLOQU ,  "
cQuery += " 	   (SELECT COUNT(*) AS BLOQEST"
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9  "
cQuery += " 	   WHERE XC9.C9_PEDIDO = C9.C9_PEDIDO "
cQuery += " 	   AND XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_BLEST = '  '   "
cQuery += " 	   AND XC9.C9_BLEST <> '10'   "
cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
cQuery += " AS TR_LIBERADO  "
cQuery += " 	   ,(SELECT COUNT(*) AS SEPARADO "
cQuery += " 	   FROM " + retSqlName("SC9") + " XC9  "
cQuery += " 	   WHERE XC9.C9_PEDIDO = C9.C9_PEDIDO "
cQuery += " 	   AND XC9.C9_FILIAL = C9.C9_FILIAL "
cQuery += " 	   AND XC9.C9_NFISCAL <> '  '   "
cQuery += " 	   AND XC9.D_E_L_E_T_ <> '*') "
cQuery += " AS TR_FATURADO "
cQuery += " FROM " + retSqlName("SC9") + " C9, " + retSqlName("SC5") + " C5 , " + retSqlName("SA1") + " A1, "+ retSqlName("SC6") + " C6 "
cQuery += " WHERE   "
cQuery += "  	C9_FILIAL  = '" + xFilial("SC9") + "' "
cQuery += " AND C9_NFISCAL = '"+ criaVar('C9_NFISCAL' , .F.)+"'"
cQuery += " AND C9_SERIENF = '"+ criaVar('C9_SERIENF' , .F.)+"'"
cQuery += " AND C9_BLCRED  = '" + criaVar('C9_BLCRED' , .F.) + "' "
///cQuery += " AND C9_BLEST   = '" + criaVar('C9_BLEST' , .F.) + "' "  Lista todos os pedidos para apresentar os parciais.

//If mv_par05==1
///	cQuery += " AND C9_VDLIBES <> 'S' "  //// Separado
cQuery += " AND C9_VDEXPST <> 'F' "  //// Faturado -> Todos os itens sem estoque do faturamento parcial sใo marcados como F
///Endif

If mv_par05==1
	cQuery += " AND C9_BLEST =' '    "  /// Lista apenas pedidos liberados no estoque 
	cQuery += " AND C9_VDEXPST =' '    "  /// Lista apenas pedidos liberados no estoque 
Endif

cQuery += " AND C9_VDLIBES <>' '    "  /// Lista apenas pedidos que tenham passado pelo novo processo

cQuery += " AND C5_NUM = C9_PEDIDO      "
cQuery += " AND C5_FILIAL = C9.C9_FILIAL"

cQuery += " AND C6_FILIAL = C9.C9_FILIAL"
cQuery += " AND C6_NUM = C9_PEDIDO     "
cQuery += " AND C6_ITEM = C9_ITEM      "

cQuery += " AND	A1_FILIAL = '"+xFilial("SA1")+"'"
cQuery += " AND A1_COD = C5_CLIENTE		"
cQuery += " AND A1_LOJA = C5_LOJACLI	"
cQuery += " AND A1_FILIAL = '" + xFilial('SA1') + "' "

cQuery += " AND C5_NUM BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery += " AND C6_ENTREG BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"

cQuery += " AND C5.D_E_L_E_T_ <> '*'    "
cQuery += " AND C6.D_E_L_E_T_ <> '*'    "
cQuery += " AND C9.D_E_L_E_T_ <> '*'    "
cQuery += " AND A1.D_E_L_E_T_ <> '*'    "

////cQuery += "	GROUP BY C9_FILIAL , C9_PEDIDO, C9_CLIENTE, C9_LOJA, C6_ENTREG, C9_VDLIBES "
cQuery += "	ORDER BY TR_MINENTREG, C9_PEDIDO "



If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

TCSetField("TMP2","C6_ENTREG","D",08,0)

// atualiza os dados da area temporaria, arquivo com dados
// a serem trabalhados na atualiza็ใo.
SC5->(dbSetOrder(1))
SA4->(dbSetOrder(1))
SA2->(dbSetOrder(1))
SA1->(dbSetOrder(1))
SC9->(dbSetOrder(1))
SC6->(dbSetOrder(1))

While TMP2->(!Eof())
	
	
	SC5->(dbSeek(TMP2->C9_FILIAL + TMP2->C9_PEDIDO))
	SC9->(dbSeek(TMP2->C9_FILIAL + TMP2->C9_PEDIDO))
	SC6->(dbSeek(TMP2->C9_FILIAL + TMP2->C9_PEDIDO))
	SA1->(DbSeek(xFilial('SA1') + TMP2->(C9_CLIENTE + C9_LOJA)))
	SA4->(dbSeek(xFilial("SA4") + SC5->C5_TRANSP))
    ZZ6->(DBSetOrder(3))

	If mv_par05<>1
		If TMP2->TR_IMPRESSO==0
			If TMP2->TR_BLOQU<>0 .and. TMP2->TR_LIBERADO<>0
				cLegenda:="BR_LARANJA"     //// Liberado parcial pelo PCP
			ElseIf TMP2->TR_BLOQU<>0
				cLegenda:="BR_AZUL"  //// Em analise do PCP
			ElseIf !Empty(TMP2->C5_VDDTIMP)
				cLegenda:="BR_MARROM"
			ElseIf TMP2->TR_FATURADO<>0
				cLegenda:="BR_VERDE_ESCURO"
	        Else
				cLegenda:="BR_VERDE"
			Endif
		ElseIf (TMP2->TR_IMPRESSO<>0.and.TMP2->TR_NIMPRESSO<>0 )///.or.(ZZ6->(DBSeek(xFilial("ZZ6")+TMP2->C9_PEDIDO))
				cLegenda:="BR_VIOLETA"
		Else
			cLegenda:="BR_VERMELHO"
		Endif
	ElseIf (TMP2->TR_IMPRESSO<>0.and.TMP2->TR_NIMPRESSO<>0 )
			cLegenda:="BR_VIOLETA"
	Else
		cLegenda:="BR_VERDE"   /// Apenas pendentes definido por Thagor que deve mostrar sempre legenda verde.
	Endif

	aadd(aItens,{"LBNO",cLegenda,TMP2->C9_PEDIDO,TMP2->C5_VDVIASE, TMP2->C9_CLIENTE,TMP2->C9_LOJA,SA1->A1_NOME,SA4->A4_NOME,SC5->C5_EMISSAO,SC6->C6_ENTREG,TMP2->TR_ITENS, TMP2->TR_PECAS,;
	TMP2->TR_LIBERADO,TMP2->TR_BLOQU,.f.	})
	
	TMP2->(Dbskip())
EndDo

If nOpca<>1
	oMark:aCols:=aItens
	oMark:oBrowse:Refresh()
Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณved171     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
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
Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local nPosLibera:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "TR_LIBERA"})

If oMark:aCols[oMark:nAt][nPosLibera]<>0
	If oMark:aCols[oMark:nAt][nPosFLAG] == "LBNO"
		oMark:aCols[oMark:nAt][nPosFLAG]:= "LBOK"           // MARCADO
/*
		For c:=1 to len(oMark:aCols)
			If oMark:aCols[c][nPosCli]==oMark:aCols[oMark:nAt][nPosCli].and.oMark:aCols[c][nPosLoja]==oMark:aCols[oMark:nAt][nPosLoja].and.;
				oMark:aCols[c][nPosLibera]<>0
				oMark:aCols[c][nPosFLAG]:= "LBOK"
			Endif
		Next c
*/
	Else
		oMark:aCols[oMark:nAt][nPosFLAG]:= "LBNO"
	EndIf
	
	oMark:oBrowse:Refresh()
	oDlg:Refresh()
Else
	Alert("Pedido em anแlise pelo PCP ainda nใo liberado para impressใo!")
Endif                                                      
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณved171     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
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

//SX3->(DbSetOrder(2))

Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})
Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","V","","","","V"})

//SX3->(dbSeek("C6_NUM"))
//Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
U_SX3RETRG(aHdr, "C6_NUM", 4)

Aadd(aHdr,{Trim("Vias Impressas") , "TR_VIASE" , "@E 9,999" , 6 , 0,".F.","","C","","V","","","","V"})

//SX3->(dbSeek("C5_CLIENTE"))
//Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
U_SX3RETRG(aHdr, "C5_CLIENTE", 4)

//SX3->(dbSeek("C5_LOJACLI"))
//Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
U_SX3RETRG(aHdr, "C5_LOJACLI", 4)

//SX3->(dbSeek("A1_NOME"))
//Aadd(aHdr,{"Cliente" , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
U_SX3RETRG(aHdr, "A1_NOME", 4,"Cliente")

//SX3->(dbSeek("A3_NOME"))
//Aadd(aHdr,{"Transportadora" , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
U_SX3RETRG(aHdr, "A3_NOME", 4,"Transportadora")

//SX3->(dbSeek("C5_EMISSAO"))
//Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
U_SX3RETRG(aHdr, "C5_EMISSAO", 4)

//SX3->(dbSeek("C6_ENTREG"))
//Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
U_SX3RETRG(aHdr, "C6_ENTREG", 4)

Aadd(aHdr,{Trim("Itens do Pedido") , "TR_ITENS" , "@E 99,999" , 6 , 0,".F.","","C","","V","","","","V"})
Aadd(aHdr,{Trim("Pe็as Pedido") , "TR_PECAS" , "@E 99,999,999" , 10 , 0,".F.","","C","","V","","","","V"})

Aadd(aHdr,{Trim("Itens Liberados") , "TR_LIBERA" , "@E 99,999" , 6 , 0,".F.","","C","","V","","","","V"})
Aadd(aHdr,{Trim("Itens Sem Saldo") , "TR_SSALDO" , "@E 99,999,999" , 10 , 0,".F.","","C","","V","","","","V"})

Return aHdr


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED171    บAutor  ณFabricio Cargnin    บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada impressใo dos pedidos marcados                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImprime()
**************************
Local c, i 
Local cSequen

Local nPosMark	:=gdFieldPos("OK" , oMark:aHeader)
Local nPosPed	:=gdFieldPos("C6_NUM" , oMark:aHeader)
Local nPosStat:=gdFieldPos("STATUS" , oMark:aHeader)
Local nPosVIAS:=gdFieldPos("TR_VIASE" , oMark:aHeader)
Local nPosBLQ:=gdFieldPos("TR_SSALDO" , oMark:aHeader)
Local cQuery :=" "
Local aImprime	:={}
Local lOK
Local aServicos:={}
Local cServPad:="001"
Local lExecServ:=SuperGetMV("l",.F.,.F.)
Local cPerDLA150:="Pergunte('DLA150',.F.)"
Local cPerVED171:="Pergunte('VED171',.F.)"
Local aUsrAut:={}
Local aUsrAutTI:={}
Local cVD171UREI:=SuperGetMV("VD171UREIM",.F.,"")
Local cVD171URII:=SuperGetMV("VD171URIIM",.F.,"")
Local lVD171VLRE:=SuperGetMV("VD171VLREI",.F.,.T.)
Local lVD171FECH:=SuperGetMV("VD171FECHA",.F.,.F.)
Local cNomeUsr:=""
Local lUsrLibera:=.F.

If(cVD171UREI<>"")
	aUsrAut:=strtokarr(cVD171UREI,",")
EndIf

If(cVD171URII<>"")
	aUsrAutTI:=strtokarr(cVD171URII,",")
EndIf

i:=1

while i<=len(aUsrAut)
	
	If(AllTrim(RetCodUsr())=AllTrim(aUsrAut[i]))
		lUsrLibera:=.T.
	EndIf

	cNomeUsr+= UsrFullName(aUsrAut[i])+Chr(13)+Chr(10)
	i+=1
EndDo

i:=1

while i<=len(aUsrAutTI)
	
	If(AllTrim(RetCodUsr())=AllTrim(aUsrAutTI[i]))
		lUsrLibera:=.T.
		exit
	EndIf
	i+=1
EndDo

i:=1

For c:=1 to len(oMark:aCols)
	If oMark:aCols[c][nPosMark]=="LBOK"

		cPedido:=AllTrim(oMark:aCols[c][nPosPed])

		If(retQtdImp(cPedido)=0 .or. lUsrLibera .or. !lVD171VLRE)
			DCF->(DBSetOrder(2)) /// DCF_FILIAL+DCF_SERVIC+DCF_DOCTO+DCF_SERIE+DCF_CLIFOR+DCF_LOJA+DCF_CODPRO 
			If !DCF->(DBSeek(xFilial("DCF")+cServPad+Padr(cPedido,TamSX3("DCF_DOCTO")[1])))
				fGeraWMS(cPedido)
			Endif 

			If lExecServ

				Begin Transaction  
				aServicos:={}

				cQuery:=" SELECT C9_PEDIDO, C9_ITEM, SC9.R_E_C_N_O_ REGSC9, DCF.R_E_C_N_O_ REGDCF FROM "+RetSqlTab("SC9")
				cQuery+=" INNER JOIN "+RetSqlTab("DCF")+" ON "+RetSqlCond("DCF")+" AND DCF_SERVIC=C9_SERVIC AND DCF_DOCTO=C9_PEDIDO AND DCF_SERIE=C9_ITEM AND DCF_STSERV='1' " 
				cQuery+=" WHERE "+RetSqlCond("SC9")+" AND C9_PEDIDO='"+cPedido+"' AND C9_BLEST='' AND C9_BLCRED=' ' AND C9_NFISCAL=' ' AND C9_STSERV='1' "

				If Select("TMC9") <> 0
					TMC9->(dbCloseArea())
				End
				
				DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMC9",.T.,.F.)
				
				lOK:=.T.
				
				While TMC9->(!Eof())

					DCF->(DBgoto(TMC9->REGDCF))
					
					Reclock("DCF",.F.)
					DCF->DCF_OK:="VD"
					DCF->(MSUnlock())

					aadd(aServicos,{TMC9->REGDCF,DCF->DCF_DOCTO, DCF->DCF_SERIE})

					TMC9->(DBSkip())
					
				EndDo
				
				//Pergunte("DLA150",.F.)
				&(cPerDLA150)
				mv_par03:=4
				SetMVValue("DLA150", "MV_PAR03", 4)
				
				WMSA150(.T.,1, "VD")

				TMC9->(dbGoTop())

				For i:=1 to len(aServicos)

					DCF->(DBgoto(aServicos[i][1]))
					If DCF->DCF_STSERV<>"3"
						DisarmTransaction()
						Alert("Ocorreram erros na execu็ใo do servi็o do WMS do pedido "+cPedido+". Verifique as pend๊ncias na tela de Execu็ใo de Servi็os do m๓dulo WMS.")
						lOK:=.F.
						Exit
					Endif

					Reclock("DCF",.F.)
					DCF->DCF_OK:="  "
					DCF->(MSUnlock())

					D12->(DBOrderNickName('VDD12A'))
					If D12->(DBSeek(xFilial("D12")+"SC9"+aServicos[i][2]+aServicos[i][3]))
						While D12->D12_ORIGEM=="SC9".AND. D12->D12_DOC==aServicos[i][2].AND.D12->D12_SERIE==aServicos[i][3]
							If SBE->(DBSeek(xFilial("SBE")+D12->D12_LOCORI+D12->D12_ENDORI))
								If SBE->BE_ESTFIS=="000004" /// Picking Kanban (Avulso) ้ prioridade na coleta
									Reclock("D12",.F.)
									D12->D12_VDORDE:="01"
									D12->(MSUnlock())
								Else
									Reclock("D12",.F.)
									D12->D12_VDORDE:="99"
									D12->(MSUnlock())
								Endif 
							Endif 
							D12->(DBSkip())
						EndDo 
					Endif 

				Next i

				End Transaction  
			Else 
				lOK:=.T.
			Endif 
			
			//Pergunte("VED171",.F.)
			&(cPerVED171)

			If lOK .or. Aviso("Continuar Impressใo","Deseja prosseguir com a impressใo do pedido?",{"Sim","Nใo"})==1
				cSequen:=fMarcaPed(c)
				aadd(aImprime,{oMark:aCols[c][nPosPed],cSequen,oMark:aCols[c][nPosBLQ]})
				oMark:aCols[c][nPosStat]:="BR_VERMELHO"
				oMark:aCols[c][nPosMark]:="LBNO"
				oMark:aCols[c][nPosVIAS]+=1
			Endif
		Else
			Aviso("Impressใo de Pedidos para Separa็ใo","Usuแrio sem permissใo para reimprimir o pedido "+cPedido+", desmarque esse pedido e tente novamente ou solicite a reimpressใo ao(s) seguinte(s) usuแrio(s): "+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cNomeUsr,{"Ok"},3)
			Aviso("Impressใo de Pedidos para Separa็ใo","Opera็ใo abortada.",{"Ok"},1)
			Exit
		EndIf	
	Endif
Next c

If len(aImprime)>0
	U_C2VD001(1,aImprime,.T.)
Endif

oMark:oBrowse:refresh()


If(lVD171FECH)
	Close(oDlg)
Else
	Pergunte("VED171",.F.)
EndIf

Return

/*/{Protheus.doc} nomeStaticFunction
	(Fun็ใo que retorna a quantidade de vezes que o pedido foi impresso na rotina VED171.)
	@type  Static Function
	@author Willian Wamser
	@since 17/05/2024
	@version 1.0.0
	@param cPedido, String, c๓digo do pedido
	@return nQtde, Integer, returna o n๚mero de vezes que o pedido foi impresso.
/*/
Static Function retQtdImp(cPedido)

	Local nQtde:=0

	DbSelectArea("SC5")
	SC5->(DbSetOrder(1))
	SC5->(DbSeek(xFilial("SC5")+cPedido))

	If(SC5->C5_VDVIASE>0)
		nQtde:=SC5->C5_VDVIASE
	EndIf
	
Return nQtde

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณved171    บAutor  ณFabricio Cargnin    บ Data ณ  08/11/16   บฑฑ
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
Local aArea := GetArea()                                                                         '

PutSx1(cPerg,"01","Pedido de"			,"","","mv_ch1","C",6,0,1,"G","","SC5"	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o Pedido Inicial"},{""},{""})
PutSx1(cPerg,"02","Pedido Ate"			,"","","mv_ch2","C",6,0,1,"G","","SC5"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o Pedido Final"},{""},{""})
PutSx1(cPerg,"03","Dt.Entrega de"		,"","","mv_ch3","D",08,0,1,"G","",""	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe a Dt.Entrega Incial"},{""},{""})
PutSx1(cPerg,"04","Dt.Entrega Ate"		,"","","mv_ch4","D",08,0,1,"G","",""	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe a Dt.Entrega Final"},{""},{""})
PutSx1(cPerg,"05","Apenas pendentes?	","","","mv_ch5","N",01,0,1,"C","",""	,"","","mv_par05","Sim","","","","Nao","","","","","","","","","","","",{"Define se lista pedidos "},{"ja separados "},{""})

RestArea(aArea)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณved171    บAutor  ณFabricioCargnin     บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMuda o status do pedido para impresso                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMarcaPed(c)
*****************************
Local nPosPed :=gdFieldPos("C6_NUM" , oMark:aHeader)

Local cPedido
Local cSequen
Local cSequenAux
Local lNew		:=.F.
cPedido:=oMark:aCols[c][nPosPed]

cSequen:=U_VDMaxZZ6(cPedido)

cSequenAux:=cSequen

SC5->(DBSetOrder(1))
SC9->(DBSetOrder(1))
SC9->(DBSeek(xFilial("SC9")+cPedido))

If SC5->(DBSeek(xFilial("SC5")+cPedido))
	Reclock("SC5",.F.)
	SC5->C5_VDDTIMP:=DDATABASE
	SC5->C5_VDVIASE+=1
	SC5->(MSUnlock())
Endif

While SC9->(!Eof()) .and. SC9->C9_PEDIDO==cPedido .and. xFilial("SC9")==SC9->C9_FILIAL
	If Empty(SC9->C9_NFISCAL) .and. Empty(SC9->C9_BLEST)

        If Empty(SC9->C9_VDEXPST)
            lNew		:=.T.
            If cSequenAux==cSequen
	            cSequen:=Soma1(cSequen)
            Endif
			Reclock("ZZ6",.T.)
			ZZ6->ZZ6_FILIAL	:=xFilial("ZZ6")
			ZZ6->ZZ6_NUMPED	:=SC5->C5_NUM
			ZZ6->ZZ6_DATA	:=DDATABASE
			ZZ6->ZZ6_HORA	:=TIME()
			ZZ6->ZZ6_USER	:=PswRet(1)[1][2]
			ZZ6->ZZ6_SEQ	:=cSequen
			ZZ6->ZZ6_ITEMPV	:=SC9->C9_ITEM 
			ZZ6->(MSUnlock())        

			Reclock("SC9",.F.)
			SC9->C9_VEDSEQ:=cSequen    /// Sequencia de impressใo   31/07/2017
			SC9->(MSUnlock())
	
        Endif

		Reclock("SC9",.F.)
		SC9->C9_VDEXPST:="I"
		SC9->(MSUnlock())

		/*
		If (SC9->C9_VDLIBES=="N" .or. SC9->C9_VDLIBES=="Z") /// Muda o Status apenas quando liberado pelo PCP
			SC9->C9_VDLIBES:="I"  /// Impresso em separacao
		ElseIf SC9->C9_VDLIBES=="A"
			SC9->C9_VDLIBES:="B"  /// Impresso em separacao pedido status anterior analise nacional
		ElseIf SC9->C9_VDLIBES=="X"
			SC9->C9_VDLIBES:="V"  /// Impresso em separacao pedido status anterior analise Importado
		Endif
		*/

	Endif
	SC9->(DBSkip())
EndDo

If !lNew
	cSequen:=fBuscaSeq(cPedido)
Endif

Return cSequen


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED171    บAutor  ณFabricio Cargnin    บ Data ณ  08/17/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD171LEG
*********************
Local aSituacoes := {}

aAdd(aSituacoes,{"BR_VERDE"   	,OemToAnsi("Pedido Liberado para Expedicao")})
aAdd(aSituacoes,{"BR_VERDE_ESCURO",OemToAnsi("Pedido RESIDUO Liberado para Expedicao")})
aAdd(aSituacoes,{"BR_VERMELHO"	,OemToAnsi("Pedido Jแ Impresso")})
aAdd(aSituacoes,{"BR_MARROM"	,OemToAnsi("Pedido Jแ Impresso e ALTERADO")})
aAdd(aSituacoes,{"BR_LARANJA"	,OemToAnsi("Pedido Liberado Parcial pelo PCP")})
aAdd(aSituacoes,{"BR_AZUL"		,OemToAnsi("Pedido em Anแlise do PCP (Nใo Liberado)")})
aAdd(aSituacoes,{"BR_VIOLETA"		,OemToAnsi("Pedido com saldo liberado pelo PCP")})

BrwLegenda("Expedicao Pedidos","Legenda",aSituacoes)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED171    บAutor  ณFabricio Cargnin    บ Data ณ  08/22/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa pedido no browse                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD171Pesq()
**************************
Local cPesquisa := CriaVar("C5_NUM" , .F.)
Local nPosPed :=gdFieldPos("C6_NUM" , oMark:aHeader)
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
ฑฑบPrograma  ณVED171    บAutor  ณFabricio Cargnin    บ Data ณ  08/24/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLibera pedido para altera็ใo apos impresso pela expedicao   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD171LIB(lLibBlq)
*******************************
Local nPosPed :=gdFieldPos("C6_NUM" , oMark:aHeader)
Local nPosSts :=gdFieldPos("STATUS" , oMark:aHeader)
Local i:=oMark:oBrowse:nAt
Local cPedido

If (oMark:aCols[i][nPosSts]=="BR_VERMELHO".and.lLibBlq) ///.or.(oMark:aCols[c][nPosPed]<>"BR_VERMELHO".and.!lLibBlq)
	cPedido:=oMark:aCols[i][nPosPed]
	If Aviso("Liberacao","Confirma libera็ใo do pedido "+cPedido+" para altera็ใo?",{"Sim","Nao"})==1

		SC9->(DBSetOrder(1))
		SC9->(DBSeek(xFilial("SC9")+cPedido))

		//Begin Transaction 
			
		While SC9->(!Eof()) .and. SC9->C9_PEDIDO==cPedido .and. xFilial("SC9")==SC9->C9_FILIAL
			
			If Empty(SC9->C9_NFISCAL)
				/*If !Empty(SC9->C9_SERVIC) .and. SC9->C9_STSERV<>"1"
					DCF->(DBSetOrder(2)) /// DCF_FILIAL+DCF_SERVIC+DCF_DOCTO+DCF_SERIE+DCF_CLIFOR+DCF_LOJA+DCF_CODPRO 
					If DCF->(DBSeek(xFilial("DCF")+SC9->C9_SERVIC+Padr(SC9->C9_PEDIDO,TamSX3("DCF_DOCTO")[1])+Padr(SC9->C9_ITEM,TamSX3("DCF_SERIE")[1])))
						WmsEstAll("1",.T.,{},.F.)
						If SC9->C9_STSERV<>"1"
							DisarmTransaction()
							Alert("Erro ao estornar servi็o do WMS. Verifique a rotina de execu็ใo de servi็os!")
							Return 
						Endif
					Endif                                                                                       
				Endif*/
				Reclock("SC9",.F.)
				SC9->C9_VDEXPST:=" "
				SC9->(MSUnlock())
			Endif
			SC9->(DBSkip())
		EndDo
		
		//End Transaction 

		ZZ6->(DBSetOrder(3))
		ZZ6->(DBSeek(xFilial("ZZ6")+cPedido))
		While ZZ6->(!Eof()) .and. ZZ6->ZZ6_NUMPED==cPedido .and. xFilial("ZZ6")==ZZ6->ZZ6_FILIAL
			Reclock("ZZ6",.F.)
			ZZ6->(DBDelete())
			ZZ6->(MSUnlock())
			ZZ6->(DBSkip())
		EndDo
		U_VED313(cPedido)
	Endif
Else
	Alert("Pedido nใo bloqueado para altera็ใo!")
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED171    บAutor  ณFabricio Cargnin    บ Data ณ  07/05/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Controle do sequencial de impressใo do pedido              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDMaxZZ6(cPedido)
*******************************
Local cSequen	:="000000"
Local cQuery	:=" "

cQuery += "	SELECT MAX(ZZ6_SEQ) ZZ6_SEQ FROM  "+RetSqlTab("ZZ6")
cQuery += "	WHERE "+RetSqlFil("ZZ6")
cQuery += "		AND ZZ6_NUMPED='"+cPedido+"' AND " + RetSqlDel("ZZ6")


If Select("QZZ6") <> 0
	QZZ6->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QZZ6",.T.,.F.)

If QZZ6->(!Eof()).and.!Empty(QZZ6->ZZ6_SEQ)
	cSequen:=QZZ6->ZZ6_SEQ
Endif


Return cSequen


Static Function fBuscaSeq(cPedido)
**********************************
Local cAuxSeq
Local aASeq:={}

cQueryZZ6:=" SELECT DISTINCT ZZ6_SEQ SEQ "
cQueryZZ6+=" FROM "+RetSqlTab("ZZ6")+" WHERE ZZ6_FILIAL='"+xFilial("ZZ6")+"' AND ZZ6_NUMPED='"+cPedido+"' "
cQueryZZ6+=" 	AND "+RetSqlDel("ZZ6")+" ORDER BY ZZ6_SEQ "

If Select("QRYZZ6") <> 0
	QRYZZ6->(dbCloseArea())
Endif

TCQUERY cQueryZZ6 NEW ALIAS "QRYZZ6"

While QRYZZ6->(!Eof())
	If !Empty(QRYZZ6->SEQ)
		aadd(aASeq,QRYZZ6->SEQ)
	Endif
	QRYZZ6->(DBSkip())
EndDo

If len(aASeq)>1
	
	oDlgSeq := MSDialog():New(100,100,210,400,"Sele็ใo de Sequencia "+cPedido,,,,,CLR_BLACK,CLR_WHITE,,,.T.)
	oSay1  := TSay():New( 010,010,{||"Selecione a sequencia p/ Impressใo do Pedido "+cPedido},oDlgSeq,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE)
	TComboBox():New(023,50,bSetGet(cAuxSeq),aASeq,55,30,oDlgSeq,,,,,,.T.,,,)
	TButton():New(40,50,"OK",oDlgSeq,{|| oDlgSeq:End() },55,10,,,,.T.,,"Confirma",,,,)
	
	Activate MSDialog oDlgSeq Centered
ElseIf len(aASeq)<>0
	cAuxSeq:=aASeq[1]
Endif

Return cAuxSeq





Static Function fGeraWMS(cPedido)
********************************
Local cQuery:=" " 

cQuery:=" SELECT SC9.R_E_C_N_O_ REGSC9, SC6.R_E_C_N_O_ REGSC6, SB1.R_E_C_N_O_ REGSB1 FROM "+RetSqlTab("SC9") 
cQuery+=" INNER JOIN "+RetSqlTab("SB1") +" ON "+RetSqlCond("SB1") +" AND B1_COD=C9_PRODUTO AND B1_LOCALIZ='S' "
cQuery+=" INNER JOIN "+RetSqlTab("SC6") +" ON "+RetSqlCond("SC6") +" AND C6_NUM=C9_PEDIDO AND C6_ITEM=C9_ITEM "

cQuery+=" WHERE "
cQuery+= RetSqlCond("SC9")
cQuery+= " AND C9_PEDIDO = '"+cPedido+"' "
cQuery+= " AND  C9_BLEST=' ' AND  "
cQuery+= " C9_NFISCAL=' '  "
//// cQuery+= " C9_DATALIB>'2022'  "
//// cQuery+= " AND  C9_SERVIC=' '  "
cQuery+= " ORDER BY C9_PEDIDO, C9_ITEM "

If Select("QSC9") != 0
    QSC9->(dbCloseArea())
End

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QSC9",.T.,.T.)


While QSC9->(!Eof())

	SC9->(DBGoto(QSC9->REGSC9))
	SC6->(DBGoto(QSC9->REGSC6))
	SB1->(DBGoto(QSC9->REGSB1))

	If IntWms()
        Reclock("SC9",.F.)
        SC9->C9_SERVIC:="001"
        SC9->C9_ENDPAD:="BOXSAIDA"
        SC9->C9_BLWMS:="01"
        SC9->(MsUnlock())
        WmsIntPed(SC9->(Recno()))
        WmsAvalExe()
	EndIf

    QSC9->(DBSkip())

EndDo 


Return 

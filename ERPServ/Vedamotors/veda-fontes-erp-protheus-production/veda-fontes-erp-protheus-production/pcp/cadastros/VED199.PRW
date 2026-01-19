#INCLUDE "protheus.ch"
#INCLUDE 'FWMVCDEF.CH'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณFabricio Cargnin    บ Data ณ  04/12/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para manuten็ใo de estruturas/roteiros            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VED199()
**********************
Local oPnl
Local aCampos		:= {}
Local cPerg			:= "VED199"
Local lInverte		:= .F.
Local oFontNegr 	:= oSend(TFont(),"New","MS Sans Serif",0,08,,.T.) //Fonte MS Sans Serif em modo negrito
Local aHeader   	:= {}
Local aCols 		:= {}
Local aColsAux 		:= {}
Local aAlter		:= {}
Local cProduto
Private oDlg
Private oEstrut
Private aOper:={}
Private oOpera
Private oEstrut

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)


	SB1->(DBSetOrder(1))
	
	If !SB1->(DBSeek(xFilial("SB1")+mv_par04))
		Alert("Novo componente nใo localizado no cadastro de produtos. Favor verificar!")
		Return
	Endif
	
	
	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Manuten็ใo de Estrutura/Roteiro"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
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
	
	oBotConfirma 	:= TButton():New(001,005,"&Confirmar"	,oPnlSup,{|| u_VED199A(.T.) }	,50,15,,,,.T.,,,,{||.T.})
	oBotCancela 	:= TButton():New(001,060,"&Cancelar"	,oPnlSup,{|| oDlg:End()}	,50,15,,,,.T.,,,,{||.T.})
	oBotPesqu 		:= TButton():New(001,115,"&Pesquisa Produto"	,oPnlSup,{|| MsgRun("Aguarde, pesquisando produto...",,{||VD199Pesq()} )}	,50,15,,,,.T.)
	oBotMark 		:= TButton():New(001,170,"&Inverte Sele็ใo"	,oPnlSup,{|| MsgRun("Aguarde...",,{||VD199Inv()} )}	,50,15,,,,.T.)
	
	aHeaderPri := fHeader(0)
	
	MsgRun("Aguarde, selecionando estruturas...",, {|| aCols:=VED199Stru()})
	
	If len(aCols)=0
		Alert("Nใo foram localizados produtos que atendam aos parโmetros informados. Favor verificar!")
		Return
	Endif

	aAlter:={}	
	AAdd(aAlter , 	"TR_QUANT")
	
	cProduto:=aCols[1][2]
	
	MsgRun("Aguarde, selecionando opera็๕es...",, {|| aOper:=VED199Oper()})
	
	oEstrut :=MsNewGetDados():New(20,1,1,1,GD_UPDATE,"U_VD99LOK()","U_VD99LOK()",,aAlter,,,,,,oPnlTot,aHeaderPri,aCols,{||  U_VD199Ref() })
	oEstrut:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	oEstrut:oBrowse:blDblClick := {|| If(oEstrut:oBrowse:nColPos ==1,  fMark(),   ) }
	
	oPnlInf := TPanel():New(nil,nil,,oPnlBot,,.T.,.F.,,,20,20,,)
	oPnlInf:Align := CONTROL_ALIGN_BOTTOM
	
	///	oBotCons  := TButton():New(001,005,"&Consulta Estoque"		,oPnlInf,{|| MT010F4()}		,50,15,,,,.T.)
	
	/*
	oPnlRLeft := TPanel():New(360,360,,oPnlBot,,.T.,.F.,,,360,360,,)
	oPnlRLeft:Align := CONTROL_ALIGN_LEFT
	*/
	oPnlRod := TPanel():New(nil,nil,,oPnlBot,,.T.,.F.,,,1,1,,)
	oPnlRod:Align := CONTROL_ALIGN_ALLCLIENT
	
	aHeader := fHeader(1)
	
	///	aadd(aCols   ,{" "," "," ",0,0," "," "," "," "," ",0,.t.})
	
	aAlter:={}	
	AAdd(aAlter , 	"G2_LOTEPAD")
	AAdd(aAlter ,	"G2_TEMPAD")
	AAdd(aAlter ,	"G2_MAT01")
	AAdd(aAlter ,	"G2_MAT02")
	AAdd(aAlter ,	"G2_MAT03")
	AAdd(aAlter ,	"G2_MAT04")
	AAdd(aAlter ,	"G2_MAT05")
	
	aColsAux:={{" ", " "," "," ",0,0," "," "," "," "," ",0,.t.}}
	
	///	oOpera := MsNewGetDados():New(1, 1, 1, 1,,,,,Nil,,,,,,oPnlRod,aHeader,aCols)
	oOpera := MsNewGetDados():New(1, 1, 1, 1,GD_UPDATE,,,,aAlter,,,,,,oPnlRod,aHeader,aColsAux)
	oOpera:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	/*
	aHeader := fHeader(2)
	aCols   := {}
	aadd(aCols   ,{" "," "," ",0,0,0,0," ",0,0,0,0,0,.f.})
	AAdd(aCpo , "C9_NEWLIB")
	
	oProd := MsNewGetDados():New(1, 1, 1, 1,GD_UPDATE,,,,aCpo,,,,,,oPnlRLeft,aHeader,aCols)
	oProd:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oProd:oBrowse:aColumns[1]:bClrBack := {|| fGetLin(2) }
	oProd:oBrowse:aColumns[1]:bClrFore := {|| fGetLin(1) }
	oProd:oBrowse:blDblClick := {|| If(oProd:oBrowse:nColPos ==6, oProd:EDITCELL() ,MsgRun("Aguarde, listando Pedidos...",,{||fListPed()} )) }
	*/
	Activate msDialog oDlg Centered On Init fRefresh(cProduto)
	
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
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  04/12/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED199Stru()
****************************
Local aTam   	:= {}
Local aItens 	:= {}
Local aPesos	:= {}
Local lPadrao	:=.T.
Local cLegenda  :=""


cQuery := " SELECT G1_COD, B1_DESC, G1_COMP, G1_QUANT, G1_TRT, SG1.R_E_C_N_O_ SG1REG "
cQuery += "	FROM " + retSqlName("SG1") + " SG1 (NOLOCK) "
cQuery += " INNER JOIN  " + retSqlName("SB1") + " SB1 (NOLOCK) ON B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=G1_COD AND SB1.D_E_L_E_T_<>'*' AND B1_MSBLQL<>'1'  "
cQuery += " WHERE G1_FILIAL='"+xFilial("SG1")+"' AND G1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND G1_COMP NOT LIKE 'MOD%' AND  G1_COMP='"+mv_par03+"' AND "
cQuery += " 	( ( B1_REVATU=' ' AND G1_REVINI=' ') OR (G1_REVINI<=B1_REVATU AND G1_REVFIM>=B1_REVATU )) AND SG1.D_E_L_E_T_<>'*'  "
cQuery += " ORDER BY G1_COD "

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

DBselectArea("TMP2")

While TMP2->(!Eof())
	
	aadd(aItens,{"LBOK",G1_COD, B1_DESC,  G1_COMP, G1_QUANT, G1_TRT , mv_par04, 0, SG1REG ,.f.	})
	
	TMP2->(Dbskip())
End


Return aItens


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  04/12/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED199Oper()
****************************
Local aTam   	:= {}
Local aItens 	:= {}
Local aPesos	:= {}
Local lPadrao	:=.T.
Local cLegenda  :=""


cQuery := " SELECT G2_CODIGO, G2_PRODUTO, G2_OPERAC, G2_DESCRI, G2_LOTEPAD, G2_TEMPAD, G2_MAT01 , G2_MAT02, G2_MAT03, G2_MAT04, G2_MAT05, SG2.R_E_C_N_O_  SG2REG "
cQuery += "	FROM " + retSqlName("SG2") + " SG2 (NOLOCK) "
cQuery += " INNER JOIN  " + retSqlName("SB1") + " SB1 (NOLOCK) ON B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=G2_PRODUTO AND SB1.D_E_L_E_T_<>'*' AND B1_MSBLQL<>'1'  "
cQuery += " INNER JOIN  " + retSqlName("SG1") + " SG1 (NOLOCK) ON G1_FILIAL='"+xFilial("SG1")+"' AND G1_COD=G2_PRODUTO  AND G1_COMP NOT LIKE 'MOD%' AND  G1_COMP='"+mv_par03+"' AND "
cQuery += " 	( ( B1_REVATU=' ' AND G1_REVINI=' ') OR (G1_REVINI<=B1_REVATU AND G1_REVFIM>=B1_REVATU )) AND SG1.D_E_L_E_T_<>'*'
cQuery += " WHERE G2_FILIAL='"+xFilial("SG2")+"' AND G2_PRODUTO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND G2_CODIGO=B1_OPERPAD  AND SG2.D_E_L_E_T_<>'*'  "
cQuery += " ORDER BY G2_OPERAC "


If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)


DBselectArea("TMP2")

While TMP2->(!Eof())
	
	aadd(aItens,{G2_CODIGO, G2_PRODUTO, G2_OPERAC, G2_DESCRI, G2_LOTEPAD, G2_TEMPAD, G2_MAT01 , G2_MAT02, G2_MAT03, G2_MAT04, G2_MAT05, SG2REG ,.f.	})
	
	TMP2->(Dbskip())
End


Return aItens



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  04/12/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader(nOpc)
*****************************
Local aHdr := {}

SX3->(DbSetOrder(2))

If nOpc == 0
	

	Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})
	
	SX3->(dbSeek("G1_COD"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	
	SX3->(dbSeek("B1_DESC"))
	Aadd(aHdr,{"Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	
	SX3->(dbSeek("G1_COMP"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	
	SX3->(dbSeek("G1_QUANT"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	
	SX3->(dbSeek("G1_TRT"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	
	SX3->(dbSeek("G1_COMP"))
	Aadd(aHdr,{"Novo Componente" , "TR_COMP" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	SX3->(dbSeek("G1_QUANT"))
	Aadd(aHdr,{"Nova Quantidade" , "TR_QUANT" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	Aadd(aHdr, {"Registro SG1","REGSG1","",10,0,".F.","","N","","V","","","","V"})
	
	
ElseIf nOpc == 1
	
	SX3->(dbSeek("G2_CODIGO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	SX3->(dbSeek("G2_PRODUTO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	SX3->(dbSeek("G2_OPERAC"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	SX3->(dbSeek("G2_DESCRI"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	SX3->(dbSeek("G2_LOTEPAD"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	SX3->(dbSeek("G2_TEMPAD"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	SX3->(dbSeek("G2_MAT01"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	SX3->(dbSeek("G2_MAT02"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	SX3->(dbSeek("G2_MAT03"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	SX3->(dbSeek("G2_MAT04"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	SX3->(dbSeek("G2_MAT05"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})
	
	Aadd(aHdr, {"Registro SG2","REGSG2","",10,0,".F.","","N","","V","","","","V"})
	
End

Return aHdr



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณFabricio Cargnin    บ Data ณ  04/17/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava็ใo dos dados                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VED199A()
***********************
Local lRet

If  Aviso("Confirma","Confirma ajuste das estruturas e roteiros?",{"Sim","Nใo"})==1
	
	MsgRun("Aguarde, validando estruturas informadas...",, {|| lRet:=fValidaEstr()})
	
	If lRet
		
		MsgRun("Aguarde, validando opera็๕es informadas...",, {|| lRet:=fValidaRoteiro()})
		
		If lRet
			
///			MsgRun("Aguarde, validando cadastros informados...",, {|| 	lRet:=fGrava()})

			Processa( {|lRet| lRet:=fGrava( @lRet ) },"Processando Estruturas","Aguarde...")
			
		Endif
		
	Endif
	
	If lRet
		Alert("Estruturas e roteiros de opera็ใo atualizadas com sucesso!")
		oDlg:End()
	Else
		Alert("Erros durante o processo! Verifique os erros apresentados e refa็a a opera็ใo!")
		oDlg:End()
	Endif
	
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณFabricio Cargnin    บ Data ณ  04/17/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo das estruturas                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValidaEstr()
*****************************
Local lRet:=.T.
Local i

For i:=1 to len(oEstrut:aCols)
	
	If oEstrut:aCols[i][8]<=0
		Alert("Verifique a quantidade informada do componente para o produto "+oEstrut:aCols[i][2]+"! Apenas quantidades positivas sใo permitidas!")
		lRet:=.F.
		Return lRet
	Endif
	
Next i

Return lRet


Static Function fValidaRoteiro()
********************************
Local lRet:=.T.
Local i

For i:=1 to len(aOper)
	
	If aOper[i][5]<=0
		Alert("Verifique o lote padrao do roteiro do produto "+aOper[i][2]+"! Apenas quantidades positivas sใo permitidas!")
		lRet:=.F.
		Return lRet
	Endif
	
	If aOper[i][6]<=0
		Alert("Verifique o tempo padrao do roteiro do produto "+aOper[i][2]+"! Apenas quantidades positivas sใo permitidas!")
		lRet:=.F.
		Return lRet
	Endif
	
Next i

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  04/12/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGrava()
************************
Local i
Local nPosCod	:=aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "G1_COD"})
Local nPosComp	:=aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "G1_COMP"})
Local nPosTRT	:=aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "G1_TRT"})
Local nPosQuant	:=aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "G1_QUANT"})
Local nPosCompN	:=aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "TR_COMP"})
Local nPosQuanN	:=aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "TR_QUANT"})
Local nPosFLAG	:= aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "OK"})

ProcRegua(len(oEstrut:aCols))


For i:=1 to len(oEstrut:aCols)
	
	If !oEstrut:aCols[i][len(oEstrut:aHeader)+1] .and. oEstrut:aCols[i][nPosFLAG]=="LBOK"/// Deletados jแ foram processados

		Begin Transaction
		 
		lRet:=fAltEstru(oEstrut:aCols[i][nPosCod],oEstrut:aCols[i][nPosComp],oEstrut:aCols[i][nPosTRT],oEstrut:aCols[i][nPosQuant],oEstrut:aCols[i][nPosCompN],oEstrut:aCols[i][nPosQuanN])
		If !lRet
			Return lRet
		Else
			If mv_par05==1
				lRet:=fIncRot(oEstrut:aCols[i][nPosCod])
			Else
				lRet:=fAltRot(oEstrut:aCols[i][nPosCod])
			Endif
		Endif
	
		If !lRet
			Return lRet
		Else
			oEstrut:aCols[i][len(oEstrut:aHeader)+1]:=.T.
		Endif
		
		End Transaction
	
	Endif
    IncProc()
    
Next i


Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  04/29/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAltEstru(cCod,cComp,cTRT,nQuantAtu,cCompNew,nNewQuant)
************************************************************************
Local aCab  :={}
Local aItem := {}
Local aGets	:= {}
Local lOK	:= .T.
Local cString
Local nOpc := 4
Local lRet:=.T.
Local cRevAtu:=""
Private lMsErroAuto := .F.

SB1->(DBSetOrder(1))

If SB1->(DBSeek(xFilial("SB1")+cCod))

	nOpc:=4
	
	SB1->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+cCod))
	
	cRevAtu:=SB1->B1_REVATU
	
	SG1->(DBSetOrder(1))
	SG1->(DBSeek(xFilial("SG1")+SB1->B1_COD+cCompNew))
	
	cTRT:=" "
	While SG1->(G1_COD+G1_COMP)==SB1->B1_COD+cCompNew
		cTRT:=SG1->G1_TRT
		SG1->(DBSkip())
	End
	
	If !Empty(cTRT)
		cTRT:=Soma1(cTRT)
	Endif
	
	aItem:={}
	
	aCab := {	{"G1_COD"		,SB1->B1_COD		,NIL},;
	{"G1_QUANT"		,SB1->B1_QB   		,NIL},;
	{"ATUREVSB1"	,"S"   		,NIL},;
	{"NIVALT"		,"N"				,NIL}} //A variavel NIVALT eh utilizada pra recalcular ou nao a estrutura
	
	SG1->(DBSeek(xFilial("SG1")+SB1->B1_COD))
	
	cIni:="01"
	cFim:="99"
	While SG1->(!Eof()).and. SG1->G1_COD==SB1->B1_COD
		
		If SG1->G1_REVFIM>=SB1->B1_REVATU .and. SG1->G1_REVINI<=SB1->B1_REVATU ///.and. SG1->G1_COD<>cComp
			
			aGets := {}
			aadd(aGets,	{"G1_COD"		,SG1->G1_COD	,NIL})
			aadd(aGets,	{"G1_COMP"		,SG1->G1_COMP	,NIL})
			aadd(aGets,	{"G1_QUANT"		,SG1->G1_QUANT	,NIL})
			aadd(aGets,	{"G1_INI"		,SG1->G1_INI	,NIL})
			If  SG1->G1_COD==cComp
				aadd(aGets,	{"G1_FIM"		,dDatabase	,NIL})
			Endif
			aadd(aGets,	{"G1_TRT"		,SG1->G1_TRT	,NIL})
			aAdd(aGets, {"G1_NIV"     , SG1->G1_NIV	  	,Nil})
			aAdd(aGets, {"G1_NIVINV"  , SG1->G1_NIVINV	,Nil})
			///				aadd(aGets,	{"G1_REVINI"	,SG1->G1_REVINI	,NIL})
			aadd(aGets,	{"G1_REVFIM"	,SG1->G1_REVFIM	,NIL})
			
			aadd(aItem,aGets)
			
			cIni:=SG1->G1_NIV
			cFim:=SG1->G1_NIVINV
			
		Endif
		
		SG1->(DBSkip())
		
	End
	
	aGets := {}
	
	aadd(aGets,	{"G1_COD"		,SB1->B1_COD	,NIL})
	aadd(aGets,	{"G1_COMP"		,cCompNew 		,NIL})
	aadd(aGets,	{"G1_QUANT"		,nNewQuant		,NIL})
	aadd(aGets,	{"G1_INI"		,DDATABASE		,NIL})
	aadd(aGets,	{"G1_FIM"		,CTOD("31/12/49"),NIL})
	aadd(aGets,	{"G1_TRT"		,cTRT			,NIL})
	aAdd(aGets,	{"G1_NIV"     	,cIni           ,NIL})
	aAdd(aGets,	{"G1_NIVINV"  	,cFim			,NIL})
	///		aadd(aGets,	{"G1_REVINI"	,SB1->B1_REVATU ,NIL})
	aadd(aGets,	{"G1_REVFIM"	,"ZZZ"			,NIL})
	aadd(aItem,aGets)
	
	SG1->(DBSetOrder(1))
	SG1->(DBSeek(xFilial("SG1")+SB1->B1_COD))
	
	MSExecAuto({|x,y,z| mata200(x,y,z)},aCab,aItem,nOpc) //Alteracao
	
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
		lRet:=.F.
	Else

/*  Via rotina automแtica 

        Alert("Feita primeira altera็ใo")
		SB1->(DBSetOrder(1))
		SB1->(DBSeek(xFilial("SB1")+cCod))
		
		SG1->(DBSetOrder(1))
		SG1->(DBSeek(xFilial("SG1")+SB1->B1_COD+cComp))
	
		Private cVeDRev199:=cRevAtu
	
		aCab := {	{"G1_COD"		,SB1->B1_COD		,NIL},;
		{"G1_QUANT"		,SB1->B1_QB   		,NIL},;
		{"ATUREVSB1"	,"S"   		,NIL},;
		{"NIVALT"		,"N"				,NIL}} //A variavel NIVALT eh utilizada pra recalcular ou nao a estrutura
		
		aGets := {}
		aadd(aGets,	{"G1_COD"		,SB1->B1_COD			,NIL})
		aadd(aGets,	{"G1_COMP"		,SG1->G1_COMP			,NIL})
		aadd(aGets,	{"G1_TRT"		,SG1->G1_TRT				,NIL})
		aadd(aGets,	{"G1_QUANT"		,SG1->G1_QUANT			,NIL})
		aadd(aGets,	{"G1_REVFIM"	,cRevAtu		,NIL})
		///	aadd(aGets,	{"G1_INI"		,CTOD("01/01/01")	,NIL})
		aadd(aGets,	{"G1_FIM"		,DDATABASE			,NIL})
		
		aadd(aItem,aGets)                                                 \
		
		MSExecAuto({|x,y,z| mata200(x,y,z)},aCab,aItem,nOpc) //Altera็ใo
		
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			lRet:=.F.
		Endif

	Endif	
 */
		SB1->(DBSetOrder(1))
		SB1->(DBSeek(xFilial("SB1")+cCod))
		SG1->(DBSetOrder(1))
		SG1->(DBSeek(xFilial("SG1")+SB1->B1_COD+cComp))
		
		While SG1->(G1_COD+G1_COMP)==SB1->B1_COD+cComp .and. SG1->G1_FILIAL==xFilial("SG1").and. SG1->(!Eof())
			If SG1->G1_REVFIM>=SB1->B1_REVATU .and. SG1->G1_REVINI<=SB1->B1_REVATU
				Reclock("SG1",.F.)
				SG1->G1_REVFIM:=cRevAtu
				If Empty(cRevAtu).and.SG1->G1_REVINI<>' ' 
					SG1->G1_REVINI:=cRevAtu
				Endif
				SG1->(MSUnlock())
			Endif
			SG1->(DBSkip())
		End
	
		SB1->(DBSetOrder(1))
		SB1->(DBSeek(xFilial("SB1")+cCod))
	    If 	cRevAtu==SB1->B1_REVATU
			Reclock("SB1",.F.)
			SB1->B1_REVATU:=SOMA1(cRevAtu)
			SB1->(MSUnlock())
	    Endif

	
	Endif
	
	
	///	Endif
	
	
Else
	lRet:=.F.
	Alert("Produto nใo localizado")
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  04/12/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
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

u_xPutSx1(cPerg,"01","Produto De"			,"","","mv_ch1","C",15,0,1,"G","","SB1"	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o Produto Inicial"},{""},{""})
u_xPutSx1(cPerg,"02","Produto Ate"			,"","","mv_ch2","C",15,0,1,"G","","SB1"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o Produto Final"},{""},{""})
u_xPutSx1(cPerg,"03","Componente Atual"		,"","","mv_ch3","C",15,0,1,"G","","SB1"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o Produto Final"},{""},{""})
u_xPutSx1(cPerg,"04","Novo Componente"		,"","","mv_ch4","C",15,0,1,"G","","SB1"	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o Produto Final"},{""},{""})
u_xPutSx1(cPerg,"05","Revisar Roteiro"		,"","","mv_ch1","N",01,0,1,"C","",""	,"","","mv_par05","Sim-Gera Nova Revisao","","","","Nใo-Altera Apenas","","","","","","","","","","","",{"Define se cria uma nova revisao do roteiro com o novo produto"},{""},{""})

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  04/29/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza grid de opera็๕es                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VD199Ref(cProduto)
**********************************
Local i
Local aColsOper:={}
Local lRet:=.T.
Local cProdAtu
Local j
Default cProduto:=oEstrut:aCols[oEstrut:nAt][2]

If Len(oOpera:aCols)<>0
	
	cProdAtu:=oOpera:aCols[1][2]
	
	For i:=1 to len(aOper)
		If aOper[i][2]==cProdAtu
			For j:=1 to len(oOpera:aCols)
				If aOper[i][3]==oOpera:aCols[j][3]
					aOper[i]:=oOpera:aCols[j]
				Endif
			Next j
		Endif
	Next i
	
Endif

oOpera:aCols:={}

For i:=1 to len(aOper)
	If aOper[i][2]==cProduto
		aadd(oOpera:aCols,aOper[i])
	Endif
Next i

If Len(oOpera:aCols)==0
	aColsAux:={{" ", " "," "," ",0,0," "," "," "," "," ",0,.t.}}
Endif


oOpera:oBrowse:Refresh()
oDlg:Refresh()

Return lRet


User function VD99LOK()
***********************
Local lRet:=.T.


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณFAbricio Cargnin    บ Data ณ  04/29/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Altera roteiro                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fAltRot(cProduto)
*********************************
Local lRet:=.T.
Local cProduto:=""
Local i:=aScan(aOper,{|x| AllTrim(x[2]) == cProduto })

///                   1           2        3          4            5          6         7          8          9        10        11        12
///	aadd(aItens,{G2_CODIGO, G2_PRODUTO, G2_OPERAC, G2_DESCRI, G2_LOTEPAD, G2_TEMPAD, G2_MAT01 , G2_MAT02, G2_MAT03, G2_MAT04, G2_MAT05, SG2REG ,.f.	})


While aOper[i][2]==cProduto
	
	SG2->(DBGoto(aOper[i][12]))
	
	Reclock("SG2",.F.)
	SG2->G2_LOTEPAD	:=aOper[i][5]
	SG2->G2_TEMPAD	:=aOper[i][6]
	SG2->G2_MAT01	:=aOper[i][7]
	SG2->G2_MAT02	:=aOper[i][8]
	SG2->G2_MAT03	:=aOper[i][9]
	SG2->G2_MAT04	:=aOper[i][10]
	SG2->G2_MAT05	:=aOper[i][11]
	SG2->(MSUnlock())
	i++
	
End

Return lRet


Static Function fGetMaxRot(cProduto)
************************************
Local cNewRot:="01"

cQuery:=" SELECT MAX(G2_CODIGO) G2_CODIGO FROM "+RetSqlTab("SG2")+" WHERE "+RetSqlCond("SG2")+" AND G2_PRODUTO='"+cProduto+"'"

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

If TMP2->(!Eof())
	cNewRot:=Soma1(TMP2->G2_CODIGO)
	
Endif

Return cNewRot


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณFabricio Cargnin    บ Data ณ  04/29/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclusใo de roteiro de opera็๕es via rotina automแtica     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//Inclusใo de um roteiro
Static Function fIncRot(cProduto)
********************************
Local oModel, oMdlDet, oMdlH3
Local cErro  := ""
Local lRet   := .T.
Local i:=aScan(aOper,{|x| x[2] == cProduto })
Local lPri:=.T.
Local cDescOper:=""

If i<>0
	
	SG2->(DBGoto(aOper[i][12]))
	SB1->(DBSetOrder(1))	

	cNewRot:=fGetMaxRot(cProduto)
	
	INCLUI := .T.
	ALTERA := .F.
	
	oModel := FWLoadModel('MATA632') //Carrega o modelo do programa MATA632
	
	oModel:SetOperation(MODEL_OPERATION_INSERT) //Seta a opera็ใo de inclusใo no modelo.
	
	If oModel:Activate() //Ativa o modelo.
		
		If !oModel:SetValue("MATA632_CAB","G2_CODIGO" , cNewRot) //Atribui o c๓digo do roteiro no modelo. (G2_CODIGO)
			//Se ocorreu algum erro na atribui็fabricioใo, recupera o erro.
			cErro := getErr(oModel)
			lRet := .F.
		EndIf
		If lRet .And. !oModel:SetValue("MATA632_CAB","G2_PRODUTO", SG2->G2_PRODUTO) //Atribui o c๓digo do produto no modelo. (G2_PRODUTO)
			//Se ocorreu algum erro na atribui็ใo, recupera o erro.
			cErro := getErr(oModel)
			lRet := .F.
		EndIf
		
		oMdlDet := oModel:GetModel("MATA632_SG2") //Recupera o submodelo detalhe.
		
		While i<=len(aOper) .and. aOper[i][2]==cProduto 

			
			If !lPri
				If lRet .And. !oMdlDet:AddLine() //Adiciona uma nova linha no modelo detalhe
					//Se ocorreu algum erro ao adicionar uma nova linha, recupera o erro
					cErro := getErr(oModel)
					lRet := .F.
				EndIf
			Endif

			SG2->(DBGoto(aOper[i][12]))
			cDescOper:=SG2->G2_DESCRI
			regtomemory("SG2")
						
			If lRet .And. !oMdlDet:SetValue("G2_OPERAC",M->G2_OPERAC) //Atribui o c๓digo da opera็ใo no modelo. (G2_OPERAC)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf                                      
			
			If lRet .And. !oMdlDet:SetValue("G2_RECURSO",M->G2_RECURSO) //Atribui o c๓digo do recurso no modelo. (G2_RECURSO)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			
			If lRet .And. !oMdlDet:SetValue("G2_FERRAM",M->G2_FERRAM) //Atribui o c๓digo do recurso no modelo. (G2_RECURSO)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

			If lRet .And. !oMdlDet:SetValue("G2_SETUP",M->G2_SETUP) //Atribui o tempo de setup no modelo. (G2_SETUP)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			
			///                   1           2        3          4            5          6         7          8          9        10        11        12
			///	aadd(aItens,{G2_CODIGO, G2_PRODUTO, G2_OPERAC, G2_DESCRI, G2_LOTEPAD, G2_TEMPAD, G2_MAT01 , G2_MAT02, G2_MAT03, G2_MAT04, G2_MAT05, SG2REG ,.f.	})
			
			
			If lRet .And. !oMdlDet:SetValue("G2_LOTEPAD",aOper[i][5]) //Atribui o lote padrใo no modelo. (G2_LOTEPAD)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			
			If lRet .And. !oMdlDet:SetValue("G2_TEMPAD",aOper[i][6]) //Atribui o tempo padrใo no modelo. (G2_TEMPAD)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			If lRet .And. !oMdlDet:SetValue("G2_TPOPER",M->G2_TPOPER) //Atribui o tipo de opera็ใo no modelo. (G2_TPOPER)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			If lRet .And. !oMdlDet:SetValue("G2_CTRAB",M->G2_CTRAB) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

			
			If lRet .And. !oMdlDet:SetValue("G2_MAT01",aOper[i][7]) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

			If lRet .And. !oMdlDet:SetValue("G2_MP1",M->G2_MP1) //Atribui o Centro de trabalho no modelo. (G2_MP1)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

            SB1->(DBSeek(xFilial("SB1")+aOper[i][7]))

			If lRet .And. !oMdlDet:SetValue("G2_DESC01",SB1->B1_DESC) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			
			
			If lRet .And. !oMdlDet:SetValue("G2_MAT02",aOper[i][8]) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

			If lRet .And. !oMdlDet:SetValue("G2_MP2",M->G2_MP2) //Atribui o Centro de trabalho no modelo. (G2_MP1)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

            SB1->(DBSeek(xFilial("SB1")+aOper[i][8]))

			If lRet .And. !oMdlDet:SetValue("G2_DESC02",SB1->B1_DESC) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			
			If lRet .And. !oMdlDet:SetValue("G2_MAT03",aOper[i][9]) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

			If lRet .And. !oMdlDet:SetValue("G2_MP3",M->G2_MP3) //Atribui o Centro de trabalho no modelo. (G2_MP1)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

            SB1->(DBSeek(xFilial("SB1")+aOper[i][9]))

			If lRet .And. !oMdlDet:SetValue("G2_DESC03",SB1->B1_DESC) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			
			If lRet .And. !oMdlDet:SetValue("G2_MAT04",aOper[i][10]) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			
			If lRet .And. !oMdlDet:SetValue("G2_MAT05",aOper[i][11]) //Atribui o Centro de trabalho no modelo. (G2_CTRAB)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

			If lRet .And. !oMdlDet:SetValue("G2_OBS",If(Empty(M->G2_OBS),"*",M->G2_OBS)) //Atribui o Centro de trabalho no modelo. (G2_OBS)
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf

			If lRet .And. !oMdlDet:SetValue("G2_DESCRI",cDescOper) //Atribui a descri็ใo da opera็ใo no modelo. (G2_DESCRI) - Usada variแvel pois rotina automแtica estava limpando conteudo
				//Se ocorreu algum erro na atribui็ใo, recupera o erro.
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
			
			lPri:=.F.
			i++
		End
		
		
		/*
		If lRet
		//Adiciona recursos alternativos.
		oMdlH3 := oModel:GetModel("MATA632_SH3_R")
		If !oMdlH3:SetValue("H3_RECALTE",'REC03') //Atribui o Recurso alternativo
		//Se ocorreu algum erro na atribui็ใo, recupera o erro.
		cErro := getErr(oModel)
		lRet := .F.
		EndIf
		If lRet .And. !oMdlH3:SetValue("H3_TIPO",'A') //Atribui o Tipo do Recurso alternativo
		//Se ocorreu algum erro na atribui็ใo, recupera o erro.
		cErro := getErr(oModel)
		lRet := .F.
		EndIf
		EndIf
		*/
		
		
		If lRet
			If oModel:VldData() //Valida as informa็๕es
				lRet := oModel:CommitData() //Efetiva o cadastro.
				If !lRet
					cErro := getErr(oModel)
				EndIf
			Else
				cErro := getErr(oModel)
				lRet := .F.
			EndIf
		EndIf
		oModel:DeActivate() //Desativa o modelo.

		SB1->(DBSetOrder(1))
		SB1->(DBSeek(xFilial("SB1")+cProduto))
		Reclock("SB1",.F.)
		SB1->B1_OPERPAD:=cNewRot
		SB1->(MSUnlock())


	Else
		lRet := .F.
	Endif
	
Endif

Return lRet



Static Function getErr(oMdl)
****************************

Local aErro := oMdl:GetErrorMessage()
Local cErro := ""
cErro := aErro[MODEL_MSGERR_IDFORM]+":"+;
aErro[MODEL_MSGERR_IDFIELD]+":"+;
aErro[MODEL_MSGERR_IDFORMERR]+":"+;
aErro[MODEL_MSGERR_IDFIELDERR]+":"+;
aErro[MODEL_MSGERR_ID]+;
aErro[MODEL_MSGERR_MESSAGE]+"/"+aErro[MODEL_MSGERR_SOLUCTION]

DisarmTransaction()

Alert(cErro)

Conout(cErro)

Return cErro


Static Function fMark()
***********************
Local nLin    := oEstrut:oBrowse:nAt
Local nPosFLAG:= aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "OK"})

If oEstrut:aCols[oEstrut:nAt][nPosFLAG] == "LBNO"
	oEstrut:aCols[oEstrut:nAt][nPosFLAG]:= "LBOK"           // MARCADO
Else
	oEstrut:aCols[oEstrut:nAt][nPosFLAG]:= "LBNO"
EndIf

oEstrut:oBrowse:Refresh()
oDlg:Refresh()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED170    บAutor  ณFabricio Cargnin    บ Data ณ  08/22/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa produtos  na grid                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD199Pesq()
**************************
Local cPesquisa := CriaVar("B1_COD" , .F.)
Local nPosPed :=gdFieldPos("G1_COD" , oEstrut:aHeader)
Local aOpc 		:= {"1-Produto" }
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
	nPos := aScan(oEstrut:aCols , {|x| x[nPosPed] == cPesquisa })
	If nPos<>0
		oEstrut:oBrowse:nAt:=nPos
		U_VD199Ref(cPesquisa)		
		oEstrut:oBrowse:refresh()
	Else
		Alert("Produto nใo encontrado!")
	Endif
End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  05/13/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD199Inv()
**************************
Local nPosFLAG:= aScan(oEstrut:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local i

For i:=1 to len(oEstrut:aCols)
	If oEstrut:aCols[i][nPosFLAG] == "LBNO"
		oEstrut:aCols[i][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oEstrut:aCols[i][nPosFLAG]:= "LBNO"
	EndIf
Next i

oEstrut:oBrowse:Refresh()
oDlg:Refresh()

Return .T.


Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณMicrosiga           บ Data ณ  05/13/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Refresh inicial grid                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRefresh(cProduto)
**********************************

U_VD199Ref(cProduto)

///oBrow:oBrowse:Refresh()
oEstrut:oBrowse:SetFocus() 	
oEstrut:oBrowse:Refresh()
oEstrut:Refresh()
oDlg:Refresh()

Return
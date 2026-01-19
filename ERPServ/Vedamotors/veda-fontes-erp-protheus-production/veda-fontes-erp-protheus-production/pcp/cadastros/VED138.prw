#Include "colors.ch"
#Include "topconn.ch"
#Include "barra.ch"
#Include "rwmake.ch"
#Include "colors.ch"
#Include "vkey.ch"
#Include "protheus.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณFabricio Cargnin    บ Data ณ  06/02/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa de entrada de saldo de sucata.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VED138()
**********************
Private oFont08 := TFont():New("Arial",08,08,,.F.,,,,.F.,.F.)
Private aRotina   := {}
Private nLastButton:=1

While nLastButton==1
	U_VED138A(3)
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณFabricio Cargnin    บ Data ณ  06/02/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela de lan็amento da sucata                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VED138A(nOpca)
****************************
Local nUsado	:= 0
Private aHeader :={}
Private aCols	:={}
Private oFont    	:= TFont():New("ARIAL",08,12)
Private oFont32    	:= TFont():New("ARIAL",32,32)
Private oFont12    	:= TFont():New("ARIAL",12,12)
Private nQuantTot 	:= CriaVar("D3_QUANT",.F.)
Private cTipoSuc 	:= " "
Private cProduto 	:= Criavar("B1_COD")
Private cOP		 	:= Criavar("D3_OP")
Private lConfirm 	:= .f.
Private aTipoSuc	:={'D=Devolu็ใo de Estoque','B=Baixa de Material'}
Private cUnidade	:=CriaVar("B1_UM",.F.)
Private cSaldoEst	:=Space(40)
Private cDescProd	:=Criavar("B1_DESC",.F.)
Private cLoteVeda	:=Criavar("D3_LOTVEDA",.F.)
Private lZeraEmp	:=.T.

oMainWnd:ReadClientCoords()

Private oDlg := MsDialog():New(oMainWnd:nTop+100,oMainWnd:nLeft+100,oMainWnd:nBottom-100,oMainWnd:nRight-100,OemToAnsi("Movimentos de MP/APR VedaMotors"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

oPnl := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)   //// Painel total
oPnl:Align := CONTROL_ALIGN_ALLCLIENT

oPnlTop := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,95,95,,) //// Painel Topo
oPnlTop:Align := CONTROL_ALIGN_TOP

oPnlMID := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,40,40,,) //// Painel Central
oPnlMID:Align := CONTROL_ALIGN_ALLCLIENT

oPnlBot := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,30,30,,) /// Painel inferior
oPnlBot:Align := CONTROL_ALIGN_BOTTOM

@ 005,013 Say oSay Var "Tipo" Of oPnlTop Pixel Size 350,12 Color CLR_HBLUE ; oSay:oFont := oFont
Private oTPOpera:=TComboBox():New(002,60,bSetGet(cTipoSuc),aTipoSuc,70,30,oPnlTop,,,,,,.T.,,,)

@ 019,013 Say oSay Var "OP" Of oPnlTop Pixel Size 350,12 Color CLR_HBLUE ; oSay:oFont := oFont
Private oGetOP:=TGet():New(017,060,bSetGet(cOP),oPnlTop,90,10,"@!",{|| fValidSC2(oTPOpera:nAt)},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SC2")

@ 035,013 Say oSay Var "Produto" Of oPnlTop Pixel Size 350,12 Color CLR_HBLUE ; oSay:oFont := oFont
Private oGetProd:=TGet():New(032,060,bSetGet(cProduto),oPnlTop,90,10,"@!",{|| fValidSB1(cProduto,oTPOpera:nAt)},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1")

@ 050,013 Say oSay Var "Desc.Prod" Of oPnlTop Pixel Size 350,12 Color CLR_HBLUE ; oSay:oFont := oFont
Private oGetDDesc:=TGet():New(047,060,bSetGet(cDescProd),oPnlTop,255,10,,,,,,,,.T.,,,{|| .F.})

@ 005,278 Say oSay Var "Quantidade" Of oPnlTop Pixel Size 350,12 Color CLR_HBLUE ; oSay:oFont := oFont
Private oGetQuant:=TGet():New(017,155,bSetGet(nQuantTot),oPnlTop,160,27,"@E 99,999.999",{|| fValidQTD()},,,oFont32,,,.T.,,,,,,,,,,,,,,.F.)

@ 065,013 Say oSay Var "Lote Veda" Of oPnlTop Pixel Size 350,12 Color CLR_HBLUE ; oSay:oFont := oFont

Private oGetDProd:=TGet():New(062,060,bSetGet(cLoteVeda),oPnlTop,90,10,,,,,,,,.T.)

Private oSayUnid := TSay():New( 019,325,{|| cUnidade},oPnlTop,"@!",oFont32,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,100,100)

Private oSayEst := TSay():New( 010,120,{|| cSaldoEst},oPnlBot,"@!",oFont12,.F.,.F.,.F.,.T.,CLR_RED,CLR_WHITE,200,200)

Private oChkZeraEmp	:= TCheckBox():New(080,013,"Encerra baixa do material",bSetGet(lZeraEmp),oPnlTop,100,10,,,,,,,,.T.,,,)

SX3->(DBSetOrder(2))

SX3->(DbSeek("D3_OP"))
////aAdd(aHeader,{Trim(X3Titulo())    ,SX3->X3_Campo, SX3->X3_Picture, SX3->X3_Tamanho,   SX3->X3_Decimal, SX3->X3_Valid,SX3->X3_Usado,SX3->X3_Tipo,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX})
Aadd(aHeader,{Trim("OPs") , "OP" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"SC2",""})
nUsado ++

Aadd(aCols,Array(nUsado+1))
aCols[1][1] := CriaVar("D3_OP",.F.)
aCols[1][2] := .F.

@ 001,001 To (oPnlMID:nClientHeight/2)-015 ,(oPnlMID:nClientWidth/2)-001  Label oemtoansi("Ordens de Produ็ใo") Of oPnlMID Pixel

Private MBPro := MsNewGetDados():New(010, 010, (oPnlMID:nClientHeight/2)-020, (oPnlMID:nClientWidth/2)-005, GD_DELETE ,"AllwaysTrue","AllwaysTrue" , ,{"OP"} , , , , , , oPnlMID  ,aHeader,aCols)

oBotaoOK	:= TButton():New(005,005,"&Confirmar",oPnlBot,{|| fConfirma()},50,20,,oFont08,,.T.)
oBotaoCan	:= TButton():New(005,060,"&Fechar",oPnlBot,{|| oDlg:End(),nLastButton:=0 },50,20,,oFont08,,.T.)

Activate Dialog oDlg Centered

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณFabricio Cargnin    บ Data ณ  07/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza as validacoes e gera requisi็๕es para produtos      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fConfirma()
***************************
Local i
Local aRateio	:={}
Local nPeso		:=0
Local nPesoTot  :=0
Local lRet		:=.T.
Local nCustoApr	:=0
Local lApr

Private lReqMP		:=.F.
Private cProdOrig   :=""
//// Gera็ใo do crit้rio de rateio de materiais entre as OPs informadas

lRet:=fValidaAll()

If lRet
	
	lAPR:=fVerAPR(cProduto)
	
	SD4->(DBSetOrder(2))
	For i:=1 to len(MBPro:Acols)
		If !MBPro:Acols[i][Len(MBPro:aHeader)+1]
			
			SD4->(DBSeek(xFilial("SD4")+MBPro:Acols[i][1]))
			nPeso		:=0
			
			While SD4->(!Eof()).and.SD4->D4_OP==MBPro:Acols[i][1]
				If !IsProdMod(SD4->D4_COD)
					nPeso		+=SD4->D4_QTDEORI
					nPesoTot	+=SD4->D4_QTDEORI
				Endif
				SD4->(DBSkip())
			End
			
			If oTPOpera:nAt==1 .and. lAPR
				nCustoApr:=fVerReqApr(MBPro:Acols[i][1])
			Endif
			
			If nPeso<>0
				aadd(aRateio,{MBPro:Acols[i][1],nPeso,nCustoApr,0,fVerFirstApt(MBPro:Acols[i][1])})
			Else
				Alert("Nใo foram localizados empenhos para distribui็ใo de materiais para a OP "+MBPro:Acols[i][1]+". Verifique a gera็ใo da OP com o PCP.")
				lRet:=.F.
			Endif
		Endif
	Next i
	
	
	If lRet
		If fGravaDados(oTPOpera:nAt,aRateio,nPesoTot, lApr)
			Aviso("Movimentos Gerados","Movimentos internos realizados com sucesso!",{"OK"})
		Endif
	Endif
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณFabricio Cargnin    บ Data ณ  12/06/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida็ใo dos dados digitados                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValidaAll()
****************************
Local lRet		:=.T.
Local lAPR
Local lTemMov:=	.f.
Local i
Local cOP
Local aProduto:={}
Local nTotEmp:=0
Local nTotReq:=0

If nQuantTot==0.or.  Empty(cProduto)
	Alert("Produto e quantidade sใo campos obrigat๓rios!")
	Return .F.
Endif


aProduto:=U_ConsuSB1(cProduto)

If(aProduto[1][4]=='MP' .and. (cLoteVeda=='' .or. Empty(cLoteVeda)))
	Alert("O produto '"+AllTrim(cProduto)+"' ้ uma mat้ria prima, por favor, preencha o campo 'Lote Veda'.")
	oGetDProd:SetFocus()
	Return .F.
EndIf

SB1->(DBSetOrder(1))
SD3->(DBSetOrder(1))	//// OP + Codigo
SD4->(DBSetOrder(2))  //// OP + Codigo

If !SB1->(DBSeek(xFilial("SB1")+cProduto))
	Alert("Produto nใo cadastrado!")
	Return .F.
Endif

lAPR:=fVerAPR(cProduto)

If oTPOpera:nAt==1 /// Devolu็ใo de material
	
	For i:=1 to len(MBPro:aCols)
		If !MBPro:aCols[i][len(MBPro:aHeader)+1]
			
			lTemMov:=.F.
			lProdVal:=.F.
			
			SD3->(DBSeek(xFilial("SD3")+MBPro:aCols[i][1]))
			
			While  SD3->(!Eof()).and.SD3->D3_OP==MBPro:aCols[i][1] .and. (!lProdVal .or. !lTemMov)/// Verifico as movimenta็๕es da OP
				If SD3->D3_ESTORNO<>'S'
					
					If !IsProdMod(SD3->D3_COD)
						lTemMov:=.T.
					Endif
					
					If SD3->D3_COD==cProduto
						lProdVal:=.T.
					Endif
					
					If !lProdVal .and. lApr
						lProdVal:=fVerCompApr(cProduto,MBPro:aCols[i][1] )
					Endif
				Endif
				SD3->(DBSkip())
			End
			
			If !lTemMov
				Alert("OP "+MBPro:aCols[i][1]+" nใo possui requisi็๕es registradas")
				Return .F.
			Endif
			
			If !lProdVal
				Alert("Produto invแlido informado para OP "+MBPro:aCols[i][1]+". Somente ้ permitido devolver a materia prima ou o APR correspondente.")
				Return .F.
			Endif
			
			
		Endif
	Next i
	
Else
	
	For i:=1 to len(MBPro:aCols)
		If !MBPro:aCols[i][len(MBPro:aHeader)+1]
			cOP:=Padr(MBPro:aCols[i][1],TamSx3("D4_OP")[1])
			lTemMov:=.F.
			lProdVal:=.F.
			
			lProdVal:=SD4->(DBSeek(xFilial("SD4")+Padr(MBPro:aCols[i][1],TamSx3("D4_OP")[1])+cProduto))
			 
			If !lProdVal
				SB1->(DBSetOrder(1))
				If SB1->(DBSeek(xFilial("SB1")+cProduto)).and. SB1->B1_TIPO $ ("/MX/XE/")  /// liberado baixa de Embalagem - 20/09/2018
				   lProdVal:=.T.
				Endif
			Endif

			If !lProdVal .and. lApr
				lProdVal:=fVerCompApr(cProduto,MBPro:aCols[i][1] )
			Endif
			
			If !lProdVal  /// Verifico se o produto ้ um alternativo que pode ser usado na OP
				
				cQuerySG2:=" SELECT G2_MAT02 FROM "+RetSqlTab("SG2")
				cQuerySG2+=" INNER JOIN "+RetSqlTab("SC2")+"  ON C2_FILIAL='"+xFilial("SC2")+"' AND C2_NUM='"+Subs(cOp,1,6)+"' AND C2_ITEM='"+Subs(cOp,7,2)+"' AND C2_SEQUEN='"+Subs(cOp,9,3)+"' AND "+RetSqlDel("SC2")
				cQuerySG2+=" WHERE "+RetSqlFil("SG2")+" AND "
				cQuerySG2+=" 	G2_PRODUTO=C2_PRODUTO AND "
				cQuerySG2+=" 	G2_CODIGO=(CASE WHEN C2_ROTEIRO=' ' THEN '01' ELSE C2_ROTEIRO END) AND G2_MAT02='"+cProduto+"' AND "+RetSqlDel("SG2") 


				cQuerySG2+=" UNION ALL SELECT G2_MAT03 FROM "+RetSqlTab("SG2")
				cQuerySG2+=" INNER JOIN "+RetSqlTab("SC2")+"  ON C2_FILIAL='"+xFilial("SC2")+"' AND C2_NUM='"+Subs(cOp,1,6)+"' AND C2_ITEM='"+Subs(cOp,7,2)+"' AND C2_SEQUEN='"+Subs(cOp,9,3)+"' AND "+RetSqlDel("SC2")
				cQuerySG2+=" WHERE "+RetSqlFil("SG2")+" AND "
				cQuerySG2+=" 	G2_PRODUTO=C2_PRODUTO AND "
				cQuerySG2+=" 	G2_CODIGO=(CASE WHEN C2_ROTEIRO=' ' THEN '01' ELSE C2_ROTEIRO END) AND G2_MAT03='"+cProduto+"' AND "+RetSqlDel("SG2") 

				
				If Select("SG2VAL") <> 0
					SG2VAL->(dbCloseArea())
				Endif
				
				TCQuery cQuerySG2 Alias "SG2VAL" New

				lProdVal:=SG2VAL->(!Eof())
				
			Endif
			
			If !lProdVal
				Alert("Produto invแlido informado para OP "+MBPro:aCols[i][1]+". Somente ้ permitido requisitar a materia prima ou o APR correspondente ou materiais de embalagem.")
				Return .F.
			Endif

			If lZeraEmp 
			
				SD4->(DBSeek(xFilial("SD4")+Padr(MBPro:aCols[i][1],TamSx3("D4_OP")[1])+cProduto))
				
				nTotEmp+=SD4->D4_QUANT
	
				cQuery:=" SELECT  SUM(CASE WHEN D3_TM>'500' THEN D3_QUANT ELSE D3_QUANT*-1 END) QTD FROM "+RetSqlTab("SD3")
				cQuery+=" WHERE "+RetSqlFil("SD3")
				cQuery+="   AND D3_OP='"+MBPro:aCols[i][1]+"'"
				cQuery+="   AND D3_COD='"+cProduto+"'"
				cQuery+="   AND D3_ESTORNO<>'S' "
				cQuery+="   AND "+RetSqlDel("SD3")
				
				If Select("TSD3") <> 0
					TSD3->(dbCloseArea())
				End
				
				DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSD3",.T.,.F.)
	
				nTotReq+=TSD3->QTD
		
			Endif 
		Endif
	Next i

	If lZeraEmp.and. nTotEmp > nQuantTot
		If Aviso("ATENวรO","Foram baixados "+Transf(nTotReq,"@E 9,999,999.99")+" "+SB1->B1_UM+" deste materia para esta(s) OP(s) restando um saldo de "+Transf(nTotEmp,"@E 9,999,999.99")+" "+SB1->B1_UM+". Deseja realmente encerrar os saldos de EMPENHO?",{"Sim","Nใo"})==2
			lZeraEmp:=.F.
			oChkZeraEmp:Refresh()
		Endif 
	Endif
	
Endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณFabricio Cargnin    บ Data ณ  12/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida APR informado na rotina                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fVerCompApr(cProd,cOP )
****************************************
Local lRet:=.F.
Local cQuery

cQuery:="	SELECT G1_COD, D4_COD FROM "+RetSqlTab("SG1")+", "+RetSqlTab("SC2")+" , "+RetSqlTab("SD4")+" , "+RetSqlTab("SB1")
cQuery+="	WHERE "
cQuery+="	"+RetSqlFil("SC2")+" AND C2_NUM='"+Subs(cOP,1,6)+"' AND C2_ITEM='"+Subs(cOP,7,2)+"' AND C2_SEQUEN='"+Subs(cOP,9,3)+"' AND "
cQuery+="	"+RetSqlFil("SD4")+" AND D4_OP='"+cOP+"' AND "
cQuery+="	"+RetSqlFil("SG1")+" AND G1_COMP=D4_COD AND G1_COD='"+cProd+"' AND  G1_FILIAL = '"+xFilial("SG1")+"' AND "
cQuery+="	"+RetSqlFil("SB1")+" AND B1_COD=G1_COD AND B1_GRUPO IN ('A.08') AND  B1_FILIAL = '"+xFilial("SB1")+"' AND "
cQuery+="	"+RetSqlDel("SC2")+" AND "
cQuery+="	"+RetSqlDel("SD4")+" AND "
cQuery+="	"+RetSqlDel("SB1")+" AND "
cQuery+="	"+RetSqlDel("SG1")+"  "

If Select("QSG1") <> 0
	QSG1->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSG1",.T.,.F.)

lRet:=QSG1->(!Eof())

cProdOrig:=QSG1->D4_COD

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณMicrosiga           บ Data ณ  06/02/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGravaDados(nOpca,aRateio,nPesoTot,lApr)
********************************************************

Local i
Local aAutoIts      := {}
Local aItens        := {}
Local cTpMovSai  	:= SuperGetMV("VD_TMSAIAP",.F.,"501")
Local cTpMovEntN  	:= SuperGetMV("VD_TMENTAP",.F.,"012")
Local cTpMovEntV  	:= SuperGetMV("VD_TMENTA1",.F.,"009")
Local nPercVLApr  	:= SuperGetMV("VD_APRVALP",.F.,20)
Local cTMUsar		:=""

Local nAprop		:=0
Local nQuant		:=0

Local aEmpenhos		:={}
Local nSaldoSB2		:=0
Local lValSaldo		:=SuperGetMV("VD_VL138SL",.F.,.T.)

Local lAltMov		:=SuperGetMV("VD_138ALTM",.F.,.T.)

Local lMetodoNovo:=	.T.  /// Implementado em 24/08/2020 conforme reuniใo com Jaime, Ademir e Douglas

Local cDoc			:=""

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.


If nOpca==1 //// Devolu็ใo

	/* Returado bloqueio em 31/08/2020 por Fabricio
	
	If !lApr     //// Verifica็ใo se OP estแ encerrada (Apenas reabre em caso de APR )
		For i:=1 to len(aRateio)
			SC2->(DBSetOrder(1))
			If SC2->(DBSeek(xFilial("SC2")+aRateio[i][1]))
				If !Empty(SC2->C2_DATRF) 
					Alert("Ordem de Produ็ใo "+aRateio[i][1]+" estแ encerrada. Favor verificar!")
					Return .F.
				Endif
			Endif
			
		Next
	Endif
	
	*/
	If lReqMP  /// Devolver parcial custo da MP usada (Valorizada)
		cTMUsar:=cTpMovEntV
	Else
		cTMUsar:=cTpMovEntN
	Endif
	
Else
	cTMUsar:=cTpMovSai
Endif

//aAdd(aAutoCab, {"D3_TM"      , cTMUsar            , Nil})
//aAdd(aAutoCab, {"D3_EMISSAO" , dDATABASE          , Nil})

SB1->(dbSetOrder(1))
SB1->(dbSeek(xFilial("SB1")+cProduto))

SB2->(dbSetOrder(1))

if !(SB2->(dbSeek(xFilial("SB2") + cProduto + SB1->B1_LOCPAD)))
	CriaSB2(cProduto,SB1->B1_LOCPAD)
EndIF

If lValSaldo .and. cTMUsar>"499"

	aSort(aRateio,,,{|x,y| DTOS(x[5])<DTOS(y[5])})
	
	For i:=1 to len(aRateio)
		If i==len(aRateio)
			aRateio[i][4]:=nQuantTot-nAprop
		Else
			aRateio[i][4]:=Round(nQuantTot * (aRateio[i][2]/nPesoTot),TamSX3("D3_QUANT")[2])
			nAprop+=aRateio[i][4]
		Endif
	Next i
	
	nAprop:=0
	
	For i:=1 to len(aRateio)
		nAprop+=aRateio[i][4]
		SB2->(DBSetOrder(1))
		SB2->(DBSeek(xFilial('SB2')+SB1->B1_COD + SB1->B1_LOCPAD))
			///    SaldoSB2(lNecessidade,lEmpenho,dDataFim,lConsTerc,lConsNPT,cAliasSB2,nQtdEmp,nQtdPrj,lSaldoSemR,dDtRefSld,lConsEmpSA)
		nSaldoSB2:=SaldoSB2(,.F.,,,,,,,,aRateio[i][5])
		If nSaldoSB2<nAprop
			Alert("Nใo existe saldo suficiente do produto no dia  "+DTOC(aRateio[i][5])+". Sใo necessแrios "+Transform(nAprop,"@E 99,999.99")+" e o saldo ้ de "+Transform(nSaldoSB2,"@E 99,999.99")+" . Favor verificar!")
			Return
		Endif
	Next i
	
	nAprop:=0

Endif
Begin Transaction

cDoc:=U_MaxVdDoc()

For i:=1 to len(aRateio)
	aAutoIts:={}
	
	If i==len(aRateio)
		nQuant:=nQuantTot-nAprop
	Else
		nQuant:= Round(nQuantTot * (aRateio[i][2]/nPesoTot),TamSX3("D3_QUANT")[2])
		nAprop+=nQuant
	Endif
	
	dDataOP:=dDatabase
	dDataEnc:=ctod(" ")
	
	SC2->(DBSetOrder(1))
	If SC2->(DBSeek(xFilial("SC2")+aRateio[i][1]))
		If SC2->C2_QUJE>=SC2->C2_QUANT .or. !Empty(SC2->C2_DATRF)
			dDataOP:=fVerLastApt(aRateio[i][1])
			If !Empty(SC2->C2_DATRF)
				dDataEnc:=SC2->C2_DATRF
				Reclock("SC2",.F.)
				SC2->C2_DATRF:=ctod(" ")
				SC2->(MSUnlock())
			Endif
		Endif
	Endif
	
	DbSelectArea("SD3")
	
	aAdd(aAutoIts,{"D3_DOC",NextNumero("SD3",2,"D3_DOC",.T.) ,Nil})
	
	aAdd(aAutoIts, {"D3_TM"      , cTMUsar            , Nil})
	aAdd(aAutoIts, {"D3_EMISSAO" , dDataOP          , Nil})
	
	aAdd(aAutoIts, {"D3_COD"     , cProduto		   	, Nil})
	aAdd(aAutoIts, {"D3_UM"      , SB1->B1_UM      	, Nil})
	aAdd(aAutoIts, {"D3_QUANT"   , nQuant		   	, Nil})
	aAdd(aAutoIts, {"D3_LOCAL"   , SB1->B1_LOCPAD	, Nil})
	aAdd(aAutoIts, {"D3_OP"   	 , aRateio[i][1]	, Nil})
	aAdd(aAutoIts, {"D3_LOTVEDA" , cLoteVeda	, Nil})

	aAdd(aAutoIts, {"D3_DOCVEDA" , cDoc	, Nil})
	
	If nOpca==1 .and. lReqMP 
		If lMetodoNovo  
			aAdd(aAutoIts, {"D3_CUSTO1"   , aRateio[i][3] * nQuant * (nPercVLApr/100)	, Nil})
		Else
			aAdd(aAutoIts, {"D3_CUSTO1"   , aRateio[i][3]* (nPercVLApr/100)	, Nil})
		Endif	
	Endif
	
	msExecAuto({|x,y| Mata240(x,y)},aAutoIts,3)
	
	aadd(aEmpenhos,{aRateio[i][1],nQuant})
	
	If !Empty(dDataEnc)
		SC2->(DBSetOrder(1))
		SC2->(DBSeek(xFilial("SC2")+aRateio[i][1]))
		Reclock("SC2",.F.)
		SC2->C2_DATRF:=dDataEnc
		SC2->(MSUnlock())
	Endif
	
	If lMsErroAuto
		DisarmTransaction()
		
		MostraErro()
		
		Return
	Else
		If lAltMov
			
			cQuery:=" SELECT R_E_C_N_O_ REG FROM "+RetSqlTab("SD3")
			cQuery+="  WHERE "+RetSqlCond("SD3")
			cQuery+="  	AND D3_OP='"+aRateio[i][1]+"' "
			cQuery+="  	AND D3_COD='"+cProduto+"' "
			cQuery+="  	AND D3_ESTORNO<>'S' AND D3_CF <>'RE0' AND D3_TM='999' "

			If Select("TSD3") <> 0
				TSD3->(dbCloseArea())
			End
			
			DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSD3",.T.,.F.)
			
			While TSD3->(!Eof())
				SD3->(DBGoto(TSD3->REG))

				Reclock('SD3',.F.)
				SD3->D3_OBS	:="ALT.VED138:"+SD3->D3_TM+"/"+SD3->D3_CF
				SD3->D3_TM	:=cTpMovSai
				SD3->D3_CF	:='RE0'
				
				SD3->(MSUnlock())

				TSD3->(DBSkip())
			End
			
		Endif
	Endif
	
	aAdd(	aItens, aAutoIts)
	
Next i

if Len(aItens) > 0
	
	///	msExecAuto({ |x,y,z| Mata241(x,y,z)}, aAutoCab, aItens, nOpca)
	
////	If nOpca<>1 .or. lZeraEmp   /// Alterado em 26/05/2021 para apenas zerar o empenho quando a sele็ใo estiver marcada (anteriormente quando Devolu็ใo jแ encerrava)
	If  lZeraEmp
		lMsErroAuto:=fZeraEmp(aEmpenhos)
	Endif
	
	
Endif

End Transaction


If !lMsErroAuto
	
	oDlg:End()
	
Endif

Return !lMsErroAuto



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณMicrosiga           บ Data ณ  07/22/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fValidSB1(cProduto,nTPMov,cOP)
**********************************************
Local lRet:=.t.
Local nSaldo:=0
Local i 
Default cOP:=""

SB1->(DBSetOrder(1))
SB2->(DBSetOrder(1))

If !Empty(cProduto)
	
	lRet:=SB1->(DBSeek(xFilial("SB1")+cProduto))
    
	If !lRet
		Alert("Produto Invalido! Verifique...")
	Else
		
		If Empty(cOP)
			For i:=1 to len(MBPro:Acols)
				If lRet.and.!MBPro:Acols[i][Len(MBPro:aHeader)+1]
					lRet:=!U_VDReqAut(SB1->B1_COD, MBPro:Acols[i][1])
				Endif	
			Next i
			lRet:=!U_VDReqAut(SB1->B1_COD, cOP)
		Endif
		If lRet
			cUnidade:=SB1->B1_UM
			If SB2->(DbSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD))
				nSaldo:=SB2->B2_QATU
			Endif
			cSaldoEst:="Sld.Estoque: "+Transf(nSaldo,"@E 9,999,999.99")+"("+cUnidade+")"
			cDescProd:=SB1->B1_DESC
			oGetDProd:Refresh()
			oSayUnid:Refresh()
			oSayEst:Refresh()
		Else
			lRet:=Aviso("Produto Req.Automแtica","Este produto estแ configurado para ser requisitado ou jแ foi baixado automaticamente para OP! Deseja prosseguir com a baixa?",{"Sim","Nใo"})==1
		Endif	
	Endif
	
Endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณFabricio Cargnin    บ Data ณ  11/30/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a OP e adiciona na grid                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fValidSC2(nOpca)
********************************
Local lRet 	:=.F.
Local aOPs	:={}
Local lContinua:=.T.
Local i
If !Empty(cOp)
	SC2->(DBSetOrder(1))
	
	If !SC2->(DBSeek(xFilial("SC2")+cOP))
		Alert("OP nใo cadastrada. Verifique a OP informada!")
///	ElseIf ( nOpca<>1 .and. !Empty(SC2->C2_DATRF) ) .or. (!Empty(SC2->C2_DATRF) .and.(SC2->C2_DATRF<=GetMV("MV_ULMES").or.SC2->C2_DATRF<=GetMV("MV_DBLQMOV") ) )/// Nos casos de devolu็ใo de APR faremos a reabertura da OP
	ElseIf (!Empty(SC2->C2_DATRF) .and.(SC2->C2_DATRF<=GetMV("MV_ULMES").or.SC2->C2_DATRF<=GetMV("MV_DBLQMOV") ) )/// Nos casos de devolu็ใo de APR faremos a reabertura da OP
		Alert("OP jแ encerrada ou data de encerramento anterior ao fechamento de estoques. Verifique a OP informada!")
	Else
		If nOpca<>1 .and. !Empty(SC2->C2_DATRF)
			lContinua:=Aviso("OP ENCERRADA!","Esta OP jแ foi encerrada. Confirma a reabertura e movimenta็ใo de materiais para uma OP jแ encerrada?",{"SIM","NAO"})==1
		Endif
        
        lContinua:=fValidSB1(cProduto,,cOP)
        
        If lContinua
		
			If Empty(MBPro:aCols[len(MBPro:aCols),1])
				MBPro:aCols[len(MBPro:aCols),1]:=cOP
			Else
				MBPro:AddLine(.F.,.F.)
				MBPro:aCols[len(MBPro:aCols),1]:=cOP
			Endif
			
			If oTPOpera:nAt==1
				
				aOPs:=fBuscaOP(cOP)
				
				If len(aOPs)>0
					If Aviso("OPs vinculadas","Foram localizadas outras OPs com requisi็ใo vinculadas a OP digitadas. Deseja adicionแ-las ao processo?",{"Sim","Nao"})==1
						For i:=1 to len(aOPs)
							MBPro:AddLine(.F.,.F.)
							MBPro:aCols[len(MBPro:aCols),1]:=aOPs[i]
						Next i
					Endif
				Endif
				
			Endif
			cOP:=CriaVar("D3_OP",.F.)
			MBPro:oBrowse:Refresh()
			oGetOP:Refresh()
			lRet :=.F.
		Endif
	Endif
Else
	lRet:=.T.
Endif


Return lRet


Static Function fVerReqApr(cNumOP)
**********************************
Local cQuery
Local nCustoMP:=0
Local lMetodoNovo:=	.T.  /// Implementado em 24/08/2020 conforme reuniใo com Jaime, Ademir e Douglas

If !lMetodoNovo

	cQuery:=" SELECT D3_COD,D3_LOCAL, SUM(D3_QUANT) QTD FROM "+RetSqlTab("SD3")+","+RetSqlTab("SB1")
	cQuery+=" WHERE "+RetSqlFil("SD3")
	cQuery+="   AND D3_OP='"+cNumOP+"'"
	cQuery+="   AND D3_CF LIKE 'RE%' AND D3_ESTORNO<>'S' "
	cQuery+="   AND "+RetSqlFil("SB1")
	cQuery+="   AND B1_COD=D3_COD "
	cQuery+="   AND B1_TIPO='MP' "
	cQuery+="   AND "+RetSqlDel("SD3")
	cQuery+="   AND "+RetSqlDel("SB1")
	cQuery+=" GROUP BY D3_COD, D3_LOCAL "
	
	If Select("TSD3") <> 0
		TSD3->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSD3",.T.,.F.)
	
	SB9->(DBSetOrder(1))
	SB2->(DBSetOrder(1))
	
	While TSD3->(!Eof())
		
		If SB9->(DBSeek(xFilial("SB9")+TSD3->D3_COD+TSD3->D3_LOCAL+DTOS(GETMV("MV_ULMES"))))  /// Busco custo do ๚ltimo fechamento da MP
			nCustoMP+=SB9->B9_CM1*TSD3->QTD
		ElseIf SB2->(DBSeek(xFilial("SB2")+TSD3->D3_COD+TSD3->D3_LOCAL))  /// Caso nใo localizado busco custo do atual da MP
			nCustoMP+=SB2->B2_CM1*TSD3->QTD
		Endif
		
		lReqMP:=.T.
		
		TSD3->(DBSkip())
	End
Else

	cQuery:=" SELECT G1_COD, B1_COD, B9_COD, B1_PESO ,B9_CM1 " 
	cQuery+=" FROM "+RetSqlTab("SB9")
	cQuery+=" INNER JOIN "+RetSqlTab("SG1")+" (NOLOCK) ON G1_FILIAL='"+xFilial("SG1")+"' AND G1_COD='"+cProduto+"' AND SG1.D_E_L_E_T_<>'*' " 
	cQuery+=" INNER JOIN "+RetSqlTab("SB1")+" (NOLOCK) ON B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=G1_COMP AND SB1.D_E_L_E_T_<>'*' " 
	cQuery+=" WHERE "
	cQuery+="  		SB9.B9_FILIAL='"+xFilial("SB9")+"' AND SB9.B9_DATA='"+DTOS(GetMV("MV_ULMES"))+"' AND SB9.B9_COD=G1_COMP AND SB9.D_E_L_E_T_<>'*' AND " 
	cQuery+=" 		B1_PESO<>0 AND SB9.B9_CM1<>0 AND B9_LOCAL=B1_LOCPAD  "

	If Select("TSB9") <> 0
		TSB9->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB9",.T.,.F.)

	If TSB9->B9_CM1<>0
		lReqMP:=.T.
		nCustoMP:=TSB9->(B9_CM1/B1_PESO)
	Else
		lReqMP:=.F.
	Endif

Endif


Return nCustoMP



Static Function fBuscaOP(cNumOP)
**********************************
Local cQuery
Local cOPIn	  	:="('"
Local aOps		:={}

cQuery:=" SELECT DISTINCT D3_DOCVEDA FROM "+RetSqlTab("SD3")+","+RetSqlTab("SB1")
cQuery+=" WHERE "+RetSqlFil("SD3")
cQuery+="   AND D3_OP='"+cNumOP+"'"
cQuery+="   AND D3_CF LIKE 'RE%' AND D3_ESTORNO<>'S' "
cQuery+="   AND "+RetSqlFil("SB1")
cQuery+="   AND B1_COD=D3_COD AND D3_DOCVEDA<>' ' "
cQuery+="   AND "+RetSqlDel("SD3")
cQuery+="   AND "+RetSqlDel("SB1")

If Select("TSD3") <> 0
	TSD3->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSD3",.T.,.F.)

If TSD3->(!Eof())
	
	While TSD3->(!Eof())
		cOPIn+=TSD3->D3_DOCVEDA+"','"
		TSD3->(DBSkip())
	End
	
	cOPIn:=Subs(cOPIn,1,len(Alltrim(cOPIn))-2)+")"
	
	cQuery:=" SELECT DISTINCT D3_OP FROM "+RetSqlTab("SD3")
	cQuery+=" WHERE "+RetSqlFil("SD3")
	cQuery+="   AND D3_OP<>'"+cNumOP+"'"
	cQuery+="   AND D3_DOCVEDA IN "+cOPIn
	cQuery+="   AND D3_CF LIKE 'RE%' AND D3_ESTORNO<>'S' "
	cQuery+="   AND "+RetSqlDel("SD3")
	
	If Select("TSD3") <> 0
		TSD3->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSD3",.T.,.F.)
	
	While TSD3->(!Eof())
		aadd(aOPs,TSD3->D3_OP)
		TSD3->(DBSkip())
	End
	
	
Endif

Return aOPs


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณFabricio Cargnin    บ Data ณ  12/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para verificar se produto ้ um APR                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVerAPR(cProd)
******************************
Local lAPR
Local cGrupoAPR	:="A.08"

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+cProd))

lAPR:=Alltrim(SB1->B1_GRUPO)$cGrupoAPR

Return lApr


Static Function fValidQTD()
***************************
Local lRet		:=.T.
Local lPassou	:=.F.
Local cOPsIN
Local cQuery, i
///nQuantTot

If nQuantTot>0
	
	If oTPOpera:nAt==2 /// Requisi็ใo de Materiais
		
		cOPsIn:="("
		
		For i:=1 to len(MBPro:aCols)
			If !MBPro:aCols[i][len(MBPro:aHeader)+1]
				cOPsIn+="'"+MBPro:aCols[i][1]+"',"
				lPassou:=.T.
			Endif
		Next
		
		If lPassou
			cOPsIn:=Subs(cOPsIn,1,len(cOPsIn)-1)+")"
			cQuery:=" SELECT SUM(CASE WHEN D3_TM>'500' THEN D3_QUANT ELSE (D3_QUANT*-1) END) D3_QUANT FROM "+RetSqlName("SD3")+" WHERE "+RetSqlFil("SD3")+" AND D3_OP IN "+cOPsIn+" AND D3_COD = '"+cProduto+"' AND D3_ESTORNO<>'S' AND (D3_CF LIKE 'RE%' OR D3_CF LIKE 'DE%') AND D_E_L_E_T_<>'*' "
			
			If Select("TMPD3") <> 0
				TMPD3->(dbCloseArea())
			End
			
			DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPD3",.T.,.F.)
			
			If TMPD3->D3_QUANT >0
				
				SB1->(DBSetOrder(1))
				SB1->(DBSeek(xFilial("SB1")+cProduto))
				
				If nQuantTot>TMPD3->D3_QUANT
					If Aviso("ATENวรO","Jแ foram baixados "+Transf(TMPD3->D3_QUANT,"@E 9,999,999.99")+" "+SB1->B1_UM+" deste materia para esta(s) OP(s). Deseja baixar apenas o SALDO?",{"Sim","Nใo"})==1
						nQuantTot-=TMPD3->D3_QUANT
						oGetQuant:Refresh()
					Endif
				Else
					Aviso("ATENวรO","Jแ foram baixados "+Transf(TMPD3->D3_QUANT,"@E 9,999,999.99")+" "+SB1->B1_UM+" deste materia para esta(s) OP(s). Deseja baixar apenas o SALDO?",{"Continua"})
				Endif
			Endif
			
			TMPD3->(dbCloseArea())
			
		Endif
		
	Endif
	
Else
	lRet:=.F.
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณFabricio Cargnin    บ Data ณ  02/25/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณZera empenhos das MPs quando produto requisitado for APR    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static function fZeraEmp(aEmpenhos)
*********************************
Local aHeader:={}
Local i
Local dDataEnc:=ctod(" ")
Local aItens:={}
Local lAltera:=.F.
Private lMsErroAuto 	:= .F.
Private lMsHelpAuto    	:= .T.

For i:=1 to len(aEmpenhos)
	
	lMsErroAuto 	:= .F.
	lMsHelpAuto    	:= .T.
	
	SD4->(DBSetOrder(2))
	SD4->(DBSeek(xFilial("SD4")+aEmpenhos[i][1]))

	aCab := {{"D4_OP",SD4->D4_OP  ,NIL},;
            {"INDEX",2,Nil}}

	aItens:={}

	SC2->(DBSetOrder(1))
	SC2->(DBSeek(xFilial("SC2")+Padr(aEmpenhos[i][1],TamSx3("D4_OP")[1])))
	dDataEnc:=SC2->C2_DATRF

	While SD4->D4_OP==Padr(aEmpenhos[i][1],TamSx3("D4_OP")[1]) .and. SD4->(!Eof())
		lAltera:=.F.
		aHeader:={}

		If (SD4->D4_COD=cProdOrig.or.SD4->D4_COD==cProduto)  .and. SD4->D4_QUANT>0   //// Baixa o empenho apenas do produto requisitado ou da MP referente ao APR baixado

			SB1->(DBSetOrder(1))
			If SB1->(DBSeek(xFilial("SB1")+SD4->D4_COD)).and. (SB1->B1_TIPO=="MP".or.SB1->B1_TIPO=="AP".or.SB1->B1_TIPO=="MZ".or.SB1->B1_TIPO=="PS")
					
				///				If fVerSomaApt(SD4->D4_OP, SD4->D4_COD, aEmpenhos[i][2]) //// Regra definida em 30/03/17 -> apenas zera o empenho caso a quantidade requisitada seja maior ou igual a quantidade do empenho
				
				aAdd(aHeader,{"LINPOS","D4_COD+D4_TRT+D4_LOTECTL+D4_NUMLOTE+D4_LOCAL+D4_OPORIG+D4_SEQ",;
                            SD4->D4_COD,;
                            SD4->D4_TRT,;
                            SD4->D4_LOTECTL,;
                            SD4->D4_NUMLOTE,;
                            SD4->D4_LOCAL,;
                            SD4->D4_OPORIG,;
                            SD4->D4_SEQ})
				aAdd(aHeader,{"D4_COD"	, SD4->D4_COD 	, Nil})
				aAdd(aHeader,{"D4_LOCAL"	, SD4->D4_LOCAL 	, Nil})
				aAdd(aHeader,{"D4_OP"	, SD4->D4_OP 	, Nil})
				aAdd(aHeader,{"D4_DATA"	, SD4->D4_DATA	, Nil})
				aAdd(aHeader,{"D4_QTDEORI"	, SD4->D4_QTDEORI	,".T." })
				aAdd(aHeader,{"D4_QUANT"	, 0	, ".T."})
///				aAdd(aHeader,{"ZERAEMP"		, "S"			, Nil})
				aAdd(aHeader,{"D4_TRT"	, SD4->D4_TRT 	, Nil})

///				msExecAuto({ |x,y| Mata380(x,y)}, aHeader, 4)

				aadd(aItens, aHeader )
				///				Endif
			Else 
				lAltera:=.T.
			Endif
		Else 
			lAltera:=.T.
		
		Endif

		If lAltera
				aAdd(aHeader,{"LINPOS","D4_COD+D4_TRT+D4_LOTECTL+D4_NUMLOTE+D4_LOCAL+D4_OPORIG+D4_SEQ",;
                            SD4->D4_COD,;
                            SD4->D4_TRT,;
                            SD4->D4_LOTECTL,;
                            SD4->D4_NUMLOTE,;
                            SD4->D4_LOCAL,;
                            SD4->D4_OPORIG,;
                            SD4->D4_SEQ})

			aAdd(aHeader,{"D4_COD"	, SD4->D4_COD 	, Nil})
			aAdd(aHeader,{"D4_LOCAL"	, SD4->D4_LOCAL 	, Nil})
			aAdd(aHeader,{"D4_OP"	, SD4->D4_OP 	, Nil})
			aAdd(aHeader,{"D4_DATA"	, SD4->D4_DATA	, Nil})
			aAdd(aHeader,{"D4_QTDEORI"	, SD4->D4_QTDEORI	,".T." })
			aAdd(aHeader,{"D4_QUANT"	, SD4->D4_QUANT	,".T." })
			aAdd(aHeader,{"D4_TRT"	, SD4->D4_TRT 	, Nil})
			aadd(aItens, aHeader )
		Endif 
		
		SD4->(DBSkip())
		
	End

	If len(aItens)>0

		If !Empty(dDataEnc) 
			Reclock("SC2",.F.)
			SC2->C2_DATRF:=ctod(" ")
			SC2->(MSUnlock())
		Endif

		MSExecAuto({|x,y,z| mata381(x,y,z)},aCab,aItens,4)

		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			Return lMsErroAuto
		Else
			If !Empty(dDataEnc)
				SC2->(DBSetOrder(1))
				SC2->(DBSeek(xFilial("SC2")+Padr(aEmpenhos[i][1],TamSx3("D4_OP")[1])))
				Reclock("SC2",.F.)
				SC2->C2_DATRF:=dDataEnc
				SC2->(MSUnlock())
			Endif
		Endif	

	Endif 

Next i

Return lMsErroAuto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณMicrosiga           บ Data ณ  03/22/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca a data do ๚ltimo apontamento de producao              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fVerLastApt(cOP)
********************************

cQuery:="	SELECT MAX(D3_EMISSAO)  D3_EMISSAO FROM "+RetSqlTab("SD3")
cQuery+="	WHERE "
cQuery+="	"+RetSqlFil("SD3")+" AND D3_OP='"+cOP+"' AND D3_CF LIKE 'PR%' AND D3_ESTORNO<>'S' AND "
cQuery+="	"+RetSqlDel("SD3")+"  "

If Select("QSD3") <> 0
	QSD3->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSD3",.T.,.F.)

TCSetField("QSD3","D3_EMISSAO","D",08,0)

If QSD3->(!Eof())
	If QSD3->D3_EMISSAO>GetMV("MV_ULMES") .AND. QSD3->D3_EMISSAO>GetMV("MV_DBLQMOV")
		dData:=QSD3->D3_EMISSAO
	Endif
Endif

QSD3->(dbCloseArea())

Return dData


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED138    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a quantidade baixada do material para a OP        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fVerSomaApt(cOP,cProduto,nQuant)
************************************************
Local lRet	:=.f.
Local cQuery:=""

cQuery:="	SELECT ISNULL(SUM(D3_QUANT),0) D3_QUANT FROM "+RetSqlTab("SD3")
cQuery+="	WHERE "
cQuery+="	"+RetSqlFil("SD3")+" AND D3_OP='"+cOP+"' AND D3_OP='"+cProduto+"' AND D3_CF LIKE 'RE%' AND D3_ESTORNO<>'S' AND "
cQuery+="	"+RetSqlDel("SD3")+"  "

If Select("QSD3") <> 0
	QSD3->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSD3",.T.,.F.)

SC2->(DBSetOrder(1))
SC2->(DBSeek(xFilial("SC2")+cOP))


If (QSD3->D3_QUANT+nQuant)<SD4->D4_QTDEORIG
	lRet:=Aviso("Baixa Empenho","Deseja encerrar a baixar desse material para a OP "+cOP+" do produto "+SC2->C2_PRODUTO+"?",{"SIM","NรO"})==1
Else
	lRet:=.t.
Endif

QSD3->(dbCloseArea())

RestArea(aSaveAA)

Return lRet

Static Function fVerFirstApt(cOP)
********************************

cQuery:="	SELECT ISNULL(MIN(D3_EMISSAO),' ')   D3_EMISSAO FROM "+RetSqlTab("SD3")
cQuery+="	WHERE "
cQuery+="	"+RetSqlFil("SD3")+" AND D3_OP='"+cOP+"' AND D3_CF LIKE 'PR%' AND D3_ESTORNO<>'S' AND D3_EMISSAO>'"+dtos(GetMV("MV_ULMES"))+"' AND "
cQuery+="	"+RetSqlDel("SD3")+"  "

If Select("QSD3") <> 0
	QSD3->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSD3",.T.,.F.)

TCSetField("QSD3","D3_EMISSAO","D",08,0)

If QSD3->(!Eof()) .AND.!Empty(QSD3->D3_EMISSAO)
	dData:=QSD3->D3_EMISSAO
Else
	dData:=dDatabase
Endif

QSD3->(dbCloseArea())

Return dData


User Function MaxVdDoc()
**************************
Local cDoc
Local lContinua:=.T.

cQuery:="	SELECT ISNULL(MAX(ZZA_DOC),'000001') ZZA_DOC FROM "+RetSqlTab("ZZA")
cQuery+="	WHERE "
cQuery+="	"+RetSqlCond("ZZA")+"  "

If Select("QZZA") <> 0
	QZZA->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QZZA",.T.,.F.)


cDoc:=QZZA->ZZA_DOC

While lContinua
	cDoc:=Soma1(cDoc)
	cQuery := "INSERT INTO ZZA010 (ZZA_FILIAL, ZZA_DOC, R_E_C_N_O_) VALUES ('"+xFilial("ZZA")+"','" +cDoc+ "', ( SELECT MAX(R_E_C_N_O_)+1 FROM ZZA010 ) )"
	nStatus := TCSqlExec(cQuery)
	if nStatus < 0
		cDoc := Soma1(cDoc)
	Else
		lContinua := .F.
	Endif
EndDo

Return cDoc

User Function VED210()
**********************
Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

Private cString := "ZZA"

dbSelectArea("ZZA")
dbSetOrder(1)

AxCadastro(cString,"Doc.Sequencial",cVldAlt,cVldExc)


Return


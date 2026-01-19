#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑบPrograma   ณARGR020   บAutor  ณJeferson Silva      บ Data ณ  23/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do Pedido de Venda Personalizado (Grafico)        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Argos - Protheus 11                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ARGR020()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine Variaveis                                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local	cPerg   := Pad("ARGR020",Len(SX1->X1_GRUPO))


Private cStartPath := GetSrvProfString("StartPath","")
Private nX         := 030
Private nY         := 0
Private nW         := 0
Private oFont06    := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
Private oFont06n   := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
Private oFont07    := TFont():New("Arial",07,07,,.F.,,,,.T.,.F.)
Private oFont07n   := TFont():New("Arial",07,07,,.T.,,,,.T.,.F.)
Private oFont09    := TFont():New("Arial",09,09,,.F.,,,,.T.,.F.)
Private oFont09n   := TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)
Private oFont10    := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
Private oFont10n   := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private oFont11    := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
Private oFont15    := TFont():New("Arial",15,15,,.F.,,,,.T.,.F.)
Private oFont21n   := TFont():New("Arial",21,21,,.T.,,,,.T.,.F.)
Private oFont18n   := TFont():New("Arial",18,18,,.T.,,,,.T.,.F.)
Private oPrint

//AjustaSx1(cPerg)

If Pergunte(cPerg,.T.)
	RptStatus({|lEnd| ImpDet(lEnd)},"Processando Pedidos")
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpDet  บAutor  ณJeferson Silva        บ Data ณ  23/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ImpDet(lEnd)

Local cPedVenIni:= MV_PAR01
Local cPedVenFim:= MV_PAR02
Local cQuery 	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializacao do objeto grafico                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPrint	:= TMSPrinter():New("Pedidos de Venda")
oPrint:Setup()
oPrint:SetPortrait()
//oPrint:StartPage()

cQuery := ""
cQuery += " SELECT * "
cQuery += " FROM "+RetSQLName("SC5")+" SC5 "
cQuery += " WHERE 	C5_FILIAL = '"+xFILIAL("SC5")+"' "
cQuery += "		AND	C5_NUM BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "		AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY C5_NUM "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TmpSC5",.F.,.T.)
TCSetField('TmpSC5','C5_DATA1','D',08,0)
TCSetField('TmpSC5','C5_DATA2','D',08,0)
TCSetField('TmpSC5','C5_DATA3','D',08,0)
TCSetField('TmpSC5','C5_DATA4','D',08,0)
TCSetField('TmpSC5','C5_EMISSAO','D',08,0)

DBSelectArea("TmpSC5")
DBGoTop("TmpSC5")
Do While !EOF("TmpSC5")
	
	cPedido := TmpSC5->C5_NUM
	aItens	:= {}
	
	// incluํdo por Luciano Corr๊a em 17/04/13, pois na fun็ใo ImpRel() considera que o pedido esteja posicionado para tratar o cliente arrendatแrio....
	SC5->( dbGoTo( TmpSC5->R_E_C_N_O_ ) )
	
	cQuery := ""
	cQuery += "SELECT * FROM "+RetSQLName("SC6")+" SC6 "
	cQuery += "WHERE 	C6_FILIAL = '"+xFilial("SC6")+"' "
	cQuery += "		AND C6_NUM = '"+cPedido+"' "
	cQuery += "		AND D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY C6_ITEM "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TmpSC6",.F.,.T.)
	TCSetField('TmpSC6','C6_ENTREG','D',08,0)
	
	DBSelectArea("TmpSC6")
	Do While !EOF()
		
		cFoto 		:= Posicione("SB1",1,xFilial("SB1")+TmpSC6->C6_PRODUTO,"B1_BITMAP")
		nIPI 		:= Posicione("SB1",1,xFilial("SB1")+TmpSC6->C6_PRODUTO,"B1_IPI")
		cNCM 		:= Posicione("SB1",1,xFilial("SB1")+TmpSC6->C6_PRODUTO,"B1_POSIPI")
		nSubTrib	:= Posicione("SB1",1,xFilial("SB1")+TmpSC6->C6_PRODUTO,"B1_PICMRET")
		cCodBar		:= Posicione("SB1",1,xFilial("SB1")+TmpSC6->C6_PRODUTO,"B1_CODBAR")
		
		
		aAdd(aItens, {	cFoto,;	//01 Foto
		TmpSC6->C6_PRODUTO,;	//02 Cod Produto
		TmpSC6->C6_DESCRI + If( !Empty( TmpSC6->C6_COR ), ' - Cor: ' + AllTrim( TmpSC6->C6_COR ), '' ) ,;		//03 Descri็ใo do produto
		TmpSC6->C6_PRCVEN,;		//04 Pre็o de Venda
		TmpSC6->C6_QTDVEN,;		//05 Quantidade no Pedido
		TmpSC6->C6_VALOR,;		//06 Valor Total (quant X prc ven)
		nIPI,;    				//07 IPI%
		nSubTrib,;				//08 Sub Trib
		cCodbar,;				//09 Cod Barras
		cNCM,;					//10 NCM
		TmpSC6->C6_ENTREG,;		//11 Data Entrega
		TmpSC6->C6_TES,;		//12 TES
		TmpSC6->C6_DESCRI + If( !Empty( TmpSC6->C6_COR ), ' - Cor: ' + AllTrim( TmpSC6->C6_COR ), '' ) + If( !Empty( TmpSC6->C6_NSGUI ), ' - N. S้rie: ' + AllTrim( TmpSC6->C6_NSGUI ), '' ),;		//13 Descri็ใo do produto
		})
		
		DBSkip()
	EndDo
	TmpSC6->(DBCloseArea())
	
	ImpRel(aItens)
	
	DBSelectArea("TmpSC5")
	DBSkip()
EndDo
TmpSC5->(DBCloseArea())

oPrint:Preview()
Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณARGR020   บAutor  ณMicrosiga           บ Data ณ  12/13/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSx1(cPerg)

Local _aArea := GetArea()
Local aPerg  :={}

aAdd(aPerg,{cPerg,"01","Pedido De ?"	,"mv_ch1","C",06,0,0,"G","mv_par01","","","","","SC5",""})
aAdd(aPerg,{cPerg,"02","Pedido Ate ?"	,"mv_ch2","C",06,0,0,"G","mv_par02","","","","","SC5",""})

dbSelectArea("SX1")
For nX:=1 to Len(aPerg)
	If !dbSeek( cPerg+aPerg[nx][2])
		RecLock("SX1",.T.)
		Replace X1_GRUPO   	with aPerg[nx][1]
		Replace X1_ORDEM   	with aPerg[nx][2]
		Replace X1_PERGUNT 	with aPerg[nx][3]
		Replace X1_VARIAVL 	with aPerg[nx][4]
		Replace X1_TIPO	 	with aPerg[nx][5]
		Replace X1_TAMANHO 	with aPerg[nx][6]
		Replace X1_DECIMAL	with aPerg[nx][7]
		Replace X1_PRESEL	with aPerg[nx][8]
		Replace X1_GSC	   	with aPerg[nx][9]
		Replace X1_VAR01   	with aPerg[nx][10]
		Replace X1_DEF01  	with aPerg[nx][11]
		Replace X1_DEF02 	with aPerg[nx][12]
		Replace X1_DEF03 	with aPerg[nx][13]
		Replace X1_DEF04 	with aPerg[nx][14]
		Replace X1_F3    	with aPerg[nx][15]
		Replace X1_PICTURE 	with aPerg[nx][16]
		MsUnlock()
	EndIf
Next

RestArea( _aArea )

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณARGR020   บAutor  ณMicrosiga           บ Data ณ  12/13/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ImpRel(aItens)

//Variavel de controle
Local nX 	:= 0
Local nLin 	:= 50
Local aComp := {}
Local nTotBruto 	:= 0
Local nTotLiquido 	:= 0     
Local nTotIPI		:= 0
Local nTotLiqIPI 	:= 0

Private cLogo      := FisxLogo("1")
Private cLogoD     := ""
Private lMv_Logod  := If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F.   )

If lMv_Logod
	cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + cFilAnt + ".BMP"
	If !File(cLogoD)
		cLogoD	:= GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
		If !File(cLogoD)
			lMv_Logod := .F.
		EndIf
	EndIf
EndIf

SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial("SA1")+TmpSc5->C5_CLIENTE + TmpSc5->C5_LOJACLI,.f.))

SF4->(DbSetOrder(1))
SF4->(DbSeek(xFilial("SF4")+aItens[1,12],.f.))

SB1->(dbSetOrder(1))

************************
//Imprimindo o cabe็alho
************************

If lMv_Logod

	oPrint:SayBitmap(020,2080,cLogoD,200,160) //Linha, Coluna, Largura, Altura
Else

	oPrint:SayBitmap(020,2080,cLogo,200,160) //Linha, Coluna, Largura, Altura
EndIf


oPrint:BOX(0050,0050,0130,2300)

oPrint:Say(080,0080,"Pedido: " + TmpSc5->C5_NUM ,oFont09n)
oPrint:Say(080,0600,"Emissใo: " + Dtoc(TmpSc5->C5_EMISSAO) ,oFont09n)
oPrint:Say(080,1100,"Opera็ใo: " + SF4->F4_TEXTO ,oFont09n)

nLin := 190

oPrint:Say(nLin,0080,"Fornecedor: " , oFont06n)
oPrint:Say(nLin,0250,SM0->M0_NOMECOM, oFont06)
nLin += 30
oPrint:Say(nLin,0250,SM0->M0_ENDCOB, oFont06)
nLin += 30
oPrint:Say(nLin,0250,Alltrim(SM0->M0_CIDCOB)+"-"+SM0->M0_ESTCOB, oFont06)
nLin += 30
oPrint:Say(nLin,0250,"CEP: "+SM0->M0_CEPCOB, oFont06)
nLin += 30
oPrint:Say(nLin,0250,"Tel: "+SM0->M0_TEL, oFont06)
nLin += 30
oPrint:Say(nLin,0250,"CNPJ: "+SM0->M0_CGC, oFont06)
nLin += 30
oPrint:Say(nLin,0250,"Inscri็ใo Estadual: "+SM0->M0_INSC, oFont06)

nLin := 190
oPrint:Say(nLin,1200,"Cliente: ", oFont06n)
oPrint:Say(nLin,1370,Alltrim(SA1->A1_NOME) + ' (' + If(Len(SA1->A1_CGC)==14, transform(SA1->A1_CGC,"@R 99.999.999/9999-99") , transform(SA1->A1_CGC,"@R 999.999.999-99") ) + ')', oFont06)
nLin += 30
oPrint:Say(nLin,1370,Alltrim(SA1->A1_END)+" - "+SA1->A1_BAIRRO, oFont06)
nLin += 30
oPrint:Say(nLin,1370,Alltrim(SA1->A1_MUN)+" - "+SA1->A1_EST, oFont06)
nLin += 30
oPrint:Say(nLin,1370,"CEP: "+SA1->A1_CEP, oFont06)
nLin += 30
oPrint:Say(nLin,1370,"Tel: "+SA1->A1_TEL, oFont06)
nLin += 30
oPrint:Say(nLin,1370,"End. Cob: "+Alltrim(SA1->A1_ENDCOB)+" - "+SA1->A1_BAIRROC, oFont06)
nLin += 30
oPrint:Say(nLin,1370,"Mun. Cob: "+Alltrim(SA1->A1_MUNC)+" - "+SA1->A1_ESTC, oFont06)

nLin += 60
nAuxLin := nLin


nLin := nAuxLin


oPrint:Say(nLin,0080,"Transportadora: " , oFont06n)
oPrint:Say(nLin,0250,TmpSC5->C5_TRANSP+" - "+Posicione("SA4",1,xFilial("SA4")+TmpSC5->C5_TRANSP,"A4_NOME"), oFont06)

If !Empty(SC5->C5_CLIARRE)	
	oPrint:Say(nLin,1200,"Arrendatario: ", oFont06n)
	oPrint:Say(nLin,1370,Posicione("SA1",1,xFilial("SA1")+SC5->C5_CLIARRE+SC5->C5_LJARRE,"Alltrim(A1_NOME)"), oFont06)
Endif

nLin += 30
oPrint:Say(nLin,0250,"Tipo de Frete: "+If(TmpSC5->C5_TPFRETE="C","C - CIF","F - FOB"), oFont06)
If !Empty(SC5->C5_CLIARRE)	
	oPrint:Say(nLin,1370,Alltrim(SA1->A1_END)+" - "+SA1->A1_BAIRRO, oFont06)
Endif

nLin += 30
oPrint:Say(nLin,0250,"Valor Frete: "+Transform(TmpSC5->C5_FRTARGO,"@E 999,999,999,999.99"), oFont06)
If !Empty(SC5->C5_CLIARRE)	
	oPrint:Say(nLin,1370,Alltrim(SA1->A1_MUN)+" - "+SA1->A1_EST, oFont06)
Endif


nLin += 30
oPrint:Say(nLin,0250,"Valor Seguro: "+Transform(TmpSC5->C5_SEGURO,"@E 999,999,999,999.99"), oFont06)
If !Empty(SC5->C5_CLIARRE)	
	oPrint:Say(nLin,1370,"CEP: "+SA1->A1_CEP, oFont06)
Endif

nLin += 30
oPrint:Say(nLin,0250,"Valor Despesas: "+Transform(TmpSC5->C5_DESPESA,"@E 999,999,999,999.99"), oFont06)
If !Empty(SC5->C5_CLIARRE)	
	oPrint:Say(nLin,1370,"Tel: "+SA1->A1_TEL, oFont06)
Endif

nLin += 30
oPrint:Say(nLin,1200,"Vendedor: ", oFont06n)
oPrint:Say(nLin,1370,"Vend 1: "+TmpSC5->C5_VEND1+" - "+Posicione("SA3",1,xFilial("SA3")+TmpSC5->C5_VEND1,"A3_NOME") , oFont06)

nLin += 30
oPrint:Say(nLin,1370,"Com 1 (%): "+Transform(TmpSC5->C5_COMIS1,"@E 999.99"), oFont06)

nLin += 30

nAuxLin := nLin

oPrint:Say(nLin,0080,"Condicoes: " , oFont06n)
oPrint:Say(nLin,0250,"Tabela de Venda: "+TmpSC5->C5_TABELA, oFont06)

nLin += 30
oPrint:Say(nLin,0250,"Condicao de Pagamento: "+TmpSC5->C5_CONDPAG+" - "+ Alltrim(Posicione("SE4",1,xFilial("SE4")+TmpSC5->C5_CONDPAG,"E4_DESCRI")) + If(!Empty(TmpSC5->C5_NATUREZ).and.SE4->E4_TIPO <> '9', ' - ' + Left(Posicione("SED",1,xFilial("SED")+TmpSC5->C5_NATUREZ,"ED_DESCRIC"),20),'') , oFont06)
If SE4->E4_TIPO = '9'
	nLin += 30
	If !Empty(TmpSC5->C5_DATA1)
		oPrint:BOX(nLin+30,0225,nLin-5,725)
		oPrint:Say(nLin,0250,Dtoc(TmpSC5->C5_DATA1) , oFont06)
		oPrint:Say(nLin,0350,+Transform(TmpSC5->C5_PARC1,"@E 999,999,999,999.99") , oFont06)
		oPrint:Say(nLin,0500,Left(Posicione("SED",1,xFilial("SED")+TmpSC5->C5_NATUR1,"ED_DESCRIC"),20) , oFont06)
	Endif
	If !Empty(TmpSC5->C5_DATA2)
		oPrint:BOX(nLin+30,0725,nLin-5,1225)
		oPrint:Say(nLin,0750,Dtoc(TmpSC5->C5_DATA2) , oFont06)
		oPrint:Say(nLin,0850,+Transform(TmpSC5->C5_PARC2,"@E 999,999,999,999.99") , oFont06)         
		oPrint:Say(nLin,1000,Left(Posicione("SED",1,xFilial("SED")+TmpSC5->C5_NATUR2,"ED_DESCRIC"),20) , oFont06)		
	Endif
	If !Empty(TmpSC5->C5_DATA3)
		oPrint:BOX(nLin+30,1225,nLin-5,1725)
		oPrint:Say(nLin,1250,Dtoc(TmpSC5->C5_DATA3) , oFont06)
		oPrint:Say(nLin,1350,+Transform(TmpSC5->C5_PARC3,"@E 999,999,999,999.99") , oFont06)         
		oPrint:Say(nLin,1500,Left(Posicione("SED",1,xFilial("SED")+TmpSC5->C5_NATUR3,"ED_DESCRIC"),20) , oFont06)		
	Endif
	If !Empty(TmpSC5->C5_DATA4)
		oPrint:BOX(nLin+30,1725,nLin-5,2300)
		oPrint:Say(nLin,1750,Dtoc(TmpSC5->C5_DATA4) , oFont06)
		oPrint:Say(nLin,1850,+Transform(TmpSC5->C5_PARC4,"@E 999,999,999,999.99") , oFont06)         
		oPrint:Say(nLin,2000,Left(Posicione("SED",1,xFilial("SED")+TmpSC5->C5_NATUR4,"ED_DESCRIC"),20) , oFont06)		
	Endif
Endif

nLin += 30

oPrint:BOX(0160,0050,nLin,2300)

nLin += 30

//Box do Cabe็alho do Item
oPrint:BOX(nLin		,0050,nLin+100,2300)
oPrint:Say(nLin+40	,0080,"Produto",oFont06n)

oPrint:Line(nLin	,1210,nLin+100,1210)
oPrint:Say(nLin+40	,1220,"Quantidade UN",oFont06n)

oPrint:Line(nLin	,1390,nLin+100,1390)
oPrint:Say(nLin+40	,1400,"Valor Unit.",oFont06n)

oPrint:Line(nLin	,1590,nLin+100,1590)
oPrint:Say(nLin+20	,1600,"Total dos",oFont06n)
oPrint:Say(nLin+40	,1600,"Produtos",oFont06n)

oPrint:Line(nLin	,1780,nLin+100,1780)
oPrint:Say(nLin+40	,1790,"IPI%",oFont06n)

oPrint:Line(nLin	,1940,nLin+100,1940)
oPrint:Say(nLin+40	,1950,"ST%",oFont06n)

oPrint:Line(nLin	,2140,nLin+100,2140)
oPrint:Say(nLin+40	,2150,"Data Entrega",oFont06n)

nLin += 100

//Para impressใo dos itens
For nx:=1 to Len(aItens)
	
	If nLin > 3100
		oPrint:EndPage()
		oPrint:StartPage()
		nLin := 100
	EndIf
	
	*******************************
	//Impressใo dos dados dos itens
	*******************************

	oPrint:BOX(nLin		,0050,nLin+100,2300)

	//oPrint:Say(nLin+40	,0080,Alltrim(Alltrim(aItens[nx,02])+" - "+Alltrim(aItens[nx,03])),oFont06)	//Cod Produto + Descricao
	oPrint:Say(nLin+40	,0080,Alltrim(Left(Alltrim(aItens[nx,02])+" - "+Alltrim(aItens[nx,03]),110)),oFont06)	//Cod Produto + Descricao
	
	oPrint:Line(nLin	,1210,nLin+100,1210)
	oPrint:Say(nLin+40	,1220,Transform(aItens[nx,05],"@E 999,999.99"),oFont06)	//Quantidade
	
	oPrint:Line(nLin	,1390,nLin+100,1390)
	oPrint:Say(nLin+40	,1400,Transform(aItens[nx,04],"@E 999,999,999.99"),oFont06)	//Preco Venda
	
	oPrint:Line(nLin	,1590,nLin+100,1590)
	oPrint:Say(nLin+40	,1600,Transform(aItens[nx,06],"@E 999,999,999.99"),oFont06)	//Valot total
	
	oPrint:Line(nLin	,1780,nLin+100,1780)
	oPrint:Say(nLin+40	,1800,Transform(aItens[nx,07],"@E 99.99"),oFont06)		//IPI%
	
	oPrint:Line(nLin	,1940,nLin+100,1940)
	oPrint:Say(nLin+40	,1950,Transform(aItens[nx,08],"@E 99.99"),oFont06)		//Sub Trib
	
	oPrint:Line(nLin	,2140,nLin+100,2140)
	oPrint:Say(nLin+40	,2150,Alltrim(Dtoc(aItens[nx,11])),oFont06)	//Data de Entrega   
	
	nTotBruto 	+= aItens[nx,06]
	nTotLiquido += aItens[nx,06]
	nTotIPI		+= Round( aItens[nx,06] * aItens[nx,07] / 100, 2 )
	nTotLiqIPI  := nTotLiquido+nTotIPI
	
	/* comentado por Luciano Corr๊a em 21/12/12...
	lFirst:= .T. 
	cEstr := ""
    SG1->(DbSetOrder(1))
	SG1->(DbSeek(xFilial("SG1")+aItens[nx,02],.T.))
	While SG1->(!Eof()) .And. SG1->(G1_FILIAL+G1_COD)=xFilial("SG1")+aItens[nx,02]
		If lFirst
			Aadd(aComp,Alltrim(aItens[nx,03]))
			Aadd(aComp,"Configurado:")
			lFirst:=.F.
		Endif
		cEstr += Posicione("SB1",1,xFilial("SB1")+SG1->G1_COMP,"Alltrim(B1_DESC)")+"/ " 
		If Len(cEstr) > 180
			Aadd(aComp,cEstr)
			cEstr := ""
		Endif
		SG1->(DbSkip())
	End        
	If Len(cEstr)>1
		Aadd(aComp,cEstr)
	Endif
	*/
	
	//cEstr	:= AllTrim( SB1->B1_DESCEXT )
	SB1->( dbSeek( xFilial("SB1") + aItens[nX,2], .F. ) )
	cEstr := AllTrim( SB1->B1_DESCHIA )
	
	If !Empty( Substr( cEstr, 1, 180 ) )
		aAdd(aComp,Alltrim(aItens[nx,13]))
		aAdd(aComp,"Configurado:")
		Aadd(aComp, AllTrim( Substr( cEstr, 1, 180 ) ))
	EndIf
	
	If !Empty( Substr( cEstr, 181, 180 ) )
		Aadd(aComp, AllTrim( Substr( cEstr, 181, 180 ) ))
	EndIf

	If !Empty( Substr( cEstr, 361, 180 ) )
		Aadd(aComp, AllTrim( Substr( cEstr, 361, 180 ) ))
	EndIf
	
	nLin += 100
	
Next
               
nAuxLin := nLin

For _nX := 1 To Len(aComp)
	If nLin > 3100
		oPrint:EndPage()
		oPrint:StartPage()
		nLin := 100
	EndIf
	oPrint:Say(nLin+40	,0080,aComp[_nX],oFont06)
	nLin+=30
Next _nX

SC5->(DbSetOrder(1))
SC5->(DbSeek(xFilial("SC5")+TmpSC5->C5_NUM))

nLin += 100
                                 
cObs1 	:= SC5->C5_OBSERV1
If !Empty(cObs1)
	oPrint:Say(nLin+40	,0080,"OBS.:",oFont06n)	
	nLin += 30
Endif
_nLinhas:= MlCount(cObs1,100)
For _nX := 1 To _nLinhas
	If nLin > 3100
		oPrint:EndPage()
		oPrint:StartPage()
		nLin := 100
	EndIf
	oPrint:Say(nLin+40	,0080,StrTran((MemoLine(cObs1,100,_nX)),'ญ','-'),oFont06)   
	nLin+=30

Next _nX

If nLin > 3100
	oPrint:EndPage()
	oPrint:StartPage()
	nLin := 100
EndIf 
                                
cObs2 	:= SC5->C5_OBSERV2 
If !Empty(cObs2).And.Empty(cObs1)
	oPrint:Say(nLin+40	,0080,"OBS.:",oFont06n)	
	nLin += 30
Endif
_nLinhas:= MlCount(cObs2,100)
For _nX := 1 To _nLinhas
	If nLin > 3100
		oPrint:EndPage()
		oPrint:StartPage()
		nLin := 100
	EndIf
	oPrint:Say(nLin+40	,0080,StrTran(EncodeUTF8(MemoLine(cObs2,100,_nX)),'ญ','-'),oFont06) 
	nLin+=30
Next _nX

If nLin > 3100
	oPrint:EndPage()
	oPrint:StartPage()
	nLin := 100
EndIf

nLin += 30
oPrint:BOX(nAuxLin-0100,0050,nLin,2300)               

nAuxLin := nLin
nLin += 050
oPrint:Say(nLin,0080,"Adicionais do Item:", oFont06n)
oPrint:Say(nLin,0280,"Montagem: ", oFont06)
oPrint:Say(nLin,0530,Transform(TmpSC5->C5_MONTAG,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:Say(nLin,0280,"Frete: ", oFont06)
oPrint:Say(nLin,0530,Transform(TmpSC5->C5_FRTARGO,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:Say(nLin,0280,"Comissao(%): ", oFont06)
oPrint:Say(nLin,0530,Transform(TmpSC5->C5_COMIS1,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:BOX(nAuxLin,0050,nLin,2300)               

nAuxLin := nLin
nLin += 050
oPrint:Say(nLin,0080,"TOTAL DO PEDIDO:", oFont06n)
oPrint:Say(nLin,0280,"Total Bruto: ", oFont06)
oPrint:Say(nLin,0530,Transform(nTotBruto,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:Say(nLin,0280,"Total Liquido: ", oFont06)
oPrint:Say(nLin,0530,Transform(nTotLiquido,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:Say(nLin,0280,"Total IPI: ", oFont06)
oPrint:Say(nLin,0530,Transform(nTotIPI,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:Say(nLin,0280,"Total Liquido c/IPI: ", oFont06)
oPrint:Say(nLin,0530,Transform(nTotLiqIPI,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:BOX(nAuxLin,0050,nLin,2300)               

nLin := nAuxLin
nLin += 050
oPrint:Say(nLin,1150,"TOTAL DE VOLUMES:", oFont06n)
oPrint:Say(nLin,1400,"Cubagem: ", oFont06)
oPrint:Say(nLin,1650,Transform(0,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:Say(nLin,1400,"Peso Bruto: ", oFont06)
oPrint:Say(nLin,1650,Transform(TmpSC5->C5_PBRUTO,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:Say(nLin,1400,"Peso Liquido: ", oFont06)
oPrint:Say(nLin,1650,Transform(TmpSC5->C5_PESOL,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:Say(nLin,1400,"Volumes: ", oFont06)
oPrint:Say(nLin,1650,Transform(TmpSC5->C5_VOLUME1,"@E 999,999,999,999.99"), oFont06)
nLin += 30
oPrint:BOX(nAuxLin,0050,nLin,2300)               

oPrint:EndPage()
oPrint:StartPage()

Return



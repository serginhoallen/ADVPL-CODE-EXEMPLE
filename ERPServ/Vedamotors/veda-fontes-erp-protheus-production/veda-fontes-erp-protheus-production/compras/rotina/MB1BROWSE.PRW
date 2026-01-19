#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

User Function MB1BROW()

Local cFiltro := ""
Local aCores  := {}

Private oGet
Private lLiberar
Private aUser 		:= PswRet() //Guarda as informações do usuário
Private aChaves		:= {}
Private aHeader		:= {}
Private aCols 		:= {}
Private oGetAviso	:= Space(TamSx3("DB1_NRAVRC")[1])
Private oGetNota	:= Space(TamSx3("DB2_DOC")[1])
Private oGetSerie	:= Space(TamSx3("DB2_SERIE")[1]) 	
Private oGetForn	:= Space(TamSx3("DB2_CLIFOR")[1])
Private oGetLoja	:= Space(TamSx3("DB2_LOJA")[1])
Private oGetMot 	:= Space(TamSx3("DB1_MOTLIB")[1])
Private cCadastro	:= "Solicitação de Liberação"
Private aRotina		:= {}
Private aLegenda	:= {} 

//If Len(Alltrim(ACBROWSE)) > 9 .And. !C2USER()
//	MsgStop("Você não tem permissão para acessar essa rotina!", "Atenção")
//	Return
//EndIf

AADD(aRotina,{"Pesquisar"	,"AxPesqui  ",0,1})

AADD(aRotina,{"Legenda  "				,"U_SOLIBELE",0,2})
AADD(aRotina,{"Solicitar Liberação"     ,"U_C2SOLIC" ,0,3})

AADD(aCores, {"DB1_DIVER<>''",'BR_PRETO'	})

AADD(aLegenda, {'BR_PRETO'		,"A.R. Com Divergencia"			})

DbSelectArea("DB1")
DbSetOrder(1)
DbGoTop()

cFiltro := " DB1_FILIAL = '" +xFilial("DB1")+ "' AND  DB1_HOMOLO = '9' AND (DB1_DIVER = 'X' OR DB1_DIVER = 'Y') "

mBrowse(,,,,"DB1",,,,,,aCores,,,,,,,,cFiltro)

Return

User Function SOLIBELE(cAlias, nRecno, nOpc)
BrwLegenda(cCadastro,"Legendas",aLegenda)
Return

User Function C2SOLIC(cAlias,nRecno,nOpc)

Local oDlg
Local oPanelTop
Local oPanelBot
Local aSize 		:= MsAdvSize()
Local aTamGet		:= {60,11}
Local aTamGet2      := {250,11}

oGetAviso := DB1->DB1_NRAVRC

DEFINE MSDIALOG oDlg TITLE "Recebimento de Materiais" From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL

oPanelTop := tPanel():Create(oDlg,0,0,,,,,,,100,75)
oPanelTop:Align := CONTROL_ALIGN_TOP

@ 10, 10 SAY "Número do aviso:" PIXEL OF oPanelTop
@ 20, 10 MSGET oGetAviso OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 10, 100 SAY "Fornecedor:" PIXEL OF oPanelTop
@ 20, 100 MSGET oGetForn OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

//If C2USER()
	@ 10, 280 SAY "Usuário:" PIXEL OF oPanelTop
	@ 20, 280 MSGET cUserName OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.
//EndIf

@ 10, 190 SAY "Loja:" PIXEL OF oPanelTop
@ 20, 190 MSGET oGetLoja OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 10 SAY "Nota:" PIXEL OF oPanelTop
@ 50, 10 MSGET oGetNota OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 100 SAY "Serie:" PIXEL OF oPanelTop
@ 50, 100 MSGET oGetSerie OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 280 SAY "Motivo Liberação:" PIXEL OF oPanelTop
@ 50, 280 MSGET oGetMot OF oPanelTop SIZE aTamGet2[1], aTamGet2[2] PIXEL HasButton When .T.

C2BUSCA(@oDlg)
oPanelBot := tPanel():Create(oDlg,0,0,,,,,,,100,50)
oPanelBot:Align := CONTROL_ALIGN_BOTTOM

@ 10,10 Button "Sair" Size aTamGet[1], aTamGet[2] Action(oDlg:End()) PIXEL OF oPanelBot
@ 10,100 Button "Confirmar" Size aTamGet[1], aTamGet[2] Action( C2CONF(@oDlg,nRecno)) PIXEL OF oPanelBot

ACTIVATE MSDIALOG oDlg

Return

Static Function C2CONF(oDlg,nRecno)

Local _aCols := oGet:aCols

If Empty(oGetMot)
	MsgStop("Preencha o Motivo!", "Atenção")
	Return
EndIf

     DB1->(DbGoTo(nRecno))
	
RecLock("DB1", .F.)
If  DB1->DB1_DIVER == 'X'
	DB1->DB1_MOTLIB := oGetMot
	DB1->DB1_DIVER  := 'S'
Else
	DB1->DB1_MOTREC := oGetMot
	DB1->DB1_DIVER  := 'Z'
EndIf
	
MsUnlock()
oGetMot:= Space(TamSx3("DB1_MOTLIB")[1])          

oDlg:End()
Return	

Static Function C2USER()

Local nX := 0
Local aGrpUsr := aUser[1][10]

If lLiberar != Nil
	Return lLiberar
EndIf

lLiberar := .F.

For nX := 1 To Len(aGrpUsr)
	
	If lLiberar
		Loop
	EndIf
	
	cGrpId := aGrpUsr[nX]
	
	lLiberar :=  AllTrim(GrpRetName(cGrpId)) == "RECEBIMENTO DE MATERIAIS"
	
Next nX

Return lLiberar

Static Function C2HEADER()

Local nX := 0
Local aCampos := {}
Local nPosQuje
Local nPosQtde
Local nPosQtd
Local nPosC7vl
Local nPosVuni
Local nDtPrev
Local nDtEntr
//If C2USER()
	aCampos := {"DB3_NUMPC", "DB3_ITEMPC", "DB3_CODPRO", "DB3_DESCRI", "DB3_UM", "C7_QUJE", "DB3_QTDERE", "DB3_QUANT", "DB3_SEGUM" , "DB3_QTDSEG","C7_PRECO", "DB1_ENTREG" ,"C7_XDTPREF", "DB3_VUNIT", "B1_TOLREC", "DB3_USRALM"}
//Else
//	aCampos := {"DB3_NUMPC", "DB3_ITEMPC", "DB3_CODPRO", "DB3_DESCRI", "DB3_UM" ,"DB3_QUANT", "DB3_SEGUM" , "DB3_QTDSEG" , "DB3_USRALM"}
//EndIf

aHeader := {}

For nX := 1 To Len(aCampos)
	
	DbSelectArea("SX3")                                                   
	DbSetOrder(2)
	DbSeek(aCampos[nX])
	
	AADD(aHeader, { 	SX3->X3_TITULO	,;
	SX3->X3_CAMPO	,;
	SX3->X3_PICTURE	,;
	SX3->X3_TAMANHO	,;
	SX3->X3_DECIMAL	,;
	SX3->X3_VALID	,;
	""				,; //Reservado
	SX3->X3_TIPO	,;
	""				,; //Reservado
	"" 				}) //Reservado

Next nX
nPosQuje := GDFieldPos("C7_QUJE")
nPosQtde := GDFieldPos("DB3_QTDERE")
nPosQtd  := GDFieldPos("DB3_QUANT")
nPosC7vl := GDFieldPos("C7_PRECO") 
nPosVuni := GDFieldPos("DB3_VUNIT")
nDtEntr  := GDFieldPos("DB1_ENTREG")
nDtPrev  := GDFieldPos("C7_XDTPREF")
		
//If nDtEntr > 0
aHeader[nDtEntr][1] := "Dt Entrega" 
//EndIf

//If nDtPrev > 0
aHeader[nDtPrev][1] := "Dt Prevista" 
//EndIf


//If nPosQuje > 0
aHeader[nPosQuje][1] := "Qtd Pedido" 
//EndIf

//If nPosQtde > 0
aHeader[nPosQtde][1] := "Qtd Almox" 
//EndIf

//If nPosQtd > 0
aHeader[nPosQtd][1] := "Qtde. AR" 
//EndIf


//If nPosC7vl > 0
aHeader[nPosC7vl][1] := "Vlr Un Ped" 
//EndIf

//If nPosVuni > 0
aHeader[nPosVuni][1] := "Vlr Un NF" 
//EndIf

Return

Static Function C2COLS()

Local aAreaSC7 := SC7->(GetArea())
Local aAreaSB1 := SB1->(GetArea())

aCols := {}
aChaves := {}

DbSelectArea("DB3")
DbSetOrder(1)//DB3_FILIAL+DB3_NRAVRC+DB3_ITDOC+DB3_ITEM
DbGoTop()
DbSeek(xFilial("DB3")+oGetAviso)

While DB3->(!EoF()) ;
	.And. DB3->DB3_FILIAL == xFilial("DB3") ;
	.And. DB3->DB3_NRAVRC == oGetAviso
	
	AADD(aCols, Array(Len(aHeader)+1))
	
//	If C2USER()
	
		DbSelectarea("SB1");DbSetOrder(1);DbSeek(xFilial("SB1")+DB3->DB3_CODPRO)
		DbSelectArea("SC7");DbSetOrder(1);DbSeek(xFilial("SC7")+DB3->(DB3_NUMPC + DB3_ITEMPC))
		
		aCols[Len(aCols)][GDFieldPos("C7_QUJE")] 	:= SC7->(C7_QUANT - C7_QUJE)
		aCols[Len(aCols)][GDFieldPos("DB3_QTDERE")] := IIF(DB1->DB1_DIVER = "X",0, DB3->DB3_QTDERE)
		aCols[Len(aCols)][GDFieldPos("DB3_QUANT")] 	:= DB3->DB3_QUANT
		aCols[Len(aCols)][GDFieldPos("DB3_SEGUM")] 	:= SB1->B1_SEGUM //verificar qual conteudo carregar no acols
		aCols[Len(aCols)][GDFieldPos("DB3_QTDSEG")]	:= Iif(SB1->B1_TIPCONV == 'D', DB3->DB3_QUANT / SB1->B1_CONV , DB3->DB3_QUANT * SB1->B1_CONV )
		aCols[Len(aCols)][GDFieldPos("C7_PRECO")] 	:= SC7->C7_PRECO
		aCols[Len(aCols)][GDFieldPos("DB3_VUNIT")] 	:= DB3->DB3_VUNIT
		aCols[Len(aCols)][GDFieldPos("B1_TOLREC")] 	:= SB1->B1_TOLREC
		aCols[Len(aCols)][GDFieldPos("C7_XDTPREF")]	:= SC7->C7_XDTPREF
		aCols[Len(aCols)][GDFieldPos("DB1_ENTREG")]	:= DB1->DB1_ENTREG		
  //	Else
//		aCols[Len(aCols)][GDFieldPos("DB3_QUANT")]  := iif(empty(DB3->DB3_QTDERE),0,iif(!empty(DB3->DB3_QTDERE),DB3->DB3_QUANT,0))
//		aCols[Len(aCols)][GDFieldPos("DB3_SEGUM")] 	:= SB1->B1_SEGUM //verificar qual conteudo carregar no acols 
//		aCols[Len(aCols)][GDFieldPos("DB3_QTDSEG")]	:= Iif(SB1->B1_TIPCONV == 'D', DB3->DB3_QUANT / SB1->B1_CONV , DB3->DB3_QUANT * SB1->B1_CONV )

//	EndIf
	
	aCols[Len(aCols)][GDFieldPos("DB3_NUMPC")]  := DB3->DB3_NUMPC
	aCols[Len(aCols)][GDFieldPos("DB3_ITEMPC")] := DB3->DB3_ITEMPC
	aCols[Len(aCols)][GDFieldPos("DB3_CODPRO")] := DB3->DB3_CODPRO
	aCols[Len(aCols)][GDFieldPos("DB3_DESCRI")] := Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_DESC")
	aCols[Len(aCols)][GDFieldPos("DB3_UM")]     := SB1->B1_UM //DB3->DB3_UM  Verificar
	aCols[Len(aCols)][GDFieldPos("DB3_USRALM")] := IIF(Empty(DB3->DB3_USRALM), cUserName, DB3->DB3_USRALM)
	
	aCols[Len(aCols)][Len(aCols[Len(aCols)])] := .F.
	
	AADD(aChaves, &("DB3->(" + DB3->(IndexKey()) + ")"))
	
	DB3->(DbSkip())
	
EndDo         

RestArea(aAreaSB1)
RestArea(aAreaSC7)

Return

Static Function C2BUSCA(oDlg)

Local oImgMark  	:= LoadBitmap(GetResources(),'LBTIK')
Local oImgDMark 	:= LoadBitmap(GetResources(),'LBNO')
Local aEditar 	:= {}

DbSelectArea("DB2")
DbSetOrder(2)//DB2_FILIAL+DB2_NRAVRC+DB2_ITEM
DbGoTop()
DbSeek(xFilial("DB2")+oGetAviso)

If !Found()
	MsgStop("Não foi possível encontrar o registro", "Problema")
	Return .F.
EndIf

If oGet != Nil
	oGet:Disable()
	oGet := Nil
EndIf

oGetNota	:= DB2->DB2_DOC
oGetSerie:= DB2->DB2_SERIE
oGetForn	:= DB2->DB2_CLIFOR
oGetLoja	:= DB2->DB2_LOJA

C2HEADER()
C2COLS()

//Se não for usuario de liberação, permite editar
If !C2USER()
	nPosQtde := GDFieldPos("DB3_QUANT")

//	AADD(aEditar, aHeader[nPosQtde][2])
EndIf

oGet:= MsNewGetDados():New(0,0,0,0,2,,,,aEditar,,,,,,oDlg,aHeader,aCols)
oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGet:oBrowse:lUseDefaultColors := .F.
oGet:oBrowse:SetBlkBackColor({|| C2CLR(oGet:aCols,oGet:nAt)})
oGet:GoTop()

Return .T.

Static Function C2CLR(_aCols, nLinha)

Local nDel     := Len(aHeader)+1
Local nCor1    := 16777215 //Ok
Local nCor2    := 08421631 //ÑOk
Local nRet     := nCor1
Local aAreaDB3 := DB3->(GetArea())

DbSelectArea("DB3")
DbSetOrder(1)
DbGoTop()
DbSeek(aChaves[nLinha])


Return nRet
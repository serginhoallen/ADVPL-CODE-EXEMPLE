#Include "Protheus.ch"

User Function C2ESTA02()

Local cFiltro := ""
Local aCores  := {}

Private nItem       := 0
Private nCont       := 0
Private nCont2      := 0
Private nCont3      := 0
Private oGet
Private lAcesso		:= U_hasGroup("000003",.T.)
Private lLiberar	:= U_hasGroup("000017",.T.)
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
Private cCadastro	:= "Libera Recebimento"
Private oGetRej 	:= Space(TamSx3("DB1_MOTREJ")[1])
Private aRotina		:= {}
Private aLegenda	:= {} 

//If Len(Alltrim(ACBROWSE)) > 11  .And. !C2USER()
//	MsgStop("Você não tem permissão para acessar essa rotina!", "Atenção")
//	ReturN
//EndIf

AADD(aRotina,{"Pesquisar"	,"AxPesqui  ",0,1})
AADD(aRotina,{"Romaneio de Recebimento"	,"U_C2ESTR01",0,2})
AADD(aRotina,{"Legenda"                 ,"U_ESTA02LE",0,3})
AADD(aRotina,{"Análise  "				,"U_ESTA02LI",0,4})


AADD(aCores, {"DB1_HOMOLO=='1'",'ENABLE'	})
AADD(aCores, {"DB1_HOMOLO=='2'",'BR_AMARELO'})
AADD(aCores, {"DB1_HOMOLO=='3'",'DISABLE'	})
AADD(aCores, {"DB1_HOMOLO=='9'",'BR_PRETO'	})
AADD(aCores, {"DB1_HOMOLO=='0'",'BR_PINK'   })
AADD(aCores, {"DB1_HOMOLO=='8'",'BR_AZUL'   })

AADD(aLegenda, {'ENABLE'		,"A.R. Nao Homologado"			})
AADD(aLegenda, {'BR_AMARELO'	,"A.R. Parcialmente Homologado"	})
AADD(aLegenda, {'DISABLE'		,"A.R. Homologado"				})
AADD(aLegenda, {'BR_PRETO'		,"A.R. Com Divergencia"			})
AADD(aLegenda, {'BR_PINK'	    ,"A.R. Cancelada"   			})
AADD(aLegenda, {'BR_AZUL'	    ,"A.R. Não homologado aguardando recebimento"})

DbSelectArea("DB1")
DbSetOrder(1)
DbGoTop()

///If !(__cUserId)$GetMv("C2_ESTA02")
If !lAcesso
	MsgStop("Você não tem permissão para acessar essa rotina!", "Atenção")
	Return
EndIf

cFiltro := " DB1_FILIAL = '" +xFilial("DB1")+ "' AND DB1_HOMOLO = '9' AND (DB1_DIVER = 'S' OR  DB1_DIVER = 'Z') "


mBrowse(,,,,"DB1",,,,,,aCores,,,,,,,,cFiltro)

Return

User Function ESTA02LE()
	BrwLegenda(cCadastro,"Legendas",aLegenda)
Return

User Function ESTA02LI(cAlias,nRecno,nOpc)

Local oDlg
Local oPanelTop
Local oPanelBot
Local aSize 		:= MsAdvSize()
Local aTamGet		:= {60,11}
Local aTamGet2      := {250,11}
Local cTit          := "Motivo Liberação"



oGetMot := IIF(DB1->DB1_DIVER <> "Z" , DB1->DB1_MOTLIB , DB1->DB1_MOTREC)

oGetAviso := DB1->DB1_NRAVRC

DEFINE MSDIALOG oDlg TITLE "Libera Recebimento" From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL

oPanelTop := tPanel():Create(oDlg,0,0,,,,,,,100,75)
oPanelTop:Align := CONTROL_ALIGN_TOP

@ 10, 10 SAY "Número do aviso:" PIXEL OF oPanelTop
@ 20, 10 MSGET oGetAviso OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 10, 100 SAY "Fornecedor:" PIXEL OF oPanelTop
@ 20, 100 MSGET oGetForn OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 190 SAY "Usuário:" PIXEL OF oPanelTop
@ 50, 190 MSGET cUserName OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 10, 280 SAY "Motivo Rejeição:" PIXEL OF oPanelTop
@ 20, 280 MSGET oGetRej OF oPanelTop SIZE aTamGet2[1], aTamGet2[2] PIXEL HasButton When .T.

@ 10, 190 SAY "Loja:" PIXEL OF oPanelTop
@ 20, 190 MSGET oGetLoja OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 10 SAY "Nota:" PIXEL OF oPanelTop
@ 50, 10 MSGET oGetNota OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 100 SAY "Serie:" PIXEL OF oPanelTop
@ 50, 100 MSGET oGetSerie OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 280 SAY cTit PIXEL OF oPanelTop
@ 50, 280 MSGET oGetMot OF oPanelTop SIZE aTamGet2[1], aTamGet2[2] PIXEL HasButton When .T.


C2BUSCA(@oDlg)

oPanelBot := tPanel():Create(oDlg,0,0,,,,,,,100,50)
oPanelBot:Align := CONTROL_ALIGN_BOTTOM

@ 10,10 Button "Sair" Size aTamGet[1], aTamGet[2] Action(oDlg:End()) PIXEL OF oPanelBot

If lLiberar
	@ 10,100 Button "Liberar" Size aTamGet[1], aTamGet[2] Action(C2HOMOL(@oDlg)) PIXEL OF oPanelBot
	@ 10,200 Button "Rejeitar" Size aTamGet[1], aTamGet[2] Action(C2REJEI(@oDlg)) PIXEL OF oPanelBot
Endif
//@ 10,170 Button "Contagens" Size aTamGet[1], aTamGet[2] Action(U_C2VISCTG()) PIXEL OF oPanelBot

ACTIVATE MSDIALOG oDlg

Return

Static Function C2HOMOL(oDlg)

Local nX := 0
Local _aCols := oGet:aCols
Local lHomologar := .T.
Local nPosQtde := GDFieldPos("DB3_QTDERE")
Local cDb1

If      DB1->DB1_DIVER == 'Z'
		C2AUTOHO()
		RecLock("DB1", .F.)
		DB1->DB1_DIVER := ""
		DB1->DB1_HOMOLO := "3"
		MsUnlock()
		oDlg:End()
Else
		RecLock("DB1" , .F.)
		DB1->DB1_DIVER := 'L'
		DB1->DB1_HOMOLO:= '8'
		//DB1->DB1_HOMOLO:= '1'
		MsUnlock()
		oDlg:End()
EndIf
Return

Static Function C2REJEI(oDlg)

Local cNumC7
Local aCabec := {}
Local aItens := {}
Local cQuery := ""
Local cAlias := "TTP"
Private lMsErroAuto := .F.
                         
IF Empty(oGetRej)
MsgStop("Favor preencha o motivo da Rejeição")
Return
EndIf
nResp:=Aviso("Atenção","Deseja Realmente REJEITAR o pedido?",{"Confirma","Cancela"},1)

If nResp == 1

	RecLock ("DB1", .F.)
	DB1->DB1_HOMOLO := "0"
	DB1->DB1_MOTREJ := oGetRej
	MsUnlock()
    
Else
	Return
EndIf

nResp:=Aviso("Atenção","Deseja CANCELAR o Pedido de Compra?",{"Confirma","Cancela"},1)
If nResp == 1
DbSelectArea("DB3")
DbSetOrder(1)
DbSeek(xFilial("DB3")+DB1->DB1_NRAVRC, .T. )
cNumC7 := DB3->DB3_NUMPC
DB3->(DbCloseArea())
	
	cQuery := " SELECT C7_FILIAL, C7_UM, C7_ITEM, C7_NUM, C7_EMISSAO, C7_FORNECE, C7_LOJA, C7_COND, C7_CONTATO, C7_FILENT, C7_SEGUM, "
	cQuery += " C7_PRODUTO, C7_VLDESC, C7_QTSEGUM, C7_TPFRETE, C7_QUANT, C7_PRECO, C7_TES, C7_NUMSC, C7_TOTAL, C7_DESCRI, C7_OBS, SC7.R_E_C_N_O_ "
	cQuery += " FROM "+RetSqlName("SC7")+ " SC7 "
	cQuery += " WHERE C7_NUM = '"+cNumC7+"' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->(DbGoTop())

DbSelectArea("ZC7")
While (cAlias)->(!EOF())

RecLock("ZC7" , .T.)
ZC7->ZC7_FILIAL  := xFilial("ZC7") 
ZC7->ZC7_ITEM    := (cAlias)->C7_ITEM
ZC7->ZC7_PRODUT  := (cAlias)->C7_PRODUTO 
ZC7->ZC7_DESCRI  := (cAlias)->C7_DESCRI
ZC7->ZC7_UM      := (cAlias)->C7_UM
ZC7->ZC7_SEGUM   := (cAlias)->C7_SEGUM 
ZC7->ZC7_QUANT	 := (cAlias)->C7_QUANT
ZC7->ZC7_PRECO   := (cAlias)->C7_PRECO
ZC7->ZC7_TOTAL   := (cAlias)->C7_TOTAL
ZC7->ZC7_TES     := (cAlias)->C7_TES
ZC7->ZC7_QTDSEG  := (cAlias)->C7_QTSEGUM 
ZC7->ZC7_OBS     := oGetRej
ZC7->ZC7_FORNEC  := (cAlias)->C7_FORNECE
ZC7->ZC7_LOJA    := (cAlias)->C7_LOJA
ZC7->ZC7_EMISSA  := STOD((cAlias)->C7_EMISSAO)
ZC7->ZC7_NUMSC   := (cAlias)->C7_NUMSC
ZC7->ZC7_TPFRET  := (cAlias)->C7_TPFRETE
ZC7->ZC7_VLDESC  := (cAlias)->C7_VLDESC
ZC7->ZC7_NUM     := cNumC7

MsUnlock()
(cAlias)->(DbSkip())

EndDo
    (cAlias)->(DbGoTop())
	aadd(aCabec,{"C7_NUM" ,cNumC7})
	aadd(aCabec,{"C7_EMISSAO" ,(cAlias)->C7_EMISSAO})
	aadd(aCabec,{"C7_FORNECE" ,(cAlias)->C7_FORNECE})
	aadd(aCabec,{"C7_LOJA" ,(cAlias)->C7_LOJA})
	aadd(aCabec,{"C7_COND" ,(cAlias)->C7_COND})
	aadd(aCabec,{"C7_CONTATO" ,(cAlias)->C7_CONTATO})
	aadd(aCabec,{"C7_FILENT" ,(cAlias)->C7_FILENT})

	(cAlias)->(DbGoTop())
	While (cAlias)->(!EOF())
		aLinha := {}
		aadd(aLinha,{"C7_ITEM",(cAlias)->C7_ITEM,Nil})
		aadd(aLinha,{"C7_PRODUTO",(cAlias)->C7_PRODUTO,Nil})
		aadd(aLinha,{"C7_QUANT",(cAlias)->C7_QUANT,Nil})
		aadd(aLinha,{"C7_PRECO",(cAlias)->C7_PRECO,Nil})
		aadd(aLinha,{"C7_TOTAL",(cAlias)->C7_TOTAL,Nil})
		aadd(aLinha,{"C7_REC_WT" ,(cAlias)->R_E_C_N_O_ ,Nil})
		aadd(aItens,aLinha)
		(cAlias)->(DbSkip())
	EndDo
    (cAlias)->(DbCloseArea())
	MATA120(1,aCabec,aItens,5,.F.)
	If !lMsErroAuto
		MsgAlert("Exclusao com sucesso! " + cNumC7)
	Else
		MsgAlert("Erro na exclusao!")
        MostraErro()
	EndIf
Else
	Return
EndIf

Return .T.


Static Function C2AUTOHO()

Local nX		:= 0
Local nOpc	:= 6 //Opção de homologação da rotina MATA145
Local aDB1	:= {}
Local aCpoDB1	:= {}
Local aDB2	:= {}
Local aCpoDB2	:= {}
Local aDB3	:= {}
Local aBkp	:= {}
Local aCpoDB3	:= {}

Private lMsErroAuto := .F.

//Posiciona as tabelas
DbSelectArea("DB1")
DbSetOrder(1) //DB1_FILIAL+DB1_NRAVRC
DB1->(DbSeek(xFilial("DB1")+oGetAviso))

DbSelectArea("DB2")
DbSetOrder(2) //DB2_FILIAL+DB2_NRAVRC+DB2_ITEM
DB2->(DbSeek(xFilial("DB2")+oGetAviso))

DbSelectArea("DB3")
DbSetOrder(1) //DB3_FILIAL+DB3_NRAVRC+DB3_ITDOC+DB3_ITEM
DB3->(DbSeek(xFilial("DB3")+oGetAviso))
While DB3->(!EOF()) .AND. DB3->DB3_NRAVRC == DB1->DB1_NRAVRC
		RecLock ("DB3" , .F.)
		DB3->DB3_TOTAL := DB3->DB3_QUANT * DB3->DB3_VUNIT
		DB3->(MsUnlock())
		DB3->(DbSkip())
EndDo

aDB1 := {}

AADD(aCpoDB1,"DB1_NRAVRC")
AADD(aCpoDB1,"DB1_EMISSA")
AADD(aCpoDB1,"DB1_TIPO")
AADD(aCpoDB1,"DB1_CLIFOR")
AADD(aCpoDB1,"DB1_LOJA")
AADD(aCpoDB1,"DB1_TIPONF")
AADD(aCpoDB1,"DB1_NRDOC")
AADD(aCpoDB1,"DB1_ENTREG")
AADD(aCpoDB1,"DB1_HOMOLO")

For nX := 1 To Len(aCpoDB1)
	AADD(aDB1,{aCpoDB1[nX] , &("DB1->(" + aCpoDB1[nX] + ")") , Nil})
Next nX
//Grava o liberador e o motivo da liberação
	AADD(aDB1,{"DB1_USRLIB" , cUserName , Nil})
	AADD(aDB1,{"DB1_MOTLIB" , oGetMot 	, Nil})
aDB2 := {}
AADD(aCpoDB2,"DB2_DOC")
AADD(aCpoDB2,"DB2_EMISSA")
AADD(aCpoDB2,"DB2_TIPO")
AADD(aCpoDB2,"DB2_CLIFOR")
AADD(aCpoDB2,"DB2_LOJA")
AADD(aCpoDB2,"DB2_NRAVRC")
While DB2->(!EoF()) ;
	.And. DB2->DB2_FILIAL == xFilial("DB2") ;
	.And. DB2->DB2_NRAVRC == oGetAviso
	AADD(aDB2,{})
	For nX := 1 To Len(aCpoDB2)
		AADD(aDB2[len(aDB2)],{aCpoDB2[nX],&("DB2->(" + aCpoDB2[nX] + ")"),Nil})
	Next nX
	DB2->(DbSkip())
EndDo
aDB3 := {}
AADD(aCpoDB3,"DB3_NRAVRC")
AADD(aCpoDB3,"DB3_ITEM")
AADD(aCpoDB3,"DB3_CODPRO")
AADD(aCpoDB3,"DB3_QUANT")
AADD(aCpoDB3,"DB3_VUNIT")
AADD(aCpoDB3,"DB3_TOTAL")
AADD(aCpoDB3,"DB3_ITDOC")
AADD(aCpoDB3,"DB3_STSERV")

While DB3->(!EoF()) ;
	.And. DB3->DB3_FILIAL == xFilial("DB3") ;
	.And. DB3->DB3_NRAVRC == oGetAviso
 	 AADD(aDB3,{})
	For nX := 1 To Len(aCpoDB3)
		//A quantidade a ser homologada é a quantidade recebida
		AADD(aBkp, {DB3->DB3_QUANT, DB3->(&(IndexKey()))})
		RecLock("DB3", .F.)
		DB3->DB3_QUANT := DB3->DB3_QTDERE
		MsUnlock()
		
		AADD(aDB3[len(aDB3)],{aCpoDB3[nX],&("DB3->(" + aCpoDB3[nX] + ")"),Nil})
	
	Next nX
	DB3->(DbSkip())
EndDo
BEGIN TRANSACTION
MSExecAuto({|x,y,z,w| MATA145(x,y,z,w)},aDB1,aDB2,aDB3,nOpc)
If lMsErroAuto
	AutoGrLog("Ocorreu um erro ao efetuar a homologação (C2ESTA02->C2AUTOHO())")
	AutoGrLog(Replicate("-",80))
	MostraErro()
Else
	DbSelectArea("DB1")
	DbSetOrder(1)
	If DbSeek(xFilial("DB1")+DB1->DB1_NRAVRC)
		RecLock("DB1", .F.)
	   		DB1->DB1_USRLIB := cUserName
		MsUnlock()
	EndIf
EndIf
END TRANSACTION
For nX := 1 To Len(aBkp)
	DbSelectArea("DB3");DbSetOrder(1);DbGoTop();DbSeek(aBkp[nX][2])
	RecLock("DB3", .F.)
	DB3->DB3_QUANT := aBkp[nX][1]
	MsUnlock()
Next nX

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


///If C2USER()
If lLiberar
	aCampos := {"DB3_NUMPC", "DB3_ITEMPC", "DB3_CODPRO", "DB3_DESCRI", "DB3_UM", "C7_QUJE", "DB3_QTDERE", "DB3_QUANT", "DB3_SEGUM" , "DB3_QTDSEG","C7_PRECO", "DB1_ENTREG" ,"C7_XDTPREF", "DB3_VUNIT", "B1_TOLREC", "DB3_USRALM"}
Else
	aCampos := {"DB3_NUMPC", "DB3_ITEMPC", "DB3_CODPRO", "DB3_DESCRI", "DB3_UM" ,"DB3_QUANT", "DB3_SEGUM" , "DB3_QTDSEG" , "DB3_USRALM"}
EndIf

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

If nPosQuje > 0
aHeader[nPosQuje][1] := "Qtd Pedido" 
EndIf

If nPosQtde > 0
aHeader[nPosQtde][1] := "Qtd Almox" 
EndIf

If nPosQtd > 0
aHeader[nPosQtd][1] := "Qtde. AR" 
EndIf

If nPosC7vl > 0
aHeader[nPosC7vl][1] := "Vlr Un Ped" 
EndIf

If nPosVuni > 0
aHeader[nPosVuni][1] := "Vlr Un NF" 
EndIf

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
	
///	If  (__cUserId)$GetMv("C2_ESTA02")
	If  lLiberar
	
		DbSelectarea("SB1");DbSetOrder(1);DbSeek(xFilial("SB1")+DB3->DB3_CODPRO)
		DbSelectArea("SC7");DbSetOrder(1);DbSeek(xFilial("SC7")+DB3->(DB3_NUMPC + DB3_ITEMPC))
		
		aCols[Len(aCols)][GDFieldPos("C7_QUJE")] 	:= SC7->(C7_QUANT - C7_QUJE)
		aCols[Len(aCols)][GDFieldPos("DB3_QTDERE")] := IIF(DB1->DB1_DIVER = "S",0, DB3->DB3_QTDERE)
		aCols[Len(aCols)][GDFieldPos("DB3_QUANT")] 	:= DB3->DB3_QUANT
		aCols[Len(aCols)][GDFieldPos("DB3_SEGUM")] 	:= SB1->B1_SEGUM //verificar qual conteudo carregar no acols
		aCols[Len(aCols)][GDFieldPos("DB3_QTDSEG")]	:= Iif(SB1->B1_TIPCONV == 'D', DB3->DB3_QUANT / SB1->B1_CONV , DB3->DB3_QUANT * SB1->B1_CONV )
		aCols[Len(aCols)][GDFieldPos("C7_PRECO")] 	:= SC7->C7_PRECO  
		aCols[Len(aCols)][GDFieldPos("DB3_VUNIT")] 	:= DB3->DB3_VUNIT
		aCols[Len(aCols)][GDFieldPos("B1_TOLREC")] 	:= Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_TOLREC")
		aCols[Len(aCols)][GDFieldPos("C7_XDTPREF")]	:= SC7->C7_XDTPREF
		aCols[Len(aCols)][GDFieldPos("DB1_ENTREG")]	:= DB1->DB1_ENTREG                                                            
		
	Else
		aCols[Len(aCols)][GDFieldPos("DB3_QUANT")]  := 0
		aCols[Len(aCols)][GDFieldPos("DB3_SEGUM")] 	:= Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_SEGUM") //verificar qual conteudo carregar no acols 
		aCols[Len(aCols)][GDFieldPos("DB3_QTDSEG")]	:= Iif(SB1->B1_TIPCONV == 'D', DB3->DB3_QUANT / SB1->B1_CONV , DB3->DB3_QUANT * SB1->B1_CONV )

	EndIf
	
	aCols[Len(aCols)][GDFieldPos("DB3_NUMPC")]  := DB3->DB3_NUMPC
	aCols[Len(aCols)][GDFieldPos("DB3_ITEMPC")] := DB3->DB3_ITEMPC
	aCols[Len(aCols)][GDFieldPos("DB3_CODPRO")] := DB3->DB3_CODPRO
	aCols[Len(aCols)][GDFieldPos("DB3_DESCRI")] := Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_DESC")
	aCols[Len(aCols)][GDFieldPos("DB3_UM")]     := Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_UM") //DB3->DB3_UM  Verificar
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
oGetSerie := DB2->DB2_SERIE
oGetForn	:= DB2->DB2_CLIFOR
oGetLoja	:= DB2->DB2_LOJA

C2HEADER()
C2COLS()

//Se não for usuario de liberação, permite editar
	nPosQtde := GDFieldPos("DB3_QUANT")
	AADD(aEditar, aHeader[nPosQtde][2])
	AADD(aEditar, aHeader[GDFieldPos("DB3_QTDSEG")][2])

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

//Caso esteja com divergência


//If U_C2ESTDIV(GDFieldGet ("DB3_QUANT", nLinha,,, _aCols))
//	nRet := nCor2
//EndIf

RestArea(aAreaDB3)

Return nRet

User Function C2ESTDIV(nQuant,nUnit)

Local nToler 	:= 0
Local nPerct 	:= 0
Local nTolRec	:= 0
Local nDif 		:= 0
Local nValor 	:= 0
Local nValAtu	:= 0
Local lRet 		:= .F.
Local aAreaSC7	:= SC7->(GetArea())
Local nQtdeRec  := DB3->DB3_QTDERE//IIF(Empty(DB3->DB3_QTDERE),DB3->DB3_QUANT,DB3->DB3_QTDERE)

Local nDiv      := 0


if !empty(DB3->(DB3_NUMPC+DB3_ITEMPC))
	DbSelectArea("SC7");DbSetOrder(1)
	If DbSeek(xFilial("SC7")+DB3->(DB3_NUMPC+DB3_ITEMPC))
		nQtdeRec := SC7->(C7_QUANT - C7_QUJE)
	endif
else
	nQtdeRec := 0
endif


//Pega o percentual de tolerancia
//nTolRec := 10//Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO, "B1_TOLREC")
nTolRec := Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO, "B1_TOLREC")

//Caso a quantidade recebida seja menor que a quantidade original, não existe divergêcia
//If nQtdeRec > nQuant

/*
nDif := nQuant - nQtdeRec

//Diferença não pode ser negativa
If nDif < 0
nDif *= -1
EndIf

nToler := ((nQuant * nTolRec) / 100)

//Pega o percentual em relacao o que esta no registro
nPerct := nDif / nQtdeRec

//A tolerancia deve estar maior do que o que está na diferença
lRet := nToler < nPerct
*/

//Verifica se o Valor do Item é maior que o Valor no pedido
DbSeek(xFilial("SC7")+DB3->(DB3_NUMPC+DB3_ITEMPC))
//Aplica o % de tolerancia para comparar com a quantidade digitada
nQtdTol := ((nTolRec * nQtdeRec) / 100) + nQtdeRec


If nUnit > SC7->C7_PRECO .OR. nQuant > nQtdTol //.OR. !(SC7->C7_XDTPREF == dDataBase)
    lRet := .T.
Else
    lRet := .F.
EndIf

//Caso não esteja com divergencia, verifica agora se há diferença no total da compra
/*
If !lRet

DbSelectArea("SC7")
DbSetOrder(1)

If DbSeek(xFilial("SC7")+DB3->(DB3_NUMPC+DB3_ITEMPC))

nValAtu := nQuant// * DB3->DB3_VUNIT
nValor := SC7->(C7_QUANT - C7_QUJE)

nPerct := ((nValAtu * 100) / nValor) - 100
                                                                      
//Só verifica o percentual quando a quantidade digitada for maior que a do pedido
If nValAtu > nValor
lRet := nTolRec <= nPerct
EndIf

EndIf

EndIf
*/
RestArea(aAreaSC7)

Return (lRet)

User Function C2QTD2(cCampo)
If cCampo == "DB3_QUANT"
nResult := IIF(Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_TIPCONV")=='D',;
ACOLS[N][GDFieldPos("DB3_QUANT")] / Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_CONV") ,;
ACOLS[N][GDFieldPos("DB3_QUANT")] * Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_CONV"))

EndIf

If cCampo == "DB3_QTDSEG"
nResult := IIF(Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_TIPCONV")=='D',;
ACOLS[N][GDFieldPos("DB3_QTDSEG")] * Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_CONV"),;
ACOLS[N][GDFieldPos("DB3_QTDSEG")] / Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_CONV"))

EndIf

If cCampo == "DB3_QTDERE"
nResult := IIF(Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_TIPCONV")=='D',;
ACOLS[N][GDFieldPos("DB3_QTDERE")] / Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_CONV") ,;
ACOLS[N][GDFieldPos("DB3_QTDERE")] * Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_CONV"))
EndIF

If cCampo == "DB3_QTDSE2"
nResult := IIF(Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_TIPCONV")=='D',;
ACOLS[N][GDFieldPos("DB3_QTDSEG")] * Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_CONV"),;
ACOLS[N][GDFieldPos("DB3_QTDSEG")] / Posicione("SB1",1,xFilial("SB1")+ACOLS[N][GDFieldPos("DB3_CODPRO")],"B1_CONV"))
EndIF
Return (nResult)


//Revisão 000 - FABRICIO E. RECHE - 01/08/2013 - Criação
//Revisão 001 - FABRICIO E. RECHE - 05/09/2013 - Ajuste da função C2DIVER para verificar quantidades inferiores de recebimento também
//Revisão 002 - FABRICIO E. RECHE - 23/12/2013 - Adicionada informação do liberador e do motivo de liberação
//Revisão 003 - FABRICIO E. RECHE - 08/01/2014 - Ajustes no percentual de divergência
//Revisão 004 - FABRICIO E. RECHE - 13/01/2014 - Correções e ajustes da divergência e do status de recebimento Parcial
//Revisão 005 - FABRICIO E. RECHE - 16/01/2013 - Ajuste para função de divergência para pegar o saldo (C7_QUANT - C7_QUJE) 
//Revisão 006 - LUIZ C. JASKIW JR - 14/02/2014 - Inserção do novos campos (TOLERANCIA RECBTO, COD. PRODUTO, DESC. PRODUTO, DT. RECBTO, DT. CLASSIFICAÇÃO
//                                               EXCLUSÃO DO CAMPO DT. EMISSÃO E AJUSTES NECESSÁRIOS.                                                 
//Revisão 007 - FABRICIO E. RECHE - 25/02/2014 - Adicionada coluna de unidade de medida
//Revisão 008 - FABRICIO E. RECHE - 26/02/2014 - Alterada função estática C2DIVER para função de usuário C2ESTDIV, para ser reaproveitada
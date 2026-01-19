#Include "Protheus.ch"

Static Function fAjusteSx1(cPerg)
	**********************************
	
	U_xPutSx1(cPerg,"01","Apenas Pendentes"			,"","","mv_ch1","N",1,0,1,"C","","","","","mv_par01","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	
Return

User Function C2ESTA04()

	Local cFiltro := ""
	Local aCores  := {}
	cPerg:="C2ESTA04"

	Private nItem       := 0
	Private nCont       := 0
	Private nCont2      := 0
	Private nCont3      := 0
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
	Private oGetMot 	:=  Space(TamSx3("DB1_MOTLIB")[1])
	Private cCadastro	:= "Recebimento de Material"
	Private aRotina		:= {}
	Private aLegenda	:= {} 

	If Len(Alltrim(ACBROWSE)) > 11  .And. !C2USER()
		MsgStop("Você não tem permissão para acessar essa rotina!", "Atenção")
		ReturN
	EndIf

	fAjusteSx1(cPerg)

	If(Pergunte(cPerg,.T.))
		AADD(aRotina,{"Pesquisar"	,"AxPesqui  ",0,1})
		AADD(aRotina,{"Romaneio de Recebimento"	,"U_C2ESTR01",0,2})
		AADD(aRotina,{"Legenda"                 ,"U_ESTA02L2",0,3})
		AADD(aRotina,{"Receber  "				,"U_ESTA02RE",0,4})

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

		If(mv_par01=1)
			cFiltro := " DB1_FILIAL = '" +xFilial("DB1")+ "' AND (DB1_HOMOLO = '9' OR DB1_HOMOLO = '1' OR DB1_HOMOLO = '8') AND DB1_DIVER = 'L'  "
			mBrowse(,,,,"DB1",,,,,,aCores,,,,,,,,cFiltro)
		Else
			cFiltro := " DB1_FILIAL = '" +xFilial("DB1")+ "' "
			mBrowse(,,,,"DB1",,,,,,aCores,,,,,,,,cFiltro)
		EndIf

	EndIf

Return

User Function ESTA02L2()
BrwLegenda(cCadastro,"Legendas",aLegenda)
Return

User Function ESTA02RE(cAlias,nRecno,nOpc)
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

@ 10, 280 SAY "Usuário:" PIXEL OF oPanelTop
@ 20, 280 MSGET cUserName OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 10, 190 SAY "Loja:" PIXEL OF oPanelTop
@ 20, 190 MSGET oGetLoja OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 10 SAY "Nota:" PIXEL OF oPanelTop
@ 50, 10 MSGET oGetNota OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 100 SAY "Serie:" PIXEL OF oPanelTop
@ 50, 100 MSGET oGetSerie OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.


C2BUSCA(@oDlg)

oPanelBot := tPanel():Create(oDlg,0,0,,,,,,,100,50)
oPanelBot:Align := CONTROL_ALIGN_BOTTOM

@ 10,10 Button "Sair" Size aTamGet[1], aTamGet[2] Action(oDlg:End()) PIXEL OF oPanelBot
@ 10,100 Button "Confirmar" Size aTamGet[1], aTamGet[2] Action(C2RECEB(@oDlg)) PIXEL OF oPanelBot

ACTIVATE MSDIALOG oDlg

Return

Static Function C2RECEB(oDlg)

Local nX := 0
Local _aCols := oGet:aCols
Local lHomologar := .T.
Local nPosQtde := GDFieldPos("DB3_QTDERE")
Local cDb1

For nX := 1 To Len(_aCols)
		
	DbSelectArea("DB3")
	DB3->(DbSetOrder(1))
	DB3->(DbGoTop())
	DB3->(DbSeek(aChaves[nX]))
	RecLock("DB3", .F.)
	DB3->DB3_QTDERE := _aCols[nX][nPosQtde]
	DB3->(MsUnlock())
	
DbSelectArea("ZDB")
ZDB->(DbSetOrder(1))
ZDB->(DbGoTop())
If DbSeek(xFilial("ZDB")+DB3->DB3_NRAVRC+DB3->DB3_ITEM+DB3->DB3_CODPRO)
ZDB->(DbGoTop())	
	DO CASE
		CASE nCont == 1
			RecLock("ZDB" , .F. )
			ZDB->ZDB_CONT2 := _aCols[nX][nPosQtde]
			ZDB->(MsUnlock())
			If DB3->DB3_QUANT <> DB3->DB3_QTDERE
				nItem += 1
				If nItem > 0
    			nCont2 := 5
				EndIf
			EndIf
		CASE nCont == 2
			RecLock("ZDB" , .F. )
			ZDB->ZDB_CONT3 := _aCols[nX][nPosQtde]
			ZDB->(MsUnlock())
			If DB3->DB3_QUANT <> DB3->DB3_QTDERE
				nItem =+ 1
				If nItem > 0
					nCont2 := 6
				EndIf
			EndIf
		ENDCASE
	Else
		RecLock( "ZDB" , .T. )
		ZDB->ZDB_FILIAL := xFilial("ZDB")
		ZDB->ZDB_NRAVRC := DB3->DB3_NRAVRC
		ZDB->ZDB_NUMPC  := DB3->DB3_NUMPC
		ZDB->ZDB_ITEM   := DB3->DB3_ITEM
		ZDB->ZDB_PROD   := DB3->DB3_CODPRO
		ZDB->ZDB_CONT1  := _aCols[nX][nPosQtde]
		ZDB->(MsUnlock())
		nCont := 1
		If DB3->DB3_QUANT <> DB3->DB3_QTDERE
			nItem += 1
			If nItem > 0
				nCont2 := 4
			EndIf
		Else
		EndIF
	EndIf
Next

If nCont2 == 5
nCont := 2
EndIf	            

If nCont2 > 3
	If nCont2 == 6
		MsgStop("Todas as Contagens com divergencia, Favor Solicite a Liberação")
		DbSelectArea("DB1")
		DbSetOrder(1)
		DbSeek(xFilial("DB1")+DB3->DB3_NRAVRC, .T. )
		RecLock( "DB1" , .F. )
		DB1->DB1_DIVER  := "Y"
		DB1->DB1_HOMOLO := "9"
		MsUnlock()
		nCont2 := 0
		nCont := 0
		nItem := 0
		C2MAIL()
        oDlg:End()
		Return
	Else
		MsgStop("Contagem Nr: "+Iif(nCont2 == 4, "1 " , " 2 ") + "Possui Divergencia, Por favor Faça a Recontagem.")
		nItem := 0
		nCont2 := 0
        oDlg:End()
		U_ESTA02RE()
	EndIf
Else
	nCont := 0
	nCont2 := 0
	C2AUTOHO()
	MsgInfo("Homologado com Sucesso...")
	fWfHomolog(oGetNota,oGetSerie,oGetForn,oGetLoja,oGetAviso)
    oDlg:End()
    Return
EndIf

Return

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

Static Function C2MAIL()
	Local oProcess
	Local oHtml     
	Local aAreaDB3 	:= DB3->(GetArea())                                      
	Local cTitulo 	:= "Aviso de Divergência - Recebimento de Materiais	"
	Local cStatus 	:= OemToAnsi("001011")
	Local cProcess	:= OemToAnsi("001010")
	Local cFileHtm	:= AllTrim(GetMv("MV_WFDIR"))+"\C2ESTA02.htm"
	Local cEmailTo	:= "compras@vedamotors.com.br;contabil@vedamotors.com.br"
	Local cCor 		:= ""
	
	oProcess:= TWFProcess():New(cProcess,OemToAnsi(cTitulo))
	oProcess:NewTask(cStatus,cFileHtm)
	oProcess:cSubject	:= cTitulo
	oProcess:cTo 		:= cEmailTo
	oProcess:oHtml:ValByName("AVISO", DB1->DB1_NRAVRC)    
	
	DbSelectArea("DB3")
	DbGoTop()
	DbSetOrder(1)
	DbSeek(xFilial("DB3")+DB1->DB1_NRAVRC)
	
	While DB3->(!EoF()) .And. DB1->DB1_NRAVRC == DB3->DB3_NRAVRC
	
			cCor := IIF(Mod(Len(oProcess:oHtml:ValByName("it.item")),2) != 0, "#FFF", "#EEE")
			
			AADD(oProcess:oHtml:ValByName("it.cor"			), cCor)
			AADD(oProcess:oHtml:ValByName("it.item"			), DB3->DB3_ITEM)
			AADD(oProcess:oHtml:ValByName("it.produto"		), DB3->DB3_CODPRO)
			AADD(oProcess:oHtml:ValByName("it.descricao"	), Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_DESC"))
			AADD(oProcess:oHtml:ValByName("it.quantidade"	), DB3->DB3_QTDERE)
			AADD(oProcess:oHtml:ValByName("it.qtdealmox"	), DB3->DB3_QUANT)
            AADD(oProcess:oHtml:ValByName("it.qtdquje"   	), Posicione("SC7",1,xFilial("SC7")+DB3->DB3_NUMPC,"C7_QUANT") - Posicione("SC7",1,xFilial("SC7")+DB3->DB3_NUMPC,"C7_QUJE"))
			
		DB3->(DBSkip())
	
	EndDo
	
	RestArea(aAreaDB3)
                        
	If Len(oProcess:oHtml:ValByName("it.item")) > 0
		oProcess:Start()
		oProcess:Finish()                              

		U_VDGRAVLG("DIVERMAT",cEmailTo,cTitulo,"","I")

	EndIf	
Return

//Verifica se o usuário tem permissão para homologar com divergência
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

If C2USER()
	aCampos := {"DB3_NUMPC", "DB3_ITEMPC", "DB3_CODPRO", "DB3_DESCRI", "DB3_UM", "C7_QUJE", "DB3_QTDERE", "DB3_QUANT", "DB3_SEGUM" , "DB3_QTDSEG","C7_PRECO", "DB3_VUNIT", "B1_TOLREC", "DB3_USRALM"}
Else
	aCampos := {"DB3_NUMPC", "DB3_ITEMPC", "DB3_CODPRO", "DB3_DESCRI", "DB3_UM" ,"DB3_QTDERE", "DB3_SEGUM" , "DB3_QTDSEG" , "DB3_USRALM"}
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
	
	If  C2USER()
	
		DbSelectarea("SB1");DbSetOrder(1);DbSeek(xFilial("SB1")+DB3->DB3_CODPRO)
		DbSelectArea("SC7");DbSetOrder(1);DbSeek(xFilial("SC7")+DB3->(DB3_NUMPC + DB3_ITEMPC))
		
		aCols[Len(aCols)][GDFieldPos("C7_QUJE")] 	:= SC7->(C7_QUANT - C7_QUJE)
		aCols[Len(aCols)][GDFieldPos("DB3_QTDERE")] := DB3->DB3_QTDERE
		aCols[Len(aCols)][GDFieldPos("DB3_QUANT")] 	:= DB3->DB3_QUANT
		aCols[Len(aCols)][GDFieldPos("DB3_SEGUM")] 	:= SB1->B1_SEGUM //verificar qual conteudo carregar no acols
		aCols[Len(aCols)][GDFieldPos("DB3_QTDSEG")]	:= Iif(SB1->B1_TIPCONV == 'D', DB3->DB3_QUANT / SB1->B1_CONV , DB3->DB3_QUANT * SB1->B1_CONV )
		aCols[Len(aCols)][GDFieldPos("C7_PRECO")] 	:= SC7->C7_PRECO
		aCols[Len(aCols)][GDFieldPos("DB3_VUNIT")] 	:= DB3->DB3_VUNIT
		aCols[Len(aCols)][GDFieldPos("B1_TOLREC")] 	:= Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_TOLREC")                                                            
		
	Else
		aCols[Len(aCols)][GDFieldPos("DB3_QTDERE")]  := 0
		aCols[Len(aCols)][GDFieldPos("DB3_SEGUM")] 	:= Posicione("SB1",1,xFilial("SB1")+DB3->DB3_CODPRO,"B1_SEGUM") //verificar qual conteudo carregar no acols 
		aCols[Len(aCols)][GDFieldPos("DB3_QTDSEG")]	:= 0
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

	nPosQtde := GDFieldPos("DB3_QTDERE")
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


RestArea(aAreaDB3)

Return nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  C2EST04    ºAutor  Willian Wamser    º Data ³  04/08/20  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para criar workflow de aviso de recebimento 		  º±±
±±ºDesc.     ³ homologado.												  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fWfHomolog(cNumNota,cNumSerie,cCodForn,cLojaForn,cAviso)
	
	Local aDados:={}
	Local cEmails:=AllTrim(SuperGetMV("C2EST04EMA",.F.,"/C/D/"))

	DbSelectArea("SA2")
	DBSetOrder(1)
	DBSeek(xFilial("SA2")+cCodForn+cLojaForn)
	
	AAdd(aDados,{"cfornecedo",AllTrim(cCodForn+" - "+SA2->A2_NREDUZ)})
	DBCloseArea("SA2")

	AAdd(aDados,{"clojaforn",AllTrim(cLojaForn)})
	AAdd(aDados,{"cnumnota",AllTrim(cNumNota)})
	AAdd(aDados,{"cnumserie",AllTrim(cNumSerie)})
	AAdd(aDados,{"caviso",AllTrim(cAviso)})
		
	AAdd(aDados,{"cusuario",Lower(AllTrim(UsrRetName(RetCodUsr())))})
	U_WorkFlow("AVISO - Nota de entrada "+AllTrim(cNumNota)+" - "+AllTrim(cNumSerie)+" homologada",cEmails,"WFHOMOLOG",aDados)
				
Return

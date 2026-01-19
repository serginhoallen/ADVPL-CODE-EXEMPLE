#Include "Protheus.ch"
#Include "MSMGADD.CH"
#DEFINE nTRB  1
#DEFINE nIND1 2
#DEFINE nIND2 3

User Function C2001()

Local aTRB := {}
Local aHeadMBrow := {}

Private cCadastro := "Pedidos de Venda Cancelados"
Private aRotina := {}

MsgRun("Criando estrutura e carregando dados no arquivo temporário...",,{|| aTRB := FileTRB() } )

MsgRun("Criando coluna para MBrowse...",,{|| aHeadMBrow := HeadBrow() } )

AAdd( aRotina, { "Pesquisar", "U_MBrowPesq", 0, 1 } )
AAdd( aRotina, { "Visualizar","U_C2002", 0, 2 } )

dbSelectArea("TRB")
dbSetOrder(1)
MBrowse(,,,,"TRB",aHeadMBrow,,,,,,"","") 
TRB->(dbCloseArea())
FErase( aTRB[ nTRB ] + GetDbExtension())
FErase( aTRB[ nIND1 ] + OrdBagExt())
FErase( aTRB[ nIND2 ] + OrdBagExt()) 
Return
Static Function HeadBrow()
Local aHead := {}

AAdd( aHead, { "Num. Ped"    , {|| TRB->ZC7_NUM    }   ,"C", 6  , 0, "" } )
AAdd( aHead, { "Fornecedor"  , {|| TRB->ZC7_FORNECE}   ,"C", 6  , 0, "" } )
AAdd( aHead, { "Loja"        , {|| TRB->ZC7_LOJA   }   ,"C", 2  , 0, "" } )
AAdd( aHead, { "Nome"        , {|| TRB->A2_NOME    }   ,"C", 30 , 0, "" } )

Return( aHead )

Static Function FileTRB()

Local aStruct := {}
Local cArqTRB := ""
Local cInd1 := ""
Local cInd2 := ""
Local nI := 0
Local nVez
Local cQuery := ""
Local cAlias := "TRC"

cQuery := " SELECT DISTINCT ZC7_NUM , ZC7_FORNEC , ZC7_LOJA  ,SA2.A2_NOME , ZC7_OBS "
cQuery += " FROM " +RetSqlName("ZC7")+ " ZC7 "
cQuery += " INNER JOIN " +RetSqlName("SA2")+ " SA2 ON SA2.A2_COD = ZC7_FORNEC AND SA2.A2_LOJA = ZC7_LOJA "
cQuery += " WHERE ZC7.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY ZC7.ZC7_NUM "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

nVez   := (cAlias)->( FCount() )

aStruct := (cAlias)->( dbStruct() ) 

cArqTRB := CriaTrab( aStruct, .T. )
cInd1 := Left( cArqTRB, 7 ) + "1"
cInd2 := Left( cArqTRB, 7 ) + "2"
dbUseArea( .T., __LocalDriver, cArqTRB, "TRB", .F., .F. )
// Criar os índices.
IndRegua( "TRB", cInd1, "ZC7_NUM", , , "Criando índices (Numero)...")
IndRegua( "TRB", cInd2, "ZC7_FORNEC", , , "Criando índices (Data)...")
dbClearIndex()
dbSetIndex( cInd1 + OrdBagExt() )
dbSetIndex( cInd2 + OrdBagExt() )

(cAlias)->( dbGoTop() )
While ! (cAlias)->( EOF() )
  TRB->(RecLock("TRB",.T.))
  For nI := 1 To nVez
   TRB->( FieldPut( nI, (cAlias)->(FieldGet( nI ) ) ) )
  Next nI
  TRB->(MsUnLock())
  (cAlias)->( dbSkip() )
End
(cAlias)->(DbCloseArea())
Return({cArqTRB,cInd1,cInd2})


User Function C2002(cAlias, nRecno, nOpc)

Local oDlg
Local oPanelTop
Local oPanelBot
Local aSize 		:= MsAdvSize()
Local aTamGet		:= {60,11}
Local aTamGet2      := {120,11}
Local cTit          := "Pedidos Cancelados"

Private oGetNota	:= TRB->ZC7_NUM
Private oGetNome    := TRB->A2_NOME
Private oGetForn
Private oGetLoja
Private oGetEmis
Private aCols             
Private aHeader



DEFINE MSDIALOG oDlg TITLE "Itens do Pedido Cancelado" From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL
oPanelTop := tPanel():Create(oDlg,0,0,,,,,,,100,75)
oPanelTop:Align := CONTROL_ALIGN_TOP

@ 10, 10 SAY "Fornecedor:" PIXEL OF oPanelTop
@ 20, 10 MSGET oGetForn OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 10, 80 SAY "Loja:" PIXEL OF oPanelTop
@ 20, 80 MSGET oGetLoja OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 10, 150 SAY "Nome:" PIXEL OF oPanelTop
@ 20, 150 MSGET oGetNome OF oPanelTop SIZE aTamGet2[1], aTamGet2[2] PIXEL HasButton When .F.

@ 40, 10 SAY "Emissao:" PIXEL OF oPanelTop
@ 50, 10 MSGET oGetEmis OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

@ 40, 80 SAY "Pedido:" PIXEL OF oPanelTop
@ 50, 80 MSGET oGetNota OF oPanelTop SIZE aTamGet[1], aTamGet[2] PIXEL HasButton When .F.

C2BUSCA(@oDlg)

oPanelBot := tPanel():Create(oDlg,0,0,,,,,,,100,50)
oPanelBot:Align := CONTROL_ALIGN_BOTTOM

@ 10,10 Button "Sair" Size aTamGet[1], aTamGet[2] Action(oDlg:End()) PIXEL OF oPanelBot

ACTIVATE MSDIALOG oDlg

Return

Static Function C2BUSCA(oDlg)

Private aEditar := {}

MntHeader()
MntCols()

oGet:= MsNewGetDados():New(0,0,0,0,2,,,,aEditar,,,,,,oDlg,aHeader,aCols)
oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGet:GoTop()


Return

Static Function MntHeader()


Local nX := 0
Local aCampos := {}

	aCampos := {"ZC7_ITEM","ZC7_PRODUT","ZC7_DESCRI","ZC7_UM","ZC7_SEGUM","ZC7_QUANT","ZC7_PRECO","ZC7_TOTAL","ZC7_TES","ZC7_QTDSEG","ZC7_OBS","ZC7_VLDESC"}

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

Static Function MNTCOLS()

Local aAreaSC7 := SC7->(GetArea())
Local aAreaSB1 := SB1->(GetArea())
aCols := {}
aChaves := {}

DbSelectArea("ZC7")
DbSetOrder(3)
DbSeek(xFilial("ZC7")+oGetNota,.T.)


oGetForn    := ZC7->ZC7_FORNEC
oGetLoja	:= ZC7->ZC7_LOJA
oGetEmis    := ZC7->ZC7_EMISSA


While ZC7->(!EoF()) ;
	.And. ZC7->ZC7_FILIAL == xFilial("ZC7") ;
	.And. ZC7->ZC7_NUM == oGetNota
	
	AADD(aCols, Array(Len(aHeader)+1))
	
		aCols[Len(aCols)][GDFieldPos("ZC7_ITEM")] 	:= ZC7->ZC7_ITEM
		aCols[Len(aCols)][GDFieldPos("ZC7_DESCRI")]	:= ZC7->ZC7_DESCRI
		aCols[Len(aCols)][GDFieldPos("ZC7_UM")] 	:= ZC7->ZC7_UM
		aCols[Len(aCols)][GDFieldPos("ZC7_SEGUM")] 	:= ZC7->ZC7_SEGUM
		aCols[Len(aCols)][GDFieldPos("ZC7_QUANT")] 	:= ZC7->ZC7_QUANT
		aCols[Len(aCols)][GDFieldPos("ZC7_PRECO")] 	:= ZC7->ZC7_PRECO
		aCols[Len(aCols)][GDFieldPos("ZC7_TOTAL")] 	:= ZC7->ZC7_TOTAL
		aCols[Len(aCols)][GDFieldPos("ZC7_TES")] 	:= ZC7->ZC7_TES
		aCols[Len(aCols)][GDFieldPos("ZC7_QTDSEG")] := ZC7->ZC7_QTDSEG
		aCols[Len(aCols)][GDFieldPos("ZC7_OBS")] 	:= ZC7->ZC7_OBS
		aCols[Len(aCols)][GDFieldPos("ZC7_VLDESC")]	:= ZC7->ZC7_VLDESC
		aCols[Len(aCols)][GDFieldPos("ZC7_PRODUT")]	:= ZC7->ZC7_PRODUT	
    	aCols[Len(aCols)][Len(aCols[Len(aCols)])] := .F.
	
	ZC7->(DbSkip())
	
EndDo         

RestArea(aAreaSB1)
RestArea(aAreaSC7)

Return

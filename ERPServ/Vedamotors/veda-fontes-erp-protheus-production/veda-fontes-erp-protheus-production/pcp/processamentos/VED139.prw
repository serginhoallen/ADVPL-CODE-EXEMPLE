#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte pra Encerramento de Ordem de Produ็ใo.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function VED139()
**********************
Local aHeader := {}
Local aCols   := {}                                      '
Local cPerg:="VED139"

bCancel   := {|| oDlgPPed:End()}
bOk := {|| iif(Aviso("Aten็ใo","Confirma o encerramento das OPs selecionadas?",{"Sim","Nใo"}) == 1,Processa({||iif(fGrava(),oDlgPPed:End(),)}, "Encerrando OPs..."),)}

fAjusSX1(cPerg)

If pergunte(cPerg,.t.)
	
	Private lTodos := .F.
	
	Aadd(aHeader, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_NUM")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT, SX3->X3_CBOX,,"oBItens:aCols[oBItens:nAt][gdFieldPos('TR_NOVO',oBItens:aHeader)] == 'S'" } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_ITEM")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_SEQUEN")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_PEDIDO")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_ITEMPV")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_PRODUTO")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("B1_DESC")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_DATPRF")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_QUANT")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("C2_QUJE")
	aadd(aHeader,{ AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT } )
	
	MsgRun("Carregando OPs...","Aguarde",{|| aCols := fLoadDados(aHeader)})
	
	oMainWnd:ReadClientCoords()
	oDlgPPed := MSDialog():New(oMainWnd:nTop+20,oMainWnd:nLeft+20,oMainWnd:nBottom-20,oMainWnd:nRight-20,OemToAnsi("Encerramento de Ordens de Produ็ใo"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	
	oPnlBottom := TPanel():New(1,1,,oDlgPPed,,.T.,.F.,,,15,15,,)
	oPnlBottom:Align := CONTROL_ALIGN_BOTTOM
	oCheck := TCheckBox():New(2,5,"Todos",bSetGet(lTodos),oPnlBottom,100,210,,{|| fMarkAll(@oBItPPed)},,,,,,.T.,,,) //Ativar visualiza็ใo
	
	oPnlClient := TPanel():New(1,1,,oDlgPPed,,.T.,.F.,,,1,1,,)
	oPnlClient:Align := CONTROL_ALIGN_ALLCLIENT
	
	oBItPPed:= MsNewGetDados():New(1, 1, 1, 1,0,,,,,,9999,,,,oPnlClient ,aHeader,aCols)
	oBItPPed:oBrowse:Align 	:= CONTROL_ALIGN_ALLCLIENT
	oBItPPed:oBrowse:BLDBLCLICK :=  {|| IIF(oBItPPed:oBrowse:nColPos == 1 ,fMark(oBItPPed),oBItPPed:EditCell()) }
	
	Activate MSDialog oDlgPPed On Init Eval({|| oBItPPed:oBrowse:Refresh(), EnchoiceBar(oDlgPPed , bOk , bCancel)}) Centered
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAnalisa e carrega as OPs em aberto.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLoadDados(aHeader)
***********************************
Local cQuery := ""
Local aCols  := {}

cQuery := "SELECT SC2.*, SB1.B1_DESC "
cQuery += " FROM " + RetSqlName("SC2") + " SC2 "
cQuery += " JOIN " + RetSqlName("SB1") + " SB1 ON "
cQuery += " SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
cQuery += " AND SB1.B1_COD = SC2.C2_PRODUTO "
cQuery += " AND SB1.D_E_L_E_T_ <> '*' "
cQuery += " WHERE "
cQuery += " SC2.C2_FILIAL = '" + xFilial("SC2") + "' "
cQuery += " AND SC2.C2_DATRF = ' ' "
cQuery += " AND SC2.D_E_L_E_T_ <> '*' "
cQuery += " AND SC2.C2_TPOP IN (' ','F') "
cQuery += " AND SC2.C2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
cQuery += " ORDER BY SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN "

if Select("QRYSC2") <> 0
	QRYSC2->(dbCloseArea())
Endif

TCQuery cQuery Alias "QRYSC2" New

While QRYSC2->(!EOF())
	
	aadd(aCols,{"LBNO",QRYSC2->C2_NUM, QRYSC2->C2_ITEM, QRYSC2->C2_SEQUEN, QRYSC2->C2_PEDIDO, QRYSC2->C2_ITEMPV, QRYSC2->C2_PRODUTO, QRYSC2->B1_DESC, SToD(QRYSC2->C2_DATPRF), QRYSC2->C2_QUANT, QRYSC2->C2_QUJE,.F.})
	
	QRYSC2->(dbSkip())
EndDo

Return aCols


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBarra de Ferramentas da Tela.                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BarraTools(oDlgTela)
************************************
Local bCancel
Local bConfirma

bCancel   := {|| oDlgPPed:End()}
bConfirma := {|| iif(Aviso("Aten็ใo","Confirma o encerramento das OPs selecionadas?",{"Sim","Nใo"}) == 1,MsgRun("Encerrando OPs...","Aguarde",{||iif(fGrava(),oDlgPPed:End(),)}),)}

oBar := TBar():New(oDlgTela, 150, 180, .T., , , ,.F.)
oBtOk   := TBtnBmp2():New(02,62,70,150,"OK",,,,{|| Eval(bConfirma)},oBar, "Confirmar",,,)
oBtCan  := TBtnBmp2():New(02,62,70,150,"CANCEL",,,,{|| Eval(bCancel)},oBar, "Cancelar",,,)

oBar:bRClicked := {|| AlwaysTrue()}

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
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
Local aCols := oBItPPed:aCols
Local aHeader  := oBItPPed:aHeader
Local nPosFLAG := aScan(aHeader,{|x| AllTrim(x[2]) == "OK"})
Local nPC2NUM  := gdFieldPos("C2_NUM",aHeader)
Local nPC2ITEM := gdFieldPos("C2_ITEM",aHeader)
Local nPC2SEQ  := gdFieldPos("C2_SEQUEN",aHeader)
Local nPProduto:= gdFieldPos("C2_PRODUTO",aHeader)
Local i
Private nQtdErro := 0
Private nQtdEncer:= 0

ProcRegua(Len(aCols))

For i := 1 to Len(aCols)
	
	if aCols[i][nPosFlag] == "LBOK"
		
		incProc("Processando " + cValToChar(i) + " de " + cValToChar(Len(aCols)) + " !")
		
		//Variaveis de controle para identificar se a OP foi encerrada ou se deve ser excluํda
		lEncOP := .F.
		lExcOp := .F.
		
		cOp := aCols[i][nPC2Num] + aCols[i][nPC2Item] + aCols[i][nPC2Seq]
		
		cProduto := aCols[i][nPProduto]
		
		fEncerra(cOp,cProduto)
		
	Endif
	
Next i

MsgInfo("Ordens de Produ็ใo Encerradas: " + cValToChar(nQtdEncer) + " " + Chr(13)+Chr(10) + ;
"Ordens de Produ็ใo nใo Encerradas: " + cValToChar(nQtdErro) + " .")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca/Desmarca o item selecionado.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fMarkAll(oObjeto)
*********************************
Local nPosFLAG := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local i

For i := 1 to Len(oObjeto:aCols)
	If lTodos
		oObjeto:aCols[i][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oObjeto:aCols[i][nPosFLAG]:= "LBNO"
	EndIf
Next i

oObjeto:oBrowse:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca/Desmarca o item selecionado.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fMark(oObjeto)
******************************
Local nPosFLAG  := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == "OK"})
If oObjeto:oBrowse:nColPos == nPosFLAG
	If oObjeto:aCols[oObjeto:nAt][nPosFLAG] == "LBNO"
		oObjeto:aCols[oObjeto:nAt][nPosFLAG] := "LBOK"           // MARCADO
	Else
		oObjeto:aCols[oObjeto:nAt][nPosFLAG]:= "LBNO"
	EndIf
	
	oObjeto:oBrowse:Refresh()
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  16/02/17   บฑฑ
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

PutSx1(cPerg,"01","Dt.Emissao de"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a Dt.Emissao Incial"},{""},{""})
PutSx1(cPerg,"02","Dt.Emissao Ate"		,"","","mv_ch2","D",08,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a Dt.Emissao Final"},{""},{""})

RestArea(aArea)

Return



Static Function fEncerrra(cOp, cProduto,lJob)
*********************************************
Local cQuery
Local lEncOp:=.F.
Local a
Default lJob:=.F.

Private	lMsHelpAuto := .T.
Private	lMsErroAuto := .F.


If U_fZeraEmp(cOP)
	
	SC2->(dbSetOrder(1))
	SC2->(dbSeek(xFilial("SC2") + cOp))
	
	if !Empty(SC2->C2_ROTEIRO)
		cRoteiro := SC2->C2_ROTEIRO
	Else
		SB1->(dbSetorder(1))
		If SB1->(dbSeek(xFilial('SB1')+cProduto, .F.)) .And. !Empty(SB1->B1_OPERPAD)
			cRoteiro := SB1->B1_OPERPAD
		Else
			cRoteiro := StrZero(1, Len(SG2->G2_CODIGO))
		EndIf
	EndIf
	
	cQuery := " SELECT MAX(G2_OPERAC) AS ULTOPERAC FROM " + RetSqlName("SG2")
	cQuery += " WHERE "
	cQuery += " D_E_L_E_T_ <> '*' "
	cQuery += " AND G2_FILIAL = '" + xFilial("SG2") + "' "
	cQuery += " AND G2_PRODUTO = '" + SC2->C2_PRODUTO + "' "
	cQuery += " AND G2_CODIGO = '" + Iif(Empty(SC2->C2_ROTEIRO),'01',SC2->C2_ROTEIRO) + "' "
	
	if Select("QRYULTOP") <> 0
		QRYULTOP->(dbCloseArea())
	Endif
	
	TCQUERY cQuery Alias "QRYULTOP" New
	
	cUltOper := QRYULTOP->ULTOPERAC
	
	cQuery := "SELECT 'SH6',SH6.R_E_C_N_O_ AS ULTREC "
	cQuery += " FROM " + RetSqlName("SH6") + " SH6 "
	cQuery += " WHERE
	cQuery += " SH6.H6_FILIAL = '" + xFilial("SH6") + "' "
	cQuery += " AND SH6.H6_OP = '" + cOp + "' "
	cQuery += " AND SH6.H6_OPERAC = '" + cUltOper + "' "
	cQuery += " AND D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY SH6.R_E_C_N_O_ DESC "
	
	if Select("QRYSH6") <> 0
		QRYSH6->(dbCloseArea())
	Endif
	
	TCQuery cQuery Alias "QRYSH6" New
	
	if QRYSH6->(!EOF())
		SH6->(dbSetOrder(1))
		
		SH6->(dbGoTo(QRYSH6->ULTREC))
		
		aAutoCab := {}
		aAdd(aAutoCab,{"H6_FILIAL"  , xFilial("SH6")    , Nil})
		aAdd(aAutoCab,{"H6_PT"      , SH6->H6_PT        , Nil})
		aAdd(aAutoCab,{"H6_OP"      , SH6->H6_OP        , Nil})
		aAdd(aAutoCab,{"H6_PRODUTO" , SH6->H6_Produto   , Nil})
		aAdd(aAutoCab,{"H6_RECURSO" , SH6->H6_Recurso   , Nil})
		aAdd(aAutoCab,{"H6_OPERAC"  , SH6->H6_Operac    , Nil})
		aAdd(aAutoCab,{"H6_QTDPROD" , SH6->H6_QTDPROD   , Nil})
		aAdd(aAutoCab,{"H6_HORAINI" , SH6->H6_HoraIni   , Nil})
		aAdd(aAutoCab,{"H6_DATAINI" , SH6->H6_DATAINI   , Nil})
		aAdd(aAutoCab,{"H6_HORAFIN" , SH6->H6_HoraFin   , Nil})
		aAdd(aAutoCab,{"H6_DATAFIN" , SH6->H6_DataFin   , Nil})
		aAdd(aAutoCab,{"H6_TEMPO"   , SH6->H6_Tempo     , Nil})
		aAdd(aAutoCab,{"H6_OPERADO" , SH6->H6_OPERADO   , Nil})
		
		aAdd(aAutoCab,{"INDEX", SH6->(IndexOrd()), Nil})
		dbSelectArea("SH6")
		
		lMsHelpAuto := .T.
		lMsErroAuto := .F.
		
		msExecAuto({|x,y| Mata681(x,y)},aAutoCab,7)
		
		If lMsErroAuto
			If !lJob
				MostraErro()
			Endif
		Else
			nQtdEncer ++
			lEncOP := .T.
			If lJob
				SC2->(dbSetOrder(1))
				SC2->(dbSeek(xFilial("SC2") + cOp))
				Reclock("SC2",.f.)
				SC2->C2_VDDTENA:=DDATABASE
				SC2->(MSUnlock())
				Conout("OP "+cOp+" encerrada com sucesso")
			Endif
		Endif
	Endif
	
	SC2->(dbSetOrder(1))
	SC2->(dbSeek(xFilial("SC2") + cOp))
	
	if !lEncOp .and. lMsErroAuto
		//Nใo tem apontamento da ๚ltima opera็ใo, verifica se tem apontamento direto no SD3
		cQuery := "SELECT R_E_C_N_O_ AS RECSD3 "
		cQuery += " FROM " + RetSqlName("SD3")
		cQuery += " WHERE "
		cQuery += " D3_FILIAL = '" + xFilial("SD3") + "' "
		cQuery += " AND D3_OP = '" + SC2->(Padr(C2_NUM + C2_ITEM + C2_SEQUEN,TAMSX3("D3_OP")[1])) + "' "
		cQuery += " AND D3_COD = '" + SC2->C2_PRODUTO + "' "
		cQuery += " AND D3_LOCAL = '" + SC2->C2_LOCAL + "' "
		cQuery += " AND D3_CF LIKE 'PR%' "
		cQuery += " AND D3_ESTORNO = ' ' "
		cQuery += " AND D_E_L_E_T_ <> '*' "
		
		if Select("QRYSD3") <> 0
			QRYSD3->(dbCloseArea())
		Endif
		
		TCQuery cQuery Alias "QRYSD3" New
		
		if QRYSD3->(!EOF())
			
			SD3->(dbSetOrder(1))
			SD3->(dbGoTo(QRYSD3->RECSD3))
			
			aAutoCab := {}
			
			For a := 1 To SD3->(FCount())
				If AllTrim(SD3->(FieldName(a))) == "D3_FILIAL"
					aAdd(aAutoCab, {SD3->(FieldName(a)), xFilial("SD3")             , Nil})
				Else
					aAdd(aAutoCab, {SD3->(FieldName(a)), SD3->&(SD3->(FieldName(a))), Nil})
				End
			Next a
			
			lMsHelpAuto := .T.
			lMsErroAuto := .F.
			
			msExecAuto({|x,y| Mata250(x,y)},aAutoCab,7)
			
			If lMsErroAuto
				If !lJob
					MostraErro()
				Else
					Conout("Erro encerramento OP "+cOp)
				Endif
			Else
				nQtdEncer ++
				lEncOP := .T.
				If lJob
					SC2->(dbSetOrder(1))
					SC2->(dbSeek(xFilial("SC2") + cOp))
					Reclock("SC2",.f.)
					SC2->C2_VDDTENA:=DDATABASE
					SC2->(MSUnlock())
					Conout("OP "+cOp+" encerrada com sucesso")
				Endif
			Endif
		Endif
	Endif
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  02/17/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAgendamento do encerramento de OP                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD139JOB(cFil)
****************************
Local cQuery

Private nQtdErro := 0
Private nQtdEncer:= 0

Conout("*******************************************************************************************")
Conout("Iniciando agendamento para encerramento de OPs VED139 (VD139JOB) Filial:"+cFil+" Hr:"+Time())
Conout("*******************************************************************************************")
/*
SELECT C2_NUM+ C2_ITEM+ C2_SEQUEN OP, C2_QUANT, C2_QUJE , ( SELECT SUM(D3_QUANT) FROM SD3010 SD3 WHERE D3_FILIAL='01' AND D3_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND D3_CF LIKE 'RE%' AND D3_TIPO='MP'
AND D3_ESTORNO<>'S' AND SD3.D_E_L_E_T_<>'*') FROM SC2010 (NOLOCK)
WHERE
C2_FILIAL='01' AND C2_DATRF=' ' AND C2_QUJE>=C2_QUANT
AND	( 	(NOT EXISTS(SELECT D4_COD FROM SD4010 (NOLOCK) SD4, SB1010 SB1 WHERE D4_FILIAL='01' AND D4_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND SD4.D_E_L_E_T_<>'*' AND
B1_FILIAL='01' AND B1_COD=D4_COD AND B1_TIPO='MP' AND SB1.D_E_L_E_T_<>'*' ) 		)
OR
( SELECT SUM(D3_QUANT) FROM SD3010 SD3 (NOLOCK) WHERE D3_FILIAL='01' AND D3_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND D3_CF LIKE 'RE%' AND D3_TIPO='MP'
AND D3_ESTORNO<>'S' AND SD3.D_E_L_E_T_<>'*')>0)
AND C2_EMISSAO>'2016'

cQuery:=" SELECT C2_NUM+C2_ITEM+C2_SEQUEN C2_OP , C2_PRODUTO FROM "+RetSqlName("SC2")
cQuery+=" WHERE "
cQuery+=" "+RetSqlFil("SC2")
cQuery+=" 	AND C2_EMISSAO BETWEEN '2016' AND '"+DTOS(dData)+"' "
cQuery+=" 	AND C2_DATRF=' ' AND C2_QUJE>=C2_QUANT "
cQuery+=" 	AND (   (NOT EXISTS(SELECT D4_COD FROM "+RetSqlTab("SD4")+" , "+RetSqlTab("SB1")+" WHERE D4_FILIAL='"+xFilial("SD4")+"' AND D4_OP=C2_NUM+C2_ITEM+C2_SEQUEN  AND "
cQuery+=" 				B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=D4_COD AND B1_TIPO='MP' AND SB1.D_E_L_E_T_<>'*' AND SD4.D_E_L_E_T_<>'*' ) ) "
cQuery+=" 			OR ( EXISTS( SELECT D3_COD FROM "+RetSqlTab("SD3")+" WHERE D3_FILIAL='"+xFilial("SD3")+"' AND D3_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND D3_CF LIKE 'RE%' AND D3_TIPO='MP' AND D3_ESTORNO<>'S' AND SD3.D_E_L_E_T_<>'*') )"
cQuery+=" 		) "
cQuery+=" 	AND D_E_L_E_T_<>'*' "

*/


/*
SELECT C2_NUM + C2_ITEM + C2_SEQUEN C2_OP,
C2_PRODUTO
FROM   SC2010
WHERE  C2_FILIAL = '01'
AND C2_EMISSAO BETWEEN '2016' AND '20170301'
AND C2_DATRF = ' '
AND C2_QUJE >= C2_QUANT
AND ( ( NOT EXISTS(SELECT D4_COD
FROM   SD4010 SD4,
SB1010 SB1
WHERE  D4_FILIAL = '01'
AND D4_OP = C2_NUM + C2_ITEM + C2_SEQUEN
AND B1_FILIAL = '01'
AND B1_COD = D4_COD
AND B1_TIPO = 'MP'
AND SB1.D_E_L_E_T_ <> '*'
AND SD4.D_E_L_E_T_ <> '*') )

OR ( EXISTS(SELECT D3_COD
FROM   SD3010 SD3
WHERE  D3_FILIAL = '01'
AND D3_OP = C2_NUM + C2_ITEM + C2_SEQUEN
AND D3_CF LIKE 'RE%'
AND ( D3_TIPO = 'MP' OR SUBSTRING(D3_COD,1,2)='AP')
AND D3_ESTORNO <> 'S'
AND SD3.D_E_L_E_T_ <> '*')
AND

(ISNULL( (SELECT SUM(D3_QUANT)
FROM   SD3010 SD3
WHERE  D3_FILIAL = '01'
AND D3_OP = C2_NUM + C2_ITEM + C2_SEQUEN
AND D3_CF LIKE 'RE%'
AND ( D3_TIPO = 'MP' OR SUBSTRING(D3_COD,1,2)='AP')
AND D3_ESTORNO <> 'S'
AND SD3.D_E_L_E_T_ <> '*'),0)*0.9) <=

((( (ISNULL( (SELECT SUM(D4_QTDEORI)
FROM   SD4010 SD4,
SB1010 SB1
WHERE  D4_FILIAL = '01'
AND D4_OP = C2_NUM + C2_ITEM + C2_SEQUEN
AND B1_FILIAL = '01'
AND B1_COD = D4_COD
AND B1_TIPO = 'MP'
AND SB1.D_E_L_E_T_ <> '*'
AND SD4.D_E_L_E_T_ <> '*'),0))/C2_QUANT)
* ISNULL((SELECT SUM(D3_QUANT)
FROM   SD3010 SD3
WHERE  D3_FILIAL = '01'
AND D3_OP = C2_NUM + C2_ITEM + C2_SEQUEN
AND D3_CF LIKE 'PR%'
AND D3_ESTORNO <> 'S'
AND SD3.D_E_L_E_T_ <> '*'),0)) )

) )
AND D_E_L_E_T_ <> '*'
*/

cQuery:=" SELECT C2_NUM + C2_ITEM + C2_SEQUEN C2_OP,  C2_PRODUTO "
cQuery+=" FROM   "+RetSqlName("SC2")+" (NOLOCK) SC2 "
cQuery+=" WHERE  C2_FILIAL = '"+xFilial("SC2")+"' "
cQuery+="        AND C2_EMISSAO BETWEEN '2016' AND '"+DTOS(DDATABASE)+"'  "
cQuery+="               AND C2_DATRF = ' ' "
cQuery+="               AND C2_QUJE >= C2_QUANT   "
///cQuery+="               AND C2_NUM = '368391'   "
cQuery+="               AND ( ( NOT EXISTS(SELECT D4_COD "
cQuery+="                                  FROM   "+RetSqlName("SD4")+" (NOLOCK) SD4 ,"+RetSqlName("SB1")+" (NOLOCK) SB1 "
cQuery+="                          WHERE  D4_FILIAL = '"+xFilial("SD4")+"' "
cQuery+="                                 AND D4_OP = C2_NUM + C2_ITEM + C2_SEQUEN "
cQuery+="                                 AND B1_FILIAL = '"+xFilial("SB1")+"' "
cQuery+="                                 AND B1_COD = D4_COD "
cQuery+="                                 AND B1_TIPO = 'MP' AND D4_QUANT>0 "
cQuery+="                                 AND SB1.D_E_L_E_T_ <> '*' "
cQuery+="                                 AND SD4.D_E_L_E_T_ <> '*') ) "
cQuery+="              OR ( EXISTS(SELECT D3_COD "
cQuery+="                          FROM   "+RetSqlName("SD3")+" (NOLOCK) SD3 "
cQuery+="                          WHERE  D3_FILIAL = '"+xFilial("SD3")+"' "
cQuery+="                                 AND D3_OP = C2_NUM + C2_ITEM + C2_SEQUEN "
cQuery+="                                 AND D3_CF LIKE 'RE%' "
cQuery+="                                 AND ( D3_TIPO = 'MP' OR SUBSTRING(D3_COD,1,2)='AP')"
cQuery+="                                 AND D3_ESTORNO <> 'S' "
cQuery+="                                 AND SD3.D_E_L_E_T_ <> '*') "
cQuery+="                                              AND     "
cQuery+="                                       (ISNULL( (SELECT SUM(D3_QUANT) "
cQuery+="                          FROM   "+RetSqlName("SD3")+" (NOLOCK) SD3 "
cQuery+="                          WHERE  D3_FILIAL = '"+xFilial("SD3")+"' "
cQuery+="                                 AND D3_OP = C2_NUM + C2_ITEM + C2_SEQUEN "
cQuery+="                                 AND D3_CF LIKE 'RE%' "
cQuery+="                                    AND ( D3_TIPO = 'MP' OR SUBSTRING(D3_COD,1,2)='AP')"
cQuery+="                                    AND D3_ESTORNO <> 'S' "
cQuery+="                                    AND SD3.D_E_L_E_T_ <> '*'),0)*0.9) <="
cQuery+="                                       ((( (ISNULL( (SELECT SUM(D4_QTDEORI) "
cQuery+="                          FROM   "+RetSqlName("SD4")+" (NOLOCK) SD4 ,"+RetSqlName("SB1")+" (NOLOCK) SB1 "
cQuery+="                          WHERE  D4_FILIAL = '"+xFilial("SD4")+"' "
cQuery+="                                 AND D4_OP = C2_NUM + C2_ITEM + C2_SEQUEN "
cQuery+="                                 AND B1_FILIAL = '"+xFilial("SB1")+"' "
cQuery+="                                 AND B1_COD = D4_COD "
cQuery+="                                 AND B1_TIPO = 'MP' "
cQuery+="                                 AND SB1.D_E_L_E_T_ <> '*' "
cQuery+="                                 AND SD4.D_E_L_E_T_ <> '*'),0))/C2_QUANT)"
cQuery+="                                       * ISNULL((SELECT SUM(D3_QUANT) "
cQuery+="                          FROM   "+RetSqlName("SD3")+" (NOLOCK) SD3 "
cQuery+="                          WHERE  D3_FILIAL = '"+xFilial("SD3")+"' "
cQuery+="                                 AND D3_OP = C2_NUM + C2_ITEM + C2_SEQUEN "
cQuery+="                                 AND D3_CF LIKE 'PR%' "
cQuery+="                                 AND D3_ESTORNO <> 'S' "
cQuery+="                                 AND SD3.D_E_L_E_T_ <> '*'),0)) )"
cQuery+="                     ) ) "
cQuery+="                    AND D_E_L_E_T_ <> '*' "


If Select("QSC2") <> 0
	QSC2->(dbCloseArea())
Endif

TCQUERY cQuery Alias "QSC2" New

While QSC2->(!Eof())
	
	fEncerrra(QSC2->C2_OP, QSC2->C2_PRODUTO,.T.)
	
	QSC2->(DBSkip())
End

Conout("***************************************************************************")
Conout("Finalizando agendamento para encerramento de OPs VED139 (VD139JOB) "+Time())
Conout("***************************************************************************")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  03/24/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณZeramento dos empenhos                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/



User function fZeraEmp(cOP,lJob)
********************************
Local lRet:=.T.
Local aSave:=SD4->(GetArea())
Local aCab   := {}
Local aItens := {}

Private lMsErroAuto 	:= .F.
Private lMsHelpAuto    	:= .T.

Default lJob:=.T.

SD4->(DBSetOrder(2))
If SD4->(DBSeek(xFilial("SD4")+cOP))
    //Monta o cabe็alho com as informa็๕es da ordem de produ็ใo que terแ os empenhos zerados.
    //O parโmetro AUTZERAEMP identifica que serแ realizado o processo de zerar empenhos.
    aCab := {{"D4_OP",SD4->D4_OP,NIL},;
            {"AUTZERAEMP",.T.,Nil},;
            {"INDEX",2,Nil}}
 
    //Executa o MATA381 com a opera็ใo 4, e o indicador para zerar os empenhos.
    MSExecAuto({|x,y,z| mata381(x,y,z)},aCab,aItens,4)
    If lMsErroAuto
		If lJob 
			Conout("Nใo foi possํvel zeramento dos empenhos da OP "+cOp)
		Else
			MostraErro()
		Endif
		lRet:=.F.
    EndIf

Endif 

/*  Alterado para uso da rotina de empenhos m๚ltiplos

While SD4->D4_OP==Padr(cOP,TamSx3("D4_OP")[1]) .and. SD4->(!Eof()) .and. lRet
	If SD4->D4_QUANT>0
		
		aHeader:={}
		
		aAdd(aHeader,{"D4_COD"	, SD4->D4_COD 		, Nil})
		aAdd(aHeader,{"D4_OP"	, SD4->D4_OP 		, Nil})
		aAdd(aHeader,{"D4_DATA"	, SD4->D4_DATA		, Nil})
		aAdd(aHeader,{"D4_QUANT"	, SD4->D4_QUANT	, Nil})
		aAdd(aHeader,{"ZERAEMP"		, "S"			, Nil})
		aAdd(aHeader,{"D4_TRT"	, SD4->D4_TRT 		, Nil})
		
		msExecAuto({ |x,y| Mata380(x,y)}, aHeader, 4)

		
		If lMsErroAuto
			If lJob 
				Conout("Nใo foi possํvel zeramento dos empenhos da OP "+cOp)
			Else
				MostraErro()
			Endif
			lRet:=.F.
		End                         
		
	Endif
	SD4->(DBSkip())
	
End
*/

RestArea(aSave)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada via Schedulle                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VD139SCH()
************************

RPCSETENV("01","01")   

U_VD139JOB("01")

RpcClearEnv()

Return         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED139    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada via Schedulle  (LONTRAS)                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VD139SCL()
************************

RPCSETENV("01","03")   

U_VD139JOB("03")

RpcClearEnv()

Return

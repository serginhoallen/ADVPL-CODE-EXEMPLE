#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A410CONS  ºAutor  ³Microsiga           º Data ³  02/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Insere botao no pedido de venda                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function A410CONS
**********************
aButtons	:= {}
AADD(aButtons,{"EDIT",{||U_OBSPRT()},"Obs.Portal" })
AADD(aButtons,{"EDIT",{||U_VD410IMP()},"Importar CSV" })

Return(aButtons)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A410CONS  ºAutor  ³Microsiga           º Data ³  12/18/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function OBSPRT()
**********************
Local mObs:=MSMM(SC5->C5_CODOBS,80)
Local mObsPortal:=SC5->C5_OBSPORT
Local lAltera:=.F.

If Empty(mObs)
	Alert("Pedido nao possui observacoes do portal !!")
Else

	@ 0,0 TO 166,380 DIALOG oDlgVDExp TITLE  "Observacoes do Portal"
	///@ 05,05 get mVDObsEx SIZE 180,50 MEMO  WHEN .T. 
	If(mObs=="" .and. Empty(mObs))
		mObs:=mObsPortal
	EndIf
	oGetObs := TMultiGet():New(001 , 001 , bSetGet(mObs) , oDlgVDExp , 180 , 50 ,  , .T.,,,,,,,{|| lAltera  },,,,,)
///	@ 66,05 BMPBUTTON TYPE 1 ACTION fGravaOBS(mVDObsEx,lAltera)
	@ 66,05 BMPBUTTON TYPE 2 ACTION Close(oDlgVDExp)
	
	ACTIVATE DIALOG oDlgVDExp CENTER
/*

	@ 0,0 TO 166,380 DIALOG oDlg TITLE "Observacoes do Portal"
	@ 05,05 get mObs SIZE 180,50 MEMO  WHEN .T.
	@ 64,05 BMPBUTTON TYPE 1 ACTION Close(oDlg)
	ACTIVATE DIALOG oDlg CENTER
*/	
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Fabricio Cargnin    º Data ³  09/28/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa importação da tabela de preços CSV                  ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VD410IMP(nOpca)
*****************************
Local aSave:=GetArea()
Local aSSB1:=SB1->(GetArea())
Local aSDA1:=DA1->(GetArea())

MsgRun("Aguarde, importando itens do pedido...",,{|| fImporta()} )

RestArea(aSSB1)
RestArea(aSDA1)
RestArea(aSave)

Return

Static Function fImporta()
**************************
Local aRecnos:={}
Local lOK:=.T.
Local i
Local aErros:={}
Local nItem
Local lTemItem:=.F.

If Empty(M->C5_TABELA)
	Alert("Campo da tabela de preços precisa ser informado!")
	Return .F.
Endif

Aviso("Importar CSV","Ao criar a planilha coloque a primeira coluna como código do produto, a segunda coluna coloque a quantidade, a terceira coluna, que não é obrigatória, deverá ser a de código da ordem de compra do cliente. Além disso, o arquivo deve ser do tipo de extensão .CSV e não pode ser colocado cabeçalho nas colunas.",{"Ok"})

aRecnos:=fLeArqu()
aProds:={}
If len(aRecnos)>0
	
	DA1->(DBSetOrder(1))
	
	SB1->(DBSetOrder(1))
	/// Validação dos dados importados
	For i:=1 to len(aRecnos)
		If !SB1->(DBSeek(xFilial("SB1")+PADR(aRecnos[i][1],15)))
			aadd(aErros,{aRecnos[i][1], i,"Produto invalido"})
///			Alert("Verifique a linha "+Transf(i,"9999")+" do arquivo que possui um produto inválidas. Verifique o arquivo CSV!")
			lOK:=.F.
		ElseIf !DA1->(DBSeek(xFilial("DA1")+M->C5_TABELA+SB1->B1_COD))
			aadd(aErros,{aRecnos[i][1], i,"Produto não está cadastrado na tabela de preços"})
////			Alert("Verifique o produto "+aRecnos[i][1]+" pois o mesmo não consta na tabela de preços informada. Cadastre o produto na tabela para proceder com a importação!")
			lOK:=.F.
		ElseIf !IsNumeric( aRecnos[i][2] ) ////ValType(aRecnos[i][2])=="N"
			aadd(aErros,{aRecnos[i][1], i,"Valor informado no campo quantidade invalido"})
////			Alert("Verifique a linha "+Transf(i,"9999")+" do arquivo que possui um quantidades inválidas. Verifique o arquivo CSV!")
			lOK:=.F.
		ElseIf !U_VDVldQtV(aRecnos[i][1], val(STRTRAN(aRecnos[i][2],",",".")))  /// Valida qtd embalagem
			aadd(aErros,{aRecnos[i][1], i,"Quantidade inválida (Qtd. não é múltipla da quantidade embalagem do produto). Quantidade no arquivo: "+STR(val(STRTRAN(aRecnos[i][2],",",".")),2)})
///			Alert("Verifique a linha "+Transf(i,"9999")+" do arquivo que possui quantidades invalidas. Verifique o arquivo CSV!")
			lOK:=.F.
		Else
			nItem:=Ascan(aProds,aRecnos[i][1])
			If nItem<>0
				aadd(aErros,{aRecnos[i][1], i,"Produto informado mais de uma vez na tabela. Linhas "+Alltrim(Str(nItem))+" e "+Alltrim(Str(i))})
			///Alert("Verifique a linha "+Transf(i,"9999")+" do arquivo que possui produtos já informado anteriormente. Verifique o arquivo CSV!")
				lOK:=.F.
			Endif	
		Endif         
		aadd(aProds,aRecnos[i][1])
	Next i

	If !lOK
       lOK:=fListErros(aErros)
    Endif

	If lOK
		
		For i:=1 to len(aRecnos)
			If aScan(aErros,{|x| x[2] == i})==0
				
				lTemItem:=.T.
				If(Len(aRecnos[i])=3)
					fAddItem(aRecnos[i][1],val(STRTRAN(aRecnos[i][2],",",".")),aRecnos[i][3])
				ElseIf(Len(aRecnos[i])=2)
					fAddItem(aRecnos[i][1],val(STRTRAN(aRecnos[i][2],",",".")),"")
				EndIf
			Endif	
		Next i
		
		If(lTemItem)
			U_CpoRunAll(1,,,"C5_DESC1")
			SetFocus(oGetDad:oBrowse:hWnd)
			GETDREFRESH()
			oGetDad:refresh()
		Else
			Aviso("Importar CSV","Não há itens válidos para importar. Por favor, verifique.",{"Ok"})
		EndIf
		
		///		Eval(bDoRefresh)
	Endif
Else
	Alert("Falha na leitura do arquivo CSV!")
	Return .F.
	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OS010BTN  ºAutor  ³Fabricio Cargnin    º Data ³  09/28/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa importação da tabela de preços CSV                  ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fLeArqu()
*************************

Local cMascara  := "*.csv"
Local cTitulo   := "Escolha a planilha CSV"
Local nMascpad  := 0
Local cDirini   := "\"
Local lSalvar   := .T. /*.fabriF. = Salva || .T. = Abre*/
Local nOpcoes   := GETF_LOCALHARD
Local lArvore   := .F. /*.T. = apresenta o árvore do servidor || .F. = não apresenta*/
Local aLinha
Local aRecnos	:={}

targetDir := cGetFile( cMascara, cTitulo, nMascpad, cDirIni, lSalvar, nOpcoes, lArvore)

nHandle:=FT_FUSE(targetDir)  //abrir

If nHandle==-1
	Aviso("Erro de abertura","Falha na abertura do arquivo selecionado!",{"Volta"})
	Return aRecnos
Endif

FT_FGOTOP() //vai para o topo

Procregua(FT_FLASTREC())  //quantos registros para ler

While !FT_FEOF()
	IncProc()
	
	//Capturar dados
	cLinha := Upper(FT_FREADLN())  //lendo a linha
	
	aLinha := StrTokArr(cLinha,";")
	
	aadd(aRecnos,aLinha)
	
	FT_FSKIP()   //proximo registro no arquivo txt
End

FT_FUSE()  //fecha o arquivo txt

Return aRecnos


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³COL05G01  ºAutor  ³Fabricio Cargnin    º Data ³  04/04/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fAddItem(cProduto,nQuant,cOc)
************************************
Local nPProduto := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRODUTO"})
Local nPTES     := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_TES"})
Local nPQtdVen  := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_QTDVEN"})
Local nPPrcVen  := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRCVEN"})
Local nPPrcUni  := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRUNIT"})
Local nPItem    := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_ITEM"})
Local nPTotal   := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_VALOR"})
Local nPDESCRI  := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_DESCRI"})
Local nPLOCAL  	:= aScan(aHeader,{|x| AllTrim(x[2]) == "C6_LOCAL"})
Local nPUM		:= aScan(aHeader,{|x| AllTrim(x[2]) == "C6_UM"})
Local nPFCI		:= aScan(aHeader,{|x| AllTrim(x[2]) == "C6_FCICOD"})
Local nNUMPCOM	:= aScan(aHeader,{|x| AllTrim(x[2]) == "C6_NUMPCOM"})
Local cItem
Local nY
Local nPrcProdut:=0

N := Len(aCols)

cItem := aCols[Len(aCols)][nPItem]

RegtoMemory("SC6",.T.)

SB1->(DBSetOrder(1))
DA1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+cProduto))
DA1->(DBSeek(xFilial("DA1")+M->C5_TABELA+SB1->B1_COD))
//DA1->(DBSeek(XFILIAL("DA1")+M->C5_TABELA+M->C6_PRODUTO))

cProduto:=SB1->B1_COD
nPrcProdut:=U_vlrTabPv(M->C5_TABELA,SB1->B1_COD,dDatabase)

If !Empty(aCols[n][nPProduto])
	cItem:=Soma1(cItem)
	aadd(aCOLS,Array(Len(aHeader)+1))
	
	RegtoMemory("SC6",.T.)
	
	For nY	:= 1 To Len(aHeader)
		If ( AllTrim(aHeader[nY][2]) == "C6_ITEM" )
			aCols[Len(aCols)][nY] := cItem
		ElseIf ( AllTrim(aHeader[nY][2]) == "C6_PRODUTO" )
			aCols[Len(aCols)][nY] := cProduto
		ElseIf ( AllTrim(aHeader[nY][2]) == "C6_QTDVEN" )
			aCols[Len(aCols)][nY] := nQuant
		ElseIf ( AllTrim(aHeader[nY][2]) == "C6_PROJPMS" )
			aCols[Len(aCols)][nY] := " "
		ElseIf ( AllTrim(aHeader[nY][2]) == "C6_NUMPCOM" )
			aCols[Len(aCols)][nY] := cOc
		Else
			If (aHeader[nY,2] <> "C6_REC_WT") .And. (aHeader[nY,2] <> "C6_ALI_WT").And. (aHeader[nY,2] <> "C6_PROJPMS")
				aCols[Len(aCols)][nY] := CriaVar(aHeader[nY][2])
			EndIf
		EndIf
	Next nY
	
	N := Len(aCols)
	
	aCOLS[N][Len(aHeader)+1] := .F.
	
Endif

M->C6_PRODUTO:=cProduto
aCols[N][nPProduto]     := cProduto
aCols[N][nPDESCRI]     	:= SUBS(SB1->B1_DESC,1,30)
aCols[N][nPLOCAL]     	:= SB1->B1_LOCPAD
aCols[N][nPUM]     		:= SB1->B1_UM

//aCols[N][nPPrcVen] 		:= DA1->DA1_PRCVEN
//aCols[N][nPPrcUni] 		:= DA1->DA1_PRCVEN
aCols[N][nPPrcVen] 		:= nPrcProdut
aCols[N][nPPrcUni] 		:= nPrcProdut

aCols[N][nNUMPCOM] 		:= cOc

aCols[N][nPFCI]:= Upper( XFciGetOrigem( SB1->B1_COD , M->C5_EMISSAO )[2] )

A410Produto(cProduto,.F.)
///	A410Produto()
A410MultT("M->C6_PRODUTO",cProduto)
///	A410MultT()

U_CpoRunAll(2,N,,"C6_PRODUTO")

If ExistTrigger("C6_PRODUTO")
	RunTrigger(2,N,Nil,,"C6_PRODUTO")
Endif

aCols[N][nPQtdVen]     	:= nQuant
M->C6_QTDVEN :=nQuant

A410SegUm(.T.)
A410MultT("M->C6_QTDVEN",nQuant)

If ExistTrigger("C6_QTDVEN ")
	RunTrigger(2,N,Nil,,"C6_QTDVEN")
Endif
/*
aCols[N][nPTotal]  := U01->U01_QTDVEN
M->C6_VALOR 		:=Round(nQyab*U01->U01_PRECO,TamSx3("C6_VALOR")[2])
*/
RunTrigger(2,N,Nil,,"C6_PRCVEN")

RunTrigger(2,N,Nil,,"C6_VALOR")

U_CpoRunAll(2,N,,"C6_PRCVEN")
U_CpoRunAll(2,N,,"C6_VALOR")


//aCOLS[N][Len(aHeader)+1] := .T.


Return


Static Function fListErros(aErros)
**********************************
Local lRet:=.F.
Local lOpca:=.F.
Local aHeaErro:={}
Local aColErro:={}
Local aAux:={}
Local i, j
Local oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Local aArea:=SX3->(GetArea())

SX3->(DbSetOrder(2))
SX3->(DbSeek("C6_PRODUTO"))  ;	Aadd(aHeaErro,{Trim("Produto") , "PRODUTO" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"SC5",""})
SX3->(DbSeek("B1_QE")) ;	Aadd(aHeaErro,{Trim("Linha") , "LINHA" , "9999" , 3 , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaErro,{Trim("Erro") , "ERRO" , "@!" , 50 , 0,".F.","","C","",""})

For i:=1 to len(aErros)
	aAux:={}
	For j:=1 to len(aErros[i])
        aadd(aAux,aErros[i][j])
	Next j              
    aadd(aAux,.F.)
    aadd(aColErro,aAux)
Next i

oMainWnd:ReadClientCoords()
oDlgQue := MsDialog():New(oMainWnd:nTop+100,oMainWnd:nLeft+50,oMainWnd:nBottom-100,oMainWnd:nRight-50,OemToAnsi("Erros de Importação"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

oPnl := TPanel():New(nil,nil,,oDlgQue,,.T.,.F.,,,1,1,,)   //// Painel total
oPnl:Align := CONTROL_ALIGN_ALLCLIENT

oPnlTop := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,1,1,,) //// Painel Topo
oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT

oPnlBot := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,30,30,,) /// Painel inferior
oPnlBot:Align := CONTROL_ALIGN_BOTTOM

@ 001,001 To (oPnlTop:nClientHeight/2)-015 ,(oPnlTop:nClientWidth/2)-001  Label oemtoansi("Erros de Importação") Of oPnlTop Pixel

MBQue := MsNewGetDados():New(010, 010, (oPnlTop:nClientHeight/2)-020, (oPnlTop:nClientWidth/2)-005,  ,"AllwaysTrue","AllwaysTrue" , , , , , , , , oPnlTop  ,aHeaErro,aColErro)

oBotQCan	:= TButton():New(005,005,"&Cancelar",oPnlBot,{|| lRet:=.F.,oDlgQue:End()},50,10,,oFont08,,.T.)
oBotQOK	:= TButton():New(005,060,"&Importar Válidas",oPnlBot,{|| lRet:=.T.,oDlgQue:End() },70,10,,oFont08,,.T.)
             
Activate Dialog oDlgQue Centered

RestArea(aArea)

Return lRet







#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED359      บAutor  Willian Wamser    บ Data ณ  27/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de manuten็ใo de perda de OP's.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED359()
	********************
	Local aHdrItem:={}

	Private oDlg
	Private oMarkItem
    Private aColsItem:={}
    Private lReadOnly:=.T.

    Private cIptOp:=Space(11)
    Private cIptCodPro:=Space(15)
    Private cIptDesPro:=Space(100)
    Private cIptTipPro:=Space(2)
    Private cIptQtdeOp:=Space(15)
    Private cIptQtdPer:=Space(15)
    Private lChkZrEmp:=.F.

    aadd(aColsItem,{"LBNO",,,,,,,,.F.})

	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Manuten็ใo de perda de OP's"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,30,,)
	oPnlCab:Align := CONTROL_ALIGN_TOP

	oPnlCorpo := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,500,,)
	oPnlCorpo:Align:= CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

    aHdrItem := fHeader()

    //oPnlCab

        oIptOp:= TGet():New(05,05,bSetGet(cIptOp),oPnlCab,50,14,,,,,,,,.T.,,,{||.T.},,,{|| MsgRun("Aguarde, obtendo os componentes da OP...",,{||fcgnOp()})},.F.,,,,,,,,,,'OP',1)
        oIptCodPro:= TGet():New(05,57,bSetGet(cIptCodPro),oPnlCab,60,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'C๓d. Produto',1)
        oIptDesPro:= TGet():New(05,119,bSetGet(cIptDesPro),oPnlCab,240,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Desc. Produto',1)
        oIptTipPro:= TGet():New(05,361,bSetGet(cIptTipPro),oPnlCab,30,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Tipo Produto',1)
        oIptQtdeOp:= TGet():New(05,393,bSetGet(cIptQtdeOp),oPnlCab,60,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Qtde. OP',1)
        oIptQtdPer:= TGet():New(05,455,bSetGet(cIptQtdPer),oPnlCab,60,14,,,,,,,,.T.,,,{||.T.},,,{|| MsgRun("Aguarde, atualizando os componentes da OP...",,{||fcgQtdPer()})},.F.,,,,,,,,,,'Qtde. Perdida',1)

	//oPnlCorpo

	    //Grade itens
	    
        oMarkItem :=MsNewGetDados():New(100,100,100,100,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,{'QTDCALC'},,,,,,oPnlCorpo,aHdrItem,aColsItem)
        oMarkItem:oBrowse:blDblClick := {|| fDbClkItem()}
        oMarkItem:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
    
	//oPnlRodape
        oBotAtuali:= TButton():New(01,05,"&Atualizar Grade"     ,oPnlRodape,{||fbtnAtuali()},55,16,,,,.T.)
        oBotMarDes:= TButton():New(01,63,"&Marca/Desmarca"      ,oPnlRodape,{||fbtnMarDes()},55,16,,,,.T.)
        oBotPesq  := TButton():New(01,120,"&Pesq. Componente"	,oPnlRodape,{|| fPesqProj()},55,16,,,,.T.)
        //oBotAltQtd:= TButton():New(01,177,"&Alt. Qtde"	    ,oPnlRodape,{||fBtnAltQtd()},55,16,,,,.T.)
        oBotGravar:= TButton():New(01,/*234*/177,"&Gravar"	    ,oPnlRodape,{||fBtnGravar()},55,16,,,,.T.)

        oChkZrEmp:= TCheckBox():New(06,/*291*/234,"Enc. Baixa do material",bSetGet(lChkZrEmp),oPnlRodape,70,10,,,,,,,,.T.,,,)

	Activate msDialog oDlg Centered 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  ณWillian Wamser    บ Data ณ  21/10/20      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     Fun็ใo referente ao evento OnChange do componente oIptQtdPer.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fcgQtdPer()
    
    Local cOp:=cIptOp

    fgetDadSQL(cOp)
    oMarkItem:oBrowse:Refresh()
    oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  ณWillian Wamser    บ Data ณ  20/10/20      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     Fun็ใo referente ao evento OnClick do componente oBotAltQtd. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fBtnAltQtd()

    Local cOp:=cIptOp
    Local aProdutos:={}
    Local lErro:=.F.
    
    aProdutos:=fgetLines()

     If(Len(aProdutos)<1)
            Aviso("Alt. Qtde - Gravar","Por favor, selecione pelo menos um componente na grade para pode alterar a quantidade.",{"Ok"})
        Else
                                            
            If(Aviso("Alt. Qtde - Gravar","Deseja realmente alterar a quantidade dos produtos selecionados?",{"Sim","Nใo"})=1)
                lErro:=fAlteraSG1(aProdutos)
                If(!lErro)
                    Aviso("Alt. Qtde - Gravar","Quantidade alterada com sucesso!",{"Ok"})
                    MsgRun("Aguarde, atualizando dados dos componentes da OP...",,{||fgetDadSQL(cOp)}) 
                EndIf
        
            Else
                Aviso("Alt. Qtde - Gravar","Opera็ใo abortada.",{"Ok"}) 
            Endif
                   
        EndIf

Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  ณWillian Wamser    บ Data ณ  29/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMarkItem. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fAlteraSG1(aProdutos)

	Local i:=1
	Local cqueryDel:=""
	Local nStatusDel:=0
    Local lErro:=.F.
	//Local nPosRecno:=gdFieldPos("RECNO" ,oMarkItem:aHeader)
	
	while (i<= Len(aProdutos))

            If(aProdutos[i][2]>=0)

                cqueryDel+=" UPDATE "
                cqueryDel+=" "+RetSqlName("SG1")+" "
                cqueryDel+=" SET "
                cqueryDel+="    G1_QUANT = '"+cValToChar(aProdutos[i][2])+"' "
                cqueryDel+=" WHERE "
                cqueryDel+="    R_E_C_N_O_ = '"+cValToChar(aProdutos[i][3])+"' "
                cqueryDel+="    AND "
                cqueryDel+="    D_E_L_E_T_<>'*' "
                cqueryDel+="    AND "
                cqueryDel+="    G1_FILIAL='"+xFilial("SG1")+"' "

                nStatusDel := TCSqlExec(cqueryDel)

                if (nStatusDel < 0)
                    conout("TCSQLError() " + TCSQLError())
                endif

                cqueryDel:=""
            Else
                Aviso("Alt. Qtde - Gravar","O componente "+AllTrim(aProdutos[i][1])+" esta com a quantidade negativa. Por favor, verifique.",{"Ok"}) 
                lErro:=.T.
                Return lErro
			EndIf
		i+=1

	EndDo

Return lErro*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  ณWillian Wamser    บ Data ณ  29/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMarkItem. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesqProj()
	**************************
	Local cPesquisa := Space(200)

	Local nPosPed :=gdFieldPos("COD_COMP" , oMarkItem:aHeader)
	//Local nPosCdProd :=gdFieldPos("Z15_PRODUT" , oMarkItem:aHeader)

	Local aOpc 		:= {"1 - C๓d. Componente","3 - Desc. Componente"} //colocado na desc componente o c๓digo 3 para ser usada na fun็ใo de procura "U_PsqArray"
	Local cCombo    := space(1)
	Local nPos		:=0

	oMainWnd:ReadClientCoords()

	oJanPesq:= msDialog():New(0,0,057,365,"Conte๚do",,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
	oPesquisa := TGet():New(10,85,bSetGet(cPesquisa),oJanPesq,60,14,,,,,,,,.T.,,,{||.T.})

	oBotao := TButton():New(10,150,"&Pesquisar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

	Activate msDialog oJanPesq Centered
	cTmp := AllTrim(substr(cCombo , 1 , At("-",cCombo)-1))

	If cPesquisa != " "
		If(cTmp=="1")

			nPos := aScan(oMarkItem:aCols , {|x| Upper(AllTrim(x[nPosPed])) == Upper(AllTrim(cPesquisa)) })

		ElseIf(cTmp=="3")

			nPos:=U_PsqArray(oMarkItem:aCols,VAL(cTmp),AllTrim(cPesquisa))
		
		EndIf

		If nPos<>0
			oMarkItem:oBrowse:nAt:=nPos
			//oMarkItem:oBrowse:refresh()
            //oDlg:Refresh()
		Else
			Aviso("Pesquisa","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
		Endif
	EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359  บAutor  ณWillian Wamser    บ Data ณ  23/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por validar o tipo dos componentes        ฑฑ
ฑฑบDesc.     ณselecionados.                                                ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConProdTp(aProdutos)

    Local i:=1
    Local lErro:=.F.
    Local cMensagem:=""

    While(i<=Len(aProdutos))

        DBSelectArea("SB1")
        DBSetOrder(1)

        DBSeek(xFilial("SB1")+aProdutos[i][1])

        
        If(SB1->B1_TIPO<>"MP".and.SB1->B1_TIPO<>"AP".and.SB1->B1_TIPO<>"MZ".and.SB1->B1_TIPO<>"PS".and.SB1->B1_TIPO<>"PI")
            lErro:=.T.
            cMensagem+=AllTrim(aProdutos[i][1])+", "
        EndIf

        i+=1
    EndDo
    If(lErro)
        cMensagem:=SUBSTR(cMensagem,1,Len(cMensagem)-2)
        Aviso("Gravar - Enc. Baixa do material","Por favor, verifique os componentes a seguir, eles nใo sใo dos tipos MP, AP, MZ, PS ou PI."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Componentes: "+cMensagem+".",{"Ok"})
    EndIf

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359  บAutor  ณWillian Wamser    บ Data ณ  30/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por verificar se a OP esta encerrada.     ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValOpEnc(cOp)

    Local lRetorno:=.F.

    DbSelectArea("SC2")
    DbSetOrder(1)
    DBSeek(xFilial("SC2")+cOp)
    If(!Empty(SC2->C2_DATRF).AND. DtoS(SC2->C2_DATRF)<>'')
        lRetorno:=.T.
    EndIf
    DBCloseArea("SC2")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359  บAutor  ณWillian Wamser    บ Data ณ  23/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotGravar.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnGravar()
      
    Local lRet		:=.T.
    Local cOp:=cIptOp
    Local aProdutos:={}
    Local lMsErroAuto := .F.
    Local i:=1
    //Local nSaldoSB2:=0
    //Local dDtPriApt:=CTOD(SPACE(8))
            
    Private lReqMP		:=.F.
    Private cProdOrig   :=""

    aProdutos:=fgetLines()
    
    If(Len(aProdutos)<1)
        Aviso("Gravar - Enc. Baixa do material","Por favor, selecione pelo menos um componente na grade.",{"Ok"})
        Return
    EndIf

    While (i<=Len(aProdutos))
        
        If(aProdutos[i][3]=0)
            Aviso("Gravar - Enc. Baixa do material","O componente "+aProdutos[i][1]+" esta com a quantidade calculada zerada, ele nใo pode ser movimentado. Por favor, verifique.",{"Ok"})
            Return
        EndIf
        i+=1
    EndDo

    if(lChkZrEmp /*.or. fValOpEnc(cOp)*/) //Zerar materiais selecionados?
          
            If(!fConProdTp(aProdutos))//Verifico se o tipo dos produtos ้ MP, AP, MZ, PS OU PI
                                
                If(Aviso("Gravar - Enc. Baixa do material","Deseja realmente encerrar a baixa dos componentes selecionados?",{"Sim","Nใo"})=1)
                    lMsErroAuto:=fZeraEmp(cOp,aProdutos)
                    If(!lMsErroAuto)
                        Aviso("Gravar - Enc. Baixa do material","Encerrada a baixa dos materiais selecionados.",{"Ok"})
                        MsgRun("Aguarde, atualizando dados dos componentes da OP...",,{||fgetDadSQL(cOp)}) 
                    EndIf
            
                Else
                    Aviso("Gravar - Enc. Baixa do material","Opera็ใo abortada.",{"Ok"}) 
                Endif
                
            EndIf    
           
    Else //BAIXA OU DEVOLUวรO

        lRet:=fValidaAll()

        If lRet
            If(Aviso("Gravar","Deseja realmente colocar essas unidades como perdidas para os componentes selecionados?",{"Sim","Nใo"})=1)

                    /*If(fValOpEnc(cOp))//OP encerrada?
                        
                        dDtPriApt:=fVerFirstApt(cOp)

                       // If(!fValSalPro(aProdutos,cIptQtdPer,dDtPriApt))
                          If fGravaDados(1,cOp)
                            Aviso("Gravar","Movimentos internos realizados com sucesso!",{"OK"})
                            oIptQtdPer:=Space(15)
                            MsgRun("Aguarde, atualizando dados dos componentes da OP...",,{||fgetDadSQL(cIptOp)}) 
                          Endif  
                        //EndIf
                    Else*/
                    
                        If fGravaDados(1,cOp)
                            Aviso("Gravar","Movimentos internos realizados com sucesso!",{"OK"})
                            oIptQtdPer:=Space(15)
                            MsgRun("Aguarde, atualizando dados dos componentes da OP...",,{||fgetDadSQL(cIptOp)}) 
                        Endif

                    //EndIf
                    
            Else
                Aviso("Gravar","Opera็ใo abortada.",{"Ok"}) 
            Endif
        Endif

    EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED359    บAutor  ณWillian Wamser    บ Data ณ  02/10/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo criada para validar a quantidade digitada com a      บฑฑ
ฑฑบ          ณquantidade em estoque dos produtos selecionados.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fValSalPro(aProdutos,cIptQtdPer,dDtPriApt)

    Local nSaldoSB2:=0
    Local i:=1
    Local lErro:=.F.

    While (i<=Len(aProdutos).and.lErro=.F.)

        SB1->(dbSetOrder(1))
        SB1->(dbSeek(xFilial("SB1")+aProdutos[i][1]))
    
        SB2->(DBSetOrder(1))
	    SB2->(DBSeek(xFilial('SB2')+SB1->B1_COD+SB1->B1_LOCPAD))
        
        nSaldoSB2:=SaldoSB2(,.F.,,,,,,,,dDtPriApt)
        
        If((VAL(cIptQtdPer)*aProdutos[i][2])>nSaldoSB2)
            Aviso("Gravar","Quantidade perdida para o componente "+AllTrim(aProdutos[i][1])+"  nใo pode ser maior que o saldo dele no estoque. Saldo em estoque: "+cValToChar(nSaldoSB2)+".",{"Ok"})
            lErro:=.T.
        EndIf

        i+=1
    EndDo

Return lErro*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED359    บAutor  ณWillian Wamser    บ Data ณ  02/10/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo criada para retornar primeiro apontamento da OP.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVerFirstApt(cOP)
********************************
    Local cData:=DDatabase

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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED359    บAutor  ณWillian Wamser    บ Data ณ  28/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo criada para retornar os registros selecionados da    บฑฑ
ฑฑบDesc.     ณgrade do componente oMarkItem.                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetLines()
    
    Local nPosMark:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
    Local nPosProdut:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "COD_COMP"})
    Local nPosQTD:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "QTD"})
    Local nPosQTDCAL:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "QTDCALC"})
    Local i:=1
    Local aRetorno:={}
    
    While (i<=Len(oMarkItem:aCols))
        If(oMarkItem:aCols[i][nPosMark]=='LBOK')
            AAdd(aRetorno,{oMarkItem:aCols[i][nPosProdut],oMarkItem:aCols[i][nPosQTD],oMarkItem:aCols[i][nPosQTDCAL]})
        EndIf
        i+=1
    EndDo

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED359    บAutor  ณWillian Wamser    บ Data ณ  28/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida็ใo dos dados digitados                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValidaAll()
****************************
    Local lRet		:=.T.
    Local lAPR:=.F.
    Local lTemMov:=	.f.
    Local cOP:=cIptOp
    Local aProdutos:={}
    Local j:=1

    aProdutos:=fgetLines()
   
    If(Empty(cIptQtdPer))
        Aviso("Gravar","Por favor, preencha o campo de Qtde. Perdida.",{"Ok"})
        oIptQtdPer:SetFocus()
        Return .F.
    EndIf

    If(Val(cIptQtdPer)<=0)
        Aviso("Gravar","O campo Qtde. Perdida deve ser maior que zero. Por favor, verifique.",{"Ok"})
        oIptQtdPer:SetFocus()
        Return .F.
    EndIf

    If(Len(aProdutos)<1)
        Aviso("Gravar","Por favor, selecione pelo menos um componente na grade.",{"Ok"})
        Return .F.
    EndIf
    
    While(j<=Len(aProdutos))
    
        lAPR:=fVerAPR(aProdutos[j][1])
                                          
        lTemMov:=.F.
        lProdVal:=.F.
        
        SD3->(DBSeek(xFilial("SD3")+cOP))
        
        While  SD3->(!Eof()).and.SD3->D3_OP==cOP .and. (!lProdVal .or. !lTemMov)/// Verifico as movimenta็๕es da OP
            If SD3->D3_ESTORNO<>'S'
                
                If !IsProdMod(SD3->D3_COD)
                    lTemMov:=.T.
                Endif
                
                If SD3->D3_COD==aProdutos[j][1]
                    lProdVal:=.T.
                Endif
                
                If !lProdVal .and. lApr
                    lProdVal:=fVerCompApr(aProdutos[j][1],cOP )
                Endif
            Endif
            SD3->(DBSkip())
        End
        
        /*If !lTemMov
            Alert("A OP "+cOP+" nใo possui requisi็๕es registradas")
            Return .F.
        Endif*/
        
        /*If !lProdVal
            Alert("Produto invแlido informado para OP "+cOP+". Somente ้ permitido devolver a materia prima ou o APR correspondente.")
            Return .F.
        Endif*/
                    
        j+=1
    EndDo
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED359    บAutor  ณWillian Wamser    บ Data ณ  28/09/20     บฑฑ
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
ฑฑบPrograma  ณVED359    บAutor  ณFabricio Cargnin    บ Data ณ  28/09/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para verificar se produto ้ um APR                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  ณMicrosiga           บ Data ณ  28/09/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGravaDados(nOpca,cOp)
********************************************************

    Local i
    Local aAutoCab      := {}
    Local aAutoIts      := {}
    Local aItens        := {}
    Local cTpMovSai  	:= SuperGetMV("VD_TMSAIAP",.F.,"501")
    Local cTpMovEntN  	:= SuperGetMV("VD_TMENTAP",.F.,"012")
    Local cTpMovEntV  	:= SuperGetMV("VD_TMENTA1",.F.,"009")
    Local nPercVLApr  	:= SuperGetMV("VD_APRVALP",.F.,20)
    Local cTMUsar		:=""

    Local nAprop		:=0
    Local nQuant		:=0
    Local nQuantTot     :=Val(cIptQtdPer)

    Local aEmpenhos		:={}
    Local nSaldoSB2		:=0
    Local lValSaldo		:=SuperGetMV("VD_VL138SL",.F.,.T.)

    Local lAltMov		:=SuperGetMV("VD_138ALTM",.F.,.T.)

    Local lMetodoNovo:=	.T.  /// Implementado em 24/08/2020 conforme reuniใo com Jaime, Ademir e Douglas

    Local aProdutos:={}
    Local j:=1
    Local nQtdeCalc:=0
   
    Private lMsHelpAuto := .T.
    Private lMsErroAuto := .F.

    aProdutos:=fgetLines()

    /*If(!fValOpEnc(cOp)) //OP ABERTTA
        cTMUsar:=cTpMovEntN
    Else //OP ENCERRADA
        cTMUsar:=cTpMovSai
    Endif*/

    cTMUsar:=cTpMovSai
    
    While(j<=Len(aProdutos))

        //nQtdeCalc:=(nQuantTot*aProdutos[j][2])
        nQtdeCalc:=(aProdutos[j][3])

        SB1->(dbSetOrder(1))
        SB1->(dbSeek(xFilial("SB1")+aProdutos[j][1]))

        SB2->(dbSetOrder(1))

        if !(SB2->(dbSeek(xFilial("SB2")+aProdutos[j][1]+SB1->B1_LOCPAD)))
                   CriaSB2(aProdutos[j][1],SB1->B1_LOCPAD)
        EndIF

        Begin Transaction

            aAutoIts:={}
                    
            nQuant:=nQtdeCalc-nAprop
            dDataOP:=dDatabase
            dDataEnc:=ctod(" ")
            
            SC2->(DBSetOrder(1))
            If SC2->(DBSeek(xFilial("SC2")+cOp))
                If SC2->C2_QUJE>=SC2->C2_QUANT .or. !Empty(SC2->C2_DATRF)
                    dDataOP:=fVerLastApt(cOp)
                    If !Empty(SC2->C2_DATRF)
                        dDataEnc:=SC2->C2_DATRF
                        Reclock("SC2",.F.)
                        SC2->C2_DATRF:=CTOD(SPACE(8))
                        SC2->(MSUnlock())
                    Endif
                Endif
            Endif
            
            DbSelectArea("SD3")
            
            aAdd(aAutoIts,{"D3_DOC",NextNumero("SD3",2,"D3_DOC",.T.) ,Nil})
            
            aAdd(aAutoIts, {"D3_TM"      , cTMUsar            , Nil})
            aAdd(aAutoIts, {"D3_EMISSAO" , dDataOP          , Nil})
            
            aAdd(aAutoIts, {"D3_COD"     , aProdutos[j][1]		   	, Nil})
            aAdd(aAutoIts, {"D3_UM"      , SB1->B1_UM      	, Nil})
            aAdd(aAutoIts, {"D3_QUANT"   , nQuant		   	, Nil})
            aAdd(aAutoIts, {"D3_LOCAL"   , SB1->B1_LOCPAD	, Nil})
            aAdd(aAutoIts, {"D3_OP"   	 , cOp	, Nil})
                     
            msExecAuto({|x,y| Mata240(x,y)},aAutoIts,3)
                             
            If !Empty(dDataEnc)
                SC2->(DBSetOrder(1))
                SC2->(DBSeek(xFilial("SC2")+cOp))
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
                    cQuery+="  	AND D3_OP='"+cOp+"' "
                    cQuery+="  	AND D3_COD='"+aProdutos[j][1]+"' "
                    cQuery+="  	AND D3_ESTORNO<>'S' AND D3_CF <>'RE0' AND D3_TM='999' "

                    If Select("TSD3") <> 0
                        TSD3->(dbCloseArea())
                    End
                    
                    DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSD3",.T.,.F.)
                    
                    While TSD3->(!Eof())
                        SD3->(DBGoto(TSD3->REG))

                        Reclock('SD3',.F.)
                        SD3->D3_OBS	:="ALT.VED359:"+SD3->D3_TM+"/"+SD3->D3_CF
                        SD3->D3_TM	:=cTpMovSai
                        SD3->D3_CF	:='RE0'
                        
                        SD3->(MSUnlock())

                        TSD3->(DBSkip())
                    End
                    
                Endif
            Endif

        End Transaction
        
        j+=1
    EndDo

Return !lMsErroAuto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  ณWillian Wamser     บ Data ณ  28/09/20    บฑฑ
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
    Local dData:=DDatabase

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
ฑฑบPrograma  ณVED359    บAutor  ณWillian Wamser    บ Data ณ  28/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณZera empenhos das MPs quando produto requisitado for APR    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static function fZeraEmp(cOp,aProdutos)
*********************************
    Local lRet
    Local aHeader:={}
    Local i
    Local lContinua
    Local j:=1

    Private lMsErroAuto 	:= .F.
    Private lMsHelpAuto    	:= .T.

    //For i:=1 to len(aEmpenhos)
    While(j<=Len(aProdutos))
        
        Private lMsErroAuto 	:= .F.
        Private lMsHelpAuto    	:= .T.
        
        SD4->(DBSetOrder(2))
        SD4->(DBSeek(xFilial("SD4")+cOp))
        
        While SD4->D4_OP==Padr(cOp,TamSx3("D4_OP")[1]) .and. SD4->(!Eof())
            If (SD4->D4_COD=cProdOrig.or.SD4->D4_COD==aProdutos[j][1])  .and. SD4->D4_QUANT>0   //// Baixa o empenho apenas do produto requisitado ou da MP referente ao APR baixado
                
                SB1->(DBSetOrder(1))
                If SB1->(DBSeek(xFilial("SB1")+SD4->D4_COD)).and. (SB1->B1_TIPO=="MP".or.SB1->B1_TIPO=="AP".or.SB1->B1_TIPO=="MZ".or.SB1->B1_TIPO=="PS".or.SB1->B1_TIPO=="PI")
                    
                    aHeader:={}
                    
                    aAdd(aHeader,{"D4_COD"	, SD4->D4_COD 	, Nil})
                    aAdd(aHeader,{"D4_OP"	, SD4->D4_OP 	, Nil})
                    aAdd(aHeader,{"D4_DATA"	, SD4->D4_DATA	, Nil})
                    aAdd(aHeader,{"D4_QUANT"	, SD4->D4_QUANT	, Nil})
                    aAdd(aHeader,{"ZERAEMP"		, "S"			, Nil})
                    aAdd(aHeader,{"D4_TRT"	, SD4->D4_TRT 	, Nil})
                    
                    msExecAuto({ |x,y| Mata380(x,y)}, aHeader, 4)
                    
                    If lMsErroAuto
                        DisarmTransaction()
                        MostraErro()
                    End
                                        
                Endif
            Endif
            SD4->(DBSkip())
            
        EndDo
        j+=1
    EndDo    
    //Next i

Return lMsErroAuto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359  บAutor  ณWillian Wamser    บ Data ณ  23/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotAtuali.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAtuali()
    
    MsgRun("Aguarde, atualizando dados da OP "+cIptOp+"..",,{||fgetDadSQL(cIptOp)})
    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359  บAutor  ณWillian Wamser    บ Data ณ  23/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnMarDes()

	Local i:=1
	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkItem:aCols)

		If(oMarkItem:aCols[i][nPosFLAG]="LBOK")
			oMarkItem:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkItem:aCols[i][nPosFLAG]="LBNO")
			oMarkItem:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1			
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnChange do componente      บฑฑ
ฑฑบDesc.     ณ oIptOp.                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fcgnOp()
    
    Local lRetorno:=.F.
    Local cOp:=cIptOp

    If(!fOpExiste(cOp))
        
        Aviso("Manuten็ใo de perda de OP's","A OP "+cOp+" nใo existe no sistema, por favor, verifique.",{"Ok"})
        fLimpaTela()
                
        Return
    Else
        lRetorno:=Iif(fValOpEnc(cOp),(Aviso("Manuten็ใo de perda de OP's","A OP "+AllTrim(cOp)+" esta encerrada. Deseja continuar?",{"Sim","Nใo"})=1),.T.)
        If(lRetorno)
            If(fValOpVig(cOp))
                Aviso("Manuten็ใo de perda de OP's","A data de encerramento da OP "+cOp+" ้ anterior ao fechamento de estoques.Por favor, verifique a OP informada.",{"Ok"})
                fLimpaTela()
            Else
            
                    fgetDadoOp(cOp)
                    fgetDadSQL(cOp)
                    oMarkItem:oBrowse:Refresh()
                    oDlg:Refresh()
            
            EndIf
        Else
            Aviso("Manuten็ใo de perda de OP's","Opera็ใo abortada.",{"Ok"})
            fLimpaTela()
        EndIf

    EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  Willian Wamser    บ Data ณ  02/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo valida se a OP tem componente PI ou PS para mostrar.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValItemOp(cOp)

	Local cQuery:=""
	Local lRetorno:=.F.
	    
    cQuery+=" SELECT "
    cQuery+="   COD_COMP, "
    cQuery+="   DESC_COMP, "
    cQuery+="   TIPO_COMP, "
    cQuery+="   QTD, "
    cQuery+="   COALESCE ((D4_QUANT), 0) D4_QUANT, "
    cQuery+="   COALESCE ((D4_QTDEORI), 0) D4_QTDEORI "
    cQuery+=" FROM V_BI_PI2 "
    cQuery+="   INNER JOIN SC2010 C2 ON "
    cQuery+="       C2_PRODUTO = CODIGO "
    cQuery+="   LEFT OUTER JOIN SD4010 D4 ON "
    cQuery+="       D4_OP = C2_NUM + C2_ITEM + C2_SEQUEN "
    cQuery+="       AND COD_COMP = D4_COD "
    cQuery+="   INNER JOIN SB1010 B1 ON "
    cQuery+="       B1_COD = D4_COD "
    cQuery+="       AND B1_FILIAL='"+xFilial("SB1")+"' "
    cQuery+=" WHERE  "
    cQuery+="   C2.D_E_L_E_T_ <>'*' "
    cQuery+="   AND C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery+="   AND C2_NUM + C2_ITEM + C2_SEQUEN = '"+cOp+"' "
    cQuery+="   AND B1.B1_TIPO IN ('PI','PS') "
    //cQuery+="   AND B1.B1_TIPO IN ('XE','AP','MO') "
    cQuery+="   AND B1.D_E_L_E_T_ <>'*' "
    cQuery+="   AND D4.D_E_L_E_T_<>'*' "
    cQuery+=" ORDER BY "
    cQuery+="   COD_COMP "

	If Select("QRYSQLVAL") <> 0
		QRYSQLVAL->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSQLVAL"
        
    IF(QRYSQLVAL->(!Eof()))
      lRetorno:=.T.
    EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  Willian Wamser    บ Data ณ  30/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo valida op esta dentro do periodo de bloqueio dos    บฑฑ
ฑฑบDesc.     ณ Parโmetros MV_ULMES e MV_DBLQMOV.                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValOpVig(cOp)
      
    Local lRetorno:=.F.

    DbSelectArea("SC2")
    DbSetOrder(1)
    DBSeek(xFilial("SC2")+cOp)

    If(!Empty(SC2->C2_DATRF))
        If((SC2->C2_DATRF<=GetMV("MV_ULMES")).or.(SC2->C2_DATRF<=GetMV("MV_DBLQMOV")))
            lRetorno:=.T.
        EndIf
    EndIf
    DBCloseArea("SC2")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que alimenta os dados da OP na tela.       		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadoOp(cOp)

    Local cQuery:=""
        
    cQuery+=" SELECT "
    cQuery+=" 	C2_PRODUTO, "
    cQuery+=" 	B1_DESC, "
    cQuery+=" 	C2_QUANT, "
    cQuery+=" 	B1_TIPO "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("SC2")+" SC2 "
    cQuery+="  INNER JOIN "+RetSqlName("SB1")+" SB1 ON "
    cQuery+=" 	SB1.B1_COD=SC2.C2_PRODUTO AND B1_FILIAL='"+xFilial("SB1")+"' "
    cQuery+=" WHERE "
    cQuery+="  C2_NUM+C2_ITEM+C2_SEQUEN='"+cOp+"' "
    cQuery+="  AND "
    cQuery+="  C2_FILIAL='"+xFilial("SC2")+"' "
    cQuery+="  AND "
    cQuery+="  SC2.D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  SB1.D_E_L_E_T_<>'*' "

    If Select("QRYSC2") <> 0
		QRYSC2->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC2"

	If(QRYSC2->(!Eof()))
    
        cIptCodPro:=QRYSC2->C2_PRODUTO
        cIptDesPro:=QRYSC2->B1_DESC
        cIptQtdeOp:=QRYSC2->C2_QUANT
        cIptTipPro:=QRYSC2->B1_TIPO
    
    EndIf
    
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que verifica se a OP existe na base.       		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOpExiste(cOp)
    Local lRetorno:=.F.

    DBSelectArea("SC2")
    DbSetOrder(1)
    lRetorno:=DBSeek(xFilial("SC2")+cOp)

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkItem.                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkItem()
	fMrkItem()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359    บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a marca็ใo dos itens do componente oMarkItem.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMrkItem()

	Local nPosFLAG:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
    Local nPosQtdCal:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "QTDCALC"})
    
    If(oMarkItem:oBrowse:nColPos<>nPosQtdCal)
        If oMarkItem:aCols[oMarkItem:nAt][nPosFLAG] == "LBNO"
            oMarkItem:aCols[oMarkItem:nAt][nPosFLAG]:= "LBOK" // MARCADO
        Else
            oMarkItem:aCols[oMarkItem:nAt][nPosFLAG]:= "LBNO"
        EndIf
    Else
        oMarkItem:EditCell(nPosQtdCal)
    EndIf

    oMarkItem:oBrowse:Refresh()
    oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED359     บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMark                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader(nOpcao)
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))
		
		Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})
            
        Aadd(aHdr,{"C๓d. Componente","COD_COMP", "" , 15 , 0,"",.F.,"","C","","" ,"","","",""})

        Aadd(aHdr,{"Desc. Componente","DESC_COMP", "" , 100 , 0,"",.F.,"","C","","" ,"","","",""})

        Aadd(aHdr,{"Tipo Componente","TIPO_COMP", "" , 2 , 0,"",.F.,"","C","","" ,"","","",""})

        Aadd(aHdr,{"Qtde.","QTD", "@E 99999.999999" , 12 , 0,"",.F.,"","N","","" ,"","","",""})

        Aadd(aHdr,{"Qtde. Calc.","QTDCALC", "@E 99999.999999" , 12 , 0,"",.F.,"N","","","" ,"","","",""})

		SX3->(dbSeek("D4_QUANT"))
		Aadd(aHdr,{"Sal. Empenho" , SX3->X3_CAMPO , SX3->X3_PICTURE , 100  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("D4_QTDEORI"))
		Aadd(aHdr,{"Qtde. Empenho" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	    
        //Aadd(aHdr,{"Registro","RECNO", "" , 6 , 0,"",.F.,"","N","","" ,"","","",""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359      บAutor  Willian Wamser    บ Data ณ  23/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados da consulta SQL para บฑฑ
ฑฑบDesc.     ณ alimentar o componente oMarkItem.    					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadSQL(cOp)

	Local cQuery:=""
	Local aItens:={}
    Local nQtdeCalc:=0
    Local nQtdePerd:=cIptQtdPer
	    
    cQuery+=" SELECT "
    cQuery+="   COD_COMP, "
    cQuery+="   DESC_COMP, "
    cQuery+="   TIPO_COMP, "
    cQuery+="   QTD, "
    cQuery+="   COALESCE ((D4_QUANT), 0) D4_QUANT, "
    cQuery+="   COALESCE ((D4_QTDEORI), 0) D4_QTDEORI "
    //cQuery+="   RECNO "
    cQuery+=" FROM V_BI_PI2 "
    cQuery+="   INNER JOIN SC2010 C2 ON "
    cQuery+="       C2_PRODUTO = CODIGO "
    cQuery+="   LEFT OUTER JOIN SD4010 D4 ON "
    cQuery+="       D4_OP = C2_NUM + C2_ITEM + C2_SEQUEN "
    cQuery+="       AND COD_COMP = D4_COD "
    cQuery+="   INNER JOIN SB1010 B1 ON "
    cQuery+="       B1_COD = D4_COD "
    cQuery+="       AND B1_FILIAL='"+xFilial("SB1")+"' "
    cQuery+=" WHERE  "
    cQuery+="   C2.D_E_L_E_T_ <>'*' "
    cQuery+="   AND C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery+="   AND C2_NUM + C2_ITEM + C2_SEQUEN = '"+cOp+"' "
    cQuery+="   AND B1.B1_TIPO IN ('PI','PS') "
    //cQuery+="   AND B1.B1_TIPO IN ('XE','AP','MO') "
    cQuery+="   AND B1.D_E_L_E_T_ <>'*' "
    cQuery+="   AND D4.D_E_L_E_T_<>'*' "
    cQuery+=" ORDER BY "
    cQuery+="   COD_COMP "

	If Select("QRYSQL") <> 0
		QRYSQL->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSQL"
        
    IF(QRYSQL->(!Eof()))
        While QRYSQL->(!Eof())

            If(empty(Val(cIptQtdPer)))
                nQtdePerd:=0
            Else
                nQtdePerd:=Val(cIptQtdPer)
            EndIf
            
            nQtdeCalc:=(QRYSQL->QTD*nQtdePerd)
            
            aadd(aItens,{"LBNO",QRYSQL->COD_COMP,QRYSQL->DESC_COMP,QRYSQL->TIPO_COMP,QRYSQL->QTD,nQtdeCalc,QRYSQL->D4_QUANT,QRYSQL->D4_QTDEORI,.F.})

            QRYSQL->(Dbskip())

        EndDo
    Else
        Aviso("Manuten็ใo de perda de OP's","A OP "+cOp+" nใo tem componentes com o tipo PI e PS. Por favor, verifique.",{"Ok"}) 
        fLimpaTela()
        aadd(aItens,{"LBNO",,,,,,,,.F.})
    EndIf
	    
    oMarkItem:aCols:=aItens
	oMarkItem:oBrowse:Refresh()
    oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED359      บAutor  Willian Wamser    บ Data ณ  02/10/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Limpa os campos e grade da tela.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fLimpaTela()

    Local aItens:={}

    cIptOp:=Space(11)
    cIptCodPro:=Space(15)
    cIptDesPro:=Space(100)
    cIptTipPro:=Space(2)
    cIptQtdeOp:=Space(15)
    cIptQtdPer:=Space(15)
    
    aadd(aItens,{"LBNO",,,,,,,.F.})
    
    oMarkItem:aCols:=aItens
	oMarkItem:oBrowse:Refresh()
    oDlg:Refresh()

Return
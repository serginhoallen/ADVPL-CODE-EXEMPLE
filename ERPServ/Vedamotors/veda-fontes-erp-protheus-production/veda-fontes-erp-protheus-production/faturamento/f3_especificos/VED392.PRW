#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED392      บAutor  Willian Wamser    บ Data ณ  12/02/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para inserir dados na tabela Z35010.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
	nOpc
		1=Pesquisa
		2=Visualiza็ใo
		3=Inclusใo
		4=Altera็ใo
		5=Exclusใo
		6=Altera็ใo sem a permissใo para incluir novas linhas. ษ vแlido apenas para os objetos GetDados e GetDb.
		7=Copia de Pedido (Personalizado)
*/

User Function VED392 (cAlias,nRecno,nOpc)
	********************
	Local aCols:={}
	Local aHeader   	:= {}
	Local cNomeCab:=""

	Private lReadOnly:=.F.
	Private nOpcao:=nOpc
	Private nRecnoZ03:=nRecno

	Private cIptCdPro:=Space(15)
	Private cIptDesc:=Space(100)
	Private cIptCC:=Space(5)

	Private oDlg
	Private oMark

	dbSelectArea("Z03")
	dbSelectArea("Z35")

	If (nOpcao=2)
		cNomeCab:="Visualiza็ใo - Modelos por Produto"
	ElseIf (nOpcao=3)
		cNomeCab:="Inclusใo - Modelos por Produto"
		Aviso("Inclusใo - Modelos por Produto","Opera็ใo nใo habilitada.",{"Ok"})
        Return
	ElseIf (nOpcao=4)
		cNomeCab:="Altera็ใo - Modelos por Produto"
	EndIf

	If (nOpcao=2 .or.(nOpcao=5))
		lReadOnly:=.T.
	EndIf


	oDlg := MsDialog():New(1,1,400,600,OemToAnsi(cNomeCab),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlGrade := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
	oPnlGrade:Align := CONTROL_ALIGN_ALLCLIENT

	oScroll := TScrollArea():New( oPnlTot,01, 01,50,1000 )
	oScroll:Align := CONTROL_ALIGN_TOP

	oPnlCab := TPanel():New(nil,nil,,/*oPnlTot*/,,.T.,.F.,,,1000,50,,)
	//oPnlCab:Align := CONTROL_ALIGN_TOP
	oScroll:SetFrame( oPnlCab ) //COLOCA SCROLL

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos - 1 linha
				
		oIptCdMod:= TGet():New(05,05,bSetGet(cIptCdPro),oPnlCab,60,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'C๓d. Produto',1)
	    oIptDscMod:= TGet():New(05,67,bSetGet(cIptDesc),oPnlCab,400,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Desc. Produto',1)
        
	If(nOpcao=2 .or. nOpcao=4 .or. nOpcao=5)
		fgetDados(nRecno)
	EndIf

	//Grade Principal
		aHeader := fHeader()
	If ((nOpcao=4).or.lReadOnly.or.(nOpcao=2))
			aCols:=fgetDadZ35(cIptCdPro)
	EndIf
		
	If(lReadOnly)
			oMark :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,,,1000,,,,oPnlGrade,aHeader,aCols)
	Else
			oMark :=MsNewGetDados():New(100,100,100,100,GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue","AllwaysTrue",,{'Z35_MODELO'/*,'Z35_CODOEM'*/,'Z35_ANOINI','Z35_ANOFIM'/*'Z35_SUCASI',*//*'Z35_SEGMEN'*/},,1000,,,,oPnlGrade,aHeader,aCols)
	EndIf
		
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		
		oBotPesq  := TButton():New(001,02,"&Pesquisar"	,oPnlRodape,{|| MsgRun("Aguarde, pesquisando ...",,{||fPesquisar()} )}	,55,16,,,,.T.)

		Activate msDialog oDlg Centered On Init fRefresh()

Return

Static function fRefresh()

	Local bOk			:= {|| fValGravar() }
	Local bCancel   	:= {|| fBtnCancel() }
	Local aButtons		:= {}

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMark:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED392     บAutor  Willian Wamser    บ Data ณ  22/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evendo do botใo Cancelar			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnCancel()

	If(nOpcao<>7)
		oDlg:End()
	Else

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392    บAutor  ณWillian Wamser    บ Data ณ  15/02/2021    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMark. 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesquisar()
	**************************
	Local cPesquisa := Space(200)

	Local nPosProdut :=gdFieldPos("Z35_MODELO" , oMark:aHeader)
	//Local nPosCdProd :=gdFieldPos("Z15_PRODUT" , oMark:aHeader)

	Local aOpc 		:= {"1 - C๓d. Modelo","2 - Desc. Modelo","3 - Cilindrada","4 - C๓d. Fabricante","5 - Desc. Fabricante","6 - Ano Inicial","7 - Ano Final","8 - C๓d. OEM","9 - C๓d. Segmento","10 - Desc. Segmento","11 - C๓d. Sub. Cat. Site","12 - Desc. Sub. Cat. Site"}
	Local cCombo    := space(1)
	Local nPos		:=0

	oMainWnd:ReadClientCoords()

	oJanPesq:= msDialog():New(0,0,057,365,"Pesquisa - Modelos por produto",,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
	oPesquisa := TGet():New(10,85,bSetGet(cPesquisa),oJanPesq,60,14,,,,,,,,.T.,,,{||.T.})

	oBotao := TButton():New(10,150,"&Pesquisar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

	Activate msDialog oJanPesq Centered
	cTmp := AllTrim(substr(cCombo , 1 , At("-",cCombo)-1))

	If cPesquisa != " "
		If(cTmp=="1".or.cTmp=="3".or.cTmp=="4".or.cTmp=="9".or.cTmp=="11")
			nPos := aScan(oMark:aCols , {|x| Upper(AllTrim(x[nPosProdut])) == Upper(AllTrim(cPesquisa)) })
		ElseIf(cTmp=="2".or.cTmp=="5".or.cTmp=="10".or.cTmp=="12".or.cTmp=="8".or.cTmp=="6".or.cTmp=="7")
			nPos:=U_PsqArray(oMark:aCols,VAL(cTmp),AllTrim(cPesquisa))
		EndIf

		If nPos<>0
			oMark:oBrowse:nAt:=nPos
			oMark:oBrowse:refresh()
		Else
			Aviso("Pesquisa - Modelos por produto","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
		Endif
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED392     บAutor  Willian Wamser    บ Data ณ  20/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMark                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader()
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

	/*
	SX3->(dbSeek("Z35_MODELO"))
	Aadd(aHdr,{"Modelo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD392AMd()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z35_MODELO", 4,"Modelo",,,,"U_VD392AMd()")

	/*
	SX3->(dbSeek("Z03_DESCRI"))
	Aadd(aHdr,{"Desc. Modelo" , SX3->X3_CAMPO , SX3->X3_PICTURE , 50  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z03_DESCRI", 4,"Desc. Modelo")

	
	//SX3->(dbSeek("Z35_CC"))
	//Aadd(aHdr,{"Cilindrada" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"",,.F./*Obrigatorio = nao*/})
	U_SX3RETRG(aHdr, "Z35_CC", 4,"Cilindrada")

	/*
	SX3->(dbSeek("Z35_FABRIC"))
	Aadd(aHdr,{"Fabricante" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z35_FABRIC", 4,"Fabricante")

	/*
	SX3->(dbSeek("Z01_DESCRI"))
	Aadd(aHdr,{"Desc. Fabricante" , SX3->X3_CAMPO , SX3->X3_PICTURE , 25  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z01_DESCRI", 4,"Desc. Fabricante")

	/*
	SX3->(dbSeek("Z35_ANOINI"))
	Aadd(aHdr,{"Ano Inicial" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD392ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z35_ANOINI", 4,"Ano Inicial",,,,"U_VD392ALT()")

	/*
	SX3->(dbSeek("Z35_ANOFIM"))
	Aadd(aHdr,{"Ano Final" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD392ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z35_ANOFIM", 4,"Ano Final",,,,"U_VD392ALT()")

	
	//SX3->(dbSeek("Z33_CODOEM"))
	//Aadd(aHdr,{"C๓d. OEM" , SX3->X3_CAMPO , SX3->X3_PICTURE , 25  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"",,.F./*Obrigatorio = nao*/})
	U_SX3RETRG(aHdr, "Z33_CODOEM", 4,"C๓d. OEM",,,,,.F.)

	/*
	SX3->(dbSeek("Z35_SEGMEN"))
	Aadd(aHdr,{"Segmento" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD392ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z35_SEGMEN", 4,"Segmento",,,,"U_VD392ALT()")

	/*
	SX3->(dbSeek("Z32_DESCRI"))
	Aadd(aHdr,{"Desc. Segmento" , SX3->X3_CAMPO , SX3->X3_PICTURE , 25 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z32_DESCRI", 4,"Desc. Segmento")
	
	Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	Aadd(aHdr,{"Alterado","EDITADO", "" , 3 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr

User Function VD392ALT()
	
	oMark:aCols[oMark:nAt][12]:=.T.

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED392     บAutor  ณWillian Wamser    บ Data ณ  12/02/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo dos campos chaves.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD392AMd()

	Local nPosDSMode:=gdFieldPos("Z03_DESCRI" ,oMark:aHeader)
    Local nPosCC    :=gdFieldPos("Z35_CC" ,oMark:aHeader)
    Local nPosFabric:=gdFieldPos("Z35_FABRIC" ,oMark:aHeader)
    Local nPosDsFabr:=gdFieldPos("Z01_DESCRI" ,oMark:aHeader)
    Local nPosCodOem:=gdFieldPos("Z33_CODOEM" ,oMark:aHeader)
    Local nPosSegmen:=gdFieldPos("Z35_SEGMEN" ,oMark:aHeader)
    Local nPosDSSegm:=gdFieldPos("Z32_DESCRI" ,oMark:aHeader)

    Local cQuery:=""
    Local cModelo:=""

    cModelo:=&(READVAR())

    cQuery+=" SELECT "
    cQuery+="  Z03_DESCRI, "
    cQuery+="  Z03_SEGMEN, "
    cQuery+="  Z32_DESCRI, "
    cQuery+="  Z03_CC, "
    cQuery+="  Z03_FABRIC, "
    cQuery+="  Z01_DESCRI, "
    cQuery+="  Z03_EXPORT, "
    cQuery+="  Z33_CODOEM "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("Z03")+" Z03 "
    cQuery+="   INNER JOIN "+RetSqlName("Z01")+" Z01 ON Z01.Z01_CODIGO = Z03.Z03_FABRIC "
    cQuery+="     AND Z01.Z01_FILIAL = '"+xFilial("Z01")+"' "
    cQuery+="     AND Z01.D_E_L_E_T_ <> '*' "
    cQuery+="   INNER JOIN "+RetSqlName("Z32")+" Z32 ON Z32.Z32_CODIGO = Z03.Z03_SEGMEN "
    cQuery+="     AND Z32.Z32_FILIAL = '"+xFilial("Z32")+"' "
    cQuery+="     AND Z32.D_E_L_E_T_ <> '*' "
    cQuery+="   LEFT JOIN "+RetSqlName("Z33")+" Z33 ON Z33.Z33_PRODUT = '"+cIptCdPro+"' "
    cQuery+="     AND Z33.Z33_MODELO = Z03.Z03_CODIGO "
    cQuery+="     AND Z33.Z33_FILIAL = '"+xFilial("Z33")+"' "
    cQuery+="     AND Z33.D_E_L_E_T_ <> '*' "
    cQuery+=" WHERE "
    cQuery+="  Z03.D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  Z03_FILIAL='"+xFilial("Z03")+"' "
    cQuery+="  AND "
    cQuery+="  Z03.Z03_CODIGO='"+cModelo+"' "

    If Select("QRYZ03A") <> 0
		QRYZ03A->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ03A"

	IF (QRYZ03A->(!Eof()))
        oMark:aCols[oMark:nat][nPosDSMode]:=QRYZ03A->Z03_DESCRI
        oMark:aCols[oMark:nat][nPosCC]:=QRYZ03A->Z03_CC
        oMark:aCols[oMark:nat][nPosFabric]:=QRYZ03A->Z03_FABRIC
        oMark:aCols[oMark:nat][nPosDsFabr]:=QRYZ03A->Z01_DESCRI
        oMark:aCols[oMark:nat][nPosCodOem]:=QRYZ03A->Z33_CODOEM
        oMark:aCols[oMark:nat][nPosSegmen]:=QRYZ03A->Z03_SEGMEN
        oMark:aCols[oMark:nat][nPosDSSegm]:=QRYZ03A->Z32_DESCRI
	EndIf    
	U_VD392ALT()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo pela valida็ใo dos dados da tela antes de salvar    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGravar()

	If(nOpcao <> 2)//se ta em visualizar nใo fa็o nada e fecho a tela
		If(nOpcao <> 5)

			If (fValGrade())
				//Fun็ใo fValGrade valida e da o aviso ao usuแrio.
			Else
				If(nOpcao = 4) //Alterar
					MsgRun("Aguarde, gravando o registro..",,{||fInsAltZ35()})
					Aviso("Modelos por Produto - Edi็ใo","Dados salvos com sucesso!",{"Ok"})
					Close(oDlg)
				ElseIf(nOpcao = 7)
					Close(oDlg)
				EndIf
			EndIf
		EndIf
	Else
		Close(oDlg)
	EndIf

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo do segmento realmente existe.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 392CsSeg(cCodSegmen)

	Local lRetorno:=.F.

	DBSelectArea("Z32")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z32")+cCodSegmen)
	DBCloseArea("Z32")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo da cilindrada realmente existe.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 392CsCc(cCodCc)

	Local lRetorno:=.F.

	DBSelectArea("Z02")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z02")+cCodCc)
	DBCloseArea("Z02")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo do fabricante realmente existe.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 392CsFab(cCodFabric)

	Local lRetorno:=.F.

	DBSelectArea("Z01")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z01")+cCodFabric)
	DBCloseArea("Z01")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  12/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo de modelo realmente existe.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConModelo(cModelo)

	Local lRetorno:=.F.

	if(Len(AllTrim(cModelo))<4)
		cModelo:=cModelo+' '
	EndIf

	DBSelectArea("Z03")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z03")+cModelo)
	DBCloseArea("Z03")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  12/02/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta se c๓digo da sub Cat Site realmente existe.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConSuCaSi(cCodSuCaSi)

	Local lRetorno:=.F.

	DBSelectArea("Z34")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z34")+cCodSuCaSi)
	DBCloseArea("Z34")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar grade oMark antes de gravar บฑฑ
ฑฑบ			 ณ os dados.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGrade()

	Local i:=1
	Local lErro:=.F.

	Local nPosModelo:=gdFieldPos("Z35_MODELO" ,oMark:aHeader)
    Local nPosSucasi:=gdFieldPos("Z35_SUCASI" ,oMark:aHeader)
	Local nPosAnoini:=gdFieldPos("Z35_ANOINI" ,oMark:aHeader)
	Local nPosAnoFim:=gdFieldPos("Z35_ANOFIM" ,oMark:aHeader)
   
   	while ((i<= Len(oMark:aCols)) .and. (lErro=.F.))

		If(oMark:aCols[i][13]=.F.)
			
			If (oMark:aCols[i][nPosModelo]="" .or. Empty(oMark:aCols[i][nPosModelo]))
				lErro:=.T.
				Alert("Por favor, preencha a o modelo na linha "+cValToChar(i)+" da grade.")
			ElseIf (!fConModelo(oMark:aCols[i][nPosModelo]))
				lErro:=.T.
				Alert("Por favor, verifique o c๓digo do modelo na linha "+cValToChar(i)+" da grade, ele nใo ้ vแlido.")
			ElseIf (fValItemRp())
				lErro:=.T.
			ElseIf (oMark:aCols[i][nPosAnoini]="" .or. Empty(oMark:aCols[i][nPosAnoini]))
				lErro:=.T.
				Alert("Por favor, preencha o ano inicial na linha "+cValToChar(i)+" da grade.")
			ElseIf (AllTrim(oMark:aCols[i][nPosAnoFim])<>"" .and. AllTrim(oMark:aCols[i][nPosAnoini])<>"" .and. (Val(oMark:aCols[i][nPosAnoini])>Val(oMark:aCols[i][nPosAnoFim])) )
				lErro:=.T.
				Alert("Por favor, verifique o ano inicial na linha "+cValToChar(i)+" da grade, o mesmo nใo pode ser maior que o ano final.")
			/*ElseIf (oMark:aCols[i][nPosSucasi]="" .or. Empty(oMark:aCols[i][nPosSucasi]))
				lErro:=.T.
				Alert("Por favor, preencha a sub categoria site na linha "+cValToChar(i)+" da grade.")*/
			/*ElseIf ((oMark:aCols[i][nPosSucasi]<>"" .AND. !Empty(oMark:aCols[i][nPosSucasi])) .AND. !fConSuCaSi(oMark:aCols[i][nPosSucasi]))
				lErro:=.T.
				Alert("Por favor, verifique o c๓digo da sub categoria site na linha "+cValToChar(i)+" da grade, ele nใo ้ vแlido.")*/
			EndIf

		EndIf

		i+=1

	EndDo

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  12/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo por percorrer a grade e validar itens com mesmo     บฑฑ
ฑฑบDesc.     ณ Modelo.												      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValItemRp()

	Local i:=1
	Local iErro:=0
	Local j:=1
	Local jErro:=0
	Local lErro:=.F.
	   
	Local nPosModelo:=gdFieldPos("Z35_MODELO" ,oMark:aHeader)
	Local nPosAnoini:=gdFieldPos("Z35_ANOINI" ,oMark:aHeader)
	Local nPosAnoFim:=gdFieldPos("Z35_ANOFIM" ,oMark:aHeader)
    
	While(i<=Len(oMark:aCols).and. (lErro=.F.))
		While(j<=Len(oMark:aCols).and. (lErro=.F.))

			If(i<>j)
				If((oMark:aCols[i][13]=.F.).and.(oMark:aCols[j][13]=.F.))
					If(oMark:aCols[i][nPosModelo]==oMark:aCols[j][nPosModelo] .AND. oMark:aCols[i][nPosAnoini]==oMark:aCols[j][nPosAnoini] .AND. oMark:aCols[i][nPosAnoFim]==oMark:aCols[j][nPosAnoFim])
						lErro:=.T.
						iErro:=i
						jErro:=j
					EndIf
				EndIf
			EndIf

			j+=1
		EndDo
		j:=1
		i+=1
	EndDo
	If(lErro)
		Alert("Por favor, verifique o c๓digo do modelo nas linhas "+cValToChar(iErro)+" e "+cValToChar(jErro)+" da grade, sใo os mesmos c๓digos de modelo com o mesmo ano de fabrica็ใo.")
	EndIf
Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  03/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir/alterar os dados na Z35010. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsAltZ35()

	Local i:=1
	Local cqueryDel:=""
	Local nStatusDel:=0

	Local nPosModelo:=gdFieldPos("Z35_MODELO" ,oMark:aHeader)
    Local nPosSuCaSi:=gdFieldPos("Z35_SUCASI" ,oMark:aHeader)
	Local nPosAnoIni:=gdFieldPos("Z35_ANOINI" ,oMark:aHeader)
	Local nPosAnoFim:=gdFieldPos("Z35_ANOFIM" ,oMark:aHeader)
	Local nPosSegmen:=gdFieldPos("Z35_SEGMEN" ,oMark:aHeader)
	Local nPosFabric:=gdFieldPos("Z35_FABRIC" ,oMark:aHeader)
	Local nPosCC:=gdFieldPos("Z35_CC" ,oMark:aHeader)
	Local nPosRecno:=gdFieldPos("RECNO" ,oMark:aHeader)

	while (i<= Len(oMark:aCols))

		If(oMark:aCols[i][13]=.F.)

			If(Empty(oMark:aCols[i][nPosRecno]))

				Reclock("Z35" , .T.)

				Z35->Z35_PRODUT:=cIptCdPro
				//Z35->Z35_SUCASI:=oMark:aCols[i][nPosSuCaSi]
				Z35->Z35_ANOINI:=oMark:aCols[i][nPosAnoIni]
				Z35->Z35_ANOFIM:=oMark:aCols[i][nPosAnoFim]

				Z35->Z35_MODELO:=oMark:aCols[i][nPosModelo]
				Z35->Z35_SEGMEN:=oMark:aCols[i][nPosSegmen]
				Z35->Z35_FABRIC:=oMark:aCols[i][nPosFabric]
				Z35->Z35_CC:=oMark:aCols[i][nPosCC]
				Z35->Z35_DTHRAL:=U_DataHora()

				Z35->(MSUnlock())

			ElseIf(!Empty(oMark:aCols[i][nPosRecno]))
				
				if(oMark:aCols[i][12])
				
					cqueryDel+=" UPDATE "
					cqueryDel+=" 	"+RetSqlName("Z35")+" "
					cqueryDel+=" SET "
					cqueryDel+=" 	Z35_MODELO = '"+oMark:aCols[i][nPosModelo]+"', "
					//cqueryDel+=" 	Z35_SUCASI = '"+oMark:aCols[i][nPosSuCaSi]+"', "
					cqueryDel+=" 	Z35_SEGMEN = '"+oMark:aCols[i][nPosSegmen]+"', "
					cqueryDel+=" 	Z35_FABRIC = '"+oMark:aCols[i][nPosFabric]+"', "
					cqueryDel+=" 	Z35_CC= '"+oMark:aCols[i][nPosCC]+"', "
					cqueryDel+=" 	Z35_ANOINI='"+oMark:aCols[i][nPosAnoIni]+"', "
					cqueryDel+=" 	Z35_ANOFIM= '"+oMark:aCols[i][nPosAnoFim]+"', "
					cqueryDel+=" 	Z35_DTHRAL='"+U_DataHora()+"' "
					cqueryDel+=" WHERE "
					cqueryDel+=" 	R_E_C_N_O_ = '"+cValToChar(oMark:aCols[i][nPosRecno])+"' "
					cqueryDel+=" 	AND "
					cqueryDel+=" 	D_E_L_E_T_<>'*' "
					cqueryDel+=" 	AND "
					cqueryDel+=" 	Z35_FILIAL='"+xFilial("Z35")+"' "

					nStatusDel := TCSqlExec(cqueryDel)

					if (nStatusDel < 0)
						FWLogMsg("INFO", /*cTransactionId*/, "VED392", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
					endif

					cqueryDel:=""

				EndIf
			EndIf
		Else
			If(!Empty(oMark:aCols[i][nPosRecno]))
				//Exclui item da base
				U_392ExZ35(oMark:aCols[i][nPosRecno])
			EndIf
		EndIf

		i+=1

	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  15/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados na SB1010.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDados(nRecno)

	Local cQuery:=""

	cQuery+="   SELECT "
	cQuery+="       SB1.B1_COD, "
	cQuery+="       SB1.B1_DESC "
	cQuery+="   FROM  "
	cQuery+="       "+RetSqlName("SB1")+" SB1 "
	cQuery+="   WHERE "
	cQuery+="       SB1.B1_FILIAL='"+xFilial("SB1")+"'
	cQuery+="       AND "
	cQuery+="       SB1.D_E_L_E_T_<>'*' "
	cQuery+="       AND "
	cQuery+="       SB1.R_E_C_N_O_='"+str(nRecno)+"' "



	If Select("QRYSB1") <> 0
		QRYSB1->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSB1"

	IF (QRYSB1->(!Eof()))

		cIptCdPro:=QRYSB1->B1_COD
		cIptDesc:=QRYSB1->B1_DESC

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392      บAutor  Willian Wamser    บ Data ณ  12/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados na Z35010.		  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ35(cProduto)

	Local cQuery:=""
	Local aItens:={}

	cQuery+=" SELECT "
	cQuery+=" 	Z35.Z35_MODELO, "
	cQuery+=" 	Z03.Z03_DESCRI, "
	/*cQuery+=" 	Z35.Z35_SUCASI, "
	cQuery+=" 	Z34.Z34_NOME, "*/
	cQuery+=" 	Z35.Z35_ANOINI, "
	cQuery+=" 	Z35.Z35_ANOFIM, "
	cQuery+=" 	Z33.Z33_CODOEM, "
	cQuery+=" 	Z35.Z35_CC, "
	cQuery+=" 	Z35.Z35_FABRIC, "
	cQuery+=" 	Z01.Z01_DESCRI, "
	cQuery+=" 	Z35_SEGMEN, "
	cQuery+=" 	Z32_DESCRI, "
	cQuery+=" 	Z35.R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z35")+" Z35 "

	cQuery+=" 		INNER JOIN "+RetSqlName("Z03")+" Z03 ON "
	cQuery+=" 			Z03.Z03_CODIGO=Z35.Z35_MODELO AND Z03.D_E_L_E_T_<>'*' AND Z03.Z03_FILIAL='"+xFilial("Z03")+"' "

	cQuery+=" 		INNER JOIN "+RetSqlName("Z32")+" Z32 ON "
	cQuery+=" 			Z32.Z32_CODIGO=Z35.Z35_SEGMEN AND Z32.D_E_L_E_T_<>'*' AND Z32.Z32_FILIAL='"+xFilial("Z32")+"' "

	cQuery+=" 		INNER JOIN "+RetSqlName("Z01")+" Z01 ON "
	cQuery+=" 			Z01.Z01_CODIGO=Z35.Z35_FABRIC AND Z01.D_E_L_E_T_<>'*' AND Z01.Z01_FILIAL='"+xFilial("Z01")+"' "

	cQuery+=" 		LEFT JOIN "+RetSqlName("Z34")+" Z34 ON "
	cQuery+=" 			Z34.Z34_CODIGO=Z35.Z35_SUCASI AND Z34.D_E_L_E_T_<>'*' AND Z34.Z34_FILIAL='"+xFilial("Z34")+"' "

	cQuery+=" 		LEFT JOIN "+RetSqlName("Z33")+" Z33 ON "
	cQuery+=" 			Z33.Z33_PRODUT=Z35.Z35_PRODUT AND Z33.D_E_L_E_T_<>'*' AND Z33.Z33_FILIAL='"+xFilial("Z33")+"' AND Z33.Z33_MODELO=Z35.Z35_MODELO "

	cQuery+=" WHERE "
	cQuery+="  Z35.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z35.Z35_PRODUT='"+cProduto+"' "
	cQuery+="  AND "
	cQuery+="  Z35.Z35_FILIAL='"+xFilial("Z35")+"' "
	cQuery+="  ORDER BY RECNO "

	If Select("QRYZ35") <> 0
		QRYZ35->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ35"

	While QRYZ35->(!Eof())

		aadd(aItens,{QRYZ35->Z35_MODELO,QRYZ35->Z03_DESCRI,QRYZ35->Z35_CC,QRYZ35->Z35_FABRIC,QRYZ35->Z01_DESCRI,QRYZ35->Z35_ANOINI,QRYZ35->Z35_ANOFIM,QRYZ35->Z33_CODOEM,QRYZ35->Z35_SEGMEN,QRYZ35->Z32_DESCRI,/*QRYZ35->Z35_SUCASI,QRYZ35->Z34_NOME,*/QRYZ35->RECNO,.F.,.F.})

		QRYZ35->(Dbskip())
	End

Return aItens

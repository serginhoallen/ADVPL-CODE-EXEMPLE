#Include "protheus.ch"
#Include "barra.ch"
#Include "colors.ch"
#Include "vkey.ch"
#Include "rwmake.ch"
#Include "topconn.ch"
#Include "FWMVCDEF.CH"
#Include "TOTVS.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  09/24/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetrabalho de materiais VedaMotors                          บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED789()
********************
Local cPerg:="VED789"

Private aHeader		:= {}
Private aHeader2	:= {}
Private aCols		:= {}
Private aCols2		:= {}
Private oPnlTop
Private oPnlCenter
Private oPnlTop2
Private oPnlCenter2
Private oPnlTop3
Private oPnlCenter3
Private MBRet
Private MBEmp
Private oPnl
Private oPnl2
Private oPnl3
Private	oBotaoIni
Private	oBotaoAtu
Private	oBotaoFim
Private oBotaoRep

Private cProdOri   	:= Space(TamSx3("D3_COD")[1])
Private cOPOri   	:= Space(TamSx3("D3_OP")[1])
Private cProdDes   	:= Space(TamSx3("D3_COD")[1])
Private cCodPro		:= Space(TamSx3("D3_COD")[1])
Private cDescPro	:= Space(TamSx3("B1_DESC")[1])
Private cLocal		:= Space(TamSx3("D3_LOCAL")[1])
Private cLocDes		:= Space(TamSx3("D3_LOCAL")[1])
Private nQtdOri		:= 0
Private nQtdDes		:= 0
Private cMotivo		:= Space(TamSx3("C2_MOTIRET")[1])
Private cEndOri		:= Space(TamSx3("D0A_ENDER")[1])

Private aVD171OPS	:={}

Private oGetPro
Private oGetProD
Private oGetLoc
Private oGetLocD
Private oGetQtdO
Private oGetQtdD

Private lProduz	:=If(cFilant$"/01/09/",.F.,.T.)
Private cEndPdr := SuperGetMV("VD_ENDP789",,"QUALIDADE")
Private lPrdWMS := .F.


fAjusteSx1(cPerg)

If Pergunte(cPerg,.T.)

	oMainWnd:ReadClientCoords()

	oDlg := MsDialog():New(oMainWnd:nTop+10,oMainWnd:nLeft+5,oMainWnd:nBottom-20,oMainWnd:nRight-25,OemToAnsi("OP de Reatrabalho"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

	MontaJan()

	ACTIVATE MSDIALOG oDlg  CENTERED

Endif 

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณANJ789    บAutor  ณFabricio Cargnin    บ Data ณ  10/01/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem tela                                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MontaJan()
**************************
Local nUsado	:= 0
Local ni
Private oFont08 := TFont():New("Arial",08,08,,.F.,,,,.F.,.F.)

SX3->(DBSetOrder(2))
SX3->(DbSeek("D3_COD"))
Aadd(aHeader,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"Vazio().or.ExistCpo('SB1').and.U_BD789LOC('D')","",SX3->X3_TIPO,"",""})
Aadd(aHeader2,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"Vazio().or.ExistCpo('SB1').and.U_BD789LOC('E')","",SX3->X3_TIPO,"",""})

nUsado ++

SX3->(DbSeek("D3_QUANT"))
Aadd(aHeader,{'Qtd.Devolver' , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"Positivo()","",SX3->X3_TIPO,"",""})
Aadd(aHeader2,{'Qtd.Empenhar' , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"Positivo()","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("D3_LOCAL"))
Aadd(aHeader,{Trim("Local") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeader2,{Trim("Local") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("B1_DESC"))
Aadd(aHeader,{Trim("Descricao") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeader2,{Trim("Descricao") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

Aadd(aCols,Array(nUsado+1))
For nI := 1 To nUsado
	aCols[1][nI] := CriaVar(aHeader[nI][2])
Next
aCols[1][nUsado+1] := .F.

aCols2:=aClone(aCols)

oPnl := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)   //// Painel total
oPnl:Align := CONTROL_ALIGN_ALLCLIENT

oPnlTop := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,1,1,,) //// Painel Topo
oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT

oPnlBot := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,190,190,,) /// Painel inferior
oPnlBot:Align := CONTROL_ALIGN_BOTTOM


@ 005,015 To  30 ,115  Label oemtoansi("OP Origem") Of oPnlTop Pixel
oGetOP := TGet():New(015 , 020 , bSetGet(cOPOri) , oPnlTop , 90 , 10 , x3Picture('D3_OP') ,{|| fVOP789(cOPOri)  }  ,,,,,,.T.,,,,,,)
oGetOP:cF3 := "SC2"

@ 005,130 To  30 ,230  Label oemtoansi("Motivo Retrabalho") Of oPnlTop Pixel
oGetMotivo := TGet():New(015 , 135 , bSetGet(cMotivo) , oPnlTop , 90 , 10 , "@!" ,  ,,,,,,.T.,,,,,,)

@ 035,015 To  60 ,115  Label oemtoansi("Cod.Prod.Origem") Of oPnlTop Pixel
oGetPro := TGet():New(045 , 020 , bSetGet(cProdOri) , oPnlTop , 90 , 10 , x3Picture('D3_COD') ,{|| fVPro789(cProdOri)  }  ,,,,,,.T.,,,,,,)
oGetPro:cF3 := "SB1"

@ 035,130 To  60 ,180  Label oemtoansi("Local") Of oPnlTop Pixel
oGetLoc := TGet():New(045 , 135 ,bSetGet(cLocal),oPnlTop,40, 10 ,x3Picture('D3_LOCAL'),{|| fVLoc789(cProdOri,cLocal)},,,,,,.T.,,,,,,,,,"")

@ 035,200 To  60 ,300  Label oemtoansi("Quantidade") Of oPnlTop Pixel
oGetQtdO := TGet():New(045 , 205 , bSetGet(nQtdOri) , oPnlTop , 90 , 10 , x3Picture('D3_QUANT') ,{|| fVQtd789(cProdOri,cLocal,nQtdOri,.T.,.T.)  }  ,,,,,,.T.,,,,,,)

@ 035,325 To  60 ,425  Label oemtoansi("Endere็o Origem") Of oPnlTop Pixel
oGetPro := TGet():New(045 , 330 , bSetGet(cEndOri) , oPnlTop , 90 , 10 , x3Picture('D0A_ENDER') ,{|| fVWMS789(cProdOri,cEndOri,cLocal)  }  ,,,,,,.T.,,,{||lPrdWMS},,,)
oGetPro:cF3 := "SBE"

@ 075,015 To  105 ,115  Label oemtoansi("Cod.Prod.Destino") Of oPnlTop Pixel
oGetProD := TGet():New(085 , 020 , bSetGet(cProdDes) , oPnlTop , 90 , 10 , x3Picture('D3_COD') ,{|| fVPro789(cProdDes)  }  ,,,,,,.T.,,,,,,)
oGetProD:cF3 := "SB1"

@ 075,130 To  105 ,180  Label oemtoansi("Local") Of oPnlTop Pixel
///oGetLocD := TGet():New(085 , 135 ,bSetGet(cLocDes),oPnlTop,40, 10 ,x3Picture('D3_LOCAL'),{|| fVLoc789(cProdDes,cLocDes)},,,,,,.T.,,,,,,,,,"")
oGetLocD := TGet():New(085 , 135 ,bSetGet(cLocDes),oPnlTop,40, 10 ,x3Picture('D3_LOCAL'),,,,,,,.T.,,,,,,,,,"")

@ 075,200 To  105 ,300  Label oemtoansi("Quantidade") Of oPnlTop Pixel
oGetQtdD := TGet():New(085 , 205 , bSetGet(nQtdDes) , oPnlTop , 90 , 10 , x3Picture('D3_QUANT') ,{|| fVQtd789(cProdDes,cLocDes,nQtdDes,.F.,.F.)  }  ,,,,,,.T.,,,,,,)

/*
@ 065,001 To (oPnlTop:nClientHeight/2)-012 ,(oPnlTop:nClientWidth/2)-001  Label oemtoansi("Sobras de Materiais (Devolver)") Of oPnlTop Pixel
MBRet := MsNewGetDados():New(075, 007, (oPnlTop:nClientHeight/2)-017, (oPnlTop:nClientWidth/2)-005, GD_INSERT+GD_UPDATE+GD_DELETE ,"AllwaysTrue","AllwaysTrue" , ,{"D3_COD","D3_QUANT","D3_LOCAL"} , , , , , , oPnlTop  ,aHeader,aCols)
*/

@ 001,001 To (oPnlBot:nClientHeight/2)-005 ,(oPnlBot:nClientWidth/2)-01  Label oemtoansi("Materiais Utilizados (Empenhar)") Of oPnlBot Pixel
MBEmp := MsNewGetDados():New(010, 007, (oPnlBot:nClientHeight/2)-010, (oPnlBot:nClientWidth/2)-05, GD_INSERT+GD_UPDATE+GD_DELETE ,"AllwaysTrue","AllwaysTrue" , ,{"D3_COD","D3_QUANT","D3_LOCAL"} , , , , , , oPnlBot  ,aHeader2,aCols2)

oBotaoOK	:= TButton():New(010,330,"&Confirmar",oPnlTop,{|| fConfirma()},50,20,,oFont08,,.T.)
oBotaoCan	:= TButton():New(010,400,"&Fechar",oPnlTop,{|| oDlg:End()},50,20,,oFont08,,.T.)
////oChkProduz 	:= TCheckBox():New(010,400,"Aponta Produ็ใo",bSetGet(lProduz),oPnlTop,100,10,,,,,,,,.T.,,,)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPreenche automaticamente o armaz้m de processo onde serใo   บฑฑ
ฑฑบ          ณdevolvidos os materiais.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function BD789LOC(cGrid)
*****************************
Local lRet:=.T.

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+M->D3_COD))
aCols[n][4]:=SB1->B1_DESC

If cGrid=="D"
	aCols[n][3]:=cLocal
Else 	
	aCols[n][3]:=If(SB1->B1_APROPRI=="I",GetMV("MV_LOCPROC"),SB1->B1_LOCPAD)
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao dos campos de produto                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVPro789(cProd)
*******************************
Local lRet:=.T.

If !Empty(cProd)
	SB1->(DBSetOrder(1))
	lRet:=SB1->(DBSeek(xFilial("SB1")+cProd))
	If !lRet
		Aviso("Verifique","Produto nใo cadastrado!",{"Volta"})
	Endif
	SB5->(DBSetOrder(1))
	SB5->(DBSeek(xFilial("SB5")+cProd))
	If SB5->B5_CTRWMS == "1"
		lPrdWMS := .T.
		cEndOri := cEndPdr
		MBEmp:Refresh()
	End 
Endif



Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao dos campos de OP	                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVOP789(cOP)
*******************************
Local lRet		:=.T.
Local lNilvel1	:=.T.
Local i
Local aEstrut	:={}
Local aArea		
Private nEstru:=0

If !Empty(cOP)
	SC2->(DBSetOrder(1))
	lRet:=SC2->(DBSeek(xFilial("SC2")+cOP))
	If !lRet
		Aviso("Verifique","OP nใo cadastrada!",{"Volta"})
	Else
		
		cProdOri:=SC2->C2_PRODUTO
		cProdDes:=SC2->C2_PRODUTO
		cLocal	:=SC2->C2_LOCAL

		cLocDes	:="20"  /// Solicita็ใo Ademir  /// Alterado em 09/11/2022 
		/*SB1->(DBSetOrder(1))
		SB1->(DBSeek(xFilial("SB1")+SC2->C2_PRODUTO))
		cLocDes	:=SB1->B1_LOCPAD*/

		If fVQtd789(SC2->C2_PRODUTO,SC2->C2_LOCAL,SC2->C2_QUJE,.T.,.T.)
			nQtdOri:=SC2->C2_QUJE
			nQtdDes:=SC2->C2_QUJE
			If Aviso("Empenha Materiais","Deseja empenhar materiais da estrutura?",{"Sim","Nao"})==1    

		        aArea:=GetArea()
				aEstrut := Estrut(SC2->C2_PRODUTO,SC2->C2_QUJE,lNilvel1) /// aEstrut[i][3]=Componente   , aEstrut[i][4] Quantidade
	            RestArea(aArea)

				SB1->(DBSetOrder(1))		
				For i:=1 to len(aEstrut)
	                If aEstrut[i][4]>0
					    If !Empty(MBEmp:aCols[len(MBEmp:aCols)][1])
		                   MBEmp:AddLine(.F.,.F.)
		                Endif
						
						SB1->(DBSeek(xFilial("SB1")+aEstrut[i][3]))
		
		               	MBEmp:aCols[len(MBEmp:aCols)][1]:=aEstrut[i][3]
		               	MBEmp:aCols[len(MBEmp:aCols)][2]:=aEstrut[i][4]
		               	MBEmp:aCols[len(MBEmp:aCols)][3]:=SB1->B1_LOCPAD
		               	MBEmp:aCols[len(MBEmp:aCols)][4]:=SB1->B1_DESC
		               	MBEmp:aCols[len(MBEmp:aCols)][5]:=.F.
	                Endif
				Next i
			    
			Endif
		Endif

		If len(aEstrut)>0    
           MBEmp:AddLine(.F.,.F.)
		Endif
		
		oGetPro:Refresh()
		oGetProD:Refresh()
		oGetLoc:Refresh()
		oGetLocD:Refresh()
		oGetQtdO:Refresh()
		oGetQtdD:Refresh()
		MBEmp:oBrowse:Refresh()
		
	Endif
Endif


Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao dos campos de local                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVLoc789(cProd,cLoc,lOri)
*****************************************
Local lRet		:=.T.


If !Empty(cLoc)
	SB2->(DBSetOrder(1))
	lRet:=SB2->(DBSeek(xFilial("SB2")+cProd+cLoc))
	If !lRet
		Aviso("Verifique","Local invแlido para este produto!",{"Volta"})
	Endif
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao dos campos de quantidade x saldo em estoque       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fVQtd789(cProd, cLoc, nQuant,lValidEst,lOri)
************************************************************
Local lRet:=.T.

If nQuant<0
	lRet:=.F.
	Aviso("Verifique","Quantidade invalida!",{"Volta"})
ElseIf nQuant>0
	If lValidEst.or.lOri
		SB2->(DBSetOrder(1))
		If SB2->(DBSeek(xFilial("SB2")+cProd+cLoc))
			If SB2->(B2_QATU-B2_QACLASS-B2_RESERVA)<nQuant
				lRet:=.F.
				Aviso("Verifique","Quantidade insuficiente no estoque para este movimento!",{"Volta"})
			Endif
		Else
			lRet:=.F.
			Aviso("Verifique","Local invแlido para este produto!",{"Volta"})
		Endif
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao geral da tela antes do processamento              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fConfirma()
***************************
Local lRet		:=.T.
Local nContMov	:= 0
Local i
Private _aCompDesm:={}
Private _cNumOPGer:=""

SB1->(DBSetOrder(1))
If !SB1->(DBSeek(xFilial("SB1")+cProdOri))
	Aviso("Verifique","Produto ORIGEM nใo cadastrado!",{"Volta"})
	lRet:= .F.
Endif

If(nQtdOri<>nQtdDes)
	Aviso("Qtde. Origem e Destino","A quantidade de origem e a quantidade de destino nใo podem ter valores diferentes. Por favor, verifique.",{"Ok"})
	oGetQtdO:SetFocus()
	Return
EndIf

SB2->(DBSetOrder(1))
If !SB2->(DBSeek(xFilial("SB2")+cProdOri+cLocal))
	Aviso("Verifique","Local invแlido para o produto ORIGEM!",{"Volta"})
	lRet:= .F.
Else
	If nQtdOri<=0
		Aviso("Verifique","Quantidade ORIGEM obrigat๓ria!",{"Volta"})
		lRet:= .F.
	Endif
	
	If SB2->(B2_QATU-B2_QACLASS-B2_RESERVA)<nQtdOri
		Aviso("Verifique","Quantidade ORIGEM insuficiente no estoque para este movimento!",{"Volta"})
		lRet:= .F.
	Endif
Endif

If !Empty(cProdDes)
	nContMov+=1
	If !SB1->(DBSeek(xFilial("SB1")+cProdDes))
		Aviso("Verifique","Produto DESTINO nใo cadastrado!",{"Volta"})
		lRet:= .F.
	Endif
	
	If nQtdOri<=0
		Aviso("Verifique","Quantidade DESTINO ้ obrigatoria quando informado produto destino!",{"Volta"})
		lRet:= .F.
	Endif
	
Endif
/*
For i:=1 to len(MBRet:Acols)
If !MBRet:Acols[i][Len(MBRet:aHeader)+1].and.;
(!Empty(MBRet:Acols[i][1]).or.!Empty(MBRet:Acols[i][3]).or.MBRet:Acols[i][2]>0)

nContMov+=1

If Empty(MBRet:Acols[i][1])
Aviso("Verifique","Produto de retorno nใo informado na linha "+Transf(i,"9999")+" da rela็ใo de retornos!",{"Volta"})
lRet:= .F.
Endif


If MBRet:Acols[i][1]==cProdOri.or.MBRet:Acols[i][1]==cProdDes
Aviso("Verifique","Produto de retorno nใo pode ser o mesmo Origem ou Destino. Verifique a linha "+Transf(i,"9999")+" da rela็ใo de retornos!",{"Volta"})
lRet:= .F.
Endif
Endif
Next i
*/

For i:=1 to len(MBEmp:Acols)
	If !MBEmp:Acols[i][Len(MBEmp:aHeader)+1].and.;
		(!Empty(MBEmp:Acols[i][1]).or.!Empty(MBEmp:Acols[i][3]).or.MBEmp:Acols[i][2]>0)
		
		nContMov+=1
		
		If Empty(MBEmp:Acols[i][1])
			Aviso("Verifique","Produto de empenho nใo informado na linha "+Transf(i,"9999")+" da rela็ใo de empenhos!",{"Volta"})
			lRet:= .F.
		Endif
		
		If MBEmp:Acols[i][1]==cProdOri.or.MBEmp:Acols[i][1]==cProdDes
			Aviso("Verifique","Produro de empenho nใo pode ser o mesmo Origem ou Destino. Verifique a linha "+Transf(i,"9999")+" da rela็ใo de empenhos!",{"Volta"})
			lRet:= .F.
		Endif
		
		If Empty(MBEmp:Acols[i][3])
			Aviso("Verifique","Local de empenho nใo informado na linha "+Transf(i,"9999")+" da rela็ใo de empenhos!",{"Volta"})
			lRet:= .F.
		Endif
		
		
		If !SB2->(DBSeek(xFilial("SB2")+MBEmp:Acols[i][1]+MBEmp:Acols[i][3]))
			Aviso("Verifique","Armaz้m invแlido para empenho na linha "+Transf(i,"9999")+" da rela็ใo de empenhos!",{"Volta"})
			lRet:= .F.
		Endif
		
	Endif
Next i

If nContMov==0
	Aviso("Verifique","Nenhuma informa็ใo de movimenta็ใo identificada!",{"Volta"})
	lRet:= .F.
Endif

If lRet
	Processa( { || fProcessa() } )
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfirma็ใo do processo.                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fProcessa()
**************************
Local lRet

Begin Transaction

lRet:=fDesmonta()

If lRet
	lRet:=fGeraOP()
	If lRet
		If lProduz
			lRet:=fAjustEmp()
		Endif 	
		If lRet
			lRet:=fMovInterna(_aCompDesm,"602")
			If !lProduz
				lRet:=fAjustEmp()
			Endif 	
			If lRet
				SB2->(DBSetOrder(1))
				/*
				For i:=1 to len(MBRet:Acols)
				If !MBRet:Acols[i][Len(MBRet:aHeader)+1].and.!Empty(MBRet:Acols[i][1])
				aadd(aAuxDev,{"","",MBRet:Acols[i][1],MBRet:Acols[i][2]})  /// Formata conforme necessidade da rotina
				If !SB2->(DBSeek(xFilial("SB2")+MBRet:Acols[i][1]+cAlmProce))
				CriaSB2(MBRet:Acols[i][1],cAlmProce)
				Endif
				Endif
				Next i
				
				If len(aAuxDev)>0
				lRet:=fMovInterna(aAuxDev,"101")
				Endif
				*/
				If lRet.and.lProduz
					lRet:=fProduz()
				Endif
				
			Endif
		Endif
	Endif
Endif

End Transaction

If lRet
	If Aviso("Sucesso","Movimenta็๕es realizadas com sucesso! Ordem de Produ็ใo "+_cNumOPGer+" gerada com sucesso! Deseja imprimir a OP gerada?",{"Sim","Nao"})==1
		aVD171OPS:={xFilial("SC2")+_cNumOPGer}
		U_VED114B()
	Endif
	oDlg:End()
Else
	Aviso("Erro","Movimenta็๕es nใo realizadas, verifique os erros apresentados e refa็a o processo!",{"Volta"})
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesmonta produto selecionado.                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDesmonta()
***************************
Local aAutoCab      := {}
Local aAutoItens    := {}
Local aEstrutura	:= {}
Local cAlmProce		:="20"
Local nTotal		:= 0
Local nTotRat		:= 0
Local lRet			:= .T.
Local i

Local cDocto := ""
Local j := 1
Local aErro := {}
Local cErroRt := ""

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.
Private nEstru		:= 0

aEstrutura:=Estrut(cProdOri,nQtdOri,.T.)

aAutoCab := {{"cProduto",cProdOri	,Nil},;
{"cLocOrig"  ,cLocal				,Nil},;
{"nQtdOrig"  ,nQtdOri           	,Nil},;
{"cDocumento",NextNumero("SD3",2,"D3_DOC",.T.) ,Nil},;
{"nQtdOrigSe",CriaVar("D3_QTSEGUM") ,Nil},;
{"cNumLote"  ,CriaVar("D3_NUMLOTE") ,Nil},;
{"cLoteDigi" ,CriaVar("D3_LOTECTL") ,Nil},;
{"dDtValid"  ,CriaVar("D3_DTVALID") ,Nil},;
{"nPotencia" ,CriaVar("D3_POTENCI") ,Nil},;
{"cLocaliza" ,CriaVar("D3_LOCALIZ") ,Nil},;
{"cNumSerie" ,CriaVar("D3_NUMSERI") ,Nil}}


SB1->(DBSetOrder(1))
For i:=1 to len(aEstrutura)
	SB1->(DBSeek(xFilial("SB1")+aEstrutura[i][3]))
	If !IsProdMod(SB1->B1_COD) .and.aEstrutura[i,4]<>0 .and. SB1->B1_FANTASM<>"S"
		If SB1->B1_CUSTD<>0
			aadd(_aCompDesm,{aEstrutura[i,4]*SB1->B1_CUSTD,0,aEstrutura[i,3],aEstrutura[i,4]})
			nTotal+=aEstrutura[i,4]*SB1->B1_CUSTD
		Else
			aadd(_aCompDesm,{aEstrutura[i,4]*0.01,0,aEstrutura[i,3],aEstrutura[i,4]})
			nTotal+=aEstrutura[i,4]*0.01
		Endif
	Endif
Next i

For i:=1 to len(_aCompDesm)
	If i<>len(_aCompDesm)
		_aCompDesm[i][2]:=( MAX( Round((_aCompDesm[i][1]/nTotal)*100,TamSX3("D3_RATEIO")[2]),0.01))
		nTotRat+=_aCompDesm[i][2]
	Else
		_aCompDesm[i][2]:=100-nTotRat
	Endif
Next i

SB2->(DBSetOrder(1))

For i := 1 To Len(_aCompDesm)
	///	aAdd(aAutoItens,{{"D3_COD",_aCompDesm[i][3],Nil},{"D3_LOCAL",cAlmProce,Nil},{"D3_QUANT",_aCompDesm[i][4],Nil},{"D3_QTSEGUM",ConvUm(_aCompDesm[i][3],_aCompDesm[i][4],0,2),Nil},{"D3_RATEIO",_aCompDesm[i][2],Nil}})
	aAdd(aAutoItens,{{"D3_COD",_aCompDesm[i][3],Nil},{"D3_LOCAL",cAlmProce,Nil},{"D3_QUANT",_aCompDesm[i][4],Nil},{"D3_QTSEGUM",ConvUm(_aCompDesm[i][3],_aCompDesm[i][4],0,2),Nil},{"D3_RATEIO",_aCompDesm[i][2],Nil}})
	
	///	If !SB2->(DBSeek(xFilial("SB2")+_aCompDesm[i][3]+cAlmProce))
	If !SB2->(DBSeek(xFilial("SB2")+_aCompDesm[i][3]+cAlmProce))
		///		CriaSB2(_aCompDesm[i][3],cAlmProce)
		CriaSB2(_aCompDesm[i][3],cAlmProce)
	Endif
	
Next i

If mv_par01==1

	If lPrdWMS
		cDocto := GetSX8Num("DCF","DCF_DOCTO")
		//Rotina desmontagem WMS em MVC 
		oModel := FWLoadModel("WMSA520")

		oModel:SetOperation(MODEL_OPERATION_INSERT) //Seta a opera็ใo de inclusใo no modelo.

		oModel:Activate()

		//Cabe็alho da rotina - Produto Principal
		oModel:SetValue( "A520D0A"    , "D0A_DOC"  , cDocto    )
		oModel:SetValue( "A520D0A"    , "D0A_LOCAL"  , cLocal    )
		oModel:SetValue( "A520D0A"    , "D0A_PRODUT"  , cProdOri    )
		oModel:SetValue( "A520D0A"    , "D0A_LOTECT"  , Criavar("D0A_LOTECT",.f.)    )
		oModel:SetValue( "A520D0A"    , "D0A_NUMLOT"  , Criavar("D0A_NUMLOT",.f.)  )
		oModel:SetValue( "A520D0A"    , "D0A_QTDMOV"  , nQtdOri                   )
		oModel:SetValue( "A520D0A"    , "D0A_OPERAC"  , "2"                   )
		oModel:SetValue( "A520D0A"    , "D0A_ENDER"        , cEndOri                     )
		oModel:SetValue( "A520D0A"    , "D0A_DTMOV"       , dDataBase                     )
		oModel:SetValue( "A520D0A"    , "D0A_PROCES"       , "2"                     )

		oModelIt := oModel:GetModel("A520D0C") //Recupera o submodelo detalhe.
		For i := 1 To Len(_aCompDesm)
			If i > 1
				oModelIt:AddLine()
			End 
			//Itens da rotina - Produtos desmontagem
			oModelIt:SetValue( "A520D0C"    , "D0C_PRODUT"  , _aCompDesm[i][3]    )
			oModelIt:SetValue( "A520D0C"    , "D0C_RATEIO"  , _aCompDesm[i][2]    )
			oModelIt:SetValue( "A520D0C"    , "QUANT"  , _aCompDesm[i][4] )
		Next i

		//Valida็ใo e Grava็ใo do Modelo
		If oModel:VldData() //Valida as informa็๕es
			lRet := oModel:CommitData() //Efetiva o cadastro.
			If !lRet
				aErro := oModel:GetErrorMessage()
				For j := 1 To Len(aErro)
					If !Empty(aErro[j])
						cErroRt += aErro[j] + Chr(13)+Chr(10)
					End
				Next j
				Help('',1,'VED171',,cErroRt,1,0,.F.,,,,.T.,{})
			EndIf
		Else
			aErro := oModel:GetErrorMessage()
			cErroRt := ""
			For j := 1 To Len(aErro)
				If !Empty(aErro[j])
					cErroRt += aErro[j] + Chr(13)+Chr(10)
				End
			Next j
			Help('',1,'VED171',,cErroRt,1,0,.F.,,,,.T.,{})
		EndIf

	oModel:DeActivate() //Desativa o modelo.
	Else 
		msExecAuto({|v,x,y| Mata242(v,x,y)},aAutoCab,aAutoItens,3)

		If lMsErroAuto
			DisarmTransaction()
			MsgBox(">>> Problemas ao Gerar a Desmontagem do Produto " +cProdOri + " <<<","Aten็ใo","ALERT")
			MostraErro()
			lRet := .F.
		End
	End 

else
	lRet:=.T. 
Endif 	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao da Ordem de Produ็ใo de reaproveitamento            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGeraOP()
*************************
Local aMata650	:={}
Local cProduto
Local nQuant

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

If !Empty(cProdDes)
	cProduto:=cProdDes
	nQuant	:=nQtdDes
Else
	cProduto:=cProdOri
	nQuant	:=nQtdOri
Endif

cRoteiro:=fVerRot(cProduto)

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+cProduto))

SB2->(DBSetOrder(1))
If !SB2->(DBSeek(xFilial("SB1")+cProduto+cLocDes))
   CriaSB2(cProduto,cLocDes)
Endif

aMata650  := {{'C2_PRODUTO'  ,cProduto                      ,NIL},;
/*          */{'C2_EMISSAO'  ,dDatabase                     ,NIL},;
/*          */{'C2_LOCAL'    ,cLocDes		                ,NIL},;
/*          */{'C2_CC'       ,SB1->B1_CC                    ,NIL},;
/*          */{'C2_UM'       ,SB1->B1_UM	                ,NIL},;
/*          */{'C2_QUANT'    ,nQuant                        ,NIL},;
/*          */{'C2_DATPRF'   ,dDataBase						,NIL},;
/*          */{'C2_DESTINA'  ,"E"                           ,NIL},;
/*          */{'C2_SEGUM'    ,SB1->B1_SEGUM                 ,NIL},;
/*          */{'C2_DATPRI'   ,dDataBase                     ,NIL},;
/*          */{'C2_ROTEIRO'  ,cRoteiro		               ,NIL},;
/*          */{'C2_TPOP'     ,"F"                           ,NIL},;
/*          */{'C2_TIPOOP'   ,"T"                           ,NIL},;
/*          */{'C2_OPORIG'   ,cOPOri                       ,NIL},;
/*          */{'C2_MOTIRET'  ,cMotivo                       ,NIL},;
/*          */{'C2_BATCH'    ,"S"                           ,NIL},;
/*          */{'AUTOEXPLODE' ,"N"                           ,NIL}}

//-- Chamada da rotina automatica
msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)
// Mostra Erro na geracao de Rotinas automaticas

If lMsErroAuto
	DisarmTransaction()
	MostraErro()
Else
	_cNumOPGer:=SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
Endif

Return !lMsErroAuto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRequisita itens desmontados.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMovInterna(aItRec,cTMAuto)
*******************************************
Local aAutoCab	:={}
Local aAutoIts	:={}
Local aItens    :={}
Local cAlmProce	:="20"
Local k, i
Local cPerg:="VED789"
Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

Pergunte(cPerg,.F.)

SB1->(DbSetOrder(1))
SB2->(DbSetOrder(1))

aAdd(aAutoCab, {"D3_TM"      , cTMAuto             , Nil})
aAdd(aAutoCab, {"D3_EMISSAO" , dDatabase           , Nil})

For k := 1 to Len(aItRec)
	
	aAutoIts := {}
	
	SB1->(dbSeek(xFilial("SB1")+aItRec[k][3]))
	
	aAdd(aAutoIts, {"D3_FILIAL" , xFilial("SD3"), Nil})
	aAdd(aAutoIts, {"D3_COD"    , aItRec[k][3]  , ".T."})
	aAdd(aAutoIts, {"D3_UM"     , SB1->B1_UM    , Nil})
	aAdd(aAutoIts, {"D3_QUANT"  , Round(aItRec[k][4],TamSX3("D3_QUANT")[2])  , Nil})
	If mv_par01==1
		aAdd(aAutoIts, {"D3_LOCAL"  , cAlmProce		, ".T."})
	else
		aAdd(aAutoIts, {"D3_LOCAL"  , SB1->B1_LOCPAD		, ".T."})
	Endif 	
	///aAdd(aAutoIts, {"D3_LOCAL"  , aItRec[k][3]	, Nil})
	aAdd(aAutoIts, {"D3_OP" 	, _cNumOPGer	,  ".T."})
	///	aAdd(aAutoIts, {"D3_CC"		, "50100"		, ".T."})  /// revisar
	
	aAdd(aItens, aAutoIts)
Next k

If lProduz.and.cTMAuto>"500"
	For i:=1 to len(MBEmp:Acols)
		If !MBEmp:Acols[i][Len(MBEmp:aHeader)+1].and.!Empty(MBEmp:Acols[i][1])
			SB1->(dbSeek(xFilial("SB1")+MBEmp:Acols[i][1]))
			aAutoIts := {}
			aAdd(aAutoIts, {"D3_FILIAL" , xFilial("SD3")	, Nil})
			aAdd(aAutoIts, {"D3_COD"    , MBEmp:Acols[i][1]	, Nil})
			aAdd(aAutoIts, {"D3_UM"     , SB1->B1_UM    , Nil})
			aAdd(aAutoIts, {"D3_QUANT"  , Round(MBEmp:Acols[i][2],TamSX3("D3_QUANT")[2])  , Nil})
			aAdd(aAutoIts, {"D3_LOCAL"  , MBEmp:Acols[i][3]	, Nil})
			aAdd(aAutoIts, {"D3_OP" 	, _cNumOPGer	, Nil})
			aAdd(aItens, aAutoIts)
		Endif
	Next i
Endif

if Len(aItens) > 0
	msExecAuto({ |x,y,z| Mata241(x,y,z)}, aAutoCab, aItens, 3)
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
	End
Endif

Return !lMsErroAuto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  11/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjuste de empenhos                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static function fAjustEmp()
***************************

Local aHeader:={}
Local i
Private lMsErroAuto 	:= .F.
Private lMsHelpAuto    	:= .T.

For i:=1 to len(MBEmp:Acols)
	If !MBEmp:Acols[i][Len(MBEmp:aHeader)+1].and.!Empty(MBEmp:Acols[i][1])
		aHeader:={}
		aAdd(aHeader,{"D4_COD"	, MBEmp:Acols[i][1], Nil})
		aAdd(aHeader,{"D4_LOCAL", MBEmp:Acols[i][3], Nil})
		aAdd(aHeader,{"D4_OP"	, _cNumOPGer 	, Nil})
		aAdd(aHeader,{"D4_DATA"	, dDatabase		, Nil})
		aAdd(aHeader,{"D4_QTDEORI", MBEmp:Acols[i][2], Nil})
		aAdd(aHeader,{"D4_QUANT", MBEmp:Acols[i][2], Nil})
		aAdd(aHeader,{"ZERAEMP"	, "N"			, Nil})
		
		msExecAuto({ |x,y| Mata380(x,y)}, aHeader, 3)
		
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			Return .F.
		End
	Endif
Next i
/*
//Ajuste para nova rotina, pois a MATA380 serแ descontinuada.
Local aCabSD4 := {}
Local aLineSD4 := {}
Local aItensSD4 := {}
Local i 
Private lMsErroAuto 	:= .F.
Private lMsHelpAuto    	:= .T.

aCabSD4 := {{"D4_OP",_cNumOPGer,NIL}}

For i:=1 to len(MBEmp:Acols)
	If !MBEmp:Acols[i][Len(MBEmp:aHeader)+1].and.!Empty(MBEmp:Acols[i][1])

		aLineSD4 := {}

		aAdd(aLineSD4,{"D4_OP"     ,_cNumOPGer        ,NIL})
		aAdd(aLineSD4,{"D4_COD"    ,MBEmp:Acols[i][1]     ,NIL})
		aAdd(aLineSD4,{"D4_LOCAL"  ,MBEmp:Acols[i][3]   ,NIL})
		aAdd(aLineSD4,{"D4_DATA"   ,dDataBase           ,NIL})
		aAdd(aLineSD4,{"D4_QTDEORI",MBEmp:Acols[i][2]  ,NIL})
		aAdd(aLineSD4,{"D4_QUANT"  ,MBEmp:Acols[i][2]  ,NIL})

		aAdd(aItensSD4,aLineSD4)
	EndIf 

Next i

lAutoErrNoFile := .T.

MSExecAuto({|x,y,z| mata381(x,y,z)},aCabSD4, aItensSD4, 3)

If lMsErroAuto
    MostraErro()
    cErro := ""
    aErro := GetAutoGRLog()
    For i:= 1 To Len(aErro)
        cErro += aErro[i] + Chr(13)+Chr(10)
    Next i    
    Return .F.
Endif
*/
Return !lMsErroAuto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  07/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a produ็ใo da OP gerada                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fProduz()
*************************
Local aAutoCab := {}

Private lMsErroAuto 	:= .F.
Private lMsHelpAuto    	:= .T.

SC2->(dbSetOrder(1))
SC2->(dbSeek(xFilial("SC2") + _cNumOPGer))

SB1->(dbSetOrder(1))
SB1->(dbSeek(xFilial("SB1") + SC2->C2_PRODUTO))

aAutoCab:={{"D3_TM"         ,"015"  	,NIL},;
{"D3_COD"        ,SC2->C2_PRODUTO 		,NIL},;
{"D3_UM"         ,SB1->B1_UM      		,NIL},;
{"D3_QUANT"      ,SC2->C2_QUANT  		,NIL},;
{"D3_CONTA"      ,SB1->B1_CONTA    		,NIL},;
{"D3_OP"         ,_cNumOPGer        	,NIL},;
{"D3_LOCAL"      ,SC2->C2_LOCAL   		,NIL},;
{"D3_DOC"        ,SC2->C2_NUM     		,NIL},;
{"D3_EMISSAO"    ,dDataBase       		,NIL},;
{"D3_PARCTOT"    ,"T"             		,NIL}}

////{"D3_CC"         ,Iif(Empty(SB1->B1_CC),"099999999",SB1->B1_CC),NIL},;

MSExecAuto({|x,y| mata250(x,y)},aAutoCab,3) //Inclusao

If lMsErroAuto
	DisarmTransaction()
	MostraErro()
EndIf

Return !lMsErroAuto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED789    บAutor  ณFabricio Cargnin    บ Data ณ  05/04/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria roteiro  de retrabalho para produtos quando nใo       บฑฑ
ฑฑบ          ณ existir                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVerRot(cProduto)
********************************
Local cModRot:="RT"
Local cOPPadR :="RT"
Local cOPPadI :="V1"


SG2->(DBSetOrder(1))

If !SG2->(DBSeek(xFilial("SG2")+Padr(cProduto,15)+cModRot+cOPPadR))
	Reclock("SG2",.T.)
	SG2->G2_FILIAL	:=xFilial("SG2")
	SG2->G2_CODIGO	:=cModRot
	SG2->G2_PRODUTO	:=cProduto
	SG2->G2_OPERAC	:=cOPPadR
	SG2->G2_OBS		:="RETRABALHO"
	SG2->G2_DESCRI	:="RETRABALHO"
	SG2->G2_TEMPAD	:=1
	SG2->(MSUnlock())

Endif 

If !SG2->(DBSeek(xFilial("SG2")+Padr(cProduto,15)+cModRot+cOPPadI))

	Reclock("SG2",.T.)
	SG2->G2_FILIAL	:=xFilial("SG2")
	SG2->G2_CODIGO	:=cModRot
	SG2->G2_PRODUTO	:=cProduto
	SG2->G2_OPERAC	:=cOPPadI
	SG2->G2_OBS		:="INSPECAO RETRABALHO"
	SG2->G2_DESCRI	:="INSPECAO RETRABALHO"
	SG2->G2_TEMPAD	:=1
	SG2->(MSUnlock())

Endif

Return cModRot

//-------------------------------------------------------------------
/*/{Protheus.doc} fVWMS789
Valida็ใo do endere็o x produto
@author  Geison
@since   date
@version version
/*/
//-------------------------------------------------------------------
Static Function fVWMS789(cProduto, cEndereco, cLocal)
*******************************************************

Local lRet:=.T.

If !Empty(cProduto)
	D14->(DBSetOrder(1))
	lRet := D14->(DBSeek(xFilial("D14")+cLocal+Padr(cEndereco,TamSX3("D14_ENDER")[1])+cProduto))
	If !lRet
		Aviso("Verifique","Produto nใo cadastrado para o Endere็o!",{"Volta"})
	Endif
Endif

Return lRet


Static Function fAjusteSx1(cPerg)
**********************************
    U_XPutSx1(cPerg,"01","Desmonta Produto Origem?"      ,"","","mv_ch5","N",15,0,1,"C","","","","","mv_par01","Sim","","","","Nใo","","","","","","","","","","","",{"Trazer apenas quantidade negativa?"},{""},{""})
Return

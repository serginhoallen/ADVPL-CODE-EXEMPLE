#Include "protheus.ch"
#Include "barra.ch"
#Include "colors.ch"
#Include "vkey.ch"
#Include "rwmake.ch"
#Include "topconn.ch"
#INCLUDE "MATC050.CH"
#INCLUDE "DBTREE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  09/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada consulta de detalhamento de custos via browse SB1   º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function HIP784
********************                                              
Private cCadastro := ""
Private aRotina := {}
Private cPerg:="HIP784"

Private oFont08 := TFont():New("Arial",08,08,,.F.,,,,.F.,.F.)
Private oFont12 := TFont():New("Arial",12,12,,.F.,,,,.F.,.F.)

fPtSX1(cPerg)

Pergunte(cPerg,.T.)

DbSelectArea("SB1")

cCadastro  := OemToAnsi("Consulta Movimentacao Custos")

aRotina    := {{OemToAnsi("Pesquisar"),'AxPesqui',0,1},;
{OemToAnsi("Visualizar")    ,'AxVisual',0,2},;
{OemToAnsi("Movimento")       ,'U_HIP784C',0,6}}

MBrowse(06, 01, 22, 75, "SB1")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  09/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada tela de divergências de custos do fechamento        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function HIP784A
*********************
Local cTitulo   	:= "Consulta Divergências de Produtos"
Local nUsado    	:= 0
Private aHeaderG		:= {}
Private aColsG		:= {}
Private oPnlTopG
Private oPnlCenteG
Private oPnlTop2G
Private oPnlCent2G
Private oPnlTop3G
Private oPnlCent3G
Private MBDifer
Private oPnlG
Private oPnl2G
Private oPnl3G
Private MBGeral
Private dDtFech

Private oFont08 := TFont():New("Arial",08,08,,.F.,,,,.F.,.F.)
Private oFont12 := TFont():New("Arial",12,12,,.F.,,,,.F.,.F.)


fPtSXG("HIP784A")

If Pergunte("HIP784A",.T.)
	
	dDtFech:=GetMV("MV_ULMES")
	
	oMainWnd:ReadClientCoords()
	
	Private oDlgGeral := MsDialog():New(oMainWnd:nTop+10,oMainWnd:nLeft+5,oMainWnd:nBottom-20,oMainWnd:nRight-25,OemToAnsi("Consulta Produtos Fechamento"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	
	MontaJan2()
	
	ACTIVATE MSDIALOG oDlgGeral  CENTERED

Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANJ790    ºAutor  ³Fabricio Cargnin    º Data ³  10/01/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem tela                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MontaJan2()
**************************
Local nUsado	:= 0
Local cDescProd := Space(TamSX3("B1_DESC")[1])
Local cNiveis	:=""
Local aHeaderG	:={}
Local aColsG	:={}


SX3->(DBSetOrder(2))
SX3->(DbSeek("D3_COD"))
Aadd(aHeaderG,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DBSetOrder(2))
SX3->(DbSeek("B1_DESC"))
Aadd(aHeaderG,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DBSetOrder(2))
SX3->(DbSeek("B1_TIPO"))
Aadd(aHeaderG,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("D3_QUANT"))
Aadd(aHeaderG,{'Quantidade' , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("B9_VINI1"))
Aadd(aHeaderG,{'V.Tot.Fechamento' , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("D3_CUSTO1"))
Aadd(aHeaderG,{Trim("Cst.Medio Fech.") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++



MsgRun("Aguarde....", "Selecionando produtos...",{||aColsG:=fPopulaDif(nUsado)} )

oPnlG := TPanel():New(nil,nil,,oDlgGeral,,.T.,.F.,,,1,1,,)   //// Painel total
oPnlG:Align := CONTROL_ALIGN_ALLCLIENT

oPnlTopG := TPanel():New(nil,nil,,oPnlG,,.T.,.F.,,,1,1,,) //// Painel Topo
oPnlTopG:Align := CONTROL_ALIGN_ALLCLIENT

oPnlBotG := TPanel():New(nil,nil,,oPnlG,,.T.,.F.,,,20,20,,) /// Painel inferior
oPnlBotG:Align := CONTROL_ALIGN_BOTTOM

@ 001,001 To (oPnlTopG:nClientHeight/2)-012 ,(oPnlTopG:nClientWidth/2)-010  Label oemtoansi("Divergencias Fechamento") Of oPnlTopG Pixel
MBGeral := MsNewGetDados():New(010, 010, (oPnlTopG:nClientHeight/2)-017, (oPnlTopG:nClientWidth/2)-015,  ,"AllwaysTrue","AllwaysTrue" , , , , , , , , oPnlTopG  ,aHeaderG,aColsG)

MBGeral:oBrowse:blDBLClick :=  {|| fDetalha() }

oBotaoCan	:= TButton():New(002,005,"&Fechar",oPnlBotG,{|| oDlgGeral:End()},60,18,,oFont12,,.T.)

oBotaoMov := TButton():New(002,070,"&Movimento",oPnlBotG,{|| fDetalha()},60,18,,oFont12,,.T.)///,,,,{|| nNivel>1})

oBotaoKdx := TButton():New(002,135,"&Kardex",oPnlBotG,{|| MTC050Kdx()},60,18,,oFont12,,.T.)///,,,,{|| nNivel>1})

oBotaoExc := TButton():New(002,200,"&Exp.Excel",oPnlBotG,{|| MTC050Exc()},60,18,,oFont12,,.T.)///,,,,{|| nNivel>1})

oBotaoUlt := TButton():New(002,265,"&Ult.Preço",oPnlBotG,{|| U_PLA054()},60,18,,oFont12,,.T.)///,,,,{|| nNivel>1})

oBotaoPes := TButton():New(002,330,"&Pesquisa",oPnlBotG,{|| fPesquisa()},60,18,,oFont12,,.T.)///,,,,{|| nNivel>1})

///oBotaoCons := TButton():New(002,225,"&Cons.Prod.",oPnlBotG,{|| MTC050Cons()},50,18,,oFont08,,.T.)///,,,,{|| nNivel>1})

///oBotaoHist := TButton():New(002,280,"&Hist.Prod.",oPnlBotG,{|| MTC050Hist()},50,18,,oFont08,,.T.)///,,,,{|| nNivel>1})



Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  09/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada tela de detalhamento                                º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static function fDetalha()
**************************

If Pergunte("HIP784",.T.)
	SB1->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+MBGeral:aCols[MBGeral:oBrowse:nAt][1]))
	U_HIP784C()
	Pergunte("HIP784A",.F.)
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  09/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exporta dados para Excel                                    º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function MTC050Exc()
***************************
Local c1Titulo:="Variacoes de Custos"
Local i
Local aCabec:={}

For i:= 1 to len( MBGeral:aHeader)
	aadd(aCabec,MBGeral:aHeader[i][1])
Next i

MsgRun("Aguarde....", "Exportando para o Excel",{||DlgToExcel({{"ARRAY",c1Titulo,aCabec,MBGeral:aCols}})})

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  09/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta tela da consulta                                      º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function HIP784C
*********************
Local cTitulo   	:= "Consulta Produções Produto"
Local nUsado    	:= 0
Private aHeader		:= {}
Private aCols		:= {}
Private aPrincipal  := {}
Private nNivel	    :=0
Private oPnlTop
Private oPnlCenter
Private oPnlTop2
Private oPnlCenter2
Private oPnlTop3
Private oPnlCenter3
Private MBMov
Private oPnl
Private oPnl2
Private oPnl3
Private aNivel		:={}
Private cProdMov   	:= SB1->B1_COD
Private cDescPro	:= SB1->B1_DESC

Private oGetPro
Private oGetProD
Private oGetDes
Private oGetLoc
Private oBotaoVol
Private oGetNiveis
Private MBMov

oMainWnd:ReadClientCoords()

Private oDlg := MsDialog():New(oMainWnd:nTop+10,oMainWnd:nLeft+5,oMainWnd:nBottom-20,oMainWnd:nRight-25,OemToAnsi("Consulta Movimento de Producao"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

MontaJan()

ACTIVATE MSDIALOG oDlg  CENTERED

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANJ790    ºAutor  ³Fabricio Cargnin    º Data ³  10/01/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem tela                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MontaJan()
**************************
Local nUsado	:= 0
Local cDescProd := Space(TamSX3("B1_DESC")[1])
Local cNiveis	:=""

SX3->(DBSetOrder(2))
SX3->(DbSeek("D3_COD"))
Aadd(aHeader,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DBSetOrder(2))
SX3->(DbSeek("B1_DESC"))
Aadd(aHeader,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DBSetOrder(2))
SX3->(DbSeek("D3_OP"))
Aadd(aHeader,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DBSetOrder(2))
SX3->(DbSeek("D3_CF"))
Aadd(aHeader,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("D3_EMISSAO"))
Aadd(aHeader,{Trim("Emissao") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("D3_QUANT"))
Aadd(aHeader,{'Quantidade' , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("D3_CUSTO1"))
Aadd(aHeader,{Trim("Custo Total") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

SX3->(DbSeek("B2_CM1"))
Aadd(aHeader,{Trim("C. Medio") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
nUsado ++

Aadd(aCols,Array(nUsado+1))

If nNivel==0
   fPopula(SB1->B1_COD,"",.F.)
Endif

aCols2:=aClone(aCols)

oPnl := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)   //// Painel total
oPnl:Align := CONTROL_ALIGN_ALLCLIENT

oPnlTop := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,1,1,,) //// Painel Topo
oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT

oPnlBot := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,10,10,,) /// Painel inferior
oPnlBot:Align := CONTROL_ALIGN_BOTTOM

@ 005,015 To  30 ,115  Label oemtoansi("Produto Fabricado") Of oPnlTop Pixel
oGetPro := TGet():New(015 , 020 , bSetGet(cProdMov) , oPnlTop , 90 , 10 , x3Picture('D3_COD') ,{|| fVPro790(cProdMov).and.U_BD790LOC(.F.) } ,,,,,,.T.,,,{||.F.},,,)
oGetPro:cF3 := "SB1"


@ 035,015 To  60 ,300  Label oemtoansi("Decrição") Of oPnlTop Pixel
oGetProD := TGet():New(045 , 020 , bSetGet(cDescPro) , oPnlTop , 275 , 10 , x3Picture('B1_DESC') ,{|| .F.  }  ,,,,,,.T.,,,{||.F.},,,)


/*
@ 005,200 To  30 ,300  Label oemtoansi("Quantidade") Of oPnlTop Pixel
oGetQtdO := TGet():New(015 , 205 , bSetGet(nQtdOri) , oPnlTop , 90 , 10 , x3Picture('D3_QUANT') ,{|| nQtdOri>0.and.fConv() }  ,,,,,,.T.,,,{||.F.},,,)
*/

@ 065,001 To (oPnlTop:nClientHeight/2)-012 ,(oPnlTop:nClientWidth/2)-001  Label oemtoansi("Movimentações") Of oPnlTop Pixel
MBMov := MsNewGetDados():New(075, 007, (oPnlTop:nClientHeight/2)-017, (oPnlTop:nClientWidth/2)-005,  ,"AllwaysTrue","AllwaysTrue" , , , , , , , , oPnlTop  ,aHeader,aCols)

MBMov:oBrowse:blDBLClick :=  {|| fExplode() }

oBotaoKdx := TButton():New(010,350,"&Kardex",oPnlTop,{|| U_IBRKRDX()},60,18,,oFont12,,.T.)///,,,,{|| nNivel>1})

oBotaoExc := TButton():New(040,350,"&Exp.Excel",oPnlTop,{|| MTC050Exc2()},60,18,,oFont12,,.T.)///,,,,{|| nNivel>1})

oBotaoCan	:= TButton():New(010,450,"&Fechar",oPnlTop,{|| oDlg:End()},50,20,,oFont12,,.T.)

oBotaoVol := TButton():New(040,450,"&Volta",oPnlTop,{|| fVolta()},50,20,,oFont12,,.T.)///,,,,{|| nNivel>1})

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Microsiga           º Data ³  07/29/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function fPopula(cProduto, cOP,lVolta)
***********************************************
Local cQuery	:=""
Default lVolta	:=.F.

    If nNivel>0.or.lVolta
		MBMov:aCols:={}
    Endif

	If !Empty(cProduto)
		If mv_par03==1
			cQuery:= " SELECT D3_COD , D3_CF , D3_QUANT , (CASE WHEN D3_CF LIKE 'DE%' THEN D3_CUSTO1*-1 ELSE D3_CUSTO1 END) D3_CUSTO1 , D3_OP, D3_EMISSAO  "
		Else
			cQuery:= " SELECT D3_COD , D3_CF , SUM(D3_QUANT) D3_QUANT , SUM(CASE WHEN D3_CF LIKE 'DE%' THEN D3_CUSTO1*-1 ELSE D3_CUSTO1 END) D3_CUSTO1 , D3_OP  "
		Endif
		cQuery+= " FROM "+RetSqlTab("SD3")
		cQuery+= " WHERE "
		cQuery+= " 		"+RetSqlFil("SD3")
		cQuery+= " 		AND D3_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND SD3.D_E_L_E_T_<>'*' "

		cQuery+= " 		AND D3_COD='"+cProduto+"' 
		If mv_par03==1
			cQuery+= " 		ORDER BY D3_NUMSEQ, D3_CF DESC, D3_COD  "
		eLSE
			cQuery+= " GROUP BY D3_COD , D3_CF, D3_OP "
			cQuery+= " 		ORDER BY  SUBSTRING(D3_CF,2,1), D3_COD, D3_OP, D3_CF  "
		eNDIF	
		If lVolta
			aDel( aNivel, nNivel )
			aSize( aNivel, Len(aNivel)-1)
			nNivel--
		Else
			aadd(aNivel,{cProduto,""})
			nNivel++
		Endif
		SB1->(DbSetOrder(1))
		SB1->(Dbseek(xFilial("SB1")+cProduto))
	Else

		If mv_par03==1
		
			cQuery:= " SELECT D3_COD , D3_CF , D3_OP ,D3_EMISSAO, SUM(D3_QUANT) D3_QUANT , SUM(CASE WHEN D3_CF LIKE 'DE%' THEN D3_CUSTO1*-1 ELSE D3_CUSTO1 END) D3_CUSTO1 "
		eLSE
			cQuery:= " SELECT D3_COD , D3_CF , SUM(D3_QUANT) D3_QUANT , SUM(CASE WHEN D3_CF LIKE 'DE%' THEN D3_CUSTO1*-1 ELSE D3_CUSTO1 END) D3_CUSTO1 , D3_OP  "
		
		eNDIF
		cQuery+= " FROM "+RetSqlTab("SD3")
		cQuery+= " WHERE "
		cQuery+= " 		"+RetSqlFil("SD3")
		cQuery+= " 		AND D3_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND SD3.D_E_L_E_T_<>'*' "

		cQuery+= " 		AND D3_OP='"+cOP+"' 

		If mv_par03==1
		
			cQuery+= " 		GROUP BY  D3_EMISSAO , D3_COD, D3_CF , D3_OP  "
	
			cQuery+= " 		ORDER BY  D3_EMISSAO, D3_CF  , D3_COD, D3_OP  "

		eLSE
			cQuery+= " 		GROUP BY   D3_COD, D3_CF , D3_OP  "
			cQuery+= " 		ORDER BY  SUBSTRING(D3_CF,2,1), D3_COD, D3_OP, D3_CF  "
		
		eNDIF
		If lVolta
			aDel( aNivel, nNivel )
			aSize( aNivel, Len(aNivel)-1)
			nNivel--
		Else
			aadd(aNivel,{"",cOp})
			nNivel++
		Endif
		SC2->(DbSetOrder(1))
		SB1->(DbSetOrder(1))
		SC2->(DbSeek(xFilial("SC2")+cOP))
		SB1->(Dbseek(xFilial("SB1")+SC2->C2_PRODUTO))
	EndIf

	If Select("QRY") != 0
		QRY->(DbCloSeArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.T.,.T.)
	
	DBSelectArea("QRY")
	
	TCSetField("QRY","D3_EMISSAO","D")
	
	ACols:={}

	While QRY->(!Eof())
		
		SB1->(DbSetOrder(1))
		SB1->(Dbseek(xFilial("SB1")+QRY->D3_COD))
	    If mv_par03==1
		    aadd(aPrincipal,{nNivel, D3_COD , SB1->B1_DESC, D3_OP, D3_CF , D3_EMISSAO, D3_QUANT , D3_CUSTO1 ,IF(D3_QUANT<>0,D3_CUSTO1/D3_QUANT,0)  })
		    If nNivel>1.or.lVolta
		    	aadd(MBMov:aCols,{ D3_COD, SB1->B1_DESC , D3_OP, D3_CF , D3_EMISSAO, D3_QUANT , D3_CUSTO1, IF(D3_QUANT<>0,D3_CUSTO1/D3_QUANT,0),.f.})
	        Else
		    	aadd(aCols,{ D3_COD, SB1->B1_DESC , D3_OP, D3_CF , D3_EMISSAO, D3_QUANT , D3_CUSTO1,IF(D3_QUANT<>0,D3_CUSTO1/D3_QUANT,0),.f.})
			Endif
		Else

		    aadd(aPrincipal,{nNivel, D3_COD , SB1->B1_DESC, D3_OP, D3_CF ,CTOD(" ") , D3_QUANT , D3_CUSTO1 ,IF(D3_QUANT<>0,D3_CUSTO1/D3_QUANT,0)  })
		    If nNivel>1.or.lVolta
		    	aadd(MBMov:aCols,{ D3_COD, SB1->B1_DESC , D3_OP, D3_CF ,CTOD(" ") , D3_QUANT , D3_CUSTO1, IF(D3_QUANT<>0,D3_CUSTO1/D3_QUANT,0),.f.})
	        Else
		    	aadd(aCols,{ D3_COD, SB1->B1_DESC , D3_OP, D3_CF ,CTOD(" ") , D3_QUANT , D3_CUSTO1,IF(D3_QUANT<>0,D3_CUSTO1/D3_QUANT,0),.f.})
			Endif
		
		Endif
		QRY->(DBSkip())
	End

    If nNivel>1.or.lVolta
		oGetPro:cText:=SB1->B1_COD
		oGetProD:cText:=SB1->B1_DESC
		oGetPro:Refresh()
		oGetProD:Refresh()
		MBMov:oBrowse:Refresh()
    Endif


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  07/29/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Explode a consulta de OPs e Produtos                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fExplode()
**************************
Local nColProd	:=GdFieldPos("D3_COD")
Local nColOP	:=GdFieldPos("D3_OP")
Local lVolta	:=.F.

If MBMov:oBrowse:nColPos == nColProd
		fPopula(MBMov:aCols[MBMov:oBrowse:nAt,nColProd], "",lVolta)
ElseIf MBMov:oBrowse:nColPos == nColOP
			fPopula("", MBMov:aCols[MBMov:oBrowse:nAt,nColOP],lVolta)
Endif

Return


Static Function fVolta()
************************
Local lVolta:=.T.

If nNivel>1 
	If !Empty(aNivel[nNivel-1][1])
		fPopula(aNivel[nNivel-1][1], "",lVolta)
	Else
		fPopula("", aNivel[nNivel-1][2],lVolta)
	Endif
Else
	Alert("Primeiro nivel da consulta!")
Endif

Return



Static function fPtSXG(cPerg)
****************************
Local aHelpPor:={}

aHelpPor :={}
aAdd(aHelpPor,"Data do Fechamento")
u_xPutSx1(cPerg,"01","Data de?","","","mv_ch01","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Produto de")
u_xPutSx1(cPerg,"02","Produto de?","","","mv_ch02","C",15,0,0,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Produto Ate")
u_xPutSx1(cPerg,"03","Produto Ate?","","","mv_ch03","C",15,0,0,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Variação Minima")
u_xPutSx1(cPerg,"04","Variacao Minima?","","","mv_ch04","N",10,4,0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Local de")
u_xPutSx1(cPerg,"05","Local Ate?","","","mv_ch05","C",2,0,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Local Ate")
u_xPutSx1(cPerg,"06","Local Ate?","","","mv_ch6","C",2,0,0,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor)

aAdd(aHelpPor,"Lista apenas produtos marcados no complemento de produto como SIM no campo Acomp.Custos.")
u_xPutSx1(cPerg,"07","Apenas Produtos em Quarentena?","","","mv_ch7","N",01,0,0,"C","" 				,"","","","mv_par07","Sim","","","","Nao","","","","","","","","","","","",{""},{""},{""})

aHelpPor :={}
aAdd(aHelpPor,"Tipo de")
u_xPutSx1(cPerg,"08","Tipo de?","","","mv_ch8","C",2,0,0,"G","","","","","mv_par08","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Tipo ate")
u_xPutSx1(cPerg,"09","Tipo ate?","","","mv_ch9","C",2,0,0,"G","","","","","mv_par09","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Grupo de")
u_xPutSx1(cPerg,"10","Grupo de?","","","mv_cha","C",6,0,0,"G","","Z1","","","mv_par10","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Grupo ate")
u_xPutSx1(cPerg,"11","Grupo ate?","","","mv_chb","C",6,0,0,"G","","Z1","","","mv_par11","","","","","","","","","","","","","","","","",aHelpPor)

aAdd(aHelpPor,"Lista apenas produtos com movimento?")
u_xPutSx1(cPerg,"12","Apenas Prod.com Movimento?","","","mv_chc","N",01,0,0,"C","" 				,"","","","mv_par12","Sim","","","","Nao","","","","","","","","","","","",{""},{""},{""})

aHelpPor :={}
aAdd(aHelpPor,"Data do movimento a partir de")
u_xPutSx1(cPerg,"13","Dt.Mov.Maior que?","","","mv_chd","D",08,0,0,"G","","","","","mv_par13","","","","","","","","","","","","","","","","",aHelpPor)


Return

Static function fPtSX1(cPerg)
****************************
Local aHelpPor:={}

aHelpPor :={}
aAdd(aHelpPor,"Data Inicial da consulta")
u_xPutSx1(cPerg,"01","Data de?","","","mv_ch01","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor)

aHelpPor :={}
aAdd(aHelpPor,"Data Final da consulta")
u_xPutSx1(cPerg,"02","Data de?","","","mv_ch02","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor)

aAdd(aHelpPor,"Analitico ou Sintetico")
u_xPutSx1(cPerg,"03","Analistico/Sintetico?","","","mv_ch3","N",01,0,0,"C","" 				,"","","","mv_par03","Analitico","","","","Sintetico","","","","","","","","","","","",{""},{""},{""})



Return


Static Function fPopulaDif(nUsado) 
**********************************
Local cQuery
Local aColsDif:={}
Local nVariacao:=0

If mv_par01<=GetMV("MV_ULMES")  /// Busca os dados do fechamento de estoques (SB9)

	cQuery:=" SELECT B9_COD AS B2_COD,B1_DESC, B1_TIPO, B9_QINI AS B2_QFIM,  B9_VINI1 AS B2_VFIM1, B9_CM1 AS MEDIO_FECHAMENTO
	cQuery+=" FROM "+RetSqlTab("SB9")+", " +RetSqlTab("SB1")
	cQuery+=" WHERE
	cQuery+=" 	B9_FILIAL='"+xFilial("SB2")+"' AND  B9_COD BETWEEN '"+mv_par02+"' AND '"+mv_par03+"' AND "
	cQuery+=" 	B9_LOCAL BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND B9_COD NOT LIKE 'MOD%' AND  B9_COD NOT LIKE 'DESP%' AND " 
	cQuery+=" 	B9_DATA='"+DTOS(mv_par01)+"' AND "
	cQuery+=" 	B9_QINI<>0 AND "
	cQuery+=" 	B1_FILIAL='"+xFilial("SB1")+"' AND " 
	cQuery+=" 	B1_COD=B9_COD AND "
	cQuery+=" 	B1_TIPO BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' AND " 
	cQuery+=" 	SB1.D_E_L_E_T_<>'*'  AND "
	cQuery+=" 	SB9.D_E_L_E_T_<>'*'  AND " 

	If mv_par12==1 /// Apenas produtos com movimento
		cQuery+=" AND (EXISTS(SELECT TOP 1 D3_COD FROM "+RetSqlTab("SD3")+" WHERE "+RetSqlFil("SD3")+" AND D3_COD=B9_COD AND D3_EMISSAO>='"+DTOS(mv_par13)+"' AND D3_ESTORNO<>'S' AND "+RetSqlDel("SD3")+") OR "	 
		cQuery+="  		EXISTS(SELECT TOP 1 D1_COD FROM "+RetSqlTab("SD1")+" WHERE "+RetSqlFil("SD1")+" AND D1_COD=B9_COD AND D1_DTDIGIT>='"+DTOS(mv_par13)+"' AND "+RetSqlDel("SD1")+") OR "	 
		cQuery+="  		EXISTS(SELECT TOP 1 D2_COD FROM "+RetSqlTab("SD2")+" WHERE "+RetSqlFil("SD2")+" AND D2_COD=B9_COD AND D2_EMISSAO>='"+DTOS(mv_par13)+"' AND "+RetSqlDel("SD2")+") )"	 
	Endif



Else  /// Busca os dados do fechamento não realizado (SB2)

	cQuery:=" SELECT B2_COD,B1_DESC, B1_TIPO, B1_PSUBGR, B2_QFIM,  B2_VFIM1, B2_VFIM1/B2_QFIM MEDIO_FECHAMENTO, Z0H_MP+Z0H_MOD CALCULADO, Z0H_MP, Z0H_MOD, " 
	cQuery+=" B2_CPF0101/B2_QFIM MP, B2_CPF0201/B2_QFIM MO, B2_VFIM1-(B2_QFIM*(Z0H_MP+Z0H_MOD)) VAR_TOTAL "  
	cQuery+=" FROM "+RetSqlTab("SB2")+", "+RetSqlTab("Z0H")+", " +RetSqlTab("SB1")+", " +RetSqlTab("SB5")
	cQuery+=" WHERE
	cQuery+=" 	B2_FILIAL='"+xFilial("SB2")+"' AND  B2_COD BETWEEN '"+mv_par02+"' AND '"+mv_par03+"' AND "
	cQuery+=" 	B2_LOCAL BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND B2_COD NOT LIKE 'MOD%' AND  B2_COD NOT LIKE 'DESP%' AND " 
	cQuery+=" 	B2_QFIM<>0 AND "
	cQuery+=" 	Z0H_FILIAL='"+xFilial("Z0H")+"' AND Z0H_COD=B2_COD AND Z0H_DATA='"+DTOS(GetMV("MV_ULMES"))+"' AND " 
	cQuery+=" 	B1_FILIAL='"+xFilial("SB1")+"' AND " 
	cQuery+=" 	B1_COD=B2_COD AND "
	cQuery+=" 	B1_TIPO BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' AND " 
	cQuery+=" 	B1_PSUBGR BETWEEN '"+mv_par10+"' AND '"+mv_par11+"' AND " 
	cQuery+=" 	B5_FILIAL='"+xFilial("SB5")+"' AND " 
	cQuery+=" 	B5_COD=B1_COD AND "
	If mv_par07==1
		cQuery+=" 	B5_ZCUSTAN='S' AND "
	Endif
	cQuery+=" 	SB1.D_E_L_E_T_<>'*'  AND "
	cQuery+=" 	SB2.D_E_L_E_T_<>'*'  AND " 
	cQuery+=" 	Z0H.D_E_L_E_T_<>'*' AND " 
	cQuery+=" 	Z0H.D_E_L_E_T_<>'*' AND " 
	cQuery+=" 	SB5.D_E_L_E_T_<>'*' AND " 
	cQuery+=" 	( (CASE WHEN Z0H_MP+Z0H_MOD>0 THEN ABS(((B2_VFIM1/B2_QFIM)/(Z0H_MP+Z0H_MOD)  )*100)-100 ELSE 100 END)>"+Str(mv_par04,10,4) 
	cQuery+=" 	 OR (CASE WHEN Z0H_MP+Z0H_MOD>0 THEN ABS(((B2_VFIM1/B2_QFIM)/(Z0H_MP+Z0H_MOD)  )*100) ELSE 100 END)<"+Str((100-mv_par04),10,4)+" )"
	If mv_par12==1 /// Apenas produtos com movimento
		cQuery+=" AND (EXISTS(SELECT TOP 1 D3_COD FROM "+RetSqlTab("SD3")+" WHERE "+RetSqlFil("SD3")+" AND D3_COD=B2_COD AND D3_EMISSAO>='"+DTOS(mv_par13)+"' AND D3_ESTORNO<>'S' AND "+RetSqlDel("SD3")+") OR "	 
		cQuery+="  		EXISTS(SELECT TOP 1 D1_COD FROM "+RetSqlTab("SD1")+" WHERE "+RetSqlFil("SD1")+" AND D1_COD=B2_COD AND D1_DTDIGIT>='"+DTOS(mv_par13)+"' AND "+RetSqlDel("SD1")+") OR "	 
		cQuery+="  		EXISTS(SELECT TOP 1 D2_COD FROM "+RetSqlTab("SD2")+" WHERE "+RetSqlFil("SD2")+" AND D2_COD=B2_COD AND D2_EMISSAO>='"+DTOS(mv_par13)+"' AND "+RetSqlDel("SD2")+") )"	 
	Endif

Endif
//10/9
//8/10 =0,8


If Select("QRYVAR") != 0
	QRYVAR->(DbCloSeArea())
EndIf

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYVAR",.T.,.T.)

AColsDif:={}

If  QRYVAR->(!Eof())
	
	While QRYVAR->(!Eof())	
		If (QRYVAR->Z0H_MP+QRYVAR->Z0H_MOD)>0
			If QRYVAR->(B2_VFIM1/B2_QFIM)>QRYVAR->(Z0H_MP+Z0H_MOD)
				nVariacao:=(( QRYVAR->(B2_VFIM1/B2_QFIM)/ QRYVAR->(Z0H_MP+Z0H_MOD) )*100)-100
			Else
				nVariacao:=(100-(( QRYVAR->(B2_VFIM1/B2_QFIM)/ QRYVAR->(Z0H_MP+Z0H_MOD) )*100))*(-1)
			Endif
		Else
			nVariacao:=100
		Endif

		SX5->(DBSetOrder(1))
		SX5->(DBSeek(xFilial("SX5")+'Z1'+QRYVAR->B1_PSUBGR))
	    aadd(AColsDif,{QRYVAR->B2_COD, QRYVAR->B1_DESC, QRYVAR->B1_TIPO,SX5->X5_DESCRI , QRYVAR->B2_QFIM, QRYVAR->B2_VFIM1, QRYVAR->MEDIO_FECHAMENTO , QRYVAR->CALCULADO,QRYVAR->MP, ;
	    	QRYVAR->Z0H_MP,QRYVAR->MO,QRYVAR->Z0H_MOD , nVariacao,QRYVAR->VAR_TOTAL,(QRYVAR->VAR_TOTAL/(QRYVAR->B2_QFIM*QRYVAR->CALCULADO)),.F.})
		QRYVAR->(DBSkip())

	End

Else
	    aadd(AColsDif,{"", "",0, 0, 0, 0, 0, 0 ,0 , 0, 0, 0, 0, 0 , 0, 0, .F.})
Endif

ASort(aColsDif,,,{|x, y| x[13] > y[13]})

/*
SX3->(DbSeek("D3_COD"))
Aadd(aHeaderG,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
SX3->(DbSeek("B1_DESC"))
Aadd(aHeaderG,{Trim(X3Titulo()),	SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{'Quantidade' , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{'V.Tot.Fechamento' , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{Trim("Cst.Medio Fech.") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{Trim("Cst.Calculado") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{Trim("Cst.MP Fech.") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{Trim("Cst.MP Calculado") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{Trim("Cst MOD Fech.") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{Trim("Cst MOD Calculado") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
Aadd(aHeaderG,{Trim("Variacao") , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
*/
	

Return aColsDif
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  09/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada consulta de kardex                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MTC050Kdx()
***************************
Local bKeyF12 := SetKey( VK_F12 )
PRIVATE lCusUnif := IIf(FindFunction("A330CusFil"),A330CusFil(),GetNewPar("MV_CUSFIL",.F.))
PRIVATE cCadastro:= "KARDEX POR DIA"
If lCusUnif
	MTC030CUnf()
EndIf

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+MBGeral:aCols[MBGeral:oBrowse:nAt][1]))

If Pergunte("MTC030",.T.)
	SetKey( VK_F12, { || pergunte("MTC030",.T.) } )
	MC030Con()
	Set Key VK_F12 To
EndIf
Pergunte("HIP784",.F.)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  09/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada consulta de Produto                                 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MTC050Cons()
****************************
Local aArea    	:= GetArea()
Private aRotina	:= { 	{ "Pesquisar" ,"AxPesqui"		, 0 , 1, 0, .F.}}		

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+MBGeral:aCols[MBGeral:oBrowse:nAt][1]))


SetKey( VK_F12, { || pergunte("MTC050",.T.) } )
pergunte("MTC050",.T.)
MC050Con()

Set Key VK_F12 To

Pergunte("HIP784",.F.)

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HIP784    ºAutor  ³Fabricio Cargnin    º Data ³  09/24/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada consulta de historico do Produto                    º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MTC050Hist()
****************************
Local aArea    := GetArea()

Private aRotina	:= { 	{ "Pesquisar" ,"AxPesqui"		, 0 , 1, 0, .F.}}		

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+MBGeral:aCols[MBGeral:oBrowse:nAt][1]))

MaComView(SB1->B1_COD)

RestArea(aArea)

Return

Static Function fPesquisa()
**************************
Local cPesquisa := CriaVar("B1_COD" , .F.)
Local nPosPed 	:=gdFieldPos("D3_COD" , MBGeral:aHeader)
Local aOpc 		:= {"1-Produto" }
Local cCombo    := space(1)
Local nPos		:=0
oMainWnd:ReadClientCoords()

oJanPesq:= msDialog():New(0,0,057,365,"Pesquisa",,,.F.,,,,,oMainWnd,.T.,,,.F.)

oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
oPesquisa := TGet():New(10,90,bSetGet(cPesquisa),oJanPesq,90,08,,,,,,,,.T.,,,{||.T.})

oBotao := TButton():New(10,150,"&Ok",oJanPesq,{|| oJanPesq:End()},30,10,,,,.T.)

Activate msDialog oJanPesq Centered
cTmp := substr(cCombo , 1 , 1)

If !Empty(cPesquisa)
	nPos := aScan(MBGeral:aCols , {|x| x[nPosPed] == cPesquisa })
	If nPos<>0
		MBGeral:oBrowse:nAt:=nPos
		MBGeral:oBrowse:refresh()
	Else
		Alert("Produto não encontrado!")
	Endif
End

Return

User Function IBRKRDX()
***********************
Local aArea    	:= GetArea()
Private aRotina	:= { 	{ "Pesquisar" ,"AxPesqui"		, 0 , 1, 0, .F.}}		
Private lCusUnif := A330CusFil()
Private cFiltro := ""

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+MBMov:aCols[MBMov:oBrowse:nAt][1]))


SetKey( VK_F12, { || pergunte("MTC030",.T.) } )
pergunte("MTC030",.T.)
MC030Con()

Set Key VK_F12 To

Pergunte("IBR04C99",.F.)

fDefOrig()

RestArea(aArea)

Return


Static function MTC050Exc2()
***************************
Local c1Titulo:="Movimento"
Local i
Local aCabec:={}

For i:= 1 to len( MBMov:aHeader)
	aadd(aCabec,MBMov:aHeader[i][1])
Next i

MsgRun("Aguarde....", "Exportando para o Excel",{||DlgToExcel({{"ARRAY",c1Titulo,aCabec,MBMov:aCols}})})

Return


Static Function fDefOrig()
**************************

cCadastro  := OemToAnsi("Consulta Movimentacao Custos")

aRotina    := {{OemToAnsi("Pesquisar"),'AxPesqui',0,1},;
{OemToAnsi("Movimento")       ,'U_HIP784C',0,6},;
{OemToAnsi("Parametros")       ,'Pergunte(cPerg,.T.)',0,6},;
{OemToAnsi("Visualizar")    ,'AxVisual',0,2}}

Return
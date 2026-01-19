#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "VKEY.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FWPRINTSETUP.CH"

#DEFINE IMP_PDF    6
#DEFINE AMB_SERVER 2
#DEFINE IMP_SPOOL  2


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEXVEDXML  บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que importa o XML e grava informa็๕es em tabela      บฑฑ
ฑฑบ          ณcustomizada                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function EXVEDXML()
**********************
Local cFilSQL     := ""
Local cAliasZF1   := RetSqlName("ZF1")

Private aRotina	  := {}
Private	cCadastro := "Gerenciamento de XML"
Private cAlias	  := "ZF1"
Private aCores    := {{ "Empty(ZF1->ZF1_STATUS)", 'ENABLE' 				},;
/*			 		  */{ "ZF1->ZF1_STATUS == 'N'", 'BR_VERMELHO'			},;
/*					  */{ "ZF1->ZF1_STATUS == 'S'", 'BR_AZUL'    			},;
/*					  */{ "ZF1->ZF1_STATUS == 'C'", 'BR_VERDE'   			},;
/*					  */{ "ZF1->ZF1_STATUS == 'E'", 'BR_PRETO'   			},;
/*					  */{ "ZF1->ZF1_STATUS == '1'", 'BR_BRANCO'  			},;
/*					  */{ "ZF1->ZF1_STATUS == '2'", 'BR_LARANJA' 			},;
/*					  */{ "ZF1->ZF1_STATUS == '3'", 'BR_CINZA'   			},;
/*					  */{ "ZF1->ZF1_STATUS == '4'", 'BR_AMARELO' 			},;
/*					  */{ "ZF1->ZF1_STATUS == 'W'", 'BR_MARRON_OCEAN' 	},;
/*					  */{ "ZF1->ZF1_STATUS == 'Y'", 'BR_VERDE_ESCURO'	}}

Private cMarca    := GetMark()
Private lInverte  := .F.
Private bConfirma := {|| MsAguarde({|| GeraNF(aCampos)},"Gerando Pre-NF...")}
Private bCancel   := {|| oDlgXML:End()}
Private bImport   := {|| MsgRun("Recebendo email...",,{|| U_fImpXML(),CLR_HRED})}
Private bPesquisa := {|| T992Pesq()}
Private bLegenda  := {|| Tra992Leg()}

Private lForEnc   := .F.

Private aHeaF1 := ApBuildHeader("ZF1")
Private aHeaD1 := ApBuildHeader("ZD1")
Private aColF1 := {}
Private aColD1 := {}

Private NPCODFOR
Private NPLOJFOR
Private NPNOMFOR
Private NPADICNF
Private NPNDOCNF
Private NPSERINF

Private oGetTop
Private oGetRod

Private cA2Nome  := ""
Private cA2Cgc   := ""
Private cA2Mun   := ""
Private cA2Est   := ""
Private cIndDD   := ""

Private oFntTit  := TFont():New("ARIAL",,15,,.T.,,,,.T.,.F.)
Private nLinGD
Private cNomArq
Private aSizeDlg := MsAdvSize()
Private oDados
Private lUsaColab := .F.

**    
//MsgRun("Aguarde Sincroniza็ใo","Processando",{|| StaticCall(SPEDMANIFE,SincDados,.T.)})

cFilSQL := cAliasZF1+".ZF1_FILNFE      = '"+xFilial("SF1")+"' "
cFilSQL += "AND "+cAliasZF1+".ZF1_STATUS NOT IN ('C') "
cFilSQL += "AND NOT EXISTS(SELECT * FROM "+RetSqlName("SF1")+" SF1 "
cFilSQL += "           WHERE SF1.D_E_L_E_T_    != '*' "
cFilSQL += "                 AND SF1.F1_FILIAL  = "+cAliasZF1+".ZF1_FILNFE "
cFilSQL += "                 AND SF1.F1_DOC     = "+cAliasZF1+".ZF1_DOC "
cFilSQL += "                 AND (SF1.F1_SERIE   = "+cAliasZF1+".ZF1_SERIE "
cFilSQL += "                      OR SF1.F1_SERIE   = REPLICATE('0', 3 - LEN(LTRIM("+cAliasZF1+".ZF1_SERIE)))+"+cAliasZF1+".ZF1_SERIE) "
cFilSQL += "                 AND SF1.F1_FORNECE = "+cAliasZF1+".ZF1_FORNEC "
cFilSQL += "                 AND SF1.F1_LOJA    = "+cAliasZF1+".ZF1_LOJA "
//cFilSQL += "                 AND SF1.F1_STATUS  != ' ') "
cFilSQL += "                 AND SF1.F1_STATUS    = 'A') " //Nota classificada normal

MakeDir("\arqxml")
MakeDir("\arqxml\enviados")
MakeDir("\arqxml\lidos")

aRotina := {{"Pesquisar"      ,"AxPesqui"  		,0,1},;
/*        */{"Receber XML"    ,"U_fRecXML()"   	,0,3},;
/*        */{"Danfe"          ,"U_XViewVisu()" 	,0,2},;
/*        */{"Exportar"       ,"U_XViewExp()"  	,0,4},;
/*        */{"Pr้ Nota"       ,"U_GeraNF()"    	,0,4},;
/*        */{"Classificar NF" ,"U_fClassNf()"  	,0,4},;
/*        */{"Prod. x Forn."  ,"MATA060()"   	,0,4},;
/*        */{"Legenda"        ,"U_Tra992Leg()" 	,0,4}}

ZF1->(DbSetOrder(1))
//ZF1->(dbSetFilter({|| &cFil},cFil))

mBrowse(6,1,22,75,"ZF1",,,,,,aCores,,,,,,,,cFilSQL)

//ZF1->(dbClearFilter())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraNF บAutor  ณEliandro				  บ Data ณ 13/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera nota fiscal a partir do XML                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GeraNF(aCampos,lZD1)
**********************************
Local aItXml   	:= {}
Local aItXml1   := {}
Local aCabAuto 	:= {}
Local aIteAuto 	:= {}
Local aLinha   	:= {}
Local cCod     	:= {}
Local i, j
Local aItPed   	:= {}
Local aLinBkp  	:= {}
Local cPedidos 	:= ""
Local cNumDoc  	:= ""
Local cSerieDoc	:= ""
Local aCods     := {}
Local aHeader   := {}
Local aMontXML  := {}
Local cRetorno  := ""

Default lZD1 := .F.

SA2->(dbSetOrder(1))
If !SA2->(dbSeek(xFilial("SA2") + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA))
	Aviso("Aten็ใo","Fornecedor nใo identificado para a importa็ใo!",{"Cancelar"})
	Return
EndIf

/*If !(ZF1->ZF1_STATUS $ "N/1/2/3/4/")
	Aviso("Aten็ใo","Nota jแ foi importada!",{"Cancelar"})
	Return
EndIf*/

If ZF1->ZF1_FILNFE != SM0->M0_CODFIL
	Aviso("Aten็ใo","Filial diferente da nota importada!",{"Cancelar"})
	Return
EndIf

If Date() < GetMV("MV_ULMES")
	Aviso("Aten็ใo","Nใo ้ possivel gerar pr้ nota anterior a data de fechamento do estoque. Data de fechamento "+DtoC(GetMV("MV_ULMES"))+"!",{"Cancelar"})
	Return
EndIf

If !FSCConsNFe(ZF1->ZF1_CHVNFE)
	
	RecLock("ZF1",.F.)
	ZF1->ZF1_STATUS := "E"
	ZF1->(MsUnLock())
	
	Aviso("Aten็ใo","Nota cancelada no SEFAZ!",{"Ok"})
	Return .F.
EndIf

//Verifica se a nota fiscal jแ estแ digitada no sistema
SF1->(dbSetOrder(1))
If SF1->(dbSeek(ZF1->ZF1_FILNFE + ZF1->ZF1_DOC + Padl(AllTrim(ZF1->ZF1_SERIE),3,"0") + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA)) .Or. SF1->(dbSeek(ZF1->ZF1_FILNFE + ZF1->ZF1_DOC + ZF1->ZF1_SERIE + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA))
	
	RecLock("ZF1",.F.)
	ZF1->ZF1_STATUS := IIf(Empty(SF1->F1_STATUS),"S","C")
	ZF1->(MsUnLock())
	
	Aviso("Aten็ใo","Nota Fiscal jแ estแ cadastrada no sistema!",{"Cancelar"})
	Return
Endif

aadd(aCabAuto,{"F1_TIPO"   ,"N"})
aadd(aCabAuto,{"F1_FORMUL" ,"N"})
aadd(aCabAuto,{"F1_DOC"    ,ZF1->ZF1_DOC})
aadd(aCabAuto,{"F1_SERIE"  ,Padl(AllTrim(ZF1->ZF1_SERIE),3,"0")})
aadd(aCabAuto,{"F1_EMISSAO",ZF1->ZF1_EMISSA})
aadd(aCabAuto,{"F1_FORNECE",ZF1->ZF1_FORNEC})
aadd(aCabAuto,{"F1_LOJA"   ,ZF1->ZF1_LOJA})
aadd(aCabAuto,{"F1_ESPECIE",ZF1->ZF1_ESPECI})

//fLoadPC(aCampos)

If !TRAGetPC(aCampos)
	Return
EndIf

SC7->(DbSetOrder(1))
For i := 1 To Len(oDados:aCols)
	aLinha := {}
	
	aadd(aLinha,{"D1_COD"    ,oDados:aCols[i,gdFieldPos("D1_COD" ,oDados:aHeader)]     ,Nil})
	aadd(aLinha,{"D1_QUANT"  ,oDados:aCols[i,gdFieldPos("D1_QUANT" ,oDados:aHeader)]   ,Nil})
	aadd(aLinha,{"D1_VUNIT"  ,oDados:aCols[i,gdFieldPos("D1_VUNIT" ,oDados:aHeader)]   ,Nil})
	aadd(aLinha,{"D1_TOTAL"  ,oDados:aCols[i,gdFieldPos("D1_TOTAL" ,oDados:aHeader)]   ,Nil})
	aadd(aLinha,{"D1_VALDESC",oDados:aCols[i,gdFieldPos("D1_VALDESC" ,oDados:aHeader)] ,Nil})
	aadd(aLinha,{"D1_SERVIC" ,CriaVar("D1_SERVIC",.F.)                                 ,Nil})
	aadd(aLinha,{"D1_PEDIDO" ,oDados:aCols[i,gdFieldPos("D1_PEDIDO" ,oDados:aHeader)]  ,".T."})
	aadd(aLinha,{"D1_ITEMPC" ,oDados:aCols[i,gdFieldPos("D1_ITEMPC" ,oDados:aHeader)]  ,".T."})
	
	If SC7->(DbSeek(xFilial("SC7")+oDados:aCols[i,gdFieldPos("D1_PEDIDO" ,oDados:aHeader)]+oDados:aCols[i,gdFieldPos("D1_ITEMPC" ,oDados:aHeader)]))
		aadd(aLinha,{"D1_CC"	 ,SC7->C7_CC								  			   ,Nil})
	EndIf
		
	aAdd(aIteAuto,aLinha)
	
Next i

lMsErroAuto := .F.
MsExecAuto({|x,y,z| Mata140(x,y,z)},aCabAuto,aIteAuto,3)

If lMsErroAuto
	MostraErro()
Else
	lMsHelpAuto := .F.	
	lMsErroAuto := .F.
	SF1->(dbSetOrder(1)) // ++F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
	If SF1->(dbSeek(xFilial("SF1") + ZF1->ZF1_DOC + Padl(AllTrim(ZF1->ZF1_SERIE),3,"0") + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA))	
	//If ZF1->ZF1_DOC == SF1->F1_DOC
		RecLock("ZF1",.F.)
		ZF1->ZF1_STATUS := "S"
		ZF1->(MsUnLock())
		
		RecLock("SF1",.F.)
		SF1->F1_CHVNFE := ZF1->ZF1_CHVNFE
		SF1->(MsUnLock())
		                             
		//+------------------------------------+	
		//|Manisfesto confirma็ใo da opera็ใo	|
		//+------------------------------------+
		C00->(DbSetOrder(1))
		If C00->(DbSeek(xFilial("C00")+ZF1->ZF1_CHVNFE)) .And. C00->C00_STATUS != "1" .And. C00->C00_VLDOC >= 100000
			
			aAdd(aMontXML,{,C00->C00_CHVNFE,C00->C00_SERNFE,C00->C00_NUMNFE,C00->C00_VLDOC,C00->C00_CNPJEM,C00->C00_NOEMIT,C00->C00_IEEMIT,C00->C00_DTEMI,C00->C00_DTREC,.T.,C00->C00_STATUS,C00->C00_CODEVE})
				
			StaticCall(SPEDMANIFE,MontaXmlManif,"210200",aMontXml,@cRetorno,"")
		EndIf
			
		Aviso("Aten็ใo","Pr้ nota gerada com sucesso!",{"Ok"})
	EndIf
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfValXML   บAutor  ณEliandro Cardoso    บ Data ณ  09/13/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Arquivo XML selecionado.                             บฑฑ
ฑฑบ          ณCaso valide o arquivo, apresenta informa็๕es de cabecalho doบฑฑ
ฑฑบ          ณxml para conferencia.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fValXML(cArquivo, oXml, oBkpXml)
************************************************
Local cError  := ""
Local cWarning:= ""
Local cCnpj
Local aErro := {}
Local aHeader := {}
Local i
Local cNumDoc
Local cSerie
Local cNomeFor := ""
Local oError := {|e| }

//Begin Sequence
oXml := XmlParserFile(cArquivo, "_", @cError, @cWarning )
//End Sequence
//If !ErrorBlock(oError)
//	oXML := Nil
//	Return .F.
//EndIf

oBkpXml := oXml

If !Empty(cError)
	//Alert(cError)
	oXML := Nil
	Return .F.
Endif

If !Empty(cWarning)
	//Alert(cWarning)
	oXML := Nil
	Return .F.
Endif

If Type("oXml:_NFEPROC") != "U"
	oXml := oXml:_nfeProc:_nfe
ElseIf Type("oXml:_NFE") != "U"
	oXml := oXml:_nfe
ElseIf Type("oXml") != "U"
	oXml := oXml
Else
	oXML := Nil
	Return .F.
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBarraToolsบAutor  ณEliandro Cardoso    บ Data ณ  13/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescri็ใo ณ Monta a barra de ferramentas no topo do browse.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BarraTools(oDlgTela)
************************************

oBar := TBar():New(oDlgTela, 25, 40, .T.)

//oBtRec := TBtnBmp():NewBar("BMPPOST"  ,,,,,{|| Eval(bImport)}  ,.F.,oBar,.F.,,"Receber E-mail"              ,.F.,,,,"Receber NF")
oBtPed := TBtnBmp():NewBar("PEDIDO"   ,,,,,{|| Eval(bConfirma)},.F.,oBar,.F.,,"Gerar Pr้ Nota"              ,.F.,,,,"Pr้ Nota")
oBtLeg := TBtnBmp():NewBar("CHECKED"  ,,,,,{|| fClassNf()}     ,.F.,oBar,.F.,,"Classifica NF"               ,.F.,,,,"Classificar")
oBtPes := TBtnBmp():NewBar("PESQUISA" ,,,,,{|| Eval(bPesquisa)},.F.,oBar,.F.,,"Pesquisa"                    ,.F.,,,,"Pesquisa")
oBtLeg := TBtnBmp():NewBar("CRITICA"  ,,,,,{|| Eval(bLegenda)} ,.F.,oBar,.F.,,"Legenda"                     ,.F.,,,,"Legenda")
oBtCan := TBtnBmp():NewBar("CANCEL"   ,,,,,{|| Eval(bCancel)}  ,.F.,oBar,.F.,,"Cancelar - <Ctrl-X>"         ,.F.,,,,"Cancelar")

oBar:bRClicked := {|| AlwaysTrue()}

SetKey(15,{|| Inkey(.5), bKey := SetKey(15),Eval(bConfirma),Setkey(15,bKey)}) //K_CTRL_O
SetKey(24,oBtCan:bAction) //K_CTRL_X

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfLoadPC   บAutor  ณEliandro Cardoso    บ Data ณ  09/13/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega temporแrio com os pedidos de compra em aberto       บฑฑ
ฑฑบ          ณpara o fornecedor.                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fLoadPC(aCampos)
********************************
Local cQuery
Local i
// Arquivo temporแrio para os pedidos
fCrTrbPC()

cQuery := "SELECT * FROM "
cQuery += RetSqlName("SC7") + " SC7 "
cQuery += "WHERE "
cQuery += "  (C7_FILENT   = '"+xFilial("SC7")+"' OR C7_FILENT = ' ') AND "
cQuery += "   C7_FORNECE  = '"+SA2->A2_COD+"' AND "
cQuery += "   C7_LOJA     = '"+SA2->A2_LOJA+"' AND "
cQuery += "  (C7_QUANT-C7_QUJE-C7_QTDACLA) > 0.5 AND "
cQuery += "   C7_RESIDUO  =' ' AND "
cQuery += "   C7_TPOP    != 'P' AND "
cQuery += "   C7_FILIAL  != ' ' AND "

If SuperGetMV("MV_RESTNFE")=="S"
	cQuery += "C7_CONAPRO != 'B' AND "
EndIf

cQuery += "    D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY C7_DATPRF, C7_NUM, C7_ITEM "

if Select("QRY") <> 0
	QRY->(dbCloseArea())
Endif

TCQuery cQuery Alias "QRY" New

While QRY->(!EOF())
	               
	nQtdXML := QRY->C7_Quant-QRY->C7_Quje-Qry->C7_QTDACLA
	For i := 1 To Len(oDados:aCols)
		If AllTrim(oDados:aCols[i,gdFieldPos("D1_PEDIDO" ,oDados:aHeader)]) == AllTrim(QRY->C7_Num)
			If AllTrim(oDados:aCols[i,gdFieldPos("D1_ITEMPC" ,oDados:aHeader)]) == AllTrim(QRY->C7_Item)
				nQtdXML -= oDados:aCols[i,gdFieldPos("D1_QUANT" ,oDados:aHeader)]
			EndIf
		EndIf
	Next i
		
	If nQtdXML > 0
		RecLock("TRBPC",.T.)
		TRBPC->TR_Ok      := "  "
		TRBPC->TR_Num     := QRY->C7_Num
		TRBPC->TR_Item    := QRY->C7_Item
		TRBPC->TR_Data    := SToD(QRY->C7_DatPrf)
		TRBPC->TR_Quant   := nQtdXML//QRY->C7_Quant-QRY->C7_Quje-Qry->C7_QTDACLA
		TRBPC->TR_ValUni  := QRY->C7_Preco
		TRBPC->TR_ValTot  := Round(TRBPC->TR_ValUni*TRBPC->TR_Quant,TamSX3("C7_TOTAL")[2])
		TRBPC->TR_VlDesc  := QRY->C7_VlDesc
		TRBPC->TR_Cod     := QRY->C7_Produto
		TRBPC->TR_Descri  := QRY->C7_Descri
		TRBPC->TR_Conta   := QRY->C7_Conta
		TRBPC->TR_Obs     := QRY->C7_Obs
		TRBPC->TR_Compra  := QRY->C7_Comprad
		TRBPC->TR_Local   := QRY->C7_Local
		TRBPC->TR_UM      := QRY->C7_UM
		TRBPC->TR_RecNo   := QRY->R_E_C_N_O_
		TRBPC->(MsUnLock())
	EndIf
	
	QRY->(dbSkip())
EndDo
TRBPC->(dbGoTop())

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfCriaTBR  บAutor  ณEliandro Cardoso    บ Data ณ  13/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo Temporario.                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fCrTrbPC()
**************************
Local aStrucPC := {}
Local aTam     := {}
Local cNomArq  := ""

aStrucPC := {}
aAdd(aStrucPC,{"TR_OK"       , "C", 02, 00})
aAdd(aStrucPC,{"TR_PC"       , "C", TamSX3("C7_NUM")[1], 00})
aAdd(aStrucPC,{"TR_Num"      , "C", 06, 00})
aAdd(aStrucPC,{"TR_Item"     , "C", 04, 00})
aAdd(aStrucPC,{"TR_Data"     , "D", 08, 00})
aAdd(aStrucPC,{"TR_Quant"    , "N", 12, TamSX3("C7_QUANT")[2]})
aAdd(aStrucPC,{"TR_ValUni"   , "N", 12, TamSX3("C7_PRECO")[2]})
aAdd(aStrucPC,{"TR_ValTot"   , "N", 12, TamSX3("C7_TOTAL")[2]})
aAdd(aStrucPC,{"TR_VlDesc"   , "N", 12, 04})
aAdd(aStrucPC,{"TR_Obs"      , "C", 120,00})
aAdd(aStrucPC,{"TR_Cod"      , "C", 15, 00})
aAdd(aStrucPC,{"TR_Descri"   , "C", 30, 00})
aAdd(aStrucPC,{"TR_Local"    , "C", 04, 00})
aAdd(aStrucPC,{"TR_Compra"   , "C", 15, 00})
aAdd(aStrucPC,{"TR_Conta"    , "C", 20, 00})
aAdd(aStrucPC,{"TR_UM"       , "C", 02, 00})
aAdd(aStrucPC,{"TR_RecNo"    , "N", 15, 00})

If Select("TRBPC") <> 0
	TRBPC->(dbCloseArea())
End

oTempTable := FWTemporaryTable():New("TRBPC")
oTemptable:SetFields( aStrucPC )
oTempTable:Create()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfGetCod   บAutor  ณEliandro Cardoso    บ Data ณ  09/13/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que busca o c๓digo do produto de acordo com o        บฑฑ
ฑฑบ          ณcodigo do produto ou o codigo de barras.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGetCod(cProduto, aCampos, lAmarr)
**************************************************
Local cIndex := CriaTrab("",.F.)
Local cRet   := ""
Local cQry   := ""

Default lAmarr := .F.

cQry1 := "SELECT COUNT(*) A5COUNT "
cQry2 := "SELECT * "
cQry += "FROM "+RetSqlName("SA5")+" SA5 "
cQry += "WHERE SA5.D_E_L_E_T_ != '*' "
cQry += "      AND SA5.A5_FILIAL  = '"+xFilial("SA5")+"' "
cQry += "      AND SA5.A5_FORNECE = '"+SA2->A2_COD+"' "
cQry += "      AND SA5.A5_LOJA    = '"+SA2->A2_LOJA+"' "
cQry += "      AND SA5.A5_CODPRF  = '"+cProduto+"' "

If Select("Qry") != 0
	Qry->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry1+cQry),"Qry",.F.,.T.)

If Select("SA5Query") != 0
	SA5Query->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry2+cQry),"SA5Query",.F.,.T.)

If !lAmarr
	If Qry->(!Eof())
		If Qry->A5COUNT > 1
			cRet := GetPrdTra("SA5Query")
		EndIf
	EndIf
EndIf

If Empty(cRet)
	//Criei Temporario pois nao existe esse indice no dicionario
	//Estarei criando um indice fixo e utilizando-o aqui.
	IndRegua("SA5",cIndex,"A5_FILIAL+A5_FORNECE+A5_LOJA+A5_CODPRF")
	If SA5->(dbSeek(xFilial("SA5") + SA2->A2_COD + SA2->A2_LOJA + cProduto))
		cRet := SA5->A5_PRODUTO
	Endif
EndIf

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfItPed    บAutor  ณEliandro Cardoso    บ Data ณ  09/13/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que busca o n๚mero do pedido de compra correspondenteบฑฑ
ฑฑบ          ณaos pedidos marcados.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fItPed(cPedidos, cCod, nQtdNF)
**********************************************
Local cQuery := ""
Local aRet   := {}
Local nQtdTot:= nQtdNF
Local nQtdTmp:= 0

cQuery := "SELECT C7_NUM, C7_ITEM, C7_QUANT, C7_DATPRF, C7_CC, C7_TOTAL, C7_PRECO, C7_VLDESC "
cQuery += "FROM " + RetSqlName("SC7") + " SC7 "
cQuery += "WHERE "
cQuery += "(C7_FILENT = '"+xFilial("SC7")+"' OR C7_FILENT = ' ') AND "
cQuery += "(C7_QUANT-C7_QUJE-C7_QTDACLA)>0 AND "
cQuery += " C7_RESIDUO=' ' AND "
cQuery += "C7_TPOP<>'P' AND "
cQuery += " C7_NUM+C7_ITEM IN " + FormatIn(cPedidos,";")
cQuery += " AND C7_PRODUTO = '" + cCod + "' AND "

If SuperGetMV("MV_RESTNFE")=="S"
	cQuery += "C7_CONAPRO<>'B' AND "
EndIf

cQuery += "SC7.D_E_L_E_T_ = ' '"
cQuery += "ORDER BY C7_DATPRF, C7_NUM, C7_ITEM "

if Select("QRY") <> 0
	QRY->(dbCloseArea())
Endif

TCQuery cQuery Alias "QRY" New

While QRY->(!EOF()).and. nQtdTot > 0
	
	if QRY->C7_QUANT < nQtdTot
		nQtdTmp := QRY->C7_QUANT
		nQtdTot := nQtdTot - nQtdTmp
	Else
		//nQtdTmp := nQtdTot
		nQtdTmp := QRY->C7_QUANT
		nQtdTot := 0
	Endif
	aadd(aRet,{QRY->C7_NUM, QRY->C7_ITEM,nQtdTmp,QRY->C7_TOTAL,QRY->C7_PRECO,QRY->C7_VLDESC})
	QRY->(dbSkip())
EndDo

if nQtdTot > 0 .and. Len(aRet) > 0
	//aRet[Len(aRet)][3] += nQtdTot
Endif

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPCOD2    บAutor  ณEliandro Cardoso    บ Data ณ  09/14/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGatilho do campo TP_COD2 para alimentar o campo TP_DESC2.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function TPCOD2()
**********************
Local cCod := &(ReadVar())
Local nPDesc2 := aScan(oGResumo:aHeader,{|x| x[2] == "TP_DESC2"})
SB1->(dbSetOrder(1))
if SB1->(dbSeek(xFilial("SB1") + cCod))
	oGResumo:aCols[oGResumo:oBrowse:nAt][nPDesc2] := SB1->B1_DESC
Else
	oGResumo:aCols[oGResumo:oBrowse:nAt][nPDesc2] := CriaVar("B1_DESC",.F.)
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaSA5  บAutor  ณEliandro Cardoso    บ Data ณ  09/14/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava amarracao Produto x Fornecedor.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaSA5(aCampos)
*********************************
Local aAuto := {}
Local i
Local nPCod1 := aScan(oGResumo:aHeader,{|x| x[2] == "TP_COD1"})
Local nPCod2 := aScan(oGResumo:aHeader,{|x| x[2] == "TP_COD2"})
Local aAreaB1 := SB1->(GetArea())

SB1->(DbSetOrder(1))
For i := 1 to Len(oGResumo:aCols)
	SA5->(dbSetOrder(1))
	If !SA5->(dbSeek(xFilial("SA5") + SA2->A2_COD + SA2->A2_LOJA + oGResumo:aCols[i][nPCod2]))
		If !Empty(oGResumo:aCols[i][nPCod2])
			RecLock("SA5",.T.)
			SA5->A5_FILIAL  := xFilial("SA5")
			SA5->A5_FORNECE := SA2->A2_COD
			SA5->A5_LOJA    := SA2->A2_LOJA
			SA5->A5_NOMEFOR := SA2->A2_NOME
			SA5->A5_PRODUTO := oGResumo:aCols[i][nPCod2]
			
			If SB1->(DbSeek(xFilial("SB1")+SA5->A5_PRODUTO))
				SA5->A5_NOMPROD:= SB1->B1_DESC
			EndIf
			SA5->A5_CODPRF := oGResumo:aCols[i][nPCod1]
			SA5->(MsUnLock())
		EndIf
	Endif
Next i

RestArea(aAreaB1)

oResumo:End()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfAllMark  บAutor  ณEliandro Cardoso    บ Data ณ  09/14/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca/Desmarca todos os itens do browse.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fAllMark()
**************************
Local lMarca
Local nRecno := TRBPC->(RECNO())
TRBPC->(dbGoTop())
lMarca := Empty(TRBPC->TR_OK)
While TRBPC->(!EOF())
	RecLock("TRBPC",.F.)
	if lMarca
		TRBPC->TR_OK := cMarca
	Else
		TRBPC->TR_OK := " "
	Endif
	TRBPC->(MsUnLock())
	TRBPC->(dbSkip())
EndDo
TRBPC->(dbGoTo(nRecno))
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfDir      บAutor  ณMicrosiga           บ Data ณ  09/14/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o diretorio do arquivo.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fDir(cArquivo)
******************************
Local i
Local cTmp := ""
Local cRet := ""
For i := 1 to Len(cArquivo)
	if SubStr(cArquivo,i,1) == "\" .OR. SubStr(cArquivo,i,1) == "/"
		cRet += cTmp +SubStr(cArquivo,i,1)
		cTmp := ""
	Else
		cTmp +=SubStr(cArquivo,i,1)
	Endif
Next i

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTRAREC    บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecebe email e salva na pasta                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function TRAREC()
**********************
Local oServer  := NIL
Local oMessage := NIL

Local nNumMsg  := 0
Local nTam     := 0
Local nI       := 0

Local cNameAtt := ""
Local cPath    := ""
Local X
//Cria uma nova conexใo, agora de POP
oServer := TMailManager():New()
oServer:Init("mail.vedamotors.com.br","","importador.xml@vedamotors.com.br","import1020@@",110,0)

If oServer:SetPopTimeOut(60) != 0
	Conout("RECEBIMENTO DE EMAIL: Falha ao setar time!")
	Return .F.
EndIf

If oServer:PopConnect() != 0
	Conout("RECEBIMENTO DE EMAIL: Falha ao conectar!")
	Return .F.
EndIf

//Quantidade de mensagens
oServer:GetNumMsgs(@nNumMsg)
nTam := nNumMsg

For nI := 1 To nTam
	// INICIA O OBJETO
	oMessage := tMailMessage():new()
	//Limpa o objeto da mensagem
	oMessage:Clear()
	//Recebe a mensagem do servidor
	oMessage:Receive( oServer, nI )
	
	For x := 1 To oMessage:GetAttachCount()
		cNameAtt := oMessage:GetAttachInfo(x)[1]
		cPath    := cXMLPath+AllTrim(Str(x))+AllTrim(cNameAtt)
		If !Empty(cNameAtt)
			oMessage:SaveAttach(x,cPath)
		Else
			oMessage:SaveAttach(x,cPath+AllTrim(StrTran(Time(),":",""))+".xml")
		EndIf
	Next x
	
	oMessage:SetConfirmRead(.T.)
	oServer:DeleteMsg(nI)
Next nI

//Desconecta do servidor POP
oServer:POPDisconnect()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfImpXML   บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca o XML e grava na tabela ZF1 e ZD1                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fImpXML(lJob)
***************************
Local aFiles   := {}
Local cArquivo := ""
Local i
Private oXML
Private oBkpXml

Private lNaoApaga := .F.

Private cXMLPath := "D:\TOTVS\Protheus\Protheus_Data\arqxml\enviados\"
Private cImpPath := "\arqxml\enviados\"
Private cLidPath := "\arqxml\lidos\"

Default lJob := .T.

If lJob
	RpcSetType(3)
	RPCSetEnv("01","01")
EndIf

U_TRAREC()

aFiles := Directory(cImpPath+"*.*")

//if Len(aFiles) <= 0
//	Aviso("Aviso","Sem registros para importar!",{"Ok"})
//endIf

For i := 1 To Len(aFiles)
	cArquivo := AllTrim(cImpPath+aFiles[i,1])
	If fValXML(cArquivo, @oXML, @oBkpXml)
		//Grava na tabela de importa็ใo
		If GravaImpNF(@oXML, cArquivo)	
			FRENAME(cArquivo, AllTrim(cLidPath+aFiles[i,1]),nil) 		
//			FErase(cArquivo)
		EndIf
	ElseIf !lNaoApaga
		FRENAME(cArquivo, AllTrim(cLidPath+aFiles[i,1]),nil)
	EndIf
	lNaoApaga := .F.
Next i

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaImpNFบAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava Importa็ใo nas tabelas ZF1 e ZD1                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GravaImpNF(oXML,cArquivo)
*****************************************
Local aItXml   	:= {}
Local aCabAuto 	:= {}
Local aIteAuto 	:= {}
Local aLinha   	:= {}
Local cCod     	:= {}
Local i, j
Local aItPed   	:= {}
Local aLinBkp  	:= {}
Local cPedidos 	:= ""
Local cNumDoc  	:= ""
Local cSerieDoc	:= ""
Local cDir 		:= fDir(cArquivo)
Local lOk       := .F.
Local cAdicionais
Local cCNPJFor  := ""
Local dDtEmiss
Local cXml      := ""
Local cChvNfe   := ""
Local cCnpjDes  := ""
Local cNomeFor  := ""
Local cCidFor   := ""
Local cEstFor   := ""
Local cEspecie  := "SPED"

Local aItenDiv  := {}
Local cStsDiv   := ""
Local cNumPC    := ""
Local cNumIt    := ""

Local cQry      := ""

Private aItXml1   := {}

Private oDetPC

If Type("oXml:_INFNFE") == "U"
	Return .T.
EndIf

cNumDoc  := Padl(oXml:_INFNFE:_IDE:_NNF:TEXT,TamSx3("F1_DOC")[1],"0")
cSerie   := Padr(AllTrim(oXml:_INFNFE:_IDE:_SERIE:TEXT),TamSx3("F1_SERIE")[1])
cCNPJFor := AllTrim(oXml:_INFNFE:_EMIT:_CNPJ:TEXT)
If Type("oXml:_INFNFE:_IDE:_DEMI") != "U"
	dDtEmiss := SToD(StrTran(oXml:_INFNFE:_IDE:_DEMI:TEXT,"-",""))
ElseIf Type("oXml:_INFNFE:_IDE:_DHEMI:TEXT") != "U"
	dDtEmiss := SToD(StrTran(oXml:_INFNFE:_IDE:_DHEMI:TEXT,"-",""))
EndIf
cXml     := XMLSaveStr(oBkpXml, .T.)
cChvNfe  := SubStr(oXml:_INFNFE:_ID:TEXT,4)
cCnpjDes := oXml:_INFNFE:_DEST:_CNPJ:TEXT
cNomeFor := oXml:_INFNFE:_EMIT:_XNOME:TEXT
cCidFor  := oXml:_INFNFE:_EMIT:_ENDEREMIT:_XMUN:TEXT
cEstFor  := oXml:_INFNFE:_EMIT:_ENDEREMIT:_UF:TEXT

If Type("oXml:_INFNFE:_INFADIC") != "U"
	oAdic := XmlChildEx(oXml:_INFNFE:_INFADIC,  "_INFCPL")
	
	If Type("oAdic") <> 'O'
		oAdic := XmlChildEx(oXml:_INFNFE:_INFADIC,  "_INFADFISCO")
	EndIf
	If Type("oAdic") == 'O'
		cAdicionais := oAdic:TEXT
	EndIf
EndIf

//Posiciona no fornecedor
SA2->(DbSetOrder(3))
If !SA2->(DbSeek(xFilial("SA2")+cCNPJFor))
	Return .T.
EndIf

//Verifica se a nota fiscal jแ estแ digitada no sistema
/*
ZF1->(dbSetOrder(2))
If ZF1->(dbSeek(xFilial("ZF1") + cNumDoc + cSerie + SA2->A2_COD + SA2->A2_LOJA))
FErase(cArquivo)
Return
Endif
*/
cQry := "SELECT * "
cQry += "FROM "+RetSqlName("ZF1")+" ZF1 "
cQry += "WHERE ZF1.D_E_L_E_T_ != '*' "
cQry += "      AND ZF1.ZF1_FILIAL  = '"+xFilial("ZF1")+"' "
cQry += "      AND ZF1.ZF1_DOC     = '"+cNumDoc+"' "
cQry += "      AND ZF1.ZF1_SERIE   = '"+cSerie+"' "
cQry += "      AND ZF1.ZF1_FORNEC  = '"+SA2->A2_COD+"' "
cQry += "      AND ZF1.ZF1_LOJA    = '"+SA2->A2_LOJA+"' "

If Select("Qry") != 0
	Qry->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),"Qry",.F.,.T.)

If Qry->(!Eof())
	FErase(cArquivo)
	Return
EndIf

SC7->(dbSetOrder(1)) // C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN

Begin Transaction

RecLock("ZF1",.T.)
ZF1->ZF1_FILIAL := xFilial("ZF1")
ZF1->ZF1_DOC    := cNumDoc
ZF1->ZF1_SERIE  := Padl(cSerie,3,"0")
ZF1->ZF1_FORNEC := SA2->A2_COD
ZF1->ZF1_LOJA   := SA2->A2_LOJA
ZF1->ZF1_TIPO   := "N"
ZF1->ZF1_FORMUL := "N"
ZF1->ZF1_EMISSA := dDtEmiss
ZF1->ZF1_ESPECI := cEspecie
ZF1->ZF1_XML    := cXml
ZF1->ZF1_CHVNFE := cChvNfe
ZF1->ZF1_STATUS := "N"
ZF1->ZF1_CGCDES := cCnpjDes
ZF1->ZF1_FILNFE := BuscaFil(ZF1->ZF1_CGCDES)
ZF1->ZF1_A2NOME := cNomeFor
ZF1->ZF1_CGCFOR := cCNPJFor
ZF1->ZF1_CIDFOR := cCidFor
ZF1->ZF1_ESTFOR := cEstFor
ZF1->ZF1_INFADD := cAdicionais

ZF1->(MsUnLock())

//------------------------------+
//Primeira posicao ้ o cabecalho|
//------------------------------+
aAdd(aItenDiv,{ZF1->ZF1_FILNFE,cNumDoc,cSerie,ZF1->ZF1_FORNEC,ZF1->ZF1_LOJA})

//Carrega Array dos Itens
aItXml1 := oXml:_INFNFE:_DET

IF ( ValType( aItXml1 ) <> "A" )//A variแvel deve estar entre aspas
	aItXml1 := {}
	aadd(aItXml1,oXml:_INFNFE:_DET)
Endif

For i := 1 to Len(aItXml1)
	
	RecLock("ZD1",.T.)
	ZD1->ZD1_FILIAL := xFilial("ZD1")
	ZD1->ZD1_ITEM   := StrZero(i,3)
	ZD1->ZD1_COD    := aItXml1[i]:_PROD:_CPROD:TEXT
	ZD1->ZD1_DESCOD := aItXml1[i]:_PROD:_XPROD:TEXT
	ZD1->ZD1_QUANT  := Val(aItXml1[i]:_PROD:_QCOM:TEXT)
	ZD1->ZD1_VUNIT  := Val(aItXml1[i]:_PROD:_VUNCOM:TEXT)
	ZD1->ZD1_TOTAL  := Val(aItXml1[i]:_PROD:_VPROD:TEXT)
	If Type("aItXml1[i]:_PROD:_VDESC:TEXT") != "U"
		ZD1->ZD1_VALDES := Val(aItXml1[i]:_PROD:_VDESC:TEXT)
	EndIf
	ZD1->ZD1_SERVIC := CriaVar("D1_SERVIC",.F.)
	ZD1->ZD1_FORNEC := SA2->A2_COD
	ZD1->ZD1_LOJA   := SA2->A2_LOJA
	ZD1->ZD1_CGCDES := oXml:_INFNFE:_EMIT:_CNPJ:TEXT
	ZD1->ZD1_DOC    := cNumDoc
	ZD1->ZD1_SERIE  := Padl(cSerie,3,"0")
	ZD1->ZD1_UM     := aItXml1[i]:_PROD:_UCOM:TEXT
		
	//-----------------+
	//Pedido de compra |
	//-----------------+
	cNumPC  := ""
	cNumIt  := ""
	cStsDiv := ""
	
	oDetPC := aItXml1[i]
	
	If Type("oDetPC:_PROD:_XPED") != "U"
		cNumPC := StrZero(Val(oDetPC:_PROD:_XPED:TEXT),TamSX3("C7_NUM")[1])
	EndIf
	If Type("oDetPC:_PROD:_NITEMPED") != "U"
		cNumIt := StrZero(Val(oDetPC:_PROD:_NITEMPED:TEXT),TamSX3("C7_ITEM")[1])
	EndIf
	
	If Empty(cNumPC) .Or. Empty(cNumIt)
		cStsDiv := "1" //PC nใo informado
	EndIf
	
	If SC7->(dbSeek(ZF1->ZF1_FILNFE+cNumPC+cNumIt)) .And. !Empty(cNumPC) .And. !Empty(cNumIt)
		ZD1->ZD1_PEDIDO := cNumPC
		ZD1->ZD1_ITEMPC := cNumIt
		
		If (SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA) < ZD1->ZD1_QUANT
			cStsDiv := "3" //Quantidade diferente do pedido de compra
		EndIf
		
		If SC7->C7_PRECO != ZD1->ZD1_VUNIT
			cStsDiv := "4" //Preco diferente do pedido de compra
		EndIf
	ElseIf !Empty(cNumPC) .And. !Empty(cNumIt)
		cStsDiv := "2" //Pedido nใo encontrado
	EndIf
	
	ZD1->(MsUnLock())
	
	lOk := .T.
	
	//------------------+
	//Itens divergentes |
	//------------------+
	If !Empty(cStsDiv)
		
		RecLock("ZF1",.F.)
		ZF1->ZF1_STATUS := cStsDiv
		ZF1->(MsUnLock())
		
		aAdd(aItenDiv,{cStsDiv,;
		ZD1->ZD1_COD,;
		ZD1->ZD1_DESCOD,;
		ZD1->ZD1_QUANT,;
		ZD1->ZD1_VUNIT,;
		ZD1->ZD1_TOTAL,;
		cNumPC,;
		cNumIt,;
		Iif(!(cStsDiv $ "1,2"),SC7->C7_PRODUTO,""),;
		Iif(!(cStsDiv $ "1,2"),SC7->C7_DESCRI,""),;
		Iif(!(cStsDiv $ "1,2"),SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA,0),;
		Iif(!(cStsDiv $ "1,2"),SC7->C7_PRECO,0)})
	EndIf
	
Next i

End Transaction

//------------------------------------------+
//Envia o e-mail sobre a divergencia no XML |
//------------------------------------------+
If Len(aItenDiv) >= 2
	//fSendEmail(aItenDiv) //ATE A ROTINA ESTIVER VALIDADA VAI FICAR FORA
EndIf

Return lOk


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณT992Atu   บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza browse dos itens                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function T992Atu()
***********************
Local cChvPesq := ""
Local i
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_FILIAL",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_FORNEC",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_LOJA",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_CGCDES",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_DOC",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_SERIE",oGetTop:aHeader)]

oGetRod:aCols := {}

ZD1->(DbSetOrder(1))
ZD1->(DbSeek(cChvPesq))
While ZD1->(!Eof()) .And. ZD1->(ZD1_FILIAL+ZD1_FORNEC+ZD1_LOJA+ZD1_CGCDES+ZD1_DOC+ZD1_SERIE) == cChvPesq
	
	aAdd(oGetRod:aCols,Array(Len(oGetRod:aHeader)+1))
	For i := 1 To Len(aHeaD1)
		oGetRod:aCols[Len(oGetRod:aCols),i] := ZD1->(FieldGet(FieldPos(oGetRod:aHeader[i,2])))
	Next i
	oGetRod:aCols[Len(oGetRod:aCols),Len(oGetRod:aHeader)+1]:=.F.
	
	ZD1->(DbSkip())
EndDo

oGetRod:oBrowse:Refresh()

//Informa็๕es da NFe
ZF1->(DbSetOrder(1))
If ZF1->(DbSeek(cChvPesq))
	cA2Nome  := ZF1->ZF1_A2NOME
	cA2Cgc   := ZF1->ZF1_CGCFOR
	cA2Mun   := ZF1->ZF1_CIDFOR
	cA2Est   := ZF1->ZF1_ESTFOR
	cIndDD   := ZF1->ZF1_INFADD
EndIf

SA2->(dbSetOrder(3))
If SA2->(dbSeek(xFilial("SA2") + cA2Cgc))
	lForEnc := .T.
EndIf

nLinGD := oGetTop:oBrowse:nAt
oGetTop:oBrowse:Refresh()

oA2Nome:Refresh()
oA2CGC:Refresh()
oA2MUNEST:Refresh()
oInfAdd:Refresh()

Return

Static Function BuscaFil(cCgc)
******************************
Local cCodFil := ""
Local aAreaSM0 := SM0->(GetArea())

SM0->(DbGotop())
While SM0->(!Eof())
	
	If AllTrim(SM0->M0_CGC) == AllTrim(cCgc)
		cCodFil := SM0->M0_CODFIL
		Exit
	EndIf
	
	SM0->(DbSkip())
EndDo

RestArea(aAreaSM0)

Return cCodFil

Static FU
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณT992IncForบAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณIncluir fornecedor                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function T992IncFor()
****************************
Local aParam := {}
Private cCadastro := "Inclui Fornecedor"
Private INCLUI    := .T.

AxInclui("SA2",1,Nil,,"U_TraFor992",,"A020TudoOk()",.F.,,,,,,.T.,,,,,)

Return

User Function TraFor992()
*************************
Local cChvPesq := ""

cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_FILIAL",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_FORNEC",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_LOJA",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_CGCDES",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_DOC",oGetTop:aHeader)]
cChvPesq += oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_SERIE",oGetTop:aHeader)]

ZF1->(DbSetOrder(1))
If ZF1->(DbSeek(cChvPesq))
	M->A2_NOME := ZF1->ZF1_A2NOME
	M->A2_CGC  := ZF1->ZF1_CGCFOR
	U_CpoRunAll(1,,,"A2_CGC")
	M->A2_EST  := ZF1->ZF1_ESTFOR
	M->A2_MUN  := ZF1->ZF1_CIDFOR
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTRAGetPC  บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeleciona pedido de compra                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TRAGetPC(aCampos)
*********************************
Local oPC
Local oFont   := TFont():New("TIMES NEW ROMAN",09,22)
Local oFont2  := TFont():New("ARIAL",08,16)
Local lRet    := .F.
Local aHeader := {}
Local aCols   := {}
Local cCombo  := Space(1)
Local aIndex  := {"1-Pedido" , "2-Produto"}
Local aCampos := {}

Local cUmXML  := ""
Local cUM	  := ""
Local cSegum  := ""
Local cTpConv := ""
Local aDadosQtd := {}

Private oMark

Private nTotal  := 0
Private nTotNf  := GetVlrTot()

//---------------+
//Campos da GRID |
//---------------+
SX3->(DbSetOrder(2))

SX3->(dbSeek("D1_PEDIDO"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"U_fXMLVld(2)",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",SX3->X3_VLDUSER})
//aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"U_fXMLVld(2)",SX3->X3_Usado,SX3->X3_TIPO,"XMLPC",SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",SX3->X3_VLDUSER})

SX3->(dbSeek("D1_ITEMPC"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"U_fXMLVld(1,M->D1_ITEMPC)",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",SX3->X3_VLDUSER})

SX3->(dbSeek("D1_COD"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("D1_QUANT"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("D1_VUNIT"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("D1_TOTAL"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("D1_VALDESC"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("B1_DESC"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("D1_UM"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,"SAH",SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,"A",SX3->X3_VLDUSER})

aAdd(aCampos,"D1_PEDIDO")
aAdd(aCampos,"D1_ITEMPC")

//+-----------------------+
//|Produto x Fornecedor   |
//+-----------------------+
U_fA5PrdF()

//-----------------+
//Carrega o aCols  |
//-----------------+   
SA5->(DbSetOrder(14))
SC7->(DbSetOrder(1))
ZD1->(DbSetOrder(1))
SB1->(DbSetOrder(1))
ZD1->(DbSeek(ZF1->(ZF1_FILIAL+ZF1_FORNEC+ZF1_LOJA+ZF1_CGCDES+ZF1_DOC+ZF1_SERIE)))
While ZD1->(!Eof()) .And. ZD1->(ZD1_FILIAL+ZD1_FORNEC+ZD1_LOJA+ZD1_CGCDES+ZD1_DOC+ZD1_SERIE) == ZF1->(ZF1_FILIAL+ZF1_FORNEC+ZF1_LOJA+ZF1_CGCDES+ZF1_DOC+ZF1_SERIE)
	
	aAdd(aCols,Array(Len(aHeader)+1))
	aCols[Len(aCols),gdFieldPos("D1_QUANT"   ,aHeader)] := ZD1->ZD1_QUANT
	aCols[Len(aCols),gdFieldPos("D1_VUNIT"   ,aHeader)] := ZD1->ZD1_VUNIT
	aCols[Len(aCols),gdFieldPos("D1_TOTAL"   ,aHeader)] := ZD1->ZD1_TOTAL
	aCols[Len(aCols),gdFieldPos("D1_VALDESC" ,aHeader)] := ZD1->ZD1_VALDES
	aCols[Len(aCols),gdFieldPos("D1_PEDIDO"  ,aHeader)] := ZD1->ZD1_PEDIDO
	aCols[Len(aCols),gdFieldPos("D1_ITEMPC"  ,aHeader)] := ZD1->ZD1_ITEMPC
	aCols[Len(aCols),gdFieldPos("B1_DESC"    ,aHeader)] := ZD1->ZD1_DESCOD	
		                                                
	//----------------------------------------+
	//Busca a unidade de medida do fornecedor |
	//----------------------------------------+
	If SA5->(dbSeek(xFilial("SA5") + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA + ZD1->ZD1_COD))
		If SA5->A5_UMNFE == "2"
			aCols[Len(aCols),gdFieldPos("D1_UM"      ,aHeader)] := UPPER(Posicione("SB1",1,xFilial("SB1")+SA5->A5_PRODUTO,"B1_SEGUM"))
		ElseIf SA5->A5_UMNFE == "1" .Or. Empty(SA5->A5_UMNFE)
			aCols[Len(aCols),gdFieldPos("D1_UM"      ,aHeader)] := UPPER(Posicione("SB1",1,xFilial("SB1")+SA5->A5_PRODUTO,"B1_UM"))
		Else
			aCols[Len(aCols),gdFieldPos("D1_UM"      ,aHeader)] := UPPER(ZD1->ZD1_UM)
		EndIf				
		
		If SA5->A5_TIPCONV == "M"
			aCols[Len(aCols),gdFieldPos("D1_QUANT"   ,aHeader)] := SA5->A5_CONV*ZD1->ZD1_QUANT
		ElseIf SA5->A5_TIPCONV == "D"
			aCols[Len(aCols),gdFieldPos("D1_QUANT"   ,aHeader)] := ZD1->ZD1_QUANT/SA5->A5_CONV
		EndIf		
	Else
		aCols[Len(aCols),gdFieldPos("D1_UM"      ,aHeader)] := UPPER(ZD1->ZD1_UM)
		If SC7->(DbSeek(xFilial("SC7")+ZD1->ZD1_PEDIDO+ZD1->ZD1_ITEMPC))
			cUmXML  := ZD1->ZD1_UM
			cUM	    := Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"B1_UM")
			cSegum  := Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"B1_SEGUM")
			cTpConv := Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"B1_TIPCONV")
			
			aDadosQtd := fRetConv(cUmXML,cUM,cSegum,cTpConv,ZD1->ZD1_QUANT,ZD1->ZD1_TOTAL)
			If Len(aDadosQtd) != 0
				
				If aDadosQtd[1] == "1"
					nQtdConv := aDadosQtd[2]
				ElseIf aDadosQtd[1] == "2"
					nQtdConv := aDadosQtd[4]
				EndIf
				
				//If nQtdConv <= (SC7->C7_QUANT-SC7->C7_QUJE-SC7->C7_QTDACLA)*/						
				aCols[Len(aCols),gdFieldPos("D1_QUANT"   ,aHeader)] := nQtdConv//SC7->C7_QUANT-SC7->C7_QUJE-SC7->C7_QTDACLA
				//EndIf
			EndIf
		EndIf		
	EndIf
		
	If SC7->(DbSeek(xFilial("SC7")+ZD1->ZD1_PEDIDO+ZD1->ZD1_ITEMPC))
		aCols[Len(aCols),gdFieldPos("D1_COD"     ,aHeader)] := SC7->C7_PRODUTO
	EndIf
				
	aCols[Len(aCols),gdFieldPos("D1_VUNIT"   ,aHeader)] := ZD1->ZD1_TOTAL/aCols[Len(aCols),gdFieldPos("D1_QUANT"   ,aHeader)]
	
	aCols[Len(aCols),Len(aHeader)+1] := .F.
	
	ZD1->(DbSkip())
EndDo

Define MSDialog oPC Title "Seleciona os Pedidos de Compra" FROM 1,1 TO 450,900 PIXEL OF oMainWnd

@ 05,010 Say oFornece2 Var "("+SA2->A2_Cod+"-"+SA2->A2_Loja+")  "+SA2->A2_Nome Of oPC PIXEL Size 350,12 Color CLR_HBLUE ; oFornece2:oFont:=oFont2

//---------------------------+
//Tabela com os itens do XML |
//---------------------------+
oDados := MsNewGetDados():New(020,003,190,445,GD_UPDATE,,,,aCampos,,,,,,oPC,aHeader,aCols)

//@ 195,010 Say oTotal1 Var "Valor PC" Of oPC PIXEL Size 60,13 ; oTotal1:oFont:=oFont
//@ 206,010 Say oTotal2 Var AllTrim(Transf(nTotal,"@E 999,999,999,999.99")) Of oPC PIXEL Size 100,13 Color CLR_HBLUE ; oTotal2:oFont:=oFont

@ 195,010 Say oTotQtd1 Var "Total NF" Of oPC PIXEL Size 60,13 ; oTotQtd1:oFont:=oFont
@ 206,010 Say oTotQtd2 Var AllTrim(Transf(nTotNf,"@E 999,999,999,999.99")) Of oPC PIXEL Size 100,13 Color CLR_HBLUE ; oTotQtd2:oFont:=oFont

cPesquisa := Space(20)

TButton():New(202,375,"Ok"        ,oPC, {|| fRetVld(@lRet,@oPC,1)},30,12,,,,.T.)
TButton():New(202,410,"Fechar"    ,oPC, {|| fRetVld(@lRet,@oPC,2)},30,12,,,,.T.)

Activate MSDialog oPC Centered

Return lRet
            
Static Function fSetaUsed()
****************************

If oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("OK" ,oDados:aHeader)] == "S"
	oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("OK" ,oDados:aHeader)] := "N"
Else
	oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("OK" ,oDados:aHeader)] := "S"
EndIf

SysRefresh()
GetDRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfAltQtd   บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAltera quantidade do pedido de compra                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fAltQtd()
*************************
Local oAltQ
Local nQtdAtu := TRBPC->TR_QUANT

oMainWnd:ReadClientCoords()
oAltQ := msDialog():New(0,0,72,150,"Alt. Quantidade",,,.F.,,,,,oMainWnd,.T.,,,.F.)

TSay():New(04,08,{|| "Qtd.:"},oAltQ,,,,,,.T.)
TGet():New(12,08,bSetGet(nQtdAtu),oAltQ,65,08,"@E 999,999,999.99",,,,,,,.T.,,,{||.T.})
TButton():New(23,08,"&Ok",oAltQ,{|| oAltQ:End()},20,10,,,,.T.)

Activate msDialog oAltQ Centered

If Empty(TRBPC->TR_OK)
	RecLock("TRBPC",.F.)
	TRBPC->TR_QUANT  := nQtdAtu
	TRBPC->TR_ValTot := TRBPC->TR_ValUni*nQtdAtu
	TRBPC->TR_VlDesc := TRBPC->TR_VlDesc/nQtdAtu
	TRBPC->(MsUnLock())
	
	oTotal2:Refresh()
	oTotQtd2:Refresh()
	SysRefresh()
	
	oMark:oBrowse:Refresh()
Else
	Aviso("Aten็ใo","Nใo marcar o item para alterar quantidade!",{"Ok"})
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณfunPesquisaบAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.   ณ Efetua busca do numero do esso card no arq. temporario       บฑฑ
ฑฑฬออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso     ณ AP5                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function funPesquisa(cCombo,cString)
******************************************
Local cNomArq := ""
Local cOpcao := SubStr(cCombo,1,1)

cNomArq := CriaTrab(, .F.)

//Realiza a pesquisa no acols do objeto passado pelo parametro
If cOpcao == "1"
	IndRegua("TRBPC",cNomArq,"TR_Num",,,"Selecionando Registros...")
	TRBPC->(dbSeek(cString,.T.))
ElseIf cOpcao == "2"
	IndRegua("TRBPC",cNomArq,"TR_Cod",,,"Selecionando Registros...")
	TRBPC->(dbSeek(cString,.T.))  	
ElseIf cOpcao == "3"
	IndRegua("TRBPC",cNomArq,"TR_Descri",,,"Selecionando Registros...")
	TRBPC->(dbSeek(cString,.T.))  		
EndIf

oMark:oBrowse:Refresh()

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuBrowse บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.   ณ Reponsavel em mostrar o total selecionado                    บฑฑ
ฑฑฬออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso     ณ AP5                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuBrowse
*************************
// Atualiza a totalizacao

RecLock("TRBPC")
If Empty(TRBPC->TR_OK)
	lMarca:=.t.
	TRBPC->TR_OK := cMarca
Else
	lMarca:=.f.
	TRBPC->TR_OK := Space(2)
End
msUnLock("TRBPC")

If ! lMarca
	nTotal  -= TRBPC->TR_ValTot - TRBPC->TR_VlDesc
Else
	nTotal  += TRBPC->TR_ValTot - TRBPC->TR_VlDesc
End

oTotal2:Refresh()
oTotQtd2:Refresh()
SysRefresh()

oMark:oBrowse:Refresh()
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณfInvertMarcบAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.   ณ Efetua a inversใo de marca็ใo dos registros                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fInvertMarc
***************************
Local nRecTmp := TRBPC->(RecNo())

TRBPC->(dbGotop())
While TRBPC->(!Eof())
	RecLock("TRBPC")
	If Empty(TRBPC->TR_OK)
		lMarca:=.t.
		TRBPC->TR_OK := cMarca
	Else
		lMarca:=.f.
		TRBPC->TR_OK := Space(2)
	End
	msUnLock("TRBPC")
	
	If ! lMarca
		nTotal  -= TRBPC->TR_ValTot - TRBPC->TR_VlDesc
	Else
		nTotal  += TRBPC->TR_ValTot - TRBPC->TR_VlDesc
	End
	
	TRBPC->(dbSkip())
End
TRBPC->(dbGoto(nRecTmp))

oTotal2:Refresh()
oTotQtd2:Refresh()
SysRefresh()

oMark:oBrowse:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfRetVld   บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a amarracao do pedido de compra com os itens do XML  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetVld(lRet,oPC,nAcao)
***************************************
Local cCodPC  := ""
Local nQuant  := ""
Local cItemPC := ""
Local x
If nAcao == 1
	
	nTotal := 0
	lRet   := .T.
	For x := 1 To Len(oDados:aCols)
		
		cCodPC  := oDados:aCols[x,gdFieldPos("D1_PEDIDO" ,oDados:aHeader)]
		nQuant  := oDados:aCols[x,gdFieldPos("D1_QUANT"  ,oDados:aHeader)]
		cItemPC := oDados:aCols[x,gdFieldPos("D1_ITEMPC" ,oDados:aHeader)]
		
		If Empty(oDados:aCols[x,gdFieldPos("D1_COD" ,oDados:aHeader)])
			Aviso("Aten็ใo","Favor informar o codigo do produto!",{"Ok"})
			lRet := .F.		
		ElseIf SC7->(DbSeek(xFilial("SC7")+cCodPC+cItemPC))
			nTotal += (nQuant*SC7->C7_PRECO)		
		Else
			Aviso("Aten็ใo","Favor informar o pedido para o item "+AllTrim(Str(x))+"!",{"Ok"})
			lRet := .F.
		EndIf
	Next x
	
	If lRet
		If (GetVlrTot()-SuperGetMV("LV_MXMLME",,0.5)) >= nTotal .And. (GetVlrTot()+SuperGetMV("LV_MXMLME",,0.5)) <= nTotal
			Aviso("Aten็ใo","Valor da NF diferente do Pedido de compra!",{"Ok"})
			lRet := .F.
		Else
			lRet := .T.
			Close(oPC)
		EndIf
	EndIf
ElseIf nAcao == 2
	lRet := .F.
	Close(oPC)
EndIf

Return

Static Function GetVlrTot()
***************************
Local nTotal := 0
Local aAreaD1 := ZD1->(GetArea())
Local aAreaF1 := ZF1->(GetArea())

ZD1->(DbSetOrder(1))
ZD1->(DbSeek(ZF1->(ZF1_FILIAL+ZF1_FORNEC+ZF1_LOJA+ZF1_CGCDES+ZF1_DOC+ZF1_SERIE)))
While ZD1->(!Eof()) .And. ZD1->(ZD1_FILIAL+ZD1_FORNEC+ZD1_LOJA+ZD1_CGCDES+ZD1_DOC+ZD1_SERIE) == ZF1->(ZF1_FILIAL+ZF1_FORNEC+ZF1_LOJA+ZF1_CGCDES+ZF1_DOC+ZF1_SERIE)
	
	nTotal += ZD1->ZD1_TOTAL - ZD1->ZD1_VALDES
	
	ZD1->(DbSkip())
EndDo

RestArea(aAreaD1)
RestArea(aAreaF1)

Return nTotal


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณT992Pesq  บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa nos cabecalhos da nota fiscal                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function T992Pesq
************************
Local oPesq
Local cCombo    := Space(1)
Local cPesquisa := Space(100)
Local nScan     := 0
Local nPosArr   := 2
Local aIndex    := {"1-Nota Fiscal" , "2-Fornecedor"}
Private aOrd 	:= {2,4}

//Monta tela de pesquisa
oMainWnd:ReadClientCoords()
//oMBMaq
oPesq := msDialog():New(0,0,057,365,"Pesquisa",,,.F.,,,,,oMainWnd,.T.,,,.F.)

TComboBox():New(10,010, bSetGet(cCombo),aIndex,70,20,oPesq,,,,,,.T.,,,)
TGet():New(10,85,bSetGet(cPesquisa),oPesq,65,08,,,,,,,,.T.,,,{||.T.})
TButton():New(10,150,"&Ok",oPesq,{|| oPesq:End()},20,10,,,,.T.)

Activate msDialog oPesq Centered

//------------------------------+
//Pesquisa na tabela temporaria |
//------------------------------+
If SubStr(cCombo,1,1) == "1"
ElseIf SubStr(cCombo,1,1) == "2"
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTra992Leg บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMostra a legenda                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function Tra992Leg()
*************************
Local aSituacoes := {}

aAdd(aSituacoes,{"BR_VERDE"    ,"Nota jแ classificada"})
aAdd(aSituacoes,{"BR_VERMELHO" ,"Nota importada e vแlidada"})
aAdd(aSituacoes,{"BR_AZUL"     ,"Gerado Pr้-Nota"})
aAdd(aSituacoes,{"BR_PRETO"    ,"Cancelada no SEFAZ"})
aAdd(aSituacoes,{"BR_BRANCO"   ,"N๚mero do PC nใo inf. na NF: Xped e Nitemped"})
aAdd(aSituacoes,{"BR_LARANJA"  ,"N๚mero do PC informado com diverg๊ncia"})
aAdd(aSituacoes,{"BR_CINZA"    ,"Quantidade divergente da solicitada no PC"})
aAdd(aSituacoes,{"BR_AMARELO"  ,"Valor unitแrio do produto com diverg๊ncia"})
//aAdd(aSituacoes,{"BR_MARRON_OCEAN","Aguardando contagem (romaneio)"})
//aAdd(aSituacoes,{"BR_VERDE_ESCURO","Contagem concluํda(romaneio)"})

BrwLegenda("Legenda","Legenda",aSituacoes)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTraVldCGC บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidar CNPJ                                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TraVldCGC(cCGC)
*******************************
Local lRet     := .T.
Local cEmpresa := SM0->M0_Codigo
Local aAreaM0  := SM0->(GetArea())

SM0->(DbGotop())
//Procura pelo cadastro em cada filial para incluir na filial atual
While SM0->(!Eof()) .And. SM0->M0_Codigo == cEmpresa
	
	If cCGC == SM0->M0_CGC
		lRet := .F.
	EndIf
	
	SM0->(dbSkip())
EndDo

RestArea(aAreaM0)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetPrdTra บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela para selecionar o codigo do produto da transzape,      บฑฑ
ฑฑบ          ณquando para o mesmo fornecedor existe 1 produto para n da   บฑฑ
ฑฑบ          ณtranszape                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetPrdTra(cAliasQry)
************************************
Local cCodPrd := ""

Local oPrd
Local oDados
Local aHeader := {}
Local aCols   := {}

aTam := TamSX3("B1_COD")  ; aAdd(aHeader,{"Codigo"     , "TP_COD1" , "", aTam[1], aTam[2], "", "๛", "C", "", ""})
aTam := TamSX3("B1_DESC") ; aAdd(aHeader,{"Descricao"  , "TP_DESC1", "@!S40", aTam[1], aTam[2], "", "๛", "C", "", ""})

(cAliasQry)->(DbGotop())
While (cAliasQry)->(!Eof())
	
	aAdd(aCols,{(cAliasQry)->A5_PRODUTO,(cAliasQry)->A5_NOMPROD,.F.})
	
	(cAliasQry)->(DbSkip())
EndDo

oMainWnd:ReadClientCoords()
oPrd := MsDialog():New(oMainWnd:nTop+125,oMainWnd:nLeft+200,oMainWnd:nBottom-200,oMainWnd:nRight-300,"Produto Fornecedor - "+AllTrim(ZD1->ZD1_DESCOD) ,,,.F.,,,,,oMainWnd,.T.,,,.F.)

oDados := MsNewGetDados():New(1,1,1,1,0,,,,,,,,,,oPrd,aHeader,aCols)
oDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

Activate MSDialog oPrd Centered On Init EnchoiceBar(oPrd,{|| cCodPrd := oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("TP_COD1",oDados:aHeader)],oPrd:End()},{|| cCodPrd := "",oPrd:End()})

Return cCodPrd

User Function fClassNf()
************************
Local cNumDoc := ZF1->ZF1_DOC//Padr(AllTrim(oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_DOC",oGetTop:aHeader)]),TamSX3("F1_DOC")[1])   //ZF1->ZF1_DOC
Local cSerie  := Padl(AllTrim(ZF1->ZF1_SERIE),3,"0")//Padr(AllTrim(oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_SERIE",oGetTop:aHeader)]),TamSX3("F1_SERIE")[1]) //ZF1->ZF1_SERIE
Local cCodFor := ZF1->ZF1_FORNEC//Padr(AllTrim(oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_FORNEC",oGetTop:aHeader)]),TamSX3("F1_FORNECE")[1])//ZF1->ZF1_FORNEC
Local cLoja   := ZF1->ZF1_LOJA//Padr(AllTrim(oGetTop:aCols[oGetTop:oBrowse:nAt,gdFieldPos("ZF1_LOJA",oGetTop:aHeader)]),TamSX3("F1_LOJA")[1])  //ZF1->ZF1_LOJA

Local lAchouNF := .F.

Private aRotina    := StaticCall(MATA103,MenuDef)
Private l103Auto   := .F.
Private aAutoCab   := {}
Private aAutoItens := {}

If ZF1->ZF1_FILNFE != SM0->M0_CODFIL
	Aviso("Aten็ใo","Filial diferente da nota importada!",{"Cancelar"})
	Return
EndIf

If !FSCConsNFe(ZF1->ZF1_CHVNFE)
	RecLock("ZF1",.F.)
	ZF1->ZF1_STATUS := "E"
	ZF1->(MsUnLock())
	Aviso("Aten็ใo","Nota cancelada no SEFAZ!",{"Ok"})
	Return .F.
EndIf

//Verifica se a nota fiscal jแ estแ digitada no sistema
SF1->(dbSetOrder(1))
lAchouNF := SF1->(dbSeek(xFilial("SF1") + cNumDoc + cSerie + cCodFor + cLoja))
If !lAchouNF
	cSerie  := ZF1->ZF1_SERIE
	lAchouNF := SF1->(dbSeek(xFilial("SF1") + cNumDoc + cSerie + cCodFor + cLoja))
EndIf

If lAchouNF 
	A103NFiscal("SF1",SF1->(Recno()),4)

	SF1->(dbSetOrder(1))
	If SF1->(dbSeek(xFilial("SF1") + cNumDoc + cSerie + cCodFor + cLoja)) .And. !Empty(SF1->F1_STATUS)
		If SF1->F1_STATUS == "A" //NF normal no sistema, entrou no estoque
			RecLock("ZF1",.F.)
			ZF1->ZF1_STATUS := "C"
			ZF1->(MsUnLock())	
			RecLock("ZF1",.F.)
		EndIf
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFSCConsNFeบAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta situacao da NFe no sefaz                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSCConsNFe(cChvNfe)
***********************************
Local cCodChv := CriaVar("F1_CHVNFE",.F.)
Local oWs
Local cIdEnt  := StaticCall(SPEDNFE,GETIDENT) //Executa static function
Local cMsg    := ""
Local lRet    := .T.
Local cCodRet := ""
Local cURL    := PadR(GetNewPar("MV_SPEDURL","http://"),250)

//Valida a NFe do fornecedor
oWs:= WsNFeSBra():New()
oWs:cUserToken   := "TOTVS"
oWs:cID_ENT      := cIdEnt
oWs:cCHVNFE      := AllTrim(cChvNfe)
oWs:_URL         := AllTrim(cURL)+"NFeSBRA.apw"

If oWs:ConsultaChaveNfe() //Executa o metodo
	
	//-----------------+
	//Pega os retornos |
	//-----------------+
	cCodRet := oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE
	
	If cCodRet $ "101/102/110/0/1/2/3/5/"
		lRet := .F.
	Else
		lRet := .T.
	EndIf
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณXViewVisu บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVisualiza danfe do fornecedor                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function XViewVisu()
*************************
Local cIdEnt     := StaticCall(SPEDNFE,GETIDENT)
Local aIndArq    := {}
Local oDanfe
Local nHRes      := 0
Local nVRes      := 0
Local nDevice
Local cFilePrint := "DANFE_"+cIdEnt+Dtos(MSDate())+StrTran(Time(),":","")
Local oSetup
Local aDevice    := {}
Local cSession   := GetPrinterSession()
Local nRet       := 0
Local oNfe
Local cErro      := ""
Local cAviso     := ""

Local aArea     := GetArea()
Local lExistNfe := .F.
Local aNota     := {"","","","","","","","","","","","","","",""}
Local cCodAutSef := ""

Private nConsNeg := 0.4 // Constante para concertar o cแlculo retornado pelo GetTextWidth para fontes em negrito.
Private nConsTex := 0.5 // Constante para concertar o cแlculo retornado pelo GetTextWidth.

If findfunction("U_DANFE_V")
	nRet := U_Danfe_v()
EndIf

AADD(aDevice,"DISCO") // 1
AADD(aDevice,"SPOOL") // 2
AADD(aDevice,"EMAIL") // 3
AADD(aDevice,"EXCEL") // 4
AADD(aDevice,"HTML" ) // 5
AADD(aDevice,"PDF"  ) // 6

nLocal       	:= If(GetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )
nOrientation 	:= If(GetProfString(cSession,"ORIENTATION","PORTRAIT",.T.)=="PORTRAIT",1,2)
cDevice     	:= GetProfString(cSession,"PRINTTYPE","SPOOL",.T.)
nPrintType      := aScan(aDevice,{|x| x == cDevice })
lAdjustToLegacy := .F. // Inibe legado de resolu็ใo com a TMSPrinter
oDanfe := FWMSPrinter():New(cFilePrint, IMP_PDF, lAdjustToLegacy, /*cPathInServer*/, .T.)

// ----------------------------------------------
// Cria e exibe tela de Setup Customizavel
// OBS: Utilizar include "FWPrintSetup.ch"
// ----------------------------------------------
//nFlags := PD_ISTOTVSPRINTER+ PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
If ( !oDanfe:lInJob )
	oSetup := FWPrintSetup():New(nFlags, "DANFE")
	// ----------------------------------------------
	// Define saida
	// ----------------------------------------------
	oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {60,60,60,60})
	oSetup:SetPropert(PD_PAPERSIZE   , 2)
	
EndIf

// ----------------------------------------------
// Pressionado botใo OK na tela de Setup
// ----------------------------------------------
If oSetup:Activate() == PD_OK // PD_OK =1
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSalva os Parametros no Profile             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	WriteProfString( cSession, "LOCAL"      , If(oSetup:GetProperty(PD_DESTINATION)==1 ,"SERVER"    ,"CLIENT"    ), .T. )
	WriteProfString( cSession, "PRINTTYPE"  , If(oSetup:GetProperty(PD_PRINTTYPE)==1   ,"SPOOL"     ,"PDF"       ), .T. )
	WriteProfString( cSession, "ORIENTATION", If(oSetup:GetProperty(PD_ORIENTATION)==1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )
	
	If oSetup:GetProperty(PD_ORIENTATION) == 1
		
		oDanfe:SetResolution(78) //Tamanho estipulado para a Danfe
		oDanfe:SetPortrait()
		oDanfe:SetPaperSize(DMPAPER_A4)
		oDanfe:SetMargin(60,60,60,60)
		oDanfe:lServer := oSetup:GetProperty(PD_DESTINATION) == AMB_SERVER
		// ----------------------------------------------
		// Define saida de impressใo
		// ----------------------------------------------
		If oSetup:GetProperty(PD_PRINTTYPE) == IMP_SPOOL
			oDanfe:nDevice := IMP_SPOOL
			// ----------------------------------------------
			// Salva impressora selecionada
			// ----------------------------------------------
			WriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
			oDanfe:cPrinter := oSetup:aOptions[PD_VALUETYPE]
		ElseIf oSetup:GetProperty(PD_PRINTTYPE) == IMP_PDF
			oDanfe:nDevice := IMP_PDF
			// ----------------------------------------------
			// Define para salvar o PDF
			// ----------------------------------------------
			oDanfe:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
		Endif
		
		Private PixelX := odanfe:nLogPixelX()
		Private PixelY := odanfe:nLogPixelY()
		
		oNfe := XmlParser(ZF1->ZF1_XML,"_",@cAviso,@cErro)
		If Empty(cAviso) .And. Empty(cErro)
			//If Type("oNFe:_NFEPROC") != "U"
			oNFe := oNFe:_NFEPROC
			//EndIf
			cCodAutSef := oNFe:_PROTNFE:_INFPROT:_NPROT:TEXT
			Pergunte("NFSIGW",.F.)
			
			StaticCall(DANFEII,ImpDet,@oDanfe,oNFE,cCodAutSef,,,"",Time(),dDataBase,aNota)
			
			lExistNfe := .T.
		EndIf
		
		If lExistNfe
			oDanfe:Preview()//Visualiza antes de imprimir
		Else
			Aviso("DANFE","Nenhuma NF-e a ser impressa nos parametros utilizados.",{"OK"},3)
		EndIf
		FreeObj(oDanfe)
		oDanfe := Nil
		RestArea(aArea)
	EndIf
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณXViewExp  บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExportar o XML para um diretorio especifico                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function XViewExp()
************************
Local cIdEnt   := ""
Local aPerg    := {}
Local aParam   := {Space(60)}
Local cParNfeExp := SM0->M0_CODIGO+SM0->M0_CODFIL+"SPEDNFEEXP"

aadd(aPerg,{6,"Diret๓rio de destino",aParam[01],"",".T.","!Empty(mv_par01)",80,.T.," |*.","c:\",GETF_RETDIRECTORY+GETF_LOCALHARD})

aParam[01] := ParamLoad(cParNfeExp,aPerg,1,aParam[01])

If ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,,cParNfeExp,.T.,.T.)
	
	Processa({|lEnd| SpedPExp(aParam[01],lEnd)},"Processando","Aguarde, exportando arquivos",.F.)
	
EndIf

Return

Static Function SpedPExp(cDirDest,lEnd)
***************************************
Local nHandle  := 0
Local cChvNFe  := ""
Local cDestino := ""
Local cDrive   := ""
Local cPrefixo := ""
Local oXML
Local cAviso  := ""
Local cErro   := ""

If !Empty(cAviso) .And. !Empty(cErro)
	Return
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Corrigi diretorio de destino                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SplitPath(cDirDest,@cDrive,@cDestino,"","")
cDestino := cDrive+cDestino

//oXml    := XmlParser(ZF1->ZF1_XML,"_",@cAviso,@cErro)
//cChvNFe  := oXml:_NFEPROC:_PROTNFE:_INFPROT:_CHNFE:TEXT
cPrefixo := "NFe"

nHandle := FCreate(cDestino+SubStr(ZF1->ZF1_CHVNFE,4,44)+"-"+cPrefixo+".xml")
If nHandle > 0
	
	FWrite(nHandle,ZF1->ZF1_XML)
	FClose(nHandle)
	
	Aviso("Aten็ใo","Nota exportada com sucesso!",{"Ok"})
	
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfImpRom   บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do romaneio cego                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fImpRom
*********************

SF1->(dbSetOrder(1)) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
If SF1->(dbSeek(xFilial("SF1") + ZF1->ZF1_DOC + Padl(AllTrim(ZF1->ZF1_SERIE),3,"0") + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA))
	U_RelRomaCego(.F.)
ElseIf SF1->(dbSeek(xFilial("SF1") + ZF1->ZF1_DOC + ZF1->ZF1_SERIE + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA))
	U_RelRomaCego(.F.)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSendEmailบAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnvia email com divergencia                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fSendEmail(aInfXML)
***********************************
Local oProcess
Local cEmail   := ""
Local aAreaA2  := SA2->(GetArea())
Local i
SA2->(DbSetOrder(1))
If !SA2->(DbSeek(xFilial("SA2")+aInfXML[1,4]+aInfXML[1,5]))
	Return
EndIf

oProcess := TWFProcess():New("IMPXML","IMPXML")
oProcess:NewTask("IMPXML","\WORKFLOW\ImportXML.htm")
oProcess:cSubject := OemToAnsi("Diverg๊ncia XML - "+ AllTrim(aInfXML[1,2])+"/"+AllTrim(aInfXML[1,3]))

oHtml := oProcess:oHTML

//Cabecalho do e-mail
oHtml:ValByName("cNF"      ,AllTrim(aInfXML[1,2]))
oHtml:ValByName("cSerNF"   ,AllTrim(aInfXML[1,3]))
oHtml:ValByName("cCodFor"  ,AllTrim(SA2->A2_COD)+"/"+AllTrim(SA2->A2_LOJA))
oHtml:ValByName("cNomFor"  ,AllTrim(SA2->A2_NOME))
oHtml:ValByName("cCgcFor"  ,Transform(SA2->A2_CGC,X3Picture("A2_CGC")))
oHtml:ValByName("cCidFor"  ,AllTrim(SA2->A2_MUN))
oHtml:ValByName("cEstFor"  ,AllTrim(SA2->A2_EST))
oHtml:ValByName("cFoneFor" ,"("+AllTrim(SA2->A2_DDD)+")"+Transform(SA2->A2_TEL,"@R 9999-9999"))

//itens divergente
For i := 2 To Len(aInfXML)
	aAdd((oHtml:ValByName("it.Prod"))    ,aInfXML[i,2])
	aAdd((oHtml:ValByName("it.Desc"))    ,aInfXML[i,3])
	aAdd((oHtml:ValByName("it.Qtd"))     ,Transform(aInfXML[i,4],"@E 999,999,999.99"))
	aAdd((oHtml:ValByName("it.VlrUnit")) ,Transform(aInfXML[i,5],"@E 999,999,999.99"))
	aAdd((oHtml:ValByName("it.VlrTot"))  ,Transform(aInfXML[i,6],"@E 999,999,999.99"))
	aAdd((oHtml:ValByName("it.Ped"))     ,AllTrim(aInfXML[i,7])+"/"+AllTrim(aInfXML[i,8]))
	aAdd((oHtml:ValByName("it.PrdPC"))   ,aInfXML[i,9])
	aAdd((oHtml:ValByName("it.DscPC"))   ,aInfXML[i,10])
	aAdd((oHtml:ValByName("it.QtdPC"))   ,Transform(aInfXML[i,11],"@E 999,999,999.99"))
	aAdd((oHtml:ValByName("it.VUnPC"))   ,Transform(aInfXML[i,12],"@E 999,999,999.99"))
	aAdd((oHtml:ValByName("it.VToPC"))   ,Transform(aInfXML[i,11]*aInfXML[i,12],"@E 999,999,999.99"))
	
	If aInfXML[i,1] == "1"
		aAdd((oHtml:ValByName("it.Dive"))    ,"N๚mero do PC nใo inf. na NF. Preencher TAG: Xped e Nitemped")
	ElseIf aInfXML[i,1] == "2"
		aAdd((oHtml:ValByName("it.Dive"))    ,"N๚mero do PC informado com diverg๊ncia. (Nใo encontrado no sistema)")
	ElseIf aInfXML[i,1] == "3"
		aAdd((oHtml:ValByName("it.Dive"))    ,"Quantidade divergente da solicitada no PC.")
	ElseIf aInfXML[i,1] == "4"
		aAdd((oHtml:ValByName("it.Dive"))    ,"Valor unitแrio do produto com diverg๊ncia.")
	EndIf
Next i

If aInfXML[1,1] == "01" //Matriz
	cEmail := ""
ElseIf aInfXML[1,1] == "02" //FILIAL
	cEmail := ""
ElseIf aInfXML[1,1] $ "04/16" //FILIAL
	cEmail := ""
ElseIf aInfXML[1,1] == "06" //FILIAL
	cEmail := ""
EndIf

cEmail += ""

oProcess:cTo := cEmail
oProcess:Start()
oProcess:Finish()

RestArea(aAreaA2)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfXMLVld   บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o pedido informado                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fXMLVld(nField,cItem,cCodPCAux)
*********************************************
Local cCodPC  := oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("D1_PEDIDO" ,oDados:aHeader)]
Local nQuant  := oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("D1_QUANT" ,oDados:aHeader)]
Local cItemPC := ""

Default cCodPCAux := ""

cItemPC := cItem

If !Empty(cCodPCAux)
	cCodPC := cCodPCAux
EndIf
SC7->(DbSetOrder(1))
If nField == 1 //Valida o campo de pedido
	If !SC7->(DbSeek(xFilial("SC7")+cCodPC+cItemPC))
		Aviso("Aten็ใo","Pedido nใo encontrado!",{"Ok"})
		Return .F.
	ElseIf nQuant > (SC7->C7_QUANT-SC7->C7_QUJE-SC7->C7_QTDACLA)
		Aviso("Aten็ใo","Quantidade maior que a disponivel no pedido de compra!",{"Ok"})
		Return .F.
	Else
		oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("D1_COD"    ,oDados:aHeader)] := SC7->C7_PRODUTO
	EndIf
ElseIf nField == 2
	
	cItemPC := oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("D1_ITEMPC" ,oDados:aHeader)]
	
	U_fXmlVld(1,cItemPC,M->D1_PEDIDO)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfRetConv  บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a quantidade e valor unitario de acordo com a UM    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fRetConv(cUmXML,cUM,cSegum,cTpConv,nQtd,nTotal)
***************************************************************
Local aRet  := {}
Local nQtdS := 0

If AllTrim(cUmXML) == AllTrim(cUM)
	aAdd(aRet,"1")
	aAdd(aRet,nQtd)
	aAdd(aRet,nTotal/nQtd)
	
	If !Empty(cSegum)
		aAdd(aRet,IIF(cTpConv == "M", nQtd/SB1->B1_CONV, nQtd*SB1->B1_CONV))
	Endif
Elseif AllTrim(cUmXML) == AllTrim(cSegum)
	aAdd(aRet,"2")
	aAdd(aRet,nQtd)
	
	If !Empty(cUM)
		nQtdS := IIF(cTpConv == "M", nQtd/SB1->B1_CONV, nQtd*SB1->B1_CONV)
		aAdd(aRet,nTotal/nQtdS)
		aAdd(aRet,nQtdS)
	Endif
Endif

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณXMLPRENF  บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta padrใo do item do pedido de compra                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fConsPC()
***********************
Local oPC
Local aPosicao    := {20,03,190,445}    
Local cPesquisa   := Space(20)
Local nOpc        := 0
Local aCampos := {}
Local aIndex  := {"1-Pedido" , "2-Cod. Produto", "3-Desc. Produto"}
Local cCombo  := Space(1)

Local nQtdAtu := 0
Local nItRead := 0

Private oMark  

fLoadPC()

aadd(aCampos,{ "TR_Ok" 	     ,, " "})
aadd(aCampos,{ "TR_Num"      ,, OemToAnsi("Pedido")})
aadd(aCampos,{ "TR_Item"     ,, OemToAnsi("Item")})
aadd(aCampos,{ "TR_Cod"      ,, OemToAnsi("C๓digo")})
aadd(aCampos,{ "TR_Descri"   ,, OemToAnsi("Descri็ใo do Produto")})
aadd(aCampos,{ "TR_UM"       ,, OemToAnsi("UM")})
aadd(aCampos,{ "TR_Quant"    ,, OemToAnsi("Quantidade")   ,"@E 999,999,999.999"})
aadd(aCampos,{ "TR_ValUni"   ,, OemToAnsi("Unitแrio")     ,"@E 999,999.9999"})
aadd(aCampos,{ "TR_ValTot"   ,, OemToAnsi("Total")        ,"@E 999,999,999.99"})
aadd(aCampos,{ "TR_Data"     ,, OemToAnsi("Dt. Entreg")})
//aadd(aCampos,{ "TR_Local"    ,, OemToAnsi("Local")        ,"@!"})
//aadd(aCampos,{ "TR_VlDesc"   ,, OemToAnsi("Desconto")     ,"@E 999,999,999.9999"})
aadd(aCampos,{ "TR_Compra"   ,, OemToAnsi("Comprador")    ,"@!"})

Define MSDialog oPC Title "Seleciona os Pedidos de Compra" FROM 1,1 TO 420,860 PIXEL OF oMainWnd

aPosicao    := {20,03,190,425}
cMarca      := GetMark()
lInver      := .F.
oMark       := MsSelect():New("TRBPC","TR_OK","",aCampos,@lInver,@cMarca,aPosicao)   
//oMark:bAval := {|| AtuBrowse()}

TComboBox():New(005,010, bSetGet(cCombo),aIndex,70,20,oPC,,,,,,.T.,,,)
@ 005,90 Get cPesquisa Valid(funPesquisa(cCombo , cPesquisa)) Size 100,12

TButton():New(195,355,"Confirma"  ,oPC, {|| nOpc := 1, oPC:End()},30,12,,,,.T.)
TButton():New(195,390,"Fechar"    ,oPC, {|| nOpc := 0, oPC:End()},30,12,,,,.T.)

Activate MSDialog oPC Centered

If nOpc == 1

	nQtdAtu := oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_QUANT",oDados:aHeader)]

	TRBPC->(DbGoTop())
	While TRBPC->(!Eof())
		         
        If !Empty(TRBPC->TR_OK)                 
			nItRead++
			
			If nQtdAtu > 0
				If nItRead == 1
					oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_PEDIDO",oDados:aHeader)] := TRBPC->TR_Num
					oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_ITEMPC",oDados:aHeader)] := TRBPC->TR_Item
					oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_COD",oDados:aHeader)]    := TRBPC->TR_Cod 
					If TRBPC->TR_Quant >= nQtdAtu
						oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_QUANT",oDados:aHeader)]  := nQtdAtu
					Else
						oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_QUANT",oDados:aHeader)]  := TRBPC->TR_Quant
					EndIf
					oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("D1_TOTAL"   ,oDados:aHeader)] := oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_VUNIT",oDados:aHeader)]*oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_QUANT",oDados:aHeader)]					
					
					nQtdAtu  -= oDados:aCols[oDados:oBrowse:nAt,gdFieldPos("D1_QUANT",oDados:aHeader)]					
				Else
					aAdd(oDados:aCols,Array(Len(oDados:aHeader)+1))
					If TRBPC->TR_Quant >= nQtdAtu
						oDados:aCols[Len(oDados:aCols)][gdFieldPos("D1_QUANT",oDados:aHeader)]  := nQtdAtu
					Else
						oDados:aCols[Len(oDados:aCols)][gdFieldPos("D1_QUANT",oDados:aHeader)]  := TRBPC->TR_Quant
					EndIf
					oDados:aCols[Len(oDados:aCols),gdFieldPos("D1_VUNIT"   ,oDados:aHeader)] := oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_VUNIT",oDados:aHeader)]
					oDados:aCols[Len(oDados:aCols),gdFieldPos("D1_TOTAL"   ,oDados:aHeader)] := oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_VUNIT",oDados:aHeader)]*oDados:aCols[Len(oDados:aCols)][gdFieldPos("D1_QUANT",oDados:aHeader)]
					oDados:aCols[Len(oDados:aCols),gdFieldPos("D1_VALDESC" ,oDados:aHeader)] := oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_VALDESC",oDados:aHeader)]
					oDados:aCols[Len(oDados:aCols),gdFieldPos("D1_PEDIDO"  ,oDados:aHeader)] := TRBPC->TR_Num
					oDados:aCols[Len(oDados:aCols),gdFieldPos("D1_ITEMPC"  ,oDados:aHeader)] := TRBPC->TR_Item
					oDados:aCols[Len(oDados:aCols),gdFieldPos("B1_DESC"    ,oDados:aHeader)] := oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("B1_DESC",oDados:aHeader)]
					oDados:aCols[Len(oDados:aCols),gdFieldPos("D1_UM"      ,oDados:aHeader)] := oDados:aCols[oDados:oBrowse:nAt][gdFieldPos("D1_UM",oDados:aHeader)]
					oDados:aCols[Len(oDados:aCols),gdFieldPos("D1_COD"     ,oDados:aHeader)] := TRBPC->TR_Cod 
					oDados:aCols[Len(oDados:aCols),Len(oDados:aHeader)+1] := .F.
					
					nQtdAtu  -= oDados:aCols[Len(oDados:aCols),gdFieldPos("D1_QUANT",oDados:aHeader)]
				EndIf				
			Else
				Exit
			EndIf
		EndIf
		
		TRBPC->(DbSkip())
	EndDo

	//+-------------------------+		
	//|Ordena pelo item da nota |
	//+-------------------------+
	Return .T.
EndIf

Return .F.

User Function fXMLRetPC()
************************* 
Local cNumPC := CriaVar("C7_NUM",.F.)  

cNumPc := TRBPC->TR_Num

Return cNumPC

User Function fRecXML()
***********************

MsgRun("Recebendo email...",,{|| U_fImpXML(.F.),CLR_HRED})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfA5PrdF   บAutor  ณJonatan Potrikus    บ Data ณ  12/07/19   บฑฑ
ฑฑ						E X O N   S I S T E M A S 						   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela para mostrar a amarra็ใo prod x fornecedor e editar    บฑฑ
ฑฑบ          ณcaso necessario                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fA5PrdF()
***********************
Local oPF
Local oDdA5 
Local aHeader := {}
Local aCols   := {}  

Local i       := 0
Local aCampos := {}

aAdd(aCampos,"A5_PRODUTO")
aAdd(aCampos,"A5_CONV")
aAdd(aCampos,"A5_TIPCONV")

//+----------------+
//|Carrega aHeader |
//+----------------+
SX3->(DbSetOrder(2))
SX3->(dbSeek("A5_PRODUTO"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,".T.",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
SX3->(dbSeek("A5_CODPRF"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
SX3->(dbSeek("A5_CONV"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})
SX3->(dbSeek("A5_TIPCONV"))
aAdd(aHeader,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,SX3->X3_RELACAO,SX3->X3_WHEN,SX3->X3_VISUAL,SX3->X3_VLDUSER})

//+---------------+
//|Carrega aCols  |
//+---------------+
ZD1->(DbSeek(ZF1->(ZF1_FILIAL+ZF1_FORNEC+ZF1_LOJA+ZF1_CGCFOR+ZF1_DOC+ZF1_SERIE)))
While ZD1->(!Eof()) .And. ZD1->(ZD1_FILIAL+ZD1_FORNEC+ZD1_LOJA+ZD1_CGCDES+ZD1_DOC+ZD1_SERIE) == ZF1->(ZF1_FILIAL+ZF1_FORNEC+ZF1_LOJA+ZF1_CGCFOR+ZF1_DOC+ZF1_SERIE)
	
	aAdd(aCols,Array(Len(aHeader)+1))
	SA5->(dbSetOrder(14))
	If SA5->(dbSeek(xFilial("SA5") + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA + ZD1->ZD1_COD))	
		aCols[Len(aCols),gdFieldPos("A5_PRODUTO" ,aHeader)] := SA5->A5_PRODUTO
		aCols[Len(aCols),gdFieldPos("A5_CODPRF"  ,aHeader)] := SA5->A5_CODPRF
		aCols[Len(aCols),gdFieldPos("A5_CONV"    ,aHeader)] := SA5->A5_CONV
		aCols[Len(aCols),gdFieldPos("A5_TIPCONV" ,aHeader)] := SA5->A5_TIPCONV
	Else
		aCols[Len(aCols),gdFieldPos("A5_PRODUTO" ,aHeader)] := CriaVar("A5_PRODUTO",.F.)
		aCols[Len(aCols),gdFieldPos("A5_CODPRF"  ,aHeader)] := ZD1->ZD1_COD
		aCols[Len(aCols),gdFieldPos("A5_CONV"    ,aHeader)] := CriaVar("A5_CONV",.F.)
		aCols[Len(aCols),gdFieldPos("A5_TIPCONV" ,aHeader)] := CriaVar("A5_TIPCONV",.F.)
	EndIf
	aCols[Len(aCols),Len(aHeader)+1] := .F.		

	ZD1->(DbSkip())
EndDo

dbSelectArea("SA5")

Define MSDialog oPF Title "Produto x Fornecedor" FROM 1,1 TO 450,900 PIXEL OF oMainWnd

//---------------------------+
//Tabela com os itens do XML |
//---------------------------+
oDdA5 := MsNewGetDados():New(010,003,190,445,GD_UPDATE,,,,aCampos,,,,,,oPF,aHeader,aCols)

TButton():New(202,375,"Ok"        ,oPF, {|| If(fGrvA5(oDdA5),oPF:End(),)},30,12,,,,.T.)
TButton():New(202,410,"Fechar"    ,oPF, {|| oPF:End()},30,12,,,,.T.)

Activate MSDialog oPF Centered

Return .T.

Static Function fGrvA5(oDdA5)
******************************
Local i := 0

For i := 1 To Len(oDdA5:aCols)

	SA5->(dbSetOrder(1))
	If !SA5->(dbSeek(xFilial("SA5") + ZF1->ZF1_FORNEC + ZF1->ZF1_LOJA + oDdA5:aCols[i,1]))
		RecLock("SA5",.T.)
	Else
		RecLock("SA5",.F.)
	EndIf
	
	SA5->A5_FILIAL  := xFilial("SA5")
	SA5->A5_FORNECE := ZF1->ZF1_FORNEC
	SA5->A5_LOJA    := ZF1->ZF1_LOJA
	SA5->A5_NOMEFOR := Posicione("SA2",1,xFilial("SA2")+ZF1->ZF1_FORNEC+ZF1->ZF1_LOJA,"A2_NOME")
	SA5->A5_PRODUTO := oDdA5:aCols[i,1]
	SA5->A5_NOMPROD := Posicione("SB1",1,xFilial("SB1")+oDdA5:aCols[i,1],"B1_DESC")
	SA5->A5_CODPRF  := oDdA5:aCols[i,2]
	SA5->A5_CONV    := oDdA5:aCols[i,3]
	SA5->A5_TIPCONV := oDdA5:aCols[i,4]
	
	SA5->(MsUnLock())
Next i

Return .T.

User Function CE7CTAB()	
	RPCSetType(3)
	RPCSetEnv("01","01")

	ChkFile("ZD1")

	dbselectArea("ZD1")
	
	RpcClearEnv()
Return

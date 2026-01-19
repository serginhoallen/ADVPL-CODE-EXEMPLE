#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CBRA017  ³ Autor ³ Diego Bueno           ³ Data ³ 13/06/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relaciona Verba da Folha x Clas. Contabil CC x Cta.Contabil³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Contabilidade --> Atualizações --> Especificos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TRIUNFO CONCEBRA                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

#DEFINE MAXITENS 500

User Function CBRA017()
Private cCadastro := "Folha Pagamento x Clas.Ctb.CC x Conta Contabil"

Private aRotina := {	{ "Pesquisar"	,"AxPesqui"  	    	,0	,1	,0	,.F.	}	,;	//"Pesquisar"
{ "Visualizar"	,"U_cbra17Visua()"		,0	,2	,0	,.T.	}	,;	//"Visualizar"
{ "Incluir"		,"U_cbra17Inclu()"	    ,0	,3	,0	,.T.	}	,;	//"Incluir"
{ "Alterar"		,"U_cbra17Alter()"   	,0	,4	,0	,.T.	}	,;	//"Alterar"
{ "Excluir"		,"U_cbra17Delet()"	    ,0	,5	,0	,.T.	} 	}	//"Excluir"

dbSelectArea("SZ9")
dbSetOrder(1)

mBrowse( 6, 1,22,75,"SZ9")

Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CBRA017LP()  ³ Autor ³ Diego Bueno            ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Valida se LP existe.									         ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function CBRA017LP(cLP, cSeq )

Default cLP := ""
Default cSeq := ""

DbSelectArea("CT5")
CT5->(DbSetOrder(1))
if ! Empty(cLP) .And. ! Empty(cSeq) .And. ! CT5->(DbSeek(xFilial("CT5") + cLP + cSeq ))
	MsgInfo("Codigo de Lancamento Padrao " + cLP + " e Sequencia " + cSeq + " invalido!","LP INCORRETO" )
	Return(.F.)
endif

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CBRA017CTA()  ³ Autor ³ Diego Bueno            ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Retorna a conta conforme Amarracao Clas. CC x Conta x LP.        ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function CBRA017CTA(cLP, cSeq, cCCusto, cContaPriorizada )
Local aArea := GetArea()
Local cConta:= Space(20)
Local cEOL	:= CHR(13) + CHR(10)
Local cClaCC:= Space(06)

Default cLP := ""
Default cSeq := ""
Default cCCusto := ""
Default cContaPriorizada := ""


cLP  := Padr(cLP , TamSX3("CT5_LANPAD")[1] )
cSeq := Padr(cSeq, TamSX3("CT5_SEQUEN")[1] )

if ! u_CBRA017LP(cLP, cSeq)
	RestArea(aArea)
	Return(cConta)
endif

// Obtem classificacao contabil do C.Custo
DbSelectArea("CTT")
CTT->(DbSetOrder(1))
if ! Empty(cCCusto) .And. CTT->(DbSeek(xFilial("CTT") + cCCusto  ))
	
	if ! Empty(CTT->CTT_XCONTA)
		cConta := CTT->CTT_XCONTA
		RestArea(aArea)
		Return(cConta)
	elseif ! Empty(cContaPriorizada)
		cConta := cContaPriorizada
		RestArea(aArea)
		Return(cConta)		
	elseif Empty ( CTT->CTT_XCLCTB)
		MsgInfo("Classificacao Contabil do Centro de Custo " + cCCusto + " nao informada no cadastro de Centro de Custos!","CENTRO DE CUSTO" )
		RestArea(aArea)
		Return(cConta)	
	else
		DbSelectArea("SZ2")
		SZ2->(DbSetOrder(1))
		if SZ2->(DbSeek(xFilial("SZ2") + CTT->CTT_XCLCTB ))
			cClaCC := SZ2->Z2_COD
		else
			MsgInfo("Classificacao Contabil " + CTT->CTT_XCLCTB  + " do Centro de Custo " + cCCusto + " invalida!","CENTRO DE CUSTO" )
			RestArea(aArea)
			Return(cConta)			
		endif
	endif
else
	MsgInfo("Centro de Custo " + cCCusto + " invalido!","CENTRO DE CUSTO" )
	RestArea(aArea)
	Return(cConta)
endif

DbSelectArea("SZ9")
SZ9->(DbSetOrder(4)) //Z9_FILIAL+Z9_LANPAD+Z9_SEQUEN+Z9_CLACCUS+Z9_CONTA                                                                                                               
if ! Empty(cLP) .And. ! Empty(cSeq) .And. ! Empty(cClaCC) 
	If SZ9->( DbSeek( xFilial("SZ9") + cLP + cSeq + cClaCC , .F. ))
				
		IF Empty(SZ9->Z9_CONTA)
			MsgInfo("Conta contabil nao informada para o LP " + cLP +"-"+ cSeq ;
			+  " e Clas. Ctb. Centro Custo " + AllTrim(cClaCC) + cEOL +"Por favor, procurar Depto. Contabilidade/Controladoria", "CONTA NAO INFORMADA" )
		Else
			cConta := SZ9->Z9_CONTA
		Endif

	Else
		MsgInfo("Cadastro de Amarracao Contabil nao criado para o LP " + cLP +"-"+ cSeq ;
			+  ", Centro Custo " + AllTrim(cCCusto) + " e Clas. Ctb. Centro Custo " + AllTrim(cClaCC) + cEOL +"Por favor, procurar Depto. Contabilidade/Controladoria", "CONTA NAO INFORMADA" )		
    Endif
Else
		MsgInfo("LP " + cLP +"-"+ cSeq ;
			+  ", Centro Custo " + AllTrim(cCCusto) + " ou Clas. Ctb. Centro Custo " + AllTrim(cClaCC) +" invalidos!"+ cEOL +"Por favor, procurar Depto. Contabilidade/Controladoria", "LP NAO INFORMADO" )	
endif

RestArea(aArea)
Return(cConta)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra17Inclu()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Inclui cadastro.                                                 ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra17Inclu(cAlias,nReg,nOpc)
Local oDlg 		:= Nil
Local lGravou		:= .F.
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local aNoFields		:= {}			// Campos que nao serao adicionados ao aHeader
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private nPosLotCtl  := 0
Private nPosDValid  := 0
Private cCodLanPad	:= CriaVar("Z9_LANPAD")
Private cSeqLanPad	:= CriaVar("Z9_SEQUEN")
Private cDescLanPad  := CriaVar("Z9_DESCLP")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z9_LANPAD")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z9_SEQUEN")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z9_DESCLP")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

aNoFields := { "Z9_LANPAD","Z9_DESCLP","Z9_SEQUEN" }

nOpc   := 3
INCLUI := .T.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	FillGetDados(	nOpc			,"SZ9"			,				,/*cSeek*/		,;
	/*{||cWhile}*/	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,.T.			,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

aSize           := {}
aObjects        := {}
aInfo           := {}
aSizeAut 	    := MsAdvSize()

AAdd( aObjects, { 0,    65, .T., .F. } )				
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela	

@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cCodLanPad SIZE 060,011 	OF oDlg PIXEL ;
PICTURE "@!" VALID CheckSX3("Z9_LANPAD") .And. fnGatilho(oDlg) WHEN VisualSX3("Z9_LANPAD") F3 "CT5"

@ 040,aPosGet[1,3] MSGET cSeqLanPad SIZE 060,011 	OF oDlg PIXEL ;
PICTURE "@!" VALID CheckSX3("Z9_SEQUEN") .And. fnGatilho(oDlg) WHEN VisualSX3("Z9_SEQUEN") 

@ 040,aPosGet[1,4] MSGET cDescLanPad  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z9_DESCLP") ;
WHEN VisualSX3("Z9_DESCLP") 

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra17LINOK()","U_cbra17TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk().And. U_cbra17Ok(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

If ( nOpcA == 1 )
	
	Begin Transaction
	
	lGravou := u_cbra17Grava(1)
	
	If ( lGravou )
		
		EvalTrigger()
		
		While ( GetSX8Len() > nSaveSx8 )
			
			ConfirmSx8()
			
		EndDo
		
	EndIf
	
	End Transaction
	
EndIf



While ( GetSX8Len() > nSaveSx8 )
	
	RollBackSx8()
	
EndDo

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(lGravou)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra17Alter()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Altera cadastro.                                                 ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra17Alter(cAlias,nReg,nOpc)

Local oDlg   		:= Nil
Local lGravou		:= .F.
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que nao serao adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .F.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private cCodLanPad	:= SZ9->Z9_LANPAD
Private cSeqLanPad 	:= SZ9->Z9_SEQUEN
Private cDescLanPad:= Posicione("CT5",1,xFilial("CT5")+cCodLanPad+cSeqLanPad,"CT5_DESC")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z9_LANPAD")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z9_SEQUEN")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z9_DESCLP")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

SZ9->(DbSetOrder(4))
cSeek	:= xFilial("SZ9")+cCodLanPad+cSeqLanPad
cWhile	:= "!SZ9->(EOF()) .And. SZ9->Z9_FILIAL+SZ9->Z9_LANPAD+SZ9->Z9_SEQUEN"
aNoFields := { "Z9_LANPAD","Z9_DESCLP","Z9_SEQUEN"	}
nOpc 	:= 4
INCLUI := .F.
ALTERA := .T.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"SZ9"		   	,4				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZ9", aTravas) }	)
	
Endif

If ( lTravas )
		
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd

	
	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	aSizeAut 	    := MsAdvSize()
	
	AAdd( aObjects, { 0,    65, .T., .F. } )				
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela		
	
	@ 040,aPosGet[1,1] SAY aGet[1][1] 				SIZE 040,011 	OF oDlg PIXEL
	@ 039,aPosGet[1,2] MSGET cCodLanPad 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_LANPAD") ;
	WHEN .F. ;
	F3 aGet[2][3]

	@ 040,aPosGet[1,3] MSGET cSeqLanPad 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_SEQUEN") ;
	WHEN .F. 
	
	@ 040,aPosGet[1,4] MSGET cDescLanPad SIZE 150,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_DESCLP") ;
	WHEN .F.
				
	oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra17LINOK()","U_cbra17TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		lGravou := u_cbra17Grava(2)
		
		If ( lGravou )
			EvalTrigger()
			While ( GetSX8Len() > nSaveSx8 )
				ConfirmSx8()
			EndDo
		EndIf
		End Transaction
		
	EndIf
		
EndIf



While ( GetSX8Len() > nSaveSx8 )
	
	RollBackSx8()
	
EndDo

AtDestravaReg( aTravas )

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(lGravou)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra17Delet()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Delete cadastro.                                                 ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra17Delet(cAlias,nReg,nOpc)

Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que nao serao adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .T.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private cCodLanPad	:= SZ9->Z9_LANPAD
Private cSeqLanPad  := SZ9->Z9_SEQUEN
Private cDescLanPad:= Posicione("CT5",1,xFilial("CT5")+cCodLanPad,"CT5_DESC")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z9_LANPAD")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("Z9_SEQUEN")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("Z9_DESCLP")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSelectArea("SZ9")
SZ9->(DbSetOrder(4))
cSeek	:= xFilial("SZ9")+cCodLanPad+cSeqLanPad
cWhile	:= "!SZ9->(EOF()) .And. SZ9->Z9_FILIAL+SZ9->Z9_LANPAD+SZ9->Z9_SEQUEN"
aNoFields := { "Z9_LANPAD","Z9_DESCLP","Z9_SEQUEN"	}

nOpc    := 5
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"SZ9"			,4				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZ9", aTravas) }	)
	
Endif

If ( lTravas )
	
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd

	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	aSizeAut 	    := MsAdvSize()
	
	AAdd( aObjects, { 0,    65, .T., .F. } )				
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela		
	
	@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
	@ 039,aPosGet[1,2] MSGET cCodLanPad 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_LANPAD") ;
	WHEN .F.

	@ 040,aPosGet[1,3] MSGET cSeqLanPad 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_SEQUEN") ;
	WHEN .F.
	
	//@ 015,200 SAY aGet[2][1] 	SIZE 150,011 	OF oDlg PIXEL
	@ 040,aPosGet[1,4] MSGET cDescLanPad  SIZE 150,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_DESCLP") ;
	WHEN .F.
	
	oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra17LINOK()","U_cbra17TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		u_cbra17Grava(3)
		
		EvalTrigger()
		
		While ( GetSX8Len() > nSaveSx8 )
			
			ConfirmSx8()
			
		EndDo
		
		End Transaction
		
	EndIf
	
EndIf

While ( GetSX8Len() > nSaveSx8 )
	
	RollBackSx8()
	
EndDo

AtDestravaReg( aTravas )

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra17Visua()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Visualiza cadastro.                                              ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

user Function cbra17Visua(cAlias,nReg,nOpc)

Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que nÑo serÑo adicionados ao aHeader
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private cCodLanPad	:= SZ9->Z9_LANPAD
Private cSeqLanPad	:= SZ9->Z9_SEQUEN
Private cDescLanPad	:= Posicione("CT5",1,xFilial("CT5")+cCodLanPad,"CT5_DESC")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z9_LANPAD")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("Z9_SEQUEN")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("Z9_DESCLP")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})


SZ9->(DbSetOrder(4))
cSeek	:= xFilial("SZ9")+cCodLanPad+cSeqLanPad
cWhile	:= "!SZ9->(EOF()) .And. SZ9->Z9_FILIAL+SZ9->Z9_LANPAD+SZ9->Z9_SEQUEN"
aNoFields := { "Z9_LANPAD","Z9_DESCLP","Z9_SEQUEN"	}

nOpc := 2
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	FillGetDados(	nOpc			,"SZ9"			,4				,cSeek			,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/		,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
	
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd


	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	aSizeAut 	    := MsAdvSize()
	
	AAdd( aObjects, { 0,    65, .T., .F. } )				
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela		
	
	@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
	@ 039,aPosGet[1,2] MSGET cCodLanPad 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_LANPAD") ;
	WHEN .F.

	@ 040,aPosGet[1,3] MSGET cSeqLanPad 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_SEQUEN") ;
	WHEN .F.
	
	//@ 015,200 SAY aGet[2][1] 	SIZE 150,011 	OF oDlg PIXEL
	@ 040,aPosGet[1,4] MSGET cDescLanPad  SIZE 150,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z9_DESCLP") ;
	WHEN .F.
	
oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue","",.F.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()})

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra17Grava()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Grava cadastro.                                                  ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra17Grava(nOpcao) // nOpcao >> 1 - Inclusao;  2 - Alteracao;  3 - Exclusao
private mv_par01 := ""
private mv_par02 := ""
private mv_par03 := ""
private mv_par04 := ""
private mv_par05 := ""
private mv_par06 := ""

nCntFor := 0
nUsado  := Len(aHeader)
lGravou := .F.
nCntFor2:= 0

nPosItem:= aScan(aHeader,{|x| AllTrim(x[2])=="Z9_CLACCUS" })

Do Case

	Case ( nOpcao <> 3 ) // Diferente de inclusao
	
		dbSelectArea("SZ9")
		SZ9->(dbSetOrder(4))	
		For nCntFor := 1 To Len(aCols) 
			If dbSeek(xFilial("SZ9")+cCodLanPad+cSeqLanPad)  
				dbDelete()
			Endif
		Next
	
		For nCntFor := 1 To Len(aCols) 
					
			If !aCols[nCntFor][nUsado+1]  // Regsitro não deletado
			
				RecLock("SZ9",.T.)

				For nCntFor2 := 1 To nUsado
					If ( aHeader[nCntFor2][10] <> "V" )
						SZ9->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
					EndIf
				Next nCntFor2

				SZ9->Z9_FILIAL 	:= xFilial("SZ9")
				SZ9->Z9_LANPAD  := M->cCodLanPad			
		   		SZ9->Z9_DESCLP  := SUBSTR(Posicione("CT5",1,xFilial("CT5")+cCodLanPad,"CT5_DESC"),1,50)
		   		SZ9->Z9_SEQUEN  := M->cSeqLanPad  			   			  					
				lGravou := .T.
				SZ9->(MsUnLock())

			Else // Registro deletado

				dbSelectArea("SZ9")
				dbSetOrder(4)

				If ( dbSeek(xFilial("SZ9") + cCodLanPad + cSeqLanPad + aCols[nCntFor][nPosItem]) )
					RecLock("SZ9")
					dbDelete()
				EndIf
				
			EndIf
			
		Next nCntFor
						
		
	OtherWise      // Exclusao
		
		For nCntFor := 1 To Len(aCols)
			
			dbSelectArea("SZ9")
			dbSetOrder(4)
			If ( dbSeek(xFilial("SZ9") + cCodLanPad + cSeqLanPad) )
				RecLock("SZ9")
				dbDelete()
			EndIf

		Next
		
EndCase

Return(lGravou)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra17LINOK()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Validacao da linha.                                              ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra17LINOK()
Local lRet   := .t.
Local cClaCC := ""

nUsado 	 := Len(aHeader)

npClasCus:= aScan(aHeader,{|x| AllTrim(x[2])=="Z9_CLACCUS" })
npContCtb:= aScan(aHeader,{|x| AllTrim(x[2])=="Z9_CONTA"   })

For nx := 1 to len(aCols)
	If !aCols[n][nUsado+1]  // Valida somente os registros que nao estao deletados
		If aCols[n][npClasCus] == aCols[nx][npClasCus] .AND. nx <> n .AND. !aCols[nx][nUsado+1]
			MsgStop("O item ["+aCols[n][npClasCus]+"] já está cadastrado na linha "+alltrim(str(nx))+".")
			lRet := .f.
		Endif 
	Endif
Next


dbSelectArea("CT1")
dbSetOrder(1)               
If ( dbSeek(xFilial("CT1")+ aCols[n][npContCtb]) )
	cClaCC := CT1->CT1_XCLACC
Endif		
If !aCols[n][nUsado+1] .and. cClaCC <> aCols[n][npClasCus]  
	MsgStop("Conta "+AllTrim(CT1->CT1_CONTA)+"["+AllTrim(CT1->CT1_DESC01)+"] não permitida para classificação contábil "+;
	AllTrim(aCols[n][npClasCus])+" ["+AllTrim(Posicione("SZ2",1,xFilial("SZ2")+aCols[n][npClasCus],"Z2_DESC"))+"] ","Conta x C.C.")
	lRet := .f.
Endif
                               
Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra17TUDOK()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Validacao .                                                      ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra17TUDOK()
Local lRet := .t.

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra17Ok()  ³ Autor ³ Diego Bueno              ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Validacao .                                                      ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra17Ok()

Local lRet := .T.

If Empty( M->cCodLanPad ) .Or. Empty( M->cSeqLanPad ) .Or. Empty( M->cDescLanPad )
	lRet := .F.
	Help( " ", 1, "AT080BRAN" )
EndIf

SZ9->( dbSetOrder( 4 ) )
If SZ9->( dbSeek( xFilial( "SZ9" ) + cCodLanPad + cSeqLanPad ) )
	lRet := .F.
	Help( " ", 1, "JAGRAVADO" )
EndIf

Return( lRet )



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ fnGatilho()  ³ Autor ³ Diego Bueno             ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Validacao .                                                      ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


static function fnGatilho(oDlg)
Local lRet := .t.

cDescLanPad := Posicione("CT5",1,xFilial("CT5")+cCodLanPad+cSeqLanPad,"CT5_DESC")
oDlg:Refresh()
                
SZ9->( dbSetOrder( 4 ) )
If SZ9->( dbSeek( xFilial( "SZ9" ) + cCodLanPad + cSeqLanPad ) )
	lRet := .F.
	Help( " ", 1, "JAGRAVADO" )                          
EndIf

return lRet
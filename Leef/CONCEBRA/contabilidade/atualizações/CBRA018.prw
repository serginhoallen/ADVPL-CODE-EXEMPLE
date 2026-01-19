#include "totvs.ch"
#include "topconn.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CBRA018  ³ Autor ³ Diego Bueno           ³ Data ³ 08/12/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relaciona Grupo de Bens x Clas. Contábil CC x Cta.Contábil ³±±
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

User Function CBRA018()
Private cCadastro := "Grupo de Bens x Clas.Ctb.CC x Conta Contábil"

Private aRotina := {	{ "Pesquisar"	,"AxPesqui"  	    	,0	,1	,0	,.F.	}	,;	//"Pesquisar"
{ "Visualizar"	,"U_cbra18Visua()"		,0	,2	,0	,.T.	}	,;	//"Visualizar"
{ "Incluir"		,"U_cbra18Inclu()"	    ,0	,3	,0	,.T.	}	,;	//"Incluir"
{ "Alterar"		,"U_cbra18Alter()"   	,0	,4	,0	,.T.	}	,;	//"Alterar"
{ "Excluir"		,"U_cbra18Delet()"	    ,0	,5	,0	,.T.	} 	}	//"Excluir"

dbSelectArea("SZD")
dbSetOrder(1)

mBrowse( 6, 1,22,75,"SZD")

Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CBRA018GRP()  ³ Autor ³ Diego Bueno            ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Valida se Grupo de Bens existe. 						         ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function CBRA018GRP(cGrupo )

Default cGrupo := ""

DbSelectArea("SNG")
SNG->(DbSetOrder(1))
if ! Empty(cGrupo)  .And. ! SNG->(DbSeek(xFilial("SNG") + cGrupo ))
	MsgInfo("Código de Grupo de Bens " + cGrupo + " inválido!","GRUPO INCORRETO" )
	Return(.F.)
endif

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CBRA018ACOL()  ³ Autor ³ Diego Bueno           ³ Data ³08/12/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Preenche a conta de despesa se Grupo de Bens preenchido.         ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function CBRA018ACOL( cCampo )
Local nI := 0
Local nPosCtaDesp := Ascan(aHeader,{ |x| x[2] == "N3_CDEPREC"})
Local nPosCcDesp  := Ascan(aHeader,{ |x| x[2] == "N3_CCUSTO"})

Default cCampo := "N1_GRUPO"

If nPosCtaDesp > 0 .And. nPosCcDesp > 0

		if "N1_GRUPO" $ cCampo

			For nI := 1 to Len(aCols)
			
				if ! Empty(M->N1_GRUPO) 
					aCols[nI,nPosCtaDesp] := u_CBRA018CTA(M->N1_GRUPO,  aCols[nI,nPosCcDesp] )
				else
					aCols[nI,nPosCtaDesp] := space(20) 
					                                                                                                                                                                                                                         
				endif
				
			Next
		Else
		
			if ! Empty(M->N1_GRUPO) 	
				aCols[n,nPosCtaDesp] := u_CBRA018CTA(M->N1_GRUPO,  aCols[n,nPosCcDesp] )	
			else
				aCols[n,nPosCtaDesp] := space(20)   
				                                                                                                                                                                                                                         
			endif
			
		Endif
		
	Endif

M->N3_CDEPREC := aCols[n,nPosCtaDesp] 

Return( aCols[n,nPosCtaDesp] )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CBRA018CTA()  ³ Autor ³ Diego Bueno            ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Retorna a conta conforme Amarracao Clas. CC x Conta x Grupo Bens.³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function CBRA018CTA(cGrupo, cCCusto )
Local aArea := GetArea()
Local cConta:= Space(20)
Local cEOL	:= CHR(13) + CHR(10)
Local cClaCC:= Space(06)

Default cGrupo := ""

Default cCCusto := ""

cGrupo  := Padr(cGrupo , TamSX3("NG_GRUPO")[1] )

if ! u_CBRA018GRP(cGrupo)
	RestArea(aArea)
	Return(cConta)
endif

// Obtem classificacao Contábil do C.Custo
DbSelectArea("CTT")
CTT->(DbSetOrder(1))
if ! Empty(cCCusto) .And. CTT->(DbSeek(xFilial("CTT") + cCCusto  ))
	
	if Empty ( CTT->CTT_XCLCTB)
		MsgInfo("Classificacao Contábil do Centro de Custo " + cCCusto + " não informada no cadastro de Centro de Custos!","CENTRO DE CUSTO" )
		RestArea(aArea)
		Return(cConta)	
	else
		DbSelectArea("SZ2")
		SZ2->(DbSetOrder(1))
		if SZ2->(DbSeek(xFilial("SZ2") + CTT->CTT_XCLCTB ))
			cClaCC := SZ2->Z2_COD
		else
			MsgInfo("Classificacao Contábil " + CTT->CTT_XCLCTB  + " do Centro de Custo " + cCCusto + " inválida!","CENTRO DE CUSTO" )
			RestArea(aArea)
			Return(cConta)			
		endif
	endif
else
	MsgInfo("Centro de Custo " + cCCusto + " inválido!","CENTRO DE CUSTO" )
	RestArea(aArea)
	Return(cConta)
endif

DbSelectArea("SZD")
SZD->(DbSetOrder(1)) //ZD_FILIAL+ZD_GRUPO+ZD_CLACCUS+ZD_CONTA                                                                                                               
if ! Empty(cGrupo) .And. ! Empty(cClaCC) 
	If SZD->( DbSeek( xFilial("SZD") + cGrupo + cClaCC , .F. ))
				
		IF Empty(SZD->ZD_CONTA)
			MsgInfo("Conta Contábil não informada para o Grupo de Bens " + cGrupo + "-" + AllTrim(SNG->NG_DESCRIC)  ;
			+  " e Clas. Ctb. Centro Custo " + AllTrim(cClaCC) + cEOL +"Por favor, procurar Depto. Contabilidade/Controladoria", "CONTA não INFORMADA" )
		Else
			cConta := SZD->ZD_CONTA
		Endif

	Else
		MsgInfo("Cadastro de Amarracao Contábil não criado para o Grupo de Bens " + cGrupo +"-" + AllTrim(SNG->NG_DESCRIC);
			+  ", Centro Custo " + AllTrim(cCCusto) + " e Clas. Ctb. Centro Custo " + AllTrim(cClaCC) + cEOL +"Por favor, procurar Depto. Contabilidade/Controladoria", "CONTA não INFORMADA" )		
    Endif
Else
		MsgInfo("Grupo de Bens " + cGrupo +"-" + AllTrim(SNG->NG_DESCRIC);
			+  ", Centro Custo " + AllTrim(cCCusto) + " ou Clas. Ctb. Centro Custo " + AllTrim(cClaCC) +" inválidos!"+ cEOL +"Por favor, procurar Depto. Contabilidade/Controladoria", "Grupo de Bens não INFORMADO" )	
endif

RestArea(aArea)
Return(cConta)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra18Inclu()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Inclui cadastro.                                                 ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra18Inclu(cAlias,nReg,nOpc)
Local oDlg 		:= Nil
Local lGravou		:= .F.
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local aNoFields		:= {}			// Campos que não serao adicionados ao aHeader
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private nPosLotCtl  := 0
Private nPosDValid  := 0
Private cGrupoBem	:= CriaVar("ZD_GRUPO")
Private cDescGrupo  := CriaVar("ZD_DESCRIC")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("ZD_GRUPO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("ZD_DESCRIC")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

aNoFields := { "ZD_GRUPO","ZD_DESCRIC" }

nOpc   := 3
INCLUI := .T.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	FillGetDados(	nOpc			,"SZD"			,1				,/*cSeek*/		,;
	/*{||cWhile}*/	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,.T.			,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

@ 015,010 SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 013,050 MSGET cGrupoBem SIZE 060,011 	OF oDlg PIXEL ;
PICTURE "@!" VALID CheckSX3("ZD_GRUPO") .And. fnGatilho(oDlg) WHEN VisualSX3("ZD_GRUPO") F3 "SNG"

@ 013,190 MSGET cDescGrupo  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZD_DESCRIC") ;
WHEN VisualSX3("ZD_DESCRIC") 

aSize             := {}
aObjects          := {}
aInfo             := {}
aSize 			  := MsAdvSize()

AAdd( aObjects, { 100, 100, .T., .T. } )
AAdd( aObjects, { 200, 200, .T., .T. } )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)
oGetd := MsGetDados():New(034,005,aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra18LINOK()","U_cbra18TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk().And. U_cbra18Ok(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

If ( nOpcA == 1 )
	
	Begin Transaction
	
	lGravou := u_cbra18Grava(1)
	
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
±±³Programa   ³ cbra18Alter()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Altera cadastro.                                                 ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra18Alter(cAlias,nReg,nOpc)

Local oDlg   		:= Nil
Local lGravou		:= .F.
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que não serao adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .F.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private cGrupoBem	:= SZD->ZD_GRUPO
Private cDescGrupo:= Posicione("SNG",1,xFilial("SNG")+cGrupoBem,"NG_DESCRIC")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("ZD_GRUPO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("ZD_DESCRIC")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

SZD->(DbSetOrder(1))
cSeek	:= xFilial("SZD")+cGrupoBem
cWhile	:= "!SZD->(EOF()) .And. SZD->ZD_FILIAL+SZD->ZD_GRUPO"
aNoFields := { "ZD_GRUPO","ZD_DESCRIC" }
nOpc 	:= 4
INCLUI := .F.
ALTERA := .T.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"SZD"		   	,1				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZD", aTravas) }	)
	
Endif

If ( lTravas )
		
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd
	
	@ 015,010 SAY aGet[1][1] 				SIZE 040,011 	OF oDlg PIXEL
	@ 013,050 MSGET cGrupoBem 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("ZD_GRUPO") ;
	WHEN .F. ;
	F3 aGet[2][3]
	
	@ 013,190 MSGET cDescGrupo SIZE 150,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("ZD_DESCRIC") ;
	WHEN .F.
		
	aSize           := {}
	aObjects        := {}
	aInfo           := {}
		
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 200, 200, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)
		
	oGetd := MsGetDados():New(034,005,aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra18LINOK()","U_cbra18TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		lGravou := u_cbra18Grava(2)
		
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
±±³Programa   ³ cbra18Delet()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Delete cadastro.                                                 ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra18Delet(cAlias,nReg,nOpc)

Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que não serao adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .T.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private cGrupoBem	:= SZD->ZD_GRUPO
Private cDescGrupo:= Posicione("SNG",1,xFilial("SNG")+cGrupoBem,"NG_DESCRIC")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("ZD_GRUPO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("ZD_DESCRIC")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSelectArea("SZD")
SZD->(DbSetOrder(1))
cSeek	:= xFilial("SZD")+cGrupoBem
cWhile	:= "!SZD->(EOF()) .And. SZD->ZD_FILIAL+SZD->ZD_GRUPO"
aNoFields := { "ZD_GRUPO","ZD_DESCRIC"	}

nOpc    := 5
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"SZD"			,1				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZD", aTravas) }	)
	
Endif

If ( lTravas )
	
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd
	
	@ 015,010 SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
	@ 013,050 MSGET cGrupoBem 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("ZD_GRUPO") ;
	WHEN .F.
	
	//@ 015,200 SAY aGet[2][1] 	SIZE 150,011 	OF oDlg PIXEL
	@ 013,190 MSGET cDescGrupo  SIZE 150,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("ZD_DESCRIC") ;
	WHEN .F.
	
	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 200, 200, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)
	
	oGetd := MsGetDados():New(034,005,aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra18LINOK()","U_cbra18TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		u_cbra18Grava(3)
		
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
±±³Programa   ³ cbra18Visua()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Visualiza cadastro.                                              ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

user Function cbra18Visua(cAlias,nReg,nOpc)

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
Private cGrupoBem	:= SZD->ZD_GRUPO
Private cDescGrupo	:= Posicione("SNG",1,xFilial("SNG")+cGrupoBem,"NG_DESCRIC")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("ZD_GRUPO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("ZD_DESCRIC")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})


SZD->(DbSetOrder(1))
cSeek	:= xFilial("SZD")+cGrupoBem
cWhile	:= "!SZD->(EOF()) .And. SZD->ZD_FILIAL+SZD->ZD_GRUPO"
aNoFields := { "ZD_GRUPO","ZD_DESCRIC" }

nOpc := 2
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	FillGetDados(	nOpc			,"SZD"			,1				,cSeek			,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/		,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
	
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd

@ 015,010 SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 013,050 MSGET cGrupoBem 	SIZE 060,011  	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZD_GRUPO") ;
WHEN .F.

@ 013,190 MSGET cDescGrupo SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZD_DESCRIC") ;
WHEN .F. //F3 aGet[2][3]

aSize           := {}
aObjects        := {}
aInfo           := {}

aSize := MsAdvSize()
AAdd( aObjects, { 100, 100, .T., .T. } )
AAdd( aObjects, { 200, 200, .T., .T. } )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)
oGetd := MsGetDados():New(034,005,aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue","",.F.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()})

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra18Grava()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Grava cadastro.                                                  ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra18Grava(nOpcao) // nOpcao >> 1 - Inclusao;  2 - Alteracao;  3 - Exclusao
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

nPosItem:= aScan(aHeader,{|x| AllTrim(x[2])=="ZD_CLACCUS" })

Do Case

	Case ( nOpcao <> 3 ) // Diferente de inclusao
	
		dbSelectArea("SZD")
		SZD->(dbSetOrder(1))	
		For nCntFor := 1 To Len(aCols) 
			If dbSeek(xFilial("SZD")+cGrupoBem)  
				dbDelete()
			Endif
		Next
	
		For nCntFor := 1 To Len(aCols) 
					
			If !aCols[nCntFor][nUsado+1]  // Regsitro não deletado
			
				RecLock("SZD",.T.)

				For nCntFor2 := 1 To nUsado
					If ( aHeader[nCntFor2][10] <> "V" )
						SZD->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
					EndIf
				Next nCntFor2

				SZD->ZD_FILIAL 	:= xFilial("SZD")
				SZD->ZD_GRUPO  := M->cGrupoBem			
		   		SZD->ZD_DESCRIC  := SUBSTR(Posicione("SNG",1,xFilial("SNG")+cGrupoBem,"NG_DESCRIC"),1,50)		   			  					
				lGravou := .T.
				SZD->(MsUnLock())

			Else // Registro deletado

				dbSelectArea("SZD")
				dbSetOrder(1)

				If ( dbSeek(xFilial("SZD") + cGrupoBem + aCols[nCntFor][nPosItem]) )
					RecLock("SZD")
					dbDelete()
				EndIf
				
			EndIf
			
		Next nCntFor
						
		
	OtherWise      // Exclusao
		
		For nCntFor := 1 To Len(aCols)
			
			dbSelectArea("SZD")
			dbSetOrder(1)
			If ( dbSeek(xFilial("SZD") + cGrupoBem ) )
				RecLock("SZD")
				dbDelete()
			EndIf

		Next
		
EndCase

Return(lGravou)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra18LINOK()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Validacao da linha.                                              ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra18LINOK()
Local lRet   := .t.
Local cClaCC := ""

nUsado 	 := Len(aHeader)

npClasCus:= aScan(aHeader,{|x| AllTrim(x[2])=="ZD_CLACCUS" })
npContCtb:= aScan(aHeader,{|x| AllTrim(x[2])=="ZD_CONTA"   })

For nx := 1 to len(aCols)
	If !aCols[n][nUsado+1]  // Valida somente os registros que não estao deletados
		If aCols[n][npClasCus] == aCols[nx][npClasCus] .AND. nx <> n .AND. !aCols[nx][nUsado+1]
			MsgStop("O item ["+aCols[n][npClasCus]+"] já está cadastrado na linha "+alltrim(str(nx))+".")
			lRet := .f.
		Endif 
	Endif
Next

/*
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
*/                               
Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra18TUDOK()  ³ Autor ³ Diego Bueno           ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Validacao .                                                      ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra18TUDOK()
Local lRet := .t.

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ cbra18Ok()  ³ Autor ³ Diego Bueno              ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ Validacao .                                                      ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function cbra18Ok()

Local lRet := .T.

If Empty( M->cGrupoBem ) .Or. Empty( M->cDescGrupo )
	lRet := .F.
	Help( " ", 1, "AT080BRAN" )
EndIf

SZD->( dbSetOrder( 1 ) )
If SZD->( dbSeek( xFilial( "SZD" ) + cGrupoBem  ) )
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

cDescGrupo := Posicione("SNG",1,xFilial("SNG")+cGrupoBem,"NG_DESCRIC")
oDlg:Refresh()
                
SZD->( dbSetOrder( 1 ) )
If SZD->( dbSeek( xFilial( "SZD" ) + cGrupoBem  ) )
	lRet := .F.
	Help( " ", 1, "JAGRAVADO" )                          
EndIf

return lRet
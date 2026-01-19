#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED182    บAutor  ณFabricio Cargnin    บ Data ณ  10/26/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela de libera็ใo de entrega de pedidos                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED182()
**********************

Local cFiltro := ""
Local aCores 	:=	{	{ "Empty(C5_LIBEROK).And.Empty(C5_NOTA) .And. Empty(C5_BLQ)"	,	'ENABLE'		,	"Pendente Comercial"	},;		//Pedido em Aberto
						{ "!Empty(C5_NOTA).Or.C5_LIBEROK=='E' .And. Empty(C5_BLQ)"		,	'DISABLE'		,	"Pedido Encerrado"	},;			//Pedido Encerrado
						{ "!Empty(C5_ENTLIB)"											,	'BR_PRETO'		,	"Bloqueio de Entrega"	},;		//Bloqueio de Entrega
						{ "!Empty(C5_LIBEROK).And.Empty(C5_NOTA).And. Empty(C5_BLQ)"	,	'BR_AMARELO'	,	"Pedido Liberado"	}}			//Pedido Libera

Private cCadastro	:= "Libera็ใo de Data de Entrega"
Private aRotina		:= {}
Private aLegenda	:= {} 

AADD(aRotina,{"Pesquisar"	,"AxPesqui  ",0,1})
AADD(aRotina,{"Liberar"     ,"U_VED182A" ,0,3})
AADD(aRotina,{"Legenda  "	,"U_VED182L",0,2})

AADD(aLegenda, {'BR_VERMELHO'		,"Pedido Encerrado"			})
AADD(aLegenda, {'BR_VERDE'			,"Pendente Comercial"			})
AADD(aLegenda, {'BR_AMARELO'		,"Pedido Liberado"			})
AADD(aLegenda, {'BR_PRETO'			,"Pedido Bloqueado Entrega"			})

DbSelectArea("SC5")


mBrowse(,,,,"SC5",,,,,,aCores,,,,,,,,cFiltro)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED182    บAutor  ณFabricio Cargnin    บ Data ณ  10/26/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela de libera็ใo de entrega de pedidos                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED182A()
***********************
Local cCadastro :="Libera็ใo de Data de Entrega para PCP"
Local aSize    	:=MsAdvSize()
Local aSizeAut	:= MsAdvSize(,.F.,100)
Local mVDObsEnt:=SC5->C5_ENTOBS
Local mVDObsEntW:=""
Local cPed 		:= SC5->C5_NUM
Local cCli 		:= SC5->C5_CLIENTE
Local cLoja 	:= SC5->C5_LOJACLI
Local cDesCli 	:= Posicione("SA1", 1, xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI, "A1_NOME")
Local dDatEnt	:= SC5->C5_ENTREG

Private oDlgVDEnt
Private lRet:=.F.

If Empty(SC5->C5_ENTLIB) 
   Alert("Pedido nใo bloqueado")
   Return
Endif

DEFINE MSDIALOG oDlgVDEnt TITLE cCadastro FROM 0,0 TO (aSize[4]/10),(aSize[3]/5) OF oMainWnd

@ 030,005 SAY "Pedido: " SIZE 60,10 OF oDlgVDEnt PIXEL
@ 030,045 MSGET cPed WHEN .F. SIZE  60,10 OF oDlgVDEnt PIXEL
@ 030,110 SAY "Cliente: "  SIZE 60,10 OF oDlgVDEnt PIXEL
@ 030,155 MSGET cCli WHEN .F. SIZE 50,10 OF oDlgVDEnt PIXEL
@ 030,206 MSGET cLoja WHEN .F. SIZE 10,10 OF oDlgVDEnt PIXEL
@ 030,222 MSGET cDesCli WHEN .F. SIZE 150,10 OF oDlgVDEnt PIXEL
@ 045,005 SAY "Dt.de Entrega: " SIZE 60,10 OF oDlgVDEnt PIXEL
@ 045,045 MSGET dDatEnt WHEN .F. SIZE 60,10 OF oDlgVDEnt PIXEL

@ 060,005 GET mVDObsEnt SIZE 370,70 MEMO  WHEN .F.
@ 135,005 GET mVDObsEntW SIZE 370,70 MEMO  WHEN .F.

@ 215,05 BMPBUTTON TYPE 1 ACTION fLibera(mVDObsEntW)
@ 215,35 BMPBUTTON TYPE 2 ACTION Close(oDlgVDEnt)

ACTIVATE DIALOG oDlgVDEnt CENTER

Return lRet


Static Function fLibera(mVDObsEnt)
**********************************
Local cQuebra	:=chr(13)+chr(10)
	
Reclock("SC5",.F.)
SC5->C5_ENTOBS:=Alltrim(SC5->C5_ENTOBS)+cQuebra+cUserName+"("+DTOC(DDATABASE)+") "+cQuebra+mVDObsEnt
SC5->C5_ENTLIB:=" "
SC5->(MSUnlock())

U_fVerUPCP(SC5->C5_NUM)

Close(oDlgVDEnt)	


Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED182    บAutor  ณFabricio Cargnin    บ Data ณ  10/26/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function VED182L()
***********************
BrwLegenda(cCadastro,"Legendas",aLegenda)

Return

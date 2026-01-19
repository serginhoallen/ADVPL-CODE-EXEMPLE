#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 20/03/00
#include "TbiConn.ch"
#include "TbiCode.ch"
#Define  CRLF Chr(13)+Chr(10)

USER function IPS055( nOpcao, oProcess )//envia email so para o setor de compras imprimir
 

nOpcao := 0

cstatus := 0

oProcess := TWFProcess():New( "PEDCOM", "Pedido de Compras" )

SetPrvt("CPAR,NBARRA,N_ITEM,C_MAT,C_DEST,CGRAP")
SetPrvt("C_NUM,C_MOTIVO,N_TOTPC,CGRAPANT,N_TERMINA,N_DOHTML")
SetPrvt("CRAIZ,NRET,NHLDHTM,NHLDSCP,CIND,C_PCANT")
SetPrvt("N_QTDPC,N_FRTPC,A_ITENS,LCABEC,_AREGISTROS,NLIMITE")
SetPrvt("CAB_NUM,CAB_EMIS,CAB_FORN,CAB_COND,CAB_NOME,_NI")
SetPrvt("ARRAYCAB,ARRAYITENS,C_ITPED,NPRESUP,CAPROV,AINFO")
SetPrvt("CMAILAP,CNOMEAP,CORIGEM,CABEC,NHDLVLR,NCOUNT")
SetPrvt("NRESULT,CHTML,NHDLCONNECT")

lPrimeira := .F.
Do Case
	Case nOpcao == 0
		SPCIniciar( oProcess,lPrimeira )
	Case nOpcao == 1
		SPCRetorno( oProcess,lPrimeira )
	Case nOpcao == 2
		SPCTimeOut( oProcess )
EndCase

oProcess:Free()
RETURN

STATIC FUNCTION SPCIniciar( oProcess,lPrimeira )  

Local nDespes:=0
Local aCond:={},nTotal:=0
local nDesc:=nicms:=nFrete:=nipi:= 0
lPrimeira := .T.
oProcess := TWFProcess():New( "000001", "Pedido de compras" )
oProcess:NewTask( "Pedido", "\WORKFLOW\Email_Pedido.htm" )
oHTML := oProcess:oHTML

/*** Preenche os dados do cabecalho ***/
oHtml:ValByName( "C7_EMISSAO", DToC(SC7->C7_EMISSAO) )
oHtml:ValByName( "C7_NUM", SC7->C7_NUM     )
oHtml:ValByName( "M0_CNPJ", transform(SM0->M0_CGC, '@R 99.999.999/9999-99')   )
oHtml:ValByName( "M0_INSCR",Transform(SM0->M0_INSC,"@R 999/9999999"       )   )
oHtml:ValByName( "C7_OBS"  ,alltrim(SC7->C7_OBS) )

dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial('SA2')+SC7->C7_FORNECE)

//transportadora do pedido de compras
if empty(SC7->C7_TRANSP)
	dbSelectArea("SA4")
	dbSetOrder(1)
	dbSeek(xFilial('SA4')+SA2->A2_TRANSP)
	oHtml:ValByName( "TRANSPORTADORA"   ,ALLTRIM(Posicione('SA4',1,xFilial('SA4')+ALLTRIM(SA2->A2_TRANSP),'A4_NOME')))
Else
	dbSelectArea("SA4")
	dbSetOrder(1)
	dbSeek(xFilial('SA4')+SC7->C7_TRANSP)
	oHtml:ValByName( "TRANSPORTADORA"   ,ALLTRIM(Posicione('SA4',1,xFilial('SA4')+ALLTRIM(SC7->C7_TRANSP),'A4_NOME')))
Endif

dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial('SA2')+SC7->C7_FORNECE)
_cEmlFor := Alltrim(Sa2->a2_email)
oHtml:ValByName( "A2_NOME", SA2->A2_NOME)
oHtml:ValByName( "A2_FORNECE", SC7->C7_FORNECE)
oHtml:ValByName( "A2_END", SA2->A2_END)
oHtml:ValByName( "A2_MUN", SA2->A2_MUN)
oHtml:ValByName( "A2_EST", SA2->A2_EST)
oHtml:ValByName( "A2_CEP", SA2->A2_CEP)
oHtml:ValByName( "A2_CNPJ", SA2->A2_CGC)
oHtml:ValByName( "A2_BAIRRO", SA2->A2_BAIRRO)
oHtml:ValByName( "A2_INSCR", SA2->A2_INSCR)
oHtml:ValByName( "A2_TEL", SA2->A2_DDD+ "-"+SA2->A2_TEL)
oHtml:ValByName( "A2_FAX", SA2->A2_DDD+ "-"+SA2->A2_FAX)
oHtml:ValByName( "C7_CONTATO", SC7->C7_CONTATO)
//oHtml:ValByName( "C7_EMAIL", SA2->A2_EMAIL)

//Pego as condiicoes de Pagamento
dbSelectArea("SE4")
DBSETORDER(1)
dbSeek(xFilial('SE4') + SC7->C7_COND)
oHtml:ValByName( "E4_DESCRI",alltrim(SE4->E4_DESCRI))
While !Eof() .and. xFilial('SE4')==E4_FILIAL
	aadd(aCond,"'"+E4_DESCRI+"'")
	dbSkip()
end
cNum := SC7->C7_NUM
dbSelectArea("SC7")
oProcess:fDesc := "Pedido de Compras No "+ cNum

dbSetOrder(1)
dbSeek(xFilial("SC7")+cNum)
While !Eof() .and. SC7->C7_NUM = cNum
	nTotal := nTotal + SC7->C7_TOTAL
	nDesc  := nDesc  + SC7->C7_VLDESC
	nIcms  := nIcms  + SC7->C7_VALICM
	nIPI   := nIPI   + SC7->C7_VALIPI
	nDespes:=nDespes+SC7->C7_DESPESA //andre silveira -- 5/09/2013 
	
	If SC7->C7_TPFRETE= "C"
		cTipf:="CIF"
	Else
		cTipf:="FOB"
	Endif
	
	nFrete := nFrete + SC7->C7_VALFRE
	oHtml:ValByName( "TIPO_FRETE" ,cTipf )
	AAdd( (oHtml:ValByName( "it.item")),SC7->C7_ITEM )
	AAdd( (oHtml:ValByName( "it.codigo" )),SC7->C7_PRODUTO )
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+SC7->C7_PRODUTO)
	dbSelectArea("SB5")
	dbSetOrder(1)
	dbSeek(xFilial("SB5")+SC7->C7_PRODUTO)
	dbSelectArea("SC7")
    cCampoDesc:=alltrim(SC7->C7_DESCRI)
    //  Incluso por Assis em 10/01/2020 (45583) 
    if len(alltrim(SB5->B5_DESCTEC))>0 
       cCampoDesc+='<BR>Desc. Tecnica:<BR> '+alltrim(SB5->B5_DESCTEC)
    endif
    // Ate Aki (45583)
	AAdd( (oHtml:ValByName( "it.descricao" )),cCampoDesc)    //SB1->B1_DESC)  alterado do SB1 para o SC7  // criado cCampoDesc para incluir na descrição do itema Descricao Técnica(Assis 09/01/20)
	AAdd( (oHtml:ValByName( "it.total" )),TRANSFORM( SC7->C7_TOTAL,'@E 999,999.99' ) )
	AAdd( (oHtml:ValByName( "it.ipi"   )),TRANSFORM( SC7->C7_IPI  ,'@E 99.99' ) )
	
	If !Empty(SB1->B1_SEGUM)
		cunid:= SB1->B1_SEGUM
		AAdd( (oHtml:ValByName( "it.quant" )),TRANSFORM( SC7->C7_QTSEGUM,'@E 999,999.99' ) )
		AAdd( (oHtml:ValByName( "it.preco" )),TRANSFORM( SC7->C7_PRESEGU,'@E 999,999.9999' ) )
	Else
		cunid:= sb1->B1_UM
		Aadd( (oHtml:ValByName( "it.quant" )),TRANSFORM( SC7->C7_QUANT,'@E 999,999.99' ) )
		AAdd( (oHtml:ValByName( "it.preco" )),TRANSFORM( SC7->C7_PRECO,'@E 999,999.9999999' ) )
	Endif
	
	AAdd( (oHtml:ValByName( "it.unid"  )),cunid )      //SB1->B1_UM + "/" + SB1->B1_SEGUM)
	AAdd( (oHtml:ValByName( "it.dtentrega")) , DToC(SC7->C7_DATPRF) )                       // alterado ulisses 01 11
	oHtml:ValByName( "C7_PERC_ICMS", Transform(SC7->C7_PICM,"@E 99.99")  )
	DbSelectArea("SC7")
	dbSkip()
Enddo



oHtml:ValByName( "lbvalor" ,TRANSFORM( nTotal ,'@E 999,999.99' ) )
oHtml:ValByName( "lbfrete" ,TRANSFORM( nFrete,'@E 999,999.99' ) )
oHtml:ValByName( "lbICMS"  ,TRANSFORM( nICMS,'@E 999,999.99' ) )
oHtml:ValByName( "ldespe",TRANSFORM( nDespes,'@E 999,999.99' ) )  ///despesas

oHtml:ValByName( "lbIPI"   ,TRANSFORM( nIPI,'@E 999,999.99' ) )
oHtml:ValByName( "lbtotal" ,TRANSFORM( (nTotal+nIPI+nFrete+nDespes),'@E 999,999.99' ) )

oProcess:cSubject := "Pedido de compra IPS " + CNUM
oProcess:cTo      :="compras@ips.ind.br"   //"suporte.ti@ips.ind.br" //"compras@ips.ind.br"  - j� estava comentado(10/01/2020- Assis ) 

oProcess:Start()

//WFSendMail()

Return

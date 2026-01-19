#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 20/03/00
#include "TbiConn.ch"
#include "TbiCode.ch"

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³WFW120P   ºAutor  ?Reiner Trennepohl  ?Data ? 29/04/09   º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ?Qdo da Inclusao de um PC sera enviado email para aprovador º±?
±±?         ?solicitando a Aprovacao do mesmo.                          º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?IPS|COMPRAS                                                º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

USER function WFW120P( nOpcao, cMailTo )

    If ValType(nOpcao) = "A"
      nOpcao := nOpcao[1]
    Endif

	If nOpcao == NIL
	   nOpcao := 0
	End

    ConOut("Opcao:")
    ConOut(nOpcao)

	oProcess := TWFProcess():New( "100000", "Pedido de Compras" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Declaracao de variaveis utilizadas no programa atraves da funcao    ?
	//?SetPrvt, que criara somente as variaveis definidas pelo usuario,    ?
	//?identificando as variaveis publicas do sistema utilizadas no codigo ?
	//?Incluido pelo assistente de conversao do AP5 IDE                    ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?

	SetPrvt("CPAR,NBARRA,N_ITEM,C_MAT,C_DEST,CGRAP")
	SetPrvt("C_NUM,C_MOTIVO,N_TOTPC,CGRAPANT,N_TERMINA,N_DOHTML")
	SetPrvt("CRAIZ,NRET,NHLDHTM,NHLDSCP,CIND,C_PCANT")
	SetPrvt("N_QTDPC,N_FRTPC,A_ITENS,LCABEC,_AREGISTROS,NLIMITE")
	SetPrvt("CAB_NUM,CAB_EMIS,CAB_FORN,CAB_COND,CAB_NOME,_NI")
	SetPrvt("ARRAYCAB,ARRAYITENS,C_ITPED,NPRESUP,CAPROV,AINFO")
	SetPrvt("CMAILAP,CNOMEAP,CORIGEM,CABEC,NHDLVLR,NCOUNT")
	SetPrvt("NRESULT,CHTML,NHDLCONNECT")

	If cMailto == NIL
		Return
	Else
		U_SPCIni120(nOpcao, oProcess, cMailTo )
	endif

RETURN

User Function SPCIni120(nOpcao, oProcess, cMailTo )
Local aCond:={},nTotal := 0,cMailID,cSubject
Local nFrete  := 0
Local nImp    := 0
Local cCampoDesc := ""

//Abre o HTML criado. Repare que o mesmo se encontra abaixo do RootPath
If nOpcao = 0

   oProcess:NewTask( "Aprovação", "\WORKFLOW\HTM\WFW120P2.HTM" )
   oProcess:cSubject := "Aprovacao de Pedido de Compra"
   oHTML := oProcess:oHTML
   cSubject := "PROCESSO DE APROVACAO DO PEDIDO No " + SC7->C7_NUM

   oHtml:ValByName( "RESULTADO", "A P R O V A C A O" )

   //Procura nome do aprovador
   dbSelectArea('SCR')
   DBSetorder(2)
   //DBSeek(xFilial("SCR")+"PC"+oProcess:oHtml:RetByName('C7_NUM'))
   //DBSeek(xFilial("SCR")+"PC"+oProcess:oHtml:RetByName('C7_NUM'))
   DBSeek(xFilial("SCR")+"PC"+SC7->C7_NUM)
   cAprov   := SCR->CR_USER
   //    CNivel   := SCR->CR_NIVEL
   PswOrder(1)
   IF PswSeek(cAprov,.t.)// .and. cAprov <> "000000"
      aInfo   := PswRet(1)
 	  cMailAp := alltrim(aInfo[1,14])
	  cNomeAP := aInfo[1,2]
   ENDIF

ElseIf nOpcao == 1

   oProcess:NewTask( "Aprovado", "\WORKFLOW\HTM\WFW120P2.HTM" )
   oProcess:cSubject := "Pedido de Compra Aprovado"
   oHTML := oProcess:oHTML
   cSubject := "APROVACAO DO PEDIDO No " + SC7->C7_NUM

   oHtml:ValByName( "RESULTADO", "A P R O V A D O" )

   cMailAp := cMailTo
Else

   oProcess:NewTask( "Reprovado", "\WORKFLOW\HTM\WFW120P2.HTM" )
   oProcess:cSubject := "Pedido de Compra Reprovado"
   oHTML := oProcess:oHTML
   cSubject := "APROVACAO DO PEDIDO No " + SC7->C7_NUM

   oHtml:ValByName( "RESULTADO", "R E P R O V A D O" )

   cMailAp := cMailTo

EndIf

oHtml:ValByName( "C7_NUM", SC7->C7_NUM )

// Preenche os dados do cabecalho
oHtml:ValByName( "C7_EMISSAO", DToC(SC7->C7_EMISSAO) )

dbSelectArea('SA2')
dbSetOrder(1)
dbSeek(xFilial('SA2')+SC7->C7_FORNECE)
oHtml:ValByName( "FORNECEDOR", SC7->C7_FORNECE +" / "+SA2->A2_NOME)

//Pego as condiicoes de Pagamento
dbSelectArea('SE4')
DBSETORDER(1)
dbSeek(xFilial('SE4') + SC7->C7_COND)
oHtml:ValByName( "E4_DESCRI", SC7->C7_COND +" / "+SE4->E4_DESCRI)

dbSelectArea('SC7')
dbSetOrder(1)
dbSeek(xFilial('SC7')+SC7->C7_NUM)
cNumPed := SC7->C7_NUM
Do While !Eof() .and. C7_NUM = cNumPed
   nTotal  := nTotal + C7_TOTAL
   nFrete  := nFrete + C7_FRETE
   nImp    := nFrete +  (C7_VALIPI + C7_VALICM)
   AAdd( (oHtml:ValByName( "t1.1" )),C7_ITEM )
   AAdd( (oHtml:ValByName( "t1.2" )),C7_PRODUTO )

   dbSelectArea('SB1')
   dbSetOrder(1)
   dbSeek(xFilial('SB1')+SC7->C7_PRODUTO)
   dbSelectArea("SB5")
   dbSetOrder(1)
   dbSeek(xFilial("SB5") + SC7->C7_PRODUTO)
   dbSelectArea('SC7')
   cCampoDesc:=alltrim(SB1->B1_DESC)
   if len(alltrim(SB5->B5_DESCTEC))>0 
       cCampoDesc+='<BR>Desc. Tecnica:<BR> '+alltrim(SB5->B5_DESCTEC)
    endif
   AAdd( (oHtml:ValByName( "t1.3" )),cCampoDesc )
   AAdd( (oHtml:ValByName( "t1.4" )),SB1->B1_UM )
   AAdd( (oHtml:ValByName( "t1.5" )),TRANSFORM( C7_QUANT,'@E 99,999.99' ) )
   AAdd( (oHtml:ValByName( "t1.6" )),TRANSFORM( C7_PRECO,'@E 99,999.99' ) )
   AAdd( (oHtml:ValByName( "t1.8" )),TRANSFORM( C7_TOTAL,'@E 99,999.99' ) )
   AAdd( (oHtml:ValByName( "t1.9" )),DTOC(SC7->C7_DATPRF) )
   dbSkip()
Enddo

AAdd( (oHtml:ValByName("t2.1" )),TRANSFORM( nTotal,'@E 99,999.99' ))
AAdd( (oHtml:ValByName("t2.2" )),TRANSFORM( nFrete,'@E 99,999.99' ))
AAdd( (oHtml:ValByName("t2.3" )),TRANSFORM( nImp,'@E 99,999.99' ))

AAdd( (oHtml:ValByName("t3.1")) ,SC7->C7_OBS)

oProcess:ClientName( Subs(cUsuario,7,15))
oProcess:cTo := cMailAp
//oProcess:cTo := "luciano.moreira@ips.ind.br"
//oProcess:Start()
//wfSendMail()
//oProcess:Finish()

Return
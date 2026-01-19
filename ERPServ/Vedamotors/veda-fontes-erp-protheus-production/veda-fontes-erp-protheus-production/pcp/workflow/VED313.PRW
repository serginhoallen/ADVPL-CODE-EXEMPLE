#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED313    ºAutor  ³Willian Wamser Rosa  º Data ³  14/11/19  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envio de email para liberacao da producao ficar ciente de  º±±
±±º          ³ que o pedido foi liberado para alteracao                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function VED313(cPedido)
**********************
    Local aPedItens:={}
    Local cNomeCli:=""
    Local i
    cProcess:= "WFEMELIPCP"
	Status:= "WFEMELIPCP"
	
	
	oProcess := TWFProcess():New("WFEMELIPCP",OemToAnsi("Pedido liberado para alteracao no comercial"))
	oProcess:NewTask("WFEMELIPCP","\WORKFLOW\WFEMELIPCP.HTM")
	//RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,"WFEMELIPCP","Selecionando Itens","WorkFlow")
	oProcess:cSubject := "Pedido liberado para alteracao no comercial"
	oProcess:bReturn  := ""
	oHTML := oProcess:oHTML
	
	oHtml:ValByName("emissao",DTOC(Date()))
	oHtml:ValByName("usuario",Lower(UsrFullName(RetCodUsr())))
	  	
	dbSelectArea("SC5")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("SC5")+cPedido,.T.)

    cNomeCli:=fConcli(SC5->C5_CLIENTE,SC5->C5_LOJACLI)
    aPedItens:= fConItePed(cPedido)

	oHtml:ValByName("pedido",cPedido)
    oHtml:ValByName("cliente", replace(SC5->C5_CLIENTE,' ','')+" "+SC5->C5_LOJACLI+" - "+cNomeCli)

	//oProcess:cTo := "cpd03@vedamotors.com.br"
	oProcess:cTo := SuperGetMV("VD_VED313",.F.,"/C/D/")

    For i:=1 to len(aPedItens)
		AAdd((oHtml:ValByName("it.item")), aPedItens[i][1])
		AAdd((oHtml:ValByName("it.produto")), cValToChar(aPedItens[i][2]))
		AAdd((oHtml:ValByName("it.qtdven")), cValToChar(aPedItens[i][3]))
		AAdd((oHtml:ValByName("it.descri")), cValToChar(aPedItens[i][4]))
	Next i

	
	oProcess:Start()
	oProcess:Finish()
	//U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Projetos em atraso "+cUsuAnt,"","I")*/

Return    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED313    ºAutor  ³Willian Wamser Rosa  º Data ³  04/11/19  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que consulta nome fantasia do cliente e retorna 	  º±±
±±º          ³ 														      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fConcli (cCli,cLoja)
	
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("SA1")+cCli+cloja,.T.)

Return SA1->A1_NREDUZ

Static Function fConItePed (cPedido)
	Local cQuery:=""
    Local aRetorno:={}

    cQuery+="   select "
	cQuery+="       C6_ITEM, "
	cQuery+="       C6_PRODUTO, "
	cQuery+="       C6_QTDVEN, "
	cQuery+="       C6_DESCRI "
    cQuery+="   from "
	cQuery+="       SC6010 C6 "
    cQuery+="   where "
	cQuery+="       C6.C6_FILIAL = '"+xFilial("SC6")+"' "
	cQuery+="       AND "
	cQuery+="       C6.C6_NUM =	'"+cPedido+"'  "
    cQuery+="   ORDER BY 1 "

    If Select("QRY") > 0
            dbSelectARea("QRY")
            dbCloseArea()
    Endif
        
    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRY"

    while QRY->(!Eof())
        aadd(aRetorno,{QRY->C6_ITEM,QRY->C6_PRODUTO,QRY->C6_QTDVEN,QRY->C6_DESCRI})
        QRY->(dbSkip())
    EndDO
    
Return aRetorno

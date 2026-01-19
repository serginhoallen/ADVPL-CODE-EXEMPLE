#include "rwmake.ch"
#include "PROTHEUS.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED394 บ Autor ณ Adriano               บ Data ณ  25/02/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressao de Etiqueta de codigo de barras                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED394(cPallet,cInvoice)
****************************************
    
    Local cPesoPal:=""
    Local cQtdeCaixa:=""
    Local cAltura:=""
    Local cLargura:=""
    Local cComprimen:=""
    Local cQuery:=""

	_cPorta := "LPT1:9600,n,8,1"

	MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora

	MSCBCHKSTATUS(.F.)

	MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta
    
    cQuery+=" SELECT "
	cQuery+="     Z06_PALLET, "
	cQuery+="     Z06_PESPAL, "
	cQuery+="     Z06_ALTURA, "
	cQuery+="     Z06_LARGUR, "
	cQuery+="     Z06_COMPRI, "
	//cQuery+=" 	SUM( DISTINCT(CAIXA)) QTDE_CAIXA "
    cQuery+=" 	SUM(CAIXA) QTDE_CAIXA "
	cQuery+=" FROM ( "
	cQuery+="   SELECT  "
	cQuery+="        Z06_PEDIDO, "
	cQuery+="       Z06_PALLET, "
	cQuery+="       Z06_PESPAL, "
	cQuery+="       Z06_ALTURA, "
	cQuery+="       Z06_LARGUR, "
	cQuery+="       Z06_COMPRI, "
	cQuery+="   	COUNT( DISTINCT(Z06_CAIXA)) CAIXA "
	cQuery+="   FROM "+RetSqlName("Z06")+" Z06 "
	cQuery+="       INNER JOIN "+RetSqlName("SC5")+" C5 ON C5.C5_NUM = Z06.Z06_PEDIDO "
	cQuery+="       AND C5_FILIAL = '"+xFilial("SC5")+"' "
	cQuery+="       AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+="   WHERE C5.D_E_L_E_T_ <> '*' "
	cQuery+="       AND C5.C5_INVOICE = '"+cInvoice+"' "
    cQuery+="       AND Z06.Z06_PALLET = '"+cPallet+"' "
	cQuery+="       AND Z06.Z06_NF = '' "
	cQuery+="       AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+="       AND Z06.Z06_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+="   GROUP BY Z06.Z06_PALLET, "
	cQuery+="       Z06.Z06_PESPAL, "
	cQuery+="       Z06.Z06_ALTURA, "
	cQuery+="       Z06.Z06_LARGUR, "
	cQuery+="       Z06.Z06_COMPRI, "
	cQuery+="   	 Z06.Z06_PEDIDO "
	cQuery+=" )AS TAB2 "
	cQuery+=" GROUP BY Z06_PALLET, "
	cQuery+="     Z06_PESPAL, "
	cQuery+="     Z06_ALTURA, "
	cQuery+="     Z06_LARGUR, "
	cQuery+="     Z06_COMPRI "
	cQuery+=" ORDER BY CAST(Z06_PALLET AS INTEGER) "

	If Select("QRYZ06") <> 0
		QRYZ06->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ06"

    If(QRYZ06->(!Eof()))

        cPesoPal:=QRYZ06->Z06_PESPAL
        cQtdeCaixa:=QRYZ06->QTDE_CAIXA
        cAltura:=QRYZ06->Z06_ALTURA
        cLargura:=QRYZ06->Z06_LARGUR
        cComprimen:=QRYZ06->Z06_COMPRI

    Endif

    If(fEstadoCli(cInvoice)) 
	
        MSCBSAY(085,193,"Pallet: "+AllTrim(cPallet), 	                                                "R","6","002,002")
        
        MSCBSAY(062,193,"Peso: "+Replace(AllTrim(str(cPesoPal)),'.',',')+" KG",						    "R","4","001,002")
        MSCBSAY(038,193,"Qtde. Caixa: "+AllTrim(str(cQtdeCaixa)),			                            "R","4","001,002")
        
        MSCBSAY(062,090,"Altura: "+Replace(AllTrim(str(cAltura)),'.',','),						        "R","4","001,002")
        MSCBSAY(038,090,"Largura: "+Replace(AllTrim(str(cLargura)),'.',','),					   	    "R","4","001,002")
        MSCBSAY(014,090,"Comprimento: "+Replace(AllTrim(str(cComprimen)),'.',','),					    "R","4","001,002")
		
	Else
	
        MSCBSAY(085,193,"Pallet: "+AllTrim(cPallet), 	                                                "R","6","002,002")
        
        MSCBSAY(062,193,"Weigth: "+Replace(AllTrim(str(cPesoPal)),'.',',')+" KG",						"R","4","001,002")
        MSCBSAY(038,193,"Boxes: "+AllTrim(str(cQtdeCaixa)),			                                    "R","4","001,002")
        
        MSCBSAY(062,090,"Heigth: "+Replace(AllTrim(str(cAltura)),'.',','),						        "R","4","001,002")
        MSCBSAY(038,090,"Width: "+Replace(AllTrim(str(cLargura)),'.',','),					   	        "R","4","001,002")
        MSCBSAY(014,090,"Length: "+Replace(AllTrim(str(cComprimen)),'.',','),					        "R","4","001,002")

    EndIf

cResult := MSCBEND()
MemoWrit('VED394',cResult)

Return


Static Function fEstadoCli(cInvoice)

    Local cQuery:=""
    Local lRetorno:=.F.

    cQuery+="SELECT TOP 1 "
    cQuery+="  SA1.A1_EST "
    cQuery+="FROM "
    cQuery+=""+RetSqlName("Z29")+" Z29 "
    cQuery+="	INNER JOIN "+RetSqlName("SC5")+" C5 ON  "
    cQuery+="		C5.C5_INVOICE=Z29.Z29_CODIGO AND C5.D_E_L_E_T_<>'*' AND C5.C5_FILIAL='"+xFilial("SC5")+"' "
    cQuery+="	INNER JOIN "+RetSqlName("SA1")+" SA1 ON "
    cQuery+="		SA1.A1_COD = C5.C5_CLIENT AND SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.D_E_L_E_T_<>'*' "
    cQuery+="WHERE "
    cQuery+=" Z29.Z29_CODIGO = '"+cInvoice+"' "
    cQuery+=" AND Z29.Z29_FILIAL = '"+xFilial("Z29")+"' "
    cQuery+=" AND Z29.D_E_L_E_T_<>'*' "

    If Select("QRYZ29") <> 0
        QRYZ29->(dbCloseArea())
    End

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ29"

    If(QRYZ29->(!Eof()))
        If(QRYZ29->A1_EST!="EX")
            lRetorno:=.T.
        EndIf
    EndIf

Return lRetorno

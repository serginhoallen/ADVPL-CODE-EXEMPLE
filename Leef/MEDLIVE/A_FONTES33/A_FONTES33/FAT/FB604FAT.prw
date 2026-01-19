#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 21/11/00
#INCLUDE "TOPCONN.CH"



User Function FB604FAT()        // incluido pelo assistente de conversao do AP5 IDE em 21/11/00

SetPrvt("CSTRING,CDESC1,CDESC2,CDESC3,TAMANHO,ARETURN")
SetPrvt("ALINHA,NLASTKEY,CPERG,TITULO,WNREL,NTIPO")
SetPrvt("LI,M_PAG,CABEC1,CABEC2,_XPAG,_SEQ")
SetPrvt("CINDSF2,_XORDEM,_XQTDFD,_XQTDCX,_DESCR,_VEZ,_XICMS")
SetPrvt("CALIAS,AREGS,I,J,_XTICMS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // Ordem Carga De                               ³
//³ mv_par02     // Ordem Carga Ate                              ³
//³ mv_par03     // Data Carregamento De                         ³
//³ mv_par04     // Data Carregamento Ate                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString :="SF2"
cDesc1  :="Este programa tem como objetivo, imprimir relatorio de"
cDesc2  :="Romaneio De Carga"
cDesc3  :=""
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 1, 2, 2, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   := PADR("FB604FAT",LEN(SX1->X1_GRUPO)," ")
titulo  := "Romaneio de Carga "+ALLTRIM(SM0->M0_NOME)+" / "+ALLTRIM(SM0->M0_FILIAL)
wnrel   := "FB604FAT"
cNomeRel:= "FB604FAT"
nTipo   := 0

ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})
Return


Static Function RptDetail()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1 := ""
cabec2 := ""
/*
cQuery := " SELECT SF2.F2_CARGA, SF2.F2_TRANSP, SD2.D2_COD, SD2.D2_QUANT,SD2.D2_ICMSRET, SB1.B1_UM, SB1.B1_DESC,"
cQuery += "        SB1.B1_PESBRU, SB1.B1_PESO, SA4.A4_COD, SA4.A4_NOME, SA4.A4_CGC, SD2.D2_TOTAL, SD2.D2_VALIPI"
cQuery += " FROM " + RETSQLNAME("SF2") + " SF2, "
cQuery +=            RETSQLNAME("SD2") + " SD2, "
cQuery +=            RETSQLNAME("SA4") + " SA4, "
cQuery +=            RETSQLNAME("SF4") + " SF4, "
cQuery +=            RETSQLNAME("SB1") + " SB1 "
cQuery += " WHERE SF2.F2_CARGA = '" + mv_par01 + "'"
cQuery += " AND SF2.F2_FILIAL = '" + xFilial("SF2") + "'"
cQuery += " AND SF2.D_E_L_E_T_ <> '*'"
cQuery += " AND SD2.D_E_L_E_T_ <> '*'"
cQuery += " AND SF2.F2_DOC = SD2.D2_DOC"
cQuery += " AND SF2.F2_SERIE = SD2.D2_SERIE"
cQuery += " AND SD2.D2_FILIAL  =  '" + xFilial("SD2") + "'"
cQuery += " AND SD2.D2_COD  = SB1.B1_COD"
cQuery += " AND SB1.B1_FILIAL  =  '" + xFilial("SB1") + "'"
cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
cQuery += " AND SF2.F2_TRANSP = SA4.A4_COD"
cQuery += " AND SA4.A4_FILIAL  =  '" + xFilial("SA4") + "'"
cQuery += " AND SA4.D_E_L_E_T_ <> '*'"
cQuery += " AND SD2.D2_TES = SF4.F4_CODIGO"
cQuery += " AND SF4.F4_ESTOQUE = 'S'"
cQuery += " AND SF4.F4_FILIAL  =  '" + xFilial("SF4") + "'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY SF2.F2_CARGA, SD2.D2_COD

//MemoWrite("C:\FB604FAT.txt",cQuery)

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "TRB1"

DbSelectArea("TRB1")
DbGoTop()

If li>58
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
Endif
@ li, 000 PSAY "** Carga : "+TRB1->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB1->A4_COD)+" "+TRB1->A4_NOME+" CNPJ: "+Transform(TRB1->A4_CGC,"@R 99.999.999/9999-99")
li:=li+2
@ li, 000 PSAY "*"+Replicate("-",130)+"*"
li:=li+1
@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido        Valor"
li:=li+1
@ li, 000 PSAY "*"+Replicate("-",130)+"*"
li:=li+2
_tQTD:=0
_tPESB:=0
_tPESL:=0
_tGQTD:=0
_tVALO:=0
_tGPESB:=0
_tGPESL:=0
_tGVALO:=0
_qProd:=TRB1->D2_COD
_XICMS := 0
Do While !Eof()
	If _qProd<>TRB1->D2_COD
		If li>58
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
			@ li, 000 PSAY "** Carga : "+TRB1->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB1->A4_COD)+" "+TRB1->A4_NOME+" CNPJ: "+Transform(TRB1->A4_CGC,"@R 99.999.999/9999-99")
			li:=li+2
			@ li, 000 PSAY "*"+Replicate("-",130)+"*"
			li:=li+1
			@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido        Valor"
			li:=li+1																							       
			@ li, 000 PSAY "*"+Replicate("-",130)+"*"
			li:=li+2
		Endif
		@ li, 000 PSAY Substr(_xCOD,1,6)+"     "+LEFT(_xDESC,40)+"       "+Transform(_tQTD,"@E 999,999.999")+"     "+_xUM+"       "+Transform(_tPESB,"@E 999,999.999")+"      "+Transform(_tPESL,"@E 999,999.999")+" "+Transform(_tVALO,"@E 9,999,999.99")
		li:=li+1
		_tQTD:=0
		_tPESB:=0
		_tPESL:=0
		_tVALO:=0
		_qProd:=TRB1->D2_COD
		_XICMS := 0
	EndIf
	_tQTD:=_tQTD+TRB1->D2_QUANT
	_tPESB:=_tPESB+(TRB1->D2_QUANT*TRB1->B1_PESBRU)
	_tPESL:=_tPESL+(TRB1->D2_QUANT*TRB1->B1_PESO)
	_tGQTD:=_tGQTD+TRB1->D2_QUANT
	_tVALO:=_tVALO+TRB1->D2_TOTAL+TRB1->D2_VALIPI+TRB1->D2_ICMSRET
	_tGVALO:=_tGVALO+TRB1->D2_TOTAL+TRB1->D2_VALIPI+TRB1->D2_ICMSRET
	_tGPESB:=_tGPESB+(TRB1->D2_QUANT*TRB1->B1_PESBRU)
	_tGPESL:=_tGPESL+(TRB1->D2_QUANT*TRB1->B1_PESO)
	_xCod:=TRB1->D2_COD
	_xDesc:=TRB1->B1_DESC
	_xUM:=TRB1->B1_UM
	DbSelectArea("TRB1")
	DbSkip()
Enddo
If _tQTD>0
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		@ li, 000 PSAY "** Carga : "+TRB1->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB1->A4_COD)+" "+TRB1->A4_NOME+" CNPJ: "+Transform(TRB1->A4_CGC,"@R 99.999.999/9999-99")
		li:=li+2
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+1
		@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido        Valor"
		li:=li+1
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+2
	Endif
	DbSelectArea("TRB1")
	DbSkip(-1)
	@ li, 000 PSAY Substr(_xCOD,1,6)+"     "+LEFT(_xDESC,40)+"       "+Transform(_tQTD,"@E 999,999.999")+"     "+_xUM+"       "+Transform(_tPESB,"@E 999,999.999")+"      "+Transform(_tPESL,"@E 999,999.999")+" "+Transform(_tVALO,"@E 9,999,999.99")
	li:=li+2
	@ li, 000 PSAY " * * *  Total Volumes / Pesos ==> "
	@ li, 057 PSAY +Transform(_tGQTD,"@E 9999,999.999")+"            "+Transform(_tGPESB,"@E 99999,999.999")+"    "+Transform(_tGPESL,"@E 99999,999.999")+" "+Transform(_tGVALO,"@E 9,999,999.99")
EndIf
//-------------------------------------------------- Documentos Fiscais

cQuery := " SELECT SF2.F2_DOC, SF2.F2_SERIE, SF2.F2_CARGA, SA4.A4_COD, SA4.A4_NOME, SA4.A4_CGC"
cQuery += " FROM " + RETSQLNAME("SF2") + " SF2, "
cQuery +=            RETSQLNAME("SD2") + " SD2, "
cQuery +=            RETSQLNAME("SA4") + " SA4, "
cQuery +=            RETSQLNAME("SF4") + " SF4 "
cQuery += " WHERE SF2.F2_CARGA = '" + mv_par01 + "'"
cQuery += " AND SF2.F2_FILIAL = '" + xFilial("SF2") + "'"
cQuery += " AND SF2.D_E_L_E_T_ <> '*'"
cQuery += " AND SD2.D_E_L_E_T_ <> '*'"
cQuery += " AND SF2.F2_DOC = SD2.D2_DOC"
cQuery += " AND SF2.F2_SERIE = SD2.D2_SERIE"
cQuery += " AND SD2.D2_FILIAL  =  '" + xFilial("SD2") + "'"
cQuery += " AND SD2.D2_TES = SF4.F4_CODIGO"
cQuery += " AND SF4.F4_ESTOQUE = 'S'"
cQuery += " AND SF4.F4_FILIAL  =  '" + xFilial("SF4") + "'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"
cQuery += " AND SF2.F2_TRANSP = SA4.A4_COD"
cQuery += " AND SA4.A4_FILIAL  =  '" + xFilial("SA4") + "'"
cQuery += " AND SA4.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY SF2.F2_DOC
cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "TRB2"

If li>58
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	@ li, 000 PSAY "** Carga : "+TRB2->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB2->A4_COD)+" "+TRB2->A4_NOME+" CNPJ: "+Transform(TRB2->A4_CGC,"@R 99.999.999/9999-99")
	li:=li+2
	@ li, 000 PSAY "*"+Replicate("-",130)+"*"
	li:=li+2
Endif

li:=li+1
@ li, 000 PSAY Replicate("*",132)
li:=li+1
@ li, 060 PSAY "DOCUMENTOS FISCAIS"
li:=li+1

DbSelectArea("TRB2")
DbGoTop()
_xCONT:=0
_qDOC:=TRB2->F2_DOC
Do While !Eof()
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		@ li, 000 PSAY "** Carga : "+TRB2->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB2->A4_COD)+" "+TRB2->A4_NOME+" CNPJ: "+Transform(TRB2->A4_CGC,"@R 99.999.999/9999-99")
		li:=li+2
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+2
	Endif
	If _xCONT>11 // 15
		_xCONT:=0
		li:=li+1
	Endif
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		@ li, 000 PSAY "** Carga : "+TRB2->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB2->A4_COD)+" "+TRB2->A4_NOME+" CNPJ: "+Transform(TRB2->A4_CGC,"@R 99.999.999/9999-99")
		li:=li+2
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+2
	Endif
	If _qDOC<>TRB2->F2_DOC
		@ li, _xCONT*11 PSAY _qDOC+" /"
		_xCONT+=1
		_qDOC:=TRB2->F2_DOC
	Endif
	DbSelectArea("TRB2")
	DbSkip()
Enddo
If li>58
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	@ li, 000 PSAY "** Carga : "+TRB2->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB2->A4_COD)+" "+TRB2->A4_NOME+" CNPJ: "+Transform(TRB2->A4_CGC,"@R 99.999.999/9999-99")
	li:=li+2
	@ li, 000 PSAY "*"+Replicate("-",130)+"*"
	li:=li+2
Endif
If _xCONT>1
	If _xCONT>15
		_xCONT:=0
		li:=li+1
	Endif
	If _qDOC<>TRB2->F2_DOC
		@ li, _xCONT*11 PSAY _qDOC+" /"
		_xCONT+=1
		_qDOC:=TRB2->F2_DOC
	Endif
EndIf
li:=li+1
*/
//----------------------------------------------------- Clientes
cQuery := " SELECT SF2.F2_CARGA, SF2.F2_TRANSP, SD2.D2_COD,SD2.D2_ICMSRET, SD2.D2_QUANT, SB1.B1_UM, SB1.B1_DESC, SF2.F2_DOC, SD2.D2_TOTAL, SF2.F2_ICMSRET , SD2.D2_VALIPI,"
cQuery += "        SB1.B1_PESBRU, SB1.B1_PESO, SA4.A4_COD, SA4.A4_NOME, SA4.A4_CGC, SA1.A1_NOME, SD2.D2_PEDIDO, SF2.F2_CLIENTE, SF2.F2_LOJA,"
cQuery += "        SF2.F2_COND, SA1.A1_CGC, SA1.A1_END, SA1.A1_MUN, SA1.A1_BAIRRO, SA1.A1_EST, SA1.A1_COD, SA1.A1_LOJA, SF2.F2_VEND1, SA3.A3_NOME"
cQuery += " FROM " + RETSQLNAME("SF2") + " SF2, "
cQuery +=            RETSQLNAME("SD2") + " SD2, "
cQuery +=            RETSQLNAME("SA4") + " SA4, "
cQuery +=            RETSQLNAME("SF4") + " SF4, "
cQuery +=            RETSQLNAME("SA1") + " SA1, "
cQuery +=            RETSQLNAME("SA3") + " SA3, "
cQuery +=            RETSQLNAME("SB1") + " SB1 "
cQuery += " WHERE SF2.F2_CARGA = '" + mv_par01 + "'"
cQuery += " AND SF2.F2_FILIAL = '" + xFilial("SF2") + "'"
cQuery += " AND SF2.D_E_L_E_T_ <> '*'"
cQuery += " AND SD2.D_E_L_E_T_ <> '*'"
cQuery += " AND SF2.F2_DOC = SD2.D2_DOC"
cQuery += " AND SF2.F2_SERIE = SD2.D2_SERIE"
cQuery += " AND SD2.D2_FILIAL  =  '" + xFilial("SD2") + "'"
cQuery += " AND SD2.D2_COD  = SB1.B1_COD"
cQuery += " AND SB1.B1_FILIAL  =  '" + xFilial("SB1") + "'"
cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
cQuery += " AND SF2.F2_CLIENTE = SA1.A1_COD"
cQuery += " AND SF2.F2_LOJA    = SA1.A1_LOJA"
cQuery += " AND SA1.A1_FILIAL  =  '" + xFilial("SA1") + "'"
cQuery += " AND SA1.D_E_L_E_T_ <> '*'"
cQuery += " AND SF2.F2_TRANSP = SA4.A4_COD"
cQuery += " AND SA4.A4_FILIAL  =  '" + xFilial("SA4") + "'"
cQuery += " AND SA4.D_E_L_E_T_ <> '*'"
cQuery += " AND SD2.D2_TES = SF4.F4_CODIGO"
cQuery += " AND SF4.F4_ESTOQUE = 'S'"
cQuery += " AND SF4.F4_FILIAL  =  '" + xFilial("SF4") + "'"
cQuery += " AND SF4.D_E_L_E_T_ <> '*'"
cQuery += " AND SF2.F2_VEND1   = SA3.A3_COD"
cQuery += " AND SA3.A3_FILIAL  =  '" + xFilial("SA3") + "'"
cQuery += " AND SA3.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_DOC, SD2.D2_COD
cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "TRB3"

DbSelectArea("TRB3")
DbGoTop()
_qCLI:="######"
_qLOJ:="##"
_qDOC:="######"
_tQTD:=0
_tPESB:=0
_tPESL:=0
_tVal:=0
_tCQTD:=0
_tCPESB:=0
_tCPESL:=0
_tCVal:=0
_XICMS := 0
_XTICMS := 0
If li>58
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	@ li, 000 PSAY "** Carga : "+TRB3->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB3->A4_COD)+" "+TRB3->A4_NOME+" CNPJ: "+Transform(TRB3->A4_CGC,"@R 99.999.999/9999-99")
	li:=li+2
	@ li, 000 PSAY "*"+Replicate("-",130)+"*"
	li:=li+2
Endif
Do While !TRB3->(Eof())
	If _qCLI<>TRB3->F2_CLIENTE .OR. _qLOJ<>TRB3->F2_LOJA .OR. _qDOC<>TRB3->F2_DOC
		If _qDOC<>"######"
			If li>58
				cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
				@ li, 000 PSAY "** Carga : "+TRB3->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB3->A4_COD)+" "+TRB3->A4_NOME+" CNPJ: "+Transform(TRB3->A4_CGC,"@R 99.999.999/9999-99")
				li:=li+2
				@ li, 000 PSAY "*"+Replicate("-",130)+"*"
				li:=li+2                         
				 _XICMS := TRB3->F2_ICMSRET
				@ li, 000 PSAY "** NF : "+TRB3->F2_DOC+" Pedido: "+TRB3->D2_PEDIDO+" Repres.: "+ALLTRIM(TRB3->F2_VEND1)+"-"+TRB3->A3_NOME
				li:=li+1
				@ li, 000 PSAY "*"+Replicate("-",130)+"*"
				li:=li+1
				@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido             Valor"
				li:=li+1
			Endif
			li:=li+1			
			@ li, 000 PSAY " * *  Total NF Volumes / Pesos ==> "
			@ li, 057 PSAY +Transform(_tQTD,"@E 9999,999.999")+"            "+Transform(_tPESB,"@E 99999,999.999")+"    "+Transform(_tPESL,"@E 99999,999.999")+"    "+Transform((_tVal+_XICMS),"@E 999,999,999.99")
			li:=li+1
			_tQTD:=0
			_tPESB:=0
			_tPESL:=0
			_tVal:=0
			_XICMS := 0
		EndIf
		If _qCLI<>TRB3->F2_CLIENTE .OR. _qLOJ<>TRB3->F2_LOJA
			If _qCLI<>"######"
				If li>58
					cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
					@ li, 000 PSAY "** Carga : "+TRB3->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB3->A4_COD)+" "+TRB3->A4_NOME+" CNPJ: "+Transform(TRB3->A4_CGC,"@R 99.999.999/9999-99")
					li:=li+2
					@ li, 000 PSAY "*"+Replicate("-",130)+"*"
					li:=li+2               
    				 _XICMS := TRB3->F2_ICMSRET					
					@ li, 000 PSAY "** NF : "+TRB3->F2_DOC+" Pedido: "+TRB3->D2_PEDIDO+" Repres.: "+ALLTRIM(TRB3->F2_VEND1)+"-"+TRB3->A3_NOME
					li:=li+1
					@ li, 000 PSAY "*"+Replicate("-",130)+"*"
					li:=li+1
					@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido             Valor"
					li:=li+1
				Endif
				li:=li+1
				@ li, 000 PSAY " * * *  Total Cliente Volumes / Pesos ==> "
				@ li, 057 PSAY +Transform(_tCQTD,"@E 9999,999.999")+"            "+Transform(_tCPESB,"@E 99999,999.999")+"    "+Transform(_tCPESL,"@E 99999,999.999")+"    "+Transform((_tCVal),"@E 999,999,999.99")
				li:=li+1
				_tCQTD:=0
				_tCPESB:=0
				_tCPESL:=0
				_tCVal:=0
				_XTICMS := 0
			EndIf
			@ li, 000 PSAY Replicate("*",132)
			li:=li+1
			If li>55
				cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
				@ li, 000 PSAY "** Carga : "+TRB3->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB3->A4_COD)+" "+TRB3->A4_NOME+" CNPJ: "+Transform(TRB3->A4_CGC,"@R 99.999.999/9999-99")
				li:=li+2
				@ li, 000 PSAY "*"+Replicate("-",130)+"*"
				li:=li+2
			Endif
			@ li, 060 PSAY "DADOS CLIENTE"
			li:=li+1
    		 _XICMS := TRB3->F2_ICMSRET			
			@ li, 000 PSAY "** Cliente : "+TRB3->F2_CLIENTE+"-"+TRB3->F2_LOJA+" "+TRB3->A1_NOME+" CNPJ: "+Transform(TRB3->A1_CGC,"@R 99.999.999/9999-99")
			li:=li+1
			@ li, 000 PSAY "** Endereco: "+TRB3->A1_END+" "+TRB3->A1_BAIRRO+" "+Alltrim(TRB3->A1_MUN)+" - "+TRB3->A1_EST
			li:=li+1
		EndIf
		If li>58
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
			@ li, 000 PSAY "** Carga : "+TRB3->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB3->A4_COD)+" "+TRB3->A4_NOME+" CNPJ: "+Transform(TRB3->A4_CGC,"@R 99.999.999/9999-99")
			li:=li+2
			@ li, 000 PSAY "*"+Replicate("-",130)+"*"
			li:=li+2
		Endif
		 _XICMS := TRB3->F2_ICMSRET		
		@ li, 000 PSAY "** NF : "+TRB3->F2_DOC+" Pedido: "+TRB3->D2_PEDIDO+" Repres.: "+ALLTRIM(TRB3->F2_VEND1)+"-"+TRB3->A3_NOME
		li:=li+1
		@ li, 000 PSAY Replicate("-",132)
		li:=li+1
		@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido             Valor"
		li:=li+1
		_qCLI:=TRB3->F2_CLIENTE
		_qLOJ:=TRB3->F2_LOJA
		_qDOC:=TRB3->F2_DOC
	EndIf
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		@ li, 000 PSAY "** Carga : "+TRB3->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB3->A4_COD)+" "+TRB3->A4_NOME+" CNPJ: "+Transform(TRB3->A4_CGC,"@R 99.999.999/9999-99")
		li:=li+2
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+2
		 _XICMS := TRB3->F2_ICMSRET		
		@ li, 000 PSAY "** NF : "+TRB3->F2_DOC+" Pedido: "+TRB3->D2_PEDIDO+" Repres.: "+ALLTRIM(TRB3->F2_VEND1)+"-"+TRB3->A3_NOME
		li:=li+1
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+1
		@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido             Valor"
		li:=li+1
	Endif
	
	@ li, 000 PSAY Substr(TRB3->D2_COD,1,6)+"     "+LEFT(TRB3->B1_DESC,40)+"       "+Transform(TRB3->D2_QUANT,"@E 999,999.999")+"     "+TRB3->B1_UM+"       "+Transform(TRB3->D2_QUANT*TRB3->B1_PESBRU,"@E 999,999.999")+"      "+Transform(TRB3->D2_QUANT*TRB3->B1_PESO,"@E 999,999.999")+"    "+Transform(TRB3->D2_TOTAL+TRB3->D2_VALIPI,"@E 999,999,999.99")
	li:=li+1
	
	_tQTD:=_tQTD+TRB3->D2_QUANT
	_tPESB:=_tPESB+(TRB3->D2_QUANT*TRB3->B1_PESBRU)
	_tPESL:=_tPESL+(TRB3->D2_QUANT*TRB3->B1_PESO)
	_tVal:=_tVal+TRB3->D2_TOTAL+TRB3->D2_VALIPI
	_tCQTD:=_tCQTD+TRB3->D2_QUANT
	_tCPESB:=_tCPESB+(TRB3->D2_QUANT*TRB3->B1_PESBRU)
	_tCPESL:=_tCPESL+(TRB3->D2_QUANT*TRB3->B1_PESO)
	_tCVal:=_tCVal+TRB3->D2_TOTAL+TRB3->D2_VALIPI+TRB3->D2_ICMSRET
	DbSelectArea("TRB3")
	DbSkip()
Enddo        
If _tQTD >0
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		@ li, 000 PSAY "** Carga : "+TRB3->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB3->A4_COD)+" "+TRB3->A4_NOME+" CNPJ: "+Transform(TRB3->A4_CGC,"@R 99.999.999/9999-99")
		li:=li+2
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+2
		 _XICMS := TRB3->F2_ICMSRET		
		@ li, 000 PSAY "** NF : "+TRB3->F2_DOC+" Pedido: "+TRB3->D2_PEDIDO+" Repres.: "+ALLTRIM(TRB3->F2_VEND1)+"-"+TRB3->A3_NOME
		li:=li+1
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+1
		@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido             Valor"
		li:=li+1
	Endif
	
	li:=li+1
	@ li, 000 PSAY " * *  Total Volumes / Pesos ==> "
	@ li, 057 PSAY +Transform(_tQTD,"@E 9999,999.999")+"            "+Transform(_tPESB,"@E 99999,999.999")+"    "+Transform(_tPESL,"@E 99999,999.999")+"    "+Transform((_tVal+_XICMS),"@E 999,999,999.99")
	li:=li+1
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		@ li, 000 PSAY "** Carga : "+TRB3->F2_CARGA+" **          Transportador: "+ALLTRIM(TRB3->A4_COD)+" "+TRB3->A4_NOME+" CNPJ: "+Transform(TRB3->A4_CGC,"@R 99.999.999/9999-99")
		li:=li+2
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+2
		 _XICMS := TRB3->F2_ICMSRET	
		@ li, 000 PSAY "** NF : "+TRB3->F2_DOC+" Pedido: "+TRB3->D2_PEDIDO+" Repres.: "+ALLTRIM(TRB3->F2_VEND1)+"-"+TRB3->A3_NOME
		li:=li+1
		@ li, 000 PSAY "*"+Replicate("-",130)+"*"
		li:=li+1
		@ li, 000 PSAY "Produto    D  E  S  C  R  I  C  A  O                       Quantidade     UM        Peso Bruto     Peso Liquido             Valor"
		li:=li+1
	Endif
	li:=li+1
	@ li, 000 PSAY " * * *  Total Volumes / Pesos ==> " + Transform(_XTICMS,"@E 9999,999.999")
	@ li, 057 PSAY +Transform(_tCQTD,"@E 9999,999.999")+"            "+Transform(_tCPESB,"@E 99999,999.999")+"    "+Transform(_tCPESL,"@E 99999,999.999")+"    "+Transform((_tCVal),"@E 999,999,999.99")
	li:=li+1
	@ li, 000 PSAY Replicate("*",132)
EndIf
If Li !=80
	//Roda(0,"",Tamanho)
EndIf

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif
MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)

DbSelectArea("TRB1")
DbCloseArea()

DbSelectArea("TRB2")
DbCloseArea()

DbSelectArea("TRB3")
DbCloseArea()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ Diego Peruzzo        ³ Data ³23/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
AADD(_aRegs,{cPerg, "01", "Carga                        ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",					  "",                 "",                 "",   "",   "", 			 	    "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   	"S",   "",       	"",    ""            })

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
    If ! DbSeek (cPerg + _aRegs [_i, 2])
       RecLock("SX1", .T.)
    Else
       RecLock("SX1", .F.)
    Endif
    For _j := 1 to FCount ()
       // Campos CNT nao sao gravados para preservar conteudo anterior.
       If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
          FieldPut(_j, _aRegs [_i, _j])
       Endif
    Next
    MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
   if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
      reclock("SX1", .F.)
      dbdelete()
      msunlock()
   endif
   dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
   PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return


